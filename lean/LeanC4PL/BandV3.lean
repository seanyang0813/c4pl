import LeanC4PL.BandV2

/-!
# LeanC4PL.BandV3 — Two-Ended Symbolic Infinite-Height Calculus with `BandAftereven`

Standalone extension importing `LeanC4PL.BandV2` (zero edits to `Connect4/Rules.lean`,
`Band.lean`, `BandV2.lean`, or `BandV2Sound.lean`).
Adds `BandLeaf3.aftereven pairs stops aeLines` lifting Allis's `Aftereven` into `BandV2`:
  - **Rule A (`def_win`-stopped `ClaimEven` inside `Low`, using `pSureLo2`):**
    Each `(c, sr) ∈ stops` stops `Low(r)` early at row `sr < K` when `pSureLo2 | (c, sr)`
    completes a 4-in-a-row. Odd-rem columns not in `pairs` convert to pure `ClaimEven`;
    odd-rem columns in `pairs` keep their `BaseInverse` trigger at `(c, r)` and stop above `r + 1`.
    Stopped columns project ZERO `Mid`/`Top` discs.
  - **Rule B (Multi-cell `BandAftereven` `TooLate` over `pSureLo2 | defCeLo`):**
    Each `(sb, d) ∈ aeLines` is a 4-cell line in `pSureLo2 | defCeLo`; any Opponent threat
    line in `lo` or `top` intersecting strictly above every empty Defender cell `e ∈ L ∩ defCeLo`
    is strictly `TooLate` and eliminated before `BaseInverse` matching.
  - **Supports `win = true`:** if `stops ≠ []`, a full-board draw is impossible, so any valid
    `aftereven` leaf certifies Defender wins!
-/

namespace LeanC4PL.BandV3

open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-- Exact bit-difference `a \ b` (avoids bitwise complement on unbounded `Nat`). -/
@[inline] def subMask (a b : Nat) : Nat := a ^. (a &. b)

/-- Bitmask of `(c, rr)` for `start ≤ rr < hi` inside height `H` (stride `H + 1`). -/
def colRangeBits (H c hi : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, rr =>
    if rr < hi then (2 ^ bit H c rr) |. colRangeBits H c hi fuel (rr + 1)
    else 0

/-- Bitmask of `(c, rr)` for `r, r + 2, ... ≤ hi` inside height `H_lo = K + 4`. -/
def colLoStepBitsUpTo (K c hi : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, r =>
    if r ≤ hi then (2 ^ bit (K + 4) c r) |. colLoStepBitsUpTo K c hi fuel (r + 2)
    else 0

def lookupStop (c : Nat) : List (Nat × Nat) → Option Nat
  | [] => none
  | (c', sr) :: rest => if c == c' then some sr else lookupStop c rest

/-- Verify all Rule A early stops `(c, sr)` and return the stopped-column bitmask `smask`. -/
noncomputable def checkStopsAux (w K pmask pSureLo : Nat) (cols : Array ColBand2) (used : Nat) :
    List (Nat × Nat) → Option Nat
  | [] => some used
  | (c, sr) :: rest =>
    if hc : c < w then
      if hc' : c < cols.size then
        if !used.testBit c && sr < K then
          match cols[c] with
          | .low r =>
            let parOk :=
              if pmask.testBit c then
                ((K - r) % 2 == 1) && (r + 1 < sr) && ((sr - r) % 2 == 0)
              else
                (r < sr) && ((sr - r) % 2 == 1)
            if parOk && four (K + 4) (pSureLo |. 2 ^ bit (K + 4) c sr) then
              checkStopsAux w K pmask pSureLo cols (used |. 2 ^ c) rest
            else none
          | _ => none
        else none
      else none
    else none

/-- Every unpaired, unstopped column must have even remaining height. -/
noncomputable def colsUnpairedEvenOrStopped (K T pmask smask : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := if pmask.testBit c || smask.testBit c then true else isEvenBandCol K T cols[c]
      both (colsUnpairedEvenOrStopped K T pmask smask cols c) ok
    else false

/-- Defender's empty `ClaimEven` cells inside `Low` (`< K`), stopping at `sr` for stopped columns. -/
def aeDefCeLoFill (K pmask : Nat) (cols : Array ColBand2) (stops : List (Nat × Nat)) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aeDefCeLoFill K pmask cols stops c
    if hc : c < cols.size then
      match cols[c] with
      | .low r =>
        match lookupStop c stops with
        | some sr =>
          if pmask.testBit c then acc |. colLoStepBitsUpTo K c sr (K + 1) (r + 2)
          else acc |. colLoStepBitsUpTo K c sr (K + 1) (r + 1)
        | none =>
          if (K - r) % 2 == 0 then acc |. colLoStepBits K c K (r + 1)
          else if r + 1 < K then acc |. colLoStepBits K c K (r + 2)
          else acc
      | _ => acc
    else acc

/-- Opponent's empty cells inside `Low` (`< K`), stopping at `sr - 1` for stopped columns. -/
def aeOppLoFill (K pmask : Nat) (cols : Array ColBand2) (stops : List (Nat × Nat)) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aeOppLoFill K pmask cols stops c
    if hc : c < cols.size then
      match cols[c] with
      | .low r =>
        match lookupStop c stops with
        | some sr =>
          if pmask.testBit c then
            acc |. 2 ^ bit (K + 4) c r |. colLoStepBitsUpTo K c (sr - 1) (K + 1) (r + 1)
          else
            acc |. colLoStepBitsUpTo K c (sr - 1) (K + 1) r
        | none =>
          if (K - r) % 2 == 0 then acc |. colLoStepBits K c K r
          else if r + 1 < K then
            acc |. 2 ^ bit (K + 4) c r |. colLoStepBits K c K (r + 1)
          else
            acc |. 2 ^ bit (K + 4) c r
      | _ => acc
    else acc

/-- Opponent's empty `Top` cells, skipping stopped columns (`smask.testBit c = true`). -/
def aeOppTopFill (T smask : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aeOppTopFill T smask cols c
    if hc : c < cols.size then
      if smask.testBit c then acc
      else
        match cols[c] with
        | .low _ | .midLoose | .midEven | .midUsed | .midOdd | .midEvenShifted =>
          acc |. colEvenBits T c T 0
        | .top tt =>
          if (T - tt) % 2 == 0 then acc |. colEvenBits T c T tt
          else acc |. 2 ^ bit (T + 3) c (3 + tt) |. colEvenBits T c T (tt + 1)
    else acc

/-- Guaranteed Defender `Mid` discs for `win = true` when `stops = []` (matches `band_base_inverse_mate`). -/
def aePloWinFill (K mineLo shifted : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aePloWinFill K mineLo shifted cols c
    if hc : c < cols.size then
      let b1 := 2 ^ bit (K + 4) c (K + 1)
      let b3 := 2 ^ bit (K + 4) c (K + 3)
      match cols[c] with
      | .low _ | .midLoose => acc |. b1 |. b3
      | .midEven =>
        if mineLo.testBit (bit (K + 4) c (K - 1)) && !shifted.testBit c then acc |. b1 |. b3
        else acc
      | _ => acc
    else acc

/-- Guaranteed Defender `Top` discs for `win = true` when `stops = []`. -/
def aePtopWinFill (K T mineLo shifted : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aePtopWinFill K T mineLo shifted cols c
    if hc : c < cols.size then
      let topEven := colEvenBits T c T 1
      match cols[c] with
      | .low _ | .midLoose =>
        acc |. 2 ^ bit (T + 3) c 0 |. 2 ^ bit (T + 3) c 2 |. topEven
      | .midEven =>
        if mineLo.testBit (bit (K + 4) c (K - 1)) && !shifted.testBit c then
          acc |. 2 ^ bit (T + 3) c 0 |. 2 ^ bit (T + 3) c 2 |. topEven
        else
          acc |. 2 ^ bit (T + 3) c 2 |. topEven
      | .midUsed =>
        acc |. 2 ^ bit (T + 3) c 2 |. topEven
      | .midOdd | .midEvenShifted =>
        acc |. topEven
      | .top tt =>
        if (T - tt) % 2 == 0 then acc |. colEvenBits T c T (tt + 1)
        else acc |. colEvenBits T c T (tt + 2)
    else acc

/-- Columns where Defender owns all odd `Mid` rows (`win = true`, `stops = []`). -/
def aeOddColsWinFill (K mineLo shifted : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := aeOddColsWinFill K mineLo shifted cols c
    if hc : c < cols.size then
      match cols[c] with
      | .low _ | .midLoose => acc |. 2 ^ c
      | .midEven =>
        if mineLo.testBit (bit (K + 4) c (K - 1)) && !shifted.testBit c then acc |. 2 ^ c
        else acc
      | _ => acc
    else acc

/-- Check that `d` is one of the 4 slopes on `H_lo = K + 4` and `sb` starts a 4-in-a-row in `ours`. -/
def aeLineValid (K ours sb d : Nat) : Bool :=
  (d == 1 || d == K + 4 || d == K + 5 || d == K + 6) && (linesIn d ours).testBit sb

def aeEmpCells (defCeLo sb d : Nat) : List Nat :=
  [sb, sb + d, sb + 2 * d, sb + 3 * d].filter (fun bi => defCeLo.testBit bi)

def foldKillLo (H d : Nat) : List Nat → Option Nat
  | [] => none
  | bi :: rest =>
    let c := bi / (H + 1)
    let r := bi % (H + 1)
    let here := linesAt d (colRangeBits H c H H (r + 1))
    match foldKillLo H d rest with
    | none => some here
    | some acc => some (here &. acc)

def foldKillTop (Hlo Htop d : Nat) : List Nat → Option Nat
  | [] => none
  | bi :: rest =>
    let c := bi / (Hlo + 1)
    let here := linesAt d (colRangeBits Htop c Htop Htop 0)
    match foldKillTop Hlo Htop d rest with
    | none => some here
    | some acc => some (here &. acc)

def aeLineKilledLo (K ours defCeLo d sb dl : Nat) : Nat :=
  if aeLineValid K ours sb dl then
    match foldKillLo (K + 4) d (aeEmpCells defCeLo sb dl) with
    | some m => m
    | none => 0
  else 0

def aeLineKilledTop (K T ours defCeLo d sb dl : Nat) : Nat :=
  if aeLineValid K ours sb dl then
    match foldKillTop (K + 4) (T + 3) d (aeEmpCells defCeLo sb dl) with
    | some m => m
    | none => 0
  else 0

def killedAeLoMask (K ours defCeLo d : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (sb, dl) :: rest =>
    aeLineKilledLo K ours defCeLo d sb dl |. killedAeLoMask K ours defCeLo d rest

def killedAeTopMask (K T ours defCeLo d : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (sb, dl) :: rest =>
    aeLineKilledTop K T ours defCeLo d sb dl |. killedAeTopMask K T ours defCeLo d rest

noncomputable def quietLo3Killed (w K mineLo oppLo shifted loose smask : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat))
    (ours defCeLo : Nat) (aeLines : List (Nat × Nat)) : Bool :=
  let H := K + 4
  let stoppedK1 := colRowK1Lo2 K smask w
  let rm := subMask (rowMaskLo2 w K) stoppedK1
  let mp := mineLo &. rm
  let mq := oppLo &. rm
  let shLo := colRowK1Lo2 K shifted w
  let loLo := colRowK1Lo2 K loose w
  let ms := mp &. shLo
  let ml := mq &. loLo
  let mqNonLoose := mq ^. ml
  let mqSh := mqNonLoose &. shLo
  let looseK := ml <<. 1
  let highs :=
    (mp <<. 1) |. (mp <<. 3) |. (ms <<. 2) |. (ms <<. 4) |.
    looseK |. (ml <<. 3) |.
    (mqNonLoose <<. 2) |. (mqNonLoose <<. 4) |. (mqSh <<. 3)
  let v := (oppLo &. ((oppLo <<. 1) |. rows H 1 w)) |. looseK
  let n := oppLo |. highs
  let k0 := killedLoMask K (H + 1) cols pairs |. killedAeLoMask K ours defCeLo (H + 1) aeLines
  let k1 := killedLoMask K (H + 2) cols pairs |. killedAeLoMask K ours defCeLo (H + 2) aeLines
  let k2 := killedLoMask K H cols pairs |. killedAeLoMask K ours defCeLo H aeLines
  both (Bool.not (hit 1 (oppLo |. looseK))) <|
  both (linesSubsetKilled (H + 1) n v k0) <|
  both (linesSubsetKilled (H + 2) n v k1)
       (linesSubsetKilled H n v k2)

noncomputable def quietTop3KilledCore (w K T mineLo oppLo oppTop shifted loose smask : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat))
    (ours defCeLo : Nat) (aeLines : List (Nat × Nat)) : Bool :=
  let H := T + 3
  let stoppedK1 := colRowK1Lo2 K smask w
  let fp := projectRowK1_2 K T (subMask mineLo stoppedK1) w
  let fq := projectRowK1_2 K T (subMask oppLo stoppedK1) w
  let shTop := projectMaskTop T shifted w
  let loTop := projectMaskTop T loose w
  let fs := fp &. shTop
  let fl := fq &. loTop
  let fqNonLoose := fq ^. fl
  let fqSh := fqNonLoose &. shTop
  let fOddTop := fqNonLoose |. fs
  let fMidEvenQ := fp |. fs |. fl |. fqSh
  let lowsTop := (fMidEvenQ <<. 1) |. fOddTop |. (fOddTop <<. 2)
  let v := oppTop &. ((oppTop <<. 1) |. (fOddTop <<. 3))
  let n := oppTop |. lowsTop
  let k0 := killedTopMask T (H + 1) cols pairs |. killedAeTopMask K T ours defCeLo (H + 1) aeLines
  let k1 := killedTopMask T (H + 2) cols pairs |. killedAeTopMask K T ours defCeLo (H + 2) aeLines
  let k2 := killedTopMask T H cols pairs |. killedAeTopMask K T ours defCeLo H aeLines
  both (Bool.not (hit 1 (oppTop |. (fOddTop <<. 2)))) <|
  both (linesSubsetKilled (H + 1) n v k0) <|
  both (linesSubsetKilled (H + 2) n v k1)
       (linesSubsetKilled H n v k2)

noncomputable def quietTop3Killed (w K T mineLo oppLo oppTop shifted loose smask : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat))
    (ours defCeLo : Nat) (aeLines : List (Nat × Nat)) : Bool :=
  Bool.rec
    (quietTop3KilledCore w K T mineLo oppLo oppTop shifted loose smask cols pairs ours defCeLo aeLines)
    true (Nat.beq oppTop 0)

/-! ## BandV3 Automaton Types & Kernel Checker -/

inductive BandLeaf3 where
  | branch
  | pSureWin
  | topQuietAll
  | baseInverse (pairs : List (Nat × Nat))
  | aftereven (pairs : List (Nat × Nat)) (stops : List (Nat × Nat)) (aeLines : List (Nat × Nat))
  deriving DecidableEq, Repr

structure BandState3 where
  mineLo  : Nat
  oppLo   : Nat
  mineTop : Nat
  oppTop  : Nat
  shifted : Nat
  loose   : Nat
  cols    : Array ColBand2
  leaf    : BandLeaf3 := .branch
  replies : List (Nat × BandReply2) := []
  deriving DecidableEq, Repr

inductive BandTree3 where
  | empty
  | leaf (st : BandState3)
  | node (l r : BandTree3)
  deriving DecidableEq, Repr

def BandTree3.lookup : Nat → BandTree3 → Nat → Option BandState3
  | 0, .leaf st, _ => some st
  | d + 1, .node l r, idx =>
    if idx.testBit d then BandTree3.lookup d r idx else BandTree3.lookup d l idx
  | _, _, _ => none

structure BandTable3 where
  depth : Nat
  tree  : BandTree3
  deriving DecidableEq, Repr

def BandTable3.get? (tbl : BandTable3) (j : Nat) : Option BandState3 :=
  BandTree3.lookup tbl.depth tbl.tree j

noncomputable def checkAftereven3 (w K T : Nat) (win : Bool) (st : BandState3)
    (pairs stops aeLines : List (Nat × Nat)) : Bool :=
  both (Nat.beq (Nat.mod T 2) 0) <|
  match checkPairsAux w K T st.loose st.cols 0 pairs with
  | none => false
  | some pmask =>
    let pSureLo := pSureLo2 K st.mineLo st.oppLo st.shifted st.loose st.cols w
    match checkStopsAux w K pmask pSureLo st.cols 0 stops with
    | none => false
    | some smask =>
      let defCeLo := aeDefCeLoFill K pmask st.cols stops w
      let mineLoAll := st.mineLo |. defCeLo
      let oppLoAll := st.oppLo |. aeOppLoFill K pmask st.cols stops w
      let oppTopAll := st.oppTop |. aeOppTopFill T smask st.cols w
      let shiftedAll := st.shifted |. biShiftedFill st.cols w
      let looseAll := subMask (st.loose |. biLooseFill K st.cols w) smask
      let ours := pSureLo |. defCeLo
      let winOk :=
        if win then
          if smask != 0 then true
          else
            let ploWin := ours |. aePloWinFill K st.mineLo st.shifted st.cols w
            let ptopWin := pSureTop2 K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols w
              |. aePtopWinFill K T st.mineLo st.shifted st.cols w
            let evWin := pSureEvenCols2 K st.oppLo st.shifted st.loose st.cols w
            let odWin := pSureOddCols2 K st.mineLo st.oppLo st.shifted st.loose st.cols w
              |. aeOddColsWinFill K st.mineLo st.shifted st.cols w
            four (K + 4) ploWin || four (T + 3) ptopWin || hit 1 evWin || hit 1 odWin
        else true
      both winOk <|
      both (colsUnpairedEvenOrStopped K T pmask smask st.cols w) <|
      both (quietLo3Killed w K mineLoAll oppLoAll shiftedAll looseAll smask st.cols pairs ours defCeLo aeLines)
           (quietTop3Killed w K T mineLoAll oppLoAll oppTopAll shiftedAll looseAll smask st.cols pairs ours defCeLo aeLines)

noncomputable def checkStateMatch3 (tbl : BandTable3) (j : Nat)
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

noncomputable def checkStateMatchOrMirror3 (w K T : Nat) (tbl : BandTable3) (j : Nat)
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

noncomputable def checkReplyAfter3 (w K T : Nat) (win : Bool) (tbl : BandTable3)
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
          checkStateMatchOrMirror3 w K T tbl j mineLo' oppLo mineTop oppTop shifted allLoose (cols.set d cb')
        else false
      | _ => false
    else false
  | .playTop d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          let mineTop' := mineTop |. 2 ^ bit (T + 3) d (3 + t)
          checkStateMatchOrMirror3 w K T tbl j mineLo oppLo mineTop' oppTop shifted allLoose (cols.set d (.top (t + 1)))
        else false
      | _ => false
    else false
  | .playMidLoose d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midLoose =>
        let loose' := clearBit allLoose d
        checkStateMatchOrMirror3 w K T tbl j mineLo oppLo mineTop oppTop shifted loose' (cols.set d .midOdd)
      | _ => false
    else false
  | .playMidEven d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midEven =>
        let shifted' := shifted |. 2 ^ d
        checkStateMatchOrMirror3 w K T tbl j mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midEvenShifted)
      | _ => false
    else false
  | .playMidOdd d jStay jExit =>
    if hd : d < cols.size then
      match cols[d] with
      | .midOdd | .midEvenShifted =>
        let shifted' := shifted |. 2 ^ d
        both (checkStateMatchOrMirror3 w K T tbl jStay mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midUsed))
             (checkStateMatchOrMirror3 w K T tbl jExit mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d (.top 0)))
      | _ => false
    else false
  | .drawEnd => both (Bool.not win) (allTopFull2 T cols)
  | _ => false

noncomputable def checkColMove3 (w K T : Nat) (win : Bool) (tbl : BandTable3)
    (st : BandState3) (c : Nat) : Bool :=
  if hc : c < st.cols.size then
    match st.cols[c] with
    | .top t =>
      if t < T then
        match lookupReply2 c st.replies with
        | none => false
        | some rep =>
          let oppTop' := st.oppTop |. 2 ^ bit (T + 3) c (3 + t)
          both (quietTop2 w K T st.mineLo st.oppLo oppTop' st.shifted st.loose)
            (checkReplyAfter3 w K T win tbl st.mineLo st.oppLo st.mineTop oppTop' st.shifted st.loose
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
            (checkReplyAfter3 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c (.low (r + 1))) rep)
      else if r + 1 == K then
        match lookupReply2 c st.replies with
        | none => false
        | some (.enterMidOdd j) =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkStateMatchOrMirror3 w K T tbl j st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midOdd))
        | some rep =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkReplyAfter3 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midLoose) rep)
      else false
    | .midLoose =>
      match lookupReply2 c st.replies with
      | some (.midLooseStep j) =>
        checkStateMatchOrMirror3 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c .midUsed)
      | _ => false
    | .midEven | .midUsed =>
      match lookupReply2 c st.replies with
      | some (.midEvenStep j) =>
        checkStateMatchOrMirror3 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0))
      | _ => false
    | .midOdd | .midEvenShifted =>
      match lookupReply2 c st.replies with
      | none => false
      | some rep =>
        checkReplyAfter3 w K T win tbl st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0)) rep
  else false

noncomputable def checkAllCols3 (w K T : Nat) (win : Bool) (tbl : BandTable3)
    (st : BandState3) : Nat → Bool
  | 0 => true
  | c + 1 => both (checkAllCols3 w K T win tbl st c) (checkColMove3 w K T win tbl st c)

/-- Project a `BandState3` leaf to `BandState2` when delegating legacy leaves. -/
def BandState3.toV2 (st : BandState3) (leaf : BandLeaf2) : BandState2 :=
  { mineLo := st.mineLo, oppLo := st.oppLo, mineTop := st.mineTop, oppTop := st.oppTop
    shifted := st.shifted, loose := st.loose, cols := st.cols, leaf := leaf, replies := st.replies }

noncomputable def checkBandState3 (w K T : Nat) (win : Bool) (tbl : BandTable3) (st : BandState3) : Bool :=
  both (Nat.beq st.cols.size w) <|
  both (quietLo2 w K st.mineLo st.oppLo st.shifted st.loose) <|
  both (quietTop2 w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose) <|
  match st.leaf with
  | .pSureWin => checkPSureWin2 w K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols
  | .topQuietAll => both (Bool.not win) (checkTopQuietAll2 w K T (st.toV2 .topQuietAll))
  | .baseInverse pairs => both (Bool.not win) (checkBaseInverse2 w K T (st.toV2 (.baseInverse pairs)) pairs)
  | .aftereven pairs stops aeLines => checkAftereven3 w K T win st pairs stops aeLines
  | .branch =>
    both (pick win (hasPlayable2 T st.cols) true)
      (checkAllCols3 w K T win tbl st w)

noncomputable def checkBandTree3 (w K T : Nat) (win : Bool) (tbl : BandTable3) : BandTree3 → Bool
  | .empty => true
  | .leaf st => checkBandState3 w K T win tbl st
  | .node l r => both (checkBandTree3 w K T win tbl l) (checkBandTree3 w K T win tbl r)

theorem checkBandTree3_node {w K T : Nat} {win : Bool} {tbl : BandTable3} {l r : BandTree3}
    (hl : checkBandTree3 w K T win tbl l = true)
    (hr : checkBandTree3 w K T win tbl r = true) :
    checkBandTree3 w K T win tbl (.node l r) = true := by
  simp only [checkBandTree3, both_iff]
  exact ⟨hl, hr⟩

noncomputable def checkBandTable3 (w K T : Nat) (win : Bool) (tbl : BandTable3) : Bool :=
  checkBandTree3 w K T win tbl tbl.tree

noncomputable def checkBandSecond3 (w K T : Nat) (win : Bool) (tbl : BandTable3) : Bool :=
  both (checkBandTable3 w K T win tbl)
    (checkStateMatch3 tbl 0 0 0 0 0 0 0 (initCols2 w))

noncomputable def checkBandFirst3 (w K T : Nat) (win : Bool) (c : Nat) (tbl : BandTable3) : Bool :=
  if hc : c < w then
    let cols0 := (initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)
    both (checkBandTable3 w K T win tbl)
      (checkStateMatch3 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0 cols0)
  else false

theorem checkBandSecond3_intro {w K T : Nat} {win : Bool} {tbl : BandTable3}
    (htbl : checkBandTree3 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch3 tbl 0 0 0 0 0 0 0 (initCols2 w) = true) :
    checkBandSecond3 w K T win tbl = true := by
  rw [checkBandSecond3, both_iff]
  exact ⟨htbl, hinit⟩

theorem checkBandFirst3_intro {w K T c : Nat} {win : Bool} {tbl : BandTable3}
    (hc : c < w)
    (htbl : checkBandTree3 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch3 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0
      ((initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)) = true) :
    checkBandFirst3 w K T win c tbl = true := by
  rw [checkBandFirst3, dite_eq_left hc, both_iff]
  exact ⟨htbl, hinit⟩

end LeanC4PL.BandV3
