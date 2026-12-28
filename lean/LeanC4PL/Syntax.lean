import LeanC4PL.Bits

/-!
# LeanC4PL.Syntax

Deep embedding of `C4Lang` (SPEC-001 §3):
- `ThreatMask`, `Polarity` (`μ`/`ν`), `TempoKind` (`τ_in → τ_out` and mutual odd `swap`), `Goal`
- Atomic leaves: `claimEven`, `pair`, `switch`, `staticThreat`
- Generalized local reactive controller: `duel` over 2–4 columns with DAG state sharing,
  non-`onTop` leaf exits (`onTop`/`pair`/`switch`/`win`), linear tempo, and topological rank
- Structural PL combinators: `frame` (`*`), `handoff` (`-o`), `exchange` (mutual odd swap),
  `caseOpp`, `dag` (transposition-shared search prefix), `weaken`, `mirror`, `shift`
-/

namespace LeanC4PL

open Connect4

/-- Four directional bitmasks of opponent 4-in-a-row line start bits (matching `linesIn d`). -/
structure ThreatMask where
  v : Nat  -- vertical (step 1)
  h : Nat  -- horizontal (step height + 1)
  u : Nat  -- diagonal up `/` (step height + 2)
  d : Nat  -- diagonal down `\` (step height)
  deriving DecidableEq, Repr

namespace ThreatMask

def empty : ThreatMask := ⟨0, 0, 0, 0⟩

def union (a b : ThreatMask) : ThreatMask :=
  ⟨Nat.lor a.v b.v, Nat.lor a.h b.h, Nat.lor a.u b.u, Nat.lor a.d b.d⟩

/-- Every valid 4-in-a-row line on a `w × h` board. -/
def all (w h : Nat) : ThreatMask :=
  let board := rows h h w
  ⟨linesIn 1 board, linesIn (Nat.add h 1) board, linesIn (Nat.add h 2) board, linesIn h board⟩

/-- True iff `a ⊆ b` bitwise across all 4 directions. -/
noncomputable def subset (a b : ThreatMask) : Bool :=
  both (Nat.beq (Nat.land a.v b.v) a.v) <|
  both (Nat.beq (Nat.land a.h b.h) a.h) <|
  both (Nat.beq (Nat.land a.u b.u) a.u)
       (Nat.beq (Nat.land a.d b.d) a.d)

/-- Membership of line `(dir, startBit)` in `G`. -/
def Has (G : ThreatMask) (height dir startBit : Nat) : Prop :=
  (dir = 1 ∧ G.v.testBit startBit = true) ∨
  (dir = height + 1 ∧ G.h.testBit startBit = true) ∨
  (dir = height + 2 ∧ G.u.testBit startBit = true) ∨
  (dir = height ∧ G.d.testBit startBit = true)

end ThreatMask

/-- Inductive (`mu`, winning) vs coinductive (`nu`, non-losing) polarity. -/
inductive Polarity where
  | nu
  | mu
  deriving DecidableEq, Repr

namespace Polarity

def join : Polarity → Polarity → Polarity
  | .mu, _ => .mu
  | _, .mu => .mu
  | .nu, .nu => .nu

def meet : Polarity → Polarity → Polarity
  | .mu, .mu => .mu
  | _, _ => .nu

/-- `a` is at least as strong as `b` (`mu ≥ nu`). -/
def ge : Polarity → Polarity → Bool
  | .mu, _ => true
  | .nu, .nu => true
  | .nu, .mu => false

end Polarity

/-- Linear tempo contract of a regional strategy:
    - `linear tin tout`: standard linear logic `τ_in → τ_out` (`HANDOFF` preserves `tout`, `SPILL` preserves `tin`)
    - `swap`: mutual odd-parity swap (`1 ↔ 1`: either absorbs `HANDOFF` into `0 → 0`, or emits `SPILL` into `0 → 0`) -/
inductive TempoKind where
  | linear (tin tout : Bool)
  | swap
  deriving DecidableEq, Repr

/-- Regional Strategy Goal / Contract: `Strat(F, G, τ_in → τ_out, κ)` on concrete starting slice `(mine0, opp0, next0)`. -/
structure Goal where
  w : Nat
  h : Nat
  mine0 : Nat
  opp0 : Nat
  next0 : Nat
  footprint : Nat
  threats : ThreatMask
  tempo : TempoKind
  kappa : Polarity
  deriving DecidableEq, Repr

/-- Static Allis-style threat dominance leaves. -/
inductive StaticTag where
  | tooLate
  | safePairs (pairs : Nat)
  | steady (steadyCols : Nat)
  deriving DecidableEq, Repr

/-- Terminal leaf exits supported inside a `duel` automaton state. -/
inductive DuelExit where
  | onTop
  | pair (c1 c2 : Nat)
  | switch (c1 c2 : Nat)
  | win
  deriving DecidableEq, Repr

/-- Reaction to an opponent move in a column of a `duel` automaton. -/
inductive DuelBranch where
  | winTop
  | replyWin (d : Nat)
  | reply (d : Nat) (nextState : Nat)
  | spill (nextState : Nat)
  deriving DecidableEq, Repr

/-- One node of a topologically ordered `DuelTable` DAG (state `i` may only transition to `j < i`). -/
structure DuelState where
  ob : Nat
  pb : Nat
  nx : Nat
  tempo : TempoKind
  kappa : Polarity
  exit? : Option DuelExit
  handoff? : Option (Nat × Option Nat)
  moves : List (Nat × DuelBranch)
  deriving DecidableEq, Repr

/-- Generalized local finite-state reactive controller over 2–4 columns. -/
structure DuelTable where
  cols : List Nat
  states : Array DuelState
  deriving DecidableEq, Repr

mutual

/-- Reply from a node in a transposition-shared strategy DAG. -/
inductive DagReply where
  | toTable (d : Nat)
  | toMirror (d : Nat)
  | toExpr (d : Nat) (e : C4Expr)

/-- Balanced BST of strategy DAG entries keyed by `mine + next` (supports chunked checking). -/
inductive DagTree where
  | entry (mine opp next : Nat) (replies : List (Nat × DagReply))
  | split (left : DagTree) (key : Nat) (right : DagTree)

/-- Core `C4Lang` expression grammar (SPEC-001 §3.2). -/
inductive C4Expr where
  | claimEven (c : Nat)
  | pair (c1 c2 : Nat)
  | switch (c1 c2 : Nat)
  | staticThreat (tag : StaticTag)
  | duel (table : DuelTable)
  | frame (g1 : Goal) (e1 : C4Expr) (g2 : Goal) (e2 : C4Expr)
  | handoff (g1 : Goal) (e1 : C4Expr) (g2 : Goal) (e2 : C4Expr)
  | exchange (g1 : Goal) (e1 : C4Expr) (g2 : Goal) (e2 : C4Expr)
  | caseOpp (branches : List (Nat × Nat × C4Expr))
  | dag (tree : DagTree)
  | weaken (gInner : Goal) (e : C4Expr)
  | mirror (e : C4Expr)
  | shift (k : Nat) (e : C4Expr)

end

end LeanC4PL
