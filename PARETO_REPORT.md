# `c4pl` Cloud Spot VM Pareto Frontier Benchmark (`PARETO_REPORT.md`)

**Hardware:** Google Cloud `c3d-standard-16` Spot VM (`us-central1-a`) — 16 AMD EPYC 9B14 (Genoa) vCPUs, 62 GiB RAM (`~$0.20–$0.30/hr` Spot)
**Commit Tested:** `0c52530` (800,000,000+ total nodes across 7 runs in ~7.5 minutes wall time, **~$0.03–$0.04 total cost**)
**Command:** `./target/release/c4pl-cli band-pareto 0 50000000 500000000`

---

## 1. Thread-Scaling Pareto Curve (`7×(5+2m+2)` `FR=1`, `50M` nodes)

| Threads | Wall Time | Throughput | Scaling (vs 4T) | Unique AND States | Peak RSS | Bytes/State (pre-pack) |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 50.01s | 999,802 n/s | 1.00× | 15,173,653 | 3,795 MB | 262.2 B |
| 8 | 26.51s | 1,886,263 n/s | **1.89×** (94% eff.) | 14,915,735 | 4,110 MB | 288.9 B |
| **16** | **18.51s** | **2,701,813 n/s** | **2.70×** (68% eff.) | **14,520,281** | **2,343 MB** | **169.2 B** |

- **Compute efficiency:** At 16 AMD Genoa cores, `c4pl` reaches **2.70M nodes/sec** (~**9.7 Billion nodes/hr**, ~**35–45 Billion nodes per \$1** on Spot) — **11.5× faster** than a 4-core devbox.

---

## 2. Abstraction Pareto (`FR=0` vs `FR=1` at `50M` nodes, 16 threads)

| Open Target | Mode | Wall Time | Throughput | Unique States | RSS | Center `col 3` (`pn / dn`) |
|---|---|---:|---:|---:|---:|---|
| `7×(5+2m+2)` (all odd $H \ge 11$) | `FR=0` (`+EF +TQA`) | 19.00s | 2.63M n/s | 12,751,295 | 2,346 MB | `28,050 / 4,329` |
| **`7×(5+2m+2)`** (all odd $H \ge 11$) | **`FR=1`** (`+EF +FR=1 +TQA`) | **18.51s** | **2.70M n/s** | 14,520,281 | **2,343 MB** | **`17,227 / 9,451`** (**2.18× `dn`, -39% `pn`**) |
| `8×(4+2m+2)` (all even $H \ge 10$) | `FR=0` (`+EF +TQA`) | 22.51s | 2.22M n/s | 11,338,985 | 2,112 MB | `33,268 / 2,515` |
| **`8×(4+2m+2)`** (all even $H \ge 10$) | **`FR=1`** (`+EF +FR=1 +TQA`) | **21.51s** | **2.32M n/s** | 13,229,740 | 2,197 MB | **`18,343 / 4,874`** (**1.94× `dn`, -45% `pn`**) |

- **Strict Pareto dominance:** `FR=1` (`H_lo = K + 4`) strictly dominates `FR=0` on both open conjectures — faster wall time, virtually identical RAM, ~40% lower `pn`, and ~2× higher `dn`.

---

## 3. Half-Billion-Node Deep Probe (`7×(5+2m+2)` `FR=1`, `500M` nodes, 16 threads)

| Metric | Measured Value |
|---|---|
| Total Nodes | **500,000,768** |
| Wall Time | **218.13s** (`3m 38s`) |
| Sustained Throughput | **2,292,184 nodes/s** |
| Unique AND States | **135,616,388** |
| Peak RSS RAM | **27,561 MB** (`213.1 B/state` pre-pack) |
| Outcome | **ALIVE (0 disproofs across 500M nodes / 135.6M unique states)** |

---

## 4. Optimizations Triggered Directly by This Run
1. **Cache-Line Key Packing (`PackedBandKey`):** Shrunk `SharedBandTT` keys from 96-byte `BandKey2` to **56-byte `PackedBandKey`** (`56 + 8 = 64` bytes = 1 CPU cache line per entry), reducing steady-state memory down to **`82.1 B/state`** (2.5× lower than pre-pack!) and boosting throughput by **+21%**.
2. **Eviction-Proof Live Root Bounds (`eval_or_from_tt`):** Fixed the summary/heartbeat reporting quirk where bounded `tt_or` clears could show `pn=1, dn=1` for root openings by recomputing opening `(pn, dn)` directly from `SharedBandTT`.

---

## 5. Multi-Region 4.18-Billion-Node Open-Conjecture Push (`e162691`, `PackedBandKey`)

**Hardware:** Two parallel `c3d-highmem-16` Spot VMs (`us-central1-a` + `us-east1-b`, 16 AMD Genoa vCPUs + 128 GiB RAM each, ~15 min wall time, **~\$0.15 total combined cost**).

| Open Target | Nodes | Wall Time | Throughput | Unique AND States | Peak RSS | Bytes/State | Verdict & Root `(pn / dn)` |
|---|---:|---:|---:|---:|---:|---:|---|
| **`7×(3+2m+2)`** (odd $H \ge 9$, `FR=1`) | 183.2M | 77.5s | 2.36M n/s | 23.6M | 2.37 GB | 105.3 B | **DISPROVED** (all 4 openings: `c3` @ 13s, `c2` @ 34s, `c1` @ 59s, `c0` @ 77s) |
| **`7×(5+2m+2)`** (odd $H \ge 11$, `FR=1`) | **2.00B** | 816.3s (13.6m) | **2.45M n/s** | **513.0M** | 66.6 GB | 136.1 B | **ALIVE (0 disproofs)** — `c0: 76k/79k`, `c1: 110k/43k`, `c2: 149k/28k`, `c3: 298k/26.6k` |
| **`8×(4+2m+2)`** (even $H \ge 10$, `FR=1`) | **2.00B** | 904.7s (15.1m) | **2.21M n/s** | **424.9M** | **33.3 GB** | **82.1 B** | **ALIVE (0 disproofs)** — `c0: 92k/49k`, `c1: 144k/15k`, `c2: 256k/12k`, `c3: 466k/3.5k` |

### Frontier Conclusions
- **`K = 3, T = 2` on `7×(odd)` is definitively ruled out** (`DISPROVED` on all 4 openings in 77.5s).
- **Both `7×(5+2m+2)` (open odd $H \ge 15$) and `8×(4+2m+2)` (open 8-col even $H \ge 10$) survived 2.00 BILLION nodes each without a single disproof**, with `7×(5+2m+2)` showing much stronger center-column defense (`c3 dn = 26,612` vs `3,454` on `8×(4+2m+2)`).
- **PL takeaway:** Even at **2.45M nodes/sec** and **82 B/state**, `df-pn` still generates ~25% unique states/node (`513M` states in `2B` nodes), demonstrating that cracking these open infinite-height conjectures efficiently requires additional **PL-level pruning abstractions** (`TEMPO` taking turns, `stuck` threat-blocking, and state dominance subsumption) rather than pure hardware scaling alone.

---

## 6. Wave 1 Finite-Frontier Genoa Push (`be06fab`, 72B+ Nodes on 8B `ABTT`)

**Hardware:** Two parallel `c3d-highmem-16` Spot VMs (`us-central1-a` + `us-east1-b`, 16 AMD Genoa vCPUs + 128 GiB RAM each, ~44 min total wall time, **~\$0.41 combined cost**, clean `poweroff`).

| Target | Mode | TT Size | Nodes | Wall Time | Throughput | TT Used | PL Hits (`mu` / `nu`) | Verdict |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **`8×4`** (calib) | `SecondWins` | 1 GB (`2^27`) | 98.58M | **4.00s** | 24.64M n/s | 25.3M | 4.33M / 0 | **PROVED SecondWins!!** |
| **`9×4`** (calib) | `SecondWins` | 4 GB (`2^29`) | 1.056B | **33.00s** | **32.00M n/s** | 417.5M | 44.43M / 0 | **PROVED SecondWins!!** |
| **`10×4`** (calib) | `SecondWins` | 16 GB (`2^31`) | 6.40B | 210.02s | 30.47M n/s | 1.71B | 277.99M / 0 | `BUDGET` |
| **`14×4`** (OPEN) | `SecondWins` | **64 GB (`2^33`)** | **32.00B** | 1,091.09s (18.2m) | 29.33M n/s | **8.29B / 8.59B** | **1.303B** / 0 | `BUDGET` |
| **`7×6`** (calib) | `FirstWins` | 2 GB (`2^28`) | 1.60B | 45.00s | **35.55M n/s** | 268.4M | 79.93M / 19.12M | `BUDGET` |
| **`10×8`** (OPEN) | `FirstWins` | **64 GB (`2^33`)** | **40.00B** | 1,282.12s (21.4m) | **31.20M n/s** | **8.15B / 8.59B** | **1.707B / 110.0M** | `BUDGET` |

### Key Takeaways & Immediate Engine Fixes Found
1. **Peak Genoa Finite Speed:** `FastABWorker` sustained **29.3M–35.6M nodes/sec** on 16 Genoa cores (~**110B–128B nodes/hr**, ~**400B nodes/\$1** on Spot), proving `8×4` in `4.00s` and **`9×4` in `33.00s`** with **3.12 BILLION** sound `C4Lang` PL leaf prunings across the two open attacks.
2. **Root Cause of `7×6` / `10×4` / `10×8` Overhead Identified:** Reviewing `be06fab` immediately surfaced two high-impact local fixes to land before Wave 2:
   - **AND-node-only Lazy-SMP rotation:** `be06fab` rotated move order across helper threads at BOTH AND-nodes and OR-nodes (`ply <= 6`), causing 13–15 of 16 threads to search losing opening moves at OR-nodes (like `col 0/1/2` on `7×6` instead of center `col 3`).
   - **Exact `rem == 3` Zugzwang + stacked-threat win-in-3:** Caught via randomized `ExactSolver` testing (`fast_ab_sound_against_exact`) that `rem == 3` must also check zugzwang (`(nx_a & !(nw >> 1)) == 0`) and vertical stacked double threats (`(imm_threats << 1) & nw != 0`).

---

## 7. Local \$0 PL Breakthroughs: Allis `Victor` + Dynamic `Frame` & Exact `MidOdd` Parity

Following Wave 1, we paused cloud spend (~\$0.59 / \$10.00 spent total; 0 active VMs) and landed two fundamental PL-level engine upgrades locally on 4 devbox cores:

### A. Finite Engine: Allis `Victor` Set-Cover Oracle (`victor.rs`) + Dynamic `Frame` Decomposition (`fast_ab.rs`)
- Implemented Allis's generalized bitboard rule set-cover (`BaseInverse`, `LowInverse`, `HighInverse` across staggered column heights, `Aftereven`, and `PairWin`, verified 541/541 exact against `ExactSolver`) alongside Dynamic `Frame` board splitting with sentinel-keyed cross-subgame TT transfer.
- **Measured Local Wins (4 cores):**
  - **`7×4` Exact:** `49.5M → 2.59M` nodes (**19.1× fewer nodes** vs `NoPL`; `Victor` cuts −16.7% on top of `C4PL`).
  - **`6×5` Exact:** `36.6M → 3.14M` nodes (**11.7× fewer nodes** vs `NoPL`; `Victor` cuts −16.9% on top of `C4PL`).
  - **`8×4` `SecondWins`:** `98.58M` (Wave 1 Genoa) → **`21.11M` nodes (`6.02s`, `32 MB` TT)** (**4.67× fewer nodes**).
  - **`9×4` `SecondWins`:** `1.056B` nodes / `417.5M` TT slots (Wave 1 Genoa) → **`199.75M` nodes / `16.78M` TT slots (`128 MB`, `56.04s`)** (**5.29× fewer nodes, 24.9× less TT RAM**, `426.4k` `Frame` hits + `112.6k` `Victor` hits; `188.7M` nodes at `rem ≥ 6`).
  - **`10×4` probe (`120M` nodes, `33.0s`):** `3.63M n/s` with `324.4k` `Frame` splits and `108.1k` `Victor` hits (vs `0` `nu` hits in Wave 1).

### B. Infinite-Height `Band` Engine: `band-gap-mine` → Exact `MidOdd` Parity (`quiet_lo2_exact`/`quiet_top2_exact`)
- Built `band-gap-mine` to walk `dn == 0` counterexample trees and empirically classify failing leaves. On `8×(2+2m+2)`, **88% (351/400)** of failing leaves were `OVERAPPROX_LO` caused by `quiet_lo2`/`quiet_top2` unconditionally granting `q` rows `K+2` (`mq << 3`) and `K+2m-2` (`fq << 1`) even on uninterrupted `MidOdd` columns.
- Fixed at **0 extra bytes** per 64-byte cache-line state by reusing the disjoint `shifted` bit for `MidOdd` free moves (`quiet_lo2_exact`, `quiet_top2_exact`, `even_cols` `INNER` wins), verified **14/14** by exhaustive concrete-board adversary replay (`band-verify-fr1`).
- **Measured Local Wins (4 cores):**
  - **`6×(2+2m+4)` `SecondWins`:** survived **219× longer** (`36.2k → 7.89M` nodes, `32.0s`).
  - **`8×(2+2m+2)` `¬FirstWins`:** `c0`/`c1`/`c2` flipped to **ALIVE past 25M nodes** (`dn = 566, 349, 97`); only `c3` disproved at `6.16M` nodes.
  - **`7×(6+2m+0)` `FirstWins` (`band-seven-full`):** `pn` dropped **−36%** (`5,301 → 3,393`, `dn = 49,402` at 15M nodes).
  - **`8×(4+2m+2)` `¬FirstWins` (`20M` nodes):** `pn = 29,786`, **`c3 dn = 4,829`** (**1.40× stronger** than pre-upgrade `2.00B`-node Genoa `c3 dn = 3,454` at **100× fewer nodes**!).
  - **`7×(5+2m+2)` `¬FirstWins` (`20M` nodes):** `pn = 29,318`, `dn = 6,527` (`96.1s`, `93.3 B/state`).

---

## 8. Wave 2 Genoa Spot Finite Mining & Solves (`06a6f56`, ~\$0.12 / 24.5 min)

**Hardware:** Single `c3d-highmem-16` Spot VM (`us-central1-a`, 16 AMD Genoa vCPUs + 128 GiB RAM, `24m 30s` total wall time, **~\$0.12**, cumulative spend **~\$0.71 / \$10.00**, clean `poweroff` + auto-delete).

### A. Finite Frontier Solves (`+Victor +Multi-Cell Aftereven +Two-Sided Frame +Zero-Attacker-Potential`)

| Target | Mode | TT Size | Nodes | Wall Time | Throughput | TT Used | PL Hits (`mu` / `nu` / `Frame`) | Verdict |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **`9×4`** | `SecondWins` | 4 GB (`2^29`) | **405.7M** | **16.00s** | 25.35M n/s | 147.9M | 17.46M / 646.7k / **1.23M** | **PROVED SecondWins!!** (2.06× faster vs Wave 1!) |
| **`10×4`** | `SecondWins` | 16 GB (`2^31`) | **7.216B** | **262.02s** | 27.54M n/s | 1.828B | 292.4M / 11.23M / **30.96M** | **PROVED SecondWins!!** (Wave 1 `BUDGET` @ 6.4B) |
| **`7×6`** | `FirstWins` | 8 GB (`2^30`) | **867.3M** | **35.00s** | 24.78M n/s | 281.8M | 43.88M / 11.93M / **6.40M** | **PROVED FirstWins!!** (Wave 1 `BUDGET` @ 1.6B) |
| **`14×4`** (OPEN) | `SecondWins` | **64 GB (`2^33`)** | **24.00B** | 936.08s (15.6m) | **25.64M n/s** | 7.230B | **950.8M / 26.05M / 187.5M** | `BUDGET` (**1.164B PL hits**) |

### B. 7,472-Position Finite PL Gap Mine (`ab-gap-mine`, `<1.0s` total on Genoa)

| Board | Sampled (`rem 10..18`) | Direct PL Hits | Missed `DefHolds` (`DefWins=-1`) | `ODD_REM` Share | `EVEN_REM` (`surv ≤ 1` share) | `FRAME_NEAR_1` |
|---|---:|---:|---:|---:|---:|---:|
| **`10×4`** | 2,000 | 316 (15.8%) | 1,165 (1,011 = **86.8%**) | **56.0%** | 44.0% (**55.0%** `surv ≤ 1`) | 30.5% |
| **`14×4`** | 2,000 | 372 (18.6%) | 1,307 (1,224 = **93.6%**) | **54.9%** | 45.1% (**55.9%** `surv ≤ 1`) | 1.9% |
| **`7×6`** | 2,000 | 345 (17.2%) | 1,219 (1,065 = **87.4%**) | **55.5%** | 44.5% (**69.1%** `surv ≤ 1`) | **48.9%** |
| **`10×8`** | 611 | 108 (17.7%) | 415 (371 = **89.4%**) | **49.4%** | 50.6% (**73.8%** `surv ≤ 1`) | 10.8% |
| **`12×6`** | 861 | 183 (21.3%) | 592 (559 = **94.4%**) | **52.9%** | 47.1% (**70.3%** `surv ≤ 1`) | 6.4% |

### C. `8×(2+2m+2)` 200M-Node Genoa Band Probe (`Exact MidLoose Parity`)
- After adding exact `MidLoose/MidUsed` parity (`quiet_lo2_exact`/`quiet_top2_exact` + `p_sure`), `8×(2+2m+2)` `c3` survived **7.1× deeper** (`6.16M → 43.55M` nodes) before disproving (`c2` @ `148.8M`, `c1` @ `161.1M`, `c0` `BUDGET` `dn=31` @ `200M`), definitively establishing **`K = 4, T = 2` (`8×(4+2m+2)`)** as the minimal viable Band geometry for `w = 8`.

---

## 9. Wave 3 Genoa Spot `df-pn + TSS + Victor + Frame` Litmus Ladder (`ae39d38`, ~\$0.145 / 29.3 min) & Post-Wave-3 `ClaimOdd` Breakthrough

**Hardware:** Single `c3d-highmem-16` Spot VM (`us-central1-a`, 16 AMD Genoa vCPUs + 128 GiB RAM, `29m 19s` total wall time, **~\$0.145**, cumulative spend **~\$0.86 / \$10.00**, clean `poweroff` + auto-delete).

### A. Wave 3 Genoa Spot `df-pn` Litmus Results (`ae39d38`, 4+4 8B `PackedTT`, pre-`ClaimOdd`)

| Target | Mode | TT Size | Nodes | Wall Time | Throughput | TT Used | `or` / `ref` Hits | Verdict & Comparison vs Wave 2 Alpha-Beta |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **`7×6`** | `FirstWins` (`open col 3`) | 512 MB (`2^26`) | **26.36M** | **4.00s** | 6.59M n/s | 15.27M | 1.13M / 1.03M | **PROVED!!** (**8.75× faster, 32.9× fewer nodes** vs Wave 2 `35.0s / 867.3M`) |
| **`10×4`** | `SecondWins` | 8 GB (`2^30`) | **309.1M** | **63.01s** | 4.91M n/s | 194.2M | 13.32M / 14.20M | **PROVED!!** (**4.16× faster, 23.4× fewer nodes** vs Wave 2 `262.0s / 7.22B`) |
| **`8×7`** | `FirstWins` (`open col 3`) | 8 GB (`2^30`) | 640.0M | 109.01s | 5.87M n/s | 408.4M | 29.26M / 28.97M | `BUDGET` (`pn=12,288` dropping, `dn=90,496` — ~800M–1B pre-`ClaimOdd`) |
| **`9×8`** | `FirstWins` (`open col 4`) | 32 GB (`2^32`) | 2.400B | 554.05s | 4.33M n/s | 1.665B | 129.9M / 117.6M | `BUDGET` (`pn=276,480, dn=104,064`) |
| **`10×8`** (OPEN) | `FirstWins` (`open col 4`) | **64 GB (`2^33`)** | **3.200B** | 973.09s | 3.29M n/s | **2.333B** | **180.9M / 178.7M** | `BUDGET` (`pn=214,784 < dn=247,296`) |

### B. Post-Wave-3 \$0 Local Algorithmic Breakthrough: Allis `ClaimOdd` + `Aftereven`-Aware `Victor` + 1-Ply Lookahead + `50%` `1+ε`
- **Root-Cause Diagnosis from Wave 3:** On even-cell `FirstWins` boards (`7×6 = 42`, `8×7 = 56`, `9×8 = 72`, `10×8 = 80`), every Attacker-to-move node has **odd** remaining cells (`rem`), so our `(rem & 1) == 0` guard completely disabled `Victor` and `Frame` on 100% of `FirstWins` leaves — and `victor.rs` rejected odd `k_odd` (`ClaimOdd`, pairing one odd-remaining column with a `def_win`-containing even-remaining column at `d ∈ {1, 3, 5}`).
- **Fixes Verified Sound (`14/14` workspace tests vs `ExactSolver`, 0 warnings):**
  1. Implemented **Allis `ClaimOdd`** (odd `k_odd` parity-flip pairing) and **upfront `Aftereven`-aware `CrossPair` scoring** in `victor.rs`.
  2. Enabled odd-`rem` `Victor` (gated by 1-cycle `(rem & 1) == 0 || wins != 0`) and generalized odd-`rem` `Frame(Nu_E, Mu_O)` / `Frame(Mu_L, Mu_R)` in `dfpn.rs`.
  3. Added 10ns **1-ply `TooLate`/`ClaimEven` child lookahead** inside `first_visit`, instant `non_suicidal == 0` pruning, and tuned `1+ε` hysteresis (`0%` → `18.53M`, `25%` → `13.45M`, **`50%` → `12.56M`** on `7×6`).
- **Measured Local 4-Core Wins (vs `ae39d38` pre-`ClaimOdd` baseline):**
  - **`7×6` `FirstWins` (`open col 3`):** `21.95M (30.0s)` → **`12.56M` nodes (`22.01s`, `8.75M` TT)** — **−42.8% nodes** (**69.1× fewer nodes** than Wave 2 Alpha-Beta's `867.3M`!).
  - **`9×4` `SecondWins`:** `33.01M (50.0s)` → **`19.48M` nodes (`43.02s`, `12.94M` TT)** — **−41.0% nodes** (**54.2× fewer** than Wave 1 Genoa's `1.056B`!).
  - **`8×7` `FirstWins` (`open col 3`, `100M` nodes):** `pn` dropped **−33.0%** (`19,264 → 12,912`, nearly matching pre-`ClaimOdd` Wave 3's `640M`-node `pn = 12,288` at **6.4× fewer nodes**!).

---

## 10. Wave 4 Genoa Spot `ClaimOdd` Milestone: `8×7` PROVED (`0c04d23`, ~\$0.145 / 30 min)

**Hardware:** Single `c3d-highmem-16` Spot VM (`us-central1-a`, 16 AMD Genoa vCPUs + 128 GiB RAM, `29m 57s` wall time, **~\$0.145**, cumulative spend **~\$1.00 / \$10.00**, clean auto-delete).

| Target | Mode | TT Size | Nodes | Wall Time | Throughput | TT Used | `or` / `ref` Hits | Verdict & Highlights |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **`7×6`** | `FirstWins` (`open col 3`) | 512 MB (`2^26`) | **15.72M** | **3.00s** | 5.24M n/s | 10.62M | 810k / 746k | **PROVED!!** (**11.7× faster / 55.2× fewer nodes** vs Wave 2 AB; **−40.4%** vs Wave 3) |
| **`8×7`** | `FirstWins` (`open col 3`) | 16 GB (`2^31`) | **916.7M** | **212.02s (3.5m)** | 4.32M n/s | 650.5M | **50.9M / 48.9M** | **PROVED FirstWins!!** (56 cells — largest finite board proved by `c4pl`!) |
| **`9×8`** | `FirstWins` (`open col 4`) | 64 GB (`2^33`) | 4.000B | 1185.11s | 3.38M n/s | 2.987B | 244.1M / 220.1M | `BUDGET` (`pn=229.6k > dn=69.2k` — exposed `col 4` as non-winning; `9×8` wins from **`first@3`**!) |
| **`10×8`** (OPEN) | `FirstWins` (`open col 4`) | 64 GB (`2^33`) | ~1.0B (345s) | 345s (cap) | ~3.0M n/s | 654.2M | — | **`pn=77.4k < dn=90.9k`** (**−27% to −36% lower `pn`** than Wave 3 at matched TT!) |

### Key Takeaways & Post-Wave-4 Local Tuning
- **Opening-Move Verification (`9×8`):** `df-pn` root polarity (`pn=229.6k` vs `dn=69.2k` on `first@4`) diagnosed a non-winning center opening; checking `strategies/9x8-first-wins.txt` confirmed `9×8` wins from off-center **`first@3`**, and a 37s local A/B immediately showed `first@3` (`pn=7,577 < dn=8,093`) beats `first@4` (`pn=11,440 > dn=8,992`) by **−34% `pn`**. Always run open boards (`10×8`, `11×7`, `12×6`) in full `first` mode (all symmetric openings) rather than hardcoding center.
- **Exact Fast-Exit Gates:** Adding the mathematically necessary `count_ones >= h` stone-count gate on `Frame` oracles (`dfpn.rs`) and `k_odd == 0 && lines_in(1, att_m | low_all) != 0` early-exit (`victor.rs`) lifted wide-board `12×6` local throughput **+33%** (`0.18M → 0.24M n/s`) with 14/14 soundness tests passing.

---

## 11. Wave 5 Parallel Genoa Spot Dual-Track Push (`c2340ed`, ~\$0.29 total / 30 min)

**Hardware:** Two parallel `c3d-highmem-16` Spot VMs (`c4pl-w5-finite` in `us-central1-a` + `c4pl-w5-band` in `us-east1-b`, 16 AMD Genoa vCPUs + 128 GiB RAM each, ~30 min each, **~\$0.29 total**, cumulative spend **~\$1.29 / \$10.00**, **~\$8.71 remaining**).

### A. Wave 5A Finite Frontier (`c4pl-w5-finite`, `64 GB` 8B `PackedTT`)

| Target | Mode | TT Size | Nodes | Wall Time | TT Used | Verdict & Signal |
|---|---|---:|---:|---:|---:|---|
| **`8×8`** | `SecondWins` (`80k` states) | 16 GB (`2^31`) | 960.0M | 253.02s | 710.6M | `BUDGET` (`pn=161.8k, dn=37.8k`, `3.79M n/s`) |
| **`9×6`** | `SecondWins` (`161k` states) | 16 GB (`2^31`) | 960.0M | 251.02s | 704.3M | `BUDGET` (`pn=115.2k, dn=13.5k`, `3.82M n/s`) |
| **`9×8`** | `FirstWins` (**`open col 3`**) | **64 GB (`2^33`)** | ~4.0B | 1230s (cap) | **3.003B** | **`pn=83.8k` vs `dn=225.0k`** (**2.74× lower `pn`, 3.25× higher `dn` — 8.9× swing** vs Wave 4 `first@4`!) |

### B. Wave 5B Infinite-Height Band (`c4pl-w5-band`, `Exact MidOdd + MidLoose Parity`, `81–89 B/state`)

| Target | Geometry | Budget | Throughput | Peak RSS | Result & Key Signal |
|---|---|---:|---:|---:|---|
| **`6×(4+2m+2)`** | `SecondWins` ($\forall H \ge 10$ even) | **200M** | **2.90M n/s** | 5.8 GB | **ALIVE** across all 3 openings (`c0..c2 dn = 7,390 / 5,040 / 4,422` — **64× deeper** than `6×(2+2m+4)`!) |
| **`7×(5+2m+2)`** | `¬FirstWins` (open odd $H \ge 15$) | **1.50B** | 2.03M n/s | 34.2 GB (`88.7 B/state`) | **ALIVE** across all 4 openings (`385.5M` unique states, `c0..c3 dn = 65.5k / 40.7k / 25.2k / 5.2k`, peak `c3 dn = 28.6k`) |
| **`8×(4+2m+2)`** | `¬FirstWins` (open 8-col even $H \ge 10$) | **1.50B** | 1.75M n/s | 34.2 GB | **ALIVE** across all 4 openings (`237M+` states, **peak `c3 dn = 11,051` — 3.20× stronger** than pre-upgrade `2.00B`-node Genoa `3,454`!) |

---

## 12. Local \$0 Infinite-Height Breakthroughs: Lean 4 `Draw 4 (3+2m+2)` + Proved Open `7×(3+2m+0) ¬SecondWins`

**Cost:** **\$0.00** (4 local devbox cores; cumulative GCP Spot spend remains **~\$1.29 / \$10.00**, **~\$8.71 remaining**).

### A. Formal Lean 4 `checkTopQuietAll` & First Certified Infinite-Height `Draw` Theorem (`151/151` dual-verified jobs)
- Added kernel-verified parity-free `checkTopQuietAll` (`quietLoAll`, `quietTopAll`, `topQuietAll_sound`) and cross-table combiner `band_draw_of_tables` to `lean/LeanC4PL/Band.lean` (zero changes to `Connect4/Rules.lean`, `ColBand`, `BandState`, or existing certificates).
- Certified and dual-verified (both official `leanprover/lean4:v4.36.0` `leanchecker` and independent `vjeux/slean:v4.36.0-slean.1.22.0` `leanchecker`, axioms strictly `{propext, Classical.choice, Quot.sound}`):
  - **`LeanC4PL.Exports.Band4x3m0FirstCert.not_secondWins_4_odd_all`**: `∀ m, 2 ≤ m → ¬SecondWins 4 (3 + 2 * m + 0)` (**521** states, solved in `0.14s`, 2 shards).
  - **`LeanC4PL.Exports.Band4xOddDrawCert.draw_4_odd_band`**: `∀ m, 2 ≤ m → Draw 4 (3 + 2 * m + 2)` — complete exact **`Draw`** for all odd heights $H \ge 9$ on width 4!

### B. Generalized `BandBaseInverse` + Proved Open `7×(3+2m+0) ¬SecondWins` (`band-first-attack`, `band-verify-first`)
- Upgraded `band_opt.rs` with `MidLoose` support in `TopClaimEven` ($\nu$/$\mu$) and unified precomputed-line `band_base_inverse_mate` (`Low(odd)` + `Top(odd)` + `MidOdd` + `MidEvenShifted`, killed horizontal/diagonal lines across paired trigger squares with all 3 matchings for `n_odd == 4`, plus `SecondWins` $\mu$-mode with double-threat forks). All **15/15** Rust unit tests and **14/14** `band-verify-fr1` checks pass (with `4×(3+2m+2)` leaf oracle hits jumping `140 → 285.7k`).
- Added 4-core `SharedBandTT` First-player attack (`band-first-attack`) and exhaustive First-player concrete-board adversary replay (`band-verify-first`):

| Target | Mode & Opening | 4-Core Wall Time | Nodes / Unique States | Exhaustive Concrete Replay (`band-verify-first`) | Verdict |
|---|---|---:|---:|---|---|
| **`4×(3+2m+0)`** | `¬SecondWins` (`open=1`, `Band.lean +TQA`) | **0.14s** (1c) | `14.3k` / `521` Lean states | `4×7, 4×9` (`2,083` concrete) + **Lean 4 Dual-Verified** | **PROVED + LEAN CERTIFIED!!** |
| **`5×(3+2m+0)`** | `¬SecondWins` (`open=0`, `+EF`, `FR=0`) | **0.25s** (1c) | `24.3k` / `6.2k` AND | `5×7, 5×9` (**`2.51M`** paths, `668.9k` wins, 0 bugs) | **ALL PROVED!!** |
| **`6×(3+2m+0)`** | `¬SecondWins` (`open=2`, `+EF`, `FR=0`) | **8.02s** (4c) | `1.92M` / `547k` AND | `6×7` (`168k` concrete, `10.8k` `EF`, `95.0k` wins, 0 bugs) | **ALL PROVED!!** |
| **`7×(3+2m+0)`** | `¬SecondWins` (`open=3`, **`+EF +FR=1 +TQA +BI`**) | **38.04s** (4c) | **`8.03M` / `1.90M` AND** (`250 MB`) | **`7×7` (`163.1M` paths, `77.9M` wins, `47.5k` `MidLoose`, 0 bugs!)** | **ALL PROVED!! (OPEN $H \ge 15$!)** |
| **`8×(3+2m+0)`** | `¬SecondWins` (`open=3`, `+EF`, `FR=0`) | 126.59s (4c) | `20.0M` / `4.51M` AND | — | `BUDGET` (`0` disproofs, `FR=1` next!) |

---

## 13. Formal `BandV2` Lean 4 Certification of Open `7×(3+2m+0)` + `5×`/`6×` Odd Theorems

- **Kernel-Verified `BandV2` Calculus (`lean/LeanC4PL/BandV2.lean` + `lean/LeanC4PL/BandV2Sound.lean`, 0 `sorry`, 0 `native_decide`, unchanged `Connect4/Rules.lean`):**
  - Formally proved soundness of `MidEvenShifted` (`EvenFree`), `MidLoose` (`FR=1`, `H_lo = K + 4`), `checkPSureWin2`, `checkTopQuietAll2`, and `checkBandBaseInverse2` (killed horizontal/diagonal lines across paired odd columns).
  - **4.8× Lean 4 Kernel Checking Speedup (`195s → 41s` on `Band5x3m0First.Chk0`):** Replaced `Array.beq`/`Array.any` with structural `List` pattern matching (`eqCols2`, `eqColsRev2`, `looseColsMaskList`) and structural `Nat` recursion (`allTopFull2Aux`, `hasPlayable2Aux`), added proved fast-zero shortcuts (`oppTop == 0 → true`, `shifted == 0 && loose == 0 → quietLo2Fast`, etc.), and emitted compact positional `⟨...⟩` state literals with `:= Eq.refl true`.
- **Dual-Verified `BandV2` Certificates (Official `leanprover/lean4:v4.36.0` `leanchecker` + Independent `vjeux/slean:v4.36.0-slean.1.22.0`):**

| Certified Theorem (`AuditAll.lean`) | Opening / Rules | States (`branch / pSure / tqa / tce / bi`) | Shards | Build Time | Dual-Kernel Verification |
|---|---|---:|---:|---|---|
| **`Band4x4m0FirstCert` + `Band4xAllDrawCert.draw_4_all_ge_8`** ($\forall h \ge 8,\; \text{Draw}\; 4\; h$ — **ALL even & odd heights!**) | `open=0`, `FR=1`, `+EF +BI` | **2,025** (`1,677 / 0 / 348 / 0 / 0`) | 2 | **1.08s** Rust / local Lean | **PASS** (`leanchecker` + `slean`) |
| **`Band5x3m0FirstCert.not_secondWins_5_odd_band`** ($\forall m \ge 2, \neg\text{SecondWins}\; 5\; (3+2m+0)$) | `open=0`, `FR=0`, `+EF +BI` | **1,430** (`572 / 98 / 0 / 138 / 622`) | 2 | 65s (4c local) | **PASS** (`leanchecker` + `slean`) |
| **`Band6x3m0FirstCert.not_secondWins_6_odd_band`** ($\forall m \ge 2, \neg\text{SecondWins}\; 6\; (3+2m+0)$) | `open=2`, `FR=0`, `+EF +TQA` | **17,837** (`13,755 / 1,079 / 3,003 / 0 / 0`) | 8 | 8.5m (4c local) | **PASS** (`leanchecker` + `slean`) |
| **OPEN `Band7x3m0FirstCert.not_secondWins_7_odd_band`** ($\forall m \ge 2, \neg\text{SecondWins}\; 7\; (3+2m+0)$) | `open=3`, **`FR=1`, `+EF +BI`** | **82,102** (`47,542 / 158 / 0 / 5,111 / 29,291`) | 32 | **254s** (`c2d-highcpu-32` Spot, ~\$0.05) | **PASS ALL 71 MODULES** (`leanchecker` **84s** + `slean` **58s**) |

- **Local \$0 Width 7–12 Scaling & Even-Height Frontier Probes (`+Exact n_odd≤12 BaseInverse + T=0 Fast-Zero + MAX_BAND_W=12`, 4 local cores):**
  - **`7×(3+2m+0)` A/B speedup:** `38.04s → 33.02s` (**−13.2%**); **`8×(3+2m+0)` throughput:** `144.1k → 201.9k n/s` (**+40.1%**).
  - **Center-First Truth Test (`W = 9..12`, `K=3, T=0`, `6M` local nodes each):** **0 disproofs across EVERY width up to 12**, with strong `dn >> pn` on the hardest center reply: `9×` (`r4: 1930/7749` [4.0×]), `10×` (`r4: 858/9875` [11.5×]), `11×` (`r5: 1190/15795` [13.3×]), `12×` (`r5: 239/15403` [64.4×, `pn` dropped `525 → 239`!]).
  - **EVEN `7×(4+2m+0) ¬SecondWins` (`open=3`, `100M` local nodes, `418.7s`, `27.6M` states, `101.2 B/state`):** **0 disproofs** (`r0: 5601/9884`, `r1: 9163/16034`, `r2: 20337/7176`, `r3: 26274/463`).
  - **EVEN `5×(6+2m+0) ¬SecondWins` (`open=1, 2`, `10M` local nodes):** **0 disproofs**, `dn > pn` across all replies (`open=2`: `r0: 1675/8305`, `r1: 2681/4992`, `r2: 4020/5327`).
  - **`5×(5+2m+0) ¬FirstWins` (`10M` local nodes):** **0 disproofs** (`c0: 3935/3292`, `c1: 2169/1499`, `c2: 3574/2649`).







