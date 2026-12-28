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
1. **Cache-Line Key Packing (`PackedBandKey`):** Shrunk `SharedBandTT` keys from 96-byte `BandKey2` to **56-byte `PackedBandKey`** (`56 + 8 = 64` bytes = 1 CPU cache line per entry), nearly doubling state capacity per GB of RAM (~500M unique states in 64 GB RAM).
2. **Eviction-Proof Live Root Bounds (`eval_or_from_tt`):** Fixed the summary/heartbeat reporting quirk where bounded `tt_or` clears could show `pn=1, dn=1` for root openings by recomputing opening `(pn, dn)` directly from `SharedBandTT`.
