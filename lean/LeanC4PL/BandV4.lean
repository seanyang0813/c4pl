import LeanC4PL.BandV3

/-!
# LeanC4PL.BandV4 — Two-Ended Symbolic Infinite-Height Calculus with `BandClaimOdd`

Minimal standalone extension importing `LeanC4PL.BandV3` (zero edits to `Connect4/Rules.lean`,
`Band.lean`, `BandV2.lean`, `BandV2Sound.lean`, `BandV3.lean`, or `BandV3Sound.lean`).
Adds ONE new leaf constructor `BandLeaf4.claimOdd (cs : Nat)` encoding the zero-bit odd-parity
singleton cascade (`n_odd = 1`):
  - Column `cs` has odd remaining height; all other columns `d ≠ cs` have even remaining height.
  - Defender's cascade strategy pairs remaining cells of `cs` bottom-up leaving `(cs, H - 1)`
    unpaired; whenever Opponent plays the top cell `(active, H - 1)` of the active column,
    Defender shifts to the lowest empty cell of any remaining non-full column `d` (which becomes
    the new active column); otherwise Defender replies immediately directly above Opponent.
  - Frozen `Top(T)` columns stay zero-cost; non-full even columns `d ≠ cs` cover all remaining
    cells in `nLo` / `nTop` with exact zero-consecutive-vertical and `vLo` / `vTop` support checks.
  - For `win = true`, verifies a guaranteed Defender 4-in-a-row using `pSure` + `cs`'s forced replies.
-/

namespace LeanC4PL.BandV4

open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## `BandV4` Automaton Types -/

inductive BandLeaf4 where
  | branch
  | pSureWin
  | topQuietAll
  | baseInverse (pairs : List (Nat × Nat))
  | aftereven (pairs : List (Nat × Nat)) (stops : List (Nat × Nat)) (aeLines : List (Nat × Nat))
  | claimOdd (cs : Nat)
  deriving DecidableEq, Repr

structure BandState4 where
  mineLo  : Nat
  oppLo   : Nat
  mineTop : Nat
  oppTop  : Nat
  shifted : Nat
  loose   : Nat
  cols    : Array ColBand2
  leaf    : BandLeaf4 := .branch
  replies : List (Nat × BandReply2) := []
  deriving DecidableEq, Repr

inductive BandTree4 where
  | empty
  | leaf (st : BandState4)
  | node (l r : BandTree4)
  deriving DecidableEq, Repr

def BandTree4.lookup : Nat → BandTree4 → Nat → Option BandState4
  | 0, .leaf st, _ => some st
  | d + 1, .node l r, idx =>
    if idx.testBit d then BandTree4.lookup d r idx else BandTree4.lookup d l idx
  | _, _, _ => none

structure BandTable4 where
  depth : Nat
  tree  : BandTree4
  deriving DecidableEq, Repr

def BandTable4.get? (tbl : BandTable4) (j : Nat) : Option BandState4 :=
  BandTree4.lookup tbl.depth tbl.tree j

/-- Project a `BandState4` to `BandState3` when delegating legacy `BandV3` leaves. -/
def BandState4.toV3 (st : BandState4) (leaf : BandLeaf3) : BandState3 :=
  { mineLo := st.mineLo, oppLo := st.oppLo, mineTop := st.mineTop, oppTop := st.oppTop
    shifted := st.shifted, loose := st.loose, cols := st.cols, leaf := leaf, replies := st.replies }

/-! ## `checkClaimOdd4` Kernel Checker (Exact Mirror of `band_opt.rs::band_claim_odd_plan`) -/

noncomputable def coColsOk (K T loose cs : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := if c == cs then isOddBandCol K T loose c cols[c] else isEvenBandCol K T cols[c]
      both (coColsOk K T loose cs cols c) ok
    else false

def coFOddTop (K mineLo oppLo shifted loose c : Nat) : Bool :=
  let hasPK1 := mineLo.testBit (bit (K + 4) c (K - 1))
  let hasQK1 := oppLo.testBit (bit (K + 4) c (K - 1))
  let isSh := shifted.testBit c
  let isLo := loose.testBit c
  (hasQK1 && !isLo) || (hasPK1 && isSh)

def coTopHighsLo (K mineLo oppLo shifted loose c : Nat) : Nat :=
  let hasPK1 := mineLo.testBit (bit (K + 4) c (K - 1))
  let hasQK1 := oppLo.testBit (bit (K + 4) c (K - 1))
  let isSh := shifted.testBit c
  let isLo := loose.testBit c
  let h0 := if hasPK1 || (hasQK1 && isLo) then 2 ^ bit (K + 4) c K else 0
  let h1 := if (hasPK1 && isSh) || (hasQK1 && !isLo) then 2 ^ bit (K + 4) c (K + 1) else 0
  let h2 := if hasPK1 || (hasQK1 && isLo) || (hasQK1 && !isLo && isSh) then 2 ^ bit (K + 4) c (K + 2) else 0
  let h3 := if (hasPK1 && isSh) || (hasQK1 && !isLo) then 2 ^ bit (K + 4) c (K + 3) else 0
  h0 |. h1 |. h2 |. h3

def coTopLowsTop (K T mineLo oppLo shifted loose c : Nat) : Nat :=
  let hasPK1 := mineLo.testBit (bit (K + 4) c (K - 1))
  let hasQK1 := oppLo.testBit (bit (K + 4) c (K - 1))
  let isSh := shifted.testBit c
  let isLo := loose.testBit c
  let fOdd := (hasQK1 && !isLo) || (hasPK1 && isSh)
  let fMidEvenQ := hasPK1 || (hasQK1 && isLo) || (hasQK1 && !isLo && isSh)
  let b0 := if fOdd then 2 ^ bit (T + 3) c 0 else 0
  let b1 := if fMidEvenQ then 2 ^ bit (T + 3) c 1 else 0
  let b2 := if fOdd then 2 ^ bit (T + 3) c 2 else 0
  b0 |. b1 |. b2

def coNLo (K mineLo oppLo shifted loose cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => oppLo
  | c + 1 =>
    let acc := coNLo K mineLo oppLo shifted loose cs cols c
    if hc : c < cols.size then
      if c == cs then
        match cols[c] with
        | .low r =>
          acc |. colLoStepBits K c K r |. 2 ^ bit (K + 4) c (K + 1) |. 2 ^ bit (K + 4) c (K + 3)
        | .midOdd =>
          acc |. 2 ^ bit (K + 4) c (K + 1) |. 2 ^ bit (K + 4) c (K + 3)
        | .midEvenShifted =>
          acc |. colRangeBits (K + 4) c (K + 4) 4 K
        | .top _ =>
          acc |. coTopHighsLo K mineLo oppLo shifted loose c
        | _ => acc
      else
        match cols[c] with
        | .low r => acc |. colRangeBits (K + 4) c (K + 4) (K + 4) r
        | .midLoose | .midEven | .midUsed => acc |. colRangeBits (K + 4) c (K + 4) 4 K
        | .top _ => acc |. coTopHighsLo K mineLo oppLo shifted loose c
        | _ => acc
    else acc

def coVLo (w K oppLo loose _cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => oppLo &. ((oppLo <<. 1) |. rows (K + 4) 1 w)
  | c + 1 =>
    let acc := coVLo w K oppLo loose _cs cols c
    if hc : c < cols.size then
      match cols[c] with
      | .low r =>
        if r == 0 || oppLo.testBit (bit (K + 4) c (r - 1)) then acc |. 2 ^ bit (K + 4) c r else acc
      | .midLoose => acc |. 2 ^ bit (K + 4) c K
      | .midUsed | .top _ =>
        if loose.testBit c && oppLo.testBit (bit (K + 4) c (K - 1)) then acc |. 2 ^ bit (K + 4) c K else acc
      | _ => acc
    else acc

def coOppLoVert (K oppLo loose cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => oppLo
  | c + 1 =>
    let acc := coOppLoVert K oppLo loose cs cols c
    if hc : c < cols.size then
      if c == cs then
        match cols[c] with
        | .low r => acc |. colLoStepBits K c K r
        | .top _ =>
          if loose.testBit c && oppLo.testBit (bit (K + 4) c (K - 1)) then acc |. 2 ^ bit (K + 4) c K else acc
        | _ => acc
      else
        match cols[c] with
        | .low r => acc |. 2 ^ bit (K + 4) c r
        | .midLoose => acc |. 2 ^ bit (K + 4) c K
        | .midUsed | .top _ =>
          if loose.testBit c && oppLo.testBit (bit (K + 4) c (K - 1)) then acc |. 2 ^ bit (K + 4) c K else acc
        | _ => acc
    else acc

def coNTop (K T mineLo oppLo oppTop shifted loose cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => oppTop
  | c + 1 =>
    let acc := coNTop K T mineLo oppLo oppTop shifted loose cs cols c
    if hc : c < cols.size then
      if c == cs then
        match cols[c] with
        | .low _ | .midOdd =>
          acc |. 2 ^ bit (T + 3) c 0 |. 2 ^ bit (T + 3) c 2 |. colEvenBits T c T 1
        | .midEvenShifted =>
          acc |. 2 ^ bit (T + 3) c 0 |. 2 ^ bit (T + 3) c 1 |. 2 ^ bit (T + 3) c 2 |. colEvenBits T c T 1
        | .top tt =>
          acc |. coTopLowsTop K T mineLo oppLo shifted loose c |. colEvenBits T c T tt
        | _ => acc
      else
        match cols[c] with
        | .low _ | .midLoose | .midEven | .midUsed =>
          acc |. colRangeBits (T + 3) c (T + 3) (T + 3) 0
        | .top tt =>
          acc |. coTopLowsTop K T mineLo oppLo shifted loose c |. (if tt < T then colAllBits T c T tt else 0)
        | _ => acc
    else acc

def coFOddTopMask (K T mineLo oppLo shifted loose : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := coFOddTopMask K T mineLo oppLo shifted loose cols c
    if hc : c < cols.size then
      match cols[c] with
      | .top _ =>
        if coFOddTop K mineLo oppLo shifted loose c then acc |. 2 ^ bit (T + 3) c 0 else acc
      | _ => acc
    else acc

def coVTop (w K T mineLo oppLo oppTop shifted loose cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 =>
    let fOddMask := coFOddTopMask K T mineLo oppLo shifted loose cols w
    oppTop &. ((oppTop <<. 1) |. (fOddMask <<. 3))
  | c + 1 =>
    let acc := coVTop w K T mineLo oppLo oppTop shifted loose cs cols c
    if hc : c < cols.size then
      match cols[c] with
      | .top tt =>
        if tt < T then
          if c == cs then
            if 0 < tt && oppTop.testBit (bit (T + 3) c (3 + tt - 1)) then
              acc |. 2 ^ bit (T + 3) c (3 + tt)
            else acc
          else
            if (tt == 0 && coFOddTop K mineLo oppLo shifted loose c) ||
               (0 < tt && oppTop.testBit (bit (T + 3) c (3 + tt - 1))) then
              acc |. 2 ^ bit (T + 3) c (3 + tt)
            else acc
        else acc
      | _ => acc
    else acc

def coOppTopVert (K T mineLo oppLo oppTop shifted loose cs : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => oppTop
  | c + 1 =>
    let acc := coOppTopVert K T mineLo oppLo oppTop shifted loose cs cols c
    if hc : c < cols.size then
      if c == cs then
        match cols[c] with
        | .low _ | .midOdd | .midEvenShifted => acc |. colEvenBits T c T 1
        | .top tt =>
          let b2 := if coFOddTop K mineLo oppLo shifted loose c then 2 ^ bit (T + 3) c 2 else 0
          acc |. b2 |. colEvenBits T c T tt
        | _ => acc
      else
        match cols[c] with
        | .top tt =>
          let b2 := if coFOddTop K mineLo oppLo shifted loose c then 2 ^ bit (T + 3) c 2 else 0
          let bt := if tt < T then 2 ^ bit (T + 3) c (3 + tt) else 0
          acc |. b2 |. bt
        | _ => acc
    else acc

noncomputable def coWinOk (w K T : Nat) (st : BandState4) (cs : Nat) : Bool :=
  let plo0 := pSureLo2 K st.mineLo st.oppLo st.shifted st.loose st.cols w
  let ptop0 := pSureTop2 K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols w
  let ev0 := pSureEvenCols2 K st.oppLo st.shifted st.loose st.cols w
  let od0 := pSureOddCols2 K st.mineLo st.oppLo st.shifted st.loose st.cols w
  let (plo, ptop, ev) :=
    if hc : cs < st.cols.size then
      match st.cols[cs] with
      | .low r =>
        (plo0 |. colLoStepBits K cs K (r + 1) |. 2 ^ bit (K + 4) cs K |. 2 ^ bit (K + 4) cs (K + 2),
         ptop0 |. 2 ^ bit (T + 3) cs 1 |. colEvenBits T cs T 0,
         ev0 |. 2 ^ cs)
      | .midOdd =>
        (plo0 |. 2 ^ bit (K + 4) cs K |. 2 ^ bit (K + 4) cs (K + 2),
         ptop0 |. 2 ^ bit (T + 3) cs 1 |. colEvenBits T cs T 0,
         ev0 |. 2 ^ cs)
      | .midEvenShifted =>
        (plo0, ptop0 |. colEvenBits T cs T 0, ev0)
      | .top tt =>
        (plo0, ptop0 |. colEvenBits T cs T (tt + 1), ev0)
      | _ => (plo0, ptop0, ev0)
    else (plo0, ptop0, ev0)
  four (K + 4) plo || four (T + 3) ptop || hit 1 ev || hit 1 od0

noncomputable def checkClaimOdd4 (w K T : Nat) (win : Bool) (st : BandState4) (cs : Nat) : Bool :=
  both (Nat.beq (Nat.mod T 2) 0) <|
  both (Nat.blt cs w) <|
  both (coColsOk K T st.loose cs st.cols w) <|
  both (if win then coWinOk w K T st cs else true) <|
  let nLo := coNLo K st.mineLo st.oppLo st.shifted st.loose cs st.cols w
  let vLo := coVLo w K st.oppLo st.loose cs st.cols w
  let vertLo := coOppLoVert K st.oppLo st.loose cs st.cols w
  both (Bool.not (hit 1 vertLo)) <|
  both (Bool.not (Band.through (K + 5) nLo vLo)) <|
  both (Bool.not (Band.through (K + 6) nLo vLo)) <|
  both (Bool.not (Band.through (K + 4) nLo vLo)) <|
  if Nat.beq T 0 then true
  else
    let nTop := coNTop K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w
    let vTop := coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w
    let vertTop := coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w
    both (Bool.not (hit 1 vertTop)) <|
    if Nat.beq vTop 0 then true
    else
      both (Bool.not (Band.through (T + 4) nTop vTop)) <|
      both (Bool.not (Band.through (T + 5) nTop vTop))
           (Bool.not (Band.through (T + 3) nTop vTop))

/-! ## Table Checker & Top-Level Entrypoint Checkers -/

noncomputable def checkStateMatch4 (tbl : BandTable4) (j : Nat)
    (mineLo oppLo mineTop oppTop shifted loose : Nat) (cols : Array ColBand2) : Bool :=
  match tbl.get? j with
  | none => false
  | some st =>
    both (Nat.beq st.mineLo mineLo) <|
    both (Nat.beq st.oppLo oppLo) <|
    both (Nat.beq st.mineTop mineTop) <|
    both (Nat.beq st.oppTop oppTop) <|
    both (Nat.beq st.shifted shifted) <|
    both (Nat.beq st.loose loose) (eqCols2 st.cols cols)

noncomputable def checkStateMatchOrMirror4 (w K T : Nat) (tbl : BandTable4) (j : Nat)
    (mineLo oppLo mineTop oppTop shifted loose : Nat) (cols : Array ColBand2) : Bool :=
  match tbl.get? j with
  | none => false
  | some st =>
    Bool.or
      (both (Nat.beq st.mineLo mineLo) <|
       both (Nat.beq st.oppLo oppLo) <|
       both (Nat.beq st.mineTop mineTop) <|
       both (Nat.beq st.oppTop oppTop) <|
       both (Nat.beq st.shifted shifted) <|
       both (Nat.beq st.loose loose) (eqCols2 st.cols cols))
      (both (Nat.beq st.mineLo (mirrorMask0 (K + 4) w mineLo)) <|
       both (Nat.beq st.oppLo (mirrorMask0 (K + 4) w oppLo)) <|
       both (Nat.beq st.mineTop (mirrorMask0 (T + 3) w mineTop)) <|
       both (Nat.beq st.oppTop (mirrorMask0 (T + 3) w oppTop)) <|
       both (Nat.beq st.shifted (mirrorColMask w shifted w)) <|
       both (Nat.beq st.loose (mirrorColMask w loose w)) (eqColsRev2 w st.cols cols))

noncomputable def checkReplyAfter4 (w K T : Nat) (win : Bool) (tbl : BandTable4)
    (mineLo oppLo mineTop oppTop shifted loose : Nat)
    (cols : Array ColBand2) (rep : BandReply2) : Bool :=
  let allLoose := loose |. looseColsMask cols w
  match rep with
  | .winPSure =>
    checkPSureWin2 w K T mineLo oppLo mineTop shifted loose cols
  | .winLow d =>
    if hd : d < cols.size then
      match cols[d] with
      | .low r =>
        if r < K then
          let plo := pSureLo2 K mineLo oppLo shifted loose cols w
          four (K + 4) (plo |. 2 ^ bit (K + 4) d r)
        else false
      | _ => false
    else false
  | .winTop d =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          let ptop := pSureTop2 K T mineLo oppLo mineTop shifted loose cols w
          four (T + 3) (ptop |. 2 ^ bit (T + 3) d (3 + t))
        else false
      | _ => false
    else false
  | .winMidLoose d =>
    if hd : d < cols.size then
      match cols[d] with
      | .midLoose =>
        let plo := pSureLo2 K mineLo oppLo shifted loose cols w
        four (K + 4) (plo |. 2 ^ bit (K + 4) d K)
      | _ => false
    else false
  | .winMidEven d =>
    if hd : d < cols.size then
      match cols[d] with
      | .midEven =>
        let ev := pSureEvenCols2 K oppLo shifted loose cols w
        hit 1 (ev |. 2 ^ d)
      | _ => false
    else false
  | .winMidOdd d =>
    if hd : d < cols.size then
      match cols[d] with
      | .midOdd =>
        let od := pSureOddCols2 K mineLo oppLo shifted loose cols w
        hit 1 (od |. 2 ^ d)
      | _ => false
    else false
  | .playLow d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .low r =>
        if r < K then
          let mineLo' := mineLo |. 2 ^ bit (K + 4) d r
          let cb' := if r + 1 < K then ColBand2.low (r + 1) else ColBand2.midEven
          checkStateMatchOrMirror4 w K T tbl j mineLo' oppLo mineTop oppTop shifted allLoose (cols.set d cb')
        else false
      | _ => false
    else false
  | .playTop d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          let mineTop' := mineTop |. 2 ^ bit (T + 3) d (3 + t)
          checkStateMatchOrMirror4 w K T tbl j mineLo oppLo mineTop' oppTop shifted allLoose (cols.set d (.top (t + 1)))
        else false
      | _ => false
    else false
  | .playMidLoose d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midLoose =>
        let loose' := clearBit allLoose d
        checkStateMatchOrMirror4 w K T tbl j mineLo oppLo mineTop oppTop shifted loose' (cols.set d .midOdd)
      | _ => false
    else false
  | .playMidEven d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midEven =>
        let shifted' := shifted |. 2 ^ d
        checkStateMatchOrMirror4 w K T tbl j mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midEvenShifted)
      | _ => false
    else false
  | .playMidOdd d jStay jExit =>
    if hd : d < cols.size then
      match cols[d] with
      | .midOdd | .midEvenShifted =>
        let shifted' := shifted |. 2 ^ d
        both (checkStateMatchOrMirror4 w K T tbl jStay mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midUsed))
             (checkStateMatchOrMirror4 w K T tbl jExit mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d (.top 0)))
      | _ => false
    else false
  | .drawEnd => both (Bool.not win) (allTopFull2 T cols)
  | _ => false

noncomputable def checkColMove4 (w K T : Nat) (win : Bool) (tbl : BandTable4)
    (st : BandState4) (c : Nat) : Bool :=
  if hc : c < st.cols.size then
    match st.cols[c] with
    | .top t =>
      if t < T then
        match lookupReply2 c st.replies with
        | none => false
        | some rep =>
          let oppTop' := st.oppTop |. 2 ^ bit (T + 3) c (3 + t)
          both (quietTop2 w K T st.mineLo st.oppLo oppTop' st.shifted st.loose)
            (checkReplyAfter4 w K T win tbl st.mineLo st.oppLo st.mineTop oppTop' st.shifted st.loose
              (st.cols.set c (.top (t + 1))) rep)
      else
        t == T
    | .low r =>
      if r + 1 < K then
        match lookupReply2 c st.replies with
        | none => false
        | some rep =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkReplyAfter4 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c (.low (r + 1))) rep)
      else if r + 1 == K then
        match lookupReply2 c st.replies with
        | none => false
        | some (.enterMidOdd j) =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkStateMatchOrMirror4 w K T tbl j st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midOdd))
        | some rep =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkReplyAfter4 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midLoose) rep)
      else false
    | .midLoose =>
      match lookupReply2 c st.replies with
      | some (.midLooseStep j) =>
        checkStateMatchOrMirror4 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c .midUsed)
      | _ => false
    | .midEven | .midUsed =>
      match lookupReply2 c st.replies with
      | some (.midEvenStep j) =>
        checkStateMatchOrMirror4 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0))
      | _ => false
    | .midOdd | .midEvenShifted =>
      match lookupReply2 c st.replies with
      | none => false
      | some rep =>
        checkReplyAfter4 w K T win tbl st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0)) rep
  else false

noncomputable def checkAllCols4 (w K T : Nat) (win : Bool) (tbl : BandTable4)
    (st : BandState4) : Nat → Bool
  | 0 => true
  | c + 1 => both (checkAllCols4 w K T win tbl st c) (checkColMove4 w K T win tbl st c)

noncomputable def checkBandState4 (w K T : Nat) (win : Bool) (tbl : BandTable4) (st : BandState4) : Bool :=
  both (Nat.beq st.cols.size w) <|
  both (quietLo2 w K st.mineLo st.oppLo st.shifted st.loose) <|
  both (quietTop2 w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose) <|
  match st.leaf with
  | .pSureWin => checkPSureWin2 w K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols
  | .topQuietAll => both (Bool.not win) (checkTopQuietAll2 w K T ((st.toV3 .topQuietAll).toV2 .topQuietAll))
  | .baseInverse pairs => both (Bool.not win) (checkBaseInverse2 w K T ((st.toV3 (.baseInverse pairs)).toV2 (.baseInverse pairs)) pairs)
  | .aftereven pairs stops aeLines => checkAftereven3 w K T win (st.toV3 (.aftereven pairs stops aeLines)) pairs stops aeLines
  | .claimOdd cs => checkClaimOdd4 w K T win st cs
  | .branch =>
    both (pick win (hasPlayable2 T st.cols) true)
      (checkAllCols4 w K T win tbl st w)

noncomputable def checkBandTree4 (w K T : Nat) (win : Bool) (tbl : BandTable4) : BandTree4 → Bool
  | .empty => true
  | .leaf st => checkBandState4 w K T win tbl st
  | .node l r => both (checkBandTree4 w K T win tbl l) (checkBandTree4 w K T win tbl r)

theorem checkBandTree4_node {w K T : Nat} {win : Bool} {tbl : BandTable4} {l r : BandTree4}
    (hl : checkBandTree4 w K T win tbl l = true)
    (hr : checkBandTree4 w K T win tbl r = true) :
    checkBandTree4 w K T win tbl (.node l r) = true := by
  simp only [checkBandTree4, both_iff]
  exact ⟨hl, hr⟩

noncomputable def checkBandTable4 (w K T : Nat) (win : Bool) (tbl : BandTable4) : Bool :=
  checkBandTree4 w K T win tbl tbl.tree

noncomputable def checkBandSecond4 (w K T : Nat) (win : Bool) (tbl : BandTable4) : Bool :=
  both (checkBandTable4 w K T win tbl)
    (checkStateMatch4 tbl 0 0 0 0 0 0 0 (initCols2 w))

noncomputable def checkBandFirst4 (w K T : Nat) (win : Bool) (c : Nat) (tbl : BandTable4) : Bool :=
  if hc : c < w then
    let cols0 := (initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)
    both (checkBandTable4 w K T win tbl)
      (checkStateMatch4 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0 cols0)
  else false

theorem checkBandSecond4_intro {w K T : Nat} {win : Bool} {tbl : BandTable4}
    (htbl : checkBandTree4 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch4 tbl 0 0 0 0 0 0 0 (initCols2 w) = true) :
    checkBandSecond4 w K T win tbl = true := by
  rw [checkBandSecond4, both_iff]
  exact ⟨htbl, hinit⟩

theorem checkBandFirst4_intro {w K T c : Nat} {win : Bool} {tbl : BandTable4}
    (hc : c < w)
    (htbl : checkBandTree4 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch4 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0
      ((initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)) = true) :
    checkBandFirst4 w K T win c tbl = true := by
  rw [checkBandFirst4, dite_eq_left hc, both_iff]
  exact ⟨htbl, hinit⟩

end LeanC4PL.BandV4
