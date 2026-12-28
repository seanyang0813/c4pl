# Phase 0 Repo Recon & Design Lock (`RECON.md`)

**Reference Repository:** `https://github.com/vjeux/slean-connect4` (cloned at `/home/antigravity/slean-connect4`)  
**Unchanged TCB File:** `Connect4/Rules.lean` (`sha256: a2e1cb29f9a24f8f6ec02bc965e3eb1e2394eeae7ff0a81809f7e36168b84c29`)  
**Toolchains Verified:**
- `vjeux/slean:v4.36.0-slean.1.22.0` (Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`)
- Official `leanprover/lean4:v4.36.0` (exact matching commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`)

---

## 1. TCB & Rules (`Connect4/Rules.lean`, `Audit.lean`, `AuditLarge.lean`, `lean-toolchain`)

### Exact Lean Definitions in `Connect4/Rules.lean`
All final theorems in `LeanC4PL` MUST target these exact propositions (zero modifications to `Connect4/Rules.lean`):
- `inductive Player | first | second` with `Player.other : Player → Player`.
- `abbrev Board := Nat → List Player`: column `c` (`0, 1, ..., w-1` left-to-right) holds discs bottom-up (`r = 0` is bottom).
- `Board.empty : Board := fun _ => []`
- `Board.drop (b : Board) (p : Player) (c : Nat) : Board := fun c' => if c' = c then b c ++ [p] else b c'`
- `Board.Has (b : Board) (p : Player) (c r : Nat) : Prop := (b c)[r]? = some p`
- `Board.Four (w h : Nat) (b : Board) (p : Player) : Prop`:
  `∃ c < w, ∃ r < h` with 4 consecutive discs in one of 4 directions:
  1. Horizontal: `(c + i, r)`
  2. Vertical: `(c, r + i)`
  3. Diagonal up (`/`): `(c + i, r + i)`
  4. Diagonal down (`\`): `(c + i, r + 3 - i)`
- `Board.Legal (w h : Nat) (b : Board) (c : Nat) : Prop := c < w ∧ (b c).length < h`
- `abbrev Strategy := Board → Nat`
- `inductive Result | wins (p : Player) | draw`
- `playFrom (w h : Nat) (s : Player → Strategy) : Nat → Player → Board → Result`:
  - `0 => .draw`
  - `n + 1, p, b`: evaluates `c := s p b`; if illegal, `.wins p.other`; else drops disc `b' := b.drop p c`; if `b'.Four w h p`, `.wins p`; else recurses with `n`, `p.other`, `b'`.
- `play (w h : Nat) (s₁ s₂ : Strategy) : Result := playFrom w h (fun | .first => s₁ | .second => s₂) (w * h) .first .empty`
- Outcomes:
  - `FirstWins w h := ∃ s₁, ∀ s₂, play w h s₁ s₂ = .wins .first`
  - `SecondWins w h := ∃ s₂, ∀ s₁, play w h s₁ s₂ = .wins .second`
  - `Draw w h := (∃ s₁, ∀ s₂, play w h s₁ s₂ ≠ .wins .second) ∧ (∃ s₂, ∀ s₁, play w h s₁ s₂ ≠ .wins .first)`

### Toolchain & `leanchecker` Compatibility Finding
- `slean-connect4` pins `vjeux/slean:v4.36.0-slean.1.22.0`, which emits `.slean` object files (NOT `.olean`). Consequently, official `leanchecker` cannot directly inspect `.slean` artifacts built by `slean`.
- Official `leanprover/lean4:v4.36.0` (exact same Lean commit `611c117b`) compiles `Connect4/Rules.lean` cleanly (`exit=0`) and passes official `leanchecker Connect4.Rules` (`exit=0`).
- Therefore, `/home/antigravity/c4pl/lean` will build and produce `.olean` files with **official `leanprover/lean4:v4.36.0`**, verify every theorem with **official `leanchecker`** and `#print axioms`, AND independently cross-check compilation and `#print axioms` under `vjeux/slean:v4.36.0-slean.1.22.0`!

---

## 2. Existing Rules & Kernel Representation

### Bit-Packed `Nat` Representation (`Connect4/Position.lean`, `Connect4/Bits.lean`)
- **Cell bit index:** `bit h c r := c * (h + 1) + r`. Each column occupies `h + 1` bits (`r = 0..h-1` are board cells, `r = h` is a zero sentinel bit that blocks cross-column wraparound).
- **Direction strides (`IsStep h d`):**
  - Vertical: `d = 1`
  - Horizontal: `d = h + 1`
  - Diagonal up (`/`): `d = h + 2`
  - Diagonal down (`\`): `d = h`
- **State triple (`Shows w h p b mine opp next`):**
  - `mine`: bitmask of `p`'s discs
  - `opp`: bitmask of `p.other`'s discs
  - `next`: exactly one bit per column `c < w` at `(c, (b c).length)` (in the sentinel row `h` when column `c` is full).
- **Kernel-fast primitives (`Connect4/Checker.lean`):**
  - Avoids typeclass projections (`&&&`, `|||`, `^^^`, `<<<`, `>>>`) in hot loops; calls `Nat.land`, `Nat.lor`, `Nat.xor`, `Nat.shiftLeft`, `Nat.shiftRight`, `Nat.beq`, `Nat.ble`, `Nat.mod`, `Nat.div`, `Nat.pow`, `Nat.log2`, `Nat.rec`, `Bool.rec` directly.
  - `both := Bool.rec false b a`, `pick := Bool.rec e t c`, `some? x := Bool.rec true false (Nat.beq x 0)`.
  - `linesIn d x`, `linesAt d x`, `four h x`, `winning h x`, `lowers go n x`, `onTop w h W nx`.

### Existing Rules & Limitations
| Module | Mechanism | Structural Limitation |
|---|---|---|
| `Plan.lean` / `Pairs.lean` | Answer-on-top (`lowers`) + disjoint column pairs + `late` (TooLate) | Requires every non-paired column to have even empty cells (or stop early via `winning`); cannot compose stateful multi-column subgames |
| `Switch.lean` | Single pair of odd columns `(i, j)`: answer-on-top until one fills, then drop in other & swap parity | Hardcoded to one switch pair; cannot nest inside `Duel` |
| `Steady.lean` | Answer-on-top keeping subset `C` steady while outside has even total empties | Treats all non-steady columns as completely adversarial; no fine-grained threat masking outside `C` |
| `Duel.lean` / `Groups.lean` | Up to 3 columns per group (`a, b, c`); `duel` replays move-hint bitstream `t` until `onTop` settles the group | (1) Hardcoded to ≤3 columns; (2) MUST exit into `onTop` (cannot exit into `pair`, `switch`, or a static threat); (3) strictly zero tempo spill (`tau_out = 0`), rejecting odd-parity groups without a winning threat; (4) flat tree bitstream `t` has NO state sharing (DAG/automaton), causing exponential blowup and forcing the `SIZE=300` cap |
| `Turns.lean` | Consumes odd columns two at a time in `TallWins` | Not integrated into single-board checker |
| `Wide.lean` / `Kind.lean` | Finite-width window + outer pairs (`h ≤ 3`) / 5-column infinite strips (`h ≤ 3`) | Specialized to `h ≤ 3` |
| `tools/heights/two-ended.cpp` | Exact bottom `K` rows + exact top `T` rows + symbolic even middle band with free moves | **Unverified experiment** — no Lean checker or soundness proof exists |

---

## 3. Baseline Measurements (`7x6`, `8x7`, `8x8`, `10x4`, `6x5`, `7x4`)

### Lean Build & Strategy Table Baselines (Measured Locally)
| Board | Outcome | Strategy File | Table Entries | Raw Size | Reply Breakdown (`plain / group / steady`) | `slean` Build Time |
|---|---|---|---:|---:|---|---:|
| `7×6` | `FirstWins` | `7x6-first-wins.txt` | 2,562 | 40,689 B | `6,517 / 3,663 / 101` | 6.0s (55.9s cold w/ libs; peak RSS 2.57 GB) |
| `6×5` | `Draw` | `6x5-{first,second}-draws.txt` | 120 + 194 | 4,716 B | `(238/121/100) + (585/305/47)` | 7.92s |
| `7×4` | `Draw` | `7x4-{first,second}-draws.txt` | 484 + 23 | 5,147 B | `(1177/272/589) + (51/62/23)` | 3.30s |
| `10×4` | `SecondWins` | `10x4-second-wins.txt` | 5,873 | 166,201 B | `24,297 / 13,920 / 1,988` | — |
| `8×7` | `FirstWins` | `8x7-first-wins.txt` | 17,702 | 343,464 B | `48,952 / 27,789 / 1,237` | — |
| `8×8` | `SecondWins` | `8x8-second-wins.txt` | 80,047 | 1,013,608 B | `303,431 / 73,886 / 14,600` | — |

### `tools/boards/check-rules` Sanity Verification
Compiled on this AVX2 host via a non-invasive AVX-512 shim (`-include avx512_shim.h`, repo untouched); **0 wrong** across 400,000 tested random positions (`6×5`, `7×6`, `8×8`, `10×4`).

### Empirical Failure Mode Breakdown of Existing `Groups` / `Plan`
Measured against an exact solver on controlled midgame positions (`10..18` empty cells, opponent-to-move, no immediate opponent win, exact win for `p`):

| Board | Exact Wins | Basic (`plan/switch`) | Steady | Groups (`SIZE=300`) | Unsettled | Failure: Odd Total Empties (`tau_out=1`) | Failure: ≥4 Odd Columns | Failure: Even Parity / Non-`onTop` / Cross-Group |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `7×6` | 400 | 29.0% | 18.8% | 70.5% | 114 | **60 (52.6%)** | **28 (24.6%)** | **26 (22.8%)** |
| `8×7` | 145 | 16.6% | 11.7% | 62.8% | 54 | **26 (48.1%)** | **20 (37.0%)** | **8 (14.8%)** |
| `10×4` | 400 | 19.2% | 7.0% | 53.8% | 184 | **90 (48.9%)** | **85 (46.2%)** | **9 (4.9%)** |

*(Note: On real `7×6` first-player games, `w*h = 42` is even so every opponent-to-move position has **odd** total empty cells; `Groups` can only fire when a static `winning` threat halts an odd column early or a 2–3 column group wins before filling. Without a tempo handoff (`handoff`) or non-`onTop` leaf exits (`pair`/`switch`/DAG state compression), >50% of exact midgame wins remain unsettled.)*

---

## 4. Mandatory Design Lock Decisions

### Decision 1 — Zero-Overhead Bitboard Layout Alignment
- Both Rust `c4pl-core` and Lean `LeanC4PL` use **stride `h + 1` per column** (`bit h c r = c * (h + 1) + r`, sentinel bit at row `h`), matching `Connect4/Position.lean` bit-for-bit.
- Rust stores board masks in `u128` (covering every board up to `w * (h + 1) ≤ 128`, including `7×6`=49, `8×7`=64, `8×8`=72, `10×4`=50, `12×5`=72, `13×4`=65) with zero bit conversion when emitting Lean `Nat` literals.
- Footprint `F : Nat` is a column bitmask (`bit c` set iff column `c` is owned).
- Threat set `G : ThreatMask` is represented as four `Nat` start-bit masks `(gV, gH, gU, gD)` corresponding to the four `IsStep h d` directions (`1`, `h+1`, `h+2`, `h`), matching `linesIn d` directly.

### Decision 2 — Standalone `LeanC4PL/` Importing Only `Connect4/Rules.lean`
- Rather than coupling to `Connect4/Duel.lean` (which is restricted to ≤3 columns, `onTop`-only exits, `tau_out = 0`, and flat trees without DAG sharing), we build a clean standalone `LeanC4PL/` library whose **only** dependency from `slean-connect4` is `Connect4/Rules.lean` (copied verbatim and SHA-256 verified).
- Benefits:
  1. **Minimal TCB:** 142 lines of `Connect4/Rules.lean` + official Lean 4.36.0 `leanchecker`.
  2. **True PL Generality:** `frame` (`*`), `handoff` (`-o`), `duel` (2–4 columns, DAG/state-indexed automata, `tau_in`/`tau_out` linear tempo, arbitrary typed leaf exits, rank check for `μ`), `claim_even`, `pair`, `switch`, `static_threat`, `case_opp`, `weaken`, `mirror`, `shift`, and v2 `band` all share one uniform semantic contract `Valid` and one soundness theorem `typecheck_sound`.
  3. **Kernel Speed:** `LeanC4PL/Typecheck.lean` uses the proven `Nat.land`/`Nat.lor`/`Nat.xor`/shift/`Nat.rec`/`Bool.rec` discipline from `Connect4/Checker.lean`.

### Decision 3 — Target Failure Modes Driving Discovery (`c4pl-miner`)
Based on the Gate 0 data above, `c4pl-miner` specifically targets the three highest-leverage blind spots of `Groups`:
1. **Linear Tempo Handoff (`handoff`, `τ_out = 1 → τ_in = 1`):** Unlocks odd-parity local controllers (52.6% of `7×6` unsettled positions!) by routing a single forced spill from an odd column/group into an absorber controller (`pair`/`switch`/even-absorber `duel`).
2. **Generalized `duel` with Non-`onTop` Leaf Exits & DAG State Sharing:** Replacing flat 300-node trees that only exit on `onTop` with state-indexed finite automata (`DuelTable`) that exit on `claim_even`, `pair`, `switch`, `static_threat`, or immediate win — slashing witness size by ≥2× and settling positions where `Groups` hit the 300-node cap or lacked an `onTop` exit.
3. **4-Column & Compositional `frame` Splits:** Disjoint 2–4 column controllers composed via `frame` + cross-border threat partitioning (`G1 ||| G2`) + `mirror`/`shift` reuse, enabling both midgame compression and Gate 4 compositional scaling (wide strip decomposition or v2 `band` two-ended certification).
