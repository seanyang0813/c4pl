import LeanC4PL.Semantics

/-!
# LeanC4PL.Typecheck

Decidable, kernel-tuned bidirectional typechecker `typecheck : C4Expr → Goal → Bool`
aligned bit-for-bit with `Connect4/Position.lean` (stride `h + 1` per column) and
using `Nat.land`, `Nat.lor`, `Nat.xor`, shifts, `Nat.beq`, `Nat.rec`, and `Bool.rec`
for fast official Lean 4 kernel reduction.
-/

namespace LeanC4PL

open Connect4

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## Helper predicates on bitmasks -/

/-- `a ⊆ b` bitwise (`a &. b == a`). -/
noncomputable def maskSub (a b : Nat) : Bool := Nat.beq (a &. b) a

/-- Cells below all 4 positions of the line starting at `i` in direction `d`. -/
def underLine (h d i : Nat) : Nat :=
  (under h i |. under h (Nat.add i d)) |.
  (under h (Nat.add i (Nat.mul 2 d)) |. under h (Nat.add i (Nat.mul 3 d)))

/-- `TooLate`: when the opponent completes line `(d, i)`, `p` already has 4-in-a-row from `mine` + answers above `low`. -/
noncomputable def late (h mine low d i : Nat) : Bool :=
  four h (mine |. ((low &. underLine h d i) <<. 1))

/-- Every threatened line `(d, i) ∈ G` present in `theirs` must be absent (no `late` fallback). -/
noncomputable def noDirectThreats (h theirs : Nat) (G : ThreatMask) : Bool :=
  both (Nat.beq (linesIn 1 theirs &. G.v) 0) <|
  both (Nat.beq (linesIn (Nat.add h 1) theirs &. G.h) 0) <|
  both (Nat.beq (linesIn (Nat.add h 2) theirs &. G.u) 0)
       (Nat.beq (linesIn h theirs &. G.d) 0)

/-- Every threatened line `(d, i) ∈ G` present in `theirs` must satisfy `late h mine low d i`. -/
noncomputable def threatsSafeLate (h mine low theirs : Nat) (G : ThreatMask) : Bool :=
  both (Nat.beq (linesIn 1 theirs &. G.v) 0) <|
  both (every (late h mine low (Nat.add h 1)) 64 (linesIn (Nat.add h 1) theirs &. G.h)) <|
  both (every (late h mine low (Nat.add h 2)) 64 (linesIn (Nat.add h 2) theirs &. G.u))
       (every (late h mine low h) 64 (linesIn h theirs &. G.d))

/-- Next landing mask in footprint `F` after dropping on single bit `m` in column `c`. -/
def nextInCol (h nx m c : Nat) : Nat :=
  (nx ^. m) |. ((m <<. 1) &. column h h c)

/-- Every second cell of `n` cells down from row `n - 1` (matching `Connect4/Checker.lean`'s `odds`). -/
noncomputable def odds (n : Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat) 0
    (fun k x => (Nat.sub (Nat.pow 2 (Nat.succ k)) 1) ^. x) n

/-- Cells with an even number of cells above them in columns `0 .. w-1`. -/
noncomputable def stripes (h w : Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat) 0
    (fun c x => x |. (odds h <<. Nat.mul c (Nat.add h 1))) w

/-- Empty cells of column `c` that opponent gets before a switch (same parity as top row `h - 1`). -/
noncomputable def firstsCol (h next c : Nat) : Nat :=
  let e := column h h c
  let land := landing h next c
  (e ^. (e &. under h (Nat.log2 land))) &. (odds h <<. Nat.mul c (Nat.add h 1))

/-- The remaining empty cells of column `c` (that opponent gets after a switch). -/
noncomputable def secondsCol (h next c : Nat) : Nat :=
  let e := column h h c
  let land := landing h next c
  let f := e ^. (e &. under h (Nat.log2 land))
  f ^. (f &. (odds h <<. Nat.mul c (Nat.add h 1)))

/-- `x` if `c` else `0`. -/
noncomputable def cellsIf (c : Bool) (x : Nat) : Nat := Bool.rec 0 x c

/-- `through d n v`: does `n` contain 4 bits spaced by `d` touching `v`? -/
noncomputable def through (d n v : Nat) : Bool :=
  let n₂ := n &. (n >>. d)
  let v₂ := v |. (v >>. d)
  some? (n₂ &. (n₂ >>. Nat.add d d) &. (v₂ |. (v₂ >>. Nat.add d d)))

/-- Parity of empty cells in columns of `F \ C` is even? -/
noncomputable def evenlyInF (h odd F C w : Nat) : Bool :=
  Nat.rec (motive := fun _ => Bool) true
    (fun c r =>
      Bool.rec r
        (Bool.rec (Bool.xor r (some? (odd &. column h h c))) r (Nat.testBit C c))
        (Nat.testBit F c)) w

/-! ## Atomic Leaf Checkers -/

/-- General answer-on-top checker on arbitrary footprint `F` (handles `claimEven`, `tooLate`, `DuelExit.onTop`). -/
noncomputable def checkOnTopCore (w h mine0 opp0 next0 F : Nat) (G : ThreatMask)
    (tempo : TempoKind) (kappa : Polarity) : Bool :=
  let board := rows h h w
  let cells := colCells h F w
  let outside := board ^. cells
  let start := next0 &. cells
  let low := onTop w h (winning h mine0) start
  let top := rows h (Nat.sub h 1) w
  let lowAns := low &. top
  let theirs := outside |. ((opp0 &. cells) |. low)
  let ours := mine0 |. (lowAns <<. 1)
  match tempo with
  | .linear false false =>
    both (Nat.beq (low |. top) top) <|
    both (threatsSafeLate h mine0 lowAns theirs G)
         (pick (kappa == .mu) (four h ours) true)
  | .linear false true =>
    -- Single odd column `F = {c}` emitting 1 spill when opponent reaches row `h - 1`.
    -- Must be `nu` (spilling leaves `F` full without forcing a win).
    both (kappa == .nu) <|
    both (Nat.beq (F &. (Nat.sub F 1)) 0) <|
    both (some? (F &. allCols w))
         (threatsSafeLate h mine0 lowAns theirs G)
  | .linear true _ =>
    -- Linear absorber `1 -> tout` via onTop only when `p` wins before opponent can exhaust `F`:
    -- specifically single column with `landing ≠ 0`, winning cell right above `landing`, and valid after `HANDOFF`.
    let c := Nat.log2 F
    let m := landing h next0 c
    let u := (m <<. 1) &. column h h c
    let next1 := after next0 m
    both (Nat.beq F (Nat.pow 2 c)) <|
    both (Nat.blt c w) <|
    both (some? m) <|
    both (some? (winning h mine0 &. u)) <|
    both (noDirectThreats h (outside |. (opp0 &. cells) |. m) G)
         (let low1 := onTop w h (winning h (mine0 |. m)) (next1 &. cells)
          let low1Ans := low1 &. top
          let theirs1 := outside |. ((opp0 &. cells) |. low1)
          let ours1 := (mine0 |. m) |. (low1Ans <<. 1)
          match tempo with
          | .linear true false =>
            both (Nat.beq (low1 |. top) top) <|
            both (threatsSafeLate h (mine0 |. m) low1Ans theirs1 G)
                 (pick (kappa == .mu) (four h ours1) true)
          | .linear true true =>
            both (kappa == .nu)
                 (threatsSafeLate h (mine0 |. m) low1Ans theirs1 G)
          | _ => false)
  | .swap =>
    -- Single odd column `c` supporting mutual odd-parity swap (`1 ↔ 1`)!
    let c := Nat.log2 F
    let land := landing h next0 c
    let fi := firstsCol h next0 c
    let si := secondsCol h next0 c
    let all := outside |. ((opp0 &. cells) |. (fi |. si))
    let theirsNorm := outside |. ((opp0 &. cells) |. fi)
    let winEverySwitch := every (fun k =>
      four h (mine0 |. ((si &. under h k) |. (fi ^. (fi &. under h k))))) h fi
    both (Nat.beq F (Nat.pow 2 c)) <|
    both (Nat.blt c w) <|
    both (some? land) <|
    both (some? (land &. fi)) <|
    both (Nat.beq (linesIn 1 theirsNorm &. G.v) 0) <|
    both (Nat.beq (linesIn (Nat.add h 1) all &. G.h) 0) <|
    both (Nat.beq (linesIn (Nat.add h 2) all &. G.u) 0) <|
    both (Nat.beq (linesIn h all &. G.d) 0)
         (pick (kappa == .mu) winEverySwitch true)

/-- `claimEven c`: single-column answer-on-top (`0 -> 0`, `0 -> 1`, `1 -> tout`, or `swap`). -/
noncomputable def checkClaimEven (c : Nat) (g : Goal) : Bool :=
  both (Nat.blt c g.w) <|
  both (Nat.beq g.footprint (Nat.pow 2 c))
       (checkOnTopCore g.w g.h g.mine0 g.opp0 g.next0 g.footprint g.threats g.tempo g.kappa)

/-- Check `pair c1 c2` on footprint `F` containing `c1, c2` (other columns of `F` answered on top). -/
noncomputable def checkPairInF (w h mine0 opp0 next0 F : Nat) (G : ThreatMask)
    (tempo : TempoKind) (kappa : Polarity) (c1 c2 : Nat) : Bool :=
  match tempo with
  | .linear false false =>
    let board := rows h h w
    let cells := colCells h F w
    let outside := board ^. cells
    let m1 := landing h next0 c1
    let m2 := landing h next0 c2
    let pcells := m1 |. m2
    let start := after next0 pcells &. cells
    let low := onTop w h (winning h mine0) start
    let top := rows h (Nat.sub h 1) w
    let theirs := outside |. ((opp0 &. cells) |. (pcells |. low))
    let ours := mine0 |. (low <<. 1)
    let unblocked (d s : Nat) : Nat :=
      let bothPair := linesAt d m1 &. linesAt d m2
      s ^. (s &. bothPair)
    both (Nat.blt c1 w) <|
    both (Nat.blt c2 w) <|
    both (Bool.not (Nat.beq c1 c2)) <|
    both (Nat.testBit F c1) <|
    both (Nat.testBit F c2) <|
    both (some? m1) <|
    both (some? m2) <|
    both (Nat.beq (low |. top) top) <|
    both (Nat.beq (linesIn 1 theirs &. G.v) 0) <|
    both (every (late h mine0 low (Nat.add h 1)) 64 (unblocked (Nat.add h 1) (linesIn (Nat.add h 1) theirs &. G.h))) <|
    both (every (late h mine0 low (Nat.add h 2)) 64 (unblocked (Nat.add h 2) (linesIn (Nat.add h 2) theirs &. G.u))) <|
    both (every (late h mine0 low h) 64 (unblocked h (linesIn h theirs &. G.d)))
         (pick (kappa == .mu)
           (Bool.or (four h ours) (both (four h (ours |. m1)) (four h (ours |. m2))))
           true)
  | _ => false

/-- Atomic `pair c1 c2`: footprint is exactly `{c1, c2}`. -/
noncomputable def checkPair (c1 c2 : Nat) (g : Goal) : Bool :=
  both (Nat.beq g.footprint (Nat.pow 2 c1 |. Nat.pow 2 c2))
       (checkPairInF g.w g.h g.mine0 g.opp0 g.next0 g.footprint g.threats g.tempo g.kappa c1 c2)

/-- `lateSwitch` for `switch c1 c2` (lines touching both `si` and `sj` are impossible; others must be late). -/
noncomputable def lateSwitch (h mine low fi si fj sj d i : Nat) : Bool :=
  let line := (Nat.pow 2 i |. Nat.pow 2 (Nat.add i d)) |.
    (Nat.pow 2 (Nat.add i (Nat.mul 2 d)) |. Nat.pow 2 (Nat.add i (Nat.mul 3 d)))
  let below := underLine h d i
  let ti := some? (line &. si)
  let tj := some? (line &. sj)
  pick (both ti tj) true <|
    four h (((mine |. (((low |. (cellsIf (Bool.not ti) fi |. cellsIf (Bool.not tj) fj)) &. below) <<. 1)) |.
      cellsIf tj si) |. cellsIf ti sj)

noncomputable def lineAnyway (h ours f s other : Nat) : Bool :=
  every (fun k => four h ((ours |. other) |. ((s &. under h k) |. (f ^. (f &. under h k))))) h f

/-- Check `switch c1 c2` inside footprint `F` containing `c1, c2` (other columns of `F` answered on top). -/
noncomputable def checkSwitchInF (w h mine0 opp0 next0 F : Nat) (G : ThreatMask)
    (tempo : TempoKind) (kappa : Polarity) (c1 c2 : Nat) : Bool :=
  match tempo with
  | .linear false false =>
    let board := rows h h w
    let cells := colCells h F w
    let outside := board ^. cells
    let fi := firstsCol h next0 c1
    let si := secondsCol h next0 c1
    let fj := firstsCol h next0 c2
    let sj := secondsCol h next0 c2
    let swCols := column h h c1 |. column h h c2
    let start := (next0 &. cells) ^. ((next0 &. cells) &. swCols)
    let low := onTop w h (winning h mine0) start
    let top := rows h (Nat.sub h 1) w
    let theirs := outside |. ((opp0 &. cells) |. (low |. (fi |. fj)))
    let all := theirs |. (si |. sj)
    let ours := mine0 |. (low <<. 1)
    both (Nat.blt c1 w) <|
    both (Nat.blt c2 w) <|
    both (Bool.not (Nat.beq c1 c2)) <|
    both (Nat.testBit F c1) <|
    both (Nat.testBit F c2) <|
    both (some? (landing h next0 c1 &. fi)) <|
    both (some? (landing h next0 c2 &. fj)) <|
    both (Nat.beq (low |. top) top) <|
    both (Nat.beq (linesIn 1 theirs &. G.v) 0) <|
    both (every (lateSwitch h mine0 low fi si fj sj (Nat.add h 1)) 64 (linesIn (Nat.add h 1) all &. G.h)) <|
    both (every (lateSwitch h mine0 low fi si fj sj (Nat.add h 2)) 64 (linesIn (Nat.add h 2) all &. G.u)) <|
    both (every (lateSwitch h mine0 low fi si fj sj h) 64 (linesIn h all &. G.d))
         (pick (kappa == .mu)
           (Bool.or (four h ours) (both (lineAnyway h ours fi si sj) (lineAnyway h ours fj sj si)))
           true)
  | _ => false

/-- Atomic `switch c1 c2`: footprint is exactly `{c1, c2}`. -/
noncomputable def checkSwitch (c1 c2 : Nat) (g : Goal) : Bool :=
  both (Nat.beq g.footprint (Nat.pow 2 c1 |. Nat.pow 2 c2))
       (checkSwitchInF g.w g.h g.mine0 g.opp0 g.next0 g.footprint g.threats g.tempo g.kappa c1 c2)

/-- Helper for `safePairs`: validate disjoint non-full pairs in `q` (10 bits per pair: 5 for a, 5 for b) within `F`. -/
noncomputable def withPairsInF (w h next F n : Nat) : Nat → Nat → (Nat → Bool) → Bool :=
  Nat.rec (motive := fun _ => Nat → Nat → (Nat → Bool) → Bool) (fun _ cells k => k cells)
    (fun _ more q cells k => pick (Nat.beq q 0) (k cells) <|
      let ca := Nat.mod q 32
      let cb := Nat.mod (Nat.div q 32) 32
      let a := landing h next ca
      let b := landing h next cb
      both (Nat.blt ca w) <| both (Nat.blt cb w) <|
      both (Nat.testBit F ca) <| both (Nat.testBit F cb) <|
      both (some? a) <| both (some? b) <|
      both (Nat.beq (cells &. a) 0) <| both (Nat.beq ((cells |. a) &. b) 0) <|
      more (Nat.div q 1024) ((cells |. a) |. b) k) n

/-- Remove all lines in `s` that contain both landing cells of any pair in `q`. -/
noncomputable def blockedByPairs (h next d n : Nat) : Nat → Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Nat → Bool) (fun _ s => Nat.beq s 0)
    (fun _ more q s => pick (Nat.beq s 0) true <| pick (Nat.beq q 0) false <|
      let a := linesAt d (landing h next (Nat.mod q 32))
      let b := linesAt d (landing h next (Nat.mod (Nat.div q 32) 32))
      more (Nat.div q 1024) (s ^. (s &. (a &. b)))) n

/-- Check `staticThreat`: `.tooLate`, `.safePairs`, or `.steady`. -/
noncomputable def checkStaticThreat (tag : StaticTag) (g : Goal) : Bool :=
  match tag with
  | .tooLate =>
    checkOnTopCore g.w g.h g.mine0 g.opp0 g.next0 g.footprint g.threats g.tempo g.kappa
  | .safePairs pairs =>
    match g.tempo, g.kappa with
    | .linear false tout, .nu =>
      let board := rows g.h g.h g.w
      let cells := colCells g.h g.footprint g.w
      let room := g.next0 &. cells
      let fullBoard := Nat.beq (g.footprint &. allCols g.w) (allCols g.w)
      both (pick (Bool.or tout fullBoard) true (evenlyInF g.h (room &. stripes g.h g.w) g.footprint 0 g.w)) <|
      withPairsInF g.w g.h g.next0 g.footprint (Nat.succ g.w) pairs 0 fun _ =>
        let theirs := (board ^. cells) |. (cells ^. (cells &. g.mine0))
        both (Nat.beq (linesIn 1 theirs &. g.threats.v) 0) <|
        both (blockedByPairs g.h g.next0 (Nat.add g.h 1) (Nat.succ g.w) pairs (linesIn (Nat.add g.h 1) theirs &. g.threats.h)) <|
        both (blockedByPairs g.h g.next0 (Nat.add g.h 2) (Nat.succ g.w) pairs (linesIn (Nat.add g.h 2) theirs &. g.threats.u))
             (blockedByPairs g.h g.next0 g.h (Nat.succ g.w) pairs (linesIn g.h theirs &. g.threats.d))
    | _, _ => false
  | .steady steadyCols =>
    match g.tempo with
    | .linear false tout =>
      let board := rows g.h g.h g.w
      let cellsF := colCells g.h g.footprint g.w
      let cellsC := colCells g.h steadyCols g.w
      let outsideF := board ^. cellsF
      let room := g.next0 &. cellsF
      let freeF := cellsF ^. (cellsF &. (g.mine0 |. g.opp0))
      let low := onTop g.w g.h (winning g.h g.mine0) room &. cellsC
      let top := rows g.h (Nat.sub g.h 1) g.w
      let lowAns := low &. top
      let theirs := outsideF |. ((g.opp0 &. cellsF) |. (low |. (freeF ^. (freeF &. cellsC))))
      let vTheirs := outsideF |. ((g.opp0 &. cellsF) |. room)
      let loose := ((g.opp0 &. cellsF) |. room) ^. (((g.opp0 &. cellsF) |. room) &. ((g.mine0 &. top) <<. 1))
      let singleC := both (Nat.beq steadyCols (Nat.pow 2 (Nat.log2 steadyCols))) (some? steadyCols)
      let fullBoard := Nat.beq (g.footprint &. allCols g.w) (allCols g.w)
      let badDir (d th : Nat) : Bool :=
        let l := linesIn d theirs &. th
        let v₂ := loose |. (loose >>. d)
        let touch := v₂ |. (v₂ >>. Nat.add d d)
        let crossOut := linesAt d outsideF
        some? (l &. (touch |. crossOut))
      both (maskSub steadyCols g.footprint) <|
      both (evenlyInF g.h (room &. stripes g.h g.w) g.footprint steadyCols g.w) <|
      both (pick tout (both (g.kappa == .nu) singleC)
        (Bool.or (Nat.beq (low |. top) top) (both fullBoard (both (g.kappa == .nu) singleC)))) <|
      both (pick (g.kappa == .mu) (four g.h (g.mine0 |. (lowAns <<. 1))) true) <|
      both (Nat.beq (linesIn 1 vTheirs &. g.threats.v) 0) <|
      both (Bool.not (badDir (Nat.add g.h 1) g.threats.h)) <|
      both (Bool.not (badDir (Nat.add g.h 2) g.threats.u))
           (Bool.not (badDir g.h g.threats.d))
    | _ => false

/-! ## Generalized 2–4 Column DAG Duel Checker -/

def colsMask : List Nat → Nat
  | [] => 0
  | c :: cs => Nat.lor (Nat.pow 2 c) (colsMask cs)

def colsDistinctInBounds (w : Nat) : List Nat → Bool
  | [] => true
  | c :: cs => (c < w) && !(cs.contains c) && colsDistinctInBounds w cs

def lookupBranch (c : Nat) : List (Nat × DuelBranch) → Option DuelBranch
  | [] => none
  | (c', br) :: rest => if c == c' then some br else lookupBranch c rest

noncomputable def checkDuelExit (g : Goal) (mine_s opp_s nx_s : Nat)
    (tempo : TempoKind) (kappa : Polarity) : DuelExit → Bool
  | .onTop =>
    checkOnTopCore g.w g.h mine_s opp_s nx_s g.footprint g.threats tempo kappa
  | .pair c1 c2 =>
    checkPairInF g.w g.h mine_s opp_s nx_s g.footprint g.threats tempo kappa c1 c2
  | .switch c1 c2 =>
    checkSwitchInF g.w g.h mine_s opp_s nx_s g.footprint g.threats tempo kappa c1 c2
  | .win =>
    four g.h mine_s

/-- Verify one state `idx` of a topologically-ordered `DuelTable` DAG (jumps strictly `< idx`). -/
noncomputable def checkDuelState (g : Goal) (t : DuelTable) (idx : Nat) : Bool :=
  match t.states[idx]? with
  | none => false
  | some st =>
    let board := rows g.h g.h g.w
    let cells := colCells g.h g.footprint g.w
    let outside := board ^. cells
    let mine_s := g.mine0 |. st.pb
    let opp_s := (g.opp0 &. cells) |. st.ob
    let W := winning g.h mine_s
    match st.exit? with
    | some ex => checkDuelExit g mine_s opp_s st.nx st.tempo st.kappa ex
    | none =>
      let okBlocked := noDirectThreats g.h (outside |. opp_s) g.threats
      let okNonEmpty :=
        if st.kappa == .mu && st.tempo.canSpill == false then some? (st.nx &. cells) else true
      let okHandoff :=
        if st.tempo.canHandoff then
          match st.handoff? with
          | none => false
          | some (d, nextOpt) =>
            let y := landing g.h st.nx d
            both (t.cols.contains d) <|
            both (some? y) <|
              match nextOpt with
              | none => some? (W &. y)
              | some j =>
                both (Nat.blt j idx) <|
                  match t.states[j]? with
                  | none => false
                  | some sj =>
                    both (Nat.beq sj.ob st.ob) <|
                    both (Nat.beq sj.pb (st.pb |. y)) <|
                    both (Nat.beq sj.nx (nextInCol g.h st.nx y d)) <|
                    both (sj.tempo == st.tempo.afterHandoff)
                         (sj.kappa == st.kappa)
        else true
      let okMoves := t.cols.all fun c =>
        let m := landing g.h st.nx c
        pick (Nat.beq m 0) true <|
          let ob1 := st.ob |. m
          let nx1 := nextInCol g.h st.nx m c
          let okOpp := noDirectThreats g.h (outside |. (g.opp0 &. cells) |. ob1) g.threats
          both okOpp <|
            match lookupBranch c st.moves with
            | none => false
            | some .winTop =>
              some? (W &. ((m <<. 1) &. column g.h g.h c))
            | some (.replyWin d) =>
              let y := landing g.h nx1 d
              both (t.cols.contains d) <| both (some? y) (some? (W &. y))
            | some (.reply d j) =>
              let y := landing g.h nx1 d
              both (t.cols.contains d) <|
              both (some? y) <|
              both (Nat.blt j idx) <|
                match t.states[j]? with
                | none => false
                | some sj =>
                  both (Nat.beq sj.ob ob1) <|
                  both (Nat.beq sj.pb (st.pb |. y)) <|
                  both (Nat.beq sj.nx (nextInCol g.h nx1 y d)) <|
                  both (sj.tempo == st.tempo)
                       (sj.kappa == st.kappa)
            | some (.spill j) =>
              both st.tempo.canSpill <|
              both (Nat.blt j idx) <|
                match t.states[j]? with
                | none => false
                | some sj =>
                  both (Nat.beq sj.ob ob1) <|
                  both (Nat.beq sj.pb st.pb) <|
                  both (Nat.beq sj.nx nx1) <|
                  both (sj.tempo == st.tempo.afterSpill)
                       (sj.kappa == st.tempo.spillKappa st.kappa)
      both okBlocked <| both okNonEmpty <| both okHandoff okMoves

/-- Check all states `0 .. n-1` of a `DuelTable`. -/
noncomputable def checkDuelStates (g : Goal) (t : DuelTable) : Nat → Bool
  | 0 => true
  | n + 1 => both (checkDuelStates g t n) (checkDuelState g t n)

/-- Complete checker for `duel t` against `g`. -/
noncomputable def checkDuel (t : DuelTable) (g : Goal) : Bool :=
  let n := t.states.size
  let cells := colCells g.h g.footprint g.w
  both (Nat.blt 0 t.cols.length) <|
  both (Nat.ble t.cols.length 4) <|
  both (colsDistinctInBounds g.w t.cols) <|
  both (Nat.beq (colsMask t.cols) g.footprint) <|
  both (Nat.blt 0 n) <|
  both (checkDuelStates g t n) <|
    match t.states[n - 1]? with
    | none => false
    | some root =>
      both (Nat.beq root.ob 0) <|
      both (Nat.beq root.pb 0) <|
      both (Nat.beq root.nx (g.next0 &. cells)) <|
      both (root.tempo == g.tempo)
           (root.kappa == g.kappa)

/-! ## Spatial Symmetry Helpers (`mirror` and `shift`) -/

noncomputable def mirrorThreats (w h : Nat) (G : ThreatMask) : ThreatMask :=
  { v := mirrorMask h w G.v
    h := mirrorMask h w G.h >>. Nat.mul 3 (Nat.add h 1)
    u := mirrorMask h w G.d >>. Nat.mul 3 (Nat.add h 2)
    d := mirrorMask h w G.u >>. Nat.mul 3 h }

noncomputable def mirrorGoal (g : Goal) : Goal :=
  { w := g.w
    h := g.h
    mine0 := mirrorMask g.h g.w g.mine0
    opp0 := mirrorMask g.h g.w g.opp0
    next0 := mirrorMask g.h g.w g.next0
    footprint := mirrorCols g.w g.footprint
    threats := mirrorThreats g.w g.h g.threats
    tempo := g.tempo
    kappa := g.kappa }

def shiftThreats (h k : Nat) (G : ThreatMask) : ThreatMask :=
  let s := Nat.mul k (Nat.add h 1)
  { v := G.v >>. s, h := G.h >>. s, u := G.u >>. s, d := G.d >>. s }

noncomputable def shiftThreatsExact (h k : Nat) (G : ThreatMask) : Bool :=
  let s := Nat.mul k (Nat.add h 1)
  both (Nat.beq ((G.v >>. s) <<. s) G.v) <|
  both (Nat.beq ((G.h >>. s) <<. s) G.h) <|
  both (Nat.beq ((G.u >>. s) <<. s) G.u)
       (Nat.beq ((G.d >>. s) <<. s) G.d)

def shiftGoal (k : Nat) (g : Goal) : Goal :=
  let s := Nat.mul k (Nat.add g.h 1)
  { w := Nat.sub g.w k
    h := g.h
    mine0 := g.mine0 >>. s
    opp0 := g.opp0 >>. s
    next0 := g.next0 >>. s
    footprint := g.footprint >>. k
    threats := shiftThreats g.h k g.threats
    tempo := g.tempo
    kappa := g.kappa }

/-! ## Transposition-Shared Strategy DAG (`DagTree`) -/

noncomputable def DagTree.find (t : DagTree) (key mine opp next : Nat) : Bool :=
  match t with
  | .entry m o nx _ => both (Nat.beq m mine) <| both (Nat.beq o opp) (Nat.beq nx next)
  | .split l k r => Bool.rec (r.find key mine opp next) (l.find key mine opp next) (Nat.ble key k)

noncomputable def DagTree.all (f : Nat → Nat → Nat → List (Nat × DagReply) → Bool) : DagTree → Bool
  | .entry m o nx rs => f m o nx rs
  | .split l _ r => both (l.all f) (r.all f)

theorem DagTree.all_split {f : Nat → Nat → Nat → List (Nat × DagReply) → Bool}
    {l r : DagTree} {k : Nat} (hl : l.all f = true) (hr : r.all f = true) :
    (DagTree.split l k r).all f = true :=
  both_iff.2 ⟨hl, hr⟩

def lookupDagReply (c : Nat) : List (Nat × DagReply) → Option DagReply
  | [] => none
  | (c', r) :: rest => if c == c' then some r else lookupDagReply c rest

def lookupCaseBranch (c : Nat) : List (Nat × Nat × C4Expr) → Option (Nat × C4Expr)
  | [] => none
  | (c', d, e) :: rest => if c == c' then some (d, e) else lookupCaseBranch c rest

noncomputable def columnsAll (f : Nat → Bool) (w : Nat) : Bool :=
  Nat.rec (motive := fun _ => Bool) true (fun c more => both more (f c)) w

/-! ## Master Bidirectional Typechecker (`typecheck`) -/

mutual

/-- Check `caseOpp` branch for column `c` directly by structural recursion on `branches`. -/
noncomputable def checkCaseLookup (g : Goal) (c opp1 nx1 : Nat) : List (Nat × Nat × C4Expr) → Bool
  | [] => false
  | (c', d, eSub) :: rest =>
    pick (Nat.beq c c')
      (let r := landing g.h nx1 d
       both (Nat.blt d g.w) <|
       both (Nat.testBit g.footprint d) <|
       both (some? r) <|
         typecheck eSub
           { g with mine0 := g.mine0 |. r, opp0 := opp1, next0 := after nx1 r })
      (checkCaseLookup g c opp1 nx1 rest)

/-- Check `DagReply` for column `c` directly by structural recursion on `replies`. -/
noncomputable def checkDagReplyLookup (w h : Nat) (kappa : Polarity) (rootTree : DagTree)
    (mine opp1 nx1 c : Nat) : List (Nat × DagReply) → Bool
  | [] => false
  | (c', rep) :: rest =>
    pick (Nat.beq c c')
      (match rep with
       | .toTable d =>
         let r := landing h nx1 d
         let mine' := mine |. r
         let nx' := after nx1 r
         both (Nat.blt d w) <| both (some? r) (rootTree.find (Nat.add mine' nx') mine' opp1 nx')
       | .toMirror d =>
         let r := landing h nx1 d
         let mm := mirrorMask h w (mine |. r)
         let mo := mirrorMask h w opp1
         let mn := mirrorMask h w (after nx1 r)
         both (Nat.blt d w) <| both (some? r) (rootTree.find (Nat.add mm mn) mm mo mn)
       | .toExpr d eSub =>
         let r := landing h nx1 d
         both (Nat.blt d w) <| both (some? r) <|
           typecheck eSub
             { w, h, mine0 := mine |. r, opp0 := opp1, next0 := after nx1 r,
               footprint := allCols w, threats := ThreatMask.all w h,
               tempo := .linear false false, kappa })
      (checkDagReplyLookup w h kappa rootTree mine opp1 nx1 c rest)

/-- Check every entry of a `DagTree` (supports `checkDagTree_split` for parallel chunking). -/
noncomputable def checkDagTree (w h : Nat) (kappa : Polarity) (rootTree : DagTree) : DagTree → Bool
  | .entry mine opp next replies =>
    let board := rows h h w
    let wins := winning h mine &. board
    both (Nat.beq (winning h opp &. board &. next) 0) <|
    both (pick (kappa == .mu) (some? (next &. board)) true) <|
      columnsAll (fun c =>
        let m := landing h next c
        pick (Nat.beq m 0) true <|
          let opp1 := opp |. m
          let nx1 := after next m
          pick (some? (wins &. nx1)) true <|
          pick (both (kappa == .nu) (Nat.beq (nx1 &. board) 0)) true <|
            checkDagReplyLookup w h kappa rootTree mine opp1 nx1 c replies) w
  | .split l _ r =>
    both (checkDagTree w h kappa rootTree l) (checkDagTree w h kappa rootTree r)

/-- Decidable `C4Lang` bidirectional typechecker (`typecheck e g = true → Valid g`). -/
noncomputable def typecheck : C4Expr → Goal → Bool
  | .claimEven c, g => checkClaimEven c g
  | .pair c1 c2, g => checkPair c1 c2 g
  | .switch c1 c2, g => checkSwitch c1 c2 g
  | .staticThreat tag, g => checkStaticThreat tag g
  | .duel t, g => checkDuel t g
  | .frame g1 e1 g2 e2, g =>
    both (g.tempo == .linear false false) <|
    both (g1.tempo == .linear false false) <|
    both (g2.tempo == .linear false false) <|
    both (Nat.beq g1.w g.w) <| both (Nat.beq g2.w g.w) <|
    both (Nat.beq g1.h g.h) <| both (Nat.beq g2.h g.h) <|
    both (Nat.beq g1.mine0 g.mine0) <| both (Nat.beq g2.mine0 g.mine0) <|
    both (Nat.beq g1.opp0 g.opp0) <| both (Nat.beq g2.opp0 g.opp0) <|
    both (Nat.beq g1.next0 g.next0) <| both (Nat.beq g2.next0 g.next0) <|
    both (Nat.beq (g1.footprint &. g2.footprint) 0) <|
    both (Nat.beq (g1.footprint |. g2.footprint) g.footprint) <|
    both (some? (g1.footprint &. allCols g.w)) <|
    both (some? (g2.footprint &. allCols g.w)) <|
    both (g.threats.subset (g1.threats.union g2.threats)) <|
    both ((g1.kappa.join g2.kappa).ge g.kappa) <|
    both (typecheck e1 g1) (typecheck e2 g2)
  | .handoff g1 e1 g2 e2, g =>
    match g.tempo, g1.tempo, g2.tempo with
    | .linear false tout2, .linear false true, .linear true tout2' =>
      both (tout2 == tout2') <|
      both (Nat.beq g1.w g.w) <| both (Nat.beq g2.w g.w) <|
      both (Nat.beq g1.h g.h) <| both (Nat.beq g2.h g.h) <|
      both (Nat.beq g1.mine0 g.mine0) <| both (Nat.beq g2.mine0 g.mine0) <|
      both (Nat.beq g1.opp0 g.opp0) <| both (Nat.beq g2.opp0 g.opp0) <|
      both (Nat.beq g1.next0 g.next0) <| both (Nat.beq g2.next0 g.next0) <|
      both (Nat.beq (g1.footprint &. g2.footprint) 0) <|
      both (Nat.beq (g1.footprint |. g2.footprint) g.footprint) <|
      both (some? (g1.footprint &. allCols g.w)) <|
      both (some? (g2.footprint &. allCols g.w)) <|
      both (g.threats.subset (g1.threats.union g2.threats)) <|
      both ((g1.kappa.join g2.kappa).ge g.kappa) <|
      both (typecheck e1 g1) (typecheck e2 g2)
    | _, _, _ => false
  | .exchange g1 e1 g2 e2, g =>
    both (g.tempo == .linear false false) <|
    both (g1.tempo == .swap) <|
    both (g2.tempo == .swap) <|
    both (Nat.beq g1.w g.w) <| both (Nat.beq g2.w g.w) <|
    both (Nat.beq g1.h g.h) <| both (Nat.beq g2.h g.h) <|
    both (Nat.beq g1.mine0 g.mine0) <| both (Nat.beq g2.mine0 g.mine0) <|
    both (Nat.beq g1.opp0 g.opp0) <| both (Nat.beq g2.opp0 g.opp0) <|
    both (Nat.beq g1.next0 g.next0) <| both (Nat.beq g2.next0 g.next0) <|
    both (Nat.beq (g1.footprint &. g2.footprint) 0) <|
    both (Nat.beq (g1.footprint |. g2.footprint) g.footprint) <|
    both (some? (g1.footprint &. allCols g.w)) <|
    both (some? (g2.footprint &. allCols g.w)) <|
    both (g.threats.subset (g1.threats.union g2.threats)) <|
    both ((g1.kappa.meet g2.kappa).ge g.kappa) <|
    both (typecheck e1 g1) (typecheck e2 g2)
  | .caseOpp branches, g =>
    match g.tempo with
    | .linear false false =>
      let board := rows g.h g.h g.w
      let cells := colCells g.h g.footprint g.w
      let outside := board ^. cells
      let wins := winning g.h g.mine0 &. cells
      both (noDirectThreats g.h (outside |. (g.opp0 &. cells)) g.threats) <|
      both (pick (g.kappa == .mu) (some? (g.next0 &. cells)) true) <|
        columnsAll (fun c =>
          pick (Nat.testBit g.footprint c)
            (let m := landing g.h g.next0 c
             pick (Nat.beq m 0) true <|
               let opp1 := g.opp0 |. m
               let nx1 := after g.next0 m
               both (noDirectThreats g.h (outside |. (opp1 &. cells)) g.threats) <|
               pick (some? (wins &. nx1)) true <|
                 checkCaseLookup g c opp1 nx1 branches)
            true) g.w
    | _ => false
  | .dag tree, g =>
    both (g.tempo == .linear false false) <|
    both (Nat.beq g.footprint (allCols g.w)) <|
    both (g.threats == ThreatMask.all g.w g.h) <|
    both (Bool.not (four g.h g.opp0)) <|
    both (tree.find (Nat.add g.mine0 g.next0) g.mine0 g.opp0 g.next0) <|
      checkDagTree g.w g.h g.kappa tree tree
  | .weaken gInner e, g =>
    let cells := colCells g.h g.footprint g.w
    both (Nat.beq gInner.w g.w) <|
    both (Nat.beq gInner.h g.h) <|
    both (Nat.beq gInner.footprint g.footprint) <|
    both (gInner.tempo == g.tempo) <|
    both (gInner.kappa.ge g.kappa) <|
    both (g.threats.subset gInner.threats) <|
    both (maskSub gInner.mine0 g.mine0) <|
    both (maskSub (g.opp0 &. cells) (gInner.opp0 &. cells)) <|
    both (Nat.beq gInner.next0 g.next0)
         (typecheck e gInner)
  | .mirror e, g =>
    both (g.threats.subset (ThreatMask.all g.w g.h)) <|
    both (maskSub g.footprint (allCols g.w))
         (typecheck e (mirrorGoal g))
  | .shift k e, g =>
    both (Nat.ble k g.w) <|
    both (Nat.beq (g.footprint &. allCols k) 0) <|
    both (pick (Nat.beq k 0) true (Bool.not (Nat.beq ((g.footprint >>. k) &. allCols (Nat.sub g.w k)) (allCols (Nat.sub g.w k))))) <|
    both (shiftThreatsExact g.h k g.threats)
         (typecheck e (shiftGoal k g))

end

theorem checkDagTree_split {w h : Nat} {kappa : Polarity} {root l r : DagTree} {k : Nat}
    (hl : checkDagTree w h kappa root l = true) (hr : checkDagTree w h kappa root r = true) :
    checkDagTree w h kappa root (.split l k r) = true :=
  both_iff.2 ⟨hl, hr⟩

end LeanC4PL
