# `c4pl`: PL-Backed Connect Four Rule Discovery Engine & Certifying Lean 4 Translator

A Programming-Languages-backed Connect Four strategy discovery engine (Rust) paired with a one-time, kernel-verified Lean 4 soundness proof (`LeanC4PL`) targeting the unchanged `Connect4/Rules.lean` TCB from [`vjeux/slean-connect4`](https://github.com/vjeux/slean-connect4) (pinned commit `56ae4a624ddc819bc0832e8965e3a4a851dec33f`).

Every exported theorem passes **both** official Lean 4.36.0 (`leanprover/lean4:v4.36.0`) `leanchecker` **and** independent `slean` (`vjeux/slean:v4.36.0-slean.1.22.0`) with `#print axioms` strictly in `{propext, Classical.choice, Quot.sound}` — zero `sorry`, zero `native_decide`, zero custom axioms.

> **Deep Dive:** See [`THEORY_AND_EXPERIMENTS.md`](THEORY_AND_EXPERIMENTS.md) for why `c4pl` mirrors DSL abstractions across Rust search and Lean 4, an ELI5 walkthrough of the symbolic infinite-height abstract interpreter & Line-Below Theorem, finite vs. infinite proof trade-offs, and the full experimental log (including negative results like `BandCross2x2` on `K=3`).
>
> **Final Wrap-Up:** See [`CONCLUSION.md`](CONCLUSION.md) for the complete wrap-up of certified theorems, working vs. falsified techniques, SOTA calibration against `vjeux/slean-connect4`, and lessons for future work.

## Dual-Engine PL-Backed Architecture

`c4pl` pairs a **one-time kernel-verified Lean 4 soundness layer** (`LeanC4PL`) with two specialized Rust search engines — both targeting the unchanged `Connect4/Rules.lean` TCB (`sha256: a2e1cb29...`) and passing both official `leanchecker` and independent `slean`:

| Layer | **Finite Row×Col Engine** (`fast_ab.rs` + `dfpn.rs`) | **Infinite-Height Band Engine** (`band_opt.rs` + `Band.lean` / `BandV2.lean`) |
|---|---|---|
| **Target** | Exact finite `W × H` boards (`W·(H+1) ≤ 127` bits, covering **14 / 20** open boards in `4–12 × 4–12`) | All heights $H(m) = K + 2m + T$ ($\forall m \ge 2$) simultaneously |
| **Formal Calculus** | `C4Lang` (`ClaimEven`, `Pair`, `Switch`, `TooLate`, `SafePairs`, `Steady`, `Duel`, `Frame`, `Handoff`, `DagTree`, `Mirror`) | Two-ended symbolic `Band`, `BandV2`, `BandV3` & `BandV4` (`MidEvenShifted`, `MidLoose` `FR=1`, `checkPSureWin2`, `checkTopQuietAll2`, `checkBandBaseInverse2`, `+BandAftereven` Rule A + Rule B, `+BandClaimOdd`) |
| **Search & Memory** | Lock-free Lazy-SMP zero-window Alpha-Beta (`ABTT`) & cooperative `df-pn` (`PackedTT`) at **8 B/entry** (8B slots / 64 GB RAM) | 256-shard cooperative `df-pn` (`SharedBandTT`) with 64-byte cache-line `PackedBandKey` (**82.1 B/state**) |
| **PL Pruning Mechanism** | Sound `h ≥ 4` `Mu`/`Nu` `TooLate` + Allis `Victor` Set-Cover (`victor.rs`: `Base`/`Low`/`HighInverse`, `Aftereven`, `PairWin`) + Dynamic `Frame` Decomposition + `rem ≤ 3` cutoffs | `+EvenFree`, `FR=1` (`H_lo = K + 4`), `TopClaimEven`/`TopQuietAll`, Exact `MidOdd` Parity, Generalized `BandBaseInverse`, `p_sure` + `INNER`, `+BandAftereven`, `+BandClaimOdd` |
| **Proof Export** | Direct `C4Lang`-typechecked `DagTree` → Lean 4 (`extract_ab_dag` / `extract_dag`) | Sharded $O(\log N)$ balanced tree → Lean 4 (`Band*Cert.lean`, `:= Eq.refl true`, 4.8× faster kernel) |

## Verified Wins

### 1. Finite-Board PL Wins (`fast_ab.rs`, `victor.rs`, `GATE3_REPORT.md`, `B7x6CompactCert.lean`)

- **Controlled `NoPL` vs `+C4PL +Frame +Victor` Alpha-Beta A/B (`ab-bench` / `ab-frontier`, 4 threads, 8B `ABTT`):**
  - **`7×4` Exact Draw:** `49.5M → 2.59M` nodes (**19.1× fewer nodes**; `Victor` cuts an additional −16.7% over `C4PL`).
  - **`6×5` Exact Draw:** `36.6M → 3.14M` nodes (**11.7× fewer nodes**; `Victor` cuts an additional −16.9% over `C4PL`).
  - **`8×4` `SecondWins`:** `NoPL` hit `160M`-node `BUDGET` (`40.0s`), while `+C4PL +Frame +Victor` **PROVED `SecondWins`** in **`6.02s`** (`21.1M` nodes, `3.50M n/s`, `32 MB` TT — **4.67× fewer nodes** than Wave 1 Genoa) and compressed extracted Lean `DagTree` proofs by **−61.4%** (`299.9k → 115.9k` entries).
  - **`9×4` `SecondWins` (Dynamic `Frame` Decomposition + Allis `Victor` Set-Cover Oracle):** dropped from `1.056B` nodes / `417.5M` TT slots (`be06fab` Wave 1) to **`199.7M` nodes / `16.78M` TT slots (`128 MB`)** (**5.29× fewer nodes, 24.9× less TT RAM**, `426.4k` `Frame` hits + `112.6k` `Victor` hits, solved in **`56.04s`** on 4 devbox cores; `188.7M` nodes at `rem ≥ 6`). Verified sound across 541 randomized `ExactSolver` positions (`victor_set_cover_sound_against_exact`) and 360 search positions (`fast_ab_sound_against_exact`).
- **Parallel `df-pn` + Merged `TSS` + Allis `Victor` (`ClaimOdd` + `Aftereven`) + O(1) `Frame` (`dfpn.rs`, `victor.rs` — 4+4 cache-line 8B `PackedTT`):**
  - **Wave 5A 16-Core AMD Genoa Spot (`c2340ed`, `c3d-highmem-16`, 30m, ~\$0.145, cumulative ~\$1.29 / \$10.00 incl. Wave 5B):**
    - **`9×8` `FirstWins` (`open col 3`, true winning opening, `64 GB` TT):** pushed `3.00B` unique TT entries (`~4.0B` nodes, `1230s`) with **`pn = 83.8k` vs `dn = 225.0k`** (**2.74× lower `pn`, 3.25× higher `dn` — an 8.9× ratio swing** vs Wave 4's wrong `first@4`!).
    - **`8×8` `SecondWins` (`80k` states) & `9×6` `SecondWins` (`161k` states):** probed `960M` nodes each (`253s` / `251s` @ `3.8M n/s`, `~705M` TT each).
  - **Wave 4 16-Core AMD Genoa Spot (`0c04d23`, `+ClaimOdd +Aftereven +1-ply +50% ε`, `c3d-highmem-16`, 30m, ~\$0.145):**
    - **`7×6` PROVED `FirstWins` (`open col 3`) in `3.00s`** (`15.72M` nodes @ `5.24M n/s` — **11.7× faster / 55.2× fewer nodes** than Wave 2 Alpha-Beta's `35.0s / 867.3M`, and **−40.4% nodes** vs Wave 3).
    - **`8×7` PROVED `FirstWins` (`open col 3`, 56 cells — largest finite board proved by `c4pl`!) in `212.02s` (3.5m)** (`916.7M` nodes @ `4.32M n/s`, `650.5M` TT, `99.8M` direct oracle/refute hits).
    - **`9×8` (`72` cells):** Wave 4 `first@4` (`4.00B` nodes, `pn=229.6k > dn=69.2k`) exposed that center col `4` is non-winning; confirmed **`9×8` wins from off-center `first@3`** (`pn=7.6k < dn=8.1k`, −34% lower `pn` than `first@4` in 37s locally).
    - **OPEN `10×8` (`open col 4`, 80 cells):** `ClaimOdd` cut `pn` by **−27% to −36%** at matched TT (`77.4k` at `654M` TT vs Wave 3's `105.9k` at `606M` TT).
  - **Wave 3 16-Core AMD Genoa Spot (`ae39d38`, pre-`ClaimOdd`, `c3d-highmem-16`, 29.3m, ~\$0.145):**
    - **`7×6` PROVED `FirstWins` (`open col 3`) in `4.00s`** (`26.36M` nodes @ `6.59M n/s`).
    - **`10×4` PROVED `SecondWins` in `63.01s`** (`309.1M` nodes @ `4.91M n/s`, `194.2M` TT — **4.16× faster / 23.4× fewer nodes** than Wave 2 Alpha-Beta's `262.0s / 7.22B`).
    - **OPEN `10×8` (`open col 4`, 80 cells):** probed `3.20B` nodes (`2.33B` TT in `64 GB`, `pn=215k < dn=247k`, `973s`).
  - **Local 4-Core `ClaimOdd + Aftereven + 1-ply + 50% ε` Wins (14/14 soundness tests vs `ExactSolver`):**
    - **`7×6` `FirstWins` (`open col 3`):** **PROVED in `12.56M` nodes / `22.01s`** (`8.75M` TT, `128 MB`) — **69.1× fewer nodes** than Wave 2 Alpha-Beta (`867.3M`)!
    - **`9×4` `SecondWins`:** **PROVED in `19.48M` nodes / `43.02s`** (`12.94M` TT, `128 MB`) — **10.3× fewer nodes** than `fast_ab.rs` (`199.7M`) and **54.2× fewer** than Wave 1 Genoa (`1.056B`)!
    - **`8×4` `SecondWins`:** **PROVED in `5.45M` nodes / `8.02s`** — **3.9× fewer** than `fast_ab.rs` (`21.1M`) and **18.1× fewer** than Wave 1 Genoa (`98.6M`)!
    - Exact `Frame` stone-count gating (`count_ones >= h`) + `k_odd == 0` vertical fast-exit boosted wide-board `12×6` throughput **+33%** (`0.18M → 0.24M n/s` locally).
- **16-Core AMD Genoa Cloud Spot Alpha-Beta Wave 1 & Wave 2 (`PARETO_REPORT.md`, ~104B+ finite nodes on 64 GB `ABTT`, ~\$0.53 finite):**
  - **Wave 2 (`06a6f56`, `+Victor +Multi-Cell Aftereven +Two-Sided Frame`, ~\$0.12, 24.5m):**
    - **`9×4` PROVED `SecondWins` in `16.00s`** (`405.7M` nodes, `25.35M n/s`, `1.23M` `Frame` hits — **2.06× faster** and **2.60× fewer nodes** than Wave 1's `33.0s / 1.056B`).
    - **`10×4` PROVED `SecondWins` in `262.0s` (4.4m)** (`7.22B` nodes, `27.54M n/s`, **`30.96M` `Frame` hits + `292.4M` `mu` + `11.23M` `nu`** — Wave 1 timed out at `6.40B`!).
    - **`7×6` PROVED `FirstWins` in `35.00s`** (`867.3M` nodes, `24.78M n/s`, **`6.40M` Two-Sided `Frame` hits + `43.88M` `mu` + `11.93M` `nu`** — Wave 1 timed out at `1.60B`!).
    - **`14×4` (OPEN):** pushed `24.0B` nodes (`25.64M n/s`, `7.23B` TT slots) with **`1.164 BILLION` PL hits** (`950.8M` `mu`, `26.0M` `nu`/`Victor`, **`187.5M` `Frame` splits**).
    - **7,472-position Finite PL Gap Mine (`ab-gap-mine` across `10×4`, `14×4`, `7×6`, `10×8`, `12×6`, `<1s` on Genoa):** confirmed **49%–56%** of missed Defender-holds are `ODD_REM`, **55%–74%** of `EVEN_REM` misses have `surv ≤ 1`, and **87%–94%** are `DefWins = -1`.
  - **Wave 1 (`be06fab`, 72.0B nodes, ~\$0.41):** sustained `29.3M–35.6M n/s` (~400B nodes/\$1 on Spot), proving `8×4` in `4.00s` (`98.6M`) and `9×4` in `33.0s` (`1.056B`), and pushing `14×4` (`32B`) and `10×8` (`40B`).
- **Compact Certified `7×6` Proof (`LeanC4PL/Exports/B7x6CompactCert.lean`):** Compresses `FirstWins 7 6` from **2,562** raw DAG entries to **1,512** verified DAG entries (**−41.0%** smaller Lean proof).
- **Automated Midgame Rule Discovery (`GATE3_REPORT.md`, `LeanC4PL/Exports/DiscoveredRules.lean`):** Across 600 sampled midgame positions from 6 corpora (`7x6`, `8x7`, `8x8`, `10x4`, `6x5`, `7x4`):
  - Reconstructed 3-col baseline (20k nodes, 300 states): **239 / 600** (39.8%) settled.
  - Reconstructed 4-col baseline (20k nodes, 300 states): **363 / 600** (60.5%) settled.
  - `c4pl` matched 4-col (20k nodes, 300 states): **384 / 600** (64.0%) settled (**+21** over matched 4-col baseline, including **+13** on `8x8` and **+7** on `8x7`).
  - Published `c4pl` (40k nodes, 600 states): **386 / 600** (64.3%) settled — **147 / 361 (40.7%)** of 3-col-unsettled positions, with 30 top ROI rules certified in Lean 4 (`Est Ops` in `GATE3_REPORT.md` are static estimates).

### 2. Infinite-Height Band Wins (`Band.lean`, `BandV2.lean`, `BandV2Sound.lean`, `BandV3.lean`, `BandV3Sound.lean`, `BandV4.lean`, `BandV4Sound.lean`, `PARETO_REPORT.md`)

- **Formally Verified Two-Ended Infinite-Height Theorems (`AuditAll.lean` — all dual-verified by BOTH official `leanprover/lean4:v4.36.0` `leanchecker` AND independent `vjeux/slean:v4.36.0-slean.1.22.0`):**
  - **NEW — UNIVERSAL PARITY-FREE `draw_5_all_ge_10` (`Band5xAllDrawCert.lean`):** $\forall h \ge 10,\; \text{Draw}\; 5\; h$ — **every height from 10 to infinity (both even and odd!) on width 5 is a formally dual-verified `Draw`**, joining width-4 `∀ h ≥ 8, Draw 4 h`! Combines `Band5xEvenDrawCert.draw_5_even_ge_10`, `Band5x3m0FirstCert.not_secondWins_5_odd_band`, and `Band5x7m0SecondCert.not_firstWins_5_7_2m` (`BandV4`).
  - **NEW — `BandV4` (`BandV4.lean` + `BandV4Sound.lean`) + `not_firstWins_5_7_2m` (`Band5x7m0SecondCert.lean`):** $\forall m \ge 2,\; \neg\text{FirstWins}\; 5\; (7 + 2m + 0)$ (**100,748** states: `branch=52,541`, `pSure=32`, `tqa=216`, `ae=27,194`, `co=20,765`, 32 shards; solved in **`216.16s` locally** on `100.93M` nodes @ `466.9k n/s`, `26.87M` unique AND, `2.57 GB` RSS; **67/67 new modules passed both official `leanchecker -j1` and independent `slean` `leanchecker -j1`**!). Minimal 1-constructor extension (`BandLeaf4.claimOdd (cs : Nat)`) over `BandV3` delegating legacy leaves directly to `band3_table_sound`.
  - **UNIVERSAL EVEN-HEIGHT `draw_5_even_ge_10` (`Band5xEvenDrawCert.lean`):** $\forall h \ge 10,\; h \bmod 2 = 0 \implies \text{Draw}\; 5\; h$ — combining `InfiniteHeights.not_firstWins_5_even_all` (`Band` v1) with `Band5x6m0FirstCert.not_secondWins_5_6_2m` (`BandV3`)!
  - **`BandV3` (`BandV3.lean` + `BandV3Sound.lean`) + `not_secondWins_5_6_2m` (`Band5x6m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 5\; (6 + 2m + 0)$ (**101,029** states: `branch=67,185`, `pSure=142`, `tqa=5,890`, `ae=27,812`, `open=0`, 32 shards; solved in **`162.14s` locally** on `70.97M` nodes @ `437.7k n/s`, `2.62 GB` RSS; **67/67 modules passed both official `leanchecker -j1` and independent `slean` `leanchecker -j1`**!). First infinite-height theorem proved using formal `+BandAftereven` (Rule A `def_win`-stopped `ClaimEven` + Rule B multi-cell `TooLate`).
  - **UNIVERSAL PARITY-FREE `draw_4_all_ge_8` (`Band4xAllDrawCert.lean`):** $\forall h \ge 8,\; \text{Draw}\; 4\; h$ — **every height from 8 to infinity (both even and odd!) at width 4 is a formally dual-verified `Draw`**, combining `draw_4_even_band` (`Band4x4m0FirstCert` **2,025** states + `not_firstWins_4_even_all`) with `Band4xOddDrawCert.draw_4_odd_band`!
  - **OPEN STANDARD-WIDTH `not_secondWins_7_odd_band` (`Band7x3m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 7\; (3 + 2m + 0)$ (**82,102** states: `branch=47,542`, `pSure=158`, `tce=5,111`, `bi=29,291`, `open=3`, `FR=1`, `+BI`, 32 shards; built in **254s** on 32-vCPU Spot, **71/71 modules passed official `leanchecker` in 84s and independent `slean` in 58s**). First formally verified infinite-height theorem at standard Connect Four width 7 — settles `¬SecondWins` uniformly across `7×7, 7×9, 7×11, 7×13` and all open taller odd heights (`7×15, 7×17, ..., 7×∞`).
  - **`not_secondWins_6_odd_band` (`Band6x3m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 6\; (3 + 2m + 0)$ (**17,837** states, `open=2`, `FR=0`, `+EF +TQA`, 8 shards, dual-verified!).
  - **`not_secondWins_5_odd_band` (`Band5x3m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 5\; (3 + 2m + 0)$ (**1,430** states, `open=0`, `FR=0`, `+EF +BI`, 2 shards, dual-verified!).
  - **`not_secondWins_4_even_band` (`Band4x4m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 4\; (4 + 2m + 0)$ (**2,025** states, `open=0`, `FR=1`, `+EF +BI`, 2 shards, solved in `0.30s` locally, dual-verified!).
  - **`draw_4_odd_band` (`Band4xOddDrawCert.lean`):** $\forall m \ge 2,\; \text{Draw}\; 4\; (3 + 2m + 2)$ (all odd heights $H \ge 9$, combining `Band4x3m0FirstCert` and `Band4x3m2Cert` via `band_draw_of_tables`!)
  - **`not_secondWins_4_odd_all` (`Band4x3m0FirstCert.lean`):** $\forall m \ge 2,\; \neg\text{SecondWins}\; 4\; (3 + 2m + 0)$ (**521** states, 2 shards, certified via kernel-verified parity-free `checkTopQuietAll` / `topQuietAll_sound` in `Band.lean`!)
  - `not_firstWins_4_even_all` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 4\; (2 + 2m + 0)$)
  - `not_firstWins_5_even_all` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 5\; (2 + 2m + 0)$)
  - `not_firstWins_4_even_band` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 4\; (2 + 2m + 2)$)
  - `not_firstWins_4_odd_band` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 4\; (3 + 2m + 2)$, **839** states, 2 shards — odd heights!)
  - `not_firstWins_5_even_band` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 5\; (2 + 2m + 2)$, **3,654** states, 4 shards)
  - `not_firstWins_6_even_band` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 6\; (2 + 2m + 2)$, **9,246** states, 8 shards)

## Controlled Two-Ended (`T = 2`) vs Bottom-Only (`T = 0`) Ablation (`band-ablation`)

All runs use identical `Band.lean` base rules (`EF = false, FR = false`) and a matched `2,000,000`-node budget, comparing matched total exact rows ($K + T$):

| Target (Goal: $\neg\text{FirstWins}$ unless noted) | Geometry | Exact Rows | Result | Time | Nodes | Lean States |
|---|---|---:|---|---:|---:|---:|
| `4-col odd` ($H \ge 9$) | $K=5, T=0$ (bottom-only) | 5 | `PROVED` | 1.86s | 436,626 | 4,967 |
| `4-col odd` ($H \ge 9$) | $K=3, T=2$ (**two-ended**) | 5 | **`PROVED`** | **0.35s** | **56,469** | **839** (**5.9× smaller**) |
| `5-col even` ($H \ge 8$) | $K=4, T=0$ (bottom-only) | 4 | `BUDGET` | 11.02s | 2,000,000 | — (`pn=4638, dn=584`) |
| `5-col even` ($H \ge 8$) | $K=2, T=2$ (**two-ended**) | 4 | **`PROVED`** | **0.52s** | **93,686** | **3,654** (certified) |
| `6-col even` ($H \ge 8$) | $K=4, T=0$ (bottom-only) | 4 | `BUDGET` | 14.27s | 2,000,000 | — (`pn=8708, dn=1189`) |
| `6-col even` ($H \ge 8$) | $K=2, T=2$ (**two-ended**) | 4 | **`PROVED`** | **2.54s** | **360,154** | **9,246** (certified) |
| `6-col even` (`SecondWins`) | $K=6, T=0$ / $K=4, T=2$ | 6 | `BUDGET` | ~16s | 2,000,000 | — |
| `6-col even` (`SecondWins`) | $K=2, T=4$ | 6 | `DISPROVED` | 0.26s | 36,201 | — |

Note: At $K=2, T=0$ (2 exact rows) `5-col` and `6-col` $\neg\text{FirstWins}$ also prove (773 / 1,318 states). On 7-col full-center-column `FirstWins` (`band-seven-full`), exact `MidOdd` parity (`quiet_lo2_exact`/`quiet_top2_exact`) cuts `7×(6+2m+0)` `pn` by **−36%** (`5,301 → 3,393`, `dn=49,402` at 15M nodes) and reaches `pn=3,972, dn=56,510` on `7×(6+2m+2)`.

## `BandV2` Kernel Verifier (`BandV2.lean` + `BandV2Sound.lean`) & Frontier Probing

`BandV2` formalizes the full Rust `band_opt.rs` abstract interpreter directly in Lean 4 — adding `MidEvenShifted` (`EvenFree`), `MidLoose` (`FR=1`, `H_lo = K + 4`), `checkPSureWin2`, `checkTopQuietAll2`, and `checkBandBaseInverse2` (with killed horizontal/diagonal lines across paired odd columns), plus **4.8× Lean 4 kernel checking optimizations** (`List`-based `eqCols2`/`eqColsRev2`/`looseColsMaskList`, structural recursion `allTopFull2Aux`/`hasPlayable2Aux`, fast-zero shortcuts, and `:= Eq.refl true` shards).

- **Dual-Verified `BandV2` Odd-Height `¬SecondWins` Frontier (`band-export-v2`):**
  - **`7×(3+2m+0)` `¬SecondWins` (`open col 3`, `+EF +FR=1 +TQA +BI`):** **PROVED & LEAN 4 DUAL-VERIFIED** (`Band7x3m0FirstCert.lean`, **82,102** states, 32 shards; Rust search `38.04s` / `8.03M` nodes locally, exhaustive concrete replay across `163.1M` `7×7` paths; 71/71 Lean modules verified by official `leanchecker` in `84s` + independent `slean` in `58s`!).
  - **`6×(3+2m+0)` `¬SecondWins` (`open col 2`, `+EF`, `FR=0`):** **PROVED & LEAN 4 DUAL-VERIFIED** (`Band6x3m0FirstCert.lean`, **17,837** states, 8 shards; `8.02s` locally).
  - **`5×(3+2m+0)` `¬SecondWins` (`open col 0`, `+EF +BI`, `FR=0`):** **PROVED & LEAN 4 DUAL-VERIFIED** (`Band5x3m0FirstCert.lean`, **1,430** states, 2 shards; `0.25s` locally).
  - **`W = 8..12` `K = 3, T = 0` `¬SecondWins` Phase-Transition Sweep (`c4pl-band-w8-12`, 32-vCPU / 256 GB `n2-highmem-32` Spot, `5.62B` nodes, `57.5m`, ~\$0.38):**
    - **`8×(3+2m+0)` (`open=3`, `517.3M` nodes):** **`DISPROVED`** in `BandV2` (`r1, r2, r5` proved; `r3, r4, r6` disproved).
    - **`9×(3+2m+0)` (`open=4`, `1.20B` nodes):** **`DISPROVED`** in `BandV2` (`r1, r2, r3, r4` all disproved; `r0: 143k/4.8k`).
    - **`10× / 11× / 12×(3+2m+0)` (`1.2B / 1.2B / 1.5B` nodes):** `BUDGET` (`root pn = 633k / 349k / 309k`, `113–149 B/state`, 0 disproofs on `W = 11, 12`). Confirms the sharp **`W = 7` flank-width phase transition** for `K = 3, T = 0` (`W ≤ 7` leaves flanks of width `≤ 3 < 4`; `W ≥ 8` exposes width-4 flanks — see [`THEORY_AND_EXPERIMENTS.md`](THEORY_AND_EXPERIMENTS.md)).
- **Wave 5B Genoa Spot (`c2340ed`, `Exact MidOdd + MidLoose Parity`, `c3d-highmem-16`, `us-east1-b`, 29m, ~\$0.145, `3.2B` total Band nodes):**
  - **`6×(4+2m+2)` `SecondWins` (all even $H \ge 10$):** survived **`200M` nodes** (`60s`, `2.90M n/s`, `5.8 GB` RSS) with **zero disproofs** across all 3 symmetric openings (`c0..c2 dn = 7.4k / 5.0k / 4.4k` — **64× deeper** than `6×(2+2m+4)`!).
  - **`7×(5+2m+2)` `¬FirstWins` (open odd $H \ge 15$):** survived **`1.50B` nodes** (`385.5M` unique states, `34.2 GB` RSS = **`88.7 B/state`**) with **zero disproofs** (`c0..c3 dn = 65.5k / 40.7k / 25.2k / 5.2k`, peak `c3 dn = 28.6k`).
  - **`8×(4+2m+2)` `¬FirstWins` (open 8-col even $H \ge 10$):** ran **`1.50B` nodes** (`237M+` states, `34.2 GB` RSS) with **zero disproofs** and **`c3 dn` peaking at `11,051`** (**3.20× stronger** than our pre-upgrade `2.00B`-node Genoa run's `3,454`!).
- **`8×(2+2m+2)` `¬FirstWins` (200M Genoa probe):** `c3` survived **7.1× deeper** (`6.16M → 43.6M` nodes), `c2` to `148.8M`, `c1` to `161.1M` before disproving — definitively confirming `K = 4, T = 2` (`8×(4+2m+2)`) as the minimal `w = 8` Band geometry!
- **Earlier Multi-Region Cloud Spot Frontier & Pareto Runs ([`PARETO_REPORT.md`](PARETO_REPORT.md)):**
  - `c3d-standard-16` (`800M` nodes, `~$0.03`): reached **2.70M nodes/s** (~35–45B nodes/\$1) and confirmed `FR=1` strictly Pareto-dominates `FR=0` (~2× `dn`, -39% to -45% `pn`).
  - Two parallel `c3d-highmem-16` VMs (`4.18B` nodes in ~15 min, `~$0.15` total) with 64-byte cache-line `PackedBandKey` (`82.1 B/state`): **`7×(3+2m+2)`** definitively **DISPROVED** on all 4 openings in `77.5s` (`183.2M` nodes).

## Repository Layout

- `crates/c4pl-core/` — `C4Lang` AST, bitboards, exact Rust mirror of `LeanC4PL/Typecheck.lean`, and unit/negative tests
- `crates/c4pl-oracle/` — Local `Duel` solver, compositional `Frame`/`Handoff`/`Exchange` synthesizer, exact solver (with fail-soft alpha-beta TT bounds)
- `crates/c4pl-miner/` — Strategy DAG compressor and rule miner (`GATE3_REPORT.md`)
- `crates/c4pl-export/` — Sharded Lean 4 proof emitter
- `crates/c4pl-cli/` — CLI (`diff-test`, `translate`, `translate-draw`, `mine`, `solve-draw`, `ab-bench`, `ab-frontier`, `ab-gap-mine`, `finite-bench`, `finite-frontier`, `band-discover`, `band-export-opt`, `band-export-draw`, `band-v2-probe`, `band-export-v2`, `band-first-export-par`, `band-ablation`, `band-seven-full`, `band-verify-fr1`, `band-verify-first`, `band-gap-mine`, `band-8-attack`, `band-first-attack`, `band-pareto`, `dfpn-probe`, `window-probe`) + `victor.rs` Allis set-cover oracle
- `lean/Connect4/Rules.lean` — Unchanged TCB rules (MIT, upstream `vjeux/slean-connect4`)
- `lean/LeanC4PL/` — Formal `C4Lang` typechecker, soundness proof, two-ended `Band` + `BandV2` calculi (`Band.lean`, `BandV2.lean`, `BandV2Sound.lean`), differential tests, certified exports (`Band4xAllDrawCert`, `Band5x3m0FirstCert`, `Band6x3m0FirstCert`, `Band7x3m0FirstCert`, etc.), and `AuditAll.lean`
- `THEORY_AND_EXPERIMENTS.md`, `RECON.md`, `GATE3_REPORT.md`, `PARETO_REPORT.md`, `LICENSE` — Theory/DSL/experimental log, recon notes, Gate 3 report, Spot Pareto & frontier report, MIT license & upstream attribution

## Verification

```bash
# Rust workspace build & regression tests (18/18 incl. BandV2 invalid-cert rejections, BandBaseInverseMu & BandCross2x2)
cargo build --release --workspace
cargo test --workspace --release

# Exhaustive concrete-board soundness replay (Second-player 4x8..6x8 & First-player 4x7..7x7)
./target/release/c4pl-cli band-verify-fr1
./target/release/c4pl-cli band-verify-first

# Controlled T=0 vs T=2 matched-exact-row ablation
./target/release/c4pl-cli band-ablation

# Lean 4.36.0 build + official leanchecker & independent slean dual audit
cd lean
lake build LeanC4PL.AuditAll
ulimit -s unlimited
lake env leanchecker -j1 LeanC4PL.AuditAll
elan run vjeux/slean:v4.36.0-slean.1.22.0 lake env leanchecker -j1 LeanC4PL.AuditAll
```
