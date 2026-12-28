# Gate 3: Automated `C4Lang` Rule Discovery & ROI Report

## Summary

- Total midgame positions benchmarked: **600**
- Baseline (`slean-connect4` Groups SIZE=300) settled: **239** (39.8%)
- `C4Lang` (`c4pl`) settled: **386** (64.3%)
- Newly settled (previously unsettled by baseline): **147** (**40.7%** of baseline-unsettled positions!)
- Mean witness size reduction (shared settled): **2.29x**
- Mean kernel ops ratio (c4pl / baseline, shared): **0.54x**
- Unique canonical discovered rules (mod shift/mirror): **194**

## Per-Corpus Breakdown

| Corpus | Positions | Baseline Settled | `c4pl` Settled | Newly Settled | % Unsettled Solved | Shared Witness Ratio |
|---|---:|---:|---:|---:|---:|---:|
| `7x6-first-wins` | 100 | 25 | 72 | **47** | **62.7%** | 1.70x |
| `8x7-first-wins` | 100 | 22 | 49 | **27** | **34.6%** | 1.77x |
| `8x8-second-wins` | 100 | 75 | 94 | **19** | **76.0%** | 3.36x |
| `10x4-second-wins` | 100 | 54 | 72 | **18** | **39.1%** | 1.77x |
| `6x5-second-draws` | 100 | 17 | 41 | **24** | **28.9%** | 2.22x |
| `7x4-first-draws` | 100 | 46 | 58 | **12** | **22.2%** | 2.62x |

## Top Certified Discovered Rules (Ranked by ROI)

| # | Rule ID | Family | Corpus | Baseline | `c4pl` States | Est Ops | Hits | ROI |
|---:|---|---|---|---|---:|---:|---:|---:|
| 1 | `8x8_second_wins_p20` | `Frame+Duel(4c)` | `8x8-second-wins` | 5 states | 2 | 126 | 5 | 39.68 |
| 2 | `8x8_second_wins_p4` | `Frame+Duel(PairSwitchExit)` | `8x8-second-wins` | 52 states | 4 | 242 | 1 | 19.83 |
| 3 | `8x8_second_wins_p45` | `Frame+Duel(PairSwitchExit)` | `8x8-second-wins` | 52 states | 4 | 242 | 1 | 19.83 |
| 4 | `8x8_second_wins_p94` | `Frame+Duel(PairSwitchExit)` | `8x8-second-wins` | 52 states | 4 | 242 | 1 | 19.83 |
| 5 | `8x8_second_wins_p37` | `Frame+Duel(PairSwitchExit)` | `8x8-second-wins` | 42 states | 4 | 242 | 1 | 15.70 |
| 6 | `7x4_first_draws_p29` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | 42 states | 5 | 299 | 1 | 12.37 |
| 7 | `7x4_first_draws_p81` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | 37 states | 5 | 299 | 1 | 10.70 |
| 8 | `7x4_first_draws_p78` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | 35 states | 5 | 299 | 1 | 10.03 |
| 9 | `8x8_second_wins_p32` | `Frame+Duel(PairSwitchExit)` | `8x8-second-wins` | 114 states | 17 | 1015 | 1 | 9.56 |
| 10 | `7x6_first_wins_p77` | `Frame+Duel(PairSwitchExit)` | `7x6-first-wins` | 32 states | 5 | 299 | 1 | 9.03 |
| 11 | `8x7_first_wins_p47` | `Frame+Duel(PairSwitchExit)` | `8x7-first-wins` | 19 states | 6 | 369 | 2 | 8.13 |
| 12 | `7x6_first_wins_p18` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 13 | `7x6_first_wins_p31` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 14 | `7x6_first_wins_p56` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 15 | `7x6_first_wins_p6` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 16 | `7x6_first_wins_p65` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 17 | `7x6_first_wins_p68` | `Frame+Duel(4c)` | `7x6-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 18 | `8x7_first_wins_p17` | `Frame+Duel(4c)` | `8x7-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 19 | `8x7_first_wins_p33` | `Frame+Duel(4c)` | `8x7-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 20 | `8x7_first_wins_p39` | `Frame+Duel(4c)` | `8x7-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 21 | `8x7_first_wins_p5` | `Frame+Duel(4c)` | `8x7-first-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 22 | `8x8_second_wins_p0` | `Frame+Duel(4c)` | `8x8-second-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 23 | `8x8_second_wins_p71` | `Frame+Duel(4c)` | `8x8-second-wins` | UNSETTLED | 2 | 126 | 1 | 7.94 |
| 24 | `6x5_second_draws_p32` | `Frame+Duel(PairSwitchExit)` | `6x5-second-draws` | 52 states | 11 | 556 | 1 | 7.37 |
| 25 | `7x4_first_draws_p37` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | 24 states | 5 | 299 | 1 | 6.35 |
| 26 | `7x4_first_draws_p86` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | UNSETTLED | 6 | 327 | 2 | 6.12 |
| 27 | `6x5_second_draws_p84` | `Frame+Duel(PairSwitchExit)` | `6x5-second-draws` | UNSETTLED | 3 | 171 | 1 | 5.85 |
| 28 | `6x5_second_draws_p98` | `Frame+Duel(PairSwitchExit)` | `6x5-second-draws` | UNSETTLED | 3 | 171 | 1 | 5.85 |
| 29 | `7x4_first_draws_p53` | `Frame+Duel(PairSwitchExit)` | `7x4-first-draws` | UNSETTLED | 3 | 171 | 1 | 5.85 |
| 30 | `6x5_second_draws_p46_d1` | `Duel(3c+PairSwitchExit)` | `6x5-second-draws` | 3 states | 1 | 70 | 2 | 5.71 |
