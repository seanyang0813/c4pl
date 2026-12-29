# `c4pl`: Theory, DSL Architecture, Infinite vs. Finite Proofs, and Experimental Log

This document explains **why `c4pl` uses a Programming-Languages (DSL) + abstract-interpreter architecture**, how **finite proofs** and **infinite-height (`Band` / `BandV2`) proofs** work and differ, what forcing patterns exist in Connect Four, and the complete **experimental record** (both wins and negative results) that shaped the engine.

---

## 1. Why a DSL + Search + Lean 4 Interpreter Architecture?

### The Core Tension in Formally Verified Game Solving
When you try to formally prove Connect Four theorems in Lean 4 against an unchanged ruleset (`Connect4/Rules.lean`, `sha256: a2e1cb29...`), two opposite forces collide:

1. **Raw game trees explode exponentially.** Even on a modest `7×6` board (`4.5 × 10¹²` reachable positions), storing every concrete move-by-move reply in a Lean proof term produces massive DAGs that take minutes to hours to typecheck—and for wider boards (`8×7`, `9×8`, `10×8`) or tall boards (`7×15`, `7×∞`), raw concrete trees become completely infeasible.
2. **Ad-hoc solver heuristics cannot be trusted by Lean 4.** In a normal C++/Rust game engine, you can add aggressive pruning rules (parity tricks, threat-space search, strategic patterns). In a formally verified prover, **every pruning rule used during search must also be justified to the Lean 4 kernel**—otherwise the solver finds a "proof" that Lean cannot check.

### The PL Solution: Mirror Abstractions in Both Search and the DSL
Instead of hardcoding search heuristics in Rust and hoping to expand them back into concrete game trees later, `c4pl` treats Connect Four strategies as **programs in a typed domain-specific language (DSL)**:

```text
  [ Rust Search Engine ]  ──discovers──▶  [ Compact Strategy Program / Table ]
   (fast_ab / dfpn /                       (C4Lang DAG or BandV2 Table)
    SharedBandTT)                                       │
         │                                              ▼
    Uses exact same                          [ Lean 4 Typechecker / Checker ]
    sound leaf oracles                       (check / checkTable2 = true)
                                                        │
                                                        ▼ (one-time soundness theorem)
                                             [ Connect4/Rules.lean Theorem ]
                                             Verified by leanchecker + slean
```

**Why "promoting" an abstraction into the DSL (not just the solver) is decisive:**
1. **Faster search:** Leaf oracles terminate subtrees 6–20+ plies before the board fills, cutting search nodes by **10×–69×** on finite boards and collapsing **infinitely many heights** into one finite DAG on infinite boards.
2. **Dramatically smaller certificates:** Instead of expanding a closed subtree into thousands of concrete replies, the exported Lean proof emits a **single leaf tag** (e.g., `BaseInverse [(2, 3)]`, `TopQuietAll`, `PSureWin`, `SafePairs`, or `Frame`).
3. **One-time soundness proof, reusable forever:** We prove a rule sound *once* in Lean 4 (`Soundness.lean`, `Band.lean`, `BandV2Sound.lean`). Every future board or infinite family proved using that rule checks via pure `Eq.refl true` kernel reduction with **zero edits to the TCB** and axioms strictly in `{propext, Classical.choice, Quot.sound}`.

### How Leaf Checking Works (Rust vs. Lean 4)
A common question is: *"During search, does the solver call Lean to check leaves?"*
**No**—calling Lean inside the search loop would be $10^6\times$ too slow. Instead:
1. **Inside Rust search:** Every leaf oracle (`TooLate`, `Victor`, `Frame`, `TopClaimEven`, `BandBaseInverse`, `PSureWin`) runs in nanoseconds on `u128` bitboards.
2. **Pre-formalization verification:** Before we ever formalize a new rule in Lean 4, we stress-test it in Rust against `ExactSolver` (for finite rules) or **exhaustive concrete-board adversary replay** across real concrete heights `H = K + 2m + T` (for infinite rules). This caught subtle soundness bugs (like the `H_lo = K + 3` seam diagonal bug below) in seconds at \$0.
3. **Exact bit-for-bit Lean mirror:** Once an oracle proves its worth in controlled A/B benchmarks, we write its **exact bitwise mirror** in Lean 4 (`Typecheck.lean` / `BandV2.lean`), prove its soundness theorem against `Connect4/Rules.lean`, and export Rust's winning strategy table into Lean.
4. **Dual-kernel certification:** Every final `.lean` certificate is compiled and checked by **both** official Lean 4 (`leanprover/lean4:v4.36.0` `leanchecker`) **and** independent `slean` (`vjeux/slean:v4.36.0-slean.1.22.0`).

---

## 2. How `c4pl` Differs from `slean-connect4`

| Dimension | `slean-connect4` | `c4pl` |
|---|---|---|
| **Primary representation** | Concrete board-state DAGs + targeted finite strategic rules | Typed strategy DSL (`C4Lang`) + symbolic infinite-height abstract interpreter (`Band` / `BandV2`) |
| **Board scope** | Individual finite `W × H` boards (e.g. `7×6`, `7×11`, `7×13`) | Both **finite `W × H` boards** AND **universally quantified infinite families** `∀ m ≥ 2, W × (K + 2m + T)` |
| **Decomposition** | Per-board search | **Dynamic horizontal `Frame` decomposition** (splits a wide board into independent sub-boards) + **vertical `Band` decomposition** (splits height into bottom + symbolic `2m` pipe + top) |
| **Certification target** | `Connect4/Rules.lean` | **Exact same unchanged `Connect4/Rules.lean`** (`sha256: a2e1cb29...`), verified by both `leanchecker` and `slean` |

Notice that `c4pl` exploits the **structural geometry of Connect Four itself**—gravity, vertical 2-row parity (`ClaimEven`), 4-in-a-row line locality (no line spans more than 4 consecutive rows or columns), and horizontal independence (`Frame`)—both on finite boards and across infinite height families.

---

## 3. ELI5: What Is the Infinite-Height "Symbolic Interpreter"?

Suppose you want to prove that on a 7-column board, **Second player never wins** for height `7×7`, `7×9`, `7×11`, `7×13`, `7×15`, ..., all the way to `7×1,000,001` (`∀ m ≥ 2, ¬SecondWins 7 (3 + 2m)`).

You obviously cannot play out a million different heights one by one. So instead, we slice any tall board of height `H = K + 2m + T` into **three zones**:

```text
  ┌─────────────────────────┐  rows K+2m .. K+2m+T-1
  │   TOP ZONE (T rows)     │  ← tracked stone-by-stone (exact bitboard)
  ├═════════════════════════┤  seam at row K+2m
  │                         │
  │   MIDDLE BAND (2m rows) │  ← NOT tracked stone-by-stone!
  │   (arbitrary even 2m,   │     Compressed into 5 finite column states:
  │    m = 2, 3, 4, ..., ∞) │     MidEven, MidOdd, MidLoose, MidEvenShifted, MidUsed
  │                         │
  ├═════════════════════════┤  seam at row K
  │  BOTTOM ZONE (K rows)   │  ← tracked stone-by-stone (exact bitboard)
  └─────────────────────────┘  rows 0 .. K-1
```

**ELI5 intuition (like mathematical induction over height):**
- Think of the middle `2m` rows as an **accordion pipe** of even height (`4, 6, 8, ..., 2m` rows).
- Whenever Opponent drops a stone inside the accordion pipe, Defender immediately answers right on top of it (`ClaimEven`: Opponent gets the lower square of a 2-row pair, Defender gets the upper square).
- Because a 4-in-a-row can never be more than **4 rows tall**, a threat inside the bottom zone can reach at most **3 rows into the middle** (`K..K+3`), and a threat inside the top zone can reach at most **3 rows down into the middle** (`K+2m-3..K+2m-1`).
- And what about a horizontal 4-in-a-row *purely inside* the middle pipe?

### The Secret Weapon: The Line-Below Theorem
Why can't Opponent just build a horizontal 4-in-a-row on some even row inside the middle pipe (`K`, `K+2`, `K+4`, ...)?
- In every normal `MidEven` / `MidOdd` column, **Defender's stone sits directly underneath every Opponent stone inside the middle pipe**.
- By gravity, if Opponent ever completes a 4-in-a-row where all 4 squares sit directly on top of Defender stones, then **all 4 Defender stones underneath were ALREADY on the board**—meaning **Defender ALREADY won with a 4-in-a-row one row lower before Opponent could even drop the 4th stone!**
- Therefore, the symbolic interpreter ONLY has to verify that Opponent has no 4-in-a-row passing through an **unsupported square** (row `0`, two stacked Opponent stones, or a `MidLoose` row-`K` cell) in the finite bottom window (`0..K+3`) or finite top window (`0..T+2`).

One **finite** verified state table in `BandV2` therefore acts as a **uniform inductive proof** covering **infinitely many concrete boards simultaneously**.

---

## 4. Infinite Proofs vs. Finite Proofs: What Each Unlocks

| Aspect | Finite Proof (`C4Lang` / `fast_ab` / `dfpn`) | Infinite Proof (`Band` / `BandV2`) |
|---|---|---|
| **Statement proved** | Exact outcome on one board: `FirstWins W H`, `SecondWins W H`, or `Draw W H` | Universal theorem across infinitely many heights: `∀ m ≥ 2, ¬SecondWins W (K+2m+T)`, `¬FirstWins ...`, or `Draw ...` |
| **Example certified result** | `FirstWins 7 6` (`B7x6CompactCert.lean`, 1,512 DAG entries); `FirstWins 8 7` (916.7M nodes) | `∀ m ≥ 2, ¬SecondWins 7 (3+2m)` (`Band7x3m0FirstCert.lean`, 82,102 states); `∀ h ≥ 8, Draw 4 h` (`Band4xAllDrawCert.lean`) |
| **Key leaf oracles** | Allis's 9 rules (`Victor`: `ClaimEven`, `ClaimOdd`, `Base/Low/HighInverse`, `Aftereven`), `TooLate`, dynamic `Frame` split | `TopClaimEven`, `BandBaseInverse` (exact killed-line matching up to `W = 12`), `TopQuietAll`, `PSureWin` (`INNER`), `MidLoose` (`FR=1`), `MidEvenShifted` (`EvenFree`) |
| **When it shines** | Exact values on low-to-medium finite boards (`H = 4..8`), or proving exact `FirstWins`/`SecondWins` when heights are tightly coupled | Settling entire vertical columns of the `W × H` grid (`H → ∞`) in one shot; proving `¬SecondWins` / `¬FirstWins` / `Draw` across open heights (`7×15+`, `8×7+`, `9×11+`, `10×9+`, `11×7+`, `12×7+`) |
| **Fundamental limitation** | Must re-solve every height `H` individually; state space explodes with `H` | Abstract over-approximation: if `K` is too small (e.g. `5×(4+2m+0)`), the abstract game can falsely lose even when concrete boards draw; proves `¬SecondWins` much more easily than `FirstWins` on wide boards |

### How Infinite Theorems Help Finite Boards
1. **Immediate finite corollaries for free:** `Band7x3m0FirstCert` (`∀ m ≥ 2, ¬SecondWins 7 (3+2m)`) immediately yields kernel-verified `¬SecondWins` for `7×7`, `7×9`, `7×11`, `7×13`, AND every previously open taller odd board `7×15, 7×17, ..., 7×∞`. Similarly, `Band4xAllDrawCert` settles `Draw 4 h` for **every** integer `h ≥ 8` (both even and odd!).
2. **Half of a full `Draw` proof:** Proving `Draw W H` requires two halves: `¬FirstWins W H` AND `¬SecondWins W H`. Whenever an infinite theorem settles one half for all `H ≥ H₀`, any finite board in that family only needs the opposite half.
3. **Where finite solvers are still irreplaceable:**
   - Boards below the band threshold (`H < K + 4`, e.g., `H = 4, 5, 6`).
   - Exact `FirstWins` vs. `Draw` separation when `BandV2` proves `¬SecondWins` (knowing Second cannot win leaves `FirstWins` vs. `Draw` open unless you also prove `FirstWins` or `¬FirstWins`).

---

## 5. Why Some Positions & Widths Solve Exponentially Faster

### Are These Forcing Patterns Known?
- **On finite boards: mostly known since Victor Allis (1988).** Allis's 9 rules (`Claimeven`, `Baseinverse`, `Vertical`, `Aftereven`, `Lowinverse`, `Highinverse`, `Baseclaim`, `Before`, `Specialbefore`) capture the core defensive/parity structure of `7×6`.
- **On infinite-height bands: mostly new.** Lifting Allis's ideas without a fixed ceiling required new height-parametric rules (`MidEvenShifted`, `MidLoose` `FR=1`, exact `MidOdd` parity split, `BandBaseInverse` across `Low`/`MidOdd`/`Top`, `pSure + INNER`, and `BandCross2x2`).

### Why Certain Boards Collapse Almost Linearly
1. **Forcing threat chains (narrow branching):** When a player threatens an immediate 4-in-a-row, the opponent has **1 forced reply** instead of `W` legal moves. A 10-ply forcing tactical line explores ~10 nodes instead of $W^{10}$. Tall narrow boards (like `5×12`) have tight column interaction and frequent vertical/diagonal threats, creating long forcing corridors.
2. **Parity / zugzwang lock-in:** Once every column has even remaining height (`ClaimEven`), the entire remaining game above the current height collapses to a single O(1) bitboard check.
3. **Why wider `BandV2` (`K=3, T=0`) center replies showed *higher* `dn/pn` ratios (`W = 8..12`):**
   - In our local `6M`-node center-first probes (`K=3, T=0`, `¬SecondWins`), `dn/pn` climbed monotonically with width: `9×3` (`4.0×`) → `10×3` (`11.5×`) → `11×3` (`13.3×`) → `12×3` (**`64.4×`**!).
   - **Structural reason:** On `K=3, T=0`, every untouched column starts with odd height `3`. A center opening creates two wide flanks with abundant odd columns for **`BandBaseInverse` exact matching** to pair off and kill bottom-row threats—so individual center-reply subtrees prove easily, even though the full width has more distinct opponent replies (`r0..r5`) to close overall.

---

## 6. Complete Experimental Record (Wins, Ablations, and Negative Results)

### A. Major Confirmed Wins (Adopted in Production)

| Experiment | Baseline | Upgraded Engine | Measured Impact |
|---|---|---|---|
| **Finite `7×4` & `6×5` Draw (`ab-bench`)** | Plain Alpha-Beta (`NoPL`) | `+C4PL +Frame +Victor` | **`19.1×`** fewer nodes on `7×4` (`49.5M → 2.59M`); **`11.7×`** on `6×5` (`36.6M → 3.14M`) |
| **Finite `9×4` `SecondWins`** | Wave 1 Alpha-Beta (`1.056B` nodes, `417.5M` TT) | `df-pn + ClaimOdd + Aftereven + TSS` | **`54.2×`** fewer nodes (`19.48M`), `128 MB` TT (`43s` locally) |
| **Finite `7×6` `FirstWins`** | Wave 2 Alpha-Beta (`867.3M` nodes, `35.0s` Genoa) | `df-pn + ClaimOdd + Aftereven` | **`69.1×`** fewer nodes locally (`12.56M`); **`3.00s`** on 16-core Genoa (**11.7× faster**) |
| **Finite `10×4` `SecondWins`** | Wave 2 Alpha-Beta (`7.22B` nodes, `262s`) | `df-pn + TSS + Victor` | **`23.4×`** fewer nodes (`309.1M`, `63.0s` Genoa) |
| **Finite `8×7` `FirstWins` (56 cells)** | Timed out in Alpha-Beta | `df-pn + ClaimOdd + Aftereven` | **PROVED in `212.0s` (3.5 min)** (`916.7M` nodes, `99.8M` direct oracle hits) |
| **Two-Ended (`T=2`) vs. Bottom-Only (`T=0`)** | `4×(5+2m+0)` (`4,967` states, `1.86s`) | `4×(3+2m+2)` (matched 5 exact rows) | **`5.9×`** smaller Lean proof (`839` states, `0.35s`); unlocked `5×even` & `6×even` |
| **`BandV2` (`+EvenFree +FR=1 +ExactBI`)** | `Band` v1 (could not prove `7×odd`) | `BandV2` (`BandV2.lean` + `BandV2Sound.lean`) | **PROVED & dual-verified `7×(3+2m+0)`** (`82,102` states, 71/71 modules passed `leanchecker` + `slean`), plus `5×odd`, `6×odd`, and `4×(4+2m+0)` → **universal `∀ h ≥ 8, Draw 4 h`** |
| **Exact `BandBaseInverse` matching (`W ≤ 12`) + fast-zero shortcuts** | Hardcoded 3-matching heuristic (`W ≤ 8`) | Exact branch-and-bound killed-line matching + `MAX_BAND_W = 12` | **`−13.2%`** wall time on `7×3` (`38.0s → 33.0s`), **`+40.1%`** throughput on `8×3` (`144k → 202k n/s`), lossless 64-byte `PackedBandKey` |
| **Lean 4 Kernel Check Optimization** | Original `Array`/index checking | `List`-based structural recursion + fast-zero + `:= Eq.refl true` sharding | **`4.8×`** faster Lean kernel checking (`82k`-state `Band7x3m0FirstCert` checked in `84s` `leanchecker` / `58s` `slean`) |

### B. Hypotheses Tested & Rejected / Refined (Negative Results & Bug Catches)

Recording what *didn't* work is just as valuable—it stops us from bloating the Lean kernel with dead weight:

1. **`BandCross2x2` (Even-Remaining 2-Row Pairing, `band_cross2x2_plan`):**
   - *Hypothesis:* Pairing two even-remaining `Low(r)` columns on `(r, r+1)` before reverting to `ClaimEven` would accelerate even-height (`K=4`) and wide-board (`W=7..12`) band proofs.
   - *Verification:* Passed exhaustive concrete-board adversary replay across `4×8/4×10`, unified `Cross2x2 + BaseInverse` on `5×8/5×10`, and the `r+2 = k` `MidLoose` boundary on `4×7/4×9` (+ vertical `loose_k` negative test).
   - *Controlled A/B verdict:*
     - **`4×(4+2m+0)` (`K=4`):** Big win — **−39.2% nodes** (`167k → 101k`) and **−40.4% states** (`44.3k → 26.4k`).
     - **`5×(4+2m+0)` (`K=4`):** Still disproved across all openings (`open=0,1,2`) — confirms `K=4` is structurally too shallow on width 5 (`K=6` stays alive).
     - **`7×(3+2m+0)` & `8×(3+2m+0)` (`K=3, T=0`):** **−20% slower** (`37.0s → 44.6s` on `7×3`; `225k → 220k n/s` on `8×3`) because `K=3` starts with odd `rem = 3` (already handled by `BaseInverse`), while `Low(1)` hits the `loose_k` seam.
   - *Decision:* Keep `BandCross2x2` opt-in (`use_cross = false`) for future even-height (`K=4`) research; **do NOT bloat `BandV2.lean` / `BandV2Sound.lean`** for `K=3, T=0`.

2. **`9×8` Center Opening (`col 4`) Trap:**
   - *Discovery:* Wave 4 `df-pn` (`4.00B` nodes) showed `pn=229.6k > dn=69.2k` for center `open=4` on `9×8` (center is non-winning!). Switching to off-center `open=3` swung `pn/dn` by **8.9×** (`pn=83.8k < dn=225.0k` at `4.0B` nodes in Wave 5A).

3. **Critical Soundness & Scaling Bugs Caught Before Cloud / Lean Export:**
   - **`FR=1` (`MidLoose`) Seam Diagonal (`H_lo = K + 3` → `K + 4`):** Concrete adversary replay caught a real diagonal `(0, K) → (1, K+1) → (2, K+2) → (3, K+3)` through an unsupported `loose_k` square at row `K` that fell 1 row outside `H_lo = K + 3`. Fixed permanently by unifying `BandV2` on `H_lo = K + 4` (guarded by regression test `h_lo_k_plus_4_catches_fr1_loose_diagonal_reaching_k_plus_3`).
   - **Width `9..12` Reply Buffer & `allow_tqa_low` Alignment:** Lifting `MAX_BAND_W` from `8 → 12` caught hardcoded 16-element reply arrays in `SharedBandWorker` (widened to `2 * MAX_BAND_W = 24`) and ensured `band-first-export-par` sets `allow_tqa_low = false` to match `BandV2.lean::checkTopQuietAll2` bit-for-bit.
   - **Local `leanchecker` Stack Overflow (Exit 139):** Resolved by running `ulimit -s unlimited` and invoking `lake env leanchecker -j1 "<module>"` one module per call (parallelized cleanly with `xargs -P`).

---

## 7. Completed `W = 8..12` Scaling Experiment (`c4pl-band-w8-12`, 5.62B Nodes, ~\$0.38)

With `BandV2` stabilized and direct multi-core `SharedBandTT → BandV2` Lean export (`band-first-export-par`, commit `d544a4f`) verified end-to-end on `7×(3+2m+0)`, we ran all five infinite odd-height families `W = 8, 9, 10, 11, 12` (`K = 3, T = 0`, `¬SecondWins`, exact `BandV2.lean` mode) simultaneously on a single 32-vCPU / 256 GB `n2-highmem-32` Spot VM (`57m 30s` wall time, `116 GB` peak RAM, `0 B` swap, **~\$0.38 total**):

| Width (`K=3, T=0`) | Open | Nodes | Time | Speed | Unique AND States | Result & Key Replies |
|---|---:|---:|---:|---:|---:|---|
| **`W = 4..7`** | center | `≤ 8.68M` | `≤ 38s` | `244k n/s` | `≤ 2.15M` | **ALL 4 PROVED & DUAL-VERIFIED IN LEAN 4** (`Band4x3m0`..`Band7x3m0`) |
| **`W = 8`** | `3` | `517.3M` | `1,150s` | `450k n/s` | `122.3M` (`159 B/st`) | **`DISPROVED`** (`r1, r2, r5` proved; **`r3, r4, r6` disproved**) |
| **`W = 9`** | `4` | `1.20B` | `3,342s` | `359k n/s` | `256.6M` (`152 B/st`) | **`DISPROVED`** (**`r1, r2, r3, r4` all disproved**; `r0: 143k/4.8k`) |
| **`W = 10`** | `4` | `1.20B` | `2,151s` | `558k n/s` | `262.2M` (`149 B/st`) | **`BUDGET`** (`root pn=633,279`; `r3..r6` all `109k–145k / 8.7k–22.5k`) |
| **`W = 11`** | `5` | `1.20B` | `3,088s` | `389k n/s` | `266.0M` (`147 B/st`) | **`BUDGET`** (`root pn=349,317, dn=24,023`; 0 disproofs) |
| **`W = 12`** | `5` | `1.50B` | `2,414s` | `621k n/s` | `347.9M` (`113 B/st`) | **`BUDGET`** (`root pn=308,974`; `r2, r4, r5, r6` still `dn > pn`, 0 disproofs) |

### Key Structural Discovery: The `W = 7` Flank-Width Phase Transition for `K = 3, T = 0`
- For **`W = 4, 5, 6, 7`**, a center opening leaves flanks of width **`≤ 3 < 4`**, so Opponent can never build an independent horizontal 4-in-a-row inside a single flank on rows `0..2` — **all four proved and dual-verified in Lean 4**.
- At **`W = 8`** (`open=3` → right flank `4..7` has width 4) and **`W = 9`** (`open=4` → *both* flanks have width 4), Opponent gets independent 4-column bottom-zone threats, causing `K = 3, T = 0` to **formally disprove** (`W = 8` and `W = 9` both disproved!).
- **What comes next for `W ≥ 8`:** Rather than throwing more raw nodes at `K = 3, T = 0`, crossing the `W ≥ 8` infinite frontier calls for a **structural PL upgrade** — either deeper exact windows (`K = 5` / `T = 2`), **horizontal `BandFrame` decomposition** (splitting a wide infinite band across a dead/ClaimEven separator column into width-`≤ 7` sub-bands), or targeting the finite `12×12` frontier directly with `dfpn.rs` (`ClaimOdd + Aftereven + Frame`).

---

## 8. `BandV3` (`+BandAftereven`) & Universal Even-Height Width-5 Draw (`∀ h ≥ 10 even, Draw 5 h`)

Building directly on `BandV2`, **`BandV3`** ([`BandV3.lean`](lean/LeanC4PL/BandV3.lean) + [`BandV3Sound.lean`](lean/LeanC4PL/BandV3Sound.lean)) formally lifts Victor Allis's **`Aftereven`** rule into the infinite-height symbolic band calculus with zero extra state bits:
- **Rule A (`def_win`-stopped `ClaimEven` inside `Low`):** Stops any `Low(r)` column (even- or odd-remaining) early at row `sr < K` whenever `pSureLo2 | (c, sr)` forms a 4-in-a-row, removing all `Mid`/`Top` projections and turning odd-remaining columns even.
- **Rule B (Multi-cell `BandAftereven` `TooLate`):** Any Opponent threat line in `lo_lines` or `top_lines` passing strictly above every empty Defender `ClaimEven` square of some 4-cell line `L ⊆ pSureLo2 | defCeLo` is eliminated before `BaseInverse` matching.
- **Soundness certification:** Zero errors, zero warnings, zero `sorry`; all 6 top theorems (`band3_table_sound`, `band3_firstWins_all`, `band3_secondWins_all`, `band3_not_firstWins_all`, `band3_not_secondWins_all`, `band3_draw_of_tables`) depend strictly on `{propext, Classical.choice, Quot.sound}` and pass both official `leanchecker -j1` and independent `slean` `leanchecker -j1`.

### Certified Breakthroughs Using `BandV3`
| Theorem | Statement | Stats & Dual Verification |
|---|---|---|
| **`Band5x6m0FirstCert.not_secondWins_5_6_2m`** | `∀ m ≥ 2, ¬SecondWins 5 (6 + 2m + 0)` | **`101,029` states** (`branch=67,185`, `pSure=142`, `tqa=5,890`, `ae=27,812`, `open=0`, 32 shards); solved locally in `162.14s` (`70.97M` nodes @ `437.7k n/s`, `18.87M` unique AND, `2.62 GB` RSS); **67/67 modules passed both official `leanchecker -j1` (`105–180s` per uncontended wave) and independent `slean` `leanchecker -j1` (`28–143s` per wave)** |
| **`Band5xEvenDrawCert.draw_5_even_band` & `draw_5_even_ge_10`** | **`∀ h ≥ 10, h % 2 = 0 → Draw 5 h`** | Combines `InfiniteHeights.not_firstWins_5_even_all` (`Band` v1) + `Band5x6m0FirstCert.not_secondWins_5_6_2m` (`BandV3`) via `Band4xAllDrawCert.draw_of_not_wins`; strict axioms `{propext, Classical.choice, Quot.sound}`, dual-verified on both kernels |

### Next Frontier: `BandAftereven+` (`band_aftereven_plus_plan`)
To close odd width-5 (`∀ h ≥ 10, Draw 5 h`!), width-6 `FirstWins`/`SecondWins`, and width-7 `FirstWins`, we prototyped **`BandAftereven+`** (zero extra state bits, keeping `BandV3` intact): extended Rule A stops up to `sr < K + 4` (`Low(K-1) → K`, `Low`/`MidLoose → K+1/K+3`), full `MidUsed(has_q_k1 && is_lo)` odd-row win bits, `def_ce_mid` Rule B over `Mid` and `Top`, and Rule A/B inside `Top(T)` for `T ≥ 2`.

---

## 9. `BandV4` (`+BandClaimOdd`) & Complete Universal Width-5 Draw (`∀ h ≥ 10, Draw 5 h`)

Controlled ablation on **`5×(7+2m+0) ¬FirstWins`** (4 threads, 130M budget) proved that adding **one single leaf constructor**—`BandLeaf4.claimOdd (cs : Nat)` encoding the zero-bit odd-parity singleton cascade (`n_odd = 1`)—to `BandV3` is the exact minimal calculus needed to close odd width-5 (`BandAftereven+` and `allow_tqa_low` were not required!):
- **`v3co` (`BandV3 + ClaimOdd`, zero `AE+`, zero `tqa_low`):** **`ALL PROVED`** in `177.08s` (`104.59M` nodes @ `590.6k n/s`, `27.80M` unique AND, `2,594 MB` RSS).
- **`co` (`BandV2 + ClaimOdd`, no `Aftereven`):** `BUDGET` at `130M` (`206.12s`, `36.58M` unique AND, `5,197 MB` RSS; only `c2` proved).

### Architecture & Zero-Duplication Formalization
- [`BandV4.lean`](lean/LeanC4PL/BandV4.lean) adds `BandLeaf4.claimOdd (cs : Nat)` and the exact bitwise kernel checker `checkClaimOdd4` (mirroring `band_opt.rs::band_claim_odd_plan` bit-for-bit).
- [`BandV4Sound.lean`](lean/LeanC4PL/BandV4Sound.lean) proves `claimOdd4_sound` (including exact vertical 4-bit `hit 1`, `coVLo`/`coVTop` support invariants, and the `CascadeInv` inductive step) and delegates all 4 legacy `BandV3` leaves directly to `band3_table_sound` via `BandState4.toV3` / `BandInv4.toV3`—zero edits to `Rules.lean`, `Band.lean`, `BandV2*.lean`, or `BandV3*.lean`.
- All 5 public theorems (`band4_not_firstWins_all`, `band4_secondWins_all`, `band4_firstWins_all`, `band4_not_secondWins_all`, `band4_draw_of_tables`) pass both official `leanchecker -j1` and independent `slean` `leanchecker -j1` with axioms strictly in `{propext, Classical.choice, Quot.sound}`.

### Certified Breakthroughs Using `BandV4`
| Theorem | Statement | Stats & Dual Verification |
|---|---|---|
| **`Band5x7m0SecondCert.not_firstWins_5_7_2m`** | `∀ m ≥ 2, ¬FirstWins 5 (7 + 2m + 0)` | **`100,748` states** (`branch=52,541`, `pSure=32`, `tqa=216`, `ae=27,194`, `co=20,765`, 32 shards, `depth=17`, `sub_d=4`); solved locally in `216.16s` (`100.93M` nodes @ `466.9k n/s`, `26.87M` unique AND, `2.57 GB` RSS; extracted + Rust self-verified in `1.68s`); **67/67 new modules passed BOTH official `leanchecker -j1` (`O1: 45.4s`, `Chk0–2`, `O2b: 225.3s`, `O3: 187.8s`, `O4: 140.2s`) and independent `slean` `leanchecker -j1` (`S1: 27.0s`, `S2: 173.6s`, `S3: 164.1s`)** |
| **`Band5xAllDrawCert.draw_5_odd_band` & `draw_5_odd_ge_11`** | `∀ h ≥ 11, h % 2 = 1 → Draw 5 h` | Combines `Band5x7m0SecondCert.not_firstWins_5_7_2m` (`BandV4`) + `Band5x3m0FirstCert.not_secondWins_5_odd_band` (`BandV2`) via `Band4xAllDrawCert.draw_of_not_wins`; axioms strictly `{propext, Classical.choice, Quot.sound}` |
| **`Band5xAllDrawCert.draw_5_all_ge_10`** | **`∀ h ≥ 10, Draw 5 h`** | **Complete parity-free universal width-5 theorem** joining width-4 `∀ h ≥ 8, Draw 4 h`! Combines `Band5xEvenDrawCert.draw_5_even_ge_10` and `draw_5_odd_ge_11`; dual-verified on both kernels |

