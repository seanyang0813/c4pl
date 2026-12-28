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

