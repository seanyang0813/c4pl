import LeanC4PL.Bits
import LeanC4PL.SoundnessSym

/-!
# LeanC4PL.Band — Formally Verified Two-Ended Symbolic Infinite-Height Calculus

Certifies Connect Four strategies simultaneously for ALL board heights
`H(m) = K + 2 * m + T` (`m ≥ 2`), with:
  - `K ≥ 2` exact bottom rows (`0 .. K - 1`),
  - `2 * m ≥ 4` symbolic middle rows (`K .. K + 2 * m - 1`) governed by exact
    vertical answer-on-top / row-wall invariants, and
  - `T ≥ 0` exact top rows (`K + 2 * m .. K + 2 * m + T - 1`).

Soundness is proved ONCE directly against the unchanged TCB `Connect4/Rules.lean`
with zero `sorry`, zero `native_decide`, and standard axioms only.
-/

namespace LeanC4PL.Band

open Connect4 LeanC4PL

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## Non-vertical line geometry & `through` bitboard predicate -/

inductive Slope where
  | flat
  | up
  | down

def Slope.step (H : Nat) : Slope → Nat
  | .flat => H + 1
  | .up   => H + 2
  | .down => H

def Slope.row (r i : Nat) : Slope → Nat
  | .flat => r
  | .up   => r + i
  | .down => r + 3 - i

theorem Slope.row_le {r i j : Nat} (s : Slope) (hi : i < 4) (hj : j < 4) :
    s.row r i ≤ s.row r j + 3 := by
  cases s <;> simp [Slope.row] <;> omega

theorem Slope.row_ge {r i j : Nat} (s : Slope) (hi : i < 4) (hj : j < 4) :
    s.row r j ≤ s.row r i + 3 :=
  s.row_le hj hi

theorem four_iff_line {w h : Nat} {b : Board} {p : Player} (hb : Fits w h b) :
    b.Four w h p ↔
      (∃ x r, ∀ i, i < 4 → b.Has p x (r + i)) ∨
      (∃ s : Slope, ∃ x r, ∀ i, i < 4 → b.Has p (x + i) (s.row r i)) := by
  constructor
  · rintro ⟨c, _, r, _, h4 | h4 | h4 | h4⟩
    · exact .inr ⟨.flat, c, r, h4⟩
    · exact .inl ⟨c, r, h4⟩
    · exact .inr ⟨.up, c, r, h4⟩
    · exact .inr ⟨.down, c, r, h4⟩
  · rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
    · have f0 := hb.has (h4 0 (by omega))
      exact ⟨x, f0.1, r, f0.2, .inr (.inl h4)⟩
    · cases s with
      | flat =>
        have f0 := hb.has (h4 0 (by omega))
        exact ⟨x, f0.1, r, f0.2, .inl h4⟩
      | up =>
        have f0 := hb.has (h4 0 (by omega))
        exact ⟨x, f0.1, r, f0.2, .inr (.inr (.inl h4))⟩
      | down =>
        have f0 := hb.has (h4 0 (by omega))
        have f3 := hb.has (h4 3 (by omega))
        exact ⟨x, f0.1, r, f3.2, .inr (.inr (.inr h4))⟩

theorem line_below {b : Board} {p : Player} {s : Slope} {x r : Nat}
    (hl : ∀ i, i < 4 → ∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t) :
    ∃ r', ∀ i, i < 4 → b.Has p (x + i) (s.row r' i) := by
  cases s with
  | flat =>
    obtain ⟨t, ht, _⟩ := hl 0 (by omega)
    refine ⟨t, fun i hi => ?_⟩
    obtain ⟨t', ht', hh⟩ := hl i hi
    have : t' = t := by simp [Slope.row] at ht ht'; omega
    rwa [Slope.row, ← this]
  | up =>
    obtain ⟨t, ht, _⟩ := hl 0 (by omega)
    refine ⟨t, fun i hi => ?_⟩
    obtain ⟨t', ht', hh⟩ := hl i hi
    have : t' = t + i := by simp [Slope.row] at ht ht'; omega
    rwa [Slope.row, ← this]
  | down =>
    obtain ⟨t, ht, _⟩ := hl 3 (by omega)
    refine ⟨t, fun i hi => ?_⟩
    obtain ⟨t', ht', hh⟩ := hl i hi
    have : t' = t + 3 - i := by simp [Slope.row] at ht ht'; omega
    rwa [Slope.row, ← this]

noncomputable def through (d n v : Nat) : Bool :=
  some? (linesIn d n &. linesAt d v)

theorem testBit_linesAt {d x i : Nat} : (linesAt d x).testBit i = true ↔
    x.testBit i = true ∨ x.testBit (i + d) = true ∨
    x.testBit (i + 2 * d) = true ∨ x.testBit (i + 3 * d) = true := by
  simp only [linesAt, lor_eq, shr_eq, Nat.add_eq, Nat.testBit_or, Nat.testBit_shiftRight, Bool.or_eq_true]
  constructor
  · rintro ((h0 | h1) | (h2 | h3))
    · exact .inl h0
    · exact .inr (.inl (by rwa [Nat.add_comm]))
    · exact .inr (.inr (.inl (by rwa [show i + 2 * d = d + d + i by omega])))
    · exact .inr (.inr (.inr (by rwa [show i + 3 * d = d + (d + d + i) by omega])))
  · rintro (h0 | h1 | h2 | h3)
    · exact .inl (.inl h0)
    · exact .inl (.inr (by rwa [Nat.add_comm]))
    · exact .inr (.inl (by rwa [show d + d + i = i + 2 * d by omega]))
    · exact .inr (.inr (by rwa [show d + (d + d + i) = i + 3 * d by omega]))

theorem through_iff {d n v : Nat} : through d n v = true ↔
    ∃ i, (n.testBit i = true ∧ n.testBit (i + d) = true ∧
          n.testBit (i + 2 * d) = true ∧ n.testBit (i + 3 * d) = true) ∧
         (v.testBit i = true ∨ v.testBit (i + d) = true ∨
          v.testBit (i + 2 * d) = true ∨ v.testBit (i + 3 * d) = true) := by
  rw [through, some?_iff, ne_zero_iff]
  refine exists_congr fun i => ?_
  rw [land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_linesIn, testBit_linesAt]

theorem through_slope {H c r n v : Nat} (s : Slope)
    (hn : ∀ j, j < 4 → n.testBit (bit H (c + j) (s.row r j)) = true)
    (hv : ∃ i, i < 4 ∧ v.testBit (bit H (c + i) (s.row r i)) = true) :
    through (s.step H) n v = true := by
  rw [through_iff]
  obtain ⟨i, hi, hvi⟩ := hv
  cases s with
  | flat =>
    have hb : ∀ j, bit H (c + j) r = bit H c r + j * (H + 1) := fun j => by
      simp [bit, Nat.add_mul]; omega
    refine ⟨bit H c r, ⟨hn 0 (by omega), ?_, ?_, ?_⟩, ?_⟩
    · simpa [Slope.step, Slope.row, hb 1] using hn 1 (by omega)
    · simpa [Slope.step, Slope.row, hb 2] using hn 2 (by omega)
    · simpa [Slope.step, Slope.row, hb 3] using hn 3 (by omega)
    · match i, hi, hvi with
      | 0, _, h => exact .inl h
      | 1, _, h => exact .inr (.inl (by simpa [Slope.step, Slope.row, hb 1] using h))
      | 2, _, h => exact .inr (.inr (.inl (by simpa [Slope.step, Slope.row, hb 2] using h)))
      | 3, _, h => exact .inr (.inr (.inr (by simpa [Slope.step, Slope.row, hb 3] using h)))
  | up =>
    have hb : ∀ j, bit H (c + j) (r + j) = bit H c r + j * (H + 2) := fun j => by
      simp [bit, Nat.add_mul, Nat.mul_add]; omega
    refine ⟨bit H c r, ⟨hn 0 (by omega), ?_, ?_, ?_⟩, ?_⟩
    · simpa [Slope.step, Slope.row, hb 1] using hn 1 (by omega)
    · simpa [Slope.step, Slope.row, hb 2] using hn 2 (by omega)
    · simpa [Slope.step, Slope.row, hb 3] using hn 3 (by omega)
    · match i, hi, hvi with
      | 0, _, h => exact .inl h
      | 1, _, h => exact .inr (.inl (by simpa [Slope.step, Slope.row, hb 1] using h))
      | 2, _, h => exact .inr (.inr (.inl (by simpa [Slope.step, Slope.row, hb 2] using h)))
      | 3, _, h => exact .inr (.inr (.inr (by simpa [Slope.step, Slope.row, hb 3] using h)))
  | down =>
    have hb1 : bit H (c + 1) (r + 2) = bit H c (r + 3) + H := by simp [bit, Nat.add_mul]; omega
    have hb2 : bit H (c + 2) (r + 1) = bit H c (r + 3) + 2 * H := by simp [bit, Nat.add_mul]; omega
    have hb3 : bit H (c + 3) r = bit H c (r + 3) + 3 * H := by simp [bit, Nat.add_mul]; omega
    refine ⟨bit H c (r + 3), ⟨hn 0 (by omega), ?_, ?_, ?_⟩, ?_⟩
    · rw [Slope.step, ← hb1]; exact hn 1 (by omega)
    · rw [Slope.step, ← hb2]; exact hn 2 (by omega)
    · rw [Slope.step, ← hb3]; exact hn 3 (by omega)
    · match i, hi, hvi with
      | 0, _, h => exact .inl h
      | 1, _, h => exact .inr (.inl (by rw [Slope.step, ← hb1]; exact h))
      | 2, _, h => exact .inr (.inr (.inl (by rw [Slope.step, ← hb2]; exact h)))
      | 3, _, h => exact .inr (.inr (.inr (by rw [Slope.step, ← hb3]; exact h)))

/-! ## Bottom-view & Top-view quietness checkers -/

def rowMaskLo (w K : Nat) : Nat :=
  rows (K + 3) K w ^. rows (K + 3) (K - 1) w

def highsLo (w K mineLo oppLo : Nat) : Nat :=
  let rm := rowMaskLo w K
  let mp := mineLo &. rm
  let mq := oppLo &. rm
  ((mp <<. 1) |. (mp <<. 3)) |. ((mq <<. 2) |. (mq <<. 3))

def unsupportedLo (w K oppLo : Nat) : Nat :=
  oppLo &. ((oppLo <<. 1) |. rows (K + 3) 1 w)

noncomputable def quietLo (w K mineLo oppLo : Nat) : Bool :=
  let H := K + 3
  let v := unsupportedLo w K oppLo
  let n := oppLo |. highsLo w K mineLo oppLo
  both (Bool.not (hit 1 oppLo)) <|
  both (Bool.not (through (H + 1) n v)) <|
  both (Bool.not (through (H + 2) n v)) (Bool.not (through H n v))

noncomputable def projectRowK1 (K T mask : Nat) : Nat → Nat
  | 0 => 0
  | w + 1 =>
    let acc := projectRowK1 K T mask w
    Bool.rec acc (acc |. 2 ^ bit (T + 3) w 0)
      (Nat.testBit mask (bit (K + 3) w (K - 1)))

noncomputable def quietTop (w K T mineLo oppLo oppTop : Nat) : Bool :=
  let H := T + 3
  let fp := projectRowK1 K T mineLo w
  let fq := projectRowK1 K T oppLo w
  let lowsTop := (fp <<. 1) |. fq |. (fq <<. 1) |. (fq <<. 2)
  let v := oppTop &. ((oppTop <<. 1) |. (fq <<. 3))
  let n := oppTop |. lowsTop
  both (Bool.not (hit 1 (oppTop |. (fq <<. 2)))) <|
  both (Bool.not (through (H + 1) n v)) <|
  both (Bool.not (through (H + 2) n v)) (Bool.not (through H n v))

def highsLoAll (w K mineLo oppLo : Nat) : Nat :=
  let rm := rowMaskLo w K
  let mp := mineLo &. rm
  let mq := oppLo &. rm
  ((mp <<. 1) |. (mp <<. 2) |. (mp <<. 3)) |. ((mq <<. 2) |. (mq <<. 3))

noncomputable def quietLoAll (w K mineLo oppLo : Nat) : Bool :=
  let H := K + 3
  let v := unsupportedLo w K oppLo
  let n := oppLo |. highsLoAll w K mineLo oppLo
  both (Bool.not (hit 1 oppLo)) <|
  both (Bool.not (through (H + 1) n v)) <|
  both (Bool.not (through (H + 2) n v)) (Bool.not (through H n v))

noncomputable def quietTopAll (w K T mineLo oppLo oppTop : Nat) : Bool :=
  let H := T + 3
  let fa := projectRowK1 K T mineLo w |. projectRowK1 K T oppLo w
  let lowsTop := fa |. (fa <<. 1) |. (fa <<. 2)
  let v := oppTop &. ((oppTop <<. 1) |. (fa <<. 3))
  let n := oppTop |. lowsTop
  both (Bool.not (hit 1 (oppTop |. (fa <<. 2)))) <|
  both (Bool.not (through (H + 1) n v)) <|
  both (Bool.not (through (H + 2) n v)) (Bool.not (through H n v))

theorem testBit_rowMaskLo {w K c r : Nat} (hK : 1 ≤ K) (hr : r ≤ K + 3) :
    (rowMaskLo w K).testBit (bit (K + 3) c r) = true ↔ c < w ∧ r = K - 1 := by
  unfold rowMaskLo
  rw [xor_eq, Nat.testBit_xor]
  have h1 := testBit_rows (h := K + 3) (k := K) (w := w) (c := c) (r := r) (by omega) hr
  have h2 := testBit_rows (h := K + 3) (k := K - 1) (w := w) (c := c) (r := r) (by omega) hr
  cases ha : (rows (K + 3) K w).testBit (bit (K + 3) c r) <;>
    cases hb : (rows (K + 3) (K - 1) w).testBit (bit (K + 3) c r) <;>
    simp only [ha, hb, Bool.false_eq_true, false_iff, true_iff, Bool.xor_self, Bool.xor_false,
      Bool.false_xor] at h1 h2 ⊢ <;> omega

theorem testBit_projectRowK1 {K T mask w c r : Nat} (hr : r ≤ T + 3) :
    (projectRowK1 K T mask w).testBit (bit (T + 3) c r) = true ↔
      c < w ∧ r = 0 ∧ mask.testBit (bit (K + 3) c (K - 1)) = true := by
  induction w with
  | zero => simp [projectRowK1]
  | succ w ih =>
    unfold projectRowK1
    cases hm : mask.testBit (bit (K + 3) w (K - 1)) with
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

theorem testBit_highsLo_p {w K c r mineLo oppLo : Nat} (hK : 2 ≤ K) (hc : c < w)
    (hm : mineLo.testBit (bit (K + 3) c (K - 1)) = true)
    (hr : r = K ∨ r = K + 2) :
    (highsLo w K mineLo oppLo).testBit (bit (K + 3) c r) = true := by
  unfold highsLo
  simp only [lor_eq, land_eq, shl_eq, Nat.testBit_or, Bool.or_eq_true]
  have hrm := (testBit_rowMaskLo (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hc, rfl⟩
  rcases hr with hr | hr
  · rw [hr]; left; left
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c K - 1 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hm, hrm]; rfl
  · rw [hr]; left; right
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 2) - 3 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hm, hrm]; rfl

theorem testBit_highsLo_q {w K c r mineLo oppLo : Nat} (hK : 2 ≤ K) (hc : c < w)
    (hq : oppLo.testBit (bit (K + 3) c (K - 1)) = true)
    (hr : r = K + 1 ∨ r = K + 2) :
    (highsLo w K mineLo oppLo).testBit (bit (K + 3) c r) = true := by
  unfold highsLo
  simp only [lor_eq, land_eq, shl_eq, Nat.testBit_or, Bool.or_eq_true]
  have hrm := (testBit_rowMaskLo (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hc, rfl⟩
  rcases hr with hr | hr
  · rw [hr]; right; left
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 1) - 2 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hq, hrm]; rfl
  · rw [hr]; right; right
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 2) - 3 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hq, hrm]; rfl

theorem testBit_unsupportedLo {w K h c r : Nat} {b : Board} {p : Player} {oppLo : Nat}
    (hb : Fits w h b)
    (hopp : ∀ x y, y ≤ K + 3 → (oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ b.Has p.other x y))
    (hr : r < K) (h1 : b.Has p.other c r) (h2 : ∀ s, r = s + 1 → ¬b.Has p c s) :
    (unsupportedLo w K oppLo).testBit (bit (K + 3) c r) = true := by
  rw [unsupportedLo, land_eq, lor_eq, shl_eq, Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true,
    Bool.or_eq_true, testBit_rows (by omega) (by omega), hopp c r (by omega)]
  refine ⟨⟨hr, h1⟩, ?_⟩
  cases r with
  | zero => exact .inr ⟨(hb.has h1).1, by omega⟩
  | succ s =>
    refine .inl ?_
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq, bit_up, Nat.add_sub_cancel,
      hopp c s (by omega)]
    refine ⟨by omega, by omega, ?_⟩
    have hlen := has_lt h1
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c s :=
      ⟨(b c)[s]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact absurd hq (h2 s rfl)
    · exact hq

/-! ## Master Two-Ended Quietness Soundness Theorem -/

theorem quiet_band_sound {w K T m : Nat} {p : Player} {b : Board} {mineLo oppLo oppTop : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLo : ∀ c r, r ≤ K + 3 → (mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 3 → (oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
      b.Has p.other c (K + 2 * m + (r - 3)) → oppTop.testBit (bit (T + 3) c r) = true)
    (hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r → ∃ s, r = s + 1 ∧ b.Has p c s)
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd : ∀ c, b.Has p.other c (K - 1) → ¬b.Has p.other c K)
    (hp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLo w K mineLo oppLo = true)
    (hqt : quietTop w K T mineLo oppLo oppTop = true) :
    ¬b.Four w (K + 2 * m + T) p.other := by
  have hql' : hit 1 oppLo = false ∧ ∀ s : Slope, through (s.step (K + 3))
      (oppLo ||| highsLo w K mineLo oppLo) (unsupportedLo w K oppLo) = false := by
    simp only [quietLo, both_iff, Bool.not_eq_true'] at hql
    exact ⟨hql.1, fun | .flat => hql.2.1 | .up => hql.2.2.1 | .down => hql.2.2.2⟩
  let fp := projectRowK1 K T mineLo w
  let fq := projectRowK1 K T oppLo w
  let lowsTop := (fp <<< 1) ||| fq ||| (fq <<< 1) ||| (fq <<< 2)
  let unsupTop := oppTop &&& ((oppTop <<< 1) ||| (fq <<< 3))
  have hqt' : hit 1 (oppTop ||| (fq <<< 2)) = false ∧ ∀ s : Slope, through (s.step (T + 3))
      (oppTop ||| lowsTop) unsupTop = false := by
    simp only [quietTop, both_iff, Bool.not_eq_true'] at hqt
    exact ⟨hqt.1, fun | .flat => hqt.2.1 | .up => hqt.2.2.1 | .down => hqt.2.2.2⟩
  -- Helper: any disc in middle band `[K, K + 2*m)` implies row `K - 1` is occupied by `p` or `p.other`
  have hrowK1 : ∀ c r, K ≤ r → b.Has p.other c r → b.Has p c (K - 1) ∨ b.Has p.other c (K - 1) := by
    intro c r hr hh
    have hlen := has_lt hh
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c (K - 1) :=
      ⟨(b c)[K - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact .inl hq
    · exact .inr hq
  rw [four_iff_line hb]
  rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
  · -- Vertical 4-in-a-row `(x, r + j)` for `j < 4`
    by_cases hlow : r + 3 < K
    · have : hit 1 oppLo = true := hit_iff.2 ⟨bit (K + 3) x r,
        (hoppLo x r (by omega)).2 ⟨by omega, h4 0 (by omega)⟩,
        (hoppLo x (r + 1) (by omega)).2 ⟨by omega, h4 1 (by omega)⟩,
        (hoppLo x (r + 2) (by omega)).2 ⟨by omega, h4 2 (by omega)⟩,
        (hoppLo x (r + 3) (by omega)).2 ⟨by omega, h4 3 (by omega)⟩⟩
      simp [hql'.1] at this
    · by_cases hmid3 : r + 3 < K + 2 * m
      · obtain ⟨t, ht, hp2⟩ := hmid_above x (r + 3) (by omega) hmid3 (h4 3 (by omega))
        have : t = r + 2 := by omega
        subst this
        exact not_has_both hp2 (h4 2 (by omega))
      · by_cases hmid2 : r + 2 < K + 2 * m
        · obtain ⟨t, ht, hp1⟩ := hmid_above x (r + 2) (by omega) hmid2 (h4 2 (by omega))
          have : t = r + 1 := by omega
          subst this
          exact not_has_both hp1 (h4 1 (by omega))
        · by_cases hmid1 : r + 1 < K + 2 * m
          · obtain ⟨t, ht, hp0⟩ := hmid_above x (r + 1) (by omega) hmid1 (h4 1 (by omega))
            have : t = r := by omega
            subst this
            exact not_has_both hp0 (h4 0 (by omega))
          · -- Now `r + 1 ≥ K + 2 * m`, so `r ≥ K + 2 * m - 1`
            have hrb : K + 2 * m - 1 ≤ r := by omega
            have hcell : ∀ j, j < 4 →
                (oppTop ||| (fq <<< 2)).testBit (bit (T + 3) x (r + j - (K + 2 * m - 3))) = true := by
              intro j hj
              have hhas := h4 j hj
              have hfx := hb.has hhas
              rw [Nat.testBit_or, Bool.or_eq_true]
              by_cases htop : K + 2 * m ≤ r + j
              · left
                refine hoppTop x (r + j - (K + 2 * m - 3)) (by omega) (by omega) ?_
                rwa [show K + 2 * m + (r + j - (K + 2 * m - 3) - 3) = r + j by omega]
              · right
                have hrj : r + j = K + 2 * m - 1 := by omega
                have hbit : r + j - (K + 2 * m - 3) = 2 := by omega
                rw [hbit, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                refine ⟨by simp [bit], ?_⟩
                rw [show bit (T + 3) x 2 - 2 = bit (T + 3) x 0 by simp [bit],
                  testBit_projectRowK1 (by omega)]
                refine ⟨hfx.1, rfl, (hoppLo x (K - 1) (by omega)).2 ⟨by omega, ?_⟩⟩
                rcases hrowK1 x (r + j) (by omega) hhas with hpK | hqK
                · exact absurd hhas (hmid_even x (r + j) (by omega) (by omega) hpK (by omega))
                · exact hqK
            have hstep : ∀ j, bit (T + 3) x (r + j - (K + 2 * m - 3)) =
                bit (T + 3) x (r - (K + 2 * m - 3)) + j := fun j => by
              simp [bit]; omega
            have : hit 1 (oppTop ||| (fq <<< 2)) = true := hit_iff.2
              ⟨bit (T + 3) x (r - (K + 2 * m - 3)),
               by simpa [hstep 0] using hcell 0 (by omega),
               by simpa [hstep 1] using hcell 1 (by omega),
               by simpa [hstep 2] using hcell 2 (by omega),
               by simpa [hstep 3] using hcell 3 (by omega)⟩
            simp [hqt'.1] at this
  · -- Non-vertical 4-in-a-row `(x + i, s.row r i)` for `i < 4`
    by_cases hl : ∀ i, i < 4 → ∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t
    · obtain ⟨r', h'⟩ := line_below hl
      exact hp ((four_iff_line hb).2 (.inr ⟨s, x, r', h'⟩))
    · obtain ⟨i, hi, hno⟩ : ∃ i, i < 4 ∧ ¬∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t := by
        apply Classical.byContradiction
        intro H
        exact hl fun i hi => Classical.byContradiction fun h => H ⟨i, hi, h⟩
      by_cases hlow : s.row r i < K
      · -- Unsupported cell is in Bottom (`< K`) → entire line lies in `0 .. K + 2`
        have := through_slope (H := K + 3) (c := x) (r := r)
          (n := oppLo ||| highsLo w K mineLo oppLo)
          (v := unsupportedLo w K oppLo) s (fun j hj => by
            have hle := s.row_le (r := r) hj hi
            have hhas := h4 j hj
            have hfx := hb.has hhas
            rw [Nat.testBit_or, Bool.or_eq_true]
            by_cases hjk : s.row r j < K
            · exact .inl ((hoppLo _ _ (by omega)).2 ⟨hjk, hhas⟩)
            · right
              rcases hrowK1 (x + j) (s.row r j) (by omega) hhas with hpK | hqK
              · have hev : (s.row r j - K) % 2 = 0 := by
                  rcases Nat.mod_two_eq_zero_or_one (s.row r j - K) with e | e
                  · exact e
                  · exact absurd hhas (hmid_even _ _ (by omega) (by omega) hpK e)
                exact testBit_highsLo_p hK hfx.1
                  ((hmineLo _ _ (by omega)).2 ⟨by omega, hpK⟩) (by omega)
              · have hneK : s.row r j ≠ K := fun e => hmid_odd _ hqK (e ▸ hhas)
                exact testBit_highsLo_q hK hfx.1
                  ((hoppLo _ _ (by omega)).2 ⟨by omega, hqK⟩) (by omega))
          ⟨i, hi, testBit_unsupportedLo hb hoppLo hlow (h4 i hi) fun t ht hpt => hno ⟨t, ht, hpt⟩⟩
        simp [hql'.2 s] at this
      · -- Unsupported cell cannot be in `[K, K + 2*m)`, so it MUST be in Top (`≥ K + 2*m`)!
        have htop_i : K + 2 * m ≤ s.row r i := by
          apply Classical.byContradiction
          intro hlt
          exact hno (hmid_above (x + i) (s.row r i) (by omega) (by omega) (h4 i hi))
        have hbase_le : K + 2 * m - 3 ≤ r := by
          have h0 := s.row_ge (r := r) (show 0 < 4 by omega) hi
          have h3 := s.row_ge (r := r) (show 3 < 4 by omega) hi
          cases s <;> simp [Slope.row] at htop_i h0 h3 ⊢ <;> omega
        let r0 := r - (K + 2 * m - 3)
        have hrow_shift : ∀ j, j < 4 → s.row r0 j = s.row r j - (K + 2 * m - 3) := by
          intro j hj
          cases s <;> simp [Slope.row, r0] <;> omega
        have := through_slope (H := T + 3) (c := x) (r := r0)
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
              rcases hrowK1 (x + j) (s.row r j) (by omega) hhas with hpK | hqK
              · have hev : (s.row r j - K) % 2 = 0 := by
                  rcases Nat.mod_two_eq_zero_or_one (s.row r j - K) with e | e
                  · exact e
                  · exact absurd hhas (hmid_even _ _ (by omega) (by omega) hpK e)
                have hbit1 : s.row r j - (K + 2 * m - 3) = 1 := by omega
                rw [hbit1]
                left; left; left
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                refine ⟨by simp [bit], ?_⟩
                rw [show bit (T + 3) (x + j) 1 - 1 = bit (T + 3) (x + j) 0 by simp [bit],
                  testBit_projectRowK1 (by omega)]
                exact ⟨hfx.1, rfl, (hmineLo _ _ (by omega)).2 ⟨by omega, hpK⟩⟩
              · have hbit012 : s.row r j - (K + 2 * m - 3) = 0 ∨
                    s.row r j - (K + 2 * m - 3) = 1 ∨
                    s.row r j - (K + 2 * m - 3) = 2 := by omega
                rcases hbit012 with hb0 | hb1 | hb2
                · rw [hb0]; left; left; right
                  rw [testBit_projectRowK1 (by omega)]
                  exact ⟨hfx.1, rfl, (hoppLo _ _ (by omega)).2 ⟨by omega, hqK⟩⟩
                · rw [hb1]; left; right
                  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                  refine ⟨by simp [bit], ?_⟩
                  rw [show bit (T + 3) (x + j) 1 - 1 = bit (T + 3) (x + j) 0 by simp [bit],
                    testBit_projectRowK1 (by omega)]
                  exact ⟨hfx.1, rfl, (hoppLo _ _ (by omega)).2 ⟨by omega, hqK⟩⟩
                · rw [hb2]; right
                  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                  refine ⟨by simp [bit], ?_⟩
                  rw [show bit (T + 3) (x + j) 2 - 2 = bit (T + 3) (x + j) 0 by simp [bit],
                    testBit_projectRowK1 (by omega)]
                  exact ⟨hfx.1, rfl, (hoppLo _ _ (by omega)).2 ⟨by omega, hqK⟩⟩)
          ⟨i, hi, by
            rw [hrow_shift i hi]
            have hhas := h4 i hi
            have hfx := hb.has hhas
            simp only [unsupTop, Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true]
            refine ⟨hoppTop _ _ (by omega) (by omega) (by
              rwa [show K + 2 * m + (s.row r i - (K + 2 * m - 3) - 3) = s.row r i by omega]), ?_⟩
            -- Cell directly below `(x + i, s.row r i)` is occupied and not by `p`, so by `p.other`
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
              have heq : s.row r i = K + 2 * m := by omega
              have hbit3 : s.row r i - (K + 2 * m - 3) = 3 := by omega
              rw [hbit3, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
              refine ⟨by simp [bit], ?_⟩
              rw [show bit (T + 3) (x + i) 3 - 3 = bit (T + 3) (x + i) 0 by simp [bit],
                testBit_projectRowK1 (by omega)]
              refine ⟨hfx.1, rfl, (hoppLo _ _ (by omega)).2 ⟨by omega, ?_⟩⟩
              rcases hrowK1 (x + i) (s.row r i - 1) (by omega) hq_other with hpK | hqK
              · exact absurd hq_other (hmid_even _ _ (by omega) (by omega) hpK (by omega))
              · exact hqK⟩
        simp [hqt'.2 s] at this

private theorem testBit_highsLoAll_p {w K c r mineLo oppLo : Nat} (hK : 2 ≤ K) (hc : c < w)
    (hm : mineLo.testBit (bit (K + 3) c (K - 1)) = true)
    (hr : r = K ∨ r = K + 1 ∨ r = K + 2) :
    (highsLoAll w K mineLo oppLo).testBit (bit (K + 3) c r) = true := by
  unfold highsLoAll
  simp only [lor_eq, land_eq, shl_eq, Nat.testBit_or, Bool.or_eq_true]
  have hrm := (testBit_rowMaskLo (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hc, rfl⟩
  rcases hr with hr | hr | hr
  · rw [hr]; left; left; left
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c K - 1 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hm, hrm]; rfl
  · rw [hr]; left; left; right
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 1) - 2 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hm, hrm]; rfl
  · rw [hr]; left; right
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 2) - 3 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hm, hrm]; rfl

private theorem testBit_highsLoAll_q {w K c r mineLo oppLo : Nat} (hK : 2 ≤ K) (hc : c < w)
    (hq : oppLo.testBit (bit (K + 3) c (K - 1)) = true)
    (hr : r = K + 1 ∨ r = K + 2) :
    (highsLoAll w K mineLo oppLo).testBit (bit (K + 3) c r) = true := by
  unfold highsLoAll
  simp only [lor_eq, land_eq, shl_eq, Nat.testBit_or, Bool.or_eq_true]
  have hrm := (testBit_rowMaskLo (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hc, rfl⟩
  rcases hr with hr | hr
  · rw [hr]; right; left
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 1) - 2 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hq, hrm]; rfl
  · rw [hr]; right; right
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨by simp [bit]; omega, ?_⟩
    rw [show bit (K + 3) c (K + 2) - 3 = bit (K + 3) c (K - 1) by simp [bit]; omega,
      Nat.testBit_and, hq, hrm]; rfl

theorem quiet_band_all_sound {w K T m : Nat} {p : Player} {b : Board} {mineLo oppLo oppTop : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLo : ∀ c r, r ≤ K + 3 → (mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 3 → (oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
      b.Has p.other c (K + 2 * m + (r - 3)) → oppTop.testBit (bit (T + 3) c r) = true)
    (hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r → ∃ s, r = s + 1 ∧ b.Has p c s)
    (hmid_odd : ∀ c, b.Has p.other c (K - 1) → ¬b.Has p.other c K)
    (hp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLoAll w K mineLo oppLo = true)
    (hqt : quietTopAll w K T mineLo oppLo oppTop = true) :
    ¬b.Four w (K + 2 * m + T) p.other := by
  have hql' : hit 1 oppLo = false ∧ ∀ s : Slope, through (s.step (K + 3))
      (oppLo ||| highsLoAll w K mineLo oppLo) (unsupportedLo w K oppLo) = false := by
    simp only [quietLoAll, both_iff, Bool.not_eq_true'] at hql
    exact ⟨hql.1, fun | .flat => hql.2.1 | .up => hql.2.2.1 | .down => hql.2.2.2⟩
  let fa := projectRowK1 K T mineLo w ||| projectRowK1 K T oppLo w
  let lowsTop := fa ||| (fa <<< 1) ||| (fa <<< 2)
  let unsupTop := oppTop &&& ((oppTop <<< 1) ||| (fa <<< 3))
  have hqt' : hit 1 (oppTop ||| (fa <<< 2)) = false ∧ ∀ s : Slope, through (s.step (T + 3))
      (oppTop ||| lowsTop) unsupTop = false := by
    simp only [quietTopAll, both_iff, Bool.not_eq_true'] at hqt
    exact ⟨hqt.1, fun | .flat => hqt.2.1 | .up => hqt.2.2.1 | .down => hqt.2.2.2⟩
  have hrowK1 : ∀ c r, K ≤ r → b.Has p.other c r → b.Has p c (K - 1) ∨ b.Has p.other c (K - 1) := by
    intro c r hr hh
    have hlen := has_lt hh
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c (K - 1) :=
      ⟨(b c)[K - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact .inl hq
    · exact .inr hq
  have hfa_bit : ∀ c r, K ≤ r → b.Has p.other c r → fa.testBit (bit (T + 3) c 0) = true := by
    intro c r hr hh
    have hfx := hb.has hh
    dsimp only [fa]
    rw [Nat.testBit_or, Bool.or_eq_true, testBit_projectRowK1 (Nat.zero_le _),
      testBit_projectRowK1 (Nat.zero_le _)]
    rcases hrowK1 c r hr hh with hpK | hqK
    · exact .inl ⟨hfx.1, rfl, (hmineLo c (K - 1) (by omega)).2 ⟨by omega, hpK⟩⟩
    · exact .inr ⟨hfx.1, rfl, (hoppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩⟩
  rw [four_iff_line hb]
  rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
  · by_cases hlow : r + 3 < K
    · have : hit 1 oppLo = true := hit_iff.2 ⟨bit (K + 3) x r,
        (hoppLo x r (by omega)).2 ⟨by omega, h4 0 (by omega)⟩,
        (hoppLo x (r + 1) (by omega)).2 ⟨by omega, h4 1 (by omega)⟩,
        (hoppLo x (r + 2) (by omega)).2 ⟨by omega, h4 2 (by omega)⟩,
        (hoppLo x (r + 3) (by omega)).2 ⟨by omega, h4 3 (by omega)⟩⟩
      simp [hql'.1] at this
    · by_cases hmid3 : r + 3 < K + 2 * m
      · obtain ⟨t, ht, hp2⟩ := hmid_above x (r + 3) (by omega) hmid3 (h4 3 (by omega))
        have : t = r + 2 := by omega
        subst this
        exact not_has_both hp2 (h4 2 (by omega))
      · by_cases hmid2 : r + 2 < K + 2 * m
        · obtain ⟨t, ht, hp1⟩ := hmid_above x (r + 2) (by omega) hmid2 (h4 2 (by omega))
          have : t = r + 1 := by omega
          subst this
          exact not_has_both hp1 (h4 1 (by omega))
        · by_cases hmid1 : r + 1 < K + 2 * m
          · obtain ⟨t, ht, hp0⟩ := hmid_above x (r + 1) (by omega) hmid1 (h4 1 (by omega))
            have : t = r := by omega
            subst this
            exact not_has_both hp0 (h4 0 (by omega))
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
                rw [hbit, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                refine ⟨by simp [bit], ?_⟩
                rw [show bit (T + 3) x 2 - 2 = bit (T + 3) x 0 by simp [bit]]
                exact hfa_bit x (r + j) (by omega) hhas
            have hstep : ∀ j, bit (T + 3) x (r + j - (K + 2 * m - 3)) =
                bit (T + 3) x (r - (K + 2 * m - 3)) + j := fun j => by
              simp [bit]; omega
            have : hit 1 (oppTop ||| (fa <<< 2)) = true := hit_iff.2
              ⟨bit (T + 3) x (r - (K + 2 * m - 3)),
               by simpa [hstep 0] using hcell 0 (by omega),
               by simpa [hstep 1] using hcell 1 (by omega),
               by simpa [hstep 2] using hcell 2 (by omega),
               by simpa [hstep 3] using hcell 3 (by omega)⟩
            simp [hqt'.1] at this
  · by_cases hl : ∀ i, i < 4 → ∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t
    · obtain ⟨r', h'⟩ := line_below hl
      exact hp ((four_iff_line hb).2 (.inr ⟨s, x, r', h'⟩))
    · obtain ⟨i, hi, hno⟩ : ∃ i, i < 4 ∧ ¬∃ t, s.row r i = t + 1 ∧ b.Has p (x + i) t := by
        apply Classical.byContradiction
        intro H
        exact hl fun i hi => Classical.byContradiction fun h => H ⟨i, hi, h⟩
      by_cases hlow : s.row r i < K
      · have := through_slope (H := K + 3) (c := x) (r := r)
          (n := oppLo ||| highsLoAll w K mineLo oppLo)
          (v := unsupportedLo w K oppLo) s (fun j hj => by
            have hle := s.row_le (r := r) hj hi
            have hhas := h4 j hj
            have hfx := hb.has hhas
            rw [Nat.testBit_or, Bool.or_eq_true]
            by_cases hjk : s.row r j < K
            · exact .inl ((hoppLo _ _ (by omega)).2 ⟨hjk, hhas⟩)
            · right
              rcases hrowK1 (x + j) (s.row r j) (by omega) hhas with hpK | hqK
              · exact testBit_highsLoAll_p hK hfx.1
                  ((hmineLo _ _ (by omega)).2 ⟨by omega, hpK⟩) (by omega)
              · have hneK : s.row r j ≠ K := fun e => hmid_odd _ hqK (e ▸ hhas)
                exact testBit_highsLoAll_q hK hfx.1
                  ((hoppLo _ _ (by omega)).2 ⟨by omega, hqK⟩) (by omega))
          ⟨i, hi, testBit_unsupportedLo hb hoppLo hlow (h4 i hi) fun t ht hpt => hno ⟨t, ht, hpt⟩⟩
        simp [hql'.2 s] at this
      · have htop_i : K + 2 * m ≤ s.row r i := by
          apply Classical.byContradiction
          intro hlt
          exact hno (hmid_above (x + i) (s.row r i) (by omega) (by omega) (h4 i hi))
        have hbase_le : K + 2 * m - 3 ≤ r := by
          have h0 := s.row_ge (r := r) (show 0 < 4 by omega) hi
          have h3 := s.row_ge (r := r) (show 3 < 4 by omega) hi
          cases s <;> simp [Slope.row] at htop_i h0 h3 ⊢ <;> omega
        let r0 := r - (K + 2 * m - 3)
        have hrow_shift : ∀ j, j < 4 → s.row r0 j = s.row r j - (K + 2 * m - 3) := by
          intro j hj
          cases s <;> simp [Slope.row, r0] <;> omega
        have := through_slope (H := T + 3) (c := x) (r := r0)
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
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                refine ⟨by simp [bit], ?_⟩
                rw [show bit (T + 3) (x + j) 1 - 1 = bit (T + 3) (x + j) 0 by simp [bit]]
                exact hfa_bit (x + j) (s.row r j) (by omega) hhas
              · rw [hb2]; right
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
                refine ⟨by simp [bit], ?_⟩
                rw [show bit (T + 3) (x + j) 2 - 2 = bit (T + 3) (x + j) 0 by simp [bit]]
                exact hfa_bit (x + j) (s.row r j) (by omega) hhas)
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
              rw [hbit3, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
              refine ⟨by simp [bit], ?_⟩
              rw [show bit (T + 3) (x + i) 3 - 3 = bit (T + 3) (x + i) 0 by simp [bit]]
              exact hfa_bit (x + i) (s.row r i - 1) (by omega) hq_other⟩
        simp [hqt'.2 s] at this

/-! ## Two-Ended Band Abstract Automaton & Kernel Checker -/

inductive ColBand where
  | low (r : Nat)
  | midEven
  | midOdd
  | midUsed
  | top (t : Nat)
  deriving DecidableEq, Repr

inductive BandReply where
  | winLow (d : Nat)
  | winTop (d : Nat)
  | playLow (d : Nat) (next : Nat)
  | playTop (d : Nat) (next : Nat)
  | playMidOdd (d : Nat) (nextStay : Nat) (nextExit : Nat)
  | enterMidOdd (next : Nat)
  | midEvenStep (nextTop0 : Nat)
  | drawEnd
  deriving DecidableEq, Repr

structure BandState where
  mineLo  : Nat
  oppLo   : Nat
  mineTop : Nat
  oppTop  : Nat
  cols    : Array ColBand
  replies : List (Nat × BandReply)
  deriving DecidableEq, Repr

inductive BandTree where
  | empty
  | leaf (st : BandState)
  | node (l r : BandTree)
  deriving DecidableEq, Repr

def BandTree.lookup : Nat → BandTree → Nat → Option BandState
  | 0, .leaf st, _ => some st
  | d + 1, .node l r, idx =>
    if idx.testBit d then BandTree.lookup d r idx else BandTree.lookup d l idx
  | _, _, _ => none

structure BandTable where
  depth : Nat
  tree  : BandTree
  deriving DecidableEq, Repr

def BandTable.get? (tbl : BandTable) (j : Nat) : Option BandState :=
  BandTree.lookup tbl.depth tbl.tree j

def lookupReply (c : Nat) : List (Nat × BandReply) → Option BandReply
  | [] => none
  | (c', r) :: rest => if c == c' then some r else lookupReply c rest

def allTopFull (T : Nat) (cols : Array ColBand) : Bool :=
  cols.all (fun cb => cb == .top T)

def hasPlayable (T : Nat) (cols : Array ColBand) : Bool :=
  cols.any (fun cb => cb != .top T)

noncomputable def checkStateMatch (tbl : BandTable) (j : Nat)
    (mineLo oppLo mineTop oppTop : Nat) (cols : Array ColBand) : Bool :=
  match tbl.get? j with
  | none => false
  | some st =>
    both (Nat.beq st.mineLo mineLo) <|
    both (Nat.beq st.oppLo oppLo) <|
    both (Nat.beq st.mineTop mineTop) <|
    both (Nat.beq st.oppTop oppTop) (st.cols == cols)

noncomputable def eqColsRevAux (a b : Array ColBand) (w : Nat) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if h1 : c < a.size then
      if h2 : w - 1 - c < b.size then
        both (a[c] == b[w - 1 - c]) (eqColsRevAux a b w c)
      else false
    else false

noncomputable def eqColsRev (w : Nat) (a b : Array ColBand) : Bool :=
  both (Nat.beq a.size w) <|
  both (Nat.beq b.size w)
    (eqColsRevAux a b w w)

noncomputable def checkStateMatchOrMirror (w K T : Nat) (tbl : BandTable) (j : Nat)
    (mineLo oppLo mineTop oppTop : Nat) (cols : Array ColBand) : Bool :=
  match tbl.get? j with
  | none => false
  | some st =>
    Bool.or
      (both (Nat.beq st.mineLo mineLo) <|
       both (Nat.beq st.oppLo oppLo) <|
       both (Nat.beq st.mineTop mineTop) <|
       both (Nat.beq st.oppTop oppTop) (st.cols == cols))
      (both (Nat.beq st.mineLo (mirrorMask (K + 3) w mineLo)) <|
       both (Nat.beq st.oppLo (mirrorMask (K + 3) w oppLo)) <|
       both (Nat.beq st.mineTop (mirrorMask (T + 3) w mineTop)) <|
       both (Nat.beq st.oppTop (mirrorMask (T + 3) w oppTop)) (eqColsRev w st.cols cols))

def colEvenBits (T c : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, r =>
    if r < T then (2 ^ bit (T + 3) c (3 + r)) |. colEvenBits T c fuel (r + 2)
    else 0

def topEvenFill (T : Nat) (cols : Array ColBand) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := topEvenFill T cols c
    if hc : c < cols.size then
      match cols[c] with
      | .midEven | .midUsed => acc |. colEvenBits T c T 0
      | .top t => acc |. colEvenBits T c T t
      | _ => acc
    else acc

noncomputable def colsAllEvenTop (T : Nat) (cols : Array ColBand) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := match cols[c] with
        | .midEven | .midUsed => true
        | .top t => both (Nat.ble t T) (Nat.beq (Nat.mod (Nat.sub T t) 2) 0)
        | _ => false
      both (colsAllEvenTop T cols c) ok
    else false

noncomputable def checkTopClaimEven (w K T : Nat) (st : BandState) : Bool :=
  both (Nat.beq (Nat.mod T 2) 0) <|
  both (colsAllEvenTop T st.cols w)
    (quietTop w K T st.mineLo st.oppLo (st.oppTop |. topEvenFill T st.cols w))

def colAllBits (T c : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, r =>
    if r < T then (2 ^ bit (T + 3) c (3 + r)) |. colAllBits T c fuel (r + 1)
    else 0

def topAllFill (T : Nat) (cols : Array ColBand) : Nat → Nat
  | 0 => 0
  | c + 1 =>
    let acc := topAllFill T cols c
    if hc : c < cols.size then
      match cols[c] with
      | .midEven | .midOdd | .midUsed => acc |. colAllBits T c T 0
      | .top t => acc |. colAllBits T c T t
      | _ => acc
    else acc

noncomputable def colsAllPastLo (T : Nat) (cols : Array ColBand) : Nat → Bool
  | 0 => true
  | c + 1 =>
    if hc : c < cols.size then
      let ok := match cols[c] with
        | .midEven | .midOdd | .midUsed => true
        | .top t => Nat.ble t T
        | .low _ => false
      both (colsAllPastLo T cols c) ok
    else false

noncomputable def checkTopQuietAll (w K T : Nat) (st : BandState) : Bool :=
  both (colsAllPastLo T st.cols w) <|
  both (quietLoAll w K st.mineLo st.oppLo)
    (quietTopAll w K T st.mineLo st.oppLo (st.oppTop |. topAllFill T st.cols w))

noncomputable def checkReplyAfter (w K T : Nat) (win : Bool) (tbl : BandTable)
    (mineLo oppLo mineTop oppTop : Nat) (cols : Array ColBand) (rep : BandReply) : Bool :=
  match rep with
  | .winLow d =>
    if hd : d < cols.size then
      match cols[d] with
      | .low r =>
        if r < K then
          four (K + 3) (mineLo |. 2 ^ bit (K + 3) d r)
        else false
      | _ => false
    else false
  | .winTop d =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          four (T + 3) (mineTop |. 2 ^ bit (T + 3) d (3 + t))
        else false
      | _ => false
    else false
  | .playLow d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .low r =>
        if r < K then
          let mineLo' := mineLo |. 2 ^ bit (K + 3) d r
          let cb' := if r + 1 < K then ColBand.low (r + 1) else ColBand.midEven
          checkStateMatchOrMirror w K T tbl j mineLo' oppLo mineTop oppTop (cols.set d cb')
        else false
      | _ => false
    else false
  | .playTop d j =>
    if hd : d < cols.size then
      match cols[d] with
      | .top t =>
        if t < T then
          let mineTop' := mineTop |. 2 ^ bit (T + 3) d (3 + t)
          checkStateMatchOrMirror w K T tbl j mineLo oppLo mineTop' oppTop (cols.set d (.top (t + 1)))
        else false
      | _ => false
    else false
  | .playMidOdd d jStay jExit =>
    if hd : d < cols.size then
      match cols[d] with
      | .midOdd =>
        both (checkStateMatchOrMirror w K T tbl jStay mineLo oppLo mineTop oppTop (cols.set d .midUsed))
             (checkStateMatchOrMirror w K T tbl jExit mineLo oppLo mineTop oppTop (cols.set d (.top 0)))
      | _ => false
    else false
  | .drawEnd => both (Bool.not win) (allTopFull T cols)
  | _ => false

noncomputable def checkColMove (w K T : Nat) (win : Bool) (tbl : BandTable)
    (st : BandState) (c : Nat) : Bool :=
  if hc : c < st.cols.size then
    match st.cols[c] with
    | .top t =>
      if t < T then
        match lookupReply c st.replies with
        | none => false
        | some rep =>
          let oppTop' := st.oppTop |. 2 ^ bit (T + 3) c (3 + t)
          both (quietTop w K T st.mineLo st.oppLo oppTop')
            (checkReplyAfter w K T win tbl st.mineLo st.oppLo st.mineTop oppTop'
              (st.cols.set c (.top (t + 1))) rep)
      else
        t == T
    | .low r =>
      if r + 1 < K then
        match lookupReply c st.replies with
        | none => false
        | some rep =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 3) c r
          both (quietLo w K st.mineLo oppLo') <|
          both (quietTop w K T st.mineLo oppLo' st.oppTop)
            (checkReplyAfter w K T win tbl st.mineLo oppLo' st.mineTop st.oppTop
              (st.cols.set c (.low (r + 1))) rep)
      else if r + 1 == K then
        match lookupReply c st.replies with
        | some (.enterMidOdd j) =>
          let oppLo' := st.oppLo |. 2 ^ bit (K + 3) c r
          both (quietLo w K st.mineLo oppLo') <|
          both (quietTop w K T st.mineLo oppLo' st.oppTop)
            (checkStateMatchOrMirror w K T tbl j st.mineLo oppLo' st.mineTop st.oppTop (st.cols.set c .midOdd))
        | _ => false
      else false
    | .midEven | .midUsed =>
      match lookupReply c st.replies with
      | some (.midEvenStep j) =>
        checkStateMatchOrMirror w K T tbl j st.mineLo st.oppLo st.mineTop st.oppTop (st.cols.set c (.top 0))
      | _ => false
    | .midOdd =>
      match lookupReply c st.replies with
      | none => false
      | some rep =>
        checkReplyAfter w K T win tbl st.mineLo st.oppLo st.mineTop st.oppTop
          (st.cols.set c (.top 0)) rep
  else false

noncomputable def checkAllCols (w K T : Nat) (win : Bool) (tbl : BandTable)
    (st : BandState) : Nat → Bool
  | 0 => true
  | c + 1 => both (checkAllCols w K T win tbl st c) (checkColMove w K T win tbl st c)

noncomputable def checkBandState (w K T : Nat) (win : Bool) (tbl : BandTable) (st : BandState) : Bool :=
  both (Nat.beq st.cols.size w) <|
  both (quietLo w K st.mineLo st.oppLo) <|
  both (quietTop w K T st.mineLo st.oppLo st.oppTop) <|
  pick (both (Bool.not win) (checkTopClaimEven w K T st)) true <|
  pick (both (Bool.not win) (checkTopQuietAll w K T st)) true <|
  both (pick win (hasPlayable T st.cols) true)
    (checkAllCols w K T win tbl st w)

noncomputable def checkBandTree (w K T : Nat) (win : Bool) (tbl : BandTable) : BandTree → Bool
  | .empty => true
  | .leaf st => checkBandState w K T win tbl st
  | .node l r => both (checkBandTree w K T win tbl l) (checkBandTree w K T win tbl r)

theorem checkBandTree_node {w K T : Nat} {win : Bool} {tbl : BandTable} {l r : BandTree}
    (hl : checkBandTree w K T win tbl l = true)
    (hr : checkBandTree w K T win tbl r = true) :
    checkBandTree w K T win tbl (.node l r) = true := by
  simp only [checkBandTree, both_iff]
  exact ⟨hl, hr⟩

noncomputable def checkBandTable (w K T : Nat) (win : Bool) (tbl : BandTable) : Bool :=
  checkBandTree w K T win tbl tbl.tree

def initCols (w : Nat) : Array ColBand := Array.replicate w (.low 0)

noncomputable def checkBandSecond (w K T : Nat) (win : Bool) (tbl : BandTable) : Bool :=
  both (checkBandTable w K T win tbl)
    (checkStateMatch tbl 0 0 0 0 0 (initCols w))

noncomputable def checkBandFirst (w K T : Nat) (win : Bool) (c : Nat) (tbl : BandTable) : Bool :=
  if hc : c < w then
    let cols0 := (initCols w).set c (.low 1) (by simp [initCols]; exact hc)
    both (checkBandTable w K T win tbl)
      (checkStateMatch tbl 0 (2 ^ bit (K + 3) c 0) 0 0 0 cols0)
  else false

/-! ## Semantic Invariant & Soundness Proof -/

structure BandInv (w K T m : Nat) (p : Player) (b : Board) (st : BandState) : Prop where
  fits : Fits w (K + 2 * m + T) b
  size : st.cols.size = w
  mineLo : ∀ c r, r ≤ K + 3 → (st.mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p c r)
  oppLo : ∀ c r, r ≤ K + 3 → (st.oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p.other c r)
  mineTop : ∀ c r, r ≤ T + 3 →
    (st.mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p c (K + 2 * m + (r - 3)))
  oppTop : ∀ c r, r ≤ T + 3 →
    (st.oppTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p.other c (K + 2 * m + (r - 3)))
  colMode : ∀ c (hc : c < st.cols.size),
    match st.cols[c] with
    | .low r => (b c).length = r ∧ r < K
    | .midEven =>
      K ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
      b.Has p c (K - 1) ∧ b.Has p c ((b c).length - 1)
    | .midOdd =>
      K < (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 1 ∧
      b.Has p.other c (K - 1) ∧ b.Has p c ((b c).length - 1)
    | .midUsed =>
      K + 2 ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
      b.Has p.other c (K - 1) ∧ b.Has p c ((b c).length - 1)
    | .top t => (b c).length = K + 2 * m + t ∧ t ≤ T
  mid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r → ∃ s, r = s + 1 ∧ b.Has p c s
  mid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) → (r - K) % 2 = 1 → ¬b.Has p.other c r
  mid_odd : ∀ c, b.Has p.other c (K - 1) → ¬b.Has p.other c K

private theorem checkBandTree_lookup {w K T : Nat} {win : Bool} {tbl : BandTable} :
    ∀ d t i st, checkBandTree w K T win tbl t = true →
      BandTree.lookup d t i = some st →
      checkBandState w K T win tbl st = true := by
  intro d
  induction d with
  | zero =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree.lookup] at hlu
    | leaf st' =>
      simp only [BandTree.lookup, Option.some.injEq] at hlu
      subst hlu
      exact hchk
    | node l r => simp [BandTree.lookup] at hlu
  | succ d ih =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree.lookup] at hlu
    | leaf _ => simp [BandTree.lookup] at hlu
    | node l r =>
      simp only [checkBandTree, both_iff] at hchk
      simp only [BandTree.lookup] at hlu
      split at hlu
      · exact ih r i st hchk.2 hlu
      · exact ih l i st hchk.1 hlu

private theorem checkAllCols_get {w K T : Nat} {win : Bool} {tbl : BandTable} {st : BandState} :
    ∀ n, checkAllCols w K T win tbl st n = true →
      ∀ c, c < n → checkColMove w K T win tbl st c = true := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    simp only [checkAllCols, both_iff] at h
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
    · exact ih h.1 c hlt
    · exact h.2

private theorem checkStateMatch_elim {tbl : BandTable} {j mineLo oppLo mineTop oppTop : Nat}
    {cols : Array ColBand}
    (h : checkStateMatch tbl j mineLo oppLo mineTop oppTop cols = true) :
    ∃ st, tbl.get? j = some st ∧ st.mineLo = mineLo ∧ st.oppLo = oppLo ∧
      st.mineTop = mineTop ∧ st.oppTop = oppTop ∧ st.cols = cols := by
  unfold checkStateMatch at h
  cases hg : tbl.get? j with
  | none => simp [hg] at h
  | some st =>
    simp only [hg, both_iff, beq_iff, beq_iff_eq] at h
    exact ⟨st, rfl, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

private theorem empties_mirrorBoard_aux {w h : Nat} {b : Board} :
    ∀ k, k ≤ w → empties h (mirrorBoard w b) k + empties h b (w - k) = empties h b w := by
  intro k
  induction k with
  | zero => intro _; simp [empties]
  | succ k ih =>
    intro hk
    have h1 : w - k = (w - (k + 1)) + 1 := by omega
    have h2 := ih (by omega)
    rw [h1, empties] at h2
    simp only [empties, mirrorBoard, show k < w by omega, ite_true,
      show w - (k + 1) = w - 1 - k by omega] at h2 ⊢
    omega

private theorem empties_mirrorBoard {w h : Nat} {b : Board} :
    empties h (mirrorBoard w b) w = empties h b w := by
  simpa [empties] using empties_mirrorBoard_aux (w := w) (h := h) (b := b) w (Nat.le_refl w)

private theorem forces_congr {w h : Nat} {p : Player} :
    ∀ n q b1 b2, (∀ c, c < w → b1 c = b2 c) → Fits w h b1 → Fits w h b2 →
      Forces w h p n q b1 → Forces w h p n q b2 := by
  intro n
  induction n with
  | zero => intro _ _ _ _ _ _ hf; exact hf
  | succ n ih =>
    intro q b1 b2 heq hf1 hf2 hf
    have hleg : ∀ c, b1.Legal w h c ↔ b2.Legal w h c := fun c => by
      unfold Board.Legal; constructor <;> intro ⟨h1, h2⟩ <;> refine ⟨h1, ?_⟩
      · rwa [← heq c h1]
      · rwa [heq c h1]
    have hdrop_eq : ∀ q' c x, x < w → (b1.drop q' c) x = (b2.drop q' c) x := fun q' c x hx => by
      by_cases ex : x = c
      · subst ex; simp [Board.drop, heq x hx]
      · simp [Board.drop, ex, heq x hx]
    rw [Forces] at hf ⊢
    split at hf
    · next hqp =>
      rw [ite_eq_left hqp]
      obtain ⟨c, hc, h4⟩ := hf
      refine ⟨c, (hleg c).1 hc, ?_⟩
      rcases h4 with h4 | hf'
      · exact .inl (four_congr (hdrop_eq q c) (hf1.drop hc) h4)
      · exact .inr (ih q.other _ _ (hdrop_eq q c) (hf1.drop hc) (hf2.drop ((hleg c).1 hc)) hf')
    · next hqp =>
      rw [ite_eq_right hqp]
      intro c hc2
      have hc1 := (hleg c).2 hc2
      obtain ⟨h4, hf'⟩ := hf c hc1
      refine ⟨fun h4' => h4 (four_congr (fun x hx => (hdrop_eq q c x hx).symm) (hf2.drop hc2) h4'),
        ih q.other _ _ (hdrop_eq q c) (hf1.drop hc1) (hf2.drop hc2) hf'⟩

private theorem forces_mirrorBoard_imp {w h : Nat} {p : Player} :
    ∀ n q b, Fits w h b → Forces w h p n q (mirrorBoard w b) → Forces w h p n q b := by
  intro n
  induction n with
  | zero => intro _ _ _ hf; exact hf
  | succ n ih =>
    intro q b hf hfm
    rw [Forces] at hfm ⊢
    split at hfm
    · next hqp =>
      rw [ite_eq_left hqp]
      obtain ⟨c, hc, h4⟩ := hfm
      obtain ⟨hcw, hc'⟩ := mirrorBoard_legal.1 hc
      refine ⟨w - 1 - c, hc', ?_⟩
      rcases h4 with h4 | hf'
      · left
        have h4m : (mirrorBoard w (b.drop q (w - 1 - c))).Four w h q :=
          four_congr (mirrorBoard_drop_eq hcw) ((mirrorBoard_fits hf).drop hc) h4
        exact mirrorBoard_four_imp h4m
      · right
        have hf'' : Forces w h p n q.other (mirrorBoard w (b.drop q (w - 1 - c))) :=
          forces_congr n q.other _ _ (mirrorBoard_drop_eq hcw)
            ((mirrorBoard_fits hf).drop hc) (mirrorBoard_fits (hf.drop hc')) hf'
        exact ih q.other (b.drop q (w - 1 - c)) (hf.drop hc') hf''
    · next hqp =>
      rw [ite_eq_right hqp]
      intro c hc
      have hcw : c < w := hc.1
      have hcm : (mirrorBoard w b).Legal w h (w - 1 - c) :=
        mirrorBoard_legal.2 ⟨by omega, by rwa [show w - 1 - (w - 1 - c) = c by omega]⟩
      obtain ⟨h4, hf'⟩ := hfm (w - 1 - c) hcm
      have hdeq : ∀ x, x < w → ((mirrorBoard w b).drop q (w - 1 - c)) x = mirrorBoard w (b.drop q c) x := by
        intro x hx
        have h := mirrorBoard_drop_eq (b := b) (p := q) (c := w - 1 - c) (by omega) x hx
        rwa [show w - 1 - (w - 1 - c) = c by omega] at h
      refine ⟨fun h4b => h4 ?_, ?_⟩
      · have h4m : (mirrorBoard w (b.drop q c)).Four w h q := by
          have h4inv : (mirrorBoard w (mirrorBoard w (b.drop q c))).Four w h q :=
            four_congr (fun x hx => (mirrorBoard_inv x hx).symm) (hf.drop hc) h4b
          exact mirrorBoard_four_imp h4inv
        exact four_congr (fun x hx => (hdeq x hx).symm) (mirrorBoard_fits (hf.drop hc)) h4m
      · have hf'' : Forces w h p n q.other (mirrorBoard w (b.drop q c)) :=
          forces_congr n q.other _ _ hdeq ((mirrorBoard_fits hf).drop hcm)
            (mirrorBoard_fits (hf.drop hc)) hf'
        exact ih q.other (b.drop q c) (hf.drop hc) hf''

private theorem forces_mirrorBoard {w h : Nat} {p : Player} {n : Nat} {q : Player} {b : Board}
    (hf : Fits w h b) : Forces w h p n q (mirrorBoard w b) ↔ Forces w h p n q b :=
  ⟨forces_mirrorBoard_imp n q b hf, fun hb => by
    have h1 : Forces w h p n q (mirrorBoard w (mirrorBoard w b)) :=
      forces_congr n q b _ (fun x hx => (mirrorBoard_inv x hx).symm) hf (mirrorBoard_fits (mirrorBoard_fits hf)) hb
    exact forces_mirrorBoard_imp n q (mirrorBoard w b) (mirrorBoard_fits hf) h1⟩

private theorem holds_mirrorBoard {w h : Nat} {win : Bool} {p : Player} {b : Board}
    (hf : Fits w h b) (hm : Holds w h win p (mirrorBoard w b)) : Holds w h win p b := by
  unfold Holds at hm ⊢
  rw [empties_mirrorBoard] at hm
  cases win with
  | true =>
    rw [ite_eq_left rfl] at hm ⊢
    exact (forces_mirrorBoard hf).1 hm
  | false =>
    rw [ite_eq_right (by simp)] at hm ⊢
    exact fun h => hm ((forces_mirrorBoard hf).2 h)

private theorem eqColsRevAux_get {a b : Array ColBand} {w : Nat} :
    ∀ n, eqColsRevAux a b w n = true →
      ∀ c, c < n → ∃ (h1 : c < a.size) (h2 : w - 1 - c < b.size), a[c] = b[w - 1 - c] := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    unfold eqColsRevAux at h
    split at h
    · next h1 =>
      split at h
      · next h2 =>
        rw [both_iff, beq_iff_eq] at h
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
        · exact ih h.2 c hlt
        · exact ⟨h1, h2, h.1⟩
      · simp at h
    · simp at h

private theorem bandInv_mirrorBoard {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo mineTop oppTop : Nat} {cols : Array ColBand} {st : BandState}
    (hinv : BandInv w K T m p b { mineLo, oppLo, mineTop, oppTop, cols, replies := [] })
    (hml : st.mineLo = mirrorMask (K + 3) w mineLo)
    (hol : st.oppLo = mirrorMask (K + 3) w oppLo)
    (hmt : st.mineTop = mirrorMask (T + 3) w mineTop)
    (hot : st.oppTop = mirrorMask (T + 3) w oppTop)
    (hcols : eqColsRev w st.cols cols = true) :
    BandInv w K T m p (mirrorBoard w b) st := by
  simp only [eqColsRev, both_iff, beq_iff] at hcols
  obtain ⟨hsz_st, hsz_c, hrev⟩ := hcols
  refine ⟨mirrorBoard_fits hinv.fits, hsz_st, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro c r hr
    rw [hml, testBit_mirrorMask hr, mirrorBoard_has]
    by_cases hcw : c < w
    · simp only [hcw, ite_true, true_and]; exact hinv.mineLo (w - 1 - c) r hr
    · simp [hcw]
  · intro c r hr
    rw [hol, testBit_mirrorMask hr, mirrorBoard_has]
    by_cases hcw : c < w
    · simp only [hcw, ite_true, true_and]; exact hinv.oppLo (w - 1 - c) r hr
    · simp [hcw]
  · intro c r hr
    rw [hmt, testBit_mirrorMask hr, mirrorBoard_has]
    by_cases hcw : c < w
    · simp only [hcw, ite_true, true_and]; exact hinv.mineTop (w - 1 - c) r hr
    · simp [hcw]
  · intro c r hr
    rw [hot, testBit_mirrorMask hr, mirrorBoard_has]
    by_cases hcw : c < w
    · simp only [hcw, ite_true, true_and]; exact hinv.oppTop (w - 1 - c) r hr
    · simp [hcw]
  · intro c hc
    have hcw : c < w := hsz_st ▸ hc
    obtain ⟨h1, h2, hget⟩ := eqColsRevAux_get w hrev c hcw
    rw [hget]
    have hmc := hinv.colMode (w - 1 - c) h2
    have hlen : (mirrorBoard w b c).length = (b (w - 1 - c)).length := by
      simp [mirrorBoard, hcw]
    cases hcx : cols[w - 1 - c]'h2 with
    | low r' => simp only [hcx] at hmc ⊢; rw [hlen]; exact hmc
    | midEven =>
      simp only [hcx] at hmc ⊢
      rw [hlen, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2⟩⟩
    | midOdd =>
      simp only [hcx] at hmc ⊢
      rw [hlen, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2⟩⟩
    | midUsed =>
      simp only [hcx] at hmc ⊢
      rw [hlen, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2⟩⟩
    | top t' => simp only [hcx] at hmc ⊢; rw [hlen]; exact hmc
  · intro c r hr1 hr2 hh
    obtain ⟨hcw, hh'⟩ := mirrorBoard_has.1 hh
    obtain ⟨s, hs, hps⟩ := hinv.mid_above (w - 1 - c) r hr1 hr2 hh'
    exact ⟨s, hs, mirrorBoard_has.2 ⟨hcw, hps⟩⟩
  · intro c r hr1 hr2 hpk hmod hh
    obtain ⟨hcw, hpk'⟩ := mirrorBoard_has.1 hpk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    exact hinv.mid_even (w - 1 - c) r hr1 hr2 hpk' hmod hh'
  · intro c hqk hh
    obtain ⟨hcw, hqk'⟩ := mirrorBoard_has.1 hqk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    exact hinv.mid_odd (w - 1 - c) hqk' hh'

private theorem band_step_ih {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable}
    {b2 : Board} {j mineLo oppLo mineTop oppTop : Nat} {cols : Array ColBand}
    (hmatch : checkStateMatchOrMirror w K T tbl j mineLo oppLo mineTop oppTop cols = true)
    (hinv : BandInv w K T m p b2 { mineLo, oppLo, mineTop, oppTop, cols, replies := [] })
    (hnp : ¬b2.Four w (K + 2 * m + T) p)
    (hIH : ∀ b' j' st', empties (K + 2 * m + T) b' w = empties (K + 2 * m + T) b2 w →
      tbl.get? j' = some st' → BandInv w K T m p b' st' → ¬b'.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b') :
    Holds w (K + 2 * m + T) win p b2 := by
  unfold checkStateMatchOrMirror at hmatch
  cases hg : tbl.get? j with
  | none => simp [hg] at hmatch
  | some st =>
    simp only [hg, Bool.or_eq_true, both_iff, beq_iff] at hmatch
    rcases hmatch with ⟨hml, hol, hmt, hot, hcols⟩ | ⟨hml, hol, hmt, hot, hcols⟩
    · have hcols' : st.cols = cols := beq_iff_eq.1 hcols
      refine hIH b2 j st rfl hg ?_ hnp
      exact ⟨hinv.fits, hcols' ▸ hinv.size, hml ▸ hinv.mineLo, hol ▸ hinv.oppLo,
        hmt ▸ hinv.mineTop, hot ▸ hinv.oppTop, fun c hc => by
          have hc' : c < cols.size := hcols' ▸ hc
          have h := hinv.colMode c hc'
          simpa [hcols'] using h,
        hinv.mid_above, hinv.mid_even, hinv.mid_odd⟩
    · refine holds_mirrorBoard hinv.fits ?_
      refine hIH (mirrorBoard w b2) j st empties_mirrorBoard hg
        (bandInv_mirrorBoard hinv hml hol hmt hot hcols)
        (fun h4 => hnp (mirrorBoard_four_imp h4))

private theorem testBit_colEvenBits {T c : Nat} :
    ∀ fuel r0 x y, y ≤ T + 3 → T ≤ r0 + 2 * fuel →
      ((colEvenBits T c fuel r0).testBit (bit (T + 3) x y) = true ↔
        x = c ∧ 3 + r0 ≤ y ∧ y < 3 + T ∧ (y - (3 + r0)) % 2 = 0) := by
  intro fuel
  induction fuel with
  | zero =>
    intro r0 x y _ hfuel
    simp only [colEvenBits, Nat.zero_testBit, Bool.false_eq_true, false_iff]
    omega
  | succ fuel ih =>
    intro r0 x y hy hfuel
    unfold colEvenBits
    by_cases hlt : r0 < T
    · rw [ite_eq_left hlt, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow,
        decide_eq_true_eq, bit_inj (by omega) hy, ih (r0 + 2) x y hy (by omega)]
      constructor
      · rintro (⟨rfl, rfl⟩ | ⟨rfl, h1, h2, h3⟩)
        · exact ⟨rfl, by omega, by omega, by omega⟩
        · exact ⟨rfl, by omega, h2, by omega⟩
      · rintro ⟨rfl, h1, h2, h3⟩
        by_cases ey : y = 3 + r0
        · exact .inl ⟨rfl, ey.symm⟩
        · exact .inr ⟨rfl, by omega, h2, by omega⟩
    · rw [ite_eq_right hlt]
      simp only [Nat.zero_testBit, Bool.false_eq_true, false_iff]
      omega

private theorem testBit_topEvenFill {T : Nat} {cols : Array ColBand} :
    ∀ n c r, r < T → c < n → (hc : c < cols.size) →
      (match cols[c] with
        | .midEven | .midUsed => r % 2 = 0
        | .top t => t ≤ r ∧ (r - t) % 2 = 0
        | _ => False) →
      (topEvenFill T cols n).testBit (bit (T + 3) c (3 + r)) = true := by
  intro n
  induction n with
  | zero => intro c _ _ hlt; omega
  | succ n ih =>
    intro c r hr hcn hc hmode
    unfold topEvenFill
    by_cases e : c = n
    · subst e
      rw [dite_eq_left hc]
      cases hcc : cols[c] with
      | midEven =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colEvenBits T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega, by omega⟩
      | midUsed =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colEvenBits T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega, by omega⟩
      | top t =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colEvenBits T t c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega, by omega⟩
      | low _ => simp [hcc] at hmode
      | midOdd => simp [hcc] at hmode
    · have hih := ih c r hr (by omega) hc hmode
      split
      · cases cols[n] <;> simp [Nat.testBit_or, hih]
      · exact hih

private theorem colsAllEvenTop_get {T : Nat} {cols : Array ColBand} :
    ∀ n, colsAllEvenTop T cols n = true →
      ∀ c, c < n → ∃ hc : c < cols.size,
        match cols[c] with
        | .midEven | .midUsed => True
        | .top t => t ≤ T ∧ (T - t) % 2 = 0
        | _ => False := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    unfold colsAllEvenTop at h
    split at h
    · next hn =>
      rw [both_iff] at h
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
      · exact ih h.1 c hlt
      · refine ⟨hn, ?_⟩
        have h2 := h.2
        cases hcn : cols[c] with
        | midEven => simp
        | midUsed => simp
        | top t =>
          simp only [hcn, both_iff, Nat.ble_eq, beq_iff] at h2
          exact ⟨h2.1, h2.2⟩
        | low _ => simp [hcn] at h2
        | midOdd => simp [hcn] at h2
    · simp at h

private theorem topClaimEven_sound {w K T m : Nat} {p : Player} {b : Board} {st : BandState}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hinv : BandInv w K T m p b st) (hnp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLo w K st.mineLo st.oppLo = true)
    (htce : checkTopClaimEven w K T st = true) :
    Holds w (K + 2 * m + T) false p b := by
  simp only [checkTopClaimEven, both_iff, beq_iff] at htce
  obtain ⟨hTev, hall, hqtAll⟩ := htce
  change T % 2 = 0 at hTev
  let oppTopAll := st.oppTop ||| topEvenFill T st.cols w
  have key : ∀ n (b' : Board), empties (K + 2 * m + T) b' w = n →
      Fits w (K + 2 * m + T) b' →
      (∀ c r, r ≤ K + 3 → (st.mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b'.Has p c r)) →
      (∀ c r, r ≤ K + 3 → (st.oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b'.Has p.other c r)) →
      (∀ c r, 3 ≤ r → r < 3 + T → b'.Has p.other c (K + 2 * m + (r - 3)) →
        oppTopAll.testBit (bit (T + 3) c r) = true) →
      (∀ c, c < w →
        K ≤ (b' c).length ∧ (K + 2 * m + T - (b' c).length) % 2 = 0 ∧
        ((b' c).length < K + 2 * m → b'.Has p c ((b' c).length - 1)) ∧
        (∀ r, (b' c).length ≤ K + 2 * m + r → r < T → r % 2 = 0 →
          oppTopAll.testBit (bit (T + 3) c (3 + r)) = true)) →
      (∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c r → ∃ s, r = s + 1 ∧ b'.Has p c s) →
      (∀ c r, K ≤ r → r < K + 2 * m → b'.Has p c (K - 1) → (r - K) % 2 = 1 → ¬b'.Has p.other c r) →
      (∀ c, b'.Has p.other c (K - 1) → ¬b'.Has p.other c K) →
      ¬b'.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) false p b' := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b' hn hfits hml hol hot hcol hma hme hmo hnp'
      refine Holds.step (fun h => by simp at h) (fun c hleg => ?_)
      have hcc := hcol c hleg.1
      have hlen_lt : (b' c).length < K + 2 * m + T := hleg.2
      have hlen2 : (b' c).length + 2 ≤ K + 2 * m + T := by omega
      have hfits1 := hfits.drop (p := p.other) hleg
      have hnp1 : ¬(b'.drop p.other c).Four w (K + 2 * m + T) p :=
        not_four_drop (player_ne_other p) hnp'
      have hml1 : ∀ x y, y ≤ K + 3 →
          (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p x y) := by
        intro x y hy; rw [hml x y hy, has_drop]; simp [player_ne_other p]
      have hol1 : ∀ x y, y ≤ K + 3 →
          (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p.other x y) := by
        intro x y hy
        rw [hol x y hy, has_drop]
        constructor
        · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
        · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
          · exact ⟨h1, h2⟩
          · omega
      have hot1 : ∀ x y, 3 ≤ y → y < 3 + T →
          (b'.drop p.other c).Has p.other x (K + 2 * m + (y - 3)) →
          oppTopAll.testBit (bit (T + 3) x y) = true := by
        intro x y hy1 hy2 hh
        rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
        · exact hot x y hy1 hy2 hh'
        · have hyr : y = 3 + (y - 3) := by omega
          rw [hyr]
          exact hcc.2.2.2 (y - 3) (by omega) (by omega) (by omega)
      have hma1 : ∀ x y, K ≤ y → y < K + 2 * m → (b'.drop p.other c).Has p.other x y →
          ∃ s, y = s + 1 ∧ (b'.drop p.other c).Has p x s := by
        intro x y hy1 hy2 hh
        rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
        · obtain ⟨s, hs, hps⟩ := hma x y hy1 hy2 hh'
          exact ⟨s, hs, has_drop.2 (.inl hps)⟩
        · exact ⟨(b' x).length - 1, by omega, has_drop.2 (.inl (hcc.2.2.1 hy2))⟩
      have hme1 : ∀ x y, K ≤ y → y < K + 2 * m → (b'.drop p.other c).Has p x (K - 1) →
          (y - K) % 2 = 1 → ¬(b'.drop p.other c).Has p.other x y := by
        intro x y hy1 hy2 hpk hmod hh
        have hpk' : b'.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
        rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
        · exact hme x y hy1 hy2 hpk' hmod hh'
        · omega
      have hmo1 : ∀ x, (b'.drop p.other c).Has p.other x (K - 1) → ¬(b'.drop p.other c).Has p.other x K := by
        intro x hqk hh
        have hqk' : b'.Has p.other x (K - 1) := by
          rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
          · exact h
          · omega
        rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
        · exact hmo x hqk' hh'
        · have hpK1 : b'.Has p x (K - 1) := by
            have := hcc.2.2.1 (by omega)
            rwa [show (b' x).length - 1 = K - 1 by omega] at this
          exact not_has_both hpK1 hqk'
      refine ⟨quiet_band_sound hK hm hfits1 hml1 hol1 hot1 hma1 hme1 hmo1 hnp1 hql hqtAll, ?_⟩
      have hleg2 : (b'.drop p.other c).Legal w (K + 2 * m + T) c :=
        ⟨hleg.1, by rw [length_drop_same]; omega⟩
      right
      refine ⟨c, hleg2, ?_⟩
      by_cases hwin4 : ((b'.drop p.other c).drop p c).Four w (K + 2 * m + T) p
      · exact .inl hwin4
      · right
        have hemp1 := empties_drop (p := p.other) hleg
        have hemp2 := empties_drop (p := p) hleg2
        refine ih _ (by omega) ((b'.drop p.other c).drop p c) rfl (hfits1.drop hleg2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ hwin4
        · intro x y hy
          rw [hml1 x y hy, has_drop (b := b'.drop p.other c)]
          constructor
          · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
          · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
            · exact ⟨h1, h2⟩
            · rw [length_drop_same] at h3; omega
        · intro x y hy; rw [hol1 x y hy, has_drop (b := b'.drop p.other c)]; simp [player_other_ne p]
        · intro x y hy1 hy2 hh
          have hh1 : (b'.drop p.other c).Has p.other x (K + 2 * m + (y - 3)) :=
            (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
          exact hot1 x y hy1 hy2 hh1
        · intro x hx
          by_cases ex : x = c
          · subst ex
            rw [length_drop_same, length_drop_same]
            refine ⟨by omega, by omega, fun _ => ?_, fun r hr1 hr2 hr3 =>
              hcc.2.2.2 r (by omega) hr2 hr3⟩
            rw [has_drop]
            right
            exact ⟨rfl, rfl, by rw [length_drop_same]; omega⟩
          · have hcx := hcol x hx
            rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex]
            refine ⟨hcx.1, hcx.2.1, fun hlt =>
              has_drop.2 (.inl (has_drop.2 (.inl (hcx.2.2.1 hlt)))),
              hcx.2.2.2⟩
        · intro x y hy1 hy2 hh
          have hh1 : (b'.drop p.other c).Has p.other x y :=
            (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
          obtain ⟨s, hs, hps⟩ := hma1 x y hy1 hy2 hh1
          exact ⟨s, hs, has_drop.2 (.inl hps)⟩
        · intro x y hy1 hy2 hpk hmod hh
          have hh1 : (b'.drop p.other c).Has p.other x y :=
            (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
          rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
          · exact hme1 x y hy1 hy2 hpk1 hmod hh1
          · rw [length_drop_same] at hlen; omega
        · intro x hqk hh
          have hh1 : (b'.drop p.other c).Has p.other x K :=
            (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
          have hqk1 : (b'.drop p.other c).Has p.other x (K - 1) :=
            (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
          exact hmo1 x hqk1 hh1
  refine key (empties (K + 2 * m + T) b w) b rfl hinv.fits hinv.mineLo hinv.oppLo ?_ ?_
    hinv.mid_above hinv.mid_even hinv.mid_odd hnp
  · intro c r hr1 hr2 hh
    rw [Nat.testBit_or, Bool.or_eq_true]
    left
    exact (hinv.oppTop c r (by omega)).2 ⟨hr1, hr2, hh⟩
  · intro c hcw
    obtain ⟨hc, hmode⟩ := colsAllEvenTop_get w hall c hcw
    have hmc := hinv.colMode c hc
    cases hcc : st.cols[c] with
    | midEven =>
      simp only [hcc] at hmc hmode
      refine ⟨hmc.1, by omega, fun _ => hmc.2.2.2.2, fun r _ hr2 hr3 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topEvenFill w c r hr2 hcw hc (by simp [hcc, hr3])
    | midUsed =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, by omega, fun _ => hmc.2.2.2.2, fun r _ hr2 hr3 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topEvenFill w c r hr2 hcw hc (by simp [hcc, hr3])
    | top t =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, by omega, fun hlt => by omega, fun r hr1 hr2 hr3 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topEvenFill w c r hr2 hcw hc (by simp [hcc]; omega)
    | low _ => simp [hcc] at hmode
    | midOdd => simp [hcc] at hmode

private theorem testBit_colAllBits {T c : Nat} :
    ∀ fuel r0 x y, y ≤ T + 3 → T ≤ r0 + fuel →
      ((colAllBits T c fuel r0).testBit (bit (T + 3) x y) = true ↔
        x = c ∧ 3 + r0 ≤ y ∧ y < 3 + T) := by
  intro fuel
  induction fuel with
  | zero =>
    intro r0 x y _ hf
    simp only [colAllBits, Nat.zero_testBit, Bool.false_eq_true, false_iff]
    omega
  | succ fuel ih =>
    intro r0 x y hy hf
    unfold colAllBits
    by_cases hlt : r0 < T
    · rw [ite_eq_left hlt, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow,
        decide_eq_true_eq, bit_inj (by omega) hy, ih (r0 + 1) x y hy (by omega)]
      constructor
      · rintro (⟨rfl, rfl⟩ | ⟨rfl, h1, h2⟩)
        · exact ⟨rfl, by omega, by omega⟩
        · exact ⟨rfl, by omega, h2⟩
      · rintro ⟨rfl, h1, h2⟩
        by_cases ey : y = 3 + r0
        · exact .inl ⟨rfl, ey.symm⟩
        · exact .inr ⟨rfl, by omega, h2⟩
    · rw [ite_eq_right hlt]
      simp only [Nat.zero_testBit, Bool.false_eq_true, false_iff]
      omega

private theorem testBit_topAllFill {T : Nat} {cols : Array ColBand} :
    ∀ n c r, r < T → c < n → (hc : c < cols.size) →
      (match cols[c] with
        | .midEven | .midOdd | .midUsed => True
        | .top t => t ≤ r
        | .low _ => False) →
      (topAllFill T cols n).testBit (bit (T + 3) c (3 + r)) = true := by
  intro n
  induction n with
  | zero => intro c _ _ hlt; omega
  | succ n ih =>
    intro c r hr hcn hc hmode
    unfold topAllFill
    by_cases e : c = n
    · subst e
      rw [dite_eq_left hc]
      cases hcc : cols[c] with
      | midEven =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | midOdd =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | midUsed =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | top t =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits T t c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | low _ => simp [hcc] at hmode
    · have hih := ih c r hr (by omega) hc hmode
      split
      · cases cols[n] <;> simp [Nat.testBit_or, hih]
      · exact hih

private theorem colsAllPastLo_get {T : Nat} {cols : Array ColBand} :
    ∀ n, colsAllPastLo T cols n = true →
      ∀ c, c < n → ∃ hc : c < cols.size,
        match cols[c] with
        | .midEven | .midOdd | .midUsed => True
        | .top t => t ≤ T
        | .low _ => False := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    unfold colsAllPastLo at h
    split at h
    · next hn =>
      rw [both_iff] at h
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
      · exact ih h.1 c hlt
      · refine ⟨hn, ?_⟩
        have h2 := h.2
        cases hcn : cols[c] with
        | midEven => simp
        | midOdd => simp
        | midUsed => simp
        | top t =>
          simp only [hcn, Nat.ble_eq] at h2
          exact h2
        | low _ => simp [hcn] at h2
    · simp at h

private theorem topQuietAll_sound {w K T m : Nat} {p : Player} {b : Board} {st : BandState}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hinv : BandInv w K T m p b st) (hnp : ¬b.Four w (K + 2 * m + T) p)
    (htqa : checkTopQuietAll w K T st = true) :
    Holds w (K + 2 * m + T) false p b := by
  simp only [checkTopQuietAll, both_iff] at htqa
  obtain ⟨hall, hqlAll, hqtAll⟩ := htqa
  let oppTopAll := st.oppTop ||| topAllFill T st.cols w
  have key : ∀ n (b' : Board), empties (K + 2 * m + T) b' w = n →
      Fits w (K + 2 * m + T) b' →
      (∀ c r, r ≤ K + 3 → (st.mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b'.Has p c r)) →
      (∀ c r, r ≤ K + 3 → (st.oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b'.Has p.other c r)) →
      (∀ c r, 3 ≤ r → r < 3 + T → b'.Has p.other c (K + 2 * m + (r - 3)) →
        oppTopAll.testBit (bit (T + 3) c r) = true) →
      (∀ c, c < w →
        K ≤ (b' c).length ∧
        ((b' c).length < K + 2 * m → b'.Has p c ((b' c).length - 1)) ∧
        (∀ r, (b' c).length ≤ K + 2 * m + r → r < T →
          oppTopAll.testBit (bit (T + 3) c (3 + r)) = true)) →
      (∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c r → ∃ s, r = s + 1 ∧ b'.Has p c s) →
      (∀ c, b'.Has p.other c (K - 1) → ¬b'.Has p.other c K) →
      ¬b'.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) false p b' := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b' hn hfits hml hol hot hcol hma hmo hnp'
      refine Holds.step (fun h => by simp at h) (fun c hleg => ?_)
      have hcc := hcol c hleg.1
      have hlen_lt : (b' c).length < K + 2 * m + T := hleg.2
      have hfits1 := hfits.drop (p := p.other) hleg
      have hnp1 : ¬(b'.drop p.other c).Four w (K + 2 * m + T) p :=
        not_four_drop (player_ne_other p) hnp'
      have hml1 : ∀ x y, y ≤ K + 3 →
          (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p x y) := by
        intro x y hy; rw [hml x y hy, has_drop]; simp [player_ne_other p]
      have hol1 : ∀ x y, y ≤ K + 3 →
          (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p.other x y) := by
        intro x y hy
        rw [hol x y hy, has_drop]
        constructor
        · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
        · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
          · exact ⟨h1, h2⟩
          · omega
      have hot1 : ∀ x y, 3 ≤ y → y < 3 + T →
          (b'.drop p.other c).Has p.other x (K + 2 * m + (y - 3)) →
          oppTopAll.testBit (bit (T + 3) x y) = true := by
        intro x y hy1 hy2 hh
        rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
        · exact hot x y hy1 hy2 hh'
        · have hyr : y = 3 + (y - 3) := by omega
          rw [hyr]
          exact hcc.2.2 (y - 3) (by omega) (by omega)
      have hma1 : ∀ x y, K ≤ y → y < K + 2 * m → (b'.drop p.other c).Has p.other x y →
          ∃ s, y = s + 1 ∧ (b'.drop p.other c).Has p x s := by
        intro x y hy1 hy2 hh
        rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
        · obtain ⟨s, hs, hps⟩ := hma x y hy1 hy2 hh'
          exact ⟨s, hs, has_drop.2 (.inl hps)⟩
        · exact ⟨(b' x).length - 1, by omega, has_drop.2 (.inl (hcc.2.1 hy2))⟩
      have hmo1 : ∀ x, (b'.drop p.other c).Has p.other x (K - 1) → ¬(b'.drop p.other c).Has p.other x K := by
        intro x hqk hh
        have hqk' : b'.Has p.other x (K - 1) := by
          rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
          · exact h
          · omega
        rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
        · exact hmo x hqk' hh'
        · have hpK1 : b'.Has p x (K - 1) := by
            have := hcc.2.1 (by omega)
            rwa [show (b' x).length - 1 = K - 1 by omega] at this
          exact not_has_both hpK1 hqk'
      refine ⟨quiet_band_all_sound hK hm hfits1 hml1 hol1 hot1 hma1 hmo1 hnp1 hqlAll hqtAll, ?_⟩
      -- Reply in `c` if `c` still has room, else reply in ANY remaining legal column `d`, else draw!
      have stepReply : ∀ d, (b'.drop p.other c).Legal w (K + 2 * m + T) d →
          ((b' c).length + 1 < K + 2 * m + T → d = c) →
          ((b'.drop p.other c).drop p d).Four w (K + 2 * m + T) p ∨
            Holds w (K + 2 * m + T) false p ((b'.drop p.other c).drop p d) := by
        intro d hleg2 hdc
        by_cases hwin4 : ((b'.drop p.other c).drop p d).Four w (K + 2 * m + T) p
        · exact .inl hwin4
        · right
          have hemp1 := empties_drop (p := p.other) hleg
          have hemp2 := empties_drop (p := p) hleg2
          have hcd_len : K ≤ ((b'.drop p.other c) d).length := by
            by_cases edc : d = c
            · subst edc; rw [length_drop_same]; omega
            · rw [length_drop_ne _ _ edc]; exact (hcol d hleg2.1).1
          refine ih _ (by omega) ((b'.drop p.other c).drop p d) rfl (hfits1.drop hleg2) ?_ ?_ ?_ ?_ ?_ ?_ hwin4
          · intro x y hy
            rw [hml1 x y hy, has_drop (b := b'.drop p.other c)]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
              · exact ⟨h1, h2⟩
              · omega
          · intro x y hy; rw [hol1 x y hy, has_drop (b := b'.drop p.other c)]; simp [player_other_ne p]
          · intro x y hy1 hy2 hh
            have hh1 : (b'.drop p.other c).Has p.other x (K + 2 * m + (y - 3)) :=
              (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            exact hot1 x y hy1 hy2 hh1
          · intro x hx
            by_cases ex : x = d
            · subst ex
              rw [length_drop_same]
              refine ⟨by omega, fun _ => ?_, fun r hr1 hr2 => ?_⟩
              · rw [has_drop]
                right
                exact ⟨rfl, rfl, by omega⟩
              · by_cases edc : x = c
                · subst edc
                  rw [length_drop_same] at hr1
                  exact hcc.2.2 r (by omega) hr2
                · rw [length_drop_ne _ _ edc] at hr1
                  exact (hcol x hx).2.2 r (by omega) hr2
            · rw [length_drop_ne _ _ ex]
              by_cases exc : x = c
              · subst exc
                rw [length_drop_same]
                have hfull_c : (b' x).length + 1 = K + 2 * m + T :=
                  Classical.byContradiction fun hne => ex (hdc (by omega)).symm
                refine ⟨by omega, fun hlt => by omega, fun r hr1 hr2 => by omega⟩
              · rw [length_drop_ne _ _ exc]
                have hcx := hcol x hx
                refine ⟨hcx.1, fun hlt => has_drop.2 (.inl (has_drop.2 (.inl (hcx.2.1 hlt)))), hcx.2.2⟩
          · intro x y hy1 hy2 hh
            have hh1 : (b'.drop p.other c).Has p.other x y :=
              (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            obtain ⟨s, hs, hps⟩ := hma1 x y hy1 hy2 hh1
            exact ⟨s, hs, has_drop.2 (.inl hps)⟩
          · intro x hqk hh
            have hh1 : (b'.drop p.other c).Has p.other x K :=
              (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            have hqk1 : (b'.drop p.other c).Has p.other x (K - 1) :=
              (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmo1 x hqk1 hh1
      by_cases hroom : (b' c).length + 1 < K + 2 * m + T
      · right
        have hleg2 : (b'.drop p.other c).Legal w (K + 2 * m + T) c :=
          ⟨hleg.1, by rw [length_drop_same]; exact hroom⟩
        exact ⟨c, hleg2, stepReply c hleg2 (fun _ => rfl)⟩
      · by_cases hany : ∃ d, (b'.drop p.other c).Legal w (K + 2 * m + T) d
        · right
          obtain ⟨d, hleg2⟩ := hany
          exact ⟨d, hleg2, stepReply d hleg2 (fun hr => absurd hr hroom)⟩
        · left
          exact ⟨rfl, fun d hleg2 => hany ⟨d, hleg2⟩⟩
  refine key (empties (K + 2 * m + T) b w) b rfl hinv.fits hinv.mineLo hinv.oppLo ?_ ?_
    hinv.mid_above hinv.mid_odd hnp
  · intro c r hr1 hr2 hh
    rw [Nat.testBit_or, Bool.or_eq_true]
    left
    exact (hinv.oppTop c r (by omega)).2 ⟨hr1, hr2, hh⟩
  · intro c hcw
    obtain ⟨hc, hmode⟩ := colsAllPastLo_get w hall c hcw
    have hmc := hinv.colMode c hc
    cases hcc : st.cols[c] with
    | midEven =>
      simp only [hcc] at hmc hmode
      refine ⟨hmc.1, fun _ => hmc.2.2.2.2, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topAllFill w c r hr2 hcw hc (by simp [hcc])
    | midOdd =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun _ => hmc.2.2.2.2, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topAllFill w c r hr2 hcw hc (by simp [hcc])
    | midUsed =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun _ => hmc.2.2.2.2, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topAllFill w c r hr2 hcw hc (by simp [hcc])
    | top t =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun hlt => by omega, fun r hr1 hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]
      right
      exact testBit_topAllFill w c r hr2 hcw hc (by simp [hcc]; omega)
    | low _ => simp [hcc] at hmode

private theorem four_of_mineLo {w K T m : Nat} {p : Player} {b : Board} {mineLo : Nat}
    (hb : Fits w (K + 2 * m + T) b)
    (hm : ∀ c r, r ≤ K + 3 → (mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b.Has p c r))
    (h4 : four (K + 3) mineLo = true) : b.Four w (K + 2 * m + T) p := by
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := four_iff.1 h4
  obtain ⟨c, r, hr, rfl⟩ := exists_bit (K + 3) i
  have k0 := (hm c r hr).1 h0
  have f0 := hb.has k0.2
  rcases hd with rfl | rfl | rfl | rfl
  · have k1 := (hm c (r + 1) (by omega)).1 (by rwa [bit_up])
    have k2 := (hm c (r + 2) (by omega)).1 (by rwa [show bit (K + 3) c (r + 2) = bit (K + 3) c r + 2 * 1 by rw [bit_up, bit_up]])
    have k3 := (hm c (r + 3) (by omega)).1 (by rwa [show bit (K + 3) c (r + 3) = bit (K + 3) c r + 3 * 1 by rw [bit_up, bit_up, bit_up]])
    refine ⟨c, f0.1, r, f0.2, .inr (.inl fun j hj => ?_)⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have k1 := (hm (c + 1) r hr).1 (by rwa [bit_right])
    have k2 := (hm (c + 2) r hr).1 (by rwa [show bit (K + 3) (c + 2) r = bit (K + 3) c r + 2 * (K + 3 + 1) by rw [bit_right, bit_right]; omega])
    have k3 := (hm (c + 3) r hr).1 (by rwa [show bit (K + 3) (c + 3) r = bit (K + 3) c r + 3 * (K + 3 + 1) by rw [bit_right, bit_right, bit_right]; omega])
    refine ⟨c, f0.1, r, f0.2, .inl fun j hj => ?_⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have k1 := (hm (c + 1) (r + 1) (by omega)).1 (by rwa [show bit (K + 3) (c + 1) (r + 1) = bit (K + 3) c r + (K + 3 + 2) by rw [bit_right, bit_up]; omega])
    have k2 := (hm (c + 2) (r + 2) (by omega)).1 (by rwa [show bit (K + 3) (c + 2) (r + 2) = bit (K + 3) c r + 2 * (K + 3 + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega])
    have k3 := (hm (c + 3) (r + 3) (by omega)).1 (by rwa [show bit (K + 3) (c + 3) (r + 3) = bit (K + 3) c r + 3 * (K + 3 + 2) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega])
    refine ⟨c, f0.1, r, f0.2, .inr (.inr (.inl fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2
  · have hspare : ∀ c', mineLo.testBit (bit (K + 3) c' (K + 3)) = true → False := fun c' hc => by
      have := ((hm c' (K + 3) (Nat.le_refl _)).1 hc).1; omega
    match r, hr, h0, h1, h2, h3, k0, f0 with
    | 0, _, _, h1, _, _, _, _ =>
      rw [show bit (K + 3) c 0 + (K + 3) = bit (K + 3) c (K + 3) by simp [bit]] at h1
      exact (hspare _ h1).elim
    | 1, _, _, _, h2, _, _, _ =>
      rw [show bit (K + 3) c 1 + 2 * (K + 3) = bit (K + 3) (c + 1) (K + 3) by simp [bit, Nat.add_mul]; omega] at h2
      exact (hspare _ h2).elim
    | 2, _, _, _, _, h3, _, _ =>
      rw [show bit (K + 3) c 2 + 3 * (K + 3) = bit (K + 3) (c + 2) (K + 3) by simp [bit, Nat.add_mul]; omega] at h3
      exact (hspare _ h3).elim
    | r + 3, hr, _, h1, h2, h3, k0, f0 =>
      have k1 := (hm (c + 1) (r + 2) (by omega)).1 (by rwa [show bit (K + 3) (c + 1) (r + 2) = bit (K + 3) c (r + 3) + (K + 3) by simp [bit, Nat.add_mul]; omega])
      have k2 := (hm (c + 2) (r + 1) (by omega)).1 (by rwa [show bit (K + 3) (c + 2) (r + 1) = bit (K + 3) c (r + 3) + 2 * (K + 3) by simp [bit, Nat.add_mul]; omega])
      have k3 := (hm (c + 3) r (by omega)).1 (by rwa [show bit (K + 3) (c + 3) r = bit (K + 3) c (r + 3) + 3 * (K + 3) by simp [bit, Nat.add_mul]; omega])
      refine ⟨c, f0.1, r, by omega, .inr (.inr (.inr fun j hj => ?_))⟩
      match j, hj with
      | 0, _ => exact k0.2 | 1, _ => exact k1.2 | 2, _ => exact k2.2 | 3, _ => exact k3.2

private theorem four_of_mineTop {w K T m : Nat} {p : Player} {b : Board} {mineTop : Nat}
    (hb : Fits w (K + 2 * m + T) b)
    (hm : ∀ c r, r ≤ T + 3 →
      (mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p c (K + 2 * m + (r - 3))))
    (h4 : four (T + 3) mineTop = true) : b.Four w (K + 2 * m + T) p := by
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := four_iff.1 h4
  obtain ⟨c, r, hr, rfl⟩ := exists_bit (T + 3) i
  have k0 := (hm c r hr).1 h0
  have f0 := hb.has k0.2.2
  rcases hd with rfl | rfl | rfl | rfl
  · have k1 := (hm c (r + 1) (by omega)).1 (by rwa [bit_up])
    have k2 := (hm c (r + 2) (by omega)).1 (by rwa [show bit (T + 3) c (r + 2) = bit (T + 3) c r + 2 * 1 by rw [bit_up, bit_up]])
    have k3 := (hm c (r + 3) (by omega)).1 (by rwa [show bit (T + 3) c (r + 3) = bit (T + 3) c r + 3 * 1 by rw [bit_up, bit_up, bit_up]])
    refine ⟨c, f0.1, K + 2 * m + (r - 3), f0.2, .inr (.inl fun j hj => ?_)⟩
    match j, hj with
    | 0, _ => exact k0.2.2
    | 1, _ => rw [show K + 2 * m + (r - 3) + 1 = K + 2 * m + (r + 1 - 3) by have := k0.1; omega]; exact k1.2.2
    | 2, _ => rw [show K + 2 * m + (r - 3) + 2 = K + 2 * m + (r + 2 - 3) by have := k0.1; omega]; exact k2.2.2
    | 3, _ => rw [show K + 2 * m + (r - 3) + 3 = K + 2 * m + (r + 3 - 3) by have := k0.1; omega]; exact k3.2.2
  · have k1 := (hm (c + 1) r hr).1 (by rwa [bit_right])
    have k2 := (hm (c + 2) r hr).1 (by rwa [show bit (T + 3) (c + 2) r = bit (T + 3) c r + 2 * (T + 3 + 1) by rw [bit_right, bit_right]; omega])
    have k3 := (hm (c + 3) r hr).1 (by rwa [show bit (T + 3) (c + 3) r = bit (T + 3) c r + 3 * (T + 3 + 1) by rw [bit_right, bit_right, bit_right]; omega])
    refine ⟨c, f0.1, K + 2 * m + (r - 3), f0.2, .inl fun j hj => ?_⟩
    match j, hj with
    | 0, _ => exact k0.2.2 | 1, _ => exact k1.2.2 | 2, _ => exact k2.2.2 | 3, _ => exact k3.2.2
  · have k1 := (hm (c + 1) (r + 1) (by omega)).1 (by rwa [show bit (T + 3) (c + 1) (r + 1) = bit (T + 3) c r + (T + 3 + 2) by rw [bit_right, bit_up]; omega])
    have k2 := (hm (c + 2) (r + 2) (by omega)).1 (by rwa [show bit (T + 3) (c + 2) (r + 2) = bit (T + 3) c r + 2 * (T + 3 + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega])
    have k3 := (hm (c + 3) (r + 3) (by omega)).1 (by rwa [show bit (T + 3) (c + 3) (r + 3) = bit (T + 3) c r + 3 * (T + 3 + 2) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega])
    refine ⟨c, f0.1, K + 2 * m + (r - 3), f0.2, .inr (.inr (.inl fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => exact k0.2.2
    | 1, _ => rw [show K + 2 * m + (r - 3) + 1 = K + 2 * m + (r + 1 - 3) by have := k0.1; omega]; exact k1.2.2
    | 2, _ => rw [show K + 2 * m + (r - 3) + 2 = K + 2 * m + (r + 2 - 3) by have := k0.1; omega]; exact k2.2.2
    | 3, _ => rw [show K + 2 * m + (r - 3) + 3 = K + 2 * m + (r + 3 - 3) by have := k0.1; omega]; exact k3.2.2
  · -- Down-diagonal: `r ≥ 3` already from `k0.1`!
    obtain ⟨r', rfl⟩ : ∃ r', r = r' + 3 := ⟨r - 3, by omega⟩
    have k1 := (hm (c + 1) (r' + 2) (by omega)).1 (by rwa [show bit (T + 3) (c + 1) (r' + 2) = bit (T + 3) c (r' + 3) + (T + 3) by simp [bit, Nat.add_mul]; omega])
    have k2 := (hm (c + 2) (r' + 1) (by omega)).1 (by rwa [show bit (T + 3) (c + 2) (r' + 1) = bit (T + 3) c (r' + 3) + 2 * (T + 3) by simp [bit, Nat.add_mul]; omega])
    have k3 := (hm (c + 3) r' (by omega)).1 (by rwa [show bit (T + 3) (c + 3) r' = bit (T + 3) c (r' + 3) + 3 * (T + 3) by simp [bit, Nat.add_mul]; omega])
    refine ⟨c, f0.1, K + 2 * m + (r' - 3), by omega, .inr (.inr (.inr fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => rw [show K + 2 * m + (r' - 3) + 3 - 0 = K + 2 * m + (r' + 3 - 3) by have := k3.1; omega]; exact k0.2.2
    | 1, _ => rw [show K + 2 * m + (r' - 3) + 3 - 1 = K + 2 * m + (r' + 2 - 3) by have := k3.1; omega]; exact k1.2.2
    | 2, _ => rw [show K + 2 * m + (r' - 3) + 3 - 2 = K + 2 * m + (r' + 1 - 3) by have := k3.1; omega]; exact k2.2.2
    | 3, _ => rw [show K + 2 * m + (r' - 3) + 3 - 3 = K + 2 * m + (r' - 3) by have := k3.1; omega]; exact k3.2.2

private theorem band_reply_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable}
    {b1 : Board} {mineLo oppLo mineTop oppTop : Nat} {cols1 : Array ColBand} {rep : BandReply}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hfits1 : Fits w (K + 2 * m + T) b1)
    (hsize1 : cols1.size = w)
    (hmineLo1 : ∀ c r, r ≤ K + 3 → (mineLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b1.Has p c r))
    (hoppLo1 : ∀ c r, r ≤ K + 3 → (oppLo.testBit (bit (K + 3) c r) = true ↔ r < K ∧ b1.Has p.other c r))
    (hmineTop1 : ∀ c r, r ≤ T + 3 →
      (mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b1.Has p c (K + 2 * m + (r - 3))))
    (hoppTop1 : ∀ c r, r ≤ T + 3 →
      (oppTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b1.Has p.other c (K + 2 * m + (r - 3))))
    (hmode1 : ∀ c (hc : c < cols1.size),
      match cols1[c] with
      | .low r => (b1 c).length = r ∧ r < K
      | .midEven =>
        K ≤ (b1 c).length ∧ (b1 c).length < K + 2 * m ∧ ((b1 c).length - K) % 2 = 0 ∧
        b1.Has p c (K - 1) ∧ b1.Has p c ((b1 c).length - 1)
      | .midOdd =>
        K < (b1 c).length ∧ (b1 c).length < K + 2 * m ∧ ((b1 c).length - K) % 2 = 1 ∧
        b1.Has p.other c (K - 1) ∧ b1.Has p c ((b1 c).length - 1)
      | .midUsed =>
        K + 2 ≤ (b1 c).length ∧ (b1 c).length < K + 2 * m ∧ ((b1 c).length - K) % 2 = 0 ∧
        b1.Has p.other c (K - 1) ∧ b1.Has p c ((b1 c).length - 1)
      | .top t => (b1 c).length = K + 2 * m + t ∧ t ≤ T)
    (hmid_above1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p.other c r → ∃ s, r = s + 1 ∧ b1.Has p c s)
    (hmid_even1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p c (K - 1) → (r - K) % 2 = 1 → ¬b1.Has p.other c r)
    (hmid_odd1 : ∀ c, b1.Has p.other c (K - 1) → ¬b1.Has p.other c K)
    (hrep : checkReplyAfter w K T win tbl mineLo oppLo mineTop oppTop cols1 rep = true)
    (hIH : ∀ b2 (j : Nat) st, empties (K + 2 * m + T) b2 w < empties (K + 2 * m + T) b1 w →
      tbl.get? j = some st → BandInv w K T m p b2 st → ¬b2.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b2) :
    (win = false ∧ ∀ d, ¬b1.Legal w (K + 2 * m + T) d) ∨
    ∃ d, b1.Legal w (K + 2 * m + T) d ∧ ((b1.drop p d).Four w (K + 2 * m + T) p ∨
      Holds w (K + 2 * m + T) win p (b1.drop p d)) := by
  cases rep with
  | winLow d =>
    simp only [checkReplyAfter] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | low r =>
        simp only [hcd] at hrep hmd
        split at hrep
        · next hrK =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, .inl ?_⟩
          refine four_of_mineLo (hfits1.drop hleg) (fun x y hy => ?_) hrep
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, hmineLo1 x y hy, Nat.testBit_two_pow,
            decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
          constructor
          · rintro (⟨h1, h2⟩ | ⟨rfl, rfl⟩)
            · exact ⟨h1, .inl h2⟩
            · exact ⟨hrK, .inr ⟨rfl, rfl, hmd.1.symm⟩⟩
          · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
            · exact .inl ⟨h1, h2⟩
            · exact .inr ⟨rfl, by omega⟩
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | winTop d =>
    simp only [checkReplyAfter] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | top t =>
        simp only [hcd] at hrep hmd
        split at hrep
        · next htT =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, .inl ?_⟩
          refine four_of_mineTop (hfits1.drop hleg) (fun x y hy => ?_) hrep
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, hmineTop1 x y hy, Nat.testBit_two_pow,
            decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
          constructor
          · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
            · exact ⟨h1, h2, .inl h3⟩
            · exact ⟨by omega, by omega, .inr ⟨rfl, rfl, by omega⟩⟩
          · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
            · exact .inl ⟨h1, h2, h3⟩
            · exact .inr ⟨rfl, by omega⟩
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playLow d j =>
    simp only [checkReplyAfter] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | low r =>
        simp only [hcd] at hrep hmd
        split at hrep
        · next hrK =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, ?_⟩
          by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
          · exact .inl hwin4
          · right
            have hemp := empties_drop (p := p) hleg
            refine band_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
            · intro x y hy
              rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, hmineLo1 x y hy, Nat.testBit_two_pow,
                decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
              constructor
              · rintro (⟨h1, h2⟩ | ⟨rfl, rfl⟩)
                · exact ⟨h1, .inl h2⟩
                · exact ⟨hrK, .inr ⟨rfl, rfl, hmd.1.symm⟩⟩
              · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                · exact .inl ⟨h1, h2⟩
                · exact .inr ⟨rfl, by omega⟩
            · intro x y hy
              rw [hoppLo1 x y hy, has_drop]
              simp [player_other_ne p]
            · intro x y hy
              rw [hmineTop1 x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
              · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                · exact ⟨h1, h2, h3⟩
                · omega
            · intro x y hy
              rw [hoppTop1 x y hy, has_drop]
              simp [player_other_ne p]
            · intro x hx
              have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = d
              · subst ex
                rw [Array.getElem_set_self]
                by_cases hlt : r + 1 < K
                · simp only [hlt, ite_true, length_drop_same, hmd.1]
                  exact ⟨trivial, trivial⟩
                · simp only [hlt, ite_false, length_drop_same, hmd.1]
                  have hr1 : r + 1 = K := by omega
                  refine ⟨by omega, by omega, by omega, ?_, ?_⟩
                  · rw [has_drop]; right; exact ⟨rfl, rfl, by omega⟩
                  · rw [has_drop]; right; exact ⟨rfl, rfl, by omega⟩
              · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
                have hmx := hmode1 x hx1
                cases hcx : cols1[x] with
                | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                | midEven =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | midOdd =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | midUsed =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
            · intro x y hy1 hy2 hh
              have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh'
              exact ⟨s, hs, has_drop.2 (.inl hps)⟩
            · intro x y hy1 hy2 hpk hmod hh
              have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              rcases has_drop.1 hpk with hpk' | ⟨_, rfl, hlen⟩
              · exact hmid_even1 x y hy1 hy2 hpk' hmod hh'
              · have := has_lt hh'; omega
            · intro x hqk hh
              have hh' : b1.Has p.other x K := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              have hqk' : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
              exact hmid_odd1 x hqk' hh'
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playTop d j =>
    simp only [checkReplyAfter] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | top t =>
        simp only [hcd] at hrep hmd
        split at hrep
        · next htT =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, ?_⟩
          by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
          · exact .inl hwin4
          · right
            have hemp := empties_drop (p := p) hleg
            refine band_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
            · intro x y hy
              rw [hmineLo1 x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
              · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                · exact ⟨h1, h2⟩
                · omega
            · intro x y hy
              rw [hoppLo1 x y hy, has_drop]
              simp [player_other_ne p]
            · intro x y hy
              rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, hmineTop1 x y hy, Nat.testBit_two_pow,
                decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
              constructor
              · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
                · exact ⟨h1, h2, .inl h3⟩
                · exact ⟨by omega, by omega, .inr ⟨rfl, rfl, by omega⟩⟩
              · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                · exact .inl ⟨h1, h2, h3⟩
                · exact .inr ⟨rfl, by omega⟩
            · intro x y hy
              rw [hoppTop1 x y hy, has_drop]
              simp [player_other_ne p]
            · intro x hx
              have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = d
              · subst ex
                rw [Array.getElem_set_self, length_drop_same, hmd.1]
                exact ⟨by omega, by omega⟩
              · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
                have hmx := hmode1 x hx1
                cases hcx : cols1[x] with
                | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                | midEven =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | midOdd =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | midUsed =>
                  simp only [hcx] at hmx ⊢
                  refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                    by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                    has_drop.2 (.inl hmx.2.2.2.1),
                    by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
                | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
            · intro x y hy1 hy2 hh
              have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh'
              exact ⟨s, hs, has_drop.2 (.inl hps)⟩
            · intro x y hy1 hy2 hpk hmod hh
              have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              rcases has_drop.1 hpk with hpk' | ⟨_, rfl, hlen⟩
              · exact hmid_even1 x y hy1 hy2 hpk' hmod hh'
              · omega
            · intro x hqk hh
              have hh' : b1.Has p.other x K := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
              have hqk' : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
              exact hmid_odd1 x hqk' hh'
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playMidOdd d jStay jExit =>
    simp only [checkReplyAfter] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midOdd =>
        simp only [hcd, both_iff] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, ?_⟩
        by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
        · exact .inl hwin4
        · right
          have hemp := empties_drop (p := p) hleg
          have hmineLo2 : ∀ x y, y ≤ K + 3 →
              (mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b1.drop p d).Has p x y) := by
            intro x y hy
            rw [hmineLo1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
              · exact ⟨h1, h2⟩
              · omega
          have hoppLo2 : ∀ x y, y ≤ K + 3 →
              (oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b1.drop p d).Has p.other x y) := by
            intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
          have hmineTop2 : ∀ x y, y ≤ T + 3 →
              (mineTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b1.drop p d).Has p x (K + 2 * m + (y - 3))) := by
            intro x y hy
            rw [hmineTop1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
            · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
              · exact ⟨h1, h2, h3⟩
              · omega
          have hoppTop2 : ∀ x y, y ≤ T + 3 →
              (oppTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b1.drop p d).Has p.other x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
          have hmid_above2 : ∀ x y, K ≤ y → y < K + 2 * m → (b1.drop p d).Has p.other x y →
              ∃ s, y = s + 1 ∧ (b1.drop p d).Has p x s := by
            intro x y hy1 hy2 hh
            have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh'
            exact ⟨s, hs, has_drop.2 (.inl hps)⟩
          have hmid_even2 : ∀ x y, K ≤ y → y < K + 2 * m → (b1.drop p d).Has p x (K - 1) →
              (y - K) % 2 = 1 → ¬(b1.drop p d).Has p.other x y := by
            intro x y hy1 hy2 hpk hmod hh
            have hh' : b1.Has p.other x y := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            rcases has_drop.1 hpk with hpk' | ⟨_, rfl, hlen⟩
            · exact hmid_even1 x y hy1 hy2 hpk' hmod hh'
            · omega
          have hmid_odd2 : ∀ x, (b1.drop p d).Has p.other x (K - 1) → ¬(b1.drop p d).Has p.other x K := by
            intro x hqk hh
            have hh' : b1.Has p.other x K := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            have hqk' : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmid_odd1 x hqk' hh'
          by_cases hstay : (b1 d).length + 1 < K + 2 * m
          · refine band_step_ih hrep.1 ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1],
              hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
              hmid_above2, hmid_even2, hmid_odd2⟩
            intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              refine ⟨by omega, by omega, by omega,
                has_drop.2 (.inl hmd.2.2.2.1),
                has_drop.2 (.inr ⟨rfl, rfl, by omega⟩)⟩
            · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
              have hmx := hmode1 x hx1
              cases hcx : cols1[x] with
              | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              | midEven =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midOdd =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midUsed =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
          · refine band_step_ih hrep.2 ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1],
              hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
              hmid_above2, hmid_even2, hmid_odd2⟩
            intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              exact ⟨by omega, Nat.zero_le _⟩
            · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
              have hmx := hmode1 x hx1
              cases hcx : cols1[x] with
              | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              | midEven =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midOdd =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midUsed =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1,
                  has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
      | _ => simp [hcd] at hrep
    · simp at hrep
  | drawEnd =>
    simp only [checkReplyAfter] at hrep
    rw [both_iff, Bool.not_eq_true'] at hrep
    left
    refine ⟨hrep.1, fun d hd => ?_⟩
    have hd1 : d < cols1.size := by have := hd.1; omega
    have hall : cols1[d] = .top T := by
      have h1 := hrep.2
      unfold allTopFull at h1
      rw [Array.all_eq_true] at h1
      exact beq_iff_eq.1 (h1 d hd1)
    have hmd := hmode1 d hd1
    rw [hall] at hmd
    have := hd.2
    omega
  | enterMidOdd _ => simp [checkReplyAfter] at hrep
  | midEvenStep _ => simp [checkReplyAfter] at hrep

theorem band_table_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (htbl : checkBandTable w K T win tbl = true) :
    ∀ n b (i : Nat) st, empties (K + 2 * m + T) b w = n →
      tbl.get? i = some st → BandInv w K T m p b st → ¬b.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b i st hn hget hinv hnp
    have hchk : checkBandState w K T win tbl st = true :=
      checkBandTree_lookup tbl.depth tbl.tree i st htbl hget
    simp only [checkBandState, both_iff, beq_iff] at hchk
    obtain ⟨hsize, hql, hqt, hrest⟩ := hchk
    rw [pick_iff] at hrest
    by_cases htce_case : both (Bool.not win) (checkTopClaimEven w K T st) = true
    · rw [both_iff, Bool.not_eq_true'] at htce_case
      rcases htce_case with ⟨rfl, htce⟩
      exact topClaimEven_sound hK hm hinv hnp hql htce
    have hrest2 : pick (both (Bool.not win) (checkTopQuietAll w K T st)) true
        (both (pick win (hasPlayable T st.cols) true) (checkAllCols w K T win tbl st w)) = true := by
      rcases hrest with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact absurd h1 htce_case
      · exact h2
    rw [pick_iff] at hrest2
    by_cases htqa_case : both (Bool.not win) (checkTopQuietAll w K T st) = true
    · rw [both_iff, Bool.not_eq_true'] at htqa_case
      rcases htqa_case with ⟨rfl, htqa⟩
      exact topQuietAll_sound hK hm hinv hnp htqa
    have hplay_cols : both (pick win (hasPlayable T st.cols) true) (checkAllCols w K T win tbl st w) = true := by
      rcases hrest2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact absurd h1 htqa_case
      · exact h2
    rw [both_iff] at hplay_cols
    obtain ⟨hplay, hcols_ok⟩ := hplay_cols
    refine Holds.step (fun hwin => ?_) (fun c hleg => ?_)
    · -- `win = true → ∃ c, b.Legal w (K + 2*m + T) c`
      rw [hwin, pick] at hplay
      dsimp only at hplay
      unfold hasPlayable at hplay
      rw [Array.any_eq_true] at hplay
      obtain ⟨c, hc, hne⟩ := hplay
      have hmc := hinv.colMode c hc
      refine ⟨c, by omega, ?_⟩
      cases hcc : st.cols[c] with
      | low r => simp [hcc] at hmc; omega
      | midEven => simp [hcc] at hmc; omega
      | midOdd => simp [hcc] at hmc; omega
      | midUsed => simp [hcc] at hmc; omega
      | top t =>
        simp only [hcc, bne_iff_ne, ne_eq] at hmc hne
        have : t ≠ T := fun e => hne (by subst e; rfl)
        omega
    · -- Opponent `p.other` drops in legal column `c`
      have hc_sz : c < st.cols.size := by have := hleg.1; omega
      have hcm := checkAllCols_get w hcols_ok c hleg.1
      unfold checkColMove at hcm
      rw [dif_pos hc_sz] at hcm
      have hmc := hinv.colMode c hc_sz
      have hfits1 := hinv.fits.drop (p := p.other) hleg
      have hnp1 : ¬(b.drop p.other c).Four w (K + 2 * m + T) p :=
        not_four_drop (player_ne_other p) hnp
      have hemp1 := empties_drop (p := p.other) hleg
      cases hcc : st.cols[c] with
      | top t =>
        simp only [hcc] at hcm hmc
        have htT : t < T := by have := hleg.2; omega
        rw [if_pos htT] at hcm
        cases hlu : lookupReply c st.replies with
        | none => simp [hlu] at hcm
        | some rep =>
          simp only [hlu, both_iff] at hcm
          have hoppTop1 : ∀ x y, y ≤ T + 3 →
              ((st.oppTop ||| 2 ^ bit (T + 3) c (3 + t)).testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
            intro x y hy
            rw [Nat.testBit_or, Bool.or_eq_true, hinv.oppTop x y hy, Nat.testBit_two_pow,
              decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
            constructor
            · rintro (⟨h1, h2, h3⟩ | ⟨rfl, rfl⟩)
              · exact ⟨h1, h2, .inl h3⟩
              · exact ⟨by omega, by omega, .inr ⟨rfl, rfl, by omega⟩⟩
            · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
              · exact .inl ⟨h1, h2, h3⟩
              · exact .inr ⟨rfl, by omega⟩
          have hmineLo1 : ∀ x y, y ≤ K + 3 →
              (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := by
            intro x y hy; rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
          have hoppLo1 : ∀ x y, y ≤ K + 3 →
              (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
            intro x y hy
            rw [hinv.oppLo x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
              · exact ⟨h1, h2⟩
              · omega
          have hmineTop1 : ∀ x y, y ≤ T + 3 →
              (st.mineTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hinv.mineTop x y hy, has_drop]; simp [player_ne_other p]
          have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
              ∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s := by
            intro x y hy1 hy2 hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · obtain ⟨s, hs, hps⟩ := hinv.mid_above x y hy1 hy2 hh'
              exact ⟨s, hs, has_drop.2 (.inl hps)⟩
            · omega
          have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
              (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
            intro x y hy1 hy2 hpk hmod hh
            have hpk' : b.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · exact hinv.mid_even x y hy1 hy2 hpk' hmod hh'
            · omega
          have hmid_odd1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → ¬(b.drop p.other c).Has p.other x K := by
            intro x hqk hh
            have hqk' : b.Has p.other x (K - 1) := by
              rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
              · exact h
              · omega
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · exact hinv.mid_odd x hqk' hh'
            · omega
          refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
            hmid_above1 hmid_even1 hmid_odd1 hnp1 hql hcm.1, ?_⟩
          refine band_reply_sound hK hm hfits1 (by rw [Array.size_set, hsize])
            hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_odd1 hcm.2
            (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
          intro x hx
          have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
          by_cases ex : x = c
          · subst ex
            rw [Array.getElem_set_self, length_drop_same, hmc.1]
            exact ⟨by omega, by omega⟩
          · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
            have hmx := hinv.colMode x hx0
            cases hcx : st.cols[x] with
            | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
            | midEven =>
              simp only [hcx] at hmx ⊢
              refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
            | midOdd =>
              simp only [hcx] at hmx ⊢
              refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
            | midUsed =>
              simp only [hcx] at hmx ⊢
              refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
            | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
      | low r =>
        simp only [hcc] at hcm hmc
        have hmineLo1 : ∀ x y, y ≤ K + 3 →
            (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := by
          intro x y hy; rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
        have hoppLo1 : ∀ x y, y ≤ K + 3 →
            ((st.oppLo ||| 2 ^ bit (K + 3) c r).testBit (bit (K + 3) x y) = true ↔
              y < K ∧ (b.drop p.other c).Has p.other x y) := by
          intro x y hy
          rw [Nat.testBit_or, Bool.or_eq_true, hinv.oppLo x y hy, Nat.testBit_two_pow,
            decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
          constructor
          · rintro (⟨h1, h2⟩ | ⟨rfl, rfl⟩)
            · exact ⟨h1, .inl h2⟩
            · exact ⟨hmc.2, .inr ⟨rfl, rfl, hmc.1.symm⟩⟩
          · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
            · exact .inl ⟨h1, h2⟩
            · exact .inr ⟨rfl, by omega⟩
        have hmineTop1 : ∀ x y, y ≤ T + 3 →
            (st.mineTop.testBit (bit (T + 3) x y) = true ↔
              3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p x (K + 2 * m + (y - 3))) := by
          intro x y hy; rw [hinv.mineTop x y hy, has_drop]; simp [player_ne_other p]
        have hoppTop1 : ∀ x y, y ≤ T + 3 →
            (st.oppTop.testBit (bit (T + 3) x y) = true ↔
              3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
          intro x y hy
          rw [hinv.oppTop x y hy, has_drop]
          constructor
          · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
          · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
            · exact ⟨h1, h2, h3⟩
            · omega
        have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
            ∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s := by
          intro x y hy1 hy2 hh
          rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
          · obtain ⟨s, hs, hps⟩ := hinv.mid_above x y hy1 hy2 hh'
            exact ⟨s, hs, has_drop.2 (.inl hps)⟩
          · omega
        have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
            (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
          intro x y hy1 hy2 hpk hmod hh
          have hpk' : b.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
          rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
          · exact hinv.mid_even x y hy1 hy2 hpk' hmod hh'
          · omega
        have hmid_odd1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → ¬(b.drop p.other c).Has p.other x K := by
          intro x hqk hh
          rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
          · rcases has_drop.1 hqk with hqk' | ⟨_, rfl, hlen⟩
            · exact hinv.mid_odd x hqk' hh'
            · have := has_lt hh'; omega
          · omega
        by_cases hr1 : r + 1 < K
        · rw [if_pos hr1] at hcm
          cases hlu : lookupReply c st.replies with
          | none => simp [hlu] at hcm
          | some rep =>
            simp only [hlu, both_iff] at hcm
            refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
              hmid_above1 hmid_even1 hmid_odd1 hnp1 hcm.1 hcm.2.1, ?_⟩
            refine band_reply_sound hK hm hfits1 (by rw [Array.size_set, hsize])
              hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_odd1 hcm.2.2
              (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
            intro x hx
            have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = c
            · subst ex
              rw [Array.getElem_set_self, length_drop_same, hmc.1]
              exact ⟨rfl, hr1⟩
            · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
              have hmx := hinv.colMode x hx0
              cases hcx : st.cols[x] with
              | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              | midEven =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midOdd =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midUsed =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
        · -- `r + 1 = K`: `p` immediately answers at `(c, K)` entering `.midOdd`
          have hrK : r + 1 = K := by omega
          rw [if_neg hr1, if_pos (beq_iff_eq.2 hrK)] at hcm
          cases hlu : lookupReply c st.replies with
          | some rep =>
            cases rep with
            | enterMidOdd j =>
              simp only [hlu, both_iff] at hcm
              obtain ⟨hql1, hqt1, hmatch⟩ := hcm
              refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                hmid_above1 hmid_even1 hmid_odd1 hnp1 hql1 hqt1, ?_⟩
              have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
                ⟨hleg.1, by rw [length_drop_same, hmc.1]; omega⟩
              right
              refine ⟨c, hleg2, ?_⟩
              by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
              · exact .inl hwin4
              · right
                have hemp2 := empties_drop (p := p) hleg2
                refine band_step_ih hmatch ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                  ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
                · intro x y hy
                  rw [hmineLo1 x y hy, has_drop (b := b.drop p.other c)]
                  constructor
                  · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
                  · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                    · exact ⟨h1, h2⟩
                    · rw [length_drop_same, hmc.1] at h3; omega
                · intro x y hy
                  rw [lor_eq, hoppLo1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x y hy
                  rw [hmineTop1 x y hy, has_drop (b := b.drop p.other c)]
                  constructor
                  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
                  · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                    · exact ⟨h1, h2, h3⟩
                    · rw [length_drop_same, hmc.1] at h4; omega
                · intro x y hy
                  rw [hoppTop1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x hx
                  have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                  by_cases ex : x = c
                  · subst ex
                    rw [Array.getElem_set_self, length_drop_same, length_drop_same, hmc.1]
                    refine ⟨by omega, by omega, by omega, ?_, ?_⟩
                    · rw [has_drop, has_drop]; left; right; exact ⟨rfl, rfl, by omega⟩
                    · rw [has_drop]; right; exact ⟨rfl, rfl, by rw [length_drop_same, hmc.1]; omega⟩
                  · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
                    have hmx := hinv.colMode x hx0
                    cases hcx : st.cols[x] with
                    | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                    | midEven =>
                      simp only [hcx] at hmx ⊢
                      refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                        by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                    | midOdd =>
                      simp only [hcx] at hmx ⊢
                      refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                        by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                    | midUsed =>
                      simp only [hcx] at hmx ⊢
                      refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                        by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                    | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                · intro x y hy1 hy2 hh
                  have hh1 : (b.drop p.other c).Has p.other x y :=
                    (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh1
                  exact ⟨s, hs, has_drop.2 (.inl hps)⟩
                · intro x y hy1 hy2 hpk hmod hh
                  have hh1 : (b.drop p.other c).Has p.other x y :=
                    (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                  · exact hmid_even1 x y hy1 hy2 hpk1 hmod hh1
                  · rw [length_drop_same, hmc.1] at hlen; omega
                · intro x hqk hh
                  have hh1 : (b.drop p.other c).Has p.other x K :=
                    (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  have hqk1 : (b.drop p.other c).Has p.other x (K - 1) :=
                    (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
                  exact hmid_odd1 x hqk1 hh1
            | _ => simp [hlu] at hcm
          | none => simp [hlu] at hcm
      | midEven =>
        simp only [hcc] at hcm hmc
        cases hlu : lookupReply c st.replies with
        | some rep =>
          cases rep with
          | midEvenStep j =>
            simp only [hlu] at hcm
            -- Opponent drops at even middle row `len = (b c).length`, sitting directly on `p`!
            have hmineLo1 : ∀ x y, y ≤ K + 3 →
                (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := by
              intro x y hy; rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
            have hoppLo1 : ∀ x y, y ≤ K + 3 →
                (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
              intro x y hy
              rw [hinv.oppLo x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
              · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                · exact ⟨h1, h2⟩
                · omega
            have hoppTop1 : ∀ x y, y ≤ T + 3 →
                (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                  3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
              intro x y hy
              rw [hinv.oppTop x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
              · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                · exact ⟨h1, h2, h3⟩
                · omega
            have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                ∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s := by
              intro x y hy1 hy2 hh
              rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
              · obtain ⟨s, hs, hps⟩ := hinv.mid_above x y hy1 hy2 hh'
                exact ⟨s, hs, has_drop.2 (.inl hps)⟩
              · exact ⟨(b x).length - 1, by omega, has_drop.2 (.inl hmc.2.2.2.2)⟩
            have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hpk hmod hh
              have hpk' : b.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
              rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
              · exact hinv.mid_even x y hy1 hy2 hpk' hmod hh'
              · omega
            have hmid_odd1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → ¬(b.drop p.other c).Has p.other x K := by
              intro x hqk hh
              have hqk' : b.Has p.other x (K - 1) := by
                rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
                · exact h
                · omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd x hqk' hh'
              · exact not_has_both hmc.2.2.2.1 hqk'
            refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
              hmid_above1 hmid_even1 hmid_odd1 hnp1 hql hqt, ?_⟩
            have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
              ⟨hleg.1, by rw [length_drop_same]; omega⟩
            right
            refine ⟨c, hleg2, ?_⟩
            by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
            · exact .inl hwin4
            · right
              have hemp2 := empties_drop (p := p) hleg2
              have hmineLo2 : ∀ x y, y ≤ K + 3 →
                  (st.mineLo.testBit (bit (K + 3) x y) = true ↔
                    y < K ∧ ((b.drop p.other c).drop p c).Has p x y) := by
                intro x y hy
                rw [hmineLo1 x y hy, has_drop (b := b.drop p.other c)]
                constructor
                · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
                · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                  · exact ⟨h1, h2⟩
                  · rw [length_drop_same] at h3; omega
              have hoppLo2 : ∀ x y, y ≤ K + 3 →
                  (st.oppLo.testBit (bit (K + 3) x y) = true ↔
                    y < K ∧ ((b.drop p.other c).drop p c).Has p.other x y) := by
                intro x y hy; rw [hoppLo1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              have hmineTop2 : ∀ x y, y ≤ T + 3 →
                  (st.mineTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p x (K + 2 * m + (y - 3))) := by
                intro x y hy
                rw [hinv.mineTop x y hy, has_drop (b := b.drop p.other c), has_drop]
                constructor
                · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl (.inl h3)⟩
                · rintro ⟨h1, h2, (h3 | ⟨hp', _, _⟩) | ⟨_, rfl, h4⟩⟩
                  · exact ⟨h1, h2, h3⟩
                  · exact absurd hp' (player_ne_other p)
                  · rw [length_drop_same] at h4; omega
              have hoppTop2 : ∀ x y, y ≤ T + 3 →
                  (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p.other x (K + 2 * m + (y - 3))) := by
                intro x y hy; rw [hoppTop1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              have hmid_above2 : ∀ x y, K ≤ y → y < K + 2 * m →
                  ((b.drop p.other c).drop p c).Has p.other x y →
                  ∃ s, y = s + 1 ∧ ((b.drop p.other c).drop p c).Has p x s := by
                intro x y hy1 hy2 hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh1
                exact ⟨s, hs, has_drop.2 (.inl hps)⟩
              have hmid_even2 : ∀ x y, K ≤ y → y < K + 2 * m →
                  ((b.drop p.other c).drop p c).Has p x (K - 1) → (y - K) % 2 = 1 →
                  ¬((b.drop p.other c).drop p c).Has p.other x y := by
                intro x y hy1 hy2 hpk hmod hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                · exact hmid_even1 x y hy1 hy2 hpk1 hmod hh1
                · rw [length_drop_same] at hlen; omega
              have hmid_odd2 : ∀ x,
                  ((b.drop p.other c).drop p c).Has p.other x (K - 1) →
                  ¬((b.drop p.other c).drop p c).Has p.other x K := by
                intro x hqk hh
                have hh1 : (b.drop p.other c).Has p.other x K :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                have hqk1 : (b.drop p.other c).Has p.other x (K - 1) :=
                  (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
                exact hmid_odd1 x hqk1 hh1
              by_cases hstay : (b c).length + 2 < K + 2 * m
              · -- Stays in `.midEven`! Same state `st` at index `i`, strictly smaller `empties`!
                refine ih _ (by omega) ((b.drop p.other c).drop p c) i st rfl hget ?_ hwin4
                refine ⟨hfits1.drop hleg2, hsize, hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
                  hmid_above2, hmid_even2, hmid_odd2⟩
                intro x hx
                by_cases ex : x = c
                · subst ex
                  simp only [hcc, length_drop_same]
                  refine ⟨by omega, by omega, by omega,
                    has_drop.2 (.inl (has_drop.2 (.inl hmc.2.2.2.1))),
                    has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩)⟩
                · have hmx := hinv.colMode x hx
                  cases hcx : st.cols[x] with
                  | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  | midEven =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midOdd =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midUsed =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              · -- Exits `.midEven → .top 0`! Transition to `st2` at index `j`!
                refine band_step_ih hcm ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                  ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize],
                  hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
                  hmid_above2, hmid_even2, hmid_odd2⟩
                intro x hx
                have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                by_cases ex : x = c
                · subst ex
                  rw [Array.getElem_set_self, length_drop_same, length_drop_same]
                  exact ⟨by omega, Nat.zero_le _⟩
                · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
                  have hmx := hinv.colMode x hx0
                  cases hcx : st.cols[x] with
                  | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  | midEven =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midOdd =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midUsed =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
          | _ => simp [hlu] at hcm
        | none => simp [hlu] at hcm
      | midUsed =>
        simp only [hcc] at hcm hmc
        cases hlu : lookupReply c st.replies with
        | some rep =>
          cases rep with
          | midEvenStep j =>
            simp only [hlu] at hcm
            have hmineLo1 : ∀ x y, y ≤ K + 3 →
                (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := by
              intro x y hy; rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
            have hoppLo1 : ∀ x y, y ≤ K + 3 →
                (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
              intro x y hy
              rw [hinv.oppLo x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
              · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                · exact ⟨h1, h2⟩
                · omega
            have hoppTop1 : ∀ x y, y ≤ T + 3 →
                (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                  3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
              intro x y hy
              rw [hinv.oppTop x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
              · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                · exact ⟨h1, h2, h3⟩
                · omega
            have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                ∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s := by
              intro x y hy1 hy2 hh
              rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
              · obtain ⟨s, hs, hps⟩ := hinv.mid_above x y hy1 hy2 hh'
                exact ⟨s, hs, has_drop.2 (.inl hps)⟩
              · exact ⟨(b x).length - 1, by omega, has_drop.2 (.inl hmc.2.2.2.2)⟩
            have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hpk hmod hh
              have hpk' : b.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
              rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
              · exact hinv.mid_even x y hy1 hy2 hpk' hmod hh'
              · omega
            have hmid_odd1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → ¬(b.drop p.other c).Has p.other x K := by
              intro x hqk hh
              have hqk' : b.Has p.other x (K - 1) := by
                rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
                · exact h
                · omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd x hqk' hh'
              · omega
            refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
              hmid_above1 hmid_even1 hmid_odd1 hnp1 hql hqt, ?_⟩
            have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
              ⟨hleg.1, by rw [length_drop_same]; omega⟩
            right
            refine ⟨c, hleg2, ?_⟩
            by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
            · exact .inl hwin4
            · right
              have hemp2 := empties_drop (p := p) hleg2
              have hmineLo2 : ∀ x y, y ≤ K + 3 →
                  (st.mineLo.testBit (bit (K + 3) x y) = true ↔
                    y < K ∧ ((b.drop p.other c).drop p c).Has p x y) := by
                intro x y hy
                rw [hmineLo1 x y hy, has_drop (b := b.drop p.other c)]
                constructor
                · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
                · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                  · exact ⟨h1, h2⟩
                  · rw [length_drop_same] at h3; omega
              have hoppLo2 : ∀ x y, y ≤ K + 3 →
                  (st.oppLo.testBit (bit (K + 3) x y) = true ↔
                    y < K ∧ ((b.drop p.other c).drop p c).Has p.other x y) := by
                intro x y hy; rw [hoppLo1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              have hmineTop2 : ∀ x y, y ≤ T + 3 →
                  (st.mineTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p x (K + 2 * m + (y - 3))) := by
                intro x y hy
                rw [hinv.mineTop x y hy, has_drop (b := b.drop p.other c), has_drop]
                constructor
                · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl (.inl h3)⟩
                · rintro ⟨h1, h2, (h3 | ⟨hp', _, _⟩) | ⟨_, rfl, h4⟩⟩
                  · exact ⟨h1, h2, h3⟩
                  · exact absurd hp' (player_ne_other p)
                  · rw [length_drop_same] at h4; omega
              have hoppTop2 : ∀ x y, y ≤ T + 3 →
                  (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p.other x (K + 2 * m + (y - 3))) := by
                intro x y hy; rw [hoppTop1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              have hmid_above2 : ∀ x y, K ≤ y → y < K + 2 * m →
                  ((b.drop p.other c).drop p c).Has p.other x y →
                  ∃ s, y = s + 1 ∧ ((b.drop p.other c).drop p c).Has p x s := by
                intro x y hy1 hy2 hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh1
                exact ⟨s, hs, has_drop.2 (.inl hps)⟩
              have hmid_even2 : ∀ x y, K ≤ y → y < K + 2 * m →
                  ((b.drop p.other c).drop p c).Has p x (K - 1) → (y - K) % 2 = 1 →
                  ¬((b.drop p.other c).drop p c).Has p.other x y := by
                intro x y hy1 hy2 hpk hmod hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                · exact hmid_even1 x y hy1 hy2 hpk1 hmod hh1
                · rw [length_drop_same] at hlen; omega
              have hmid_odd2 : ∀ x,
                  ((b.drop p.other c).drop p c).Has p.other x (K - 1) →
                  ¬((b.drop p.other c).drop p c).Has p.other x K := by
                intro x hqk hh
                have hh1 : (b.drop p.other c).Has p.other x K :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                have hqk1 : (b.drop p.other c).Has p.other x (K - 1) :=
                  (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
                exact hmid_odd1 x hqk1 hh1
              by_cases hstay : (b c).length + 2 < K + 2 * m
              · refine ih _ (by omega) ((b.drop p.other c).drop p c) i st rfl hget ?_ hwin4
                refine ⟨hfits1.drop hleg2, hsize, hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
                  hmid_above2, hmid_even2, hmid_odd2⟩
                intro x hx
                by_cases ex : x = c
                · subst ex
                  simp only [hcc, length_drop_same]
                  refine ⟨by omega, by omega, by omega,
                    has_drop.2 (.inl (has_drop.2 (.inl hmc.2.2.2.1))),
                    has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩)⟩
                · have hmx := hinv.colMode x hx
                  cases hcx : st.cols[x] with
                  | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  | midEven =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midOdd =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midUsed =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              · refine band_step_ih hcm ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                  ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize],
                  hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_,
                  hmid_above2, hmid_even2, hmid_odd2⟩
                intro x hx
                have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                by_cases ex : x = c
                · subst ex
                  rw [Array.getElem_set_self, length_drop_same, length_drop_same]
                  exact ⟨by omega, Nat.zero_le _⟩
                · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
                  have hmx := hinv.colMode x hx0
                  cases hcx : st.cols[x] with
                  | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  | midEven =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midOdd =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midUsed =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
          | _ => simp [hlu] at hcm
        | none => simp [hlu] at hcm
      | midOdd =>
        simp only [hcc] at hcm hmc
        cases hlu : lookupReply c st.replies with
        | none => simp [hlu] at hcm
        | some rep =>
          simp only [hlu] at hcm
          have hmineLo1 : ∀ x y, y ≤ K + 3 →
              (st.mineLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := by
            intro x y hy; rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
          have hoppLo1 : ∀ x y, y ≤ K + 3 →
              (st.oppLo.testBit (bit (K + 3) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
            intro x y hy
            rw [hinv.oppLo x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
              · exact ⟨h1, h2⟩
              · omega
          have hmineTop1 : ∀ x y, y ≤ T + 3 →
              (st.mineTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hinv.mineTop x y hy, has_drop]; simp [player_ne_other p]
          have hoppTop1 : ∀ x y, y ≤ T + 3 →
              (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
            intro x y hy
            rw [hinv.oppTop x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
            · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
              · exact ⟨h1, h2, h3⟩
              · omega
          have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
              ∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s := by
            intro x y hy1 hy2 hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
            · obtain ⟨s, hs, hps⟩ := hinv.mid_above x y hy1 hy2 hh'
              exact ⟨s, hs, has_drop.2 (.inl hps)⟩
            · exact ⟨(b x).length - 1, by omega, has_drop.2 (.inl hmc.2.2.2.2)⟩
          have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
              (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
            intro x y hy1 hy2 hpk hmod hh
            have hpk' : b.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
            rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
            · exact hinv.mid_even x y hy1 hy2 hpk' hmod hh'
            · exact not_has_both hpk' hmc.2.2.2.1
          have hmid_odd1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → ¬(b.drop p.other c).Has p.other x K := by
            intro x hqk hh
            have hqk' : b.Has p.other x (K - 1) := by
              rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
              · exact h
              · omega
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · exact hinv.mid_odd x hqk' hh'
            · omega
          refine ⟨quiet_band_sound hK hm hfits1 hmineLo1 hoppLo1
            (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
            hmid_above1 hmid_even1 hmid_odd1 hnp1 hql hqt, ?_⟩
          by_cases hstay : (b c).length + 1 < K + 2 * m
          · -- Still strictly inside middle band: `p` replies on top in `c`, staying in `.midOdd`!
            have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
              ⟨hleg.1, by rw [length_drop_same]; omega⟩
            right
            refine ⟨c, hleg2, ?_⟩
            by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
            · exact .inl hwin4
            · right
              have hemp2 := empties_drop (p := p) hleg2
              refine ih _ (by omega) ((b.drop p.other c).drop p c) i st rfl hget ?_ hwin4
              refine ⟨hfits1.drop hleg2, hsize, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
              · intro x y hy
                rw [hmineLo1 x y hy, has_drop (b := b.drop p.other c)]
                constructor
                · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
                · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
                  · exact ⟨h1, h2⟩
                  · rw [length_drop_same] at h3; omega
              · intro x y hy; rw [hoppLo1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              · intro x y hy
                rw [hmineTop1 x y hy, has_drop (b := b.drop p.other c)]
                constructor
                · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
                · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩
                  · exact ⟨h1, h2, h3⟩
                  · rw [length_drop_same] at h4; omega
              · intro x y hy; rw [hoppTop1 x y hy, has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
              · intro x hx
                by_cases ex : x = c
                · subst ex
                  simp only [hcc, length_drop_same]
                  refine ⟨by omega, by omega, by omega,
                    has_drop.2 (.inl (has_drop.2 (.inl hmc.2.2.2.1))),
                    has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩)⟩
                · have hmx := hinv.colMode x hx
                  cases hcx : st.cols[x] with
                  | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  | midEven =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midOdd =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | midUsed =>
                    simp only [hcx] at hmx ⊢
                    refine ⟨by simp [length_drop_ne _ _ ex, hmx.1], by simp [length_drop_ne _ _ ex, hmx.2.1],
                      by simp [length_drop_ne _ _ ex, hmx.2.2.1],
                      has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                      by simp only [length_drop_ne _ _ ex]; exact has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2)))⟩
                  | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              · intro x y hy1 hy2 hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                obtain ⟨s, hs, hps⟩ := hmid_above1 x y hy1 hy2 hh1
                exact ⟨s, hs, has_drop.2 (.inl hps)⟩
              · intro x y hy1 hy2 hpk hmod hh
                have hh1 : (b.drop p.other c).Has p.other x y :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                · exact hmid_even1 x y hy1 hy2 hpk1 hmod hh1
                · rw [length_drop_same] at hlen; omega
              · intro x hqk hh
                have hh1 : (b.drop p.other c).Has p.other x K :=
                  (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                have hqk1 : (b.drop p.other c).Has p.other x (K - 1) :=
                  (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
                exact hmid_odd1 x hqk1 hh1
          · -- Exited `.midOdd → .top 0`! Execute `rep` on `st.cols.set c (.top 0)`!
            refine band_reply_sound hK hm hfits1 (by rw [Array.size_set, hsize])
              hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_odd1 hcm
              (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
            intro x hx
            have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = c
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              exact ⟨by omega, Nat.zero_le _⟩
            · rw [Array.getElem_set_ne _ (by assumption) (Ne.symm ex)]
              have hmx := hinv.colMode x hx0
              cases hcx : st.cols[x] with
              | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
              | midEven =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midOdd =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | midUsed =>
                simp only [hcx] at hmx ⊢
                refine ⟨by rw [length_drop_ne _ _ ex]; exact hmx.1, by rw [length_drop_ne _ _ ex]; exact hmx.2.1,
                  by rw [length_drop_ne _ _ ex]; exact hmx.2.2.1, has_drop.2 (.inl hmx.2.2.2.1),
                  by rw [length_drop_ne _ _ ex]; exact has_drop.2 (.inl hmx.2.2.2.2)⟩
              | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx

/-! ## Top-Level Infinite-Height Entrypoints (`∀ m ≥ 2, ... (K + 2 * m + T)`) -/

private theorem bandInv_empty {w K T m : Nat} {p : Player} {st : BandState}
    (hK : 2 ≤ K)
    (hml : st.mineLo = 0) (hol : st.oppLo = 0) (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hcols : st.cols = initCols w) :
    BandInv w K T m p .empty st := by
  refine ⟨fits_empty w _, by rw [hcols, initCols, Array.size_replicate], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro c r _; simp [hml, Board.Has, Board.empty]
  · intro c r _; simp [hol, Board.Has, Board.empty]
  · intro c r _; simp [hmt, Board.Has, Board.empty]
  · intro c r _; simp [hot, Board.Has, Board.empty]
  · intro c hc
    have : st.cols[c] = .low 0 := by simp [hcols, initCols]
    rw [this]; exact ⟨rfl, by omega⟩
  · intro c r _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c r _ _ _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c _ hh; simp [Board.Has, Board.empty] at hh

private theorem not_four_single {w h c : Nat} {p : Player} :
    ¬(Board.empty.drop p c).Four w h p := by
  rintro ⟨x, _, r, _, h4 | h4 | h4 | h4⟩
  · have h0 := has_drop.1 (h4 0 (by omega))
    have h1 := has_drop.1 (h4 1 (by omega))
    simp [Board.Has, Board.empty] at h0 h1; omega
  · have h0 := has_drop.1 (h4 0 (by omega))
    have h1 := has_drop.1 (h4 1 (by omega))
    simp [Board.Has, Board.empty] at h0 h1
  · have h0 := has_drop.1 (h4 0 (by omega))
    have h1 := has_drop.1 (h4 1 (by omega))
    simp [Board.Has, Board.empty] at h0 h1
  · have h0 := has_drop.1 (h4 0 (by omega))
    have h1 := has_drop.1 (h4 1 (by omega))
    simp [Board.Has, Board.empty] at h0 h1

private theorem bandInv_open {w K T m c : Nat} {st : BandState}
    (hK : 2 ≤ K) (hc : c < w)
    (hml : st.mineLo = 2 ^ bit (K + 3) c 0) (hol : st.oppLo = 0)
    (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hcols : st.cols = (initCols w).set c (.low 1) (by simp [initCols]; exact hc)) :
    BandInv w K T m .first (Board.empty.drop .first c) st := by
  have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
  have hsz : (initCols w).size = w := by simp [initCols]
  refine ⟨(fits_empty w _).drop hleg, by rw [hcols, Array.size_set, hsz], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x r hr
    rw [hml, Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr, has_drop]
    simp [Board.Has, Board.empty]
    constructor
    · rintro ⟨rfl, rfl⟩; exact ⟨by omega, rfl, rfl⟩
    · rintro ⟨_, rfl, rfl⟩; exact ⟨rfl, rfl⟩
  · intro x r _; rw [hol, has_drop]; simp [Board.Has, Board.empty, Player.other]
  · intro x r _; rw [hmt, has_drop]
    simp [Board.Has, Board.empty]
    omega
  · intro x r _; rw [hot, has_drop]; simp [Board.Has, Board.empty, Player.other]
  · intro x hx
    have hx0 : x < (initCols w).size := by rw [hcols, Array.size_set] at hx; exact hx
    simp only [hcols]
    by_cases ex : x = c
    · subst ex
      rw [Array.getElem_set_self, length_drop_same]
      exact ⟨rfl, by omega⟩
    · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
      have : (initCols w)[x]'hx0 = .low 0 := by simp [initCols]
      rw [this, length_drop_ne _ _ ex]
      exact ⟨rfl, by omega⟩
  · intro x r _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x r _ _ _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh

theorem checkBandSecond_intro {w K T : Nat} {win : Bool} {tbl : BandTable}
    (htbl : checkBandTree w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch tbl 0 0 0 0 0 (initCols w) = true) :
    checkBandSecond w K T win tbl = true := by
  rw [checkBandSecond, both_iff]
  exact ⟨htbl, hinit⟩

theorem checkBandFirst_intro {w K T c : Nat} {win : Bool} {tbl : BandTable}
    (hc : c < w)
    (htbl : checkBandTree w K T win tbl tbl.tree = true)
    (hinit : checkStateMatch tbl 0 (2 ^ bit (K + 3) c 0) 0 0 0
      ((initCols w).set c (.low 1) (by simp [initCols]; exact hc)) = true) :
    checkBandFirst w K T win c tbl = true := by
  rw [checkBandFirst, dite_eq_left hc, both_iff]
  exact ⟨htbl, hinit⟩

theorem band_secondWins_all {w K T : Nat} {tbl : BandTable}
    (hK : 2 ≤ K) (hok : checkBandSecond w K T true tbl = true) :
    ∀ m, 2 ≤ m → SecondWins w (K + 2 * m + T) := by
  intro m hm
  rw [checkBandSecond, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hcols⟩ := checkStateMatch_elim hok.2
  have hholds := band_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv_empty hK hml hol hmt hot hcols) not_four_empty
  rw [Holds, ite_eq_left rfl, empties_empty] at hholds
  exact secondWins_of_forces hholds

theorem band_not_firstWins_all {w K T : Nat} {tbl : BandTable}
    (hK : 2 ≤ K) (hok : checkBandSecond w K T false tbl = true) :
    ∀ m, 2 ≤ m → ¬FirstWins w (K + 2 * m + T) := by
  intro m hm ⟨s₁, hs₁⟩
  rw [checkBandSecond, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hcols⟩ := checkStateMatch_elim hok.2
  have hholds := band_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv_empty hK hml hol hmt hot hcols) not_four_empty
  rw [Holds, ite_eq_right (by simp), empties_empty] at hholds
  have hdef := playFrom_defend (p := .second)
    (s := fun | .first => s₁ | .second => defend w (K + 2 * m + T) .second)
    rfl _ _ _ (empties_empty _ w) hholds
  exact hdef (hs₁ (defend w (K + 2 * m + T) .second))

theorem band_firstWins_all {w K T c : Nat} {tbl : BandTable}
    (hK : 2 ≤ K) (hok : checkBandFirst w K T true c tbl = true) :
    ∀ m, 2 ≤ m → FirstWins w (K + 2 * m + T) := by
  intro m hm
  unfold checkBandFirst at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hcols⟩ := checkStateMatch_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv_open hK hc hml hol hmt hot hcols) not_four_single
    rw [Holds, ite_eq_left rfl] at hholds
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    refine firstWins_of_forces ?_
    rw [← hemp, Forces, ite_eq_left rfl]
    exact ⟨c, hleg, .inr hholds⟩
  · simp at hok

theorem band_not_secondWins_all {w K T c : Nat} {tbl : BandTable}
    (hK : 2 ≤ K) (hok : checkBandFirst w K T false c tbl = true) :
    ∀ m, 2 ≤ m → ¬SecondWins w (K + 2 * m + T) := by
  intro m hm ⟨s₂, hs₂⟩
  unfold checkBandFirst at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hcols⟩ := checkStateMatch_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv_open hK hc hml hol hmt hot hcols) not_four_single
    rw [Holds, ite_eq_right (by simp)] at hholds
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    have hnf : ¬Forces w (K + 2 * m + T) .second (w * (K + 2 * m + T)) .first .empty := by
      rw [← hemp, Forces, ite_eq_right (by simp)]
      intro hf
      exact hholds (hf c hleg).2
    have hdef := playFrom_defend (p := .first)
      (s := fun | .first => defend w (K + 2 * m + T) .first | .second => s₂)
      rfl _ _ _ (empties_empty _ w) hnf
    exact hdef (hs₂ (defend w (K + 2 * m + T) .first))
  · simp at hok

theorem band_draw_all {w K T c : Nat} {tblFirst tblSecond : BandTable}
    (hK : 2 ≤ K)
    (h1 : checkBandFirst w K T false c tblFirst = true)
    (h2 : checkBandSecond w K T false tblSecond = true) :
    ∀ m, 2 ≤ m → Draw w (K + 2 * m + T) := by
  intro m hm
  unfold checkBandFirst at h1
  split at h1
  · next hc =>
    rw [both_iff] at h1
    obtain ⟨htbl1, hmatch1⟩ := h1
    obtain ⟨st1, hget1, hml1, hol1, hmt1, hot1, hcols1⟩ := checkStateMatch_elim hmatch1
    rw [checkBandSecond, both_iff] at h2
    obtain ⟨st2, hget2, hml2, hol2, hmt2, hot2, hcols2⟩ := checkStateMatch_elim h2.2
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hh1 := band_table_sound (p := .first) hK hm htbl1 _ (Board.empty.drop .first c) 0 st1 rfl hget1
      (bandInv_open hK hc hml1 hol1 hmt1 hot1 hcols1) not_four_single
    rw [Holds, ite_eq_right (by simp)] at hh1
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    have hnf_sec : ¬Forces w (K + 2 * m + T) .second (w * (K + 2 * m + T)) .first .empty := by
      rw [← hemp, Forces, ite_eq_right (by simp)]
      intro hf; exact hh1 (hf c hleg).2
    have hh2 := band_table_sound (p := .second) hK hm h2.1 _ .empty 0 st2 rfl hget2
      (bandInv_empty hK hml2 hol2 hmt2 hot2 hcols2) not_four_empty
    rw [Holds, ite_eq_right (by simp), empties_empty] at hh2
    exact draw_of_not_forces hnf_sec hh2
  · simp at h1

theorem band_draw_of_tables {w K1 T1 K2 T2 c m1 m2 : Nat} {tblFirst tblSecond : BandTable}
    (hK1 : 2 ≤ K1) (hm1 : 2 ≤ m1)
    (hK2 : 2 ≤ K2) (hm2 : 2 ≤ m2)
    (heq : K1 + 2 * m1 + T1 = K2 + 2 * m2 + T2)
    (h1 : checkBandFirst w K1 T1 false c tblFirst = true)
    (h2 : checkBandSecond w K2 T2 false tblSecond = true) :
    Draw w (K2 + 2 * m2 + T2) := by
  unfold checkBandFirst at h1
  split at h1
  · next hc =>
    rw [both_iff] at h1
    obtain ⟨htbl1, hmatch1⟩ := h1
    obtain ⟨st1, hget1, hml1, hol1, hmt1, hot1, hcols1⟩ := checkStateMatch_elim hmatch1
    rw [checkBandSecond, both_iff] at h2
    obtain ⟨st2, hget2, hml2, hol2, hmt2, hot2, hcols2⟩ := checkStateMatch_elim h2.2
    have hleg : Board.empty.Legal w (K1 + 2 * m1 + T1) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hh1 := band_table_sound (p := .first) hK1 hm1 htbl1 _ (Board.empty.drop .first c) 0 st1 rfl hget1
      (bandInv_open hK1 hc hml1 hol1 hmt1 hot1 hcols1) not_four_single
    rw [Holds, ite_eq_right (by simp)] at hh1
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    have hnf_sec1 : ¬Forces w (K1 + 2 * m1 + T1) .second (w * (K1 + 2 * m1 + T1)) .first .empty := by
      rw [← hemp, Forces, ite_eq_right (by simp)]
      intro hf; exact hh1 (hf c hleg).2
    have hnf_sec : ¬Forces w (K2 + 2 * m2 + T2) .second (w * (K2 + 2 * m2 + T2)) .first .empty := by
      rwa [← heq]
    have hh2 := band_table_sound (p := .second) hK2 hm2 h2.1 _ .empty 0 st2 rfl hget2
      (bandInv_empty hK2 hml2 hol2 hmt2 hot2 hcols2) not_four_empty
    rw [Holds, ite_eq_right (by simp), empties_empty] at hh2
    exact draw_of_not_forces hnf_sec hh2
  · simp at h1

end LeanC4PL.Band
