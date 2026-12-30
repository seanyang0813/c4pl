# `c4pl`: Final Findings, Techniques & Conclusions

**Date:** December 30, 2026  
**Branch:** `opt/compute-efficiency`  
**Scope:** Programming-language–backed Connect Four rule discovery (`Rust`) + dual-kernel formal verification (`Lean 4` official `leanchecker` + independent `slean`) against unchanged [`lean/Connect4/Rules.lean`](lean/Connect4/Rules.lean).

---

## 1. Executive Summary

`c4pl` explored whether **compositional PL abstractions**—specifically a two-ended symbolic infinite-height calculus (`BandV1`–`BandV4`) and an Allis-style frame/combinator oracle (`RG-Frame` / `BandFrame`)—can compress Connect Four proofs far beyond raw tree search while keeping every proof machine-checked with zero trusted solver code (`{propext, Classical.choice, Quot.sound}`, zero `sorry`, zero `native_decide`).

**Bottom-line verdict:**
1. **Where PL abstraction genuinely succeeds:** Vertical height compression works dramatically. Our two-ended symbolic `Band` calculus (`K` exact bottom rows + `2m` stretchable middle band + `T` exact top rows) produced **dual-kernel Lean 4 proofs for entire infinite height families**—including complete parity-free universal draws for widths 4 and 5 (`∀ h ≥ 8, Draw 4 h`, `∀ h ≥ 10, Draw 5 h`) and infinite one-sided bounds for widths 6 and 7 (`Band6x2m2`, `Band6x3m0`, `Band7x3m0`). On tall finite boards, `RG-Frame` collapses height sensitivity (`6×12 = SecondWins` proved locally in 32s; `9×11` `pn` grew only `1.24×` over `9×9` despite `+18` cells).
2. **Where PL abstraction hits a wall (and why we are concluding here):** Once width reaches `W ≥ 8`, horizontal interaction dominates. Even with our best vertical combinators and bitboard speedups (`38K–77K n/s/thread`), pushing past the published SOTA—specifically [`vjeux/slean-connect4`](https://github.com/vjeux/slean-connect4), which already proved all boards through `7×13`, `8×12`, `9×10`, `10×7`, `11×6`, `12×5`, `13×4` using 170-thread AVX-512 / 300 GB RAM machines—becomes a 100B+ node compute grind rather than a clean algorithmic win. Cracking the remaining 20 open boards inside `12×12` or `W ≥ 8` infinite families cleanly requires a **new horizontal abstraction** (or combining lazy-gated rules + learned `pn/dn` / Expected Work Search + two-ended `Band` at `W=8..9`), not more brute-force compute.

---

## 2. Formally Certified Results (Dual-Kernel Lean 4 + `slean`)

All theorems in [`lean/LeanC4PL/AuditAll.lean`](lean/LeanC4PL/AuditAll.lean) check against untouched [`lean/Connect4/Rules.lean`](lean/Connect4/Rules.lean) under both the official Lean 4 kernel (`leanchecker`) and independent `slean`, depending strictly on `{propext, Classical.choice, Quot.sound}`:

| Category | Theorem / Artifact | Statement |
|---|---|---|
| **Core Calculus Soundness** | `LeanC4PL.Soundness` | Soundness of `C4Lang` DAG/rule typechecker (`firstWins_of_typecheck`, `secondWins_of_typecheck`, `draw_of_typecheck`) |
| **Two-Ended Band Soundness** | `Band`, `BandV2Sound`, `BandV3Sound`, `BandV4Sound` | Soundness of symbolic `K + 2m + T` height-abstracted tables with `ClaimEven`, `BaseInverse`, `BandAftereven` (`V3`), and `BandClaimOdd` (`V4`) |
| **Certified Finite Boards** | `B7x4`, `B6x5`, `B7x6CompactCert` | Compact certified proofs for `7×4 (=)`, `6×5 (=)`, `7×6 (+)` |
| **Certified Discovered Rules** | `DiscoveredRules` (30 rules) | Automatically synthesized and kernel-verified tactical/endgame rules across `6×5`, `7×6`, `8×8` |
| **Universal Width-4 Draw** | `Band4xAllDrawCert.draw_4_all_ge_8` | `∀ h ≥ 8, Draw 4 h` (combining odd & even `Band` proofs) |
| **Universal Width-5 Draw** | `Band5xAllDrawCert.draw_5_all_ge_10` | `∀ h ≥ 10, Draw 5 h` (`BandV3` `5×(6+2m)` + `BandV4` `5×(7+2m)` + `BandV2` `5×(3+2m)`) |
| **Infinite Width-6 Bounds** | `Band6x2m2Cert`, `Band6x3m0FirstCert` | `∀ m ≥ 2, ¬FirstWins 6 (2 + 2m + 2)` and `∀ m ≥ 2, ¬SecondWins 6 (3 + 2m + 0)` |
| **Infinite Width-7 Bound** | `Band7x3m0FirstCert` | `∀ m ≥ 2, ¬SecondWins 7 (3 + 2m + 0)` |

*(Additional Rust-verified experimental results without Lean export: exact `6×12 = SecondWins (-)` in 32s / 6.60M nodes; exact `9×5 = FirstWins (+)` in 44s / 13.0M nodes; exact infinite `6×(5+2m+2)` `r5` proved in 25.9s and `r3` in 17.5s.)*

---

## 3. Techniques That Worked (Verified Sound + Measured Speedups)

Every combinator added to the solver was stress-tested against `ExactSolver` minimax / concrete replay fuzzers (zero counterexamples allowed) and gated on apples-to-apples `% win` benchmarks:

1. **Two-Ended Symbolic Infinite-Height Calculus (`BandV1` → `BandV4`):**
   - Represents an infinite family `W × (K + 2m + T)` (`∀ m ≥ 2`) in a finite abstract state: exact bitboards for the lowest `K` rows and highest `T` rows, plus compact per-column middle-band parity/usage descriptors (`Low`, `MidLoose`, `MidUsed`, `Top`).
   - Adding just two zero-state-bit leaves—**`BandAftereven`** (`BandV3`) and **`BandClaimOdd`** (`BandV4`, singleton odd-column cascade)—was the minimal extension needed to close `∀ h ≥ 10, Draw 5 h`.
2. **Exact `m = 1` Symbolic Refuter (`BandRefute` v3, commits `266e511` → `7db8c0f`):**
   - Moving exact `m = 1` refutation into `eval_and_terminal` with TT-first lookup, full multi-column `Aftereven`, O(1) stacked vertical double-threat (`att_th << 1`), `ColBand2::MidUsed`, and `BandFrame win=true` threat-column scoring (verified `1,661/1,661` against exact minimax):
   - **`6×(5+2m+2) open=1`:** **`r3` `28.38s → 17.45s` (−38.5%)**; **`r5` `59.93s → 25.90s` (−56.8%, 2.3× faster)**.
3. **Compositional Allis Combinators inside `RG-Frame` (`Static(F2)` / `Static(F1)`):**
   - `Multi-Col Aftereven`, `EvenPairInverse (Cross2×2)`, `Double EvenPairInverse`, `EvenHighInverse (2×4)`, `DoubleHighInverse (shift=2, rem≥5)`, `Parity-Preserving Aftereven Un-Stop`, and **`OddThreatPair`** (`0b01186`: `881/881` exact minimax verified; **−8.3% `pn` on `7×12`**, **−2.1% `pn` on `9×11`**).
4. **Gravity-Monotonic `Aftereven` Dedup & `W ≥ 9` Unlock (`71f809d`):**
   - Fixing hardcoded `k ≤ 6` / `n_odd ≤ 9` limits to `≤ 12` unlocked `W = 9..12` boards.
   - Proving that only the lowest empty cell per column matters for `Aftereven` line-killing (`l &= !col_masks[c0]`) eliminated redundant tall-board scans: **`9×11 first@4` (1T 2M nodes): `55.01s → 39.01s` (+41.0% faster; `32.01s` / +71.9% with `C4PL_RG_FRAME=3`)**.
5. **`df-pn` `1 + ε` Tuning (`b3e2623`) & `u128` Single-Word Bitboards:**
   - Tightening df-pn's threshold inflation from `+50%` to `+12.5%` (`EPS_SHIFT=3`) reduced thrashing on wide trees.
   - `u128` bitboards (`W*(H+1) ≤ 127`) cover 14 of the 20 wide `W ≥ 9, W + H ≥ 18` boards natively without multi-word overhead.
6. **Exact-Oracle Soundness Fuzzing as a Mandatory Gate:**
   - Testing every new rule against `ExactSolver` / concrete replay immediately caught subtle edge-case bugs (e.g., cumulative node-cap exhaustion masking hits, cross-column carry, odd-column parity inversion) before any search results were trusted.

---

## 4. What Failed or Didn't Pay Off (Negative Results)

Equally important are the ideas we built, measured, and cleanly rejected or disabled:

1. **The `W = 7` Flank-Width Phase Transition (`K = 3, T = 0` Infinite Bands):**
   - Center openings on `W ≤ 7` leave flanks of width `≤ 3 < 4`, preventing independent horizontal 4-in-a-rows in the bottom 3 rows (`W = 4..7` all proved).
   - At `W = 8` and `W = 9`, a flank has width `≥ 4`, giving Opponent independent bottom-zone horizontal threats—**both `W = 8` and `W = 9` formally disproved** at `K = 3, T = 0` (`517M` and `1.20B` nodes).
2. **`SplitFrame` v1 & v2 (Horizontal Seam-Wall / Closed-Barrier Decomposition):**
   - Soundness-verified (`2,026/2,026` exact minimax hits, 57 new hits over `RG-Frame` on small boards), **but failed on wide tall boards:**
     - `v1` (`b ≥ 3` barriers) always crossed the contested center column on `W = 9`, causing **`+41.6%` wall-time slowdown** with `0%` node reduction on `9×5`.
     - `v2` (`b ∈ {0,1,2}` Seam-Wall + closed `b ≥ 3`) cut overhead to `+2.3%`, but scored **0 hits in 2M nodes on `9×11`** because filling an 11-high column to form a full seam wall almost never occurs in the upper 25 plies. Disabled by default (`C4PL_SPLIT_FRAME=0`).
3. **Heavy Inner Loops in `BandRefute` (`HighInverse` / `EvenPairInverse`):**
   - Added too much per-node latency inside `eval_and_terminal`; stripping them while keeping O(1) stacked vertical double-threats + `MidUsed` + multi-col `Aftereven` delivered a net **−57% wall-time win**.
4. **Deeper Static `F1` (`C4PL_RG_F1=5`):**
   - Slowed `9×11` from `39s → 66s` with fewer oracle hits than `F1 = 4`.
5. **`dn`-Weighted df-pn Child Prioritization (`C4PL_DFPN_BIAS=1..4`):**
   - Full exact-solve A/B on `6×12 second` showed **`+23%` to `+44%` worse** node counts than pure df-pn (`BIAS=0`: `6.60M / 32.0s` vs. `8.14M–9.51M / 37–43s`); reverted cleanly.
6. **Board-Size-Generic AlphaZero Exploration (`notebooks/c4pl_generic_alphazero_gpu.ipynb`):**
   - Built and ran a variable-size fully-convolutional ResNet on Colab GPU to explore board-agnostic opening intuition. Useful for qualitative pattern exploration, but neural policy/value alone does not yield compact formal proof rules without coupling directly into search (e.g., leaf `pn/dn` initialization or Expected Work Search).

---

## 5. Literature SOTA Calibration & True Open Frontier

Calibrating honestly against Tromp, Steininger, `wugang6812`, and [`vjeux/slean-connect4`](https://github.com/vjeux/slean-connect4):

- **Already formally proved in Lean 4 by `vjeux/slean-connect4` (170-thread AVX-512, 200–300 GB RAM):**
  - All `W + H ≤ 16`, plus **`7×11 (=)`, `7×12 (+)`, `7×13 (=)`, `8×10 (-)`, `8×11 (+)`, `8×12 (-)`, `9×8 (+)` (col 3), `9×9 (+)` (col 4), `9×10 (+)` (col 3), `10×7 (+)`, `11×6 (+)`, `12×5 (+)`, `13×4 (-)`**, plus infinite `w ≤ 6` (all heights), `w = 7` (even heights `≥ 6`), `h = 2` (all widths), and endless boards.
- **What remains genuinely OPEN (as of Dec 2026):**
  1. **20 finite boards inside `12×12`:** `9×11, 9×12, 10×8..10×12, 11×7..11×12, 12×6..12×12` (even `slean-connect4`'s 170-thread runs stopped after 12–24h / 100B–252B nodes on `11×7`, `12×6`, `10×9`, `9×12`, `10×8`, and `9×11`).
  2. **ALL infinite-height families for `W ≥ 8`** (`8×(2m+k)`, `9×(2m+k)`, …).
  3. **`7×(odd ≥ 15)`** (`Draw` vs. `FirstWins`; `¬SecondWins` is proved) and **`h = 3, w ≥ 13`**.

---

## 6. Key Lessons for Future Work

If anyone picks up this frontier later, four specific insights stand out from combining our experiments with `slean-connect4`'s results:

1. **Lazy oracle gating beats eager evaluation:** Running heavy frame/group rules eagerly at every node costs ~2–4× wall time; calling expensive rules only after `S1 = 2` (win) / `S2 = 64` (loss) visits (as in `slean-connect4`) preserves pruning while restoring raw throughput.
2. **Learned `pn/dn` initialization & Expected Work Search (`arXiv:2405.05594`):** Initializing df-pn leaves to `(1, 1)` wastes 3×–5× nodes; a lightweight logistic/neural prior (and weighting proof-work by win probability) is far more effective than ad-hoc df-pn `dn`-bias formulas.
3. **Two-ended infinite bands (`K` bottom + `2m` middle + `T` top) for `W = 8` and `W = 9`:** `slean-connect4`'s one-ended `heights/search` failed on `W = 8, 9` because it lacked top-row visibility. Our two-ended `9×(5+2m+2)` (`9×9, 9×11, 9×13, … → ∞`) probe survived 12M nodes with 0 disproofs, `r0` 8/9 closed, and a `3×` smaller root `pn` than finite `9×11`—making two-ended `Band` + lazy gating + learned `pn/dn` the cleanest non-brute-force attack on `W ≥ 8`.
4. **The missing mathematical primitive is horizontal abstraction:** Vertical parity (`ClaimEven`/`Aftereven`/`Band`) solves height scaling, but no known rule cleanly decomposes wide boards horizontally (`SplitFrame` showed full-column walls are too rare in upper plies). Cracking `W ≥ 10` without massive clusters requires a compositional **strip/automaton invariant** that works across partially filled columns.
