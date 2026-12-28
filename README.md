# `c4pl`: PL-Backed Connect Four Rule Discovery Engine & Certifying Lean 4 Translator

A Programming-Languages-backed Connect Four strategy discovery engine (Rust) paired with a one-time, kernel-verified Lean 4 soundness proof (`LeanC4PL`) targeting the unchanged `Connect4/Rules.lean` TCB from [`vjeux/slean-connect4`](https://github.com/vjeux/slean-connect4) (pinned commit `56ae4a624ddc819bc0832e8965e3a4a851dec33f`).

Every exported theorem passes **both** official Lean 4.36.0 (`leanprover/lean4:v4.36.0`) `leanchecker` **and** independent `slean` (`vjeux/slean:v4.36.0-slean.1.22.0`) with `#print axioms` strictly in `{propext, Classical.choice, Quot.sound}` — zero `sorry`, zero `native_decide`, zero custom axioms.

## Dual-Engine PL-Backed Architecture

`c4pl` pairs a **one-time kernel-verified Lean 4 soundness layer** (`LeanC4PL`) with two specialized Rust search engines — both targeting the unchanged `Connect4/Rules.lean` TCB (`sha256: a2e1cb29...`) and passing both official `leanchecker` and independent `slean`:

| Layer | **Finite Row×Col Engine** (`fast_ab.rs` + `dfpn.rs`) | **Infinite-Height Band Engine** (`band_opt.rs` + `Band.lean`) |
|---|---|---|
| **Target** | Exact finite `W × H` boards (`W·(H+1) ≤ 127` bits, covering **14 / 20** open boards in `4–12 × 4–12`) | All heights $H(m) = K + 2m + T$ ($\forall m \ge 2$) simultaneously |
| **Formal Calculus** | `C4Lang` (`ClaimEven`, `Pair`, `Switch`, `TooLate`, `SafePairs`, `Steady`, `Duel`, `Frame`, `Handoff`, `DagTree`, `Mirror`) | Two-ended symbolic `Band.lean` ($K$ bottom + $2m$ middle + $T$ top, `TopClaimEven`, `eqColsRev`) |
| **Search & Memory** | Lock-free Lazy-SMP zero-window Alpha-Beta (`ABTT`) & cooperative `df-pn` (`PackedTT`) at **8 B/entry** (8B slots / 64 GB RAM) | 256-shard cooperative `df-pn` (`SharedBandTT`) with 64-byte cache-line `PackedBandKey` (**82.1 B/state**) |
| **PL Pruning Mechanism** | Sound `h ≥ 4` `Mu`/`Nu` `TooLate` (`threats_safe_late`) + 2/4/6-odd `PairClaimEven` + `EqualColPair` + `rem ≤ 3` cutoffs | `+EvenFree`, `FR=1` (`H_lo = K + 4`), `TopQuietAll`, middle-boundary `p_sure` + `INNER` |
| **Proof Export** | Direct `C4Lang`-typechecked `DagTree` → Lean 4 (`extract_ab_dag` / `extract_dag`) | Sharded $O(\log N)$ balanced tree → Lean 4 (`Band*Cert.lean`) |

## Verified Wins

### 1. Finite-Board PL Wins (`fast_ab.rs`, `GATE3_REPORT.md`, `B7x6CompactCert.lean`)

- **Controlled `NoPL` vs `+C4PL` Alpha-Beta A/B (`ab-bench` / `ab-frontier`, 4 threads, identical 8B `ABTT`):**
  - **`7×4` Exact Draw:** `49.5M → 3.24M` nodes (**15.3× fewer nodes**), `15.4M → 1.14M` TT entries (**13.4× less RAM**), `13.73s → 2.00s` (**6.9× faster**).
  - **`6×5` Exact Draw:** `36.6M → 4.27M` nodes (**8.6× fewer nodes**), `14.0M → 1.43M` TT entries (**9.8× less RAM**), `8.78s → 2.00s` (**4.4× faster**).
  - **`8×4` `SecondWins`:** `NoPL` hit `160M`-node `BUDGET` (`40.0s`), while `+C4PL +Frame` **PROVED `SecondWins`** in **`6.01s`** (`21.9M` nodes, `3.65M n/s`, `40.1k` `Frame` hits) and compressed extracted Lean `DagTree` proofs by **−61.4%** (`299.9k → 115.9k` entries).
  - **`9×4` `SecondWins` (Dynamic `Frame` Decomposition + Cross-Subgame TT Transfer):** dropped from `1.056B` nodes / `417.5M` TT slots (`be06fab` Wave 1) to **`218.8M` nodes / `33.5M` TT slots** (**4.83× fewer nodes, 12.4× less RAM**, `620.3k` `Frame` hits, solved in `55.0s` on 4 devbox cores).
- **16-Core AMD Genoa Cloud Spot Wave 1 (`PARETO_REPORT.md`, 72B+ nodes on 64 GB `ABTT`, ~\$0.41 combined):**
  - Sustained **`29.3M–35.6M` nodes/sec** (~400B nodes/\$1 on Spot), proving **`8×4` `SecondWins` in `4.00s`** (`98.6M` nodes) and **`9×4` `SecondWins` in `33.00s`** (`1.056B` nodes, `32.0M n/s`, `44.4M` PL hits).
  - Pushed two open finite frontier boards through **72.0 BILLION nodes** (`14×4`: `32B` nodes / `8.29B` TT slots / `1.30B` PL hits in `18.2m`; `10×8`: `40B` nodes / `8.15B` TT slots / `1.82B` PL hits in `21.4m`), directly surfacing the AND-node-only Lazy-SMP, `rem == 3` zugzwang, and Dynamic `Frame` decomposition upgrades.
- **Compact Certified `7×6` Proof (`LeanC4PL/Exports/B7x6CompactCert.lean`):** Compresses `FirstWins 7 6` from **2,562** raw DAG entries to **1,512** verified DAG entries (**−41.0%** smaller Lean proof).
- **Automated Midgame Rule Discovery (`GATE3_REPORT.md`, `LeanC4PL/Exports/DiscoveredRules.lean`):** Across 600 sampled midgame positions from 6 corpora (`7x6`, `8x7`, `8x8`, `10x4`, `6x5`, `7x4`):
  - Reconstructed 3-col baseline (20k nodes, 300 states): **239 / 600** (39.8%) settled.
  - Reconstructed 4-col baseline (20k nodes, 300 states): **363 / 600** (60.5%) settled.
  - `c4pl` matched 4-col (20k nodes, 300 states): **384 / 600** (64.0%) settled (**+21** over matched 4-col baseline, including **+13** on `8x8` and **+7** on `8x7`).
  - Published `c4pl` (40k nodes, 600 states): **386 / 600** (64.3%) settled — **147 / 361 (40.7%)** of 3-col-unsettled positions, with 30 top ROI rules certified in Lean 4 (`Est Ops` in `GATE3_REPORT.md` are static estimates).

### 2. Infinite-Height Band Wins (`Band.lean`, `PARETO_REPORT.md`)

- **Formally Verified Two-Ended Infinite-Height Theorems (`AuditAll.lean`, 137/137 dual-verified Lean jobs):**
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

Note: At $K=2, T=0$ (2 exact rows) `5-col` and `6-col` $\neg\text{FirstWins}$ also prove (773 / 1,318 states). On 7-col full-center-column `FirstWins` (`band-seven-full`), extending the solver with exact middle-boundary wins (`K+3` odd-middle discs), `pf1` (`MidEvenShifted → K+2m-2`), and `INNER` horizontal middle wins reaches `pn=5,301, dn=71,446` at `25M` nodes on `7×(6+2m+4)`, isolating turn-taking `TEMPO` and `stuck` threat-blocking as the remaining rules needed to close it.

## Experimental `+EvenFree + FR=1` (`H_lo = K + 4`) Open-Conjecture Probes (`band-8-attack`)

The experimental Rust solver extends `Band` with even-row free moves (`MidEven -> MidEvenShifted`), `FR=1` (`MidLoose`, fixed with `H_lo = K + 4`), `FullClaimEvenNu` / `FullQuietAllNu` (firing directly from `Low(r)` and `MidLoose`), and zero-extra-RAM `p_sure` boundary/`INNER` win detection, verified by exhaustive concrete-board adversary replay on `4x8`, `4x10`, `4x9`, `4x11`, `5x8`, `5x10`, and `6x8` (`band-verify-fr1`, 14/14 checks passed). On 4 cores (`20M` nodes):

- **`8×(2+2m+2)`** (`FR=1`): `DISPROVED` on center `col 3` in 106.3s (`17M` nodes).
- **`8×(4+2m+2)`** (all even $H \ge 10$): `FR=1` baseline (`pn=33,233, 148.7s`) → **`+FullCE +FullQA +p_sure`**: **`pn=29,878` (−10.1%), `109.6s` (+36% faster, `97.7 B/state`)**, with center `col 3` reaching `dn=4,506` at 20M nodes (stronger than the pre-upgrade `2.00B`-node `c3 dn=3,454`!).
- **`7×(5+2m+2)`** (all odd $H \ge 11$, open $\ge 15$): `FR=1` baseline (`pn=32,762, 121.2s`) → **`+FullCE +FullQA +p_sure`**: **`pn=29,267` (−10.7%), `95.6s` (+27% faster, `94.2 B/state`)** — alive across all 4 symmetric openings.
- **Multi-Region Cloud Spot Frontier & Pareto Runs ([`PARETO_REPORT.md`](PARETO_REPORT.md)):**
  - `c3d-standard-16` (`800M` nodes, `~$0.03`): reached **2.70M nodes/s** (~35–45B nodes/\$1) and confirmed `FR=1` strictly Pareto-dominates `FR=0` (~2× `dn`, -39% to -45% `pn`).
  - Two parallel `c3d-highmem-16` VMs (`us-central1-a` + `us-east1-b`, `4.18B` nodes in ~15 min, `~$0.15` total) with 64-byte cache-line `PackedBandKey` (cutting RAM 2.5× down to **`82.1 B/state`**): **`7×(3+2m+2)`** definitively **DISPROVED** on all 4 openings in `77.5s` (`183.2M` nodes); **`7×(5+2m+2)`** (open odd $H \ge 15$) and **`8×(4+2m+2)`** (open 8-col even $H \ge 10$) both survived **2.00B nodes each** with zero disproofs (`513M` / `425M` unique states, `66.6 GB` / `33.3 GB` RSS).

## Repository Layout

- `crates/c4pl-core/` — `C4Lang` AST, bitboards, exact Rust mirror of `LeanC4PL/Typecheck.lean`, and unit/negative tests
- `crates/c4pl-oracle/` — Local `Duel` solver, compositional `Frame`/`Handoff`/`Exchange` synthesizer, exact solver (with fail-soft alpha-beta TT bounds)
- `crates/c4pl-miner/` — Strategy DAG compressor and rule miner (`GATE3_REPORT.md`)
- `crates/c4pl-export/` — Sharded Lean 4 proof emitter
- `crates/c4pl-cli/` — CLI (`diff-test`, `translate`, `translate-draw`, `mine`, `solve-draw`, `ab-bench`, `ab-frontier`, `finite-bench`, `finite-frontier`, `band-discover`, `band-export-opt`, `band-ablation`, `band-seven-full`, `band-verify-fr1`, `band-8-attack`, `band-pareto`, `dfpn-probe`, `window-probe`)
- `lean/Connect4/Rules.lean` — Unchanged TCB rules (MIT, upstream `vjeux/slean-connect4`)
- `lean/LeanC4PL/` — Formal `C4Lang` typechecker, soundness proof, two-ended `Band` calculus, differential tests, certified exports, and `AuditAll.lean`
- `RECON.md`, `GATE3_REPORT.md`, `PARETO_REPORT.md`, `LICENSE` — Recon notes, Gate 3 report, 4.98B-node Spot Pareto & frontier report, MIT license & upstream attribution

## Verification

```bash
# Rust workspace build & regression tests (including invalid-certificate rejections)
cargo build --release --workspace
cargo test --workspace --release

# Exhaustive concrete-board soundness replay for experimental +EvenFree +FR=1 +TQA
./target/release/c4pl-cli band-verify-fr1

# Controlled T=0 vs T=2 matched-exact-row ablation
./target/release/c4pl-cli band-ablation

# Lean 4.36.0 build + official leanchecker audit (single-threaded with larger stack)
cd lean
lake build
ulimit -s unlimited
LEAN_PATH=.lake/build/lib/lean leanchecker -j1 LeanC4PL.AuditAll
```
