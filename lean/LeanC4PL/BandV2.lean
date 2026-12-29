import LeanC4PL.Band

/-!
# LeanC4PL.BandV2 — Extended Two-Ended Symbolic Infinite-Height Calculus (`+EvenFree`, `+ExactMid`, `+pSure`, `+FR=1`)

Standalone extension importing `LeanC4PL.Band` (zero edits to `Connect4/Rules.lean` or `Band.lean`).
Uses bottom window height `H_lo = K + 4` (`K ≥ 2`, `m ≥ 2` ⇒ `K + 2 * m ≥ K + 4`), supporting:
  - `ColBand2.midEvenShifted` (`+EvenFree`: even-row free move in `MidEven` + tracked `shifted` mask),
  - `ColBand2.midLoose` (`+FR=1`: deferred response at row `K` + tracked `loose` mask),
  - Exact `MidOdd` / `MidLoose` / `MidUsed` parity-split `quietLo2` and `quietTop2`,
  - Guaranteed middle-column `pSure` (`plo`, `ptop`, `evenCols`, `oddCols`) instant wins,
  - `checkTopClaimEven2` (including `Low(even_rem)` and `MidLoose`) and `checkTopQuietAll2`.
-/

namespace LeanC4PL.BandV2

open Connect4 LeanC4PL LeanC4PL.Band

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## Bottom (`H_lo = K + 4`) and Top (`H_top = T + 3`) Bitmask Projections -/

def rowMaskLo2 (w K : Nat) : Nat :=
  rows (K + 4) K w ^. rows (K + 4) (K - 1) w

noncomputable def colRowK1Lo2Aux (K mask16 : Nat) : Nat → Nat
  | 0 => 0
  | w + 1 =>
    let acc := colRowK1Lo2Aux K mask16 w
    Bool.rec acc (acc |. 2 ^ bit (K + 4) w (K - 1)) (Nat.testBit mask16 w)

noncomputable def colRowK1Lo2 (K mask16 w : Nat) : Nat :=
  Bool.rec (colRowK1Lo2Aux K mask16 w) 0 (Nat.beq mask16 0)

noncomputable def projectRowK1_2 (K T mask : Nat) : Nat → Nat
  | 0 => 0
  | w + 1 =>
    let acc := projectRowK1_2 K T mask w
    Bool.rec acc (acc |. 2 ^ bit (T + 3) w 0)
      (Nat.testBit mask (bit (K + 4) w (K - 1)))

noncomputable def projectMaskTopAux (T mask16 : Nat) : Nat → Nat
  | 0 => 0
  | w + 1 =>
    let acc := projectMaskTopAux T mask16 w
    Bool.rec acc (acc |. 2 ^ bit (T + 3) w 0) (Nat.testBit mask16 w)

noncomputable def projectMaskTop (T mask16 w : Nat) : Nat :=
  Bool.rec (projectMaskTopAux T mask16 w) 0 (Nat.beq mask16 0)

private theorem colRowK1Lo2Aux_zero (K : Nat) : ∀ w, colRowK1Lo2Aux K 0 w = 0
  | 0 => rfl
  | w + 1 => by simp [colRowK1Lo2Aux, colRowK1Lo2Aux_zero K w]

theorem colRowK1Lo2_eq_aux (K mask16 w : Nat) :
    colRowK1Lo2 K mask16 w = colRowK1Lo2Aux K mask16 w := by
  unfold colRowK1Lo2
  cases h : Nat.beq mask16 0 with
  | false => rfl
  | true => have h0 := beq_iff.1 h; subst h0; exact (colRowK1Lo2Aux_zero K w).symm

private theorem projectMaskTopAux_zero (T : Nat) : ∀ w, projectMaskTopAux T 0 w = 0
  | 0 => rfl
  | w + 1 => by simp [projectMaskTopAux, projectMaskTopAux_zero T w]

theorem projectMaskTop_eq_aux (T mask16 w : Nat) :
    projectMaskTop T mask16 w = projectMaskTopAux T mask16 w := by
  unfold projectMaskTop
  cases h : Nat.beq mask16 0 with
  | false => rfl
  | true => have h0 := beq_iff.1 h; subst h0; exact (projectMaskTopAux_zero T w).symm

/-- Bottom-zone exact quietness (`H_lo = K + 4`) matching `band_opt.rs::quiet_lo2_exact`. -/
noncomputable def quietLo2Core (w K mineLo oppLo shifted loose : Nat) : Bool :=
  let H := K + 4
  let rm := rowMaskLo2 w K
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
  both (Bool.not (hit 1 (oppLo |. looseK))) <|
  both (Bool.not (Band.through (H + 1) n v)) <|
  both (Bool.not (Band.through (H + 2) n v)) (Bool.not (Band.through H n v))

noncomputable def quietLo2Fast (w K mineLo oppLo : Nat) : Bool :=
  let H := K + 4
  let rm := rowMaskLo2 w K
  let mp := mineLo &. rm
  let mq := oppLo &. rm
  let highs := (mp <<. 1) |. (mp <<. 3) |. (mq <<. 2) |. (mq <<. 4)
  let v := oppLo &. ((oppLo <<. 1) |. rows H 1 w)
  let n := oppLo |. highs
  both (Bool.not (hit 1 oppLo)) <|
  both (Bool.not (Band.through (H + 1) n v)) <|
  both (Bool.not (Band.through (H + 2) n v)) (Bool.not (Band.through H n v))

noncomputable def quietLo2 (w K mineLo oppLo shifted loose : Nat) : Bool :=
  Bool.rec (quietLo2Core w K mineLo oppLo shifted loose)
    (quietLo2Fast w K mineLo oppLo)
    (both (Nat.beq shifted 0) (Nat.beq loose 0))

theorem quietLo2_eq_core (w K mineLo oppLo shifted loose : Nat) :
    quietLo2 w K mineLo oppLo shifted loose = quietLo2Core w K mineLo oppLo shifted loose := by
  unfold quietLo2
  cases h : both (Nat.beq shifted 0) (Nat.beq loose 0) with
  | false => rfl
  | true =>
    rw [both_iff, beq_iff, beq_iff] at h
    rcases h with ⟨rfl, rfl⟩
    simp only [quietLo2Fast, quietLo2Core, colRowK1Lo2, Nat.beq_refl, land_eq, lor_eq, xor_eq, shl_eq,
      Nat.and_zero, Nat.xor_zero, Nat.zero_shiftLeft, Nat.or_zero]

/-- Top-zone exact quietness (`H_top = T + 3`) matching `band_opt.rs::quiet_top2_exact`. -/
noncomputable def quietTop2Core (w K T mineLo oppLo oppTop shifted loose : Nat) : Bool :=
  let H := T + 3
  let fp := projectRowK1_2 K T mineLo w
  let fq := projectRowK1_2 K T oppLo w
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
  both (Bool.not (hit 1 (oppTop |. (fOddTop <<. 2)))) <|
  both (Bool.not (Band.through (H + 1) n v)) <|
  both (Bool.not (Band.through (H + 2) n v)) (Bool.not (Band.through H n v))

noncomputable def quietTop2 (w K T mineLo oppLo oppTop shifted loose : Nat) : Bool :=
  Bool.rec (quietTop2Core w K T mineLo oppLo oppTop shifted loose) true (Nat.beq oppTop 0)

theorem hit_1_shift2_row0_false {T m : Nat}
    (hm : ∀ i, m.testBit i = true → i % (T + 4) = 0) :
    hit 1 (m <<< 2) = false := by
  cases h : hit 1 (m <<< 2) with
  | false => rfl
  | true =>
    obtain ⟨i, h0, h1, _, _⟩ := hit_iff.1 h
    rw [Nat.testBit_shiftLeft] at h0 h1
    simp only [decide_eq_true_eq, Bool.and_eq_true] at h0 h1
    have hm0 := hm (i - 2) h0.2
    have hm1 : (i - 2 + 1) % (T + 4) = 0 := by
      rw [show i - 2 + 1 = i + 1 - 2 by omega]; exact hm (i + 1 - 2) h1.2
    rw [Nat.add_mod, hm0, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt (by omega : 1 < T + 4)] at hm1
    omega

theorem projectRowK1_2_mod {K T mask : Nat} :
    ∀ w i, (projectRowK1_2 K T mask w).testBit i = true → i % (T + 4) = 0
  | 0, _, h => by simp [projectRowK1_2] at h
  | w + 1, i, h => by
    unfold projectRowK1_2 at h
    cases hm : mask.testBit (bit (K + 4) w (K - 1)) with
    | false => rw [hm] at h; exact projectRowK1_2_mod w i h
    | true =>
      rw [hm] at h; dsimp only at h
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at h
      rcases h with h1 | h2
      · exact projectRowK1_2_mod w i h1
      · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h2
        rw [← h2, bit, Nat.add_zero, show T + 3 + 1 = T + 4 by omega, Nat.mul_mod_left]

theorem through_zero_v (d n : Nat) : Band.through d n 0 = false := by
  cases h : Band.through d n 0 with
  | false => rfl
  | true =>
    obtain ⟨_, _, hv⟩ := Band.through_iff.1 h
    rcases hv with hv | hv | hv | hv <;> simp at hv

/-! ## Bitwise Characterization Lemmas -/

theorem testBit_rowMaskLo2 {w K c r : Nat} (hK : 1 ≤ K) (hr : r ≤ K + 4) :
    (rowMaskLo2 w K).testBit (bit (K + 4) c r) = true ↔ c < w ∧ r = K - 1 := by
  unfold rowMaskLo2
  rw [xor_eq, Nat.testBit_xor]
  have h1 := testBit_rows (h := K + 4) (k := K) (w := w) (c := c) (r := r) (by omega) hr
  have h2 := testBit_rows (h := K + 4) (k := K - 1) (w := w) (c := c) (r := r) (by omega) hr
  cases ha : (rows (K + 4) K w).testBit (bit (K + 4) c r) <;>
    cases hb : (rows (K + 4) (K - 1) w).testBit (bit (K + 4) c r) <;>
    simp only [ha, hb, Bool.false_eq_true, false_iff, true_iff, Bool.xor_self, Bool.xor_false,
      Bool.false_xor] at h1 h2 ⊢ <;> omega

theorem testBit_colRowK1Lo2 {K mask16 w c r : Nat} (hK : 1 ≤ K) (hr : r ≤ K + 4) :
    (colRowK1Lo2 K mask16 w).testBit (bit (K + 4) c r) = true ↔
      c < w ∧ r = K - 1 ∧ mask16.testBit c = true := by
  rw [colRowK1Lo2_eq_aux]
  induction w with
  | zero => simp [colRowK1Lo2Aux]
  | succ w ih =>
    unfold colRowK1Lo2Aux
    cases hm : mask16.testBit w with
    | false =>
      dsimp only
      rw [ih]
      constructor
      · intro ⟨h1, h2, h3⟩; exact ⟨by omega, h2, h3⟩
      · intro ⟨h1, h2, h3⟩
        have hne : c ≠ w := fun e => by subst e; rw [hm] at h3; simp at h3
        exact ⟨by omega, h2, h3⟩
    | true =>
      dsimp only
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_two_pow, decide_eq_true_eq,
        bit_inj (by omega) hr]
      constructor
      · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
        · exact ⟨by omega, h2, h3⟩
        · exact ⟨by omega, rfl, hm⟩
      · rintro ⟨h1, rfl, h3⟩
        by_cases e : c = w
        · subst e; exact .inr ⟨rfl, rfl⟩
        · exact .inl ⟨by omega, rfl, h3⟩

theorem testBit_projectRowK1_2 {K T mask w c r : Nat} (hr : r ≤ T + 3) :
    (projectRowK1_2 K T mask w).testBit (bit (T + 3) c r) = true ↔
      c < w ∧ r = 0 ∧ mask.testBit (bit (K + 4) c (K - 1)) = true := by
  induction w with
  | zero => simp [projectRowK1_2]
  | succ w ih =>
    unfold projectRowK1_2
    cases hm : mask.testBit (bit (K + 4) w (K - 1)) with
    | false =>
      dsimp only
      rw [ih]
      constructor
      · intro ⟨h1, h2, h3⟩; exact ⟨by omega, h2, h3⟩
      · intro ⟨h1, h2, h3⟩
        have hne : c ≠ w := fun e => by subst e; rw [hm] at h3; simp at h3
        exact ⟨by omega, h2, h3⟩
    | true =>
      dsimp only
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_two_pow, decide_eq_true_eq,
        bit_inj (by omega) hr]
      constructor
      · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
        · exact ⟨by omega, h2, h3⟩
        · exact ⟨by omega, rfl, hm⟩
      · rintro ⟨h1, rfl, h3⟩
        by_cases e : c = w
        · subst e; exact .inr ⟨rfl, rfl⟩
        · exact .inl ⟨by omega, rfl, h3⟩

theorem testBit_projectMaskTop {T mask16 w c r : Nat} (hr : r ≤ T + 3) :
    (projectMaskTop T mask16 w).testBit (bit (T + 3) c r) = true ↔
      c < w ∧ r = 0 ∧ mask16.testBit c = true := by
  rw [projectMaskTop_eq_aux]
  induction w with
  | zero => simp [projectMaskTopAux]
  | succ w ih =>
    unfold projectMaskTopAux
    cases hm : mask16.testBit w with
    | false =>
      dsimp only
      rw [ih]
      constructor
      · intro ⟨h1, h2, h3⟩; exact ⟨by omega, h2, h3⟩
      · intro ⟨h1, h2, h3⟩
        have hne : c ≠ w := fun e => by subst e; rw [hm] at h3; simp at h3
        exact ⟨by omega, h2, h3⟩
    | true =>
      dsimp only
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_two_pow, decide_eq_true_eq,
        bit_inj (by omega) hr]
      constructor
      · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
        · exact ⟨by omega, h2, h3⟩
        · exact ⟨by omega, rfl, hm⟩
      · rintro ⟨h1, rfl, h3⟩
        by_cases e : c = w
        · subst e; exact .inr ⟨rfl, rfl⟩
        · exact .inl ⟨by omega, rfl, h3⟩

private theorem testBit_shiftLo {K c r s x : Nat} (hr : s ≤ r)
    (hx : x.testBit (bit (K + 4) c (r - s)) = true) :
    (x <<< s).testBit (bit (K + 4) c r) = true := by
  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨by simp [bit]; omega, ?_⟩
  rwa [show bit (K + 4) c r - s = bit (K + 4) c (r - s) by simp [bit]; omega]

private theorem testBit_shiftTop {T c r x : Nat} (hx : x.testBit (bit (T + 3) c 0) = true) :
    (x <<< r).testBit (bit (T + 3) c r) = true := by
  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨by simp [bit], ?_⟩
  rwa [show bit (T + 3) c r - r = bit (T + 3) c 0 by simp [bit]]

private theorem testBit_sub_mask {a b i : Nat}
    (ha : a.testBit i = true) (hb : b.testBit i = false) :
    (a ^^^ (a &&& b)).testBit i = true := by
  rw [Nat.testBit_xor, Nat.testBit_and, ha, hb]; rfl

/-! ## Master Two-Ended Quietness Soundness Theorem (`BandV2`) -/

/--
Generalized two-ended quietness soundness for `BandV2` (`H_lo = K + 4`, `shifted`, `loose`):
- `hmid_above`: every opponent disc in `[K, K + 2*m)` is either at row `K` in a `loose` column
  (which is explicitly marked unsupported in `looseK ⊆ v` and vertical `hit 1`) OR directly
  supported by a defender disc `p` at `r - 1`.
- `hmid_even`: in an unshifted column with `p` at `K - 1`, opponent has NO odd-offset middle discs.
- `hmid_loose`: in a `loose` column with `q` at `K - 1`, opponent has NO odd-offset middle discs.
- `hmid_odd_K`: in a non-`loose` column with `q` at `K - 1`, opponent NEVER has row `K`.
- `hmid_odd_even`: in a non-`loose`, unshifted column with `q` at `K - 1`, opponent has NO even-offset middle discs.
-/
theorem quiet_band2_sound {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo oppTop shifted loose : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
      b.Has p.other c (K + 2 * m + (r - 3)) → oppTop.testBit (bit (T + 3) c r) = true)
    (hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r →
      (r = K ∧ b.Has p.other c (K - 1) ∧ loose.testBit c = true) ∨
      (∃ s, r = s + 1 ∧ b.Has p c s))
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd_K : ∀ c, b.Has p.other c (K - 1) → loose.testBit c = false → ¬b.Has p.other c K)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r)
    (hp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLo2 w K mineLo oppLo shifted loose = true)
    (hqt : quietTop2 w K T mineLo oppLo oppTop shifted loose = true) :
    ¬b.Four w (K + 2 * m + T) p.other := by
  let rm := rowMaskLo2 w K
  let mp := mineLo &&& rm
  let mq := oppLo &&& rm
  let shLo := colRowK1Lo2 K shifted w
  let loLo := colRowK1Lo2 K loose w
  let ms := mp &&& shLo
  let ml := mq &&& loLo
  let mqNonLoose := mq ^^^ ml
  let mqSh := mqNonLoose &&& shLo
  let looseK := ml <<< 1
  let highs :=
    (mp <<< 1) ||| (mp <<< 3) ||| (ms <<< 2) ||| (ms <<< 4) |||
    looseK ||| (ml <<< 3) |||
    (mqNonLoose <<< 2) ||| (mqNonLoose <<< 4) ||| (mqSh <<< 3)
  let unsupLo := (oppLo &&& ((oppLo <<< 1) ||| rows (K + 4) 1 w)) ||| looseK
  have hql' : hit 1 (oppLo ||| looseK) = false ∧ ∀ s : Slope, Band.through (s.step (K + 4))
      (oppLo ||| highs) unsupLo = false := by
    rw [quietLo2_eq_core] at hql
    simp only [quietLo2Core, both_iff, Bool.not_eq_true'] at hql
    exact ⟨hql.1, fun | .flat => hql.2.1 | .up => hql.2.2.1 | .down => hql.2.2.2⟩
  let fp := projectRowK1_2 K T mineLo w
  let fq := projectRowK1_2 K T oppLo w
  let shTop := projectMaskTop T shifted w
  let loTop := projectMaskTop T loose w
  let fs := fp &&& shTop
  let fl := fq &&& loTop
  let fqNonLoose := fq ^^^ fl
  let fqSh := fqNonLoose &&& shTop
  let fOddTop := fqNonLoose ||| fs
  let fMidEvenQ := fp ||| fs ||| fl ||| fqSh
  let lowsTop := (fMidEvenQ <<< 1) ||| fOddTop ||| (fOddTop <<< 2)
  let unsupTop := oppTop &&& ((oppTop <<< 1) ||| (fOddTop <<< 3))
  have hqt' : hit 1 (oppTop ||| (fOddTop <<< 2)) = false ∧ ∀ s : Slope, Band.through (s.step (T + 3))
      (oppTop ||| lowsTop) unsupTop = false := by
    unfold quietTop2 at hqt
    cases h0 : Nat.beq oppTop 0 with
    | false =>
      rw [h0] at hqt
      simp only [quietTop2Core, both_iff, Bool.not_eq_true'] at hqt
      exact ⟨hqt.1, fun | .flat => hqt.2.1 | .up => hqt.2.2.1 | .down => hqt.2.2.2⟩
    | true =>
      have hop : oppTop = 0 := beq_iff.1 h0
      subst hop
      have hfmod : ∀ i, fOddTop.testBit i = true → i % (T + 4) = 0 := by
        intro i hi
        dsimp only [fOddTop, fqNonLoose, fl, fs] at hi
        rw [Nat.testBit_or, Bool.or_eq_true] at hi
        rcases hi with h1 | h2
        · rw [Nat.testBit_xor] at h1
          cases hfq : fq.testBit i with
          | true => exact projectRowK1_2_mod w i hfq
          | false =>
            rw [Nat.testBit_and, hfq, Bool.false_and] at h1; simp at h1
        · rw [Nat.testBit_and, Bool.and_eq_true] at h2
          exact projectRowK1_2_mod w i h2.1
      refine ⟨?_, fun s => ?_⟩
      · simpa using hit_1_shift2_row0_false hfmod
      · simpa [unsupTop] using through_zero_v (s.step (T + 3)) (0 ||| lowsTop)
  have hrowK1 : ∀ c r, K ≤ r → b.Has p.other c r → b.Has p c (K - 1) ∨ b.Has p.other c (K - 1) := by
    intro c r hr hh
    have hlen := has_lt hh
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c (K - 1) :=
      ⟨(b c)[K - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact .inl hq
    · exact .inr hq
  -- Helper: looseK bit at (c, K)
  have hlooseK_bit : ∀ c, c < w → b.Has p.other c (K - 1) → loose.testBit c = true →
      looseK.testBit (bit (K + 4) c K) = true := by
    intro c hcw hqK hlc
    refine testBit_shiftLo (by omega) ?_
    simp only [ml, mq, rm, loLo, Nat.testBit_and, Bool.and_eq_true]
    exact ⟨⟨(hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩,
      (testBit_rowMaskLo2 (by omega) (by omega)).2 ⟨hcw, rfl⟩⟩,
      (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlc⟩⟩
  -- Helper: any opponent disc at an odd-offset middle row implies `fOddTop` at `(c, 0)`
  have hfOddTop_bit : ∀ c r, K ≤ r → r < K + 2 * m → (r - K) % 2 = 1 →
      b.Has p.other c r → fOddTop.testBit (bit (T + 3) c 0) = true := by
    intro c r hr1 hr2 hmod hh
    have hcw := (hb.has hh).1
    simp only [fOddTop, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · right
      cases hsh : shifted.testBit c with
      | false => exact absurd hh (hmid_even c r hr1 hr2 hpK hsh hmod)
      | true =>
        simp only [fs, fp, shTop, Nat.testBit_and, Bool.and_eq_true,
          testBit_projectRowK1_2 (Nat.zero_le _), testBit_projectMaskTop (Nat.zero_le _)]
        exact ⟨⟨hcw, trivial, (hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩⟩, ⟨hcw, trivial, hsh⟩⟩
    · left
      cases hlo : loose.testBit c with
      | true => exact absurd hh (hmid_loose c r hr1 hr2 hqK hlo hmod)
      | false =>
        refine testBit_sub_mask ?_ ?_
        · rw [testBit_projectRowK1_2 (Nat.zero_le _)]
          exact ⟨hcw, rfl, (hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩⟩
        · cases h : loTop.testBit (bit (T + 3) c 0) with
          | false => rfl
          | true =>
            have := (testBit_projectMaskTop (T := T) (mask16 := loose) (w := w) (c := c) (r := 0) (Nat.zero_le _)).1 h
            rw [hlo] at this; simp at this
  -- Helper: any opponent disc at an even-offset middle row implies `fMidEvenQ` at `(c, 0)`
  have hfMidEvenQ_bit : ∀ c r, K ≤ r → r < K + 2 * m → (r - K) % 2 = 0 →
      b.Has p.other c r → fMidEvenQ.testBit (bit (T + 3) c 0) = true := by
    intro c r hr1 hr2 hmod hh
    have hcw := (hb.has hh).1
    simp only [fMidEvenQ, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · left; left; left
      rw [testBit_projectRowK1_2 (Nat.zero_le _)]
      exact ⟨hcw, rfl, (hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩⟩
    · cases hlo : loose.testBit c with
      | true =>
        left; right
        simp only [fl, fq, loTop, Nat.testBit_and, Bool.and_eq_true,
          testBit_projectRowK1_2 (Nat.zero_le _), testBit_projectMaskTop (Nat.zero_le _)]
        exact ⟨⟨hcw, trivial, (hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩⟩, ⟨hcw, trivial, hlo⟩⟩
      | false =>
        cases hsh : shifted.testBit c with
        | false => exact absurd hh (hmid_odd_even c r hr1 hr2 hqK hlo hsh hmod)
        | true =>
          right
          simp only [fqSh, shTop, Nat.testBit_and, Bool.and_eq_true, testBit_projectMaskTop (Nat.zero_le _)]
          refine ⟨?_, ⟨hcw, trivial, hsh⟩⟩
          refine testBit_sub_mask ?_ ?_
          · rw [testBit_projectRowK1_2 (Nat.zero_le _)]
            exact ⟨hcw, rfl, (hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩⟩
          · cases h : loTop.testBit (bit (T + 3) c 0) with
            | false => rfl
            | true =>
              have := (testBit_projectMaskTop (T := T) (mask16 := loose) (w := w) (c := c) (r := 0) (Nat.zero_le _)).1 h
              rw [hlo] at this; simp at this
  -- Helper: any opponent disc at `[K, K+3]` implies `highs` at `(c, r)`
  have hhighs_bit : ∀ c r, K ≤ r → r ≤ K + 3 → b.Has p.other c r →
      highs.testBit (bit (K + 4) c r) = true := by
    intro c r hr1 hr2 hh
    have hcw := (hb.has hh).1
    have hrm := (testBit_rowMaskLo2 (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hcw, rfl⟩
    simp only [highs, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · have hmp : mp.testBit (bit (K + 4) c (K - 1)) = true := by
        simp only [mp, rm, Nat.testBit_and, Bool.and_eq_true]
        exact ⟨(hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩, hrm⟩
      have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
      rcases hcases with hr | hr | hr | hr
      · rw [hr]; left; left; left; left; left; left; left; left
        exact testBit_shiftLo (by omega) (by simpa [show K - 1 = K - 1 from rfl] using hmp)
      · rw [hr] at hh ⊢
        cases hsh : shifted.testBit c with
        | false => exact absurd hh (hmid_even c (K + 1) (by omega) (by omega) hpK hsh (by omega))
        | true =>
          left; left; left; left; left; left; right
          refine testBit_shiftLo (by omega) ?_
          simp only [ms, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 1 - 2 = K - 1 by omega]
          exact ⟨hmp, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
      · rw [hr]; left; left; left; left; left; left; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hmp)
      · rw [hr] at hh ⊢
        cases hsh : shifted.testBit c with
        | false => exact absurd hh (hmid_even c (K + 3) (by omega) (by omega) hpK hsh (by omega))
        | true =>
          left; left; left; left; left; right
          refine testBit_shiftLo (by omega) ?_
          simp only [ms, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 3 - 4 = K - 1 by omega]
          exact ⟨hmp, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
    · have hmq : mq.testBit (bit (K + 4) c (K - 1)) = true := by
        simp only [mq, rm, Nat.testBit_and, Bool.and_eq_true]
        exact ⟨(hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩, hrm⟩
      cases hlo : loose.testBit c with
      | true =>
        have hml : ml.testBit (bit (K + 4) c (K - 1)) = true := by
          simp only [ml, loLo, Nat.testBit_and, Bool.and_eq_true]
          exact ⟨hmq, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlo⟩⟩
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr]; left; left; left; left; right
          exact hlooseK_bit c hcw hqK hlo
        · rw [hr] at hh; exact absurd hh (hmid_loose c (K + 1) (by omega) (by omega) hqK hlo (by omega))
        · rw [hr]; left; left; left; right
          exact testBit_shiftLo (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hml)
        · rw [hr] at hh; exact absurd hh (hmid_loose c (K + 3) (by omega) (by omega) hqK hlo (by omega))
      | false =>
        have hmqnl : mqNonLoose.testBit (bit (K + 4) c (K - 1)) = true := by
          refine testBit_sub_mask hmq ?_
          cases h : loLo.testBit (bit (K + 4) c (K - 1)) with
          | false => rfl
          | true =>
            have := (testBit_colRowK1Lo2 (K := K) (mask16 := loose) (w := w) (c := c) (r := K - 1) (by omega) (by omega)).1 h
            rw [hlo] at this; simp at this
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr] at hh; exact absurd hh (hmid_odd_K c hqK hlo)
        · rw [hr]; left; left; right
          exact testBit_shiftLo (by omega) (by simpa [show K + 1 - 2 = K - 1 by omega] using hmqnl)
        · rw [hr] at hh ⊢
          cases hsh : shifted.testBit c with
          | false => exact absurd hh (hmid_odd_even c (K + 2) (by omega) (by omega) hqK hlo hsh (by omega))
          | true =>
            right
            refine testBit_shiftLo (by omega) ?_
            simp only [mqSh, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 2 - 3 = K - 1 by omega]
            exact ⟨hmqnl, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
        · rw [hr]; left; right
          exact testBit_shiftLo (by omega) (by simpa [show K + 3 - 4 = K - 1 by omega] using hmqnl)
  rw [four_iff_line hb]
  rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
  · -- Vertical 4-in-a-row `(x, r + j)` for `j < 4`
    by_cases hlow : r + 3 ≤ K
    · have hcell : ∀ j, j < 4 → (oppLo ||| looseK).testBit (bit (K + 4) x (r + j)) = true := by
        intro j hj
        have hhas := h4 j hj
        rw [Nat.testBit_or, Bool.or_eq_true]
        by_cases hlt : r + j < K
        · exact .inl ((hoppLo x (r + j) (by omega)).2 ⟨hlt, hhas⟩)
        · have heq : r + j = K := by omega
          rw [heq] at hhas ⊢
          rcases hmid_above x K (Nat.le_refl _) (by omega) hhas with ⟨_, hqK, hlo⟩ | ⟨s', hs', hps'⟩
          · exact .inr (hlooseK_bit x (hb.has hhas).1 hqK hlo)
          · have : j = 3 := by omega
            subst this
            have : s' = r + 2 := by omega
            subst this
            exact absurd (h4 2 (by omega)) (not_has_both hps')
      have hstep : ∀ j, bit (K + 4) x (r + j) = bit (K + 4) x r + j := fun j => by simp [bit]; omega
      have : hit 1 (oppLo ||| looseK) = true := hit_iff.2 ⟨bit (K + 4) x r,
        by simpa [hstep 0] using hcell 0 (by omega),
        by simpa [hstep 1] using hcell 1 (by omega),
        by simpa [hstep 2] using hcell 2 (by omega),
        by simpa [hstep 3] using hcell 3 (by omega)⟩
      rw [hql'.1] at this; simp at this
    · by_cases hmid3 : r + 3 < K + 2 * m
      · rcases hmid_above x (r + 3) (by omega) hmid3 (h4 3 (by omega)) with ⟨hK3, _, _⟩ | ⟨t, ht, hp2⟩
        · omega
        · have : t = r + 2 := by omega
          subst this; exact not_has_both hp2 (h4 2 (by omega))
      · by_cases hmid2 : r + 2 < K + 2 * m
        · rcases hmid_above x (r + 2) (by omega) hmid2 (h4 2 (by omega)) with ⟨hK2, _, _⟩ | ⟨t, ht, hp1⟩
          · omega
          · have : t = r + 1 := by omega
            subst this; exact not_has_both hp1 (h4 1 (by omega))
        · by_cases hmid1 : r + 1 < K + 2 * m
          · rcases hmid_above x (r + 1) (by omega) hmid1 (h4 1 (by omega)) with ⟨hK1, _, _⟩ | ⟨t, ht, hp0⟩
            · omega
            · have : t = r := by omega
              subst this; exact not_has_both hp0 (h4 0 (by omega))
          · have hrb : K + 2 * m - 1 ≤ r := by omega
            have hcell : ∀ j, j < 4 →
                (oppTop ||| (fOddTop <<< 2)).testBit (bit (T + 3) x (r + j - (K + 2 * m - 3))) = true := by
              intro j hj
              have hhas := h4 j hj
              have hfx := hb.has hhas
              rw [Nat.testBit_or, Bool.or_eq_true]
              by_cases htop : K + 2 * m ≤ r + j
              · left
                refine hoppTop x (r + j - (K + 2 * m - 3)) (by omega) (by omega) ?_
                rwa [show K + 2 * m + (r + j - (K + 2 * m - 3) - 3) = r + j by omega]
              · right
                have hbit : r + j - (K + 2 * m - 3) = 2 := by omega
                rw [hbit]
                exact testBit_shiftTop (hfOddTop_bit x (r + j) (by omega) (by omega) (by omega) hhas)
            have hstep : ∀ j, bit (T + 3) x (r + j - (K + 2 * m - 3)) =
                bit (T + 3) x (r - (K + 2 * m - 3)) + j := fun j => by simp [bit]; omega
            have : hit 1 (oppTop ||| (fOddTop <<< 2)) = true := hit_iff.2
              ⟨bit (T + 3) x (r - (K + 2 * m - 3)),
               by simpa [hstep 0] using hcell 0 (by omega),
               by simpa [hstep 1] using hcell 1 (by omega),
               by simpa [hstep 2] using hcell 2 (by omega),
               by simpa [hstep 3] using hcell 3 (by omega)⟩
            rw [hqt'.1] at this; simp at this
  · -- Non-vertical 4-in-a-row `(x + i, s.row r i)` for `i < 4`
    by_cases hl : ∀ i, i < 4 → ∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t
    · obtain ⟨r', h'⟩ := line_below hl
      exact hp ((four_iff_line hb).2 (.inr ⟨s, x, r', h'⟩))
    · obtain ⟨i, hi, hno⟩ : ∃ i, i < 4 ∧ ¬∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t := by
        apply Classical.byContradiction
        intro H
        exact hl fun i hi => Classical.byContradiction fun h => H ⟨i, hi, h⟩
      by_cases hlow : s.row r i ≤ K
      · -- Unsupported cell is in `0 .. K` → entire line lies in `0 .. K + 3` (`< K + 4 = H_lo`)!
        have hth := through_slope (H := K + 4) (c := x) (r := r)
          (n := oppLo ||| highs) (v := unsupLo) s
          (fun j hj => by
            have hle := s.row_le (r := r) hj hi
            have hhas := h4 j hj
            rw [Nat.testBit_or, Bool.or_eq_true]
            by_cases hjk : s.row r j < K
            · exact .inl ((hoppLo _ _ (by omega)).2 ⟨hjk, hhas⟩)
            · exact .inr (hhighs_bit (x + j) (s.row r j) (by omega) (by omega) hhas))
          ⟨i, hi, by
            simp only [unsupLo, Nat.testBit_or, Bool.or_eq_true]
            by_cases hik : s.row r i < K
            · left
              rw [Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true,
                testBit_rows (by omega) (by omega), hoppLo _ _ (by omega)]
              refine ⟨⟨hik, h4 i hi⟩, ?_⟩
              cases hr0 : s.row r i with
              | zero => exact .inr ⟨(hb.has (h4 i hi)).1, by omega⟩
              | succ s' =>
                left
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq, bit_up, Nat.add_sub_cancel,
                  hoppLo _ _ (by omega)]
                refine ⟨by omega, by omega, ?_⟩
                have hlen := has_lt (h4 i hi)
                obtain ⟨q, hq⟩ : ∃ q, b.Has q (x + i) s' :=
                  ⟨(b (x + i))[s']'(by omega), List.getElem?_eq_getElem (by omega)⟩
                rcases player_eq_or_eq_other p q with rfl | rfl
                · exact absurd ⟨s', hr0, hq⟩ hno
                · exact hq
            · right
              have heq : s.row r i = K := by omega
              rw [heq]
              have hhas := h4 i hi
              rw [heq] at hhas
              rcases hmid_above (x + i) K (Nat.le_refl _) (by omega) hhas with ⟨_, hqK, hlo⟩ | ⟨s', hs', hps'⟩
              · exact hlooseK_bit (x + i) (hb.has hhas).1 hqK hlo
              · exact absurd ⟨s', by omega, hps'⟩ hno⟩
        rw [hql'.2 s] at hth; simp at hth
      · -- Unsupported cell has `s.row r i > K`, cannot be in `[K, K + 2*m)`, so MUST be in Top (`≥ K + 2*m`)!
        have htop_i : K + 2 * m ≤ s.row r i := by
          apply Classical.byContradiction
          intro hlt
          rcases hmid_above (x + i) (s.row r i) (by omega) (by omega) (h4 i hi) with ⟨hK_i, _, _⟩ | hsup
          · omega
          · exact hno hsup
        have hbase_le : K + 2 * m - 3 ≤ r := by
          have h0 := s.row_ge (r := r) (show 0 < 4 by omega) hi
          have h3 := s.row_ge (r := r) (show 3 < 4 by omega) hi
          cases s <;> simp [Slope.row] at htop_i h0 h3 ⊢ <;> omega
        let r0 := r - (K + 2 * m - 3)
        have hrow_shift : ∀ j, j < 4 → s.row r0 j = s.row r j - (K + 2 * m - 3) := by
          intro j hj
          cases s <;> simp [Slope.row, r0] <;> omega
        have hth := through_slope (H := T + 3) (c := x) (r := r0)
          (n := oppTop ||| lowsTop) (v := unsupTop) s
          (fun j hj => by
            have hhas := h4 j hj
            have hfx := hb.has hhas
            have hge := s.row_ge (r := r) hj hi
            rw [hrow_shift j hj, Nat.testBit_or, Bool.or_eq_true]
            by_cases htop_j : K + 2 * m ≤ s.row r j
            · left
              refine hoppTop (x + j) (s.row r j - (K + 2 * m - 3)) (by omega) (by omega) ?_
              rwa [show K + 2 * m + (s.row r j - (K + 2 * m - 3) - 3) = s.row r j by omega]
            · right
              simp only [lowsTop, Nat.testBit_or, Bool.or_eq_true]
              have hbit012 : s.row r j - (K + 2 * m - 3) = 0 ∨
                  s.row r j - (K + 2 * m - 3) = 1 ∨
                  s.row r j - (K + 2 * m - 3) = 2 := by omega
              rcases hbit012 with hb0 | hb1 | hb2
              · rw [hb0]; left; right
                exact hfOddTop_bit (x + j) (s.row r j) (by omega) (by omega) (by omega) hhas
              · rw [hb1]; left; left
                exact testBit_shiftTop (hfMidEvenQ_bit (x + j) (s.row r j) (by omega) (by omega) (by omega) hhas)
              · rw [hb2]; right
                exact testBit_shiftTop (hfOddTop_bit (x + j) (s.row r j) (by omega) (by omega) (by omega) hhas))
          ⟨i, hi, by
            rw [hrow_shift i hi]
            have hhas := h4 i hi
            have hfx := hb.has hhas
            simp only [unsupTop, Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true]
            refine ⟨hoppTop _ _ (by omega) (by omega) (by
              rwa [show K + 2 * m + (s.row r i - (K + 2 * m - 3) - 3) = s.row r i by omega]), ?_⟩
            have hlen := has_lt hhas
            obtain ⟨q, hq⟩ : ∃ q, b.Has q (x + i) (s.row r i - 1) :=
              ⟨(b (x + i))[s.row r i - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
            have hq_other : b.Has p.other (x + i) (s.row r i - 1) := by
              rcases player_eq_or_eq_other p q with rfl | rfl
              · exact absurd ⟨s.row r i - 1, by omega, hq⟩ hno
              · exact hq
            by_cases hgt : K + 2 * m < s.row r i
            · left
              rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
              refine ⟨by simp [bit]; omega, ?_⟩
              rw [show bit (T + 3) (x + i) (s.row r i - (K + 2 * m - 3)) - 1 =
                    bit (T + 3) (x + i) (s.row r i - (K + 2 * m - 3) - 1) by simp [bit]; omega]
              refine hoppTop _ _ (by omega) (by omega) ?_
              rwa [show K + 2 * m + (s.row r i - (K + 2 * m - 3) - 1 - 3) = s.row r i - 1 by omega]
            · right
              have hbit3 : s.row r i - (K + 2 * m - 3) = 3 := by omega
              rw [hbit3]
              exact testBit_shiftTop (hfOddTop_bit (x + i) (s.row r i - 1) (by omega) (by omega) (by omega) hq_other)⟩
        rw [hqt'.2 s] at hth; simp at hth

/-! ## Generic Guaranteed-Bit 4-in-a-Row Soundness (`pSure` bottom/top/middle) -/

theorem four_of_lo_subset {w K T m : Nat} {p : Player} {b : Board} {plo : Nat}
    (hb : Fits w (K + 2 * m + T) b)
    (hsub : ∀ c r, r ≤ K + 4 → plo.testBit (bit (K + 4) c r) = true → r < K + 4 ∧ b.Has p c r)
    (h4 : four (K + 4) plo = true) : b.Four w (K + 2 * m + T) p := by
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := four_iff.1 h4
  obtain ⟨c, r, hr, rfl⟩ := exists_bit (K + 4) i
  have k0 := hsub c r hr h0
  have f0 := hb.has k0.2
  rcases hd with rfl | rfl | rfl | rfl
  · have hspare : ∀ c', plo.testBit (bit (K + 4) c' (K + 4)) = true → False := fun c' hc => by
      have := (hsub c' (K + 4) (Nat.le_refl _) hc).1; omega
    have hr3 : r + 3 < K + 4 := by
      by_cases h1lt : r + 1 < K + 4
      · by_cases h2lt : r + 2 < K + 4
        · by_cases h3lt : r + 3 < K + 4
          · exact h3lt
          · have e3 : r + 3 = K + 4 := by omega
            have : bit (K + 4) c r + 3 * 1 = bit (K + 4) c (K + 4) := by simp [bit]; omega
            rw [this] at h3; exact (hspare c h3).elim
        · have e2 : r + 2 = K + 4 := by omega
          have : bit (K + 4) c r + 2 * 1 = bit (K + 4) c (K + 4) := by simp [bit]; omega
          rw [this] at h2; exact (hspare c h2).elim
      · have e1 : r + 1 = K + 4 := by omega
        have : bit (K + 4) c r + 1 = bit (K + 4) c (K + 4) := by simp [bit]; omega
        rw [this] at h1; exact (hspare c h1).elim
    have k1 := hsub c (r + 1) (by omega) (by rwa [bit_up])
    have k2 := hsub c (r + 2) (by omega) (by rwa [show bit (K + 4) c (r + 2) = bit (K + 4) c r + 2 * 1 by rw [bit_up, bit_up]])
    have k3 := hsub c (r + 3) (by omega) (by rwa [show bit (K + 4) c (r + 3) = bit (K + 4) c r + 3 * 1 by rw [bit_up, bit_up, bit_up]])
    refine ⟨c, f0.1, r, f0.2, .inr (.inl fun j hj => ?_)⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have k1 := hsub (c + 1) r hr (by rwa [bit_right])
    have k2 := hsub (c + 2) r hr (by rwa [show bit (K + 4) (c + 2) r = bit (K + 4) c r + 2 * (K + 4 + 1) by rw [bit_right, bit_right]; omega])
    have k3 := hsub (c + 3) r hr (by rwa [show bit (K + 4) (c + 3) r = bit (K + 4) c r + 3 * (K + 4 + 1) by rw [bit_right, bit_right, bit_right]; omega])
    refine ⟨c, f0.1, r, f0.2, .inl fun j hj => ?_⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have hspare : ∀ c', plo.testBit (bit (K + 4) c' (K + 4)) = true → False := fun c' hc => by
      have := (hsub c' (K + 4) (Nat.le_refl _) hc).1; omega
    have hr3 : r + 3 < K + 4 := by
      by_cases h1lt : r + 1 < K + 4
      · by_cases h2lt : r + 2 < K + 4
        · by_cases h3lt : r + 3 < K + 4
          · exact h3lt
          · have : bit (K + 4) c r + 3 * (K + 4 + 2) = bit (K + 4) (c + 3) (K + 4) := by simp [bit, Nat.add_mul]; omega
            rw [this] at h3; exact (hspare (c + 3) h3).elim
        · have : bit (K + 4) c r + 2 * (K + 4 + 2) = bit (K + 4) (c + 2) (K + 4) := by simp [bit, Nat.add_mul]; omega
          rw [this] at h2; exact (hspare (c + 2) h2).elim
      · have : bit (K + 4) c r + (K + 4 + 2) = bit (K + 4) (c + 1) (K + 4) := by simp [bit, Nat.add_mul]; omega
        rw [this] at h1; exact (hspare (c + 1) h1).elim
    have k1 := hsub (c + 1) (r + 1) (by omega) (by rwa [show bit (K + 4) (c + 1) (r + 1) = bit (K + 4) c r + (K + 4 + 2) by rw [bit_right, bit_up]; omega])
    have k2 := hsub (c + 2) (r + 2) (by omega) (by rwa [show bit (K + 4) (c + 2) (r + 2) = bit (K + 4) c r + 2 * (K + 4 + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega])
    have k3 := hsub (c + 3) (r + 3) (by omega) (by rwa [show bit (K + 4) (c + 3) (r + 3) = bit (K + 4) c r + 3 * (K + 4 + 2) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega])
    refine ⟨c, f0.1, r, f0.2, .inr (.inr (.inl fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have hspare : ∀ c', plo.testBit (bit (K + 4) c' (K + 4)) = true → False := fun c' hc => by
      have := (hsub c' (K + 4) (Nat.le_refl _) hc).1; omega
    match r, hr, h0, h1, h2, h3, k0, f0 with
    | 0, _, _, h1, _, _, _, _ =>
      rw [show bit (K + 4) c 0 + (K + 4) = bit (K + 4) c (K + 4) by simp [bit]] at h1
      exact (hspare _ h1).elim
    | 1, _, _, _, h2, _, _, _ =>
      rw [show bit (K + 4) c 1 + 2 * (K + 4) = bit (K + 4) (c + 1) (K + 4) by simp [bit, Nat.add_mul]; omega] at h2
      exact (hspare _ h2).elim
    | 2, _, _, _, _, h3, _, _ =>
      rw [show bit (K + 4) c 2 + 3 * (K + 4) = bit (K + 4) (c + 2) (K + 4) by simp [bit, Nat.add_mul]; omega] at h3
      exact (hspare _ h3).elim
    | r + 3, hr, _, h1, h2, h3, k0, f0 =>
      have k1 := hsub (c + 1) (r + 2) (by omega) (by rwa [show bit (K + 4) (c + 1) (r + 2) = bit (K + 4) c (r + 3) + (K + 4) by simp [bit, Nat.add_mul]; omega])
      have k2 := hsub (c + 2) (r + 1) (by omega) (by rwa [show bit (K + 4) (c + 2) (r + 1) = bit (K + 4) c (r + 3) + 2 * (K + 4) by simp [bit, Nat.add_mul]; omega])
      have k3 := hsub (c + 3) r (by omega) (by rwa [show bit (K + 4) (c + 3) r = bit (K + 4) c (r + 3) + 3 * (K + 4) by simp [bit, Nat.add_mul]; omega])
      refine ⟨c, f0.1, r, by omega, .inr (.inr (.inr fun j hj => ?_))⟩
      match j, hj with
      | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2

theorem four_of_top_subset {w K T m : Nat} {p : Player} {b : Board} {ptop : Nat}
    (hb : Fits w (K + 2 * m + T) b)
    (hsub : ∀ c r, r ≤ T + 3 → ptop.testBit (bit (T + 3) c r) = true →
      r < T + 3 ∧ b.Has p c (K + 2 * m - 3 + r))
    (h4 : four (T + 3) ptop = true) : b.Four w (K + 2 * m + T) p := by
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := four_iff.1 h4
  obtain ⟨c, r, hr, rfl⟩ := exists_bit (T + 3) i
  have k0 := hsub c r hr h0
  have f0 := hb.has k0.2
  have hspare : ∀ c', ptop.testBit (bit (T + 3) c' (T + 3)) = true → False := fun c' hc => by
    have := (hsub c' (T + 3) (Nat.le_refl _) hc).1; omega
  rcases hd with rfl | rfl | rfl | rfl
  · have hr3 : r + 3 < T + 3 := by
      by_cases h1lt : r + 1 < T + 3
      · by_cases h2lt : r + 2 < T + 3
        · by_cases h3lt : r + 3 < T + 3
          · exact h3lt
          · have : bit (T + 3) c r + 3 * 1 = bit (T + 3) c (T + 3) := by simp [bit]; omega
            rw [this] at h3; exact (hspare c h3).elim
        · have : bit (T + 3) c r + 2 * 1 = bit (T + 3) c (T + 3) := by simp [bit]; omega
          rw [this] at h2; exact (hspare c h2).elim
      · have : bit (T + 3) c r + 1 = bit (T + 3) c (T + 3) := by simp [bit]; omega
        rw [this] at h1; exact (hspare c h1).elim
    have k1 := hsub c (r + 1) (by omega) (by rwa [bit_up])
    have k2 := hsub c (r + 2) (by omega) (by rwa [show bit (T + 3) c (r + 2) = bit (T + 3) c r + 2 * 1 by rw [bit_up, bit_up]])
    have k3 := hsub c (r + 3) (by omega) (by rwa [show bit (T + 3) c (r + 3) = bit (T + 3) c r + 3 * 1 by rw [bit_up, bit_up, bit_up]])
    refine ⟨c, f0.1, K + 2 * m - 3 + r, f0.2, .inr (.inl fun j hj => ?_)⟩
    match j, hj with
    | 0, _ => exact k0.2
    | 1, _ => rw [show K + 2 * m - 3 + r + 1 = K + 2 * m - 3 + (r + 1) by omega]; exact k1.2
    | 2, _ => rw [show K + 2 * m - 3 + r + 2 = K + 2 * m - 3 + (r + 2) by omega]; exact k2.2
    | 3, _ => rw [show K + 2 * m - 3 + r + 3 = K + 2 * m - 3 + (r + 3) by omega]; exact k3.2
  · have k1 := hsub (c + 1) r hr (by rwa [bit_right])
    have k2 := hsub (c + 2) r hr (by rwa [show bit (T + 3) (c + 2) r = bit (T + 3) c r + 2 * (T + 3 + 1) by rw [bit_right, bit_right]; omega])
    have k3 := hsub (c + 3) r hr (by rwa [show bit (T + 3) (c + 3) r = bit (T + 3) c r + 3 * (T + 3 + 1) by rw [bit_right, bit_right, bit_right]; omega])
    refine ⟨c, f0.1, K + 2 * m - 3 + r, f0.2, .inl fun j hj => ?_⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have hr3 : r + 3 < T + 3 := by
      by_cases h1lt : r + 1 < T + 3
      · by_cases h2lt : r + 2 < T + 3
        · by_cases h3lt : r + 3 < T + 3
          · exact h3lt
          · have : bit (T + 3) c r + 3 * (T + 3 + 2) = bit (T + 3) (c + 3) (T + 3) := by simp [bit, Nat.add_mul]; omega
            rw [this] at h3; exact (hspare (c + 3) h3).elim
        · have : bit (T + 3) c r + 2 * (T + 3 + 2) = bit (T + 3) (c + 2) (T + 3) := by simp [bit, Nat.add_mul]; omega
          rw [this] at h2; exact (hspare (c + 2) h2).elim
      · have : bit (T + 3) c r + (T + 3 + 2) = bit (T + 3) (c + 1) (T + 3) := by simp [bit, Nat.add_mul]; omega
        rw [this] at h1; exact (hspare (c + 1) h1).elim
    have k1 := hsub (c + 1) (r + 1) (by omega) (by rwa [show bit (T + 3) (c + 1) (r + 1) = bit (T + 3) c r + (T + 3 + 2) by rw [bit_right, bit_up]; omega])
    have k2 := hsub (c + 2) (r + 2) (by omega) (by rwa [show bit (T + 3) (c + 2) (r + 2) = bit (T + 3) c r + 2 * (T + 3 + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega])
    have k3 := hsub (c + 3) (r + 3) (by omega) (by rwa [show bit (T + 3) (c + 3) (r + 3) = bit (T + 3) c r + 3 * (T + 3 + 2) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega])
    refine ⟨c, f0.1, K + 2 * m - 3 + r, f0.2, .inr (.inr (.inl fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => exact k0.2
    | 1, _ => rw [show K + 2 * m - 3 + r + 1 = K + 2 * m - 3 + (r + 1) by omega]; exact k1.2
    | 2, _ => rw [show K + 2 * m - 3 + r + 2 = K + 2 * m - 3 + (r + 2) by omega]; exact k2.2
    | 3, _ => rw [show K + 2 * m - 3 + r + 3 = K + 2 * m - 3 + (r + 3) by omega]; exact k3.2
  · match r, hr, h0, h1, h2, h3, k0, f0 with
    | 0, _, _, h1, _, _, _, _ =>
      rw [show bit (T + 3) c 0 + (T + 3) = bit (T + 3) c (T + 3) by simp [bit]] at h1
      exact (hspare _ h1).elim
    | 1, _, _, _, h2, _, _, _ =>
      rw [show bit (T + 3) c 1 + 2 * (T + 3) = bit (T + 3) (c + 1) (T + 3) by simp [bit, Nat.add_mul]; omega] at h2
      exact (hspare _ h2).elim
    | 2, _, _, _, _, h3, _, _ =>
      rw [show bit (T + 3) c 2 + 3 * (T + 3) = bit (T + 3) (c + 2) (T + 3) by simp [bit, Nat.add_mul]; omega] at h3
      exact (hspare _ h3).elim
    | r + 3, hr, _, h1, h2, h3, k0, f0 =>
      have k1 := hsub (c + 1) (r + 2) (by omega) (by rwa [show bit (T + 3) (c + 1) (r + 2) = bit (T + 3) c (r + 3) + (T + 3) by simp [bit, Nat.add_mul]; omega])
      have k2 := hsub (c + 2) (r + 1) (by omega) (by rwa [show bit (T + 3) (c + 2) (r + 1) = bit (T + 3) c (r + 3) + 2 * (T + 3) by simp [bit, Nat.add_mul]; omega])
      have k3 := hsub (c + 3) r (by omega) (by rwa [show bit (T + 3) (c + 3) r = bit (T + 3) c (r + 3) + 3 * (T + 3) by simp [bit, Nat.add_mul]; omega])
      refine ⟨c, f0.1, K + 2 * m - 3 + r, by omega, .inr (.inr (.inr fun j hj => ?_))⟩
      match j, hj with
      | 0, _ => rw [show K + 2 * m - 3 + r + 3 - 0 = K + 2 * m - 3 + (r + 3) by omega]; exact k0.2
      | 1, _ => rw [show K + 2 * m - 3 + r + 3 - 1 = K + 2 * m - 3 + (r + 2) by omega]; exact k1.2
      | 2, _ => rw [show K + 2 * m - 3 + r + 3 - 2 = K + 2 * m - 3 + (r + 1) by omega]; exact k2.2
      | 3, _ => rw [show K + 2 * m - 3 + r + 3 - 3 = K + 2 * m - 3 + r by omega]; exact k3.2

theorem four_of_mid_row {w h r : Nat} {p : Player} {b : Board} {colMask : Nat}
    (hb : Fits w h b)
    (hsub : ∀ c, colMask.testBit c = true → b.Has p c r)
    (hh : hit 1 colMask = true) : b.Four w h p := by
  obtain ⟨x, h0, h1, h2, h3⟩ := hit_iff.1 hh
  have k0 := hsub x h0
  have f0 := hb.has k0
  refine ⟨x, f0.1, r, f0.2, .inl fun j hj => ?_⟩
  match j, hj with
  | 0, _ => exact k0
  | 1, _ => exact hsub (x + 1) h1
  | 2, _ => exact hsub (x + 2) h2
  | 3, _ => exact hsub (x + 3) h3

/-! ## Parity-Free Quietness (`quietLo2All` / `quietTop2All`) for `TopQuietAll` Leaves -/

noncomputable def quietLo2All (w K mineLo oppLo loose : Nat) : Bool :=
  let H := K + 4
  let rm := rowMaskLo2 w K
  let mp := mineLo &. rm
  let mq := oppLo &. rm
  let loLo := colRowK1Lo2 K loose w
  let ml := mq &. loLo
  let looseK := ml <<. 1
  let highs :=
    (mp <<. 1) |. (mp <<. 2) |. (mp <<. 3) |. (mp <<. 4) |.
    looseK |. (mq <<. 2) |. (mq <<. 3) |. (mq <<. 4)
  let v := (oppLo &. ((oppLo <<. 1) |. rows H 1 w)) |. looseK
  let n := oppLo |. highs
  both (Bool.not (hit 1 (oppLo |. looseK))) <|
  both (Bool.not (Band.through (H + 1) n v)) <|
  both (Bool.not (Band.through (H + 2) n v)) (Bool.not (Band.through H n v))

noncomputable def quietTop2AllCore (w K T mineLo oppLo oppTop : Nat) : Bool :=
  let H := T + 3
  let fa := projectRowK1_2 K T mineLo w |. projectRowK1_2 K T oppLo w
  let lowsTop := fa |. (fa <<. 1) |. (fa <<. 2)
  let v := oppTop &. ((oppTop <<. 1) |. (fa <<. 3))
  let n := oppTop |. lowsTop
  both (Bool.not (hit 1 (oppTop |. (fa <<. 2)))) <|
  both (Bool.not (Band.through (H + 1) n v)) <|
  both (Bool.not (Band.through (H + 2) n v)) (Bool.not (Band.through H n v))

noncomputable def quietTop2All (w K T mineLo oppLo oppTop : Nat) : Bool :=
  Bool.rec (quietTop2AllCore w K T mineLo oppLo oppTop) true (Nat.beq oppTop 0)

theorem quiet_band2_all_sound {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo oppTop loose : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
      b.Has p.other c (K + 2 * m + (r - 3)) → oppTop.testBit (bit (T + 3) c r) = true)
    (hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r →
      (r = K ∧ b.Has p.other c (K - 1) ∧ loose.testBit c = true) ∨
      (∃ s, r = s + 1 ∧ b.Has p c s))
    (hmid_odd_K : ∀ c, b.Has p.other c (K - 1) → loose.testBit c = false → ¬b.Has p.other c K)
    (hp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLo2All w K mineLo oppLo loose = true)
    (hqt : quietTop2All w K T mineLo oppLo oppTop = true) :
    ¬b.Four w (K + 2 * m + T) p.other := by
  let rm := rowMaskLo2 w K
  let mp := mineLo &&& rm
  let mq := oppLo &&& rm
  let loLo := colRowK1Lo2 K loose w
  let ml := mq &&& loLo
  let looseK := ml <<< 1
  let highs :=
    (mp <<< 1) ||| (mp <<< 2) ||| (mp <<< 3) ||| (mp <<< 4) |||
    looseK ||| (mq <<< 2) ||| (mq <<< 3) ||| (mq <<< 4)
  let unsupLo := (oppLo &&& ((oppLo <<< 1) ||| rows (K + 4) 1 w)) ||| looseK
  have hql' : hit 1 (oppLo ||| looseK) = false ∧ ∀ s : Slope, Band.through (s.step (K + 4))
      (oppLo ||| highs) unsupLo = false := by
    simp only [quietLo2All, both_iff, Bool.not_eq_true'] at hql
    exact ⟨hql.1, fun | .flat => hql.2.1 | .up => hql.2.2.1 | .down => hql.2.2.2⟩
  let fa := projectRowK1_2 K T mineLo w ||| projectRowK1_2 K T oppLo w
  let lowsTop := fa ||| (fa <<< 1) ||| (fa <<< 2)
  let unsupTop := oppTop &&& ((oppTop <<< 1) ||| (fa <<< 3))
  have hqt' : hit 1 (oppTop ||| (fa <<< 2)) = false ∧ ∀ s : Slope, Band.through (s.step (T + 3))
      (oppTop ||| lowsTop) unsupTop = false := by
    unfold quietTop2All at hqt
    cases h0 : Nat.beq oppTop 0 with
    | false =>
      rw [h0] at hqt
      simp only [quietTop2AllCore, both_iff, Bool.not_eq_true'] at hqt
      exact ⟨hqt.1, fun | .flat => hqt.2.1 | .up => hqt.2.2.1 | .down => hqt.2.2.2⟩
    | true =>
      have hop : oppTop = 0 := beq_iff.1 h0
      subst hop
      have hfamod : ∀ i, fa.testBit i = true → i % (T + 4) = 0 := by
        intro i hi
        dsimp only [fa] at hi
        rw [Nat.testBit_or, Bool.or_eq_true] at hi
        rcases hi with h1 | h2
        · exact projectRowK1_2_mod w i h1
        · exact projectRowK1_2_mod w i h2
      refine ⟨?_, fun s => ?_⟩
      · simpa using hit_1_shift2_row0_false hfamod
      · simpa [unsupTop] using through_zero_v (s.step (T + 3)) (0 ||| lowsTop)
  have hrowK1 : ∀ c r, K ≤ r → b.Has p.other c r → b.Has p c (K - 1) ∨ b.Has p.other c (K - 1) := by
    intro c r hr hh
    have hlen := has_lt hh
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c (K - 1) :=
      ⟨(b c)[K - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact .inl hq
    · exact .inr hq
  have hlooseK_bit : ∀ c, c < w → b.Has p.other c (K - 1) → loose.testBit c = true →
      looseK.testBit (bit (K + 4) c K) = true := by
    intro c hcw hqK hlc
    refine testBit_shiftLo (by omega) ?_
    simp only [ml, mq, rm, loLo, Nat.testBit_and, Bool.and_eq_true]
    exact ⟨⟨(hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩,
      (testBit_rowMaskLo2 (by omega) (by omega)).2 ⟨hcw, rfl⟩⟩,
      (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlc⟩⟩
  have hfa_bit : ∀ c r, K ≤ r → b.Has p.other c r → fa.testBit (bit (T + 3) c 0) = true := by
    intro c r hr hh
    have hcw := (hb.has hh).1
    simp only [fa, Nat.testBit_or, Bool.or_eq_true, testBit_projectRowK1_2 (Nat.zero_le _)]
    rcases hrowK1 c r hr hh with hpK | hqK
    · exact .inl ⟨hcw, trivial, (hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩⟩
    · exact .inr ⟨hcw, trivial, (hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩⟩
  have hhighs_bit : ∀ c r, K ≤ r → r ≤ K + 3 → b.Has p.other c r →
      highs.testBit (bit (K + 4) c r) = true := by
    intro c r hr1 hr2 hh
    have hcw := (hb.has hh).1
    have hrm := (testBit_rowMaskLo2 (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hcw, rfl⟩
    simp only [highs, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · have hmp : mp.testBit (bit (K + 4) c (K - 1)) = true := by
        simp only [mp, rm, Nat.testBit_and, Bool.and_eq_true]
        exact ⟨(hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩, hrm⟩
      have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
      rcases hcases with hr | hr | hr | hr
      · rw [hr]; left; left; left; left; left; left; left
        exact testBit_shiftLo (by omega) (by simpa [show K - 1 = K - 1 from rfl] using hmp)
      · rw [hr]; left; left; left; left; left; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 1 - 2 = K - 1 by omega] using hmp)
      · rw [hr]; left; left; left; left; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hmp)
      · rw [hr]; left; left; left; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 3 - 4 = K - 1 by omega] using hmp)
    · have hmq : mq.testBit (bit (K + 4) c (K - 1)) = true := by
        simp only [mq, rm, Nat.testBit_and, Bool.and_eq_true]
        exact ⟨(hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩, hrm⟩
      have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
      rcases hcases with hr | hr | hr | hr
      · rw [hr] at hh ⊢
        cases hlo : loose.testBit c with
        | false => exact absurd hh (hmid_odd_K c hqK hlo)
        | true =>
          left; left; left; right
          exact hlooseK_bit c hcw hqK hlo
      · rw [hr]; left; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 1 - 2 = K - 1 by omega] using hmq)
      · rw [hr]; left; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hmq)
      · rw [hr]; right
        exact testBit_shiftLo (by omega) (by simpa [show K + 3 - 4 = K - 1 by omega] using hmq)
  rw [four_iff_line hb]
  rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
  · by_cases hlow : r + 3 ≤ K
    · have hcell : ∀ j, j < 4 → (oppLo ||| looseK).testBit (bit (K + 4) x (r + j)) = true := by
        intro j hj
        have hhas := h4 j hj
        rw [Nat.testBit_or, Bool.or_eq_true]
        by_cases hlt : r + j < K
        · exact .inl ((hoppLo x (r + j) (by omega)).2 ⟨hlt, hhas⟩)
        · have heq : r + j = K := by omega
          rw [heq] at hhas ⊢
          rcases hmid_above x K (Nat.le_refl _) (by omega) hhas with ⟨_, hqK, hlo⟩ | ⟨s', hs', hps'⟩
          · exact .inr (hlooseK_bit x (hb.has hhas).1 hqK hlo)
          · have : j = 3 := by omega
            subst this
            have : s' = r + 2 := by omega
            subst this
            exact absurd (h4 2 (by omega)) (not_has_both hps')
      have hstep : ∀ j, bit (K + 4) x (r + j) = bit (K + 4) x r + j := fun j => by simp [bit]; omega
      have : hit 1 (oppLo ||| looseK) = true := hit_iff.2 ⟨bit (K + 4) x r,
        by simpa [hstep 0] using hcell 0 (by omega),
        by simpa [hstep 1] using hcell 1 (by omega),
        by simpa [hstep 2] using hcell 2 (by omega),
        by simpa [hstep 3] using hcell 3 (by omega)⟩
      rw [hql'.1] at this; simp at this
    · by_cases hmid3 : r + 3 < K + 2 * m
      · rcases hmid_above x (r + 3) (by omega) hmid3 (h4 3 (by omega)) with ⟨hK3, _, _⟩ | ⟨t, ht, hp2⟩
        · omega
        · have : t = r + 2 := by omega
          subst this; exact not_has_both hp2 (h4 2 (by omega))
      · by_cases hmid2 : r + 2 < K + 2 * m
        · rcases hmid_above x (r + 2) (by omega) hmid2 (h4 2 (by omega)) with ⟨hK2, _, _⟩ | ⟨t, ht, hp1⟩
          · omega
          · have : t = r + 1 := by omega
            subst this; exact not_has_both hp1 (h4 1 (by omega))
        · by_cases hmid1 : r + 1 < K + 2 * m
          · rcases hmid_above x (r + 1) (by omega) hmid1 (h4 1 (by omega)) with ⟨hK1, _, _⟩ | ⟨t, ht, hp0⟩
            · omega
            · have : t = r := by omega
              subst this; exact not_has_both hp0 (h4 0 (by omega))
          · have hrb : K + 2 * m - 1 ≤ r := by omega
            have hcell : ∀ j, j < 4 →
                (oppTop ||| (fa <<< 2)).testBit (bit (T + 3) x (r + j - (K + 2 * m - 3))) = true := by
              intro j hj
              have hhas := h4 j hj
              have hfx := hb.has hhas
              rw [Nat.testBit_or, Bool.or_eq_true]
              by_cases htop : K + 2 * m ≤ r + j
              · left
                refine hoppTop x (r + j - (K + 2 * m - 3)) (by omega) (by omega) ?_
                rwa [show K + 2 * m + (r + j - (K + 2 * m - 3) - 3) = r + j by omega]
              · right
                have hbit : r + j - (K + 2 * m - 3) = 2 := by omega
                rw [hbit]
                exact testBit_shiftTop (hfa_bit x (r + j) (by omega) hhas)
            have hstep : ∀ j, bit (T + 3) x (r + j - (K + 2 * m - 3)) =
                bit (T + 3) x (r - (K + 2 * m - 3)) + j := fun j => by simp [bit]; omega
            have : hit 1 (oppTop ||| (fa <<< 2)) = true := hit_iff.2
              ⟨bit (T + 3) x (r - (K + 2 * m - 3)),
               by simpa [hstep 0] using hcell 0 (by omega),
               by simpa [hstep 1] using hcell 1 (by omega),
               by simpa [hstep 2] using hcell 2 (by omega),
               by simpa [hstep 3] using hcell 3 (by omega)⟩
            rw [hqt'.1] at this; simp at this
  · by_cases hl : ∀ i, i < 4 → ∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t
    · obtain ⟨r', h'⟩ := line_below hl
      exact hp ((four_iff_line hb).2 (.inr ⟨s, x, r', h'⟩))
    · obtain ⟨i, hi, hno⟩ : ∃ i, i < 4 ∧ ¬∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t := by
        apply Classical.byContradiction
        intro H
        exact hl fun i hi => Classical.byContradiction fun h => H ⟨i, hi, h⟩
      by_cases hlow : s.row r i ≤ K
      · have hth := through_slope (H := K + 4) (c := x) (r := r)
          (n := oppLo ||| highs) (v := unsupLo) s
          (fun j hj => by
            have hle := s.row_le (r := r) hj hi
            have hhas := h4 j hj
            rw [Nat.testBit_or, Bool.or_eq_true]
            by_cases hjk : s.row r j < K
            · exact .inl ((hoppLo _ _ (by omega)).2 ⟨hjk, hhas⟩)
            · exact .inr (hhighs_bit (x + j) (s.row r j) (by omega) (by omega) hhas))
          ⟨i, hi, by
            simp only [unsupLo, Nat.testBit_or, Bool.or_eq_true]
            by_cases hik : s.row r i < K
            · left
              rw [Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true,
                testBit_rows (by omega) (by omega), hoppLo _ _ (by omega)]
              refine ⟨⟨hik, h4 i hi⟩, ?_⟩
              cases hr0 : s.row r i with
              | zero => exact .inr ⟨(hb.has (h4 i hi)).1, by omega⟩
              | succ s' =>
                left
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq, bit_up, Nat.add_sub_cancel,
                  hoppLo _ _ (by omega)]
                refine ⟨by omega, by omega, ?_⟩
                have hlen := has_lt (h4 i hi)
                obtain ⟨q, hq⟩ : ∃ q, b.Has q (x + i) s' :=
                  ⟨(b (x + i))[s']'(by omega), List.getElem?_eq_getElem (by omega)⟩
                rcases player_eq_or_eq_other p q with rfl | rfl
                · exact absurd ⟨s', hr0, hq⟩ hno
                · exact hq
            · right
              have heq : s.row r i = K := by omega
              rw [heq]
              have hhas := h4 i hi
              rw [heq] at hhas
              rcases hmid_above (x + i) K (Nat.le_refl _) (by omega) hhas with ⟨_, hqK, hlo⟩ | ⟨s', hs', hps'⟩
              · exact hlooseK_bit (x + i) (hb.has hhas).1 hqK hlo
              · exact absurd ⟨s', by omega, hps'⟩ hno⟩
        rw [hql'.2 s] at hth; simp at hth
      · have htop_i : K + 2 * m ≤ s.row r i := by
          apply Classical.byContradiction
          intro hlt
          rcases hmid_above (x + i) (s.row r i) (by omega) (by omega) (h4 i hi) with ⟨hK_i, _, _⟩ | hsup
          · omega
          · exact hno hsup
        have hbase_le : K + 2 * m - 3 ≤ r := by
          have h0 := s.row_ge (r := r) (show 0 < 4 by omega) hi
          have h3 := s.row_ge (r := r) (show 3 < 4 by omega) hi
          cases s <;> simp [Slope.row] at htop_i h0 h3 ⊢ <;> omega
        let r0 := r - (K + 2 * m - 3)
        have hrow_shift : ∀ j, j < 4 → s.row r0 j = s.row r j - (K + 2 * m - 3) := by
          intro j hj
          cases s <;> simp [Slope.row, r0] <;> omega
        have hth := through_slope (H := T + 3) (c := x) (r := r0)
          (n := oppTop ||| lowsTop) (v := unsupTop) s
          (fun j hj => by
            have hhas := h4 j hj
            have hfx := hb.has hhas
            have hge := s.row_ge (r := r) hj hi
            rw [hrow_shift j hj, Nat.testBit_or, Bool.or_eq_true]
            by_cases htop_j : K + 2 * m ≤ s.row r j
            · left
              refine hoppTop (x + j) (s.row r j - (K + 2 * m - 3)) (by omega) (by omega) ?_
              rwa [show K + 2 * m + (s.row r j - (K + 2 * m - 3) - 3) = s.row r j by omega]
            · right
              simp only [lowsTop, Nat.testBit_or, Bool.or_eq_true]
              have hbit012 : s.row r j - (K + 2 * m - 3) = 0 ∨
                  s.row r j - (K + 2 * m - 3) = 1 ∨
                  s.row r j - (K + 2 * m - 3) = 2 := by omega
              rcases hbit012 with hb0 | hb1 | hb2
              · rw [hb0]; left; left
                exact hfa_bit (x + j) (s.row r j) (by omega) hhas
              · rw [hb1]; left; right
                exact testBit_shiftTop (hfa_bit (x + j) (s.row r j) (by omega) hhas)
              · rw [hb2]; right
                exact testBit_shiftTop (hfa_bit (x + j) (s.row r j) (by omega) hhas))
          ⟨i, hi, by
            rw [hrow_shift i hi]
            have hhas := h4 i hi
            have hfx := hb.has hhas
            simp only [unsupTop, Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true]
            refine ⟨hoppTop _ _ (by omega) (by omega) (by
              rwa [show K + 2 * m + (s.row r i - (K + 2 * m - 3) - 3) = s.row r i by omega]), ?_⟩
            have hlen := has_lt hhas
            obtain ⟨q, hq⟩ : ∃ q, b.Has q (x + i) (s.row r i - 1) :=
              ⟨(b (x + i))[s.row r i - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
            have hq_other : b.Has p.other (x + i) (s.row r i - 1) := by
              rcases player_eq_or_eq_other p q with rfl | rfl
              · exact absurd ⟨s.row r i - 1, by omega, hq⟩ hno
              · exact hq
            by_cases hgt : K + 2 * m < s.row r i
            · left
              rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
              refine ⟨by simp [bit]; omega, ?_⟩
              rw [show bit (T + 3) (x + i) (s.row r i - (K + 2 * m - 3)) - 1 =
                    bit (T + 3) (x + i) (s.row r i - (K + 2 * m - 3) - 1) by simp [bit]; omega]
              refine hoppTop _ _ (by omega) (by omega) ?_
              rwa [show K + 2 * m + (s.row r i - (K + 2 * m - 3) - 1 - 3) = s.row r i - 1 by omega]
            · right
              have hbit3 : s.row r i - (K + 2 * m - 3) = 3 := by omega
              rw [hbit3]
              exact testBit_shiftTop (hfa_bit (x + i) (s.row r i - 1) (by omega) hq_other)⟩
        rw [hqt'.2 s] at hth; simp at hth

/-! ## BandV2 Automaton Types & Kernel Checker -/

inductive ColBand2 where
  | low (r : Nat)
  | midLoose
  | midEven
  | midEvenShifted
  | midOdd
  | midUsed
  | top (t : Nat)
  deriving DecidableEq, Repr

inductive BandLeaf2 where
  | branch
  | pSureWin
  | topQuietAll
  | baseInverse (pairs : List (Nat × Nat))
  deriving DecidableEq, Repr

inductive BandReply2 where
  | winLow (d : Nat)
  | winTop (d : Nat)
  | winMidLoose (d : Nat)
  | winMidEven (d : Nat)
  | winMidOdd (d : Nat)
  | winPSure
  | playLow (d : Nat) (next : Nat)
  | playTop (d : Nat) (next : Nat)
  | playMidLoose (d : Nat) (next : Nat)
  | playMidEven (d : Nat) (next : Nat)
  | playMidOdd (d : Nat) (nextStay : Nat) (nextExit : Nat)
  | enterMidOdd (next : Nat)
  | midLooseStep (next : Nat)
  | midEvenStep (nextTop0 : Nat)
  | drawEnd
  deriving DecidableEq, Repr

structure BandState2 where
  mineLo  : Nat
  oppLo   : Nat
  mineTop : Nat
  oppTop  : Nat
  shifted : Nat
  loose   : Nat
  cols    : Array ColBand2
  leaf    : BandLeaf2 := .branch
  replies : List (Nat × BandReply2) := []
  deriving DecidableEq, Repr

inductive BandTree2 where
  | empty
  | leaf (st : BandState2)
  | node (l r : BandTree2)
  deriving DecidableEq, Repr

def BandTree2.lookup : Nat → BandTree2 → Nat → Option BandState2
  | 0, .leaf st, _ => some st
  | d + 1, .node l r, idx =>
    if idx.testBit d then BandTree2.lookup d r idx else BandTree2.lookup d l idx
  | _, _, _ => none

structure BandTable2 where
  depth : Nat
  tree  : BandTree2
  deriving DecidableEq, Repr

def BandTable2.get? (tbl : BandTable2) (j : Nat) : Option BandState2 :=
  BandTree2.lookup tbl.depth tbl.tree j

def lookupReply2 (c : Nat) : List (Nat × BandReply2) → Option BandReply2
  | [] => none
  | (c', r) :: rest => if c == c' then some r else lookupReply2 c rest

noncomputable def allTopFull2Aux (T : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      both (cols[c] == .top T) (allTopFull2Aux T cols c)
    else false

noncomputable def allTopFull2 (T : Nat) (cols : Array ColBand2) : Bool :=
  allTopFull2Aux T cols cols.size

noncomputable def hasPlayable2Aux (T : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => false
  | c + 1 =>
    if hc : c < cols.size then
      Bool.or (cols[c] != .top T) (hasPlayable2Aux T cols c)
    else false

noncomputable def hasPlayable2 (T : Nat) (cols : Array ColBand2) : Bool :=
  hasPlayable2Aux T cols cols.size

def colBand2Eq : ColBand2 → ColBand2 → Bool
  | .low a, .low b => Nat.beq a b
  | .midLoose, .midLoose => true
  | .midEven, .midEven => true
  | .midEvenShifted, .midEvenShifted => true
  | .midOdd, .midOdd => true
  | .midUsed, .midUsed => true
  | .top a, .top b => Nat.beq a b
  | _, _ => false

theorem colBand2Eq_iff {a b : ColBand2} : colBand2Eq a b = true ↔ a = b := by
  cases a <;> cases b <;> simp [colBand2Eq]

noncomputable def eqColsList2 : List ColBand2 → List ColBand2 → Bool
  | [], [] => true
  | x :: xs, y :: ys => both (colBand2Eq x y) (eqColsList2 xs ys)
  | _, _ => false

theorem eqColsList2_iff : ∀ a b : List ColBand2, eqColsList2 a b = true ↔ a = b
  | [], [] => by simp [eqColsList2]
  | [], _ :: _ => by simp [eqColsList2]
  | _ :: _, [] => by simp [eqColsList2]
  | x :: xs, y :: ys => by
    simp only [eqColsList2, both_iff, colBand2Eq_iff, eqColsList2_iff xs ys, List.cons.injEq]

noncomputable def eqCols2 (a b : Array ColBand2) : Bool :=
  eqColsList2 a.toList b.toList

theorem eqCols2_iff {a b : Array ColBand2} : eqCols2 a b = true ↔ a = b := by
  rw [eqCols2, eqColsList2_iff]
  exact ⟨fun h => Array.ext' h, fun h => congrArg Array.toList h⟩

noncomputable def mirrorMask0 (h w x : Nat) : Nat :=
  Bool.rec (mirrorMask h w x) 0 (Nat.beq x 0)

private theorem mirrorOnto_zero (h : Nat) : ∀ w, mirrorOnto h w 0 0 = 0
  | 0 => rfl
  | w + 1 => by
    change mirrorOnto h w (0 >>. Nat.add h 1) ((0 <<. Nat.add h 1) |. Nat.mod 0 (Nat.pow 2 (Nat.add h 1))) = 0
    have hm : Nat.mod 0 (Nat.pow 2 (Nat.add h 1)) = 0 := Nat.zero_mod _
    rw [shr_eq, shl_eq, lor_eq, hm, Nat.zero_shiftRight, Nat.zero_shiftLeft, Nat.or_zero]
    exact mirrorOnto_zero h w

theorem mirrorMask0_eq (h w x : Nat) : mirrorMask0 h w x = mirrorMask h w x := by
  unfold mirrorMask0
  cases h0 : Nat.beq x 0 with
  | false => rfl
  | true =>
    have hx := beq_iff.1 h0; subst hx
    unfold mirrorMask; exact (mirrorOnto_zero h w).symm

noncomputable def mirrorColMaskAux (w mask : Nat) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := mirrorColMaskAux w mask c
    Bool.rec acc (acc |. 2 ^ (w - 1 - c)) (Nat.testBit mask c)

noncomputable def mirrorColMask (w mask n : Nat) : Nat :=
  Bool.rec (mirrorColMaskAux w mask n) 0 (Nat.beq mask 0)

private theorem mirrorColMaskAux_zero (w : Nat) : ∀ n, mirrorColMaskAux w 0 n = 0
  | 0 => rfl
  | n + 1 => by simp [mirrorColMaskAux, mirrorColMaskAux_zero w n]

theorem mirrorColMask_eq_aux (w mask n : Nat) :
    mirrorColMask w mask n = mirrorColMaskAux w mask n := by
  unfold mirrorColMask
  cases h : Nat.beq mask 0 with
  | false => rfl
  | true => have h0 := beq_iff.1 h; subst h0; exact (mirrorColMaskAux_zero w n).symm

noncomputable def eqColsRev2 (w : Nat) (a b : Array ColBand2) : Bool :=
  both (Nat.beq a.size w) <|
  both (Nat.beq b.size w)
    (eqColsList2 a.toList b.toList.reverse)

noncomputable def checkStateMatch2 (tbl : BandTable2) (j : Nat)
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

noncomputable def checkStateMatchOrMirror2 (w K T : Nat) (tbl : BandTable2) (j : Nat)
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

/-- Collect bits of all columns currently in `.midLoose` via direct `List` pattern matching. -/
def looseColsMaskList : List ColBand2 → Nat → Nat
  | [], _ => 0
  | .midLoose :: rest, c => looseColsMaskList rest (c + 1) |. 2 ^ c
  | _ :: rest, c => looseColsMaskList rest (c + 1)

def looseColsMask (cols : Array ColBand2) (_w : Nat) : Nat :=
  looseColsMaskList cols.toList 0

/-- Clear bit `d` in a column mask without needing bitwise NOT (`x ^ (x & 2^d)`). -/
def clearBit (mask d : Nat) : Nat :=
  mask ^. (mask &. 2 ^ d)

/-! ## Guaranteed Defender Middle-Disc Projection (`pSure2`) -/

def pSureLo2 (K mineLo oppLo shifted loose : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => mineLo
  | c + 1 =>
    let acc := pSureLo2 K mineLo oppLo shifted loose cols c
    if hc : c < cols.size then
      let hasPK1 := mineLo.testBit (bit (K + 4) c (K - 1))
      let hasQK1 := oppLo.testBit (bit (K + 4) c (K - 1))
      let isSh := shifted.testBit c
      let isLo := loose.testBit c
      match cols[c] with
      | .midOdd =>
        if hasQK1 && !isLo then acc |. 2 ^ bit (K + 4) c K else acc
      | .midUsed =>
        if hasQK1 && !isLo then acc |. 2 ^ bit (K + 4) c K
        else if hasQK1 && isLo then acc |. 2 ^ bit (K + 4) c (K + 1)
        else acc
      | .top _ =>
        if hasQK1 && !isLo then
          let a1 := acc |. 2 ^ bit (K + 4) c K
          if !isSh then a1 |. 2 ^ bit (K + 4) c (K + 2) else a1
        else if (hasPK1 && !isSh) || (hasQK1 && isLo) then
          acc |. 2 ^ bit (K + 4) c (K + 1) |. 2 ^ bit (K + 4) c (K + 3)
        else acc
      | _ => acc
    else acc

def pSureTop2 (K T mineLo oppLo mineTop shifted loose : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => mineTop
  | c + 1 =>
    let acc := pSureTop2 K T mineLo oppLo mineTop shifted loose cols c
    if hc : c < cols.size then
      let hasPK1 := mineLo.testBit (bit (K + 4) c (K - 1))
      let hasQK1 := oppLo.testBit (bit (K + 4) c (K - 1))
      let isSh := shifted.testBit c
      let isLo := loose.testBit c
      match cols[c] with
      | .top _ =>
        if hasQK1 && !isLo && !isSh then
          acc |. 2 ^ bit (T + 3) c 1
        else if (hasPK1 && !isSh) || (hasQK1 && isLo) then
          acc |. 2 ^ bit (T + 3) c 0 |. 2 ^ bit (T + 3) c 2
        else acc
      | _ => acc
    else acc

def pSureEvenCols2 (K oppLo shifted loose : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := pSureEvenCols2 K oppLo shifted loose cols c
    if hc : c < cols.size then
      match cols[c] with
      | .top _ =>
        if oppLo.testBit (bit (K + 4) c (K - 1)) && !loose.testBit c && !shifted.testBit c then
          acc |. 2 ^ c
        else acc
      | _ => acc
    else acc

def pSureOddCols2 (K mineLo oppLo shifted loose : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := pSureOddCols2 K mineLo oppLo shifted loose cols c
    if hc : c < cols.size then
      match cols[c] with
      | .top _ =>
        if (mineLo.testBit (bit (K + 4) c (K - 1)) && !shifted.testBit c) ||
           (oppLo.testBit (bit (K + 4) c (K - 1)) && loose.testBit c) then
          acc |. 2 ^ c
        else acc
      | _ => acc
    else acc

noncomputable def checkPSureWin2 (w K T mineLo oppLo mineTop shifted loose : Nat)
    (cols : Array ColBand2) : Bool :=
  let plo := pSureLo2 K mineLo oppLo shifted loose cols w
  let ptop := pSureTop2 K T mineLo oppLo mineTop shifted loose cols w
  Bool.or (four (K + 4) plo) (four (T + 3) ptop)

/-! ## `TopQuietAll2` Leaf Checker -/

def topAllFill2 (T : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := topAllFill2 T cols c
    if hc : c < cols.size then
      match cols[c] with
      | .midEven | .midEvenShifted | .midOdd | .midUsed => acc |. colAllBits T c T 0
      | .top t => acc |. colAllBits T c T t
      | _ => acc
    else acc

noncomputable def colsAllPastLo2 (T : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := match cols[c] with
        | .midEven | .midEvenShifted | .midOdd | .midUsed => true
        | .top t => Nat.ble t T
        | .low _ | .midLoose => false
      both (colsAllPastLo2 T cols c) ok
    else false

noncomputable def checkTopQuietAll2 (w K T : Nat) (st : BandState2) : Bool :=
  both (colsAllPastLo2 T st.cols w) <|
  both (quietLo2All w K st.mineLo st.oppLo st.loose)
    (quietTop2All w K T st.mineLo st.oppLo (st.oppTop |. topAllFill2 T st.cols w))

/-! ## Unified `TopClaimEven2` + `BandBaseInverse2` Leaf Checker (`pairs = []` ⇒ `TopClaimEven2`) -/

def colLoStepBits (K c : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, r =>
    if r < K then (2 ^ bit (K + 4) c r) |. colLoStepBits K c fuel (r + 2)
    else 0

def isOddBandCol (K T loose c : Nat) (cb : ColBand2) : Bool :=
  match cb with
  | .low r => r < K && ((K - r) % 2 == 1)
  | .midOdd | .midEvenShifted => !loose.testBit c
  | .top tt => tt < T && ((T - tt) % 2 == 1)
  | _ => false

def isEvenBandCol (K T : Nat) (cb : ColBand2) : Bool :=
  match cb with
  | .low r => r < K && ((K - r) % 2 == 0)
  | .midLoose | .midEven | .midUsed => true
  | .top tt => tt ≤ T && ((T - tt) % 2 == 0)
  | _ => false

def checkPairsAux (w K T loose : Nat) (cols : Array ColBand2) (used : Nat) :
    List (Nat × Nat) → Option Nat
  | [] => some used
  | (a, b) :: rest =>
    if ha : a < w then
      if hb : b < w then
        if a != b && !used.testBit a && !used.testBit b then
          if ha' : a < cols.size then
            if hb' : b < cols.size then
              if isOddBandCol K T loose a cols[a] && isOddBandCol K T loose b cols[b] then
                checkPairsAux w K T loose cols (used |. 2 ^ a |. 2 ^ b) rest
              else none
            else none
          else none
        else none
      else none
    else none

noncomputable def colsUnpairedEven (K T pairMask : Nat) (cols : Array ColBand2) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := if pairMask.testBit c then true else isEvenBandCol K T cols[c]
      both (colsUnpairedEven K T pairMask cols c) ok
    else false

def biMineLoFill (K : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := biMineLoFill K cols c
    if hc : c < cols.size then
      match cols[c] with
      | .low r =>
        if (K - r) % 2 == 0 then acc |. colLoStepBits K c K (r + 1)
        else if r + 1 < K then acc |. colLoStepBits K c K (r + 2)
        else acc
      | _ => acc
    else acc

def biOppLoFill (K : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := biOppLoFill K cols c
    if hc : c < cols.size then
      match cols[c] with
      | .low r =>
        if (K - r) % 2 == 0 then acc |. colLoStepBits K c K r
        else if r + 1 < K then
          acc |. 2 ^ bit (K + 4) c r |. colLoStepBits K c K (r + 1)
        else
          acc |. 2 ^ bit (K + 4) c r
      | _ => acc
    else acc

def biOppTopFill (T : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := biOppTopFill T cols c
    if hc : c < cols.size then
      match cols[c] with
      | .low _ | .midLoose | .midEven | .midUsed | .midOdd | .midEvenShifted =>
        acc |. colEvenBits T c T 0
      | .top tt =>
        if (T - tt) % 2 == 0 then acc |. colEvenBits T c T tt
        else acc |. 2 ^ bit (T + 3) c (3 + tt) |. colEvenBits T c T (tt + 1)
    else acc

def biShiftedFill (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := biShiftedFill cols c
    if hc : c < cols.size then
      match cols[c] with
      | .midOdd | .midEvenShifted => acc |. 2 ^ c
      | _ => acc
    else acc

def biLooseFill (K : Nat) (cols : Array ColBand2) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := biLooseFill K cols c
    if hc : c < cols.size then
      match cols[c] with
      | .midLoose => acc |. 2 ^ c
      | .low r => if r + 1 == K then acc |. 2 ^ c else acc
      | _ => acc
    else acc

def oddLoTriggerBit? (K c : Nat) (cols : Array ColBand2) : Option Nat :=
  if hc : c < cols.size then
    match cols[c] with
    | .low r => if r < K && (K - r) % 2 == 1 then some (bit (K + 4) c r) else none
    | _ => none
  else none

def oddTopTriggerBit? (T c : Nat) (cols : Array ColBand2) : Option Nat :=
  if hc : c < cols.size then
    match cols[c] with
    | .midOdd | .midEvenShifted => some (bit (T + 3) c 2)
    | .top tt => if tt < T && (T - tt) % 2 == 1 then some (bit (T + 3) c (3 + tt)) else none
    | _ => none
  else none

def killedLoMask (K d : Nat) (cols : Array ColBand2) : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: rest =>
    let acc := killedLoMask K d cols rest
    match oddLoTriggerBit? K a cols, oddLoTriggerBit? K b cols with
    | some ba, some bb => acc |. (linesAt d (2 ^ ba) &. linesAt d (2 ^ bb))
    | _, _ => acc

def killedTopMask (T d : Nat) (cols : Array ColBand2) : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: rest =>
    let acc := killedTopMask T d cols rest
    match oddTopTriggerBit? T a cols, oddTopTriggerBit? T b cols with
    | some ba, some bb => acc |. (linesAt d (2 ^ ba) &. linesAt d (2 ^ bb))
    | _, _ => acc

/-- Check that every surviving line in `linesIn d n &. linesAt d v` is killed by `killed` (`(L & K) == L`). -/
noncomputable def linesSubsetKilled (d n v killed : Nat) : Bool :=
  let lines := linesIn d n &. linesAt d v
  Nat.beq (lines &. killed) lines

noncomputable def quietLo2Killed (w K mineLo oppLo shifted loose : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat)) : Bool :=
  let H := K + 4
  let rm := rowMaskLo2 w K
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
  both (Bool.not (hit 1 (oppLo |. looseK))) <|
  both (linesSubsetKilled (H + 1) n v (killedLoMask K (H + 1) cols pairs)) <|
  both (linesSubsetKilled (H + 2) n v (killedLoMask K (H + 2) cols pairs))
       (linesSubsetKilled H n v (killedLoMask K H cols pairs))

noncomputable def quietTop2KilledCore (w K T mineLo oppLo oppTop shifted loose : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat)) : Bool :=
  let H := T + 3
  let fp := projectRowK1_2 K T mineLo w
  let fq := projectRowK1_2 K T oppLo w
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
  both (Bool.not (hit 1 (oppTop |. (fOddTop <<. 2)))) <|
  both (linesSubsetKilled (H + 1) n v (killedTopMask T (H + 1) cols pairs)) <|
  both (linesSubsetKilled (H + 2) n v (killedTopMask T (H + 2) cols pairs))
       (linesSubsetKilled H n v (killedTopMask T H cols pairs))

noncomputable def quietTop2Killed (w K T mineLo oppLo oppTop shifted loose : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat)) : Bool :=
  Bool.rec (quietTop2KilledCore w K T mineLo oppLo oppTop shifted loose cols pairs)
    true (Nat.beq oppTop 0)

noncomputable def checkBaseInverse2 (w K T : Nat) (st : BandState2) (pairs : List (Nat × Nat)) : Bool :=
  both (Nat.beq (Nat.mod T 2) 0) <|
  match checkPairsAux w K T st.loose st.cols 0 pairs with
  | none => false
  | some pmask =>
    let mineLoAll := st.mineLo |. biMineLoFill K st.cols w
    let oppLoAll := st.oppLo |. biOppLoFill K st.cols w
    let oppTopAll := st.oppTop |. biOppTopFill T st.cols w
    let shiftedAll := st.shifted |. biShiftedFill st.cols w
    let looseAll := st.loose |. biLooseFill K st.cols w
    both (colsUnpairedEven K T pmask st.cols w) <|
    both (quietLo2Killed w K mineLoAll oppLoAll shiftedAll looseAll st.cols pairs)
         (quietTop2Killed w K T mineLoAll oppLoAll oppTopAll shiftedAll looseAll st.cols pairs)

/-! ## BandV2 State & Table Kernel Checkers -/

noncomputable def checkReplyAfter2 (w K T : Nat) (win : Bool) (tbl : BandTable2)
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
          checkStateMatchOrMirror2 w K T tbl j mineLo' oppLo mineTop oppTop shifted allLoose (cols.set d cb')
        else false
      | _ => false
    else false
  | .playTop d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          let mineTop' := mineTop |. 2 ^ bit (T + 3) d (3 + t)
          checkStateMatchOrMirror2 w K T tbl j mineLo oppLo mineTop' oppTop shifted allLoose (cols.set d (.top (t + 1)))
        else false
      | _ => false
    else false
  | .playMidLoose d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midLoose =>
        let loose' := clearBit allLoose d
        checkStateMatchOrMirror2 w K T tbl j mineLo oppLo mineTop oppTop shifted loose' (cols.set d .midOdd)
      | _ => false
    else false
  | .playMidEven d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .midEven =>
        let shifted' := shifted |. 2 ^ d
        checkStateMatchOrMirror2 w K T tbl j mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midEvenShifted)
      | _ => false
    else false
  | .playMidOdd d jStay jExit =>
    if hd : d < cols.size then
      match cols[d] with
      | .midOdd | .midEvenShifted =>
        let shifted' := shifted |. 2 ^ d
        both (checkStateMatchOrMirror2 w K T tbl jStay mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d .midUsed))
             (checkStateMatchOrMirror2 w K T tbl jExit mineLo oppLo mineTop oppTop shifted' allLoose (cols.set d (.top 0)))
      | _ => false
    else false
  | .drawEnd => both (Bool.not win) (allTopFull2 T cols)
  | _ => false

noncomputable def checkColMove2 (w K T : Nat) (win : Bool) (tbl : BandTable2)
    (st : BandState2) (c : Nat) : Bool :=
  if hc : c < st.cols.size then
    match st.cols[c] with
    | .top t =>
      if t < T then
        match lookupReply2 c st.replies with
        | none => false
        | some rep =>
          let oppTop' := st.oppTop |. 2 ^ bit (T + 3) c (3 + t)
          both (quietTop2 w K T st.mineLo st.oppLo oppTop' st.shifted st.loose)
            (checkReplyAfter2 w K T win tbl st.mineLo st.oppLo st.mineTop oppTop' st.shifted st.loose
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
            (checkReplyAfter2 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c (.low (r + 1))) rep)
      else if r + 1 == K then
        match lookupReply2 c st.replies with
        | none => false
        | some (.enterMidOdd j) =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkStateMatchOrMirror2 w K T tbl j st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midOdd))
        | some rep =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 4) c r
          both (quietLo2 w K st.mineLo oppLo' st.shifted st.loose) <|
          both (quietTop2 w K T st.mineLo oppLo' st.oppTop st.shifted st.loose)
            (checkReplyAfter2 w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop st.shifted st.loose
              (st.cols.set c .midLoose) rep)
      else false
    | .midLoose =>
      match lookupReply2 c st.replies with
      | some (.midLooseStep j) =>
        checkStateMatchOrMirror2 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c .midUsed)
      | _ => false
    | .midEven | .midUsed =>
      match lookupReply2 c st.replies with
      | some (.midEvenStep j) =>
        checkStateMatchOrMirror2 w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0))
      | _ => false
    | .midOdd | .midEvenShifted =>
      match lookupReply2 c st.replies with
      | none => false
      | some rep =>
        checkReplyAfter2 w K T win tbl st.mineLo st.oppLo st.mineTop st.oppTop st.shifted st.loose
          (st.cols.set c (.top 0)) rep
  else false

noncomputable def checkAllCols2 (w K T : Nat) (win : Bool) (tbl : BandTable2)
    (st : BandState2) : Nat → Bool
  | 0 => true
  | c + 1 => both (checkAllCols2 w K T win tbl st c) (checkColMove2 w K T win tbl st c)

noncomputable def checkBandState2 (w K T : Nat) (win : Bool) (tbl : BandTable2) (st : BandState2) : Bool :=
  both (Nat.beq st.cols.size w) <|
  both (quietLo2 w K st.mineLo st.oppLo st.shifted st.loose) <|
  both (quietTop2 w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose) <|
  match st.leaf with
  | .pSureWin => checkPSureWin2 w K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols
  | .topQuietAll => both (Bool.not win) (checkTopQuietAll2 w K T st)
  | .baseInverse pairs => both (Bool.not win) (checkBaseInverse2 w K T st pairs)
  | .branch =>
    both (pick win (hasPlayable2 T st.cols) true)
      (checkAllCols2 w K T win tbl st w)

noncomputable def checkBandTree2 (w K T : Nat) (win : Bool) (tbl : BandTable2) : BandTree2 → Bool
  | .empty => true
  | .leaf st => checkBandState2 w K T win tbl st
  | .node l r => both (checkBandTree2 w K T win tbl l) (checkBandTree2 w K T win tbl r)

theorem checkBandTree2_node {w K T : Nat} {win : Bool} {tbl : BandTable2} {l r : BandTree2}
    (hl : checkBandTree2 w K T win tbl l = true)
    (hr : checkBandTree2 w K T win tbl r = true) :
    checkBandTree2 w K T win tbl (.node l r) = true := by
  simp only [checkBandTree2, both_iff]
  exact ⟨hl, hr⟩

noncomputable def checkBandTable2 (w K T : Nat) (win : Bool) (tbl : BandTable2) : Bool :=
  checkBandTree2 w K T win tbl tbl.tree

def initCols2 (w : Nat) : Array ColBand2 := Array.replicate w (.low 0)

noncomputable def checkBandSecond2 (w K T : Nat) (win : Bool) (tbl : BandTable2) : Bool :=
  both (checkBandTable2 w K T win tbl)
    (checkStateMatch2 tbl 0 0 0 0 0 0 0 (initCols2 w))

noncomputable def checkBandFirst2 (w K T : Nat) (win : Bool) (c : Nat) (tbl : BandTable2) : Bool :=
  if hc : c < w then
    let cols0 := (initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)
    both (checkBandTable2 w K T win tbl)
      (checkStateMatch2 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0 cols0)
  else false

theorem checkBandSecond2_intro {w K T : Nat} {win : Bool} {tbl : BandTable2}
    (htbl : checkBandTree2 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch2 tbl 0 0 0 0 0 0 0 (initCols2 w) = true) :
    checkBandSecond2 w K T win tbl = true := by
  rw [checkBandSecond2, both_iff]
  exact ⟨htbl, hinit⟩

theorem checkBandFirst2_intro {w K T c : Nat} {win : Bool} {tbl : BandTable2}
    (hc : c < w)
    (htbl : checkBandTree2 w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch2 tbl 0 (2 ^ bit (K + 4) c 0) 0 0 0 0 0
      ((initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)) = true) :
    checkBandFirst2 w K T win c tbl = true := by
  rw [checkBandFirst2, dite_eq_left hc, both_iff]
  exact ⟨htbl, hinit⟩

end LeanC4PL.BandV2
