# `c4pl`: PL-Backed Connect Four Rule Discovery Engine & Certifying Lean 4 Translator

A Programming-Languages-backed Connect Four strategy discovery engine (Rust) paired with a one-time, kernel-verified Lean 4 soundness proof (`LeanC4PL`) targeting the unchanged `Connect4/Rules.lean` TCB from [`vjeux/slean-connect4`](https://github.com/vjeux/slean-connect4).

Every exported theorem passes **both** official Lean 4.36.0 `leanchecker` **and** `slean` (`vjeux/slean:v4.36.0-slean.1.22.0`) with `#print axioms` strictly in `{propext, Classical.choice, Quot.sound}` — zero `sorry`, zero `native_decide`, zero custom axioms.

## Highlights

- **Unchanged TCB:** `lean/Connect4/Rules.lean` is byte-identical to `vjeux/slean-connect4/Connect4/Rules.lean` (`sha256: a2e1cb29f9a24f8f6ec02bc965e3eb1e2394eeae7ff0a81809f7e36168b84c29`).
- **One-Time Type Soundness (`LeanC4PL/Soundness.lean`):** Proves `C4Lang` bidirectional typechecking (`ClaimEven`, `Pair`, `Switch`, `StaticThreat` [`TooLate`, `SafePairs`, `Steady`], `Duel`, Separation-Logic `Frame`, Linear-Logic `Handoff`, `Exchange`, `DagTree`, `Mirror`, `Shift`) sound once in Lean 4. Any Rust search or synthesis bug can only be rejected by the kernel.
- **First Formally Verified Two-Ended Infinite-Height Checker (`LeanC4PL/Band.lean`):** Certifies strategies simultaneously for all heights $H(m) = K + 2m + T$ ($m \ge 2$) with exact bottom rows $K$, symbolic middle band $2m$, and exact top rows $T$ using an $O(\log N)$ balanced `BandTree`. Includes `LeanC4PL/Exports/InfiniteHeights.lean` certifying `not_firstWins_4_even_all`, `not_firstWins_5_even_all`, and `not_firstWins_4_even_band` ($\forall m \ge 2,\; \neg\text{FirstWins}\; 4\; (2 + 2m + 2)$).
- **Automated Rule Discovery (`GATE3_REPORT.md`, `LeanC4PL/Exports/DiscoveredRules.lean`):** Settles **46.8%** of midgame positions left unsettled by `slean-connect4`'s `Groups` (cap 300) — including 100% on `6×5` and 69.5% on `8×8` — via `Pair`-then-`Switch` inside `Duel` and compositional `Frame`/`Handoff` rules.
- **47% Smaller Certified `7×6` Proof (`LeanC4PL/Exports/B7x6CompactCert.lean`):** Compresses `FirstWins 7 6` to **1,512** verified DAG entries (vs. 2,865 baseline).

## Repository Layout

- `crates/c4pl-core/` — `C4Lang` AST, bitboards, and exact Rust mirror of `LeanC4PL/Typecheck.lean`
- `crates/c4pl-oracle/` — Local `Duel` solver, compositional `Frame`/`Handoff`/`Exchange` synthesizer, exact solver
- `crates/c4pl-miner/` — Strategy DAG compressor and rule miner (`GATE3_REPORT.md`)
- `crates/c4pl-export/` — Sharded Lean 4 proof emitter
- `crates/c4pl-cli/` — CLI (`diff-test`, `translate`, `translate-draw`, `mine`, `solve-draw`, `band-discover`, `dfpn-probe`, `window-probe`)
- `lean/Connect4/Rules.lean` — Unchanged TCB rules
- `lean/LeanC4PL/` — Formal `C4Lang` typechecker, soundness proof, two-ended `Band` calculus, differential tests, certified exports, and `AuditAll.lean`
- `RECON.md`, `GATE3_REPORT.md` — Phase 0 recon and Gate 3 discovery benchmarks

## Verification

```bash
# Rust workspace
cargo build --release --workspace
cargo test --workspace

# Lean 4 build + official leanchecker audit
cd lean
lake build
leanchecker LeanC4PL.AuditAll
```
