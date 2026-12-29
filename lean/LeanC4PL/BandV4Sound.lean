import LeanC4PL.BandV4
import LeanC4PL.BandV3Sound

/-!
# LeanC4PL.BandV4Sound — Soundness Proofs for `BandV4` (`BandV3` + `claimOdd`)

Proves once against the unchanged TCB `Connect4/Rules.lean` (zero edits to `Rules.lean`,
`Band.lean`, `BandV2.lean`, `BandV2Sound.lean`, `BandV3.lean`, or `BandV3Sound.lean`) that
every `BandTable4` accepted by `checkBandFirst4` / `checkBandSecond4` certifies all heights
`H(m) = K + 2 * m + T` (`m ≥ 2`), with zero `sorry` and zero `native_decide`.
All legacy `BandV3` leaves delegate directly to `BandV3Sound.band3_table_sound`.
-/

namespace LeanC4PL.BandV4

open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

structure BandInv4 (w K T m : Nat) (p : Player) (b : Board) (st : BandState4) : Prop where
  fits : Fits w (K + 2 * m + T) b
  size : st.cols.size = w
  mineLo : ∀ c r, r ≤ K + 4 → (st.mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r)
  oppLo : ∀ c r, r ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r)
  mineTop : ∀ c r, r ≤ T + 3 →
    (st.mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p c (K + 2 * m + (r - 3)))
  oppTop : ∀ c r, r ≤ T + 3 →
    (st.oppTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p.other c (K + 2 * m + (r - 3)))
  colMode : ∀ c (hc : c < st.cols.size),
    match st.cols[c] with
    | .low r => (b c).length = r ∧ r < K ∧ st.shifted.testBit c = false ∧ st.loose.testBit c = false
    | .midLoose =>
      (b c).length = K ∧ b.Has p.other c (K - 1) ∧ st.loose.testBit c = true ∧ st.shifted.testBit c = false
    | .midEven =>
      K ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
      b.Has p c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
      st.shifted.testBit c = false ∧ st.loose.testBit c = false
    | .midEvenShifted =>
      K < (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 1 ∧
      b.Has p c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
      st.shifted.testBit c = true ∧ st.loose.testBit c = false
    | .midOdd =>
      K < (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 1 ∧
      b.Has p.other c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
      st.shifted.testBit c = false ∧ st.loose.testBit c = false
    | .midUsed =>
      K + 2 ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
      b.Has p c ((b c).length - 1) ∧
      ((b.Has p.other c (K - 1) ∧ st.loose.testBit c = true) ∨
       (st.shifted.testBit c = true ∧ st.loose.testBit c = false))
    | .top t => (b c).length = K + 2 * m + t ∧ t ≤ T
  mid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r →
    (r = K ∧ b.Has p.other c (K - 1) ∧ st.loose.testBit c = true) ∨
    (∃ s, r = s + 1 ∧ b.Has p c s)
  mid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
    st.shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r
  mid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
    st.loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r
  mid_odd_K : ∀ c, b.Has p.other c (K - 1) → st.loose.testBit c = false → ¬b.Has p.other c K
  mid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
    st.loose.testBit c = false → st.shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r

private def BandInv4.toV3 {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (h : BandInv4 w K T m p b st) (lf : BandLeaf3) : BandInv3 w K T m p b (st.toV3 lf) :=
  ⟨h.fits, h.size, h.mineLo, h.oppLo, h.mineTop, h.oppTop, h.colMode,
   h.mid_above, h.mid_even, h.mid_loose, h.mid_odd_K, h.mid_odd_even⟩


private theorem has_p_of_not_other {b : Board} {p : Player} {c r : Nat}
    (hlen : r < (b c).length) (hno : ¬b.Has p.other c r) : b.Has p c r := by
  obtain ⟨q, hq⟩ : ∃ q, b.Has q c r := ⟨(b c)[r]'hlen, List.getElem?_eq_getElem hlen⟩
  rcases player_eq_or_eq_other p q with rfl | rfl
  · exact hq
  · exact absurd hq hno

private theorem checkBandTree4_lookup {w K T : Nat} {win : Bool} {tbl : BandTable4} :
    ∀ d t i st, checkBandTree4 w K T win tbl t = true →
      BandTree4.lookup d t i = some st →
      checkBandState4 w K T win tbl st = true := by
  intro d
  induction d with
  | zero =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree4.lookup] at hlu
    | leaf st' =>
      simp only [BandTree4.lookup, Option.some.injEq] at hlu
      subst hlu; exact hchk
    | node _ _ => simp [BandTree4.lookup] at hlu
  | succ d ih =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree4.lookup] at hlu
    | leaf _ => simp [BandTree4.lookup] at hlu
    | node l r =>
      simp only [checkBandTree4, both_iff] at hchk
      simp only [BandTree4.lookup] at hlu
      split at hlu
      · exact ih r i st hchk.2 hlu
      · exact ih l i st hchk.1 hlu

private theorem checkAllCols4_get {w K T : Nat} {win : Bool} {tbl : BandTable4} {st : BandState4} :
    ∀ n, checkAllCols4 w K T win tbl st n = true →
      ∀ c, c < n → checkColMove4 w K T win tbl st c = true := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    simp only [checkAllCols4, both_iff] at h
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
    · exact ih h.1 c hlt
    · exact h.2

private theorem checkStateMatch4_elim {tbl : BandTable4}
    {j mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2}
    (h : checkStateMatch4 tbl j mineLo oppLo mineTop oppTop shifted loose cols = true) :
    ∃ st, tbl.get? j = some st ∧ st.mineLo = mineLo ∧ st.oppLo = oppLo ∧
      st.mineTop = mineTop ∧ st.oppTop = oppTop ∧
      st.shifted = shifted ∧ st.loose = loose ∧ st.cols = cols := by
  unfold checkStateMatch4 at h
  cases hg : tbl.get? j with
  | none => simp [hg] at h
  | some st =>
    simp only [hg, both_iff, beq_iff, eqCols2_iff] at h
    exact ⟨st, rfl, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

private theorem testBit_clearBit {mask d c : Nat} :
    (clearBit mask d).testBit c = if c = d then false else mask.testBit c := by
  unfold clearBit
  rw [xor_eq, land_eq, Nat.testBit_xor, Nat.testBit_and, Nat.testBit_two_pow]
  by_cases h : c = d
  · subst h; simp
  · have hne : decide (d = c) = false := decide_eq_false (Ne.symm h)
    simp [h, hne]

private theorem testBit_looseColsMaskList :
    ∀ (xs : List ColBand2) (k c : Nat),
      (looseColsMaskList xs k).testBit c = true ↔
        k ≤ c ∧ ∃ (hc : c - k < xs.length), xs[c - k] = .midLoose
  | [], k, c => by simp [looseColsMaskList]
  | x :: xs, k, c => by
    cases x with
    | midLoose =>
      simp only [looseColsMaskList, lor_eq, Nat.testBit_or, Bool.or_eq_true,
        testBit_looseColsMaskList xs (k + 1) c, Nat.testBit_two_pow, decide_eq_true_eq]
      constructor
      · rintro (⟨hk1, hc, hml⟩ | rfl)
        · refine ⟨by omega, by simp; omega, ?_⟩
          have hsub : c - k = (c - (k + 1)) + 1 := by omega
          simpa [hsub] using hml
        · exact ⟨Nat.le_refl _, by simp, by simp⟩
      · rintro ⟨hk, hc, hml⟩
        by_cases e : c = k
        · exact .inr e.symm
        · left
          have hsub : c - k = (c - (k + 1)) + 1 := by omega
          simp only [List.length_cons] at hc
          refine ⟨by omega, by omega, ?_⟩
          simpa [hsub] using hml
    | low _ | midEven | midEvenShifted | midOdd | midUsed | top _ =>
      simp only [looseColsMaskList, testBit_looseColsMaskList xs (k + 1) c]
      constructor
      · rintro ⟨hk1, hc, hml⟩
        refine ⟨by omega, by simp; omega, ?_⟩
        have hsub : c - k = (c - (k + 1)) + 1 := by omega
        simpa [hsub] using hml
      · rintro ⟨hk, hc, hml⟩
        by_cases e : c = k
        · subst e; simp at hml
        · have hsub : c - k = (c - (k + 1)) + 1 := by omega
          simp only [List.length_cons] at hc
          refine ⟨by omega, by omega, ?_⟩
          simpa [hsub] using hml

private theorem testBit_looseColsMask {cols : Array ColBand2} (n c : Nat) :
    (looseColsMask cols n).testBit c = true ↔
      ∃ (hc : c < cols.size), cols[c] = .midLoose := by
  unfold looseColsMask
  rw [testBit_looseColsMaskList]
  simp only [Nat.zero_le, Nat.sub_zero, true_and]
  rfl

private theorem testBit_mirrorColMask_aux {w mask : Nat} :
    ∀ n c, n ≤ w →
      ((mirrorColMask w mask n).testBit c = true ↔
        c < w ∧ w - n ≤ c ∧ mask.testBit (w - 1 - c) = true) := by
  intro n
  induction n with
  | zero =>
    intro c _
    rw [mirrorColMask_eq_aux]
    simp only [mirrorColMaskAux, Nat.zero_testBit, Bool.false_eq_true, false_iff]
    omega
  | succ n ih =>
    intro c hnw
    rw [mirrorColMask_eq_aux]
    unfold mirrorColMaskAux
    cases hm : mask.testBit n with
    | false =>
      dsimp only
      rw [← mirrorColMask_eq_aux, ih c (by omega)]
      constructor
      · intro ⟨h1, h2, h3⟩; exact ⟨h1, by omega, h3⟩
      · intro ⟨h1, h2, h3⟩
        have hne : w - 1 - c ≠ n := fun e => by rw [e, hm] at h3; simp at h3
        exact ⟨h1, by omega, h3⟩
    | true =>
      dsimp only
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ← mirrorColMask_eq_aux, ih c (by omega), Nat.testBit_two_pow, decide_eq_true_eq]
      constructor
      · rintro (⟨h1, h2, h3⟩ | heq)
        · exact ⟨h1, by omega, h3⟩
        · have : w - 1 - c = n := by omega
          exact ⟨by omega, by omega, by rwa [this]⟩
      · rintro ⟨h1, h2, h3⟩
        by_cases e : c = w - 1 - n
        · exact .inr e.symm
        · exact .inl ⟨h1, by omega, h3⟩

private theorem testBit_mirrorColMask {w mask c : Nat} :
    (mirrorColMask w mask w).testBit c = true ↔ c < w ∧ mask.testBit (w - 1 - c) = true := by
  rw [testBit_mirrorColMask_aux w c (Nat.le_refl w)]
  simp

private theorem testBit_mirrorColMask_eq {w mask c : Nat} (hc : c < w) :
    (mirrorColMask w mask w).testBit c = mask.testBit (w - 1 - c) := by
  cases h1 : (mirrorColMask w mask w).testBit c with
  | true =>
    exact ((testBit_mirrorColMask.1 h1).2).symm
  | false =>
    cases h2 : mask.testBit (w - 1 - c) with
    | false => rfl
    | true =>
      have := testBit_mirrorColMask.2 ⟨hc, h2⟩
      rw [h1] at this; simp at this

/-! ## Mirror Symmetry for `BandInv4` -/

private theorem empties_mirrorBoard_aux2 {w h : Nat} {b : Board} :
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

private theorem empties_mirrorBoard2 {w h : Nat} {b : Board} :
    empties h (mirrorBoard w b) w = empties h b w := by
  simpa [empties] using empties_mirrorBoard_aux2 (w := w) (h := h) (b := b) w (Nat.le_refl w)

private theorem forces_congr2 {w h : Nat} {p : Player} :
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

private theorem forces_mirrorBoard_imp2 {w h : Nat} {p : Player} :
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
          forces_congr2 n q.other _ _ (mirrorBoard_drop_eq hcw)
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
          forces_congr2 n q.other _ _ hdeq ((mirrorBoard_fits hf).drop hcm)
            (mirrorBoard_fits (hf.drop hc)) hf'
        exact ih q.other (b.drop q c) (hf.drop hc) hf''

private theorem forces_mirrorBoard2 {w h : Nat} {p : Player} {n : Nat} {q : Player} {b : Board}
    (hf : Fits w h b) : Forces w h p n q (mirrorBoard w b) ↔ Forces w h p n q b :=
  ⟨forces_mirrorBoard_imp2 n q b hf, fun hb => by
    have h1 : Forces w h p n q (mirrorBoard w (mirrorBoard w b)) :=
      forces_congr2 n q b _ (fun x hx => (mirrorBoard_inv x hx).symm) hf (mirrorBoard_fits (mirrorBoard_fits hf)) hb
    exact forces_mirrorBoard_imp2 n q (mirrorBoard w b) (mirrorBoard_fits hf) h1⟩

private theorem holds_mirrorBoard2 {w h : Nat} {win : Bool} {p : Player} {b : Board}
    (hf : Fits w h b) (hm : Holds w h win p (mirrorBoard w b)) : Holds w h win p b := by
  unfold Holds at hm ⊢
  rw [empties_mirrorBoard2] at hm
  cases win with
  | true =>
    rw [ite_eq_left rfl] at hm ⊢
    exact (forces_mirrorBoard2 hf).1 hm
  | false =>
    rw [ite_eq_right (by simp)] at hm ⊢
    exact fun h => hm ((forces_mirrorBoard2 hf).2 h)

private theorem bandInv2_mirrorBoard {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2} {st : BandState4}
    (hinv : BandInv4 w K T m p b { mineLo, oppLo, mineTop, oppTop, shifted, loose, cols })
    (hml : st.mineLo = mirrorMask (K + 4) w mineLo)
    (hol : st.oppLo = mirrorMask (K + 4) w oppLo)
    (hmt : st.mineTop = mirrorMask (T + 3) w mineTop)
    (hot : st.oppTop = mirrorMask (T + 3) w oppTop)
    (hsh : st.shifted = mirrorColMask w shifted w)
    (hlo : st.loose = mirrorColMask w loose w)
    (hcols : eqColsRev2 w st.cols cols = true) :
    BandInv4 w K T m p (mirrorBoard w b) st := by
  simp only [eqColsRev2, both_iff, beq_iff] at hcols
  obtain ⟨hsz_st, hsz_c, hrev⟩ := hcols
  refine ⟨mirrorBoard_fits hinv.fits, hsz_st, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
    have hrev_eq : st.cols.toList = cols.toList.reverse := (eqColsList2_iff _ _).1 hrev
    have h2 : w - 1 - c < cols.size := by omega
    have hget : st.cols[c] = cols[w - 1 - c]'h2 := by
      have hlen_c : cols.toList.length = w := hsz_c
      change st.cols.toList[c] = cols.toList[w - 1 - c]
      simp [hrev_eq, List.getElem_reverse, hlen_c]
    rw [hget]
    have hmc := hinv.colMode (w - 1 - c) h2
    have hlen : (mirrorBoard w b c).length = (b (w - 1 - c)).length := by simp [mirrorBoard, hcw]
    have hshc : st.shifted.testBit c = shifted.testBit (w - 1 - c) := by
      rw [hsh]; exact testBit_mirrorColMask_eq hcw
    have hloc : st.loose.testBit c = loose.testBit (w - 1 - c) := by
      rw [hlo]; exact testBit_mirrorColMask_eq hcw
    cases hcx : cols[w - 1 - c]'h2 with
    | low r' =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc]; exact hmc
    | midLoose =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc, mirrorBoard_has]
      exact ⟨hmc.1, ⟨hcw, hmc.2.1⟩, hmc.2.2⟩
    | midEven =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2.1⟩, hmc.2.2.2.2.2⟩
    | midEvenShifted =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2.1⟩, hmc.2.2.2.2.2⟩
    | midOdd =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc, mirrorBoard_has, mirrorBoard_has]
      exact ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ⟨hcw, hmc.2.2.2.2.1⟩, hmc.2.2.2.2.2⟩
    | midUsed =>
      simp only [hcx] at hmc ⊢
      rw [hlen, hshc, hloc, mirrorBoard_has, mirrorBoard_has]
      refine ⟨hmc.1, hmc.2.1, hmc.2.2.1, ⟨hcw, hmc.2.2.2.1⟩, ?_⟩
      rcases hmc.2.2.2.2 with ⟨hq, hlo'⟩ | hsh'
      · exact .inl ⟨⟨hcw, hq⟩, hlo'⟩
      · exact .inr hsh'
    | top t' =>
      simp only [hcx] at hmc ⊢; rw [hlen]; exact hmc
  · intro c r hr1 hr2 hh
    obtain ⟨hcw, hh'⟩ := mirrorBoard_has.1 hh
    rcases hinv.mid_above (w - 1 - c) r hr1 hr2 hh' with ⟨hrK, hqK, hloc⟩ | ⟨s, hs, hps⟩
    · exact .inl ⟨hrK, mirrorBoard_has.2 ⟨hcw, hqK⟩, by rw [hlo, testBit_mirrorColMask_eq hcw]; exact hloc⟩
    · exact .inr ⟨s, hs, mirrorBoard_has.2 ⟨hcw, hps⟩⟩
  · intro c r hr1 hr2 hpk hshc hmod hh
    obtain ⟨hcw, hpk'⟩ := mirrorBoard_has.1 hpk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    rw [hsh, testBit_mirrorColMask_eq hcw] at hshc
    exact hinv.mid_even (w - 1 - c) r hr1 hr2 hpk' hshc hmod hh'
  · intro c r hr1 hr2 hqk hloc hmod hh
    obtain ⟨hcw, hqk'⟩ := mirrorBoard_has.1 hqk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    rw [hlo, testBit_mirrorColMask_eq hcw] at hloc
    exact hinv.mid_loose (w - 1 - c) r hr1 hr2 hqk' hloc hmod hh'
  · intro c hqk hloc hh
    obtain ⟨hcw, hqk'⟩ := mirrorBoard_has.1 hqk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    rw [hlo, testBit_mirrorColMask_eq hcw] at hloc
    exact hinv.mid_odd_K (w - 1 - c) hqk' hloc hh'
  · intro c r hr1 hr2 hqk hloc hshc hmod hh
    obtain ⟨hcw, hqk'⟩ := mirrorBoard_has.1 hqk
    obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
    rw [hlo, testBit_mirrorColMask_eq hcw] at hloc
    rw [hsh, testBit_mirrorColMask_eq hcw] at hshc
    exact hinv.mid_odd_even (w - 1 - c) r hr1 hr2 hqk' hloc hshc hmod hh'

private theorem band2_step_ih {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable4}
    {b2 : Board} {j mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2}
    (hmatch : checkStateMatchOrMirror4 w K T tbl j mineLo oppLo mineTop oppTop shifted loose cols = true)
    (hinv : BandInv4 w K T m p b2 { mineLo, oppLo, mineTop, oppTop, shifted, loose, cols })
    (hnp : ¬b2.Four w (K + 2 * m + T) p)
    (hIH : ∀ b' j' st', empties (K + 2 * m + T) b' w = empties (K + 2 * m + T) b2 w →
      tbl.get? j' = some st' → BandInv4 w K T m p b' st' → ¬b'.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b') :
    Holds w (K + 2 * m + T) win p b2 := by
  unfold checkStateMatchOrMirror4 at hmatch
  cases hg : tbl.get? j with
  | none => simp [hg] at hmatch
  | some st =>
    simp only [hg, Bool.or_eq_true, both_iff, beq_iff, eqCols2_iff, mirrorMask0_eq] at hmatch
    rcases hmatch with ⟨hml, hol, hmt, hot, hsh, hlo, hcols'⟩ | ⟨hml, hol, hmt, hot, hsh, hlo, hcols⟩
    · refine hIH b2 j st rfl hg ?_ hnp
      exact ⟨hinv.fits, hcols' ▸ hinv.size, hml ▸ hinv.mineLo, hol ▸ hinv.oppLo,
        hmt ▸ hinv.mineTop, hot ▸ hinv.oppTop, fun c hc => by
          have hc' : c < cols.size := hcols' ▸ hc
          have h := hinv.colMode c hc'
          simpa [hcols', hsh, hlo] using h,
        hlo ▸ hinv.mid_above, hsh ▸ hinv.mid_even, hlo ▸ hinv.mid_loose,
        hlo ▸ hinv.mid_odd_K, hlo ▸ hsh ▸ hinv.mid_odd_even⟩
    · refine holds_mirrorBoard2 hinv.fits ?_
      refine hIH (mirrorBoard w b2) j st empties_mirrorBoard2 hg
        (bandInv2_mirrorBoard hinv hml hol hmt hot hsh hlo hcols)
        (fun h4 => hnp (mirrorBoard_four_imp h4))

/-! ## `pSure2` Soundness -/

private theorem pSureLo2_subset {K m : Nat} {p : Player} {b : Board}
    {mineLo oppLo shifted loose : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hmode : ∀ c (hc : c < cols.size),
      match cols[c] with
      | .midOdd => K < (b c).length
      | .midUsed => K + 2 ≤ (b c).length
      | .top _ => K + 2 * m ≤ (b c).length
      | _ => True)
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd_K : ∀ c, b.Has p.other c (K - 1) → loose.testBit c = false → ¬b.Has p.other c K)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r) :
    ∀ n c r, r ≤ K + 4 →
      (pSureLo2 K mineLo oppLo shifted loose cols n).testBit (bit (K + 4) c r) = true →
      r < K + 4 ∧ b.Has p c r := by
  intro n
  induction n with
  | zero =>
    intro c r hr hbit
    have := (hmineLo c r hr).1 hbit
    exact ⟨by omega, this.2⟩
  | succ n ih =>
    intro c r hr hbit
    unfold pSureLo2 at hbit
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn] at hbit
      have hmn := hmode n hn
      cases hcn : cols[n] with
      | low _ | midLoose | midEven | midEvenShifted =>
        simp only [hcn] at hbit; exact ih c r hr hbit
      | midOdd =>
        simp only [hcn] at hbit hmn
        split at hbit
        · next hcond =>
          simp only [Bool.and_eq_true, Bool.not_eq_true'] at hcond
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
            bit_inj (by omega) hr] at hbit
          rcases hbit with hprev | ⟨rfl, rfl⟩
          · exact ih c r hr hprev
          · have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1).2
            exact ⟨by omega, has_p_of_not_other hmn (hmid_odd_K n hqK hcond.2)⟩
        · exact ih c r hr hbit
      | midUsed =>
        simp only [hcn] at hbit hmn
        split at hbit
        · next hcond =>
          simp only [Bool.and_eq_true, Bool.not_eq_true'] at hcond
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
            bit_inj (by omega) hr] at hbit
          rcases hbit with hprev | ⟨rfl, rfl⟩
          · exact ih c r hr hprev
          · have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1).2
            exact ⟨by omega, has_p_of_not_other (by omega) (hmid_odd_K n hqK hcond.2)⟩
        · split at hbit
          · next hcond =>
            simp only [Bool.and_eq_true] at hcond
            rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
              bit_inj (by omega) hr] at hbit
            rcases hbit with hprev | ⟨rfl, rfl⟩
            · exact ih c r hr hprev
            · have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1).2
              exact ⟨by omega, has_p_of_not_other (by omega) (hmid_loose n (K + 1) (by omega) (by omega) hqK hcond.2 (by omega))⟩
          · exact ih c r hr hbit
      | top _ =>
        simp only [hcn] at hbit hmn
        split at hbit
        · next hcond =>
          simp only [Bool.and_eq_true, Bool.not_eq_true'] at hcond
          have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1).2
          split at hbit
          · next hsh =>
            simp only [Bool.not_eq_true'] at hsh
            rw [lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true,
              Nat.testBit_two_pow, Nat.testBit_two_pow, decide_eq_true_eq, decide_eq_true_eq,
              bit_inj (by omega) hr, bit_inj (by omega) hr] at hbit
            rcases hbit with (hprev | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩
            · exact ih c r hr hprev
            · exact ⟨by omega, has_p_of_not_other (by omega) (hmid_odd_K n hqK hcond.2)⟩
            · exact ⟨by omega, has_p_of_not_other (by omega) (hmid_odd_even n (K + 2) (by omega) (by omega) hqK hcond.2 hsh (by omega))⟩
          · rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
              bit_inj (by omega) hr] at hbit
            rcases hbit with hprev | ⟨rfl, rfl⟩
            · exact ih c r hr hprev
            · exact ⟨by omega, has_p_of_not_other (by omega) (hmid_odd_K n hqK hcond.2)⟩
        · split at hbit
          · next hcond =>
            simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at hcond
            rw [lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true,
              Nat.testBit_two_pow, Nat.testBit_two_pow, decide_eq_true_eq, decide_eq_true_eq,
              bit_inj (by omega) hr, bit_inj (by omega) hr] at hbit
            rcases hbit with (hprev | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩
            · exact ih c r hr hprev
            · refine ⟨by omega, has_p_of_not_other (by omega) ?_⟩
              rcases hcond with ⟨hpK, hsh⟩ | ⟨hqK, hlo⟩
              · exact hmid_even n (K + 1) (by omega) (by omega) ((hmineLo n (K - 1) (by omega)).1 hpK).2 hsh (by omega)
              · exact hmid_loose n (K + 1) (by omega) (by omega) ((hoppLo n (K - 1) (by omega)).1 hqK).2 hlo (by omega)
            · refine ⟨by omega, has_p_of_not_other (by omega) ?_⟩
              rcases hcond with ⟨hpK, hsh⟩ | ⟨hqK, hlo⟩
              · exact hmid_even n (K + 3) (by omega) (by omega) ((hmineLo n (K - 1) (by omega)).1 hpK).2 hsh (by omega)
              · exact hmid_loose n (K + 3) (by omega) (by omega) ((hoppLo n (K - 1) (by omega)).1 hqK).2 hlo (by omega)
          · exact ih c r hr hbit
    · rw [dite_eq_right hn] at hbit; exact ih c r hr hbit

private theorem pSureTop2_subset {K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo mineTop shifted loose : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hmineTop : ∀ c r, r ≤ T + 3 →
      (mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p c (K + 2 * m + (r - 3))))
    (hmode : ∀ c (hc : c < cols.size),
      match cols[c] with
      | .top _ => K + 2 * m ≤ (b c).length
      | _ => True)
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r) :
    ∀ n c r, r ≤ T + 3 →
      (pSureTop2 K T mineLo oppLo mineTop shifted loose cols n).testBit (bit (T + 3) c r) = true →
      r < T + 3 ∧ b.Has p c (K + 2 * m - 3 + r) := by
  intro n
  induction n with
  | zero =>
    intro c r hr hbit
    have := (hmineTop c r hr).1 hbit
    refine ⟨by omega, ?_⟩
    rw [show K + 2 * m - 3 + r = K + 2 * m + (r - 3) by omega]
    exact this.2.2
  | succ n ih =>
    intro c r hr hbit
    unfold pSureTop2 at hbit
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn] at hbit
      have hmn := hmode n hn
      cases hcn : cols[n] with
      | low _ | midLoose | midEven | midEvenShifted | midOdd | midUsed =>
        simp only [hcn] at hbit; exact ih c r hr hbit
      | top _ =>
        simp only [hcn] at hbit hmn
        split at hbit
        · next hcond =>
          simp only [Bool.and_eq_true, Bool.not_eq_true'] at hcond
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
            bit_inj (by omega) hr] at hbit
          rcases hbit with hprev | ⟨rfl, rfl⟩
          · exact ih c r hr hprev
          · have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1.1).2
            exact ⟨by omega, has_p_of_not_other (by omega) (hmid_odd_even n (K + 2 * m - 3 + 1) (by omega) (by omega) hqK hcond.1.2 hcond.2 (by omega))⟩
        · split at hbit
          · next hcond =>
            simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at hcond
            rw [lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true,
              Nat.testBit_two_pow, Nat.testBit_two_pow, decide_eq_true_eq, decide_eq_true_eq,
              bit_inj (by omega) hr, bit_inj (by omega) hr] at hbit
            rcases hbit with (hprev | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩
            · exact ih c r hr hprev
            · refine ⟨by omega, has_p_of_not_other (by omega) ?_⟩
              rcases hcond with ⟨hpK, hsh⟩ | ⟨hqK, hlo⟩
              · exact hmid_even n (K + 2 * m - 3 + 0) (by omega) (by omega) ((hmineLo n (K - 1) (by omega)).1 hpK).2 hsh (by omega)
              · exact hmid_loose n (K + 2 * m - 3 + 0) (by omega) (by omega) ((hoppLo n (K - 1) (by omega)).1 hqK).2 hlo (by omega)
            · refine ⟨by omega, has_p_of_not_other (by omega) ?_⟩
              rcases hcond with ⟨hpK, hsh⟩ | ⟨hqK, hlo⟩
              · exact hmid_even n (K + 2 * m - 3 + 2) (by omega) (by omega) ((hmineLo n (K - 1) (by omega)).1 hpK).2 hsh (by omega)
              · exact hmid_loose n (K + 2 * m - 3 + 2) (by omega) (by omega) ((hoppLo n (K - 1) (by omega)).1 hqK).2 hlo (by omega)
          · exact ih c r hr hbit
    · rw [dite_eq_right hn] at hbit; exact ih c r hr hbit

private theorem pSureEvenCols2_subset {K m r : Nat} {p : Player} {b : Board}
    {oppLo shifted loose : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K) (hr1 : K ≤ r) (hr2 : r < K + 2 * m) (hmod : (r - K) % 2 = 0)
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hmode : ∀ c (hc : c < cols.size), match cols[c] with | .top _ => K + 2 * m ≤ (b c).length | _ => True)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r) :
    ∀ n c, (pSureEvenCols2 K oppLo shifted loose cols n).testBit c = true → b.Has p c r := by
  intro n
  induction n with
  | zero => intro c h; simp [pSureEvenCols2] at h
  | succ n ih =>
    intro c h
    unfold pSureEvenCols2 at h
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn] at h
      have hmn := hmode n hn
      cases hcn : cols[n] with
      | top _ =>
        simp only [hcn] at h hmn
        split at h
        · next hcond =>
          simp only [Bool.and_eq_true, Bool.not_eq_true'] at hcond
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at h
          rcases h with hprev | rfl
          · exact ih c hprev
          · have hqK := ((hoppLo n (K - 1) (by omega)).1 hcond.1.1).2
            exact has_p_of_not_other (by omega) (hmid_odd_even n r hr1 hr2 hqK hcond.1.2 hcond.2 hmod)
        · exact ih c h
      | low _ | midLoose | midEven | midEvenShifted | midOdd | midUsed =>
        simp only [hcn] at h; exact ih c h
    · rw [dite_eq_right hn] at h; exact ih c h

private theorem pSureOddCols2_subset {K m r : Nat} {p : Player} {b : Board}
    {mineLo oppLo shifted loose : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K) (hr1 : K ≤ r) (hr2 : r < K + 2 * m) (hmod : (r - K) % 2 = 1)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hmode : ∀ c (hc : c < cols.size), match cols[c] with | .top _ => K + 2 * m ≤ (b c).length | _ => True)
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r) :
    ∀ n c, (pSureOddCols2 K mineLo oppLo shifted loose cols n).testBit c = true → b.Has p c r := by
  intro n
  induction n with
  | zero => intro c h; simp [pSureOddCols2] at h
  | succ n ih =>
    intro c h
    unfold pSureOddCols2 at h
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn] at h
      have hmn := hmode n hn
      cases hcn : cols[n] with
      | top _ =>
        simp only [hcn] at h hmn
        split at h
        · next hcond =>
          simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at hcond
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at h
          rcases h with hprev | rfl
          · exact ih c hprev
          · refine has_p_of_not_other (by omega) ?_
            rcases hcond with ⟨hpK, hsh⟩ | ⟨hqK, hlo⟩
            · exact hmid_even n r hr1 hr2 ((hmineLo n (K - 1) (by omega)).1 hpK).2 hsh hmod
            · exact hmid_loose n r hr1 hr2 ((hoppLo n (K - 1) (by omega)).1 hqK).2 hlo hmod
        · exact ih c h
      | low _ | midLoose | midEven | midEvenShifted | midOdd | midUsed =>
        simp only [hcn] at h; exact ih c h
    · rw [dite_eq_right hn] at h; exact ih c h

private theorem checkPSureWin2_sound {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo mineTop shifted loose : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLo : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p c r))
    (hoppLo : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b.Has p.other c r))
    (hmineTop : ∀ c r, r ≤ T + 3 →
      (mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b.Has p c (K + 2 * m + (r - 3))))
    (hmode : ∀ c (hc : c < cols.size),
      match cols[c] with
      | .midOdd => K < (b c).length
      | .midUsed => K + 2 ≤ (b c).length
      | .top _ => K + 2 * m ≤ (b c).length
      | _ => True)
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd_K : ∀ c, b.Has p.other c (K - 1) → loose.testBit c = false → ¬b.Has p.other c K)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r)
    (hchk : checkPSureWin2 w K T mineLo oppLo mineTop shifted loose cols = true) :
    b.Four w (K + 2 * m + T) p := by
  unfold checkPSureWin2 at hchk
  rw [Bool.or_eq_true] at hchk
  rcases hchk with h4lo | h4top
  · exact four_of_lo_subset hb
      (pSureLo2_subset hK hm hmineLo hoppLo hmode hmid_even hmid_loose hmid_odd_K hmid_odd_even w) h4lo
  · exact four_of_top_subset hb
      (pSureTop2_subset hK hm hmineLo hoppLo hmineTop
        (fun c hc => by have := hmode c hc; cases h : cols[c] <;> simp [h] at this ⊢; exact this)
        hmid_even hmid_loose hmid_odd_even w) h4top


/-! ## `claimOdd4_sound` — Zero-Bit Odd-Parity Singleton Cascade Soundness -/

private theorem colRangeBits_mem {H c hi : Nat} :
    ∀ fuel r0 y, y ≤ H → r0 ≤ y → y < hi → y < r0 + fuel →
      (colRangeBits H c hi fuel r0).testBit (bit H c y) = true := by
  intro fuel
  induction fuel with
  | zero => intro r0 y _ h1 _ h3; omega
  | succ fuel ih =>
    intro r0 y hy h1 h2 h3
    unfold colRangeBits
    have hr0 : r0 < hi := by omega
    rw [ite_eq_left hr0, lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases e : y = r0
    · subst e; left; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
    · right; exact ih (r0 + 1) y hy (by omega) h2 (by omega)

private theorem colLoStepBits_mem {K c : Nat} :
    ∀ fuel r0 y, y < K → r0 ≤ y → (y - r0) % 2 = 0 → y < r0 + 2 * fuel →
      (colLoStepBits K c fuel r0).testBit (bit (K + 4) c y) = true := by
  intro fuel
  induction fuel with
  | zero => intro r0 y _ h1 _ h3; omega
  | succ fuel ih =>
    intro r0 y hy h1 hm h3
    unfold colLoStepBits
    have hr0 : r0 < K := by omega
    rw [ite_eq_left hr0, lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases e : y = r0
    · subst e; left; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
    · right; exact ih (r0 + 2) y hy (by omega) (by omega) (by omega)

private theorem colEvenBits_mem {T c : Nat} :
    ∀ fuel r0 y, y < T → r0 ≤ y → (y - r0) % 2 = 0 → y < r0 + 2 * fuel →
      (colEvenBits T c fuel r0).testBit (bit (T + 3) c (3 + y)) = true := by
  intro fuel
  induction fuel with
  | zero => intro r0 y _ h1 _ h3; omega
  | succ fuel ih =>
    intro r0 y hy h1 hm h3
    unfold colEvenBits
    have hr0 : r0 < T := by omega
    rw [ite_eq_left hr0, lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases e : y = r0
    · subst e; left; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
    · right; exact ih (r0 + 2) y hy (by omega) (by omega) (by omega)

private theorem colAllBits_mem {T c : Nat} :
    ∀ fuel r0 y, y < T → r0 ≤ y → y < r0 + fuel →
      (colAllBits T c fuel r0).testBit (bit (T + 3) c (3 + y)) = true := by
  intro fuel
  induction fuel with
  | zero => intro r0 y _ h1 h3; omega
  | succ fuel ih =>
    intro r0 y hy h1 h3
    unfold colAllBits
    have hr0 : r0 < T := by omega
    rw [ite_eq_left hr0, lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases e : y = r0
    · subst e; left; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
    · right; exact ih (r0 + 1) y hy (by omega) (by omega)

private theorem coColsOk_get {K T loose cs : Nat} {cols : Array ColBand2} :
    ∀ n, coColsOk K T loose cs cols n = true →
      ∀ c (hc : c < cols.size), c < n →
        (if c = cs then isOddBandCol K T loose c cols[c] = true
         else isEvenBandCol K T cols[c] = true) := by
  intro n
  induction n with
  | zero => intro _ _ _ hlt; omega
  | succ n ih =>
    intro h c hc hlt
    unfold coColsOk at h
    split at h
    · rw [both_iff] at h
      by_cases e : c = n
      · subst e
        by_cases ecs : c = cs
        · simp [ecs] at h ⊢; exact h.2
        · simp [ecs] at h ⊢; exact h.2
      · exact ih h.1 c hc (by omega)
    · cases h

private theorem coNLo_mono {K mineLo oppLo shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n i, oppLo.testBit i = true → (coNLo K mineLo oppLo shifted loose cs cols n).testBit i = true := by
  intro n
  induction n with
  | zero => intro i h; exact h
  | succ n ih =>
    intro i h
    have hi := ih i h
    unfold coNLo
    split
    · split
      · cases hcb : cols[n] <;> simp [hcb, Nat.testBit_or, hi]
      · cases hcb : cols[n] <;> simp [hcb, Nat.testBit_or, hi]
    · exact hi

private theorem coNLo_step_mono {K mineLo oppLo shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coNLo K mineLo oppLo shifted loose cs cols n).testBit i = true →
      (coNLo K mineLo oppLo shifted loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coNLo
      split
      · split
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
      · exact hm

private theorem coVLo_step_mono {w K oppLo loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coVLo w K oppLo loose cs cols n).testBit i = true →
      (coVLo w K oppLo loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coVLo
      split
      · cases hcb : cols[m] <;> simp only [hcb] <;> (try split) <;> simp [Nat.testBit_or, hm]
      · exact hm

private theorem coOppLoVert_step_mono {K oppLo loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coOppLoVert K oppLo loose cs cols n).testBit i = true →
      (coOppLoVert K oppLo loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coOppLoVert
      split
      · split
        · cases hcb : cols[m] <;> simp only [hcb] <;> (try split) <;> simp [Nat.testBit_or, hm]
        · cases hcb : cols[m] <;> simp only [hcb] <;> (try split) <;> simp [Nat.testBit_or, hm]
      · exact hm

private theorem coNTop_mono {K T mineLo oppLo oppTop shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n i, oppTop.testBit i = true → (coNTop K T mineLo oppLo oppTop shifted loose cs cols n).testBit i = true := by
  intro n
  induction n with
  | zero => intro i h; exact h
  | succ n ih =>
    intro i h
    have hi := ih i h
    unfold coNTop
    split
    · split
      · cases hcb : cols[n] <;> simp [hcb, Nat.testBit_or, hi]
      · cases hcb : cols[n] <;> simp [hcb, Nat.testBit_or, hi]
    · exact hi

private theorem coNTop_step_mono {K T mineLo oppLo oppTop shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coNTop K T mineLo oppLo oppTop shifted loose cs cols n).testBit i = true →
      (coNTop K T mineLo oppLo oppTop shifted loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coNTop
      split
      · split
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
      · exact hm

private theorem coFOddTopMask_mem {K T mineLo oppLo shifted loose c : Nat} {cols : Array ColBand2} :
    ∀ n (hc : c < cols.size), c < n →
      (∃ tt, cols[c] = .top tt) →
      coFOddTop K mineLo oppLo shifted loose c = true →
      (coFOddTopMask K T mineLo oppLo shifted loose cols n).testBit (bit (T + 3) c 0) = true := by
  intro n
  induction n with
  | zero => intro _ hlt; omega
  | succ n ih =>
    intro hc hlt htop hf
    unfold coFOddTopMask
    by_cases e : c = n
    · subst e
      rw [dite_eq_left hc]
      obtain ⟨tt, htt⟩ := htop
      rw [htt, ite_eq_left hf, lor_eq, Nat.testBit_or, Bool.or_eq_true]
      right; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
    · have hp := ih hc (by omega) htop hf
      split
      · cases hcb : cols[n] <;> simp only [hcb] <;> (try split) <;> simp [Nat.testBit_or, hp]
      · exact hp

private theorem coVTop_step_mono {w K T mineLo oppLo oppTop shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coVTop w K T mineLo oppLo oppTop shifted loose cs cols n).testBit i = true →
      (coVTop w K T mineLo oppLo oppTop shifted loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coVTop
      split
      · cases hcb : cols[m] <;> simp only [hcb] <;> (try split) <;> (try split) <;> (try split) <;> simp [Nat.testBit_or, hm]
      · exact hm

private theorem coOppTopVert_step_mono {K T mineLo oppLo oppTop shifted loose cs : Nat} {cols : Array ColBand2} :
    ∀ n m i, n ≤ m →
      (coOppTopVert K T mineLo oppLo oppTop shifted loose cs cols n).testBit i = true →
      (coOppTopVert K T mineLo oppLo oppTop shifted loose cs cols m).testBit i = true := by
  intro n m i hnm
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; exact id
  | succ m ih =>
    intro h
    by_cases e : n = m + 1
    · subst e; exact h
    · have hm := ih (by omega) h
      unfold coOppTopVert
      split
      · split
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
        · cases hcb : cols[m] <;> simp [hcb, Nat.testBit_or, hm]
      · exact hm

private theorem top_col_k1_cases {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b st) {x : Nat} (hx : x < st.cols.size)
    (htop : ∃ tt, st.cols[x] = .top tt) :
    (b.Has p x (K - 1) ∧ st.mineLo.testBit (bit (K + 4) x (K - 1)) = true) ∨
    (b.Has p.other x (K - 1) ∧ st.oppLo.testBit (bit (K + 4) x (K - 1)) = true) := by
  obtain ⟨tt, htt⟩ := htop
  have hmx := hinv.colMode x hx
  simp only [htt] at hmx
  have hlen : K - 1 < (b x).length := by omega
  obtain ⟨q, hq⟩ : ∃ q, b.Has q x (K - 1) := ⟨(b x)[K - 1]'hlen, List.getElem?_eq_getElem hlen⟩
  rcases player_eq_or_eq_other p q with rfl | rfl
  · exact .inl ⟨hq, (hinv.mineLo x (K - 1) (by omega)).2 ⟨by omega, hq⟩⟩
  · exact .inr ⟨hq, (hinv.oppLo x (K - 1) (by omega)).2 ⟨by omega, hq⟩⟩

private theorem coFOddTop_of_has {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b st) {x y : Nat} (hx : x < st.cols.size)
    (htop : ∃ tt, st.cols[x] = .top tt) (hy1 : K ≤ y) (hy2 : y < K + 2 * m) (hodd : (y - K) % 2 = 1)
    (hh : b.Has p.other x y) :
    coFOddTop K st.mineLo st.oppLo st.shifted st.loose x = true := by
  unfold coFOddTop
  rcases top_col_k1_cases hK hm hinv hx htop with ⟨hpK, hpB⟩ | ⟨hqK, hqB⟩
  · have hsh : st.shifted.testBit x = true := by
      cases hs : st.shifted.testBit x with
      | true => rfl
      | false => exact absurd hh (hinv.mid_even x y hy1 hy2 hpK hs hodd)
    simp [hpB, hsh]
  · have hlo : st.loose.testBit x = false := by
      cases hl : st.loose.testBit x with
      | false => rfl
      | true => exact absurd hh (hinv.mid_loose x y hy1 hy2 hqK hl hodd)
    simp [hqB, hlo]

private theorem coTopHighsLo_of_has {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b st) {x y : Nat} (hx : x < st.cols.size)
    (htop : ∃ tt, st.cols[x] = .top tt) (hy1 : K ≤ y) (hy2 : y < K + 4)
    (hh : b.Has p.other x y) :
    (coTopHighsLo K st.mineLo st.oppLo st.shifted st.loose x).testBit (bit (K + 4) x y) = true := by
  unfold coTopHighsLo
  have hcases : y = K ∨ y = K + 1 ∨ y = K + 2 ∨ y = K + 3 := by omega
  rcases top_col_k1_cases hK hm hinv hx htop with ⟨hpK, hpB⟩ | ⟨hqK, hqB⟩
  · rcases hcases with rfl | rfl | rfl | rfl
    · simp only [hpB, Bool.true_or, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inl (.inl (.inl trivial))
    · have hsh : st.shifted.testBit x = true := by
        cases hs : st.shifted.testBit x with
        | true => rfl
        | false => exact absurd hh (hinv.mid_even x (K + 1) (by omega) (by omega) hpK hs (by omega))
      simp only [hpB, hsh, Bool.and_self, Bool.true_or, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inl (.inl (.inr trivial))
    · simp only [hpB, Bool.true_or, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inl (.inr trivial)
    · have hsh : st.shifted.testBit x = true := by
        cases hs : st.shifted.testBit x with
        | true => rfl
        | false => exact absurd hh (hinv.mid_even x (K + 3) (by omega) (by omega) hpK hs (by omega))
      simp only [hpB, hsh, Bool.and_self, Bool.true_or, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inr trivial
  · rcases hcases with rfl | rfl | rfl | rfl
    · have hlo : st.loose.testBit x = true := by
        cases hl : st.loose.testBit x with
        | true => rfl
        | false => exact absurd hh (hinv.mid_odd_K x hqK hl)
      simp only [hqB, hlo, Bool.and_self, Bool.or_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inl (.inl (.inl trivial))
    · have hlo : st.loose.testBit x = false := by
        cases hl : st.loose.testBit x with
        | false => rfl
        | true => exact absurd hh (hinv.mid_loose x (K + 1) (by omega) (by omega) hqK hl (by omega))
      simp only [hqB, hlo, Bool.not_false, Bool.and_self, Bool.or_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inl (.inl (.inr trivial))
    · by_cases hlo : st.loose.testBit x = true
      · simp only [hqB, hlo, Bool.and_self, Bool.true_or, Bool.or_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inl (.inr trivial)
      · have hlof : st.loose.testBit x = false := Bool.eq_false_iff.2 hlo
        have hsh : st.shifted.testBit x = true := by
          cases hs : st.shifted.testBit x with
          | true => rfl
          | false => exact absurd hh (hinv.mid_odd_even x (K + 2) (by omega) (by omega) hqK hlof hs (by omega))
        simp only [hqB, hlof, hsh, Bool.not_false, Bool.and_self, Bool.or_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inl (.inr trivial)
    · have hlo : st.loose.testBit x = false := by
        cases hl : st.loose.testBit x with
        | false => rfl
        | true => exact absurd hh (hinv.mid_loose x (K + 3) (by omega) (by omega) hqK hl (by omega))
      simp only [hqB, hlo, Bool.not_false, Bool.and_self, Bool.or_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
      exact .inr trivial

private theorem coTopLowsTop_of_has {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b st) {x y : Nat} (hx : x < st.cols.size)
    (htop : ∃ tt, st.cols[x] = .top tt) (hy : y < 3)
    (hh : b.Has p.other x (K + 2 * m - 3 + y)) :
    (coTopLowsTop K T st.mineLo st.oppLo st.shifted st.loose x).testBit (bit (T + 3) x y) = true := by
  have hcases : y = 0 ∨ y = 1 ∨ y = 2 := by omega
  rcases hcases with rfl | rfl | rfl
  · have hf := coFOddTop_of_has hK hm hinv hx htop (by omega) (by omega) (by omega) hh
    unfold coFOddTop at hf
    unfold coTopLowsTop
    simp only [hf, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
    exact .inl (.inl trivial)
  · unfold coTopLowsTop
    have hme : (st.mineLo.testBit (bit (K + 4) x (K - 1)) ||
        (st.oppLo.testBit (bit (K + 4) x (K - 1)) && st.loose.testBit x) ||
        (st.oppLo.testBit (bit (K + 4) x (K - 1)) && !st.loose.testBit x && st.shifted.testBit x)) = true := by
      rcases top_col_k1_cases hK hm hinv hx htop with ⟨_, hpB⟩ | ⟨hqK, hqB⟩
      · simp [hpB]
      · by_cases hlo : st.loose.testBit x = true
        · simp [hqB, hlo]
        · have hlof : st.loose.testBit x = false := Bool.eq_false_iff.2 hlo
          have hsh : st.shifted.testBit x = true := by
            cases hs : st.shifted.testBit x with
            | true => rfl
            | false => exact absurd hh (hinv.mid_odd_even x (K + 2 * m - 3 + 1) (by omega) (by omega) hqK hlof hs (by omega))
          simp [hqB, hlof, hsh]
    simp only [hme, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
    exact .inl (.inr trivial)
  · have hf := coFOddTop_of_has hK hm hinv hx htop (by omega) (by omega) (by omega) hh
    unfold coFOddTop at hf
    unfold coTopLowsTop
    simp only [hf, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
    exact .inr trivial

private structure CascadeInv (w K T m : Nat) (p : Player) (b₀ : Board) (cs a : Nat) (b : Board) : Prop where
  fits : Fits w (K + 2 * m + T) b
  ext : ∀ x, (b₀ x).length ≤ (b x).length ∧ ∀ r, r < (b₀ x).length → (b x)[r]? = (b₀ x)[r]?
  ha : a < w
  parity : ∀ x, x < w → (K + 2 * m + T - (b x).length) % 2 = if x = a then 1 else 0
  cs_active : a = cs ∨ (b cs).length = K + 2 * m + T
  cs_exact : ∀ r, (b₀ cs).length ≤ r → r < (b cs).length →
    ((r - (b₀ cs).length) % 2 = 0 → b.Has p.other cs r) ∧
    ((r - (b₀ cs).length) % 2 = 1 → b.Has p cs r)
  above_sup : ∀ x, x < w → ∀ r, (b₀ x).length < r → r < (b x).length →
    b.Has p.other x r → b.Has p x (r - 1)
  top_is_p : ∀ x, x < w → (b₀ x).length < (b x).length → (b x).length < K + 2 * m + T →
    b.Has p x ((b x).length - 1)

private theorem cascade_has_of_b0 {w K T m : Nat} {p q : Player} {b₀ b : Board} {cs a x r : Nat}
    (hc : CascadeInv w K T m p b₀ cs a b) (h : b₀.Has q x r) : b.Has q x r := by
  have hl := has_lt h
  unfold Board.Has at h ⊢
  rw [(hc.ext x).2 r hl]
  exact h

private theorem cascade_b0_has_of_lt {w K T m : Nat} {p q : Player} {b₀ b : Board} {cs a x r : Nat}
    (hc : CascadeInv w K T m p b₀ cs a b) (hr : r < (b₀ x).length) (h : b.Has q x r) : b₀.Has q x r := by
  unfold Board.Has at h ⊢
  rw [← (hc.ext x).2 r hr]
  exact h

private theorem cascade_mid_not_q_on_q {w K T m : Nat} {p : Player} {b₀ b : Board} {st : BandState4}
    {cs a x r : Nat} (hinv : BandInv4 w K T m p b₀ st) (hc : CascadeInv w K T m p b₀ cs a b)
    (hx : x < w) (hr1 : K ≤ r) (hr2 : r + 1 < K + 2 * m)
    (h1 : b.Has p.other x r) (h2 : b.Has p.other x (r + 1)) : False := by
  have h1_p : ¬b.Has p x r := fun hp => player_ne_other p (by
    unfold Board.Has at hp h1; rw [hp] at h1; exact Option.some.inj h1)
  have hle : r + 1 ≤ (b₀ x).length :=
    Classical.byContradiction fun hgt =>
      h1_p (by simpa using hc.above_sup x hx (r + 1) (by omega) (has_lt h2) h2)
  by_cases hlt : r + 1 < (b₀ x).length
  · have h2_0 : b₀.Has p.other x (r + 1) := cascade_b0_has_of_lt hc hlt h2
    rcases hinv.mid_above x (r + 1) (by omega) hr2 h2_0 with ⟨heq, _, _⟩ | ⟨s, hs, hps⟩
    · omega
    · have : s = r := by omega
      subst this
      exact h1_p (cascade_has_of_b0 hc hps)
  · have heq : (b₀ x).length = r + 1 := by omega
    have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
    have hmx := hinv.colMode x hxs
    cases hcx : st.cols[x] with
    | low rr => simp only [hcx] at hmx; omega
    | midLoose => simp only [hcx] at hmx; omega
    | midEven | midEvenShifted | midOdd =>
      simp only [hcx] at hmx
      have hp0 : b₀.Has p x r := by simpa [heq] using hmx.2.2.2.2.1
      exact h1_p (cascade_has_of_b0 hc hp0)
    | midUsed =>
      simp only [hcx] at hmx
      have hp0 : b₀.Has p x r := by simpa [heq] using hmx.2.2.2.1
      exact h1_p (cascade_has_of_b0 hc hp0)
    | top tt => simp only [hcx] at hmx; omega

private theorem coWinOk_sound {w K T m : Nat} {p : Player} {b₀ b : Board} {st : BandState4} {cs a : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b₀ st) (hc : CascadeInv w K T m p b₀ cs a b)
    (hcs : cs < w) (hT : T % 2 = 0) (hcs_len : K + 2 * m + T - 1 ≤ (b cs).length)
    (hodd_cs : isOddBandCol K T st.loose cs (st.cols[cs]'(by rw [hinv.size]; exact hcs)) = true)
    (hwin : coWinOk w K T st cs = true) :
    b.Four w (K + 2 * m + T) p := by
  have hmode0 : ∀ x (hx : x < st.cols.size),
      match st.cols[x] with
      | .midOdd => K < (b₀ x).length
      | .midUsed => K + 2 ≤ (b₀ x).length
      | .top _ => K + 2 * m ≤ (b₀ x).length
      | _ => True := fun x hx => by
    have hm' := hinv.colMode x hx
    cases hcx : st.cols[x] <;> simp only [hcx] at hm' ⊢ <;> try trivial
    · exact hm'.1
    · exact hm'.1
    · omega
  have hcs_sz : cs < st.cols.size := by rw [hinv.size]; exact hcs
  have hcs_p_from_b0 : ∀ r, r < K + 2 * m + T - 1 →
      (b₀ cs).length ≤ r → (r - (b₀ cs).length) % 2 = 1 → b.Has p cs r := fun r hr1 hr2 hmod =>
    (hc.cs_exact r hr2 (by omega)).2 hmod
  have hcs_lo_p : ∀ r, r < K + 4 →
      (match st.cols[cs]'hcs_sz with
       | .low r0 =>
         (colLoStepBits K cs K (r0 + 1) ||| 2 ^ bit (K + 4) cs K ||| 2 ^ bit (K + 4) cs (K + 2)).testBit (bit (K + 4) cs r) = true
       | .midOdd =>
         (2 ^ bit (K + 4) cs K ||| 2 ^ bit (K + 4) cs (K + 2)).testBit (bit (K + 4) cs r) = true
       | _ => False) → b.Has p cs r := by
    intro r hr hbit
    have hmc := hinv.colMode cs hcs_sz
    cases hcx : st.cols[cs]'hcs_sz with
    | low r0 =>
      simp only [hcx] at hbit hmc hodd_cs
      simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
      rw [Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true,
        Nat.testBit_two_pow, Nat.testBit_two_pow, decide_eq_true_eq, decide_eq_true_eq,
        bit_inj (by omega) (by omega), bit_inj (by omega) (by omega)] at hbit
      rcases hbit with (hstep | ⟨_, rfl⟩) | ⟨_, rfl⟩
      · have hmem : ∀ fuel r', (colLoStepBits K cs fuel r').testBit (bit (K + 4) cs r) = true →
            r < K ∧ r' ≤ r ∧ (r - r') % 2 = 0 := by
          intro fuel; induction fuel with
          | zero => intro _ h; simp [colLoStepBits] at h
          | succ fuel ih =>
            intro r' h; unfold colLoStepBits at h; split at h
            · rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
                bit_inj (by omega) (by omega)] at h
              rcases h with ⟨_, rfl⟩ | h'
              · exact ⟨by omega, Nat.le_refl _, by simp⟩
              · obtain ⟨a1, a2, a3⟩ := ih (r' + 2) h'; exact ⟨a1, by omega, by omega⟩
            · simp at h
        obtain ⟨hrK, hge, hmod⟩ := hmem K (r0 + 1) hstep
        exact hcs_p_from_b0 r (by omega) (by omega) (by omega)
      · exact hcs_p_from_b0 K (by omega) (by omega) (by omega)
      · exact hcs_p_from_b0 (K + 2) (by omega) (by omega) (by omega)
    | midOdd =>
      simp only [hcx] at hbit hmc
      rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, Nat.testBit_two_pow,
        decide_eq_true_eq, decide_eq_true_eq,
        bit_inj (by omega) (by omega), bit_inj (by omega) (by omega)] at hbit
      rcases hbit with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact cascade_has_of_b0 hc (has_p_of_not_other hmc.1 (hinv.mid_odd_K cs hmc.2.2.2.1 hmc.2.2.2.2.2.2))
      · by_cases hlt : K + 2 < (b₀ cs).length
        · exact cascade_has_of_b0 hc (has_p_of_not_other hlt
            (hinv.mid_odd_even cs (K + 2) (by omega) (by omega) hmc.2.2.2.1 hmc.2.2.2.2.2.2 hmc.2.2.2.2.2.1 (by omega)))
        · exact hcs_p_from_b0 (K + 2) (by omega) (by omega) (by omega)
    | midLoose | midEven | midEvenShifted | midUsed | top _ => simp [hcx] at hbit
  have hcolEven_inv : ∀ fuel r0 y, y ≤ T + 3 →
      (colEvenBits T cs fuel r0).testBit (bit (T + 3) cs y) = true →
      3 ≤ y ∧ y < 3 + T ∧ r0 ≤ y - 3 ∧ (y - 3 - r0) % 2 = 0 := by
    intro fuel; induction fuel with
    | zero => intro _ _ _ h; simp [colEvenBits] at h
    | succ fuel ih =>
      intro r0 y hy h; unfold colEvenBits at h; split at h
      · rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
          bit_inj (by omega) hy] at h
        rcases h with ⟨_, rfl⟩ | h'
        · exact ⟨by omega, by omega, by omega, by simp⟩
        · obtain ⟨a1, a2, a3, a4⟩ := ih (r0 + 2) y hy h'; exact ⟨a1, a2, by omega, by omega⟩
      · simp at h
  unfold coWinOk at hwin
  simp only [hcs_sz, dite_true] at hwin
  have hcs_top_p : ∀ r, r ≤ T + 3 →
      (match st.cols[cs]'hcs_sz with
       | .low _ | .midOdd =>
         (2 ^ bit (T + 3) cs 1 ||| colEvenBits T cs T 0).testBit (bit (T + 3) cs r) = true
       | .midEvenShifted =>
         (colEvenBits T cs T 0).testBit (bit (T + 3) cs r) = true
       | .top tt =>
         (colEvenBits T cs T (tt + 1)).testBit (bit (T + 3) cs r) = true
       | _ => False) →
      r < T + 3 ∧ b.Has p cs (K + 2 * m - 3 + r) := by
    intro r hr hbit
    have hmc := hinv.colMode cs hcs_sz
    cases hcx : st.cols[cs]'hcs_sz with
    | low r0 =>
      simp only [hcx] at hbit hmc hodd_cs
      simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
      rw [Nat.testBit_or, Bool.or_eq_true] at hbit
      rcases hbit with hb1 | hev
      · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at hb1
        rcases hb1 with ⟨_, rfl⟩
        exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + 1) (by omega) (by omega) (by omega)⟩
      · obtain ⟨a1, a2, a3, a4⟩ := hcolEven_inv T 0 r hr hev
        exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + r) (by omega) (by omega) (by omega)⟩
    | midOdd =>
      simp only [hcx] at hbit hmc
      rw [Nat.testBit_or, Bool.or_eq_true] at hbit
      rcases hbit with hb1 | hev
      · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at hb1
        rcases hb1 with ⟨_, rfl⟩
        by_cases hlt : K + 2 * m - 3 + 1 < (b₀ cs).length
        · exact ⟨by omega, cascade_has_of_b0 hc (has_p_of_not_other hlt
            (hinv.mid_odd_even cs (K + 2 * m - 3 + 1) (by omega) (by omega) hmc.2.2.2.1 hmc.2.2.2.2.2.2 hmc.2.2.2.2.2.1 (by omega)))⟩
        · exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + 1) (by omega) (by omega) (by omega)⟩
      · obtain ⟨a1, a2, a3, a4⟩ := hcolEven_inv T 0 r hr hev
        exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + r) (by omega) (by omega) (by omega)⟩
    | midEvenShifted =>
      simp only [hcx] at hbit hmc
      obtain ⟨a1, a2, a3, a4⟩ := hcolEven_inv T 0 r hr hbit
      exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + r) (by omega) (by omega) (by omega)⟩
    | top tt =>
      simp only [hcx] at hbit hmc hodd_cs
      simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
      obtain ⟨a1, a2, a3, a4⟩ := hcolEven_inv T (tt + 1) r hr hbit
      exact ⟨by omega, hcs_p_from_b0 (K + 2 * m - 3 + r) (by omega) (by omega) (by omega)⟩
    | midLoose | midEven | midUsed => simp [hcx] at hbit
  have hps_lo := pSureLo2_subset hK hm hinv.mineLo hinv.oppLo hmode0
    hinv.mid_even hinv.mid_loose hinv.mid_odd_K hinv.mid_odd_even w
  have hps_top := pSureTop2_subset hK hm hinv.mineLo hinv.oppLo hinv.mineTop
    (fun c hc' => by have := hmode0 c hc'; cases h : st.cols[c] <;> simp [h] at this ⊢; exact this)
    hinv.mid_even hinv.mid_loose hinv.mid_odd_even w
  simp only [Bool.or_eq_true] at hwin
  have hsplit_lo : ∀ extra,
      (∀ x r, r ≤ K + 4 → extra.testBit (bit (K + 4) x r) = true → r < K + 4 ∧ b.Has p x r) →
      four (K + 4) (pSureLo2 K st.mineLo st.oppLo st.shifted st.loose st.cols w ||| extra) = true →
      b.Four w (K + 2 * m + T) p := fun extra hex h4 =>
    four_of_lo_subset hc.fits (fun x r hr hb => by
      rw [Nat.testBit_or, Bool.or_eq_true] at hb
      rcases hb with h1 | h2
      · obtain ⟨hr', hp0⟩ := hps_lo x r hr h1; exact ⟨hr', cascade_has_of_b0 hc hp0⟩
      · exact hex x r hr h2) h4
  have hsplit_top : ∀ extra,
      (∀ x r, r ≤ T + 3 → extra.testBit (bit (T + 3) x r) = true → r < T + 3 ∧ b.Has p x (K + 2 * m - 3 + r)) →
      four (T + 3) (pSureTop2 K T st.mineLo st.oppLo st.mineTop st.shifted st.loose st.cols w ||| extra) = true →
      b.Four w (K + 2 * m + T) p := fun extra hex h4 =>
    four_of_top_subset hc.fits (fun x r hr hb => by
      rw [Nat.testBit_or, Bool.or_eq_true] at hb
      rcases hb with h1 | h2
      · obtain ⟨hr', hp0⟩ := hps_top x r hr h1; exact ⟨hr', cascade_has_of_b0 hc hp0⟩
      · exact hex x r hr h2) h4
  have hmid_ev : ∀ r, K ≤ r → r < K + 2 * m → (r - K) % 2 = 0 →
      hit 1 (pSureEvenCols2 K st.oppLo st.shifted st.loose st.cols w) = true →
      b.Four w (K + 2 * m + T) p := fun r hr1 hr2 hmod hh =>
    four_of_mid_row (r := r) hc.fits
      (fun x hx => cascade_has_of_b0 hc (pSureEvenCols2_subset hK hr1 hr2 hmod hinv.oppLo
        (fun c hc' => by have := hmode0 c hc'; cases h : st.cols[c] <;> simp [h] at this ⊢; exact this)
        hinv.mid_odd_even w x hx)) hh
  have hmid_od : hit 1 (pSureOddCols2 K st.mineLo st.oppLo st.shifted st.loose st.cols w) = true →
      b.Four w (K + 2 * m + T) p := fun hh =>
    four_of_mid_row (r := K + 1) hc.fits
      (fun x hx => cascade_has_of_b0 hc (pSureOddCols2_subset hK (by omega : K ≤ K + 1) (by omega) (by omega)
        hinv.mineLo hinv.oppLo
        (fun c hc' => by have := hmode0 c hc'; cases h : st.cols[c] <;> simp [h] at this ⊢; exact this)
        hinv.mid_even hinv.mid_loose w x hx)) hh
  have hcolEven_x : ∀ fuel r0 x r, r ≤ T + 3 →
      (colEvenBits T cs fuel r0).testBit (bit (T + 3) x r) = true → x = cs := by
    intro fuel; induction fuel with
    | zero => intro _ _ _ _ h; simp [colEvenBits] at h
    | succ fuel ih =>
      intro r0 x r hr h; unfold colEvenBits at h; split at h
      · rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
          bit_inj (by omega) hr] at h
        rcases h with ⟨e, _⟩ | h'
        · exact e.symm
        · exact ih (r0 + 2) x r hr h'
      · simp at h
  cases hcx : st.cols[cs]'hcs_sz with
  | low r0 =>
    simp only [hcx] at hwin hcs_lo_p hcs_top_p
    rcases hwin with ((h4lo | h4top) | hev) | hod
    · refine hsplit_lo (colLoStepBits K cs K (r0 + 1) ||| 2 ^ bit (K + 4) cs K ||| 2 ^ bit (K + 4) cs (K + 2))
        (fun x r hr hb => ?_) (by simpa only [lor_eq, Nat.or_assoc] using h4lo)
      have hcol : x = cs ∧ r < K + 4 := by
        rw [Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true] at hb
        rcases hb with (hs | hk) | hk2
        · have haux : ∀ fuel r', (colLoStepBits K cs fuel r').testBit (bit (K + 4) x r) = true → x = cs ∧ r < K := by
            intro fuel; induction fuel with
            | zero => intro _ h; simp [colLoStepBits] at h
            | succ fuel ih =>
              intro r' h; unfold colLoStepBits at h; split at h
              · rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
                  bit_inj (by omega) hr] at h
                rcases h with ⟨rfl, rfl⟩ | h'
                · exact ⟨rfl, by omega⟩
                · exact ih (r' + 2) h'
              · simp at h
          have ⟨e, hlt⟩ := haux K (r0 + 1) hs; exact ⟨e, by omega⟩
        · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at hk; exact ⟨hk.1.symm, by omega⟩
        · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at hk2; exact ⟨hk2.1.symm, by omega⟩
      rcases hcol with ⟨rfl, hr'⟩
      exact ⟨hr', hcs_lo_p r hr' hb⟩
    · refine hsplit_top (2 ^ bit (T + 3) cs 1 ||| colEvenBits T cs T 0)
        (fun x r hr hb => ?_) (by simpa only [lor_eq, Nat.or_assoc] using h4top)
      have hx_eq : x = cs := by
        rw [Nat.testBit_or, Bool.or_eq_true] at hb
        rcases hb with h1 | h2
        · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at h1; exact h1.1.symm
        · exact hcolEven_x T 0 x r hr h2
      subst hx_eq; exact hcs_top_p r hr hb
    · refine four_of_mid_row (r := K + 2) hc.fits (fun x hx => ?_) hev
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hx
      rcases hx with h1 | rfl
      · exact cascade_has_of_b0 hc (pSureEvenCols2_subset hK (by omega) (by omega) (by omega) hinv.oppLo
          (fun c hc' => by have := hmode0 c hc'; cases h : st.cols[c] <;> simp [h] at this ⊢; exact this)
          hinv.mid_odd_even w x h1)
      · have hmc := hinv.colMode cs hcs_sz; simp only [hcx] at hmc
        simp only [hcx, isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
        exact hcs_p_from_b0 (K + 2) (by omega) (by omega) (by omega)
    · exact hmid_od hod
  | midOdd =>
    simp only [hcx] at hwin hcs_lo_p hcs_top_p
    rcases hwin with ((h4lo | h4top) | hev) | hod
    · refine hsplit_lo (2 ^ bit (K + 4) cs K ||| 2 ^ bit (K + 4) cs (K + 2))
        (fun x r hr hb => ?_) (by simpa only [lor_eq, Nat.or_assoc] using h4lo)
      rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, Nat.testBit_two_pow,
        decide_eq_true_eq, decide_eq_true_eq, bit_inj (by omega) hr, bit_inj (by omega) hr] at hb
      rcases hb with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ⟨by omega, hcs_lo_p K (by omega) (by simp)⟩
      · exact ⟨by omega, hcs_lo_p (K + 2) (by omega) (by simp)⟩
    · refine hsplit_top (2 ^ bit (T + 3) cs 1 ||| colEvenBits T cs T 0)
        (fun x r hr hb => ?_) (by simpa only [lor_eq, Nat.or_assoc] using h4top)
      have hx_eq : x = cs := by
        rw [Nat.testBit_or, Bool.or_eq_true] at hb
        rcases hb with h1 | h2
        · rw [Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr] at h1; exact h1.1.symm
        · exact hcolEven_x T 0 x r hr h2
      subst hx_eq; exact hcs_top_p r hr hb
    · refine four_of_mid_row (r := K + 2) hc.fits (fun x hx => ?_) hev
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hx
      rcases hx with h1 | rfl
      · exact cascade_has_of_b0 hc (pSureEvenCols2_subset hK (by omega) (by omega) (by omega) hinv.oppLo
          (fun c hc' => by have := hmode0 c hc'; cases h : st.cols[c] <;> simp [h] at this ⊢; exact this)
          hinv.mid_odd_even w x h1)
      · exact hcs_lo_p (K + 2) (by omega) (by simp)
    · exact hmid_od hod
  | midEvenShifted =>
    simp only [hcx] at hwin hcs_top_p
    rcases hwin with ((h4lo | h4top) | hev) | hod
    · exact four_of_lo_subset hc.fits (fun x r hr hb => by
        obtain ⟨hr', hp0⟩ := hps_lo x r hr hb; exact ⟨hr', cascade_has_of_b0 hc hp0⟩) h4lo
    · refine hsplit_top _ (fun x r hr hb => ?_) (by simpa only [lor_eq] using h4top)
      have hx_eq := hcolEven_x T 0 x r hr hb; subst hx_eq
      exact hcs_top_p r hr hb
    · exact hmid_ev K (by omega) (by omega) (by omega) hev
    · exact hmid_od hod
  | top tt =>
    simp only [hcx] at hwin hcs_top_p
    rcases hwin with ((h4lo | h4top) | hev) | hod
    · exact four_of_lo_subset hc.fits (fun x r hr hb => by
        obtain ⟨hr', hp0⟩ := hps_lo x r hr hb; exact ⟨hr', cascade_has_of_b0 hc hp0⟩) h4lo
    · refine hsplit_top _ (fun x r hr hb => ?_) (by simpa only [lor_eq] using h4top)
      have hx_eq := hcolEven_x T (tt + 1) x r hr hb; subst hx_eq
      exact hcs_top_p r hr hb
    · exact hmid_ev K (by omega) (by omega) (by omega) hev
    · exact hmid_od hod
  | midLoose | midEven | midUsed =>
    simp only [hcx, isOddBandCol] at hodd_cs; cases hodd_cs

private theorem cascade_step_not_four {w K T m : Nat} {p : Player} {b₀ b : Board} {st : BandState4}
    {cs a c : Nat} (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b₀ st)
    (hc : CascadeInv w K T m p b₀ cs a b)
    (hnp : ¬b.Four w (K + 2 * m + T) p)
    (hleg : b.Legal w (K + 2 * m + T) c)
    (hT : T % 2 = 0)
    (hcs : cs < w)
    (hcols_ok : coColsOk K T st.loose cs st.cols w = true)
    (hvertLo : hit 1 (coOppLoVert K st.oppLo st.loose cs st.cols w) = false)
    (hthrLo : ∀ s : Slope, Band.through (s.step (K + 4))
      (coNLo K st.mineLo st.oppLo st.shifted st.loose cs st.cols w)
      (coVLo w K st.oppLo st.loose cs st.cols w) = false)
    (htop_ok : T ≠ 0 →
      hit 1 (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w) = false ∧
      (coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w = 0 ∨
        ∀ s : Slope, Band.through (s.step (T + 3))
          (coNTop K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w)
          (coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w) = false)) :
    ¬(b.drop p.other c).Four w (K + 2 * m + T) p.other := by
  let H := K + 2 * m + T
  let b₁ := b.drop p.other c
  have hfits1 : Fits w H b₁ := hc.fits.drop hleg
  have hnp1 : ¬b₁.Four w H p := not_four_drop (player_ne_other p) hnp
  have habove1 : ∀ x, x < w → ∀ r, (b₀ x).length < r → b₁.Has p.other x r → b₁.Has p x (r - 1) := by
    intro x hx r hr hh
    rcases has_drop.1 hh with hb | ⟨_, rfl, rfl⟩
    · exact has_drop.2 (.inl (hc.above_sup x hx r hr (has_lt hb) hb))
    · exact has_drop.2 (.inl (hc.top_is_p x hx hr hleg.2))
  have hcs_par : ∀ r, (b₀ cs).length ≤ r → b₁.Has p.other cs r → (r - (b₀ cs).length) % 2 = 0 := by
    intro r hr hh
    rcases has_drop.1 hh with hb | ⟨_, rfl, rfl⟩
    · exact Classical.byContradiction fun hne => by
        have hp := (hc.cs_exact r hr (has_lt hb)).2 (by omega)
        unfold Board.Has at hb hp; rw [hp] at hb; exact player_ne_other p (Option.some.inj hb)
    · have ha_eq : a = cs := hc.cs_active.resolve_right (by have := hleg.2; omega)
      have hpa := hc.parity cs hcs; rw [ite_eq_left ha_eq.symm] at hpa
      have hsz : cs < st.cols.size := by rw [hinv.size]; exact hcs
      have hodd := coColsOk_get w hcols_ok cs hsz hcs
      rw [ite_eq_left rfl] at hodd
      have hmc := hinv.colMode cs hsz
      have h0par : (H - (b₀ cs).length) % 2 = 1 := by
        obtain ⟨kT, hkT⟩ : ∃ kT, T = 2 * kT := ⟨T / 2, by omega⟩
        cases hcx : st.cols[cs]'hsz with
        | low r0 =>
          simp only [hcx] at hodd hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
          have := hmc.1; have := hodd.1; have := hodd.2; dsimp only [H]; omega
        | midOdd => simp only [hcx] at hmc; dsimp only [H]; omega
        | midEvenShifted => simp only [hcx] at hmc; dsimp only [H]; omega
        | top tt =>
          simp only [hcx] at hodd hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
          have := hmc.1; have := hodd.1; have := hodd.2; dsimp only [H]; omega
        | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd
      have hle0 := (hc.ext cs).1
      omega
  have hnot_q_on_q1 : ∀ x, x < w → ∀ r, K ≤ r → r + 1 < K + 2 * m →
      b₁.Has p.other x r → b₁.Has p.other x (r + 1) → False := by
    intro x hx r hr1 hr2 h1 h2
    have h1_p : ¬b₁.Has p x r := fun hp => player_ne_other p (by
      unfold Board.Has at hp h1; rw [hp] at h1; exact Option.some.inj h1)
    have hle : r + 1 ≤ (b₀ x).length :=
      Classical.byContradiction fun hgt =>
        h1_p (by simpa using habove1 x hx (r + 1) (by omega) h2)
    rcases has_drop.1 h2 with h2b | ⟨_, e, hlen⟩
    · exact cascade_mid_not_q_on_q hinv hc hx hr1 hr2
        ((has_drop.1 h1).resolve_right (fun ⟨_, e', hlen'⟩ => by subst e'; have := (hc.ext x).1; omega)) h2b
    · subst e
      have heq : (b₀ x).length = r + 1 := by have := (hc.ext x).1; omega
      have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      cases hcx : st.cols[x] with
      | low _ | midLoose | top _ => simp only [hcx] at hmx; omega
      | midEven | midEvenShifted | midOdd =>
        simp only [hcx] at hmx
        have hp0 : b₀.Has p x r := by simpa [heq] using hmx.2.2.2.2.1
        exact h1_p (has_drop.2 (.inl (cascade_has_of_b0 hc hp0)))
      | midUsed =>
        simp only [hcx] at hmx
        have hp0 : b₀.Has p x r := by simpa [heq] using hmx.2.2.2.1
        exact h1_p (has_drop.2 (.inl (cascade_has_of_b0 hc hp0)))
  have hmem_nLo : ∀ x y, x < w → y < K + 4 → b₁.Has p.other x y →
      (coNLo K st.mineLo st.oppLo st.shifted st.loose cs st.cols w).testBit (bit (K + 4) x y) = true := by
    intro x y hx hy hh
    by_cases hlt0 : y < (b₀ x).length
    · have h0 : b₀.Has p.other x y := cascade_b0_has_of_lt hc hlt0
        ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
      by_cases hyK : y < K
      · exact coNLo_mono w _ ((hinv.oppLo x y (by omega)).2 ⟨hyK, h0⟩)
      · have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
        have hmx := hinv.colMode x hxs
        apply coNLo_step_mono (x + 1) w (bit (K + 4) x y) (by omega)
        unfold coNLo; rw [dite_eq_left hxs]
        cases hcx : st.cols[x]'hxs with
        | low _ | midLoose => simp only [hcx] at hmx; omega
        | midEven | midUsed =>
          by_cases ecs : x = cs
          · have hodd := coColsOk_get w hcols_ok x hxs hx
            rw [ite_eq_left ecs, hcx] at hodd; cases hodd
          · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right; exact colRangeBits_mem 4 K y (by omega) (by omega) hy (by omega)
        | midOdd =>
          by_cases ecs : x = cs
          · subst ecs
            simp only [hcx] at hmx
            have hodd_y : y = K + 1 ∨ y = K + 3 := by
              by_cases hK2 : y = K
              · subst hK2; exact absurd h0 (hinv.mid_odd_K x hmx.2.2.2.1 hmx.2.2.2.2.2.2)
              · by_cases hK4 : y = K + 2
                · subst hK4; exact absurd h0 (hinv.mid_odd_even x (K + 2) (by omega) (by omega) hmx.2.2.2.1 hmx.2.2.2.2.2.2 hmx.2.2.2.2.2.1 (by omega))
                · omega
            simp only [beq_self_eq_true, ite_true, hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true,
              Nat.testBit_two_pow, decide_eq_true_eq]
            rcases hodd_y with rfl | rfl
            · exact .inl (.inr rfl)
            · exact .inr rfl
          · have hev := coColsOk_get w hcols_ok x hxs hx
            simp [ecs, hcx, isEvenBandCol] at hev
        | midEvenShifted =>
          by_cases ecs : x = cs
          · simp only [ecs, beq_self_eq_true, ite_true, hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right; exact colRangeBits_mem 4 K y (by omega) (by omega) hy (by omega)
          · have hev := coColsOk_get w hcols_ok x hxs hx
            simp [ecs, hcx, isEvenBandCol] at hev
        | top tt =>
          have hth := coTopHighsLo_of_has hK hm hinv hxs ⟨tt, hcx⟩ (by omega) hy h0
          by_cases ecs : x = cs
          · simp only [ecs, beq_self_eq_true, ite_true, hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            exact .inr (by simpa [ecs] using hth)
          · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            exact .inr hth
    · have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      apply coNLo_step_mono (x + 1) w (bit (K + 4) x y) (by omega)
      unfold coNLo; rw [dite_eq_left hxs]
      by_cases ecs : x = cs
      · subst ecs
        have hpar := hcs_par y (by omega) hh
        have hodd := coColsOk_get w hcols_ok x hxs hx
        rw [ite_eq_left rfl] at hodd
        simp only [beq_self_eq_true, ite_true]
        cases hcx : st.cols[x]'hxs with
        | low r0 =>
          simp only [hcx] at hmx hodd
          simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
          have := hmx.1; have := hodd.1; have := hodd.2
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
          by_cases hyK : y < K
          · exact .inl (.inl (.inr (colLoStepBits_mem K r0 y hyK (by omega) (by omega) (by omega))))
          · have : y = K + 1 ∨ y = K + 3 := by omega
            rcases this with rfl | rfl
            · left; right; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
            · right; rw [Nat.testBit_two_pow]; exact decide_eq_true rfl
        | midOdd =>
          simp only [hcx] at hmx
          have : y = K + 1 ∨ y = K + 3 := by omega
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
          rcases this with rfl | rfl
          · exact .inl (.inr rfl)
          · exact .inr rfl
        | midEvenShifted =>
          simp only [hcx] at hmx
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
          right; exact colRangeBits_mem 4 K y (by omega) (by omega) hy (by omega)
        | top tt => simp only [hcx] at hmx; omega
        | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd
      · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false]
        have hev := coColsOk_get w hcols_ok x hxs hx
        rw [ite_eq_right ecs] at hev
        cases hcx : st.cols[x]'hxs with
        | low r0 =>
          simp only [hcx] at hmx
          simp only [hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
          right; exact colRangeBits_mem (K + 4) r0 y (by omega) (by omega) hy (by omega)
        | midLoose | midEven | midUsed =>
          simp only [hcx] at hmx
          simp only [hcx, lor_eq, Nat.testBit_or, Bool.or_eq_true]
          right; exact colRangeBits_mem 4 K y (by omega) (by omega) hy (by omega)
        | top tt => simp only [hcx] at hmx; omega
        | midOdd | midEvenShifted => simp [hcx, isEvenBandCol] at hev
  have hmem_vLo : ∀ x y, x < w → y ≤ K → b₁.Has p.other x y →
      (y = 0 ∨ b₁.Has p.other x (y - 1)) →
      (coVLo w K st.oppLo st.loose cs st.cols w).testBit (bit (K + 4) x y) = true := by
    intro x y hx hy hh huns
    have hle0 : y ≤ (b₀ x).length :=
      Classical.byContradiction fun hgt => by
        have hp := habove1 x hx y (by omega) hh
        rcases huns with rfl | hq
        · omega
        · unfold Board.Has at hp hq; rw [hp] at hq; exact player_ne_other p (Option.some.inj hq)
    by_cases hlt0 : y < (b₀ x).length
    · have h0 : b₀.Has p.other x y := cascade_b0_has_of_lt hc hlt0
        ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
      by_cases hyK : y < K
      · apply coVLo_step_mono 0 w (bit (K + 4) x y) (Nat.zero_le _)
        unfold coVLo
        rw [land_eq, Nat.testBit_and, Bool.and_eq_true]
        refine ⟨(hinv.oppLo x y (by omega)).2 ⟨hyK, h0⟩, ?_⟩
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        by_cases hy0 : y = 0
        · right; exact (testBit_rows (by omega) (by omega)).2 ⟨hx, by omega⟩
        · left
          have hq := huns.resolve_left hy0
          have hq0 : b₀.Has p.other x (y - 1) := cascade_b0_has_of_lt hc (by omega)
            ((has_drop.1 hq).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
          rw [shl_eq, Nat.testBit_shiftLeft]
          simp only [decide_eq_true_eq, Bool.and_eq_true]
          have hsub : bit (K + 4) x y - 1 = bit (K + 4) x (y - 1) := by unfold bit; omega
          exact ⟨by unfold bit; omega, by rw [hsub]; exact (hinv.oppLo x (y - 1) (by omega)).2 ⟨by omega, hq0⟩⟩
      · have heqK : y = K := by omega
        subst y
        rcases hinv.mid_above x K (Nat.le_refl _) (by omega) h0 with ⟨_, hqK1, hlo⟩ | ⟨s, hs, hps⟩
        · have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
          have hmx := hinv.colMode x hxs
          apply coVLo_step_mono (x + 1) w (bit (K + 4) x K) (by omega)
          unfold coVLo; rw [dite_eq_left hxs]
          have hqB := (hinv.oppLo x (K - 1) (by omega)).2 ⟨by omega, hqK1⟩
          cases hcx : st.cols[x]'hxs with
          | low _ | midLoose => simp only [hcx] at hmx; omega
          | midEven | midEvenShifted | midOdd => simp only [hcx] at hmx; rw [hmx.2.2.2.2.2.2] at hlo; cases hlo
          | midUsed | top _ =>
            simp only [hcx, hlo, hqB, Bool.and_self, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true,
              Nat.testBit_two_pow, decide_eq_true_eq]
            exact .inr trivial
        · rcases huns with h0' | hq
          · omega
          · have : s = K - 1 := by omega
            subst this
            have hp1 : b₁.Has p x (K - 1) := has_drop.2 (.inl (cascade_has_of_b0 hc hps))
            unfold Board.Has at hp1 hq; rw [hp1] at hq; exact absurd (Option.some.inj hq) (player_ne_other p)
    · have heq0 : (b₀ x).length = y := by omega
      have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      apply coVLo_step_mono (x + 1) w (bit (K + 4) x y) (by omega)
      unfold coVLo; rw [dite_eq_left hxs]
      cases hcx : st.cols[x]'hxs with
      | low r0 =>
        simp only [hcx] at hmx
        have hr0 : r0 = y := by omega
        have hcond : (r0 == 0 || st.oppLo.testBit (bit (K + 4) x (r0 - 1))) = true := by
          by_cases hz : r0 = 0
          · simp [hz]
          · have hq := huns.resolve_left (by omega)
            have hq' : b₁.Has p.other x (r0 - 1) := by rw [hr0]; exact hq
            have hq0 : b₀.Has p.other x (r0 - 1) := cascade_b0_has_of_lt hc (by omega)
              ((has_drop.1 hq').resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
            simp [(hinv.oppLo x (r0 - 1) (by omega)).2 ⟨by omega, hq0⟩]
        simp only [hcond, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inr (by rw [hr0])
      | midLoose =>
        simp only [hcx] at hmx
        have hyK : K = y := by omega
        simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inr (by rw [hyK])
      | midEven =>
        simp only [hcx] at hmx
        have hyK : y = K := by omega
        have hq := huns.resolve_left (by omega)
        have hqK : b₁.Has p.other x (K - 1) := by rwa [hyK] at hq
        have hp1 : b₁.Has p x (K - 1) := has_drop.2 (.inl (cascade_has_of_b0 hc hmx.2.2.2.1))
        unfold Board.Has at hp1 hqK; rw [hp1] at hqK
        exact absurd (Option.some.inj hqK) (player_ne_other p)
      | midEvenShifted | midOdd | midUsed | top _ => simp only [hcx] at hmx; omega
  have hmem_nTop : ∀ x y, x < w → K + 2 * m - 3 ≤ y → y < H → b₁.Has p.other x y →
      (coNTop K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
        (bit (T + 3) x (y - (K + 2 * m - 3))) = true := by
    intro x y hx hy1 hy2 hh
    let r := y - (K + 2 * m - 3)
    have hr_lt : r < T + 3 := by omega
    by_cases hy_top : K + 2 * m ≤ y
    · by_cases hlt0 : y < (b₀ x).length
      · have h0 : b₀.Has p.other x y := cascade_b0_has_of_lt hc hlt0
          ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
        apply coNTop_mono w
        refine (hinv.oppTop x r (by omega)).2 ⟨by omega, by omega, ?_⟩
        rwa [show K + 2 * m + (r - 3) = y by omega]
      · have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
        have hmx := hinv.colMode x hxs
        apply coNTop_step_mono (x + 1) w (bit (T + 3) x r) (by omega)
        unfold coNTop; rw [dite_eq_left hxs]
        by_cases ecs : x = cs
        · subst ecs
          have hpar := hcs_par y (by omega) hh
          have hodd := coColsOk_get w hcols_ok x hxs hx
          rw [ite_eq_left rfl] at hodd
          simp only [beq_self_eq_true, ite_true]
          cases hcx : st.cols[x]'hxs with
          | low r0 =>
            simp only [hcx] at hmx hodd
            simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
            simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right
            have heq : r = 3 + (y - (K + 2 * m)) := by omega
            rw [heq]; exact colEvenBits_mem T 1 (y - (K + 2 * m)) (by omega) (by omega) (by omega) (by omega)
          | midOdd =>
            simp only [hcx] at hmx
            simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right
            have heq : r = 3 + (y - (K + 2 * m)) := by omega
            rw [heq]; exact colEvenBits_mem T 1 (y - (K + 2 * m)) (by omega) (by omega) (by omega) (by omega)
          | midEvenShifted =>
            simp only [hcx] at hmx
            simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right
            have heq : r = 3 + (y - (K + 2 * m)) := by omega
            rw [heq]; exact colEvenBits_mem T 1 (y - (K + 2 * m)) (by omega) (by omega) (by omega) (by omega)
          | top tt =>
            simp only [hcx] at hmx
            simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right
            have heq : r = 3 + (y - (K + 2 * m)) := by omega
            rw [heq]; exact colEvenBits_mem T tt (y - (K + 2 * m)) (by omega) (by omega) (by omega) (by omega)
          | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd
        · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false]
          have hev := coColsOk_get w hcols_ok x hxs hx
          rw [ite_eq_right ecs] at hev
          cases hcx : st.cols[x]'hxs with
          | low _ | midLoose | midEven | midUsed =>
            simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right; exact colRangeBits_mem (T + 3) 0 r (by omega) (Nat.zero_le _) hr_lt (by omega)
          | top tt =>
            simp only [hcx] at hmx
            have htt : tt < T := by omega
            simp only [htt, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right
            have heq : r = 3 + (y - (K + 2 * m)) := by omega
            rw [heq]; exact colAllBits_mem T tt (y - (K + 2 * m)) (by omega) (by omega) (by omega)
          | midOdd | midEvenShifted => simp [hcx, isEvenBandCol] at hev
    · have hr3 : r < 3 := by omega
      have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      apply coNTop_step_mono (x + 1) w (bit (T + 3) x r) (by omega)
      unfold coNTop; rw [dite_eq_left hxs]
      by_cases ecs : x = cs
      · subst ecs
        have hodd := coColsOk_get w hcols_ok x hxs hx
        rw [ite_eq_left rfl] at hodd
        simp only [beq_self_eq_true, ite_true]
        cases hcx : st.cols[x]'hxs with
        | low r0 =>
          simp only [hcx] at hmx hodd
          simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
          have hpar := hcs_par y (by omega) hh
          have hr02 : r = 0 ∨ r = 2 := by omega
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
          rcases hr02 with h0 | h2
          · exact .inl (.inl (.inr (by rw [h0])))
          · exact .inl (.inr (by rw [h2]))
        | midOdd =>
          simp only [hcx] at hmx
          have hr02 : r = 0 ∨ r = 2 := by
            by_cases hlt0 : y < (b₀ x).length
            · have h0 := cascade_b0_has_of_lt hc hlt0
                ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
              by_cases hr1 : r = 1
              · exact absurd h0 (hinv.mid_odd_even x y (by omega) (by omega) hmx.2.2.2.1 hmx.2.2.2.2.2.2 hmx.2.2.2.2.2.1 (by omega))
              · omega
            · have := hcs_par y (by omega) hh; omega
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
          rcases hr02 with h0 | h2
          · exact .inl (.inl (.inr (by rw [h0])))
          · exact .inl (.inr (by rw [h2]))
        | midEvenShifted =>
          have hr012 : r = 0 ∨ r = 1 ∨ r = 2 := by omega
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
          rcases hr012 with h0 | h1 | h2
          · exact .inl (.inl (.inl (.inr (by rw [h0]))))
          · exact .inl (.inl (.inr (by rw [h1])))
          · exact .inl (.inr (by rw [h2]))
        | top tt =>
          simp only [hcx] at hmx
          have h0 := cascade_b0_has_of_lt hc (by omega)
            ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
          have hlt_top := coTopLowsTop_of_has hK hm hinv hxs ⟨tt, hcx⟩ hr3 (by rwa [show K + 2 * m - 3 + r = y by omega])
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
          exact .inl (.inr hlt_top)
        | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd
      · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false]
        have hev := coColsOk_get w hcols_ok x hxs hx
        rw [ite_eq_right ecs] at hev
        cases hcx : st.cols[x]'hxs with
        | low _ | midLoose | midEven | midUsed =>
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
          right; exact colRangeBits_mem (T + 3) 0 r (by omega) (Nat.zero_le _) hr_lt (by omega)
        | top tt =>
          simp only [hcx] at hmx
          have h0 := cascade_b0_has_of_lt hc (by omega)
            ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
          have hlt_top := coTopLowsTop_of_has hK hm hinv hxs ⟨tt, hcx⟩ hr3 (by rwa [show K + 2 * m - 3 + r = y by omega])
          simp only [lor_eq, Nat.testBit_or, Bool.or_eq_true]
          exact .inl (.inr hlt_top)
        | midOdd | midEvenShifted => simp [hcx, isEvenBandCol] at hev
  have hmem_vTop : ∀ x y, x < w → K + 2 * m ≤ y → y < H → b₁.Has p.other x y →
      b₁.Has p.other x (y - 1) →
      (coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
        (bit (T + 3) x (y - (K + 2 * m - 3))) = true := by
    intro x y hx hy1 hy2 hh hq_below
    have hle0 : y ≤ (b₀ x).length :=
      Classical.byContradiction fun hgt => by
        have hp := habove1 x hx y (by omega) hh
        unfold Board.Has at hp hq_below; rw [hp] at hq_below
        exact player_ne_other p (Option.some.inj hq_below)
    have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
    have hmx := hinv.colMode x hxs
    have htop_ex : ∃ tt, st.cols[x]'hxs = .top tt := by
      cases hcx : st.cols[x]'hxs with
      | low _ | midLoose | midEven | midEvenShifted | midOdd | midUsed =>
        simp only [hcx] at hmx; omega
      | top tt => exact ⟨tt, rfl⟩
    obtain ⟨tt, htt⟩ := htop_ex
    simp only [htt] at hmx
    let r := y - (K + 2 * m - 3)
    have hq_b0 : b₀.Has p.other x (y - 1) := cascade_b0_has_of_lt hc (by omega)
      ((has_drop.1 hq_below).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
    by_cases hlt0 : y < (b₀ x).length
    · have h0 : b₀.Has p.other x y := cascade_b0_has_of_lt hc hlt0
        ((has_drop.1 hh).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
      apply coVTop_step_mono 0 w (bit (T + 3) x r) (Nat.zero_le _)
      unfold coVTop
      rw [land_eq, Nat.testBit_and, Bool.and_eq_true]
      refine ⟨(hinv.oppTop x r (by dsimp only [r]; omega)).2 ⟨by dsimp only [r]; omega, by dsimp only [r]; omega, by rwa [show K + 2 * m + (r - 3) = y by dsimp only [r]; omega]⟩, ?_⟩
      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
      by_cases heqK : y = K + 2 * m
      · right
        have hsub : bit (T + 3) x r - 3 = bit (T + 3) x 0 := by unfold bit; omega
        rw [shl_eq, Nat.testBit_shiftLeft]
        simp only [decide_eq_true_eq, Bool.and_eq_true]
        refine ⟨by unfold bit; omega, ?_⟩
        rw [hsub]
        have hfb := coFOddTop_of_has (y := K + 2 * m - 1) hK hm hinv hxs ⟨tt, htt⟩ (by omega) (by omega) (by omega) (by rw [show K + 2 * m - 1 = y - 1 by omega]; exact hq_b0)
        exact coFOddTopMask_mem w hxs hx ⟨tt, htt⟩ hfb
      · left
        have hsub : bit (T + 3) x r - 1 = bit (T + 3) x (r - 1) := by unfold bit; omega
        rw [shl_eq, Nat.testBit_shiftLeft]
        simp only [decide_eq_true_eq, Bool.and_eq_true]
        refine ⟨by unfold bit; omega, ?_⟩
        rw [hsub]
        exact (hinv.oppTop x (r - 1) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (r - 1 - 3) = y - 1 by omega]⟩
    · have heq0 : (b₀ x).length = y := by omega
      have htt_eq : tt = y - (K + 2 * m) := by omega
      have htt_lt : tt < T := by omega
      apply coVTop_step_mono (x + 1) w (bit (T + 3) x r) (by omega)
      rw [coVTop, dite_eq_left hxs, htt]; dsimp only; rw [ite_eq_left htt_lt]
      have hr_eq : r = 3 + tt := by omega
      rw [hr_eq]
      by_cases ecs : x = cs
      · subst ecs
        have hodd := coColsOk_get w hcols_ok x hxs hx
        simp only [ite_true, htt, isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd
        have htp : 0 < tt := by omega
        have hopp : st.oppTop.testBit (bit (T + 3) x (3 + tt - 1)) = true :=
          (hinv.oppTop x (3 + tt - 1) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (3 + tt - 1 - 3) = y - 1 by omega]⟩
        have hcond : (decide (0 < tt) && st.oppTop.testBit (bit (T + 3) x (3 + tt - 1))) = true := by
          rw [Bool.and_eq_true, decide_eq_true_eq]
          exact ⟨htp, hopp⟩
        simp only [beq_self_eq_true, ite_true, hcond, lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inr trivial
      · have hcond : ((tt == 0 && coFOddTop K st.mineLo st.oppLo st.shifted st.loose x) ||
            (decide (0 < tt) && st.oppTop.testBit (bit (T + 3) x (3 + tt - 1)))) = true := by
          by_cases h0t : tt = 0
          · subst h0t
            have hfb := coFOddTop_of_has (y := K + 2 * m - 1) hK hm hinv hxs ⟨0, htt⟩ (by omega) (by omega) (by omega) (by rw [show K + 2 * m - 1 = y - 1 by omega]; exact hq_b0)
            simp [hfb]
          · have hopp : st.oppTop.testBit (bit (T + 3) x (3 + tt - 1)) = true :=
              (hinv.oppTop x (3 + tt - 1) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (3 + tt - 1 - 3) = y - 1 by omega]⟩
            rw [Bool.or_eq_true]
            right
            rw [Bool.and_eq_true, decide_eq_true_eq]
            exact ⟨by omega, hopp⟩
        simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, hcond, ite_true,
          lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
        exact .inr trivial
  -- Now prove `¬b₁.Four w H p.other` via `four_iff_line`
  rw [four_iff_line hfits1]
  rintro (⟨x, y0, h4⟩ | ⟨s, x, y0, h4⟩)
  · -- Vertical 4-in-a-row `(x, y0)..(x, y0+3)`
    have hx : x < w := (hfits1.has (h4 0 (by omega))).1
    have hy3_lt : y0 + 3 < H := (hfits1.has (h4 3 (by omega))).2
    have h0v : b₁.Has p.other x y0 := h4 0 (by omega)
    have h1v : b₁.Has p.other x (y0 + 1) := h4 1 (by omega)
    have h2v : b₁.Has p.other x (y0 + 2) := h4 2 (by omega)
    have h3v : b₁.Has p.other x (y0 + 3) := h4 3 (by omega)
    have hle3 : y0 + 3 ≤ (b₀ x).length :=
      Classical.byContradiction fun hgt => by
        have hp := habove1 x hx (y0 + 3) (by omega) h3v
        rw [show y0 + 3 - 1 = y0 + 2 by omega] at hp
        unfold Board.Has at hp h2v; rw [hp] at h2v; exact player_ne_other p (Option.some.inj h2v)
    have h0_0 : b₀.Has p.other x y0 := cascade_b0_has_of_lt hc (by omega)
      ((has_drop.1 h0v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
    have h1_0 : b₀.Has p.other x (y0 + 1) := cascade_b0_has_of_lt hc (by omega)
      ((has_drop.1 h1v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
    have h2_0 : b₀.Has p.other x (y0 + 2) := cascade_b0_has_of_lt hc (by omega)
      ((has_drop.1 h2v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
    by_cases htop_c : K + 2 * m ≤ y0 + 3
    · have hTne : T ≠ 0 := by omega
      have hvT := (htop_ok hTne).1
      have hy0_ge : K + 2 * m - 1 ≤ y0 :=
        Classical.byContradiction fun hlt =>
          hnot_q_on_q1 x hx y0 (by omega) (by omega) h0v h1v
      have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      have htop_ex : ∃ tt, st.cols[x]'hxs = .top tt := by
        cases hcx : st.cols[x]'hxs with
        | low _ | midLoose | midEven | midEvenShifted | midOdd | midUsed =>
          simp only [hcx] at hmx; omega
        | top tt => exact ⟨tt, rfl⟩
      obtain ⟨tt, htt⟩ := htop_ex
      simp only [htt] at hmx
      let r0 := y0 - (K + 2 * m - 3)
      have hb0 : (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
          (bit (T + 3) x r0) = true := by
        by_cases heq0 : y0 = K + 2 * m - 1
        · have hr0_eq : r0 = 2 := by omega
          have hfb := coFOddTop_of_has (y := K + 2 * m - 1) hK hm hinv hxs ⟨tt, htt⟩ (by omega) (by omega) (by omega) (by rw [← heq0]; exact h0_0)
          apply coOppTopVert_step_mono (x + 1) w (bit (T + 3) x r0) (by omega)
          rw [coOppTopVert, dite_eq_left hxs, hr0_eq]
          by_cases ecs : x = cs
          · subst x
            simp only [beq_self_eq_true, ite_true, htt, hfb, lor_eq, Nat.testBit_or, Bool.or_eq_true,
              Nat.testBit_two_pow, decide_eq_true_eq]
            exact .inl (.inr trivial)
          · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, htt, hfb, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true,
              Nat.testBit_two_pow, decide_eq_true_eq]
            exact .inl (.inr trivial)
        · exact coOppTopVert_step_mono 0 w _ (Nat.zero_le _)
            ((hinv.oppTop x r0 (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (r0 - 3) = y0 by omega]⟩)
      have hb1 : (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
          (bit (T + 3) x (r0 + 1)) = true :=
        coOppTopVert_step_mono 0 w _ (Nat.zero_le _)
          ((hinv.oppTop x (r0 + 1) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (r0 + 1 - 3) = y0 + 1 by omega]⟩)
      have hb2 : (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
          (bit (T + 3) x (r0 + 2)) = true :=
        coOppTopVert_step_mono 0 w _ (Nat.zero_le _)
          ((hinv.oppTop x (r0 + 2) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (r0 + 2 - 3) = y0 + 2 by omega]⟩)
      have hb3 : (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w).testBit
          (bit (T + 3) x (r0 + 3)) = true := by
        by_cases hlt3 : y0 + 3 < (b₀ x).length
        · have h3_0 := cascade_b0_has_of_lt hc hlt3
            ((has_drop.1 h3v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
          exact coOppTopVert_step_mono 0 w _ (Nat.zero_le _)
            ((hinv.oppTop x (r0 + 3) (by omega)).2 ⟨by omega, by omega, by rwa [show K + 2 * m + (r0 + 3 - 3) = y0 + 3 by omega]⟩)
        · have htt_eq : tt = y0 + 3 - (K + 2 * m) := by omega
          have htt_lt : tt < T := by omega
          have hr3_eq : r0 + 3 = 3 + tt := by omega
          apply coOppTopVert_step_mono (x + 1) w (bit (T + 3) x (r0 + 3)) (by omega)
          rw [coOppTopVert, dite_eq_left hxs, hr3_eq]
          by_cases ecs : x = cs
          · subst x
            simp only [beq_self_eq_true, ite_true, htt, lor_eq, Nat.testBit_or, Bool.or_eq_true]
            right; exact colEvenBits_mem T tt tt htt_lt (Nat.le_refl _) (by simp) (by omega)
          · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, htt, htt_lt, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true,
              Nat.testBit_two_pow, decide_eq_true_eq]
            exact .inr trivial
      have hhit : hit 1 (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w) = true :=
        hit_iff.2 ⟨bit (T + 3) x r0, hb0,
          by rwa [show bit (T + 3) x r0 + 1 = bit (T + 3) x (r0 + 1) by unfold bit; omega],
          by rwa [show bit (T + 3) x r0 + 2 = bit (T + 3) x (r0 + 2) by unfold bit; omega],
          by rwa [show bit (T + 3) x r0 + 3 = bit (T + 3) x (r0 + 3) by unfold bit; omega]⟩
      rw [hvT] at hhit; cases hhit
    · have hleK : y0 + 3 ≤ K :=
        Classical.byContradiction fun hgt =>
          hnot_q_on_q1 x hx (y0 + 2) (by omega) (by omega) h2v h3v
      have hb0 : (coOppLoVert K st.oppLo st.loose cs st.cols w).testBit (bit (K + 4) x y0) = true :=
        coOppLoVert_step_mono 0 w _ (Nat.zero_le _) ((hinv.oppLo x y0 (by omega)).2 ⟨by omega, h0_0⟩)
      have hb1 : (coOppLoVert K st.oppLo st.loose cs st.cols w).testBit (bit (K + 4) x (y0 + 1)) = true :=
        coOppLoVert_step_mono 0 w _ (Nat.zero_le _) ((hinv.oppLo x (y0 + 1) (by omega)).2 ⟨by omega, h1_0⟩)
      have hb2 : (coOppLoVert K st.oppLo st.loose cs st.cols w).testBit (bit (K + 4) x (y0 + 2)) = true :=
        coOppLoVert_step_mono 0 w _ (Nat.zero_le _) ((hinv.oppLo x (y0 + 2) (by omega)).2 ⟨by omega, h2_0⟩)
      have hb3 : (coOppLoVert K st.oppLo st.loose cs st.cols w).testBit (bit (K + 4) x (y0 + 3)) = true := by
        by_cases hltK : y0 + 3 < K
        · by_cases hlt3 : y0 + 3 < (b₀ x).length
          · have h3_0 := cascade_b0_has_of_lt hc hlt3
              ((has_drop.1 h3v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
            exact coOppLoVert_step_mono 0 w _ (Nat.zero_le _) ((hinv.oppLo x (y0 + 3) (by omega)).2 ⟨hltK, h3_0⟩)
          · have heq3 : (b₀ x).length = y0 + 3 := by omega
            have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
            have hmx := hinv.colMode x hxs
            apply coOppLoVert_step_mono (x + 1) w (bit (K + 4) x (y0 + 3)) (by omega)
            rw [coOppLoVert, dite_eq_left hxs]
            cases hcx : st.cols[x]'hxs with
            | low r0 =>
              simp only [hcx] at hmx
              have hr0_eq : r0 = y0 + 3 := by omega
              rw [hr0_eq]
              by_cases ecs : x = cs
              · simp only [ecs, beq_self_eq_true, ite_true, lor_eq, Nat.testBit_or, Bool.or_eq_true]
                right; exact colLoStepBits_mem K (y0 + 3) (y0 + 3) hltK (Nat.le_refl _) (by simp) (by omega)
              · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, lor_eq, Nat.testBit_or, Bool.or_eq_true,
                  Nat.testBit_two_pow, decide_eq_true_eq]
                exact .inr trivial
            | midLoose | midEven | midEvenShifted | midOdd | midUsed | top _ =>
              simp only [hcx] at hmx; omega
        · have heqK : y0 + 3 = K := by omega
          have heq2 : y0 + 2 = K - 1 := by omega
          have hqK1 : b₀.Has p.other x (K - 1) := heq2 ▸ h2_0
          have hqB := (hinv.oppLo x (K - 1) (by omega)).2 ⟨by omega, hqK1⟩
          have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
          have hmx := hinv.colMode x hxs
          apply coOppLoVert_step_mono (x + 1) w (bit (K + 4) x (y0 + 3)) (by omega)
          rw [coOppLoVert, dite_eq_left hxs, heqK]
          cases hcx : st.cols[x]'hxs with
          | low _ => simp only [hcx] at hmx; omega
          | midLoose =>
            by_cases ecs : x = cs
            · have hodd := coColsOk_get w hcols_ok x hxs hx
              rw [ite_eq_left ecs, hcx] at hodd; cases hodd
            · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, lor_eq, Nat.testBit_or, Bool.or_eq_true,
                Nat.testBit_two_pow, decide_eq_true_eq]
              exact .inr trivial
          | midEven | midEvenShifted =>
            simp only [hcx] at hmx
            unfold Board.Has at hqK1
            have hp0 := hmx.2.2.2.1; unfold Board.Has at hp0; rw [hp0] at hqK1
            exact absurd (Option.some.inj hqK1) (player_ne_other p)
          | midOdd =>
            simp only [hcx] at hmx
            have h3_0 := cascade_b0_has_of_lt hc (by omega)
              ((has_drop.1 h3v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
            exact absurd (heqK ▸ h3_0) (hinv.mid_odd_K x hqK1 hmx.2.2.2.2.2.2)
          | midUsed =>
            simp only [hcx] at hmx
            have h3_0 := cascade_b0_has_of_lt hc (by omega)
              ((has_drop.1 h3v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
            rcases hinv.mid_above x K (Nat.le_refl _) (by omega) (heqK ▸ h3_0) with ⟨_, _, hlo⟩ | ⟨s', hs', hps'⟩
            · by_cases ecs : x = cs
              · have hodd := coColsOk_get w hcols_ok x hxs hx
                rw [ite_eq_left ecs, hcx] at hodd; cases hodd
              · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, hlo, hqB, Bool.and_self, ite_true,
                  lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
                exact .inr trivial
            · have : s' = K - 1 := by omega
              subst this; unfold Board.Has at hps' hqK1; rw [hps'] at hqK1
              exact absurd (Option.some.inj hqK1) (player_ne_other p)
          | top _ =>
            simp only [hcx] at hmx
            have h3_0 := cascade_b0_has_of_lt hc (by omega)
              ((has_drop.1 h3v).resolve_right (fun ⟨_, e, hl⟩ => by subst e; have := (hc.ext x).1; omega))
            rcases hinv.mid_above x K (Nat.le_refl _) (by omega) (heqK ▸ h3_0) with ⟨_, _, hlo⟩ | ⟨s', hs', hps'⟩
            · by_cases ecs : x = cs
              · subst x
                simp only [beq_self_eq_true, ite_true, hcx, hlo, hqB, Bool.and_self, ite_true,
                  lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
                exact .inr trivial
              · simp only [beq_eq_false_iff_ne.2 ecs, Bool.false_eq_true, ite_false, hlo, hqB, Bool.and_self, ite_true,
                  lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
                exact .inr trivial
            · have : s' = K - 1 := by omega
              subst this; unfold Board.Has at hps' hqK1; rw [hps'] at hqK1
              exact absurd (Option.some.inj hqK1) (player_ne_other p)
      have hhit : hit 1 (coOppLoVert K st.oppLo st.loose cs st.cols w) = true :=
        hit_iff.2 ⟨bit (K + 4) x y0, hb0,
          by rwa [show bit (K + 4) x y0 + 1 = bit (K + 4) x (y0 + 1) by unfold bit; omega],
          by rwa [show bit (K + 4) x y0 + 2 = bit (K + 4) x (y0 + 2) by unfold bit; omega],
          by rwa [show bit (K + 4) x y0 + 3 = bit (K + 4) x (y0 + 3) by unfold bit; omega]⟩
      rw [hvertLo] at hhit; cases hhit
  · -- Non-vertical 4-in-a-row `(x + i, s.row y0 i)`
    have huns : ∃ j, j < 4 ∧ (s.row y0 j = 0 ∨ b₁.Has p.other (x + j) (s.row y0 j - 1)) :=
      Classical.byContradiction fun hall => by
        have hl : ∀ i, i < 4 → ∃ t, s.row y0 i = t + 1 ∧ b₁.Has p (x + i) t := fun i hi => by
          have hpos : s.row y0 i ≠ 0 := fun h0 => hall ⟨i, hi, .inl h0⟩
          have hno : ¬b₁.Has p.other (x + i) (s.row y0 i - 1) := fun hq => hall ⟨i, hi, .inr hq⟩
          have hlen : s.row y0 i - 1 < (b₁ (x + i)).length := by have := has_lt (h4 i hi); omega
          exact ⟨s.row y0 i - 1, by omega, has_p_of_not_other hlen hno⟩
        obtain ⟨r', hr'⟩ := line_below hl
        exact hnp1 ((four_iff_line hfits1).2 (.inr ⟨s, x, r', hr'⟩))
    obtain ⟨j, hj, hj_uns⟩ := huns
    have hj_has := h4 j hj
    have hj_x : x + j < w := (hfits1.has hj_has).1
    have hj_y : s.row y0 j < H := (hfits1.has hj_has).2
    have hj_zone : s.row y0 j ≤ K ∨ K + 2 * m ≤ s.row y0 j := by
      by_cases h1 : s.row y0 j ≤ K
      · exact .inl h1
      · by_cases h2 : K + 2 * m ≤ s.row y0 j
        · exact .inr h2
        · exfalso
          rcases hj_uns with h0 | hq
          · omega
          · exact hnot_q_on_q1 (x + j) hj_x (s.row y0 j - 1) (by omega) (by omega) hq (by simpa [show s.row y0 j - 1 + 1 = s.row y0 j by omega] using hj_has)
    rcases hj_zone with hlo_j | htop_j
    · have hrow_le : ∀ i, i < 4 → s.row y0 i < K + 4 := fun i hi => by
        have := s.row_le (r := y0) hi hj; omega
      have hthr := through_slope (H := K + 4) (c := x) (r := y0) s
        (n := coNLo K st.mineLo st.oppLo st.shifted st.loose cs st.cols w)
        (v := coVLo w K st.oppLo st.loose cs st.cols w)
        (fun i hi => by
          have := hfits1.has (h4 i hi)
          exact hmem_nLo (x + i) (s.row y0 i) this.1 (hrow_le i hi) (h4 i hi))
        ⟨j, hj, hmem_vLo (x + j) (s.row y0 j) hj_x hlo_j hj_has hj_uns⟩
      rw [hthrLo s] at hthr; cases hthr
    · have hTne : T ≠ 0 := by omega
      have hrow_ge : ∀ i, i < 4 → K + 2 * m - 3 ≤ s.row y0 i := fun i hi => by
        have := s.row_ge (r := y0) hi hj; omega
      have hv_bit := hmem_vTop (x + j) (s.row y0 j) hj_x htop_j hj_y hj_has
        (hj_uns.resolve_left (by omega))
      have hv_ne : coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w ≠ 0 := by
        intro h0; rw [h0] at hv_bit; simp at hv_bit
      have hthr_top := (htop_ok hTne).2.resolve_left hv_ne
      have hthr := through_slope (H := T + 3) (c := x) (r := y0 - (K + 2 * m - 3)) s
        (n := coNTop K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w)
        (v := coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w)
        (fun i hi => by
          have hf := hfits1.has (h4 i hi)
          have hge := hrow_ge i hi
          have hsr : s.row (y0 - (K + 2 * m - 3)) i = s.row y0 i - (K + 2 * m - 3) := by
            have h0 := hrow_ge 0 (by omega); have h3 := hrow_ge 3 (by omega); cases s <;> simp [Slope.row] at h0 h3 hge ⊢ <;> omega
          rw [hsr]
          exact hmem_nTop (x + i) (s.row y0 i) hf.1 hge hf.2 (h4 i hi))
        ⟨j, hj, by
          have hsr : s.row (y0 - (K + 2 * m - 3)) j = s.row y0 j - (K + 2 * m - 3) := by
            have h0 := hrow_ge 0 (by omega); have h3 := hrow_ge 3 (by omega); cases s <;> simp [Slope.row] at h0 h3 ⊢ <;> omega
          rwa [hsr]⟩
      rw [hthr_top s] at hthr; cases hthr

private theorem cascade_holds {w K T m : Nat} {win : Bool} {p : Player} {b₀ : Board}
    {st : BandState4} {cs : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m) (hinv : BandInv4 w K T m p b₀ st)
    (hco : checkClaimOdd4 w K T win st cs = true) :
    ∀ n b a, empties (K + 2 * m + T) b w = n →
      CascadeInv w K T m p b₀ cs a b → ¬b.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b := by
  unfold checkClaimOdd4 at hco
  simp only [both_iff, beq_iff, Nat.blt_eq, Bool.not_eq_true'] at hco
  obtain ⟨hTmod, hcs, hcols_ok, hwin_ok, hvertLo, hthr0, hthr1, hthr2, htop_raw⟩ := hco
  change T % 2 = 0 at hTmod
  have hthrLo : ∀ s : Slope, Band.through (s.step (K + 4))
      (coNLo K st.mineLo st.oppLo st.shifted st.loose cs st.cols w)
      (coVLo w K st.oppLo st.loose cs st.cols w) = false :=
    fun | .flat => hthr0 | .up => hthr1 | .down => hthr2
  have htop_ok : T ≠ 0 →
      hit 1 (coOppTopVert K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w) = false ∧
      (coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w = 0 ∨
        ∀ s : Slope, Band.through (s.step (T + 3))
          (coNTop K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w)
          (coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w) = false) := by
    intro hTne
    rw [ite_eq_right hTne] at htop_raw
    simp only [both_iff, Bool.not_eq_true'] at htop_raw
    refine ⟨htop_raw.1, ?_⟩
    by_cases hv : coVTop w K T st.mineLo st.oppLo st.oppTop st.shifted st.loose cs st.cols w = 0
    · exact .inl hv
    · right
      have hr := htop_raw.2
      rw [ite_eq_right hv] at hr
      simp only [both_iff, Bool.not_eq_true'] at hr
      exact fun | .flat => hr.1 | .up => hr.2.1 | .down => hr.2.2
  have hodd_cs : isOddBandCol K T st.loose cs (st.cols[cs]'(by rw [hinv.size]; exact hcs)) = true := by
    have := coColsOk_get w hcols_ok cs (by rw [hinv.size]; exact hcs) hcs
    rwa [ite_eq_left rfl] at this
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b a hn hc hnp
    let H := K + 2 * m + T
    refine Holds.step (fun _ => ⟨a, hc.ha, by have := hc.parity a hc.ha; simp at this; omega⟩) (fun c hleg => ?_)
    have hnf : ¬(b.drop p.other c).Four w H p.other :=
      cascade_step_not_four hK hm hinv hc hnp hleg hTmod hcs hcols_ok hvertLo hthrLo htop_ok
    refine ⟨hnf, ?_⟩
    let b₁ := b.drop p.other c
    have hemp1 := empties_drop (p := p.other) hleg
    by_cases hfull : (b c).length + 1 < H
    · -- Reply immediately directly above Opponent in column `c`
      have hleg2 : b₁.Legal w H c := ⟨hleg.1, by rw [length_drop_same]; exact hfull⟩
      let b₂ := b₁.drop p c
      have hemp2 := empties_drop (p := p) hleg2
      right
      refine ⟨c, hleg2, ?_⟩
      by_cases hw2 : b₂.Four w H p
      · exact .inl hw2
      · right
        have hpar_c : (H - (b c).length) % 2 = if c = a then 1 else 0 := hc.parity c hleg.1
        have hinv2 : CascadeInv w K T m p b₀ cs a b₂ := {
          fits := (hc.fits.drop hleg).drop hleg2
          ext := fun x => by
            by_cases ex : x = c
            · subst ex
              refine ⟨by simp [b₂, b₁, length_drop_same]; have := (hc.ext x).1; omega, fun r hr => ?_⟩
              have hlen_x : r < (b x).length := by have := (hc.ext x).1; omega
              have hlen_1 : r < (b₁ x).length := by dsimp only [b₁]; rw [length_drop_same]; omega
              calc (b₂ x)[r]? = (b₁ x)[r]? := by
                    simp only [b₂, Board.drop, ite_true]; exact List.getElem?_append_left hlen_1
                _ = (b x)[r]? := by
                    simp only [b₁, Board.drop, ite_true]; exact List.getElem?_append_left hlen_x
                _ = (b₀ x)[r]? := (hc.ext x).2 r hr
            · exact ⟨by simp [b₂, b₁, length_drop_ne _ _ ex]; exact (hc.ext x).1,
                fun r hr => by simp [b₂, b₁, Board.drop, ex]; exact (hc.ext x).2 r hr⟩
          ha := hc.ha
          parity := fun x hx => by
            by_cases ex : x = c
            · subst ex; simp only [b₂, b₁, length_drop_same]; have := hc.parity x hx; dsimp only [H] at hfull ⊢; omega
            · simp only [b₂, b₁, length_drop_ne _ _ ex]; exact hc.parity x hx
          cs_active := by
            rcases hc.cs_active with rfl | hfull_cs
            · exact .inl rfl
            · right; by_cases ex : cs = c
              · subst ex; omega
              · simp [b₂, b₁, length_drop_ne _ _ ex, hfull_cs]
          cs_exact := fun r hr1 hr2 => by
            by_cases ex : c = cs
            · subst ex
              have ha_eq : a = c := hc.cs_active.resolve_right (by omega)
              have hlen_par : ((b c).length - (b₀ c).length) % 2 = 0 := by
                have hsz : c < st.cols.size := by rw [hinv.size]; exact hcs
                have hmc := hinv.colMode c hsz
                have h0par : (H - (b₀ c).length) % 2 = 1 := by
                  have hT_even : ∃ kT, T = 2 * kT := ⟨T / 2, by omega⟩
                  obtain ⟨kT, hkT⟩ := hT_even
                  cases hcx : st.cols[c]'hsz with
                  | low r0 =>
                    simp only [hcx] at hodd_cs hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
                    have := hmc.1; have := hodd_cs.1; have := hodd_cs.2
                    dsimp only [H]; omega
                  | midOdd =>
                    simp only [hcx] at hmc; have := hmc.1; have := hmc.2.1; have := hmc.2.2.1
                    dsimp only [H]; omega
                  | midEvenShifted =>
                    simp only [hcx] at hmc; have := hmc.1; have := hmc.2.1; have := hmc.2.2.1
                    dsimp only [H]; omega
                  | top tt =>
                    simp only [hcx] at hodd_cs hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
                    have := hmc.1; have := hodd_cs.1; have := hodd_cs.2
                    dsimp only [H]; omega
                  | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd_cs
                have hle0 := (hc.ext c).1
                have hp_c := hc.parity c hcs; rw [ite_eq_left ha_eq.symm] at hp_c
                omega
              simp only [b₂, b₁, length_drop_same] at hr2
              by_cases h1 : r < (b c).length
              · constructor
                · intro hm'; exact has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 h1).1 hm'))))
                · intro hm'; exact has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 h1).2 hm'))))
              · by_cases h2 : r = (b c).length
                · subst h2
                  exact ⟨fun _ => has_drop.2 (.inl (has_drop.2 (.inr ⟨rfl, rfl, rfl⟩))),
                    fun hm' => absurd hm' (by omega)⟩
                · have h3 : r = (b c).length + 1 := by omega
                  subst h3
                  exact ⟨fun hm' => by have := (hc.ext c).1; omega,
                    fun _ => has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]⟩)⟩
            · have hne : cs ≠ c := Ne.symm ex
              simp only [b₂, b₁, length_drop_ne _ _ hne] at hr2
              exact ⟨fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 hr2).1 hm')))),
                fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 hr2).2 hm'))))⟩
          above_sup := fun x hx r hr1 hr2 hh => by
            by_cases ex : x = c
            · subst ex
              simp only [b₂, b₁, length_drop_same] at hr2
              rcases has_drop.1 hh with hh1 | ⟨heq, _, _⟩
              · rcases has_drop.1 hh1 with hh0 | ⟨_, _, hreq⟩
                · exact has_drop.2 (.inl (has_drop.2 (.inl (hc.above_sup x hx r hr1 (has_lt hh0) hh0))))
                · exact has_drop.2 (.inl (has_drop.2 (.inl (by rw [hreq]; exact hc.top_is_p x hx (by omega) hleg.2))))
              · exact absurd heq (player_ne_other p).symm
            · have hh0 := (has_drop.1 ((has_drop.1 hh).resolve_right (fun k => ex k.2.1))).resolve_right (fun k => ex k.2.1)
              exact has_drop.2 (.inl (has_drop.2 (.inl (hc.above_sup x hx r hr1 (has_lt hh0) hh0))))
          top_is_p := fun x hx h1 h2 => by
            by_cases ex : x = c
            · subst ex
              exact has_drop.2 (.inr ⟨rfl, rfl, by simp [b₂, b₁, length_drop_same]⟩)
            · simp only [b₂, b₁, length_drop_ne _ _ ex] at h1 h2 ⊢
              exact has_drop.2 (.inl (has_drop.2 (.inl (hc.top_is_p x hx h1 h2))))
        }
        exact ih _ (by dsimp only [H, b₁, b₂] at hemp1 hemp2 ⊢; omega) b₂ a rfl hinv2 hw2
    · -- Opponent filled `(c, H - 1)`, so `c = a`!
      have hc_eq : (b c).length + 1 = H := by have := hleg.2; omega
      have hca : c = a := Classical.byContradiction fun hne => by
        have hp := hc.parity c hleg.1; rw [ite_eq_right hne] at hp; omega
      subst hca
      by_cases hex : ∃ d, b₁.Legal w H d
      · obtain ⟨d, hd⟩ := hex
        have hdc : d ≠ c := fun e => by subst e; have := hd.2; rw [length_drop_same] at this; omega
        have hd_len : (b d).length < H := by have := hd.2; rwa [length_drop_ne _ _ hdc] at this
        have hcs_full : (b₁ cs).length = H := by
          rcases hc.cs_active with rfl | hfc
          · rw [length_drop_same]; exact hc_eq
          · by_cases ecs : cs = c
            · subst ecs; rw [length_drop_same]; exact hc_eq
            · rw [length_drop_ne _ _ ecs]; exact hfc
        have hd_ne_cs : d ≠ cs := fun e => by subst e; have := hd.2; omega
        let b₂ := b₁.drop p d
        have hemp2 := empties_drop (p := p) hd
        right
        refine ⟨d, hd, ?_⟩
        by_cases hw2 : b₂.Four w H p
        · exact .inl hw2
        · right
          have hinv2 : CascadeInv w K T m p b₀ cs d b₂ := {
            fits := (hc.fits.drop hleg).drop hd
            ext := fun x => by
              by_cases e1 : x = c
              · subst e1
                refine ⟨by simp [b₂, b₁, length_drop_ne _ _ hdc.symm, length_drop_same]; have := (hc.ext x).1; omega, fun r hr => ?_⟩
                have hlx : r < (b x).length := by have := (hc.ext x).1; omega
                calc (b₂ x)[r]? = (b₁ x)[r]? := by simp [b₂, Board.drop, hdc.symm]
                  _ = (b x)[r]? := by simp [b₁, Board.drop, List.getElem?_append_left hlx]
                  _ = (b₀ x)[r]? := (hc.ext x).2 r hr
              · by_cases e2 : x = d
                · subst e2
                  refine ⟨by simp [b₂, b₁, length_drop_same, length_drop_ne _ _ e1]; have := (hc.ext x).1; omega, fun r hr => ?_⟩
                  have hlx : r < (b x).length := by have := (hc.ext x).1; omega
                  calc (b₂ x)[r]? = (b₁ x)[r]? := by simp only [b₂, Board.drop, ite_true]; exact List.getElem?_append_left (by dsimp only [b₁]; rw [length_drop_ne _ _ e1]; exact hlx)
                    _ = (b x)[r]? := by simp [b₁, Board.drop, e1]
                    _ = (b₀ x)[r]? := (hc.ext x).2 r hr
                · exact ⟨by simp [b₂, b₁, length_drop_ne _ _ e2, length_drop_ne _ _ e1]; exact (hc.ext x).1,
                    fun r hr => by simp [b₂, b₁, Board.drop, e2, e1]; exact (hc.ext x).2 r hr⟩
            ha := hd.1
            parity := fun x hx => by
              by_cases e1 : x = c
              · subst e1; simp only [b₂, b₁, length_drop_ne _ _ hdc.symm, length_drop_same, ite_eq_right hdc.symm]; dsimp only [H] at hc_eq ⊢; omega
              · by_cases e2 : x = d
                · subst e2; simp only [b₂, b₁, length_drop_same, length_drop_ne _ _ e1, ite_true]
                  have := hc.parity x hx; rw [ite_eq_right e1] at this; dsimp only [H] at hd_len ⊢; omega
                · simp only [b₂, b₁, length_drop_ne _ _ e2, length_drop_ne _ _ e1, ite_eq_right e2]
                  have := hc.parity x hx; rwa [ite_eq_right e1] at this
            cs_active := .inr (by dsimp only [b₂, H] at hcs_full ⊢; rw [length_drop_ne _ _ hd_ne_cs.symm]; exact hcs_full)
            cs_exact := fun r hr1 hr2 => by
              simp only [b₂, length_drop_ne _ _ hd_ne_cs.symm] at hr2
              by_cases ecs : cs = c
              · subst ecs
                simp only [b₁, length_drop_same] at hr2
                by_cases h1 : r < (b cs).length
                · exact ⟨fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 h1).1 hm')))),
                    fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 h1).2 hm'))))⟩
                · have hreq : r = (b cs).length := by omega
                  subst hreq
                  have hsz : cs < st.cols.size := by rw [hinv.size]; exact hcs
                  have hmc := hinv.colMode cs hsz
                  have h0par : (H - (b₀ cs).length) % 2 = 1 := by
                    obtain ⟨kT, hkT⟩ : ∃ kT, T = 2 * kT := ⟨T / 2, by omega⟩
                    cases hcx : st.cols[cs]'hsz with
                    | low r0 =>
                      simp only [hcx] at hodd_cs hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
                      have := hmc.1; have := hodd_cs.1; have := hodd_cs.2; dsimp only [H]; omega
                    | midOdd => simp only [hcx] at hmc; dsimp only [H]; omega
                    | midEvenShifted => simp only [hcx] at hmc; dsimp only [H]; omega
                    | top tt =>
                      simp only [hcx] at hodd_cs hmc; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hodd_cs
                      have := hmc.1; have := hodd_cs.1; have := hodd_cs.2; dsimp only [H]; omega
                    | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hodd_cs
                  have hle0 := (hc.ext cs).1
                  exact ⟨fun _ => has_drop.2 (.inl (has_drop.2 (.inr ⟨rfl, rfl, rfl⟩))),
                    fun hm' => absurd hm' (by omega)⟩
              · simp only [b₁, length_drop_ne _ _ ecs] at hr2
                exact ⟨fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 hr2).1 hm')))),
                  fun hm' => has_drop.2 (.inl (has_drop.2 (.inl ((hc.cs_exact r hr1 hr2).2 hm'))))⟩
            above_sup := fun x hx r hr1 hr2 hh => by
              by_cases e2 : x = d
              · subst e2
                rcases has_drop.1 hh with hh1 | ⟨heq, _, _⟩
                · have hh0 := (has_drop.1 hh1).resolve_right (fun k => hdc k.2.1)
                  exact has_drop.2 (.inl (has_drop.2 (.inl (hc.above_sup x hx r hr1 (has_lt hh0) hh0))))
                · exact absurd heq (player_ne_other p).symm
              · rcases has_drop.1 ((has_drop.1 hh).resolve_right (fun k => e2 k.2.1)) with hh0 | ⟨_, ex, hreq⟩
                · exact has_drop.2 (.inl (has_drop.2 (.inl (hc.above_sup x hx r hr1 (has_lt hh0) hh0))))
                · subst ex; exact has_drop.2 (.inl (has_drop.2 (.inl (by rw [hreq]; exact hc.top_is_p x hx (by omega) hleg.2))))
            top_is_p := fun x hx h1 h2 => by
              by_cases e1 : x = c
              · subst e1; simp [b₂, b₁, length_drop_ne _ _ hdc.symm, length_drop_same] at h2; omega
              · by_cases e2 : x = d
                · subst e2
                  exact has_drop.2 (.inr ⟨rfl, rfl, by simp [b₂, b₁, length_drop_same]⟩)
                · simp only [b₂, b₁, length_drop_ne _ _ e2, length_drop_ne _ _ e1] at h1 h2 ⊢
                  exact has_drop.2 (.inl (has_drop.2 (.inl (hc.top_is_p x hx h1 h2))))
          }
          exact ih _ (by dsimp only [H, b₁, b₂] at hemp1 hemp2 ⊢; omega) b₂ d rfl hinv2 hw2
      · cases hwin : win with
        | false => exact .inl ⟨rfl, fun d hd => hex ⟨d, hd⟩⟩
        | true =>
          rw [hwin, ite_eq_left rfl] at hwin_ok
          have hcs_len : H - 1 ≤ (b cs).length := by
            rcases hc.cs_active with rfl | hfc
            · omega
            · omega
          exact absurd (coWinOk_sound hK hm hinv hc hcs hTmod hcs_len hodd_cs hwin_ok) hnp

private theorem claimOdd4_sound {w K T m : Nat} {win : Bool} {p : Player} {b : Board}
    {st : BandState4} {cs : Nat}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hinv : BandInv4 w K T m p b st)
    (hnp : ¬b.Four w (K + 2 * m + T) p)
    (hco : checkClaimOdd4 w K T win st cs = true) :
    Holds w (K + 2 * m + T) win p b := by
  have hco' := hco
  unfold checkClaimOdd4 at hco'
  simp only [both_iff, beq_iff, Nat.blt_eq] at hco'
  obtain ⟨hTmod, hcs, hcols_ok, _⟩ := hco'
  change T % 2 = 0 at hTmod
  have hc0 : CascadeInv w K T m p b cs cs b := {
    fits := hinv.fits
    ext := fun _ => ⟨Nat.le_refl _, fun _ _ => rfl⟩
    ha := hcs
    parity := fun x hx => by
      have hxs : x < st.cols.size := by rw [hinv.size]; exact hx
      have hmx := hinv.colMode x hxs
      have hck := coColsOk_get w hcols_ok x hxs hx
      obtain ⟨kT, hkT⟩ : ∃ kT, T = 2 * kT := ⟨T / 2, by omega⟩
      by_cases ecs : x = cs
      · subst ecs; rw [ite_eq_left rfl] at hck ⊢
        cases hcx : st.cols[x]'hxs with
        | low r0 =>
          simp only [hcx] at hck hmx; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hck
          have := hmx.1; have := hck.1; have := hck.2; omega
        | midOdd => simp only [hcx] at hmx; have := hmx.1; have := hmx.2.1; have := hmx.2.2.1; omega
        | midEvenShifted => simp only [hcx] at hmx; have := hmx.1; have := hmx.2.1; have := hmx.2.2.1; omega
        | top tt =>
          simp only [hcx] at hck hmx; simp only [isOddBandCol, Bool.and_eq_true, beq_iff_eq] at hck
          have := hmx.1; have := hck.1; have := hck.2; omega
        | midLoose | midEven | midUsed => simp [hcx, isOddBandCol] at hck
      · rw [ite_eq_right ecs] at hck ⊢
        cases hcx : st.cols[x]'hxs with
        | low r0 =>
          simp only [hcx] at hck hmx; simp only [isEvenBandCol, Bool.and_eq_true, beq_iff_eq] at hck
          have := hmx.1; have := hck.1; have := hck.2; omega
        | midLoose => simp only [hcx] at hmx; have := hmx.1; omega
        | midEven => simp only [hcx] at hmx; have := hmx.1; have := hmx.2.1; have := hmx.2.2.1; omega
        | midUsed => simp only [hcx] at hmx; have := hmx.1; have := hmx.2.1; have := hmx.2.2.1; omega
        | top tt =>
          simp only [hcx] at hck hmx; simp only [isEvenBandCol, Bool.and_eq_true, beq_iff_eq] at hck
          have := hmx.1; have := hck.1; have := hck.2; omega
        | midOdd | midEvenShifted => simp [hcx, isEvenBandCol] at hck
    cs_active := .inl rfl
    cs_exact := fun r hr1 hr2 => by omega
    above_sup := fun _ _ r hr1 hr2 _ => by omega
    top_is_p := fun _ _ h1 _ => by omega
  }
  exact cascade_holds hK hm hinv hco _ b cs rfl hc0 hnp

/-! ## `band4_reply_sound` and `band4_table_sound` -/

/-- Post-opponent relaxed per-column invariant (`midLoose` does not require `loose1[c] = true` yet). -/
private def ColMode1 (K T m : Nat) (p : Player) (b : Board) (shifted loose : Nat)
    (cb : ColBand2) (c : Nat) : Prop :=
  match cb with
  | .low r => (b c).length = r ∧ r < K ∧ shifted.testBit c = false ∧ loose.testBit c = false
  | .midLoose =>
    (b c).length = K ∧ b.Has p.other c (K - 1) ∧ shifted.testBit c = false
  | .midEven =>
    K ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
    b.Has p c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
    shifted.testBit c = false ∧ loose.testBit c = false
  | .midEvenShifted =>
    K < (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 1 ∧
    b.Has p c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
    shifted.testBit c = true ∧ loose.testBit c = false
  | .midOdd =>
    K < (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 1 ∧
    b.Has p.other c (K - 1) ∧ b.Has p c ((b c).length - 1) ∧
    shifted.testBit c = false ∧ loose.testBit c = false
  | .midUsed =>
    K + 2 ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
    b.Has p c ((b c).length - 1) ∧
    ((b.Has p.other c (K - 1) ∧ loose.testBit c = true) ∨
     (shifted.testBit c = true ∧ loose.testBit c = false))
  | .top t => (b c).length = K + 2 * m + t ∧ t ≤ T

private theorem colMode1_of_bandInv2 {w K T m : Nat} {p : Player} {b : Board} {st : BandState4}
    (hinv : BandInv4 w K T m p b st) (c : Nat) (hc : c < st.cols.size) :
    ColMode1 K T m p b st.shifted st.loose st.cols[c] c := by
  have h := hinv.colMode c hc
  cases hcc : st.cols[c] <;> simp only [ColMode1, hcc] at h ⊢
  · exact h
  · exact ⟨h.1, h.2.1, h.2.2.2⟩
  · exact h
  · exact h
  · exact h
  · exact h
  · exact h

private theorem colMode1_drop_ne {K T m : Nat} {p q : Player} {b : Board}
    {shifted loose c d : Nat} {cb : ColBand2} (hne : c ≠ d)
    (h : ColMode1 K T m p b shifted loose cb c) :
    ColMode1 K T m p (b.drop q d) shifted loose cb c := by
  cases cb with
  | low r => simpa [ColMode1, length_drop_ne _ _ hne] using h
  | midLoose =>
    simp only [ColMode1] at h ⊢
    exact ⟨by rw [length_drop_ne _ _ hne]; exact h.1, has_drop.2 (.inl h.2.1), h.2.2⟩
  | midEven | midEvenShifted | midOdd =>
    simp only [ColMode1] at h ⊢
    rw [length_drop_ne _ _ hne]
    exact ⟨h.1, h.2.1, h.2.2.1, has_drop.2 (.inl h.2.2.2.1), has_drop.2 (.inl h.2.2.2.2.1), h.2.2.2.2.2⟩
  | midUsed =>
    simp only [ColMode1] at h ⊢
    rw [length_drop_ne _ _ hne]
    refine ⟨h.1, h.2.1, h.2.2.1, has_drop.2 (.inl h.2.2.2.1), ?_⟩
    rcases h.2.2.2.2 with ⟨hq, hl⟩ | hsh
    · exact .inl ⟨has_drop.2 (.inl hq), hl⟩
    · exact .inr hsh
  | top t => simpa [ColMode1, length_drop_ne _ _ hne] using h

private theorem colMode_of_colMode1_lift {K T m : Nat} {p q : Player} {b : Board}
    {shifted1 loose1 shifted2 loose2 c d : Nat} {cb : ColBand2}
    (hne : c ≠ d)
    (hsh : shifted2.testBit c = shifted1.testBit c)
    (hlo : loose2.testBit c = if cb = .midLoose then true else loose1.testBit c)
    (h : ColMode1 K T m p b shifted1 loose1 cb c) :
    (fun cb' => match cb' with
    | .low r => ((b.drop q d) c).length = r ∧ r < K ∧ shifted2.testBit c = false ∧ loose2.testBit c = false
    | .midLoose =>
      ((b.drop q d) c).length = K ∧ (b.drop q d).Has p.other c (K - 1) ∧ loose2.testBit c = true ∧ shifted2.testBit c = false
    | .midEven =>
      K ≤ ((b.drop q d) c).length ∧ ((b.drop q d) c).length < K + 2 * m ∧ (((b.drop q d) c).length - K) % 2 = 0 ∧
      (b.drop q d).Has p c (K - 1) ∧ (b.drop q d).Has p c (((b.drop q d) c).length - 1) ∧
      shifted2.testBit c = false ∧ loose2.testBit c = false
    | .midEvenShifted =>
      K < ((b.drop q d) c).length ∧ ((b.drop q d) c).length < K + 2 * m ∧ (((b.drop q d) c).length - K) % 2 = 1 ∧
      (b.drop q d).Has p c (K - 1) ∧ (b.drop q d).Has p c (((b.drop q d) c).length - 1) ∧
      shifted2.testBit c = true ∧ loose2.testBit c = false
    | .midOdd =>
      K < ((b.drop q d) c).length ∧ ((b.drop q d) c).length < K + 2 * m ∧ (((b.drop q d) c).length - K) % 2 = 1 ∧
      (b.drop q d).Has p.other c (K - 1) ∧ (b.drop q d).Has p c (((b.drop q d) c).length - 1) ∧
      shifted2.testBit c = false ∧ loose2.testBit c = false
    | .midUsed =>
      K + 2 ≤ ((b.drop q d) c).length ∧ ((b.drop q d) c).length < K + 2 * m ∧ (((b.drop q d) c).length - K) % 2 = 0 ∧
      (b.drop q d).Has p c (((b.drop q d) c).length - 1) ∧
      (((b.drop q d).Has p.other c (K - 1) ∧ loose2.testBit c = true) ∨
       (shifted2.testBit c = true ∧ loose2.testBit c = false))
    | .top t => ((b.drop q d) c).length = K + 2 * m + t ∧ t ≤ T) cb := by
  have h1 := colMode1_drop_ne (q := q) hne h
  cases cb with
  | low r =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = loose1.testBit c := by simpa using hlo
    rw [hsh, hlo']; exact h1
  | midLoose =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = true := by simpa using hlo
    rw [hsh, hlo']; exact ⟨h1.1, h1.2.1, rfl, h1.2.2⟩
  | midEven =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = loose1.testBit c := by simpa using hlo
    rw [hsh, hlo']; exact h1
  | midEvenShifted =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = loose1.testBit c := by simpa using hlo
    rw [hsh, hlo']; exact h1
  | midOdd =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = loose1.testBit c := by simpa using hlo
    rw [hsh, hlo']; exact h1
  | midUsed =>
    simp only [ColMode1] at h1
    have hlo' : loose2.testBit c = loose1.testBit c := by simpa using hlo
    rw [hsh, hlo']; exact h1
  | top t =>
    simp only [ColMode1] at h1
    exact h1

private theorem band4_reply_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable4}
    {b1 : Board} {mineLo oppLo mineTop oppTop shifted loose : Nat} {cols1 : Array ColBand2} {rep : BandReply2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hfits1 : Fits w (K + 2 * m + T) b1)
    (hnp1 : ¬b1.Four w (K + 2 * m + T) p)
    (hsize1 : cols1.size = w)
    (hmineLo1 : ∀ c r, r ≤ K + 4 → (mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b1.Has p c r))
    (hoppLo1 : ∀ c r, r ≤ K + 4 → (oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b1.Has p.other c r))
    (hmineTop1 : ∀ c r, r ≤ T + 3 →
      (mineTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b1.Has p c (K + 2 * m + (r - 3))))
    (hoppTop1 : ∀ c r, r ≤ T + 3 →
      (oppTop.testBit (bit (T + 3) c r) = true ↔ 3 ≤ r ∧ r < 3 + T ∧ b1.Has p.other c (K + 2 * m + (r - 3))))
    (hmode1 : ∀ c (hc : c < cols1.size), ColMode1 K T m p b1 shifted loose cols1[c] c)
    (hmid_above1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p.other c r →
      (r = K ∧ b1.Has p.other c (K - 1) ∧ loose.testBit c = true) ∨
      (∃ s, r = s + 1 ∧ b1.Has p c s))
    (hmid_even1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b1.Has p.other c r)
    (hmid_loose1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b1.Has p.other c r)
    (hmid_odd_K1 : ∀ c, b1.Has p.other c (K - 1) → loose.testBit c = false → ¬b1.Has p.other c K)
    (hmid_odd_even1 : ∀ c r, K ≤ r → r < K + 2 * m → b1.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b1.Has p.other c r)
    (hrep : checkReplyAfter4 w K T win tbl mineLo oppLo mineTop oppTop shifted loose cols1 rep = true)
    (hIH : ∀ b2 j st2, empties (K + 2 * m + T) b2 w < empties (K + 2 * m + T) b1 w →
      tbl.get? j = some st2 → BandInv4 w K T m p b2 st2 → ¬b2.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b2) :
    (win = false ∧ ∀ d, ¬b1.Legal w (K + 2 * m + T) d) ∨
      ∃ d, b1.Legal w (K + 2 * m + T) d ∧
        ((b1.drop p d).Four w (K + 2 * m + T) p ∨ Holds w (K + 2 * m + T) win p (b1.drop p d)) := by
  let allLoose := loose |. looseColsMask cols1 w
  have hallLoose_bit : ∀ x (hx : x < cols1.size),
      allLoose.testBit x = if cols1[x] = .midLoose then true else loose.testBit x := by
    intro x hx
    dsimp only [allLoose]
    rw [lor_eq, Nat.testBit_or]
    by_cases hml : cols1[x] = .midLoose
    · rw [ite_eq_left hml]
      have : (looseColsMask cols1 w).testBit x = true :=
        (testBit_looseColsMask w x).2 ⟨hx, hml⟩
      rw [this, Bool.or_true]
    · rw [ite_eq_right hml]
      have : (looseColsMask cols1 w).testBit x = false := by
        cases h : (looseColsMask cols1 w).testBit x
        · rfl
        · obtain ⟨_, hml'⟩ := (testBit_looseColsMask w x).1 h
          exact absurd hml' hml
      rw [this, Bool.or_false]
  -- Helper: `pSure` length preconditions from `hmode1`
  have hpsure_lo_mode : ∀ c (hc : c < cols1.size),
      (match cols1[c] with
        | .midOdd => K < (b1 c).length
        | .midUsed => K + 2 ≤ (b1 c).length
        | .top _ => K + 2 * m ≤ (b1 c).length
        | _ => True) := fun c hc => by
    have hm' := hmode1 c hc
    cases hcc : cols1[c] <;> simp only [ColMode1, hcc] at hm' ⊢ <;> try trivial
    · exact hm'.1
    · exact hm'.1
    · omega
  have hpsure_top_mode : ∀ c (hc : c < cols1.size),
      (match cols1[c] with | .top _ => K + 2 * m ≤ (b1 c).length | _ => True) := fun c hc => by
    have hm' := hmode1 c hc
    cases hcc : cols1[c] <;> simp only [ColMode1, hcc] at hm' ⊢ <;> try trivial
    omega
  -- Helper: lift the 5 mid-band invariants across `b1.drop p d` into `(shifted', loose')`
  -- whenever `shifted' ≥ shifted`, `loose'` agrees with `allLoose` except possibly clearing `d` when `(b1 d).length = K`!
  have hlift_mid : ∀ d (hleg : b1.Legal w (K + 2 * m + T) d) (shifted' loose' : Nat),
      (∀ x, shifted'.testBit x = false → shifted.testBit x = false) →
      (∀ x, x ≠ d → loose'.testBit x = allLoose.testBit x) →
      (loose'.testBit d = false → loose.testBit d = false ∨ (b1 d).length = K) →
      (loose'.testBit d = true → loose.testBit d = true ∨ (b1 d).length = K) →
      ((b1 d).length = K - 1 → ¬∃ y, K ≤ y ∧ y < K + 2 * m ∧ b1.Has p.other d y) →
      (∀ c r, K ≤ r → r < K + 2 * m → (b1.drop p d).Has p.other c r →
        (r = K ∧ (b1.drop p d).Has p.other c (K - 1) ∧ loose'.testBit c = true) ∨
        (∃ s, r = s + 1 ∧ (b1.drop p d).Has p c s)) ∧
      (∀ c r, K ≤ r → r < K + 2 * m → (b1.drop p d).Has p c (K - 1) →
        shifted'.testBit c = false → (r - K) % 2 = 1 → ¬(b1.drop p d).Has p.other c r) ∧
      (∀ c r, K ≤ r → r < K + 2 * m → (b1.drop p d).Has p.other c (K - 1) →
        loose'.testBit c = true → (r - K) % 2 = 1 → ¬(b1.drop p d).Has p.other c r) ∧
      (∀ c, (b1.drop p d).Has p.other c (K - 1) → loose'.testBit c = false → ¬(b1.drop p d).Has p.other c K) ∧
      (∀ c r, K ≤ r → r < K + 2 * m → (b1.drop p d).Has p.other c (K - 1) →
        loose'.testBit c = false → shifted'.testBit c = false → (r - K) % 2 = 0 →
        ¬(b1.drop p d).Has p.other c r) := by
    intro d hleg shifted' loose' hsh_mono hlo_ne hlo_d_false hlo_d_true _
    have hother : ∀ c r, (b1.drop p d).Has p.other c r → b1.Has p.other c r := fun c r h =>
      (has_drop.1 h).resolve_right (fun k => player_other_ne p k.1)
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro c r hr1 hr2 hh
      have hh1 := hother c r hh
      rcases hmid_above1 c r hr1 hr2 hh1 with ⟨hK0, hqK, hlo1⟩ | ⟨s, hs, hps⟩
      · left; refine ⟨hK0, has_drop.2 (.inl hqK), ?_⟩
        by_cases e : c = d
        · subst e
          cases hld : loose'.testBit c with
          | true => rfl
          | false =>
            rcases hlo_d_false hld with h0 | hlenK
            · rw [hlo1] at h0; cases h0
            · have := has_lt hh1; omega
        · rw [hlo_ne c e]; dsimp only [allLoose]; rw [lor_eq, Nat.testBit_or, hlo1]; rfl
      · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
    · intro c r hr1 hr2 hpk hsh' hmod hh
      have hh1 := hother c r hh
      rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
      · exact hmid_even1 c r hr1 hr2 hpk1 (hsh_mono c hsh') hmod hh1
      · have := has_lt hh1; omega
    · intro c r hr1 hr2 hqk hlo' hmod hh
      have hh1 := hother c r hh
      have hqk1 := hother c (K - 1) hqk
      by_cases e : c = d
      · subst e
        rcases hlo_d_true hlo' with h1 | hlenK
        · exact hmid_loose1 c r hr1 hr2 hqk1 h1 hmod hh1
        · have := has_lt hh1; omega
      · rw [hlo_ne c e] at hlo'
        dsimp only [allLoose] at hlo'
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at hlo'
        rcases hlo' with h1 | h2
        · exact hmid_loose1 c r hr1 hr2 hqk1 h1 hmod hh1
        · obtain ⟨hc_sz, hml⟩ := (testBit_looseColsMask w c).1 h2
          have hmc := hmode1 c hc_sz; simp only [ColMode1, hml] at hmc
          have := has_lt hh1; omega
    · intro c hqk hlo' hh
      have hh1 := hother c K hh
      have hqk1 := hother c (K - 1) hqk
      by_cases e : c = d
      · subst e
        rcases hlo_d_false hlo' with h0 | hlenK
        · exact hmid_odd_K1 c hqk1 h0 hh1
        · have := has_lt hh1; omega
      · rw [hlo_ne c e] at hlo'
        have hlo1 : loose.testBit c = false := by
          cases hl : loose.testBit c with
          | false => rfl
          | true =>
            have : allLoose.testBit c = true := by dsimp only [allLoose]; rw [lor_eq, Nat.testBit_or, hl]; rfl
            rw [hlo'] at this; cases this
        exact hmid_odd_K1 c hqk1 hlo1 hh1
    · intro c r hr1 hr2 hqk hlo' hsh' hmod hh
      have hh1 := hother c r hh
      have hqk1 := hother c (K - 1) hqk
      by_cases e : c = d
      · subst e
        rcases hlo_d_false hlo' with h0 | hlenK
        · exact hmid_odd_even1 c r hr1 hr2 hqk1 h0 (hsh_mono c hsh') hmod hh1
        · have := has_lt hh1; omega
      · rw [hlo_ne c e] at hlo'
        have hlo1 : loose.testBit c = false := by
          cases hl : loose.testBit c with
          | false => rfl
          | true =>
            have : allLoose.testBit c = true := by dsimp only [allLoose]; rw [lor_eq, Nat.testBit_or, hl]; rfl
            rw [hlo'] at this; cases this
        exact hmid_odd_even1 c r hr1 hr2 hqk1 hlo1 (hsh_mono c hsh') hmod hh1
  cases rep with
  | winPSure =>
    simp only [checkReplyAfter4] at hrep
    exact absurd (checkPSureWin2_sound hK hm hfits1 hmineLo1 hoppLo1 hmineTop1
      hpsure_lo_mode hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hrep) hnp1
  | winLow d =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | low r =>
        simp only [hcd, ColMode1] at hrep hmd
        split at hrep
        · next hrK =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, .inl ?_⟩
          refine four_of_lo_subset (hfits1.drop hleg) (fun c y hy hbit => ?_) hrep
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
            bit_inj (by omega) hy] at hbit
          rcases hbit with hps | ⟨rfl, rfl⟩
          · obtain ⟨hylt, hhas⟩ := pSureLo2_subset hK hm hmineLo1 hoppLo1 hpsure_lo_mode
              hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 w c y hy hps
            exact ⟨hylt, has_drop.2 (.inl hhas)⟩
          · exact ⟨by omega, has_drop.2 (.inr ⟨rfl, rfl, hmd.1.symm⟩)⟩
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | winTop d =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | top t =>
        simp only [hcd, ColMode1] at hrep hmd
        split at hrep
        · next htT =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, .inl ?_⟩
          refine four_of_top_subset (hfits1.drop hleg) (fun c y hy hbit => ?_) hrep
          rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
            bit_inj (by omega) hy] at hbit
          rcases hbit with hps | ⟨rfl, rfl⟩
          · obtain ⟨hylt, hhas⟩ := pSureTop2_subset hK hm hmineLo1 hoppLo1 hmineTop1 hpsure_top_mode
              hmid_even1 hmid_loose1 hmid_odd_even1 w c y hy hps
            exact ⟨hylt, has_drop.2 (.inl hhas)⟩
          · exact ⟨by omega, has_drop.2 (.inr ⟨rfl, rfl, by omega⟩)⟩
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | winMidLoose d =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midLoose =>
        simp only [hcd, ColMode1] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, .inl ?_⟩
        refine four_of_lo_subset (hfits1.drop hleg) (fun c y hy hbit => ?_) hrep
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq,
          bit_inj (by omega) hy] at hbit
        rcases hbit with hps | ⟨rfl, rfl⟩
        · obtain ⟨hylt, hhas⟩ := pSureLo2_subset hK hm hmineLo1 hoppLo1 hpsure_lo_mode
            hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 w c y hy hps
          exact ⟨hylt, has_drop.2 (.inl hhas)⟩
        · exact ⟨by omega, has_drop.2 (.inr ⟨rfl, rfl, hmd.1.symm⟩)⟩
      | _ => simp [hcd] at hrep
    · simp at hrep
  | winMidEven d =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midEven =>
        simp only [hcd, ColMode1] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, .inl ?_⟩
        refine four_of_mid_row (r := (b1 d).length) (hfits1.drop hleg) (fun c hbit => ?_) hrep
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hbit
        rcases hbit with hps | rfl
        · exact has_drop.2 (.inl (pSureEvenCols2_subset hK hmd.1 hmd.2.1 hmd.2.2.1 hoppLo1
            hpsure_top_mode hmid_odd_even1 w c hps))
        · exact has_drop.2 (.inr ⟨rfl, rfl, rfl⟩)
      | _ => simp [hcd] at hrep
    · simp at hrep
  | winMidOdd d =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midOdd =>
        simp only [hcd, ColMode1] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, .inl ?_⟩
        refine four_of_mid_row (r := (b1 d).length) (hfits1.drop hleg) (fun c hbit => ?_) hrep
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hbit
        rcases hbit with hps | rfl
        · exact has_drop.2 (.inl (pSureOddCols2_subset hK (by omega) hmd.2.1 hmd.2.2.1 hmineLo1 hoppLo1
            hpsure_top_mode hmid_even1 hmid_loose1 w c hps))
        · exact has_drop.2 (.inr ⟨rfl, rfl, rfl⟩)
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playLow d j =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | low r =>
        simp only [hcd, ColMode1] at hrep hmd
        split at hrep
        · next hrK =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, ?_⟩
          by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
          · exact .inl hwin4
          · right
            have hemp := empties_drop (p := p) hleg
            obtain ⟨hma, hme, hml, hmok, hmoe⟩ := hlift_mid d hleg shifted allLoose
              (fun _ h => h) (fun _ _ => rfl)
              (fun h => .inl (by
                cases hl : loose.testBit d with
                | false => rfl
                | true =>
                  have : allLoose.testBit d = true := by dsimp only [allLoose]; rw [lor_eq, Nat.testBit_or, hl]; rfl
                  rw [h] at this; cases this))
              (fun h => .inl (by rw [hallLoose_bit d hd, hcd] at h; exact h))
              (fun _ ⟨_, _, _, hh⟩ => by have := has_lt hh; omega)
            refine band2_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_,
              hma, hme, hml, hmok, hmoe⟩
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
            · intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
            · intro x y hy
              rw [hmineTop1 x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
              · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩; exact ⟨h1, h2, h3⟩; omega
            · intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
            · intro x hx
              have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = d
              · subst ex
                rw [Array.getElem_set_self]
                have hlo_d : allLoose.testBit x = false := by rw [hallLoose_bit x hd, hcd]; exact hmd.2.2.2
                by_cases hr1 : r + 1 < K
                · rw [ite_eq_left hr1, length_drop_same, hmd.1]
                  exact ⟨rfl, hr1, hmd.2.2.1, hlo_d⟩
                · rw [ite_eq_right hr1, length_drop_same, hmd.1]
                  refine ⟨by omega, by omega, by omega,
                    has_drop.2 (.inr ⟨rfl, rfl, by omega⟩),
                    has_drop.2 (.inr ⟨rfl, rfl, by omega⟩),
                    hmd.2.2.1, hlo_d⟩
              · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
                exact colMode_of_colMode1_lift (q := p) ex rfl (hallLoose_bit x hx1) (hmode1 x hx1)
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playTop d j =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | top t =>
        simp only [hcd, ColMode1] at hrep hmd
        split at hrep
        · next htT =>
          have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
          right
          refine ⟨d, hleg, ?_⟩
          by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
          · exact .inl hwin4
          · right
            have hemp := empties_drop (p := p) hleg
            obtain ⟨hma, hme, hml, hmok, hmoe⟩ := hlift_mid d hleg shifted allLoose
              (fun _ h => h) (fun _ _ => rfl)
              (fun h => .inl (by
                cases hl : loose.testBit d with
                | false => rfl
                | true =>
                  have : allLoose.testBit d = true := by dsimp only [allLoose]; rw [lor_eq, Nat.testBit_or, hl]; rfl
                  rw [h] at this; cases this))
              (fun h => .inl (by rw [hallLoose_bit d hd, hcd] at h; exact h))
              (fun hlen => by omega)
            refine band2_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_,
              hma, hme, hml, hmok, hmoe⟩
            · intro x y hy
              rw [hmineLo1 x y hy, has_drop]
              constructor
              · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
              · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩; exact ⟨h1, h2⟩; omega
            · intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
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
            · intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
            · intro x hx
              have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = d
              · subst ex
                rw [Array.getElem_set_self, length_drop_same, hmd.1]
                exact ⟨by omega, by omega⟩
              · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
                exact colMode_of_colMode1_lift (q := p) ex rfl (hallLoose_bit x hx1) (hmode1 x hx1)
        · simp at hrep
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playMidLoose d j =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midLoose =>
        simp only [hcd, ColMode1] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, ?_⟩
        by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
        · exact .inl hwin4
        · right
          have hemp := empties_drop (p := p) hleg
          let loose' := clearBit allLoose d
          have hlo'_ne : ∀ x, x ≠ d → loose'.testBit x = allLoose.testBit x := fun x hne => by
            simp only [loose', testBit_clearBit, hne, ↓reduceIte]
          have hlo'_d : loose'.testBit d = false := by simp [loose', testBit_clearBit]
          obtain ⟨hma, hme, hml, hmok, hmoe⟩ := hlift_mid d hleg shifted loose'
            (fun _ h => h) hlo'_ne (fun _ => .inr hmd.1) (fun h => by rw [hlo'_d] at h; cases h)
            (fun hlen => by omega)
          refine band2_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
            hIH b' j' st' (by omega) hget' hinv' hnp')
          refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_,
            hma, hme, hml, hmok, hmoe⟩
          · intro x y hy
            rw [hmineLo1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩; exact ⟨h1, h2⟩; omega
          · intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
          · intro x y hy
            rw [hmineTop1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
            · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩; exact ⟨h1, h2, h3⟩; omega
          · intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
          · intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same, hmd.1]
              refine ⟨by omega, by omega, by omega, has_drop.2 (.inl hmd.2.1),
                has_drop.2 (.inr ⟨rfl, rfl, by omega⟩), hmd.2.2, hlo'_d⟩
            · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
              exact colMode_of_colMode1_lift (q := p) ex rfl (by rw [hlo'_ne x ex]; exact hallLoose_bit x hx1) (hmode1 x hx1)
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playMidEven d j =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midEven =>
        simp only [hcd, ColMode1] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, ?_⟩
        by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
        · exact .inl hwin4
        · right
          have hemp := empties_drop (p := p) hleg
          let shifted' := shifted |. 2 ^ d
          have hsh'_mono : ∀ x, shifted'.testBit x = false → shifted.testBit x = false := fun x h => by
            cases hs : shifted.testBit x with
            | false => rfl
            | true =>
              have : shifted'.testBit x = true := by dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, hs]; rfl
              rw [h] at this; cases this
          have hsh'_ne : ∀ x, x ≠ d → shifted'.testBit x = shifted.testBit x := fun x hne => by
            dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, Nat.testBit_two_pow,
              decide_eq_false (Ne.symm hne), Bool.or_false]
          have hsh'_d : shifted'.testBit d = true := by
            dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, Nat.testBit_two_pow, decide_eq_true rfl, Bool.or_true]
          have hlo_d : allLoose.testBit d = false := by rw [hallLoose_bit d hd, hcd]; exact hmd.2.2.2.2.2.2
          obtain ⟨hma, hme, hml, hmok, hmoe⟩ := hlift_mid d hleg shifted' allLoose
            hsh'_mono (fun _ _ => rfl)
            (fun _ => .inl hmd.2.2.2.2.2.2) (fun h => by rw [hlo_d] at h; cases h) (fun hlen => by omega)
          refine band2_step_ih hrep ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
            hIH b' j' st' (by omega) hget' hinv' hnp')
          refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1], ?_, ?_, ?_, ?_, ?_,
            hma, hme, hml, hmok, hmoe⟩
          · intro x y hy
            rw [hmineLo1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h1, .inl h2⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩; exact ⟨h1, h2⟩; omega
          · intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
          · intro x y hy
            rw [hmineTop1 x y hy, has_drop]
            constructor
            · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h2, .inl h3⟩
            · rintro ⟨h1, h2, h3 | ⟨_, rfl, h4⟩⟩; exact ⟨h1, h2, h3⟩; omega
          · intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
          · intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              refine ⟨by omega, by omega, by omega, has_drop.2 (.inl hmd.2.2.2.1),
                has_drop.2 (.inr ⟨rfl, rfl, by omega⟩), hsh'_d, hlo_d⟩
            · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
              exact colMode_of_colMode1_lift (q := p) ex (hsh'_ne x ex) (hallLoose_bit x hx1) (hmode1 x hx1)
      | _ => simp [hcd] at hrep
    · simp at hrep
  | playMidOdd d jStay jExit =>
    simp only [checkReplyAfter4] at hrep
    split at hrep
    · next hd =>
      have hmd := hmode1 d hd
      cases hcd : cols1[d] with
      | midOdd | midEvenShifted =>
        simp only [hcd, ColMode1, both_iff] at hrep hmd
        have hleg : b1.Legal w (K + 2 * m + T) d := ⟨by omega, by omega⟩
        right
        refine ⟨d, hleg, ?_⟩
        by_cases hwin4 : (b1.drop p d).Four w (K + 2 * m + T) p
        · exact .inl hwin4
        · right
          have hemp := empties_drop (p := p) hleg
          let shifted' := shifted |. 2 ^ d
          have hsh'_mono : ∀ x, shifted'.testBit x = false → shifted.testBit x = false := fun x h => by
            cases hs : shifted.testBit x with
            | false => rfl
            | true =>
              have : shifted'.testBit x = true := by dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, hs]; rfl
              rw [h] at this; cases this
          have hsh'_ne : ∀ x, x ≠ d → shifted'.testBit x = shifted.testBit x := fun x hne => by
            dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, Nat.testBit_two_pow,
              decide_eq_false (Ne.symm hne), Bool.or_false]
          have hsh'_d : shifted'.testBit d = true := by
            dsimp only [shifted']; rw [lor_eq, Nat.testBit_or, Nat.testBit_two_pow, decide_eq_true rfl, Bool.or_true]
          have hlo_d : allLoose.testBit d = false := by rw [hallLoose_bit d hd, hcd]; exact hmd.2.2.2.2.2.2
          obtain ⟨hma, hme, hml, hmok, hmoe⟩ := hlift_mid d hleg shifted' allLoose
            hsh'_mono (fun _ _ => rfl)
            (fun _ => .inl hmd.2.2.2.2.2.2) (fun h => by rw [hlo_d] at h; cases h) (fun hlen => by omega)
          have hmineLo2 : ∀ x y, y ≤ K + 4 → (mineLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b1.drop p d).Has p x y) := by
            intro x y hy; rw [hmineLo1 x y hy, has_drop]
            exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; omega⟩
          have hoppLo2 : ∀ x y, y ≤ K + 4 → (oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b1.drop p d).Has p.other x y) := by
            intro x y hy; rw [hoppLo1 x y hy, has_drop]; simp [player_other_ne p]
          have hmineTop2 : ∀ x y, y ≤ T + 3 →
              (mineTop.testBit (bit (T + 3) x y) = true ↔ 3 ≤ y ∧ y < 3 + T ∧ (b1.drop p d).Has p x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hmineTop1 x y hy, has_drop]
            exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; omega⟩
          have hoppTop2 : ∀ x y, y ≤ T + 3 →
              (oppTop.testBit (bit (T + 3) x y) = true ↔ 3 ≤ y ∧ y < 3 + T ∧ (b1.drop p d).Has p.other x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hoppTop1 x y hy, has_drop]; simp [player_other_ne p]
          by_cases hstay : (b1 d).length + 1 < K + 2 * m
          · refine band2_step_ih hrep.1 ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1],
              hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_, hma, hme, hml, hmok, hmoe⟩
            intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              exact ⟨by omega, hstay, by omega, has_drop.2 (.inr ⟨rfl, rfl, by omega⟩), .inr ⟨hsh'_d, hlo_d⟩⟩
            · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
              exact colMode_of_colMode1_lift (q := p) ex (hsh'_ne x ex) (hallLoose_bit x hx1) (hmode1 x hx1)
          · refine band2_step_ih hrep.2 ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
              hIH b' j' st' (by omega) hget' hinv' hnp')
            refine ⟨hfits1.drop hleg, by rw [Array.size_set, hsize1],
              hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_, hma, hme, hml, hmok, hmoe⟩
            intro x hx
            have hx1 : x < cols1.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = d
            · subst ex
              rw [Array.getElem_set_self, length_drop_same]
              exact ⟨by omega, Nat.zero_le _⟩
            · rw [Array.getElem_set_ne _ hx1 (Ne.symm ex)]
              exact colMode_of_colMode1_lift (q := p) ex (hsh'_ne x ex) (hallLoose_bit x hx1) (hmode1 x hx1)
      | _ => simp [hcd] at hrep
    · simp at hrep
  | drawEnd =>
    simp only [checkReplyAfter4] at hrep
    rw [both_iff, Bool.not_eq_true'] at hrep
    left
    refine ⟨hrep.1, fun d hd => ?_⟩
    have hd1 : d < cols1.size := by have := hd.1; omega
    have hall : cols1[d] = .top T := by
      have haux : ∀ n, allTopFull2Aux T cols1 n = true → ∀ c (hc : c < cols1.size), c < n → cols1[c] = .top T := by
        intro n
        induction n with
        | zero => intro _ _ _ hlt; omega
        | succ n ih =>
          intro h c hc hlt
          unfold allTopFull2Aux at h
          split at h
          · rw [both_iff] at h
            by_cases e : c = n
            · subst e; exact beq_iff_eq.1 h.1
            · exact ih h.2 c hc (by omega)
          · cases h
      exact haux cols1.size hrep.2 d hd1 hd1
    have hmd := hmode1 d hd1
    simp only [ColMode1, hall] at hmd
    have := hd.2; omega
  | enterMidOdd _ | midLooseStep _ | midEvenStep _ => simp [checkReplyAfter4] at hrep


theorem band4_table_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable4}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (htbl : checkBandTable4 w K T win tbl = true) :
    ∀ n b (i : Nat) st, empties (K + 2 * m + T) b w = n →
      tbl.get? i = some st → BandInv4 w K T m p b st → ¬b.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b i st hn hget hinv hnp
    have hchk : checkBandState4 w K T win tbl st = true :=
      checkBandTree4_lookup tbl.depth tbl.tree i st htbl hget
    simp only [checkBandState4, both_iff, beq_iff] at hchk
    obtain ⟨hsize, hql, hqt, hleaf⟩ := hchk
    cases hlf : st.leaf with
    | pSureWin =>
      simp only [hlf] at hleaf
      let st3 : BandState3 := st.toV3 .pSureWin
      let tbl1 : BandTable3 := { depth := 0, tree := .leaf st3 }
      have ht1 : checkBandTable3 w K T win tbl1 = true := by
        simp only [checkBandTable3, checkBandTree3, checkBandState3, tbl1, st3, BandState4.toV3,
          both_iff, beq_iff]
        exact ⟨hsize, hql, hqt, hleaf⟩
      exact band3_table_sound hK hm ht1 _ b 0 st3 rfl rfl (hinv.toV3 .pSureWin) hnp
    | topQuietAll =>
      simp only [hlf] at hleaf
      let st3 : BandState3 := st.toV3 .topQuietAll
      let tbl1 : BandTable3 := { depth := 0, tree := .leaf st3 }
      have ht1 : checkBandTable3 w K T win tbl1 = true := by
        simp only [checkBandTable3, checkBandTree3, checkBandState3, tbl1, st3, BandState4.toV3,
          both_iff, beq_iff]
        exact ⟨hsize, hql, hqt, both_iff.1 hleaf⟩
      exact band3_table_sound hK hm ht1 _ b 0 st3 rfl rfl (hinv.toV3 .topQuietAll) hnp
    | baseInverse pairs =>
      simp only [hlf] at hleaf
      let st3 : BandState3 := st.toV3 (.baseInverse pairs)
      let tbl1 : BandTable3 := { depth := 0, tree := .leaf st3 }
      have ht1 : checkBandTable3 w K T win tbl1 = true := by
        simp only [checkBandTable3, checkBandTree3, checkBandState3, tbl1, st3, BandState4.toV3,
          both_iff, beq_iff]
        exact ⟨hsize, hql, hqt, both_iff.1 hleaf⟩
      exact band3_table_sound hK hm ht1 _ b 0 st3 rfl rfl (hinv.toV3 (.baseInverse pairs)) hnp
    | aftereven pairs stops aeLines =>
      simp only [hlf] at hleaf
      let st3 : BandState3 := st.toV3 (.aftereven pairs stops aeLines)
      let tbl1 : BandTable3 := { depth := 0, tree := .leaf st3 }
      have ht1 : checkBandTable3 w K T win tbl1 = true := by
        simp only [checkBandTable3, checkBandTree3, checkBandState3, tbl1, st3, BandState4.toV3,
          both_iff, beq_iff]
        exact ⟨hsize, hql, hqt, hleaf⟩
      exact band3_table_sound hK hm ht1 _ b 0 st3 rfl rfl (hinv.toV3 (.aftereven pairs stops aeLines)) hnp
    | claimOdd cs =>
      simp only [hlf] at hleaf
      exact claimOdd4_sound hK hm hinv hnp hleaf
    | branch =>
      simp only [hlf, both_iff] at hleaf
      obtain ⟨hplay, hcols_ok⟩ := hleaf
      refine Holds.step (fun hwin => ?_) (fun c hleg => ?_)
      · rw [hwin, pick] at hplay
        dsimp only at hplay
        have haux : ∀ k, hasPlayable2Aux T st.cols k = true → ∃ c, ∃ hc : c < st.cols.size, (st.cols[c] != .top T) = true := by
          intro k
          induction k with
          | zero => intro h; cases h
          | succ k ih =>
            intro h
            unfold hasPlayable2Aux at h
            split at h
            · next hk =>
              rw [Bool.or_eq_true] at h
              rcases h with h1 | h2
              · exact ⟨k, hk, h1⟩
              · exact ih h2
            · cases h
        obtain ⟨c, hc, hne⟩ := haux st.cols.size hplay
        have hmc := hinv.colMode c hc
        refine ⟨c, by omega, ?_⟩
        cases hcc : st.cols[c] with
        | low r => simp [hcc] at hmc; omega
        | midLoose => simp [hcc] at hmc; omega
        | midEven => simp [hcc] at hmc; omega
        | midEvenShifted => simp [hcc] at hmc; omega
        | midOdd => simp [hcc] at hmc; omega
        | midUsed => simp [hcc] at hmc; omega
        | top t =>
          simp only [hcc, bne_iff_ne, ne_eq] at hmc hne
          have : t ≠ T := fun e => hne (by subst e; rfl)
          omega
      · have hc_sz : c < st.cols.size := by have := hleg.1; omega
        have hcm := checkAllCols4_get w hcols_ok c hleg.1
        unfold checkColMove4 at hcm
        rw [dite_eq_left hc_sz] at hcm
        have hmc := hinv.colMode c hc_sz
        have hfits1 := hinv.fits.drop (p := p.other) hleg
        have hnp1 : ¬(b.drop p.other c).Four w (K + 2 * m + T) p :=
          not_four_drop (player_ne_other p) hnp
        have hemp1 := empties_drop (p := p.other) hleg
        have hmineLo1 : ∀ x y, y ≤ K + 4 →
            (st.mineLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p x y) := fun x y hy => by
          rw [hinv.mineLo x y hy, has_drop]; simp [player_ne_other p]
        have hmineTop1 : ∀ x y, y ≤ T + 3 →
            (st.mineTop.testBit (bit (T + 3) x y) = true ↔
              3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p x (K + 2 * m + (y - 3))) := fun x y hy => by
          rw [hinv.mineTop x y hy, has_drop]; simp [player_ne_other p]
        -- Helper for immediate same-column defender reply (`p` drops at `c` right after `p.other` dropped at `c`)
        have hsame_col_inv : ∀ (hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c),
            (K ≤ (b c).length → (b c).length + 1 < K + 2 * m →
              (∀ x y, y ≤ K + 4 → (st.mineLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ ((b.drop p.other c).drop p c).Has p x y)) ∧
              (∀ x y, y ≤ T + 3 → (st.mineTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p x (K + 2 * m + (y - 3))))) := fun hleg2 hgeK hltTop => by
          constructor
          · intro x y hy; rw [hmineLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]
            exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; rw [length_drop_same] at h3; omega⟩
          · intro x y hy; rw [hmineTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]
            refine ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => ?_⟩
            rcases h3 with h3 | ⟨_, rfl, h4⟩
            · exact ⟨h1, h2, h3⟩
            · rw [length_drop_same] at h4; omega
        cases hcc : st.cols[c] with
        | top t =>
          simp only [hcc] at hcm hmc
          have htT : t < T := by have := hleg.2; omega
          rw [ite_eq_left htT] at hcm
          cases hlu : lookupReply2 c st.replies with
          | none => simp [hlu] at hcm
          | some rep =>
            simp only [hlu, both_iff] at hcm
            have hoppLo1 : ∀ x y, y ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
              intro x y hy; rw [hinv.oppLo x y hy, has_drop]
              exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; omega⟩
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
            have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                (y = K ∧ (b.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
                (∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s) := by
              intro x y hy1 hy2 hh
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · rcases hinv.mid_above x y hy1 hy2 hh' with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
              · omega
            have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hpk hsh hmod hh
              have hpk' := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_even x y hy1 hy2 hpk' hsh hmod hh'
              · omega
            have hmid_loose1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                st.loose.testBit x = true → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hqk hlo hmod hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_loose x y hy1 hy2 hqk' hlo hmod hh'
              · omega
            have hmid_odd_K1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → st.loose.testBit x = false → ¬(b.drop p.other c).Has p.other x K := by
              intro x hqk hlo hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_K x hqk' hlo hh'
              · omega
            have hmid_odd_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
                ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hqk hlo hsh hmod hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_even x y hy1 hy2 hqk' hlo hsh hmod hh'
              · omega
            refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
              (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
              hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hql hcm.1, ?_⟩
            refine band4_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
              hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1
              hcm.2 (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
            intro x hx
            have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
            by_cases ex : x = c
            · subst ex; rw [Array.getElem_set_self]; simp only [ColMode1, length_drop_same, hmc.1]; exact ⟨by omega, by omega⟩
            · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
              exact colMode1_drop_ne ex (colMode1_of_bandInv2 hinv x hx0)
        | low r =>
          simp only [hcc] at hcm hmc
          have hoppLo1 : ∀ x y, y ≤ K + 4 →
              ((st.oppLo ||| 2 ^ bit (K + 4) c r).testBit (bit (K + 4) x y) = true ↔
                y < K ∧ (b.drop p.other c).Has p.other x y) := by
            intro x y hy
            rw [Nat.testBit_or, Bool.or_eq_true, hinv.oppLo x y hy, Nat.testBit_two_pow,
              decide_eq_true_eq, bit_inj (by omega) hy, has_drop]
            constructor
            · rintro (⟨h1, h2⟩ | ⟨rfl, rfl⟩)
              · exact ⟨h1, .inl h2⟩
              · exact ⟨hmc.2.1, .inr ⟨rfl, rfl, hmc.1.symm⟩⟩
            · rintro ⟨h1, h2 | ⟨_, rfl, h3⟩⟩
              · exact .inl ⟨h1, h2⟩
              · exact .inr ⟨rfl, by omega⟩
          have hoppTop1 : ∀ x y, y ≤ T + 3 →
              (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
            intro x y hy; rw [hinv.oppTop x y hy, has_drop]
            exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; omega⟩
          have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
              (y = K ∧ (b.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
              (∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s) := by
            intro x y hy1 hy2 hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · rcases hinv.mid_above x y hy1 hy2 hh' with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
              · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
              · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
            · omega
          have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
              st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
            intro x y hy1 hy2 hpk hsh hmod hh
            have hpk' := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · exact hinv.mid_even x y hy1 hy2 hpk' hsh hmod hh'
            · omega
          have hmid_loose1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
              st.loose.testBit x = true → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
            intro x y hy1 hy2 hqk hlo hmod hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · rcases has_drop.1 hqk with hqk' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_loose x y hy1 hy2 hqk' hlo hmod hh'
              · have := has_lt hh'; omega
            · omega
          have hmid_odd_K1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → st.loose.testBit x = false → ¬(b.drop p.other c).Has p.other x K := by
            intro x hqk hlo hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · rcases has_drop.1 hqk with hqk' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_K x hqk' hlo hh'
              · have := has_lt hh'; omega
            · omega
          have hmid_odd_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
              st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
              ¬(b.drop p.other c).Has p.other x y := by
            intro x y hy1 hy2 hqk hlo hsh hmod hh
            rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
            · rcases has_drop.1 hqk with hqk' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_even x y hy1 hy2 hqk' hlo hsh hmod hh'
              · have := has_lt hh'; omega
            · omega
          by_cases hr1 : r + 1 < K
          · rw [ite_eq_left hr1] at hcm
            cases hlu : lookupReply2 c st.replies with
            | none => simp [hlu] at hcm
            | some rep =>
              simp only [hlu, both_iff] at hcm
              refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
                (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hcm.1 hcm.2.1, ?_⟩
              refine band4_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
                hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1
                hcm.2.2 (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
              intro x hx
              have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = c
              · subst ex; rw [Array.getElem_set_self]
                simp only [ColMode1]
                exact ⟨by rw [length_drop_same, hmc.1], hr1, hmc.2.2.1, hmc.2.2.2⟩
              · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                exact colMode1_drop_ne ex (colMode1_of_bandInv2 hinv x hx0)
          · have hrK : r + 1 = K := by omega
            have hcond : (r + 1 == K) = true := beq_iff_eq.2 hrK
            rw [ite_eq_right hr1] at hcm
            simp only [hcond, ↓reduceIte] at hcm
            cases hlu : lookupReply2 c st.replies with
            | none => simp [hlu] at hcm
            | some rep =>
              cases rep with
              | enterMidOdd j =>
                simp only [hlu, both_iff] at hcm
                obtain ⟨hql1, hqt1, hmatch⟩ := hcm
                refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
                  (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                  hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hql1 hqt1, ?_⟩
                have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
                  ⟨hleg.1, by rw [length_drop_same, hmc.1]; omega⟩
                right
                refine ⟨c, hleg2, ?_⟩
                by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
                · exact .inl hwin4
                · right
                  have hemp2 := empties_drop (p := p) hleg2
                  refine band2_step_ih hmatch ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                    ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                  refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
                  · intro x y hy; rw [hmineLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]
                    exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; rw [length_drop_same, hmc.1] at h3; omega⟩
                  · intro x y hy; dsimp only; rw [lor_eq, hoppLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                  · intro x y hy; rw [hmineTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]
                    exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; rw [length_drop_same, hmc.1] at h4; omega⟩
                  · intro x y hy; rw [hoppTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                  · intro x hx
                    have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                    by_cases ex : x = c
                    · subst ex
                      rw [Array.getElem_set_self, length_drop_same, length_drop_same, hmc.1]
                      refine ⟨by omega, by omega, by omega,
                        has_drop.2 (.inl (has_drop.2 (.inr ⟨rfl, rfl, by omega⟩))),
                        has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same, hmc.1]; omega⟩),
                        hmc.2.2.1, hmc.2.2.2⟩
                    · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                      have hmx := hinv.colMode x hx0
                      cases hcx : st.cols[x] with
                      | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                      | midLoose =>
                        simp only [hcx] at hmx ⊢
                        exact ⟨by simp [length_drop_ne _ _ ex, hmx.1],
                          has_drop.2 (.inl (has_drop.2 (.inl hmx.2.1))), hmx.2.2⟩
                      | midEven | midEvenShifted | midOdd =>
                        simp only [hcx] at hmx ⊢
                        simp only [length_drop_ne _ _ ex]
                        exact ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                          has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                          has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2.1))), hmx.2.2.2.2.2⟩
                      | midUsed =>
                        simp only [hcx] at hmx ⊢
                        simp only [length_drop_ne _ _ ex]
                        refine ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                          has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))), ?_⟩
                        rcases hmx.2.2.2.2 with ⟨hq, hl⟩ | hsh
                        · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                        · exact .inr hsh
                      | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                  · intro x y hy1 hy2 hh
                    have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                    rcases hmid_above1 x y hy1 hy2 hh1 with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                    · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                    · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                  · intro x y hy1 hy2 hpk hsh hmod hh
                    have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                    rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                    · exact hmid_even1 x y hy1 hy2 hpk1 hsh hmod hh1
                    · rw [length_drop_same, hmc.1] at hlen; omega
                  · intro x y hy1 hy2 hqk hlo hmod hh
                    exact hmid_loose1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                      hlo hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                  · intro x hqk hlo hh
                    exact hmid_odd_K1 x ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                      hlo ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                  · intro x y hy1 hy2 hqk hlo hsh hmod hh
                    exact hmid_odd_even1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                      hlo hsh hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
              | _ =>
                simp only [hlu, both_iff] at hcm
                refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
                  (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                  hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hcm.1 hcm.2.1, ?_⟩
                refine band4_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
                  hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1
                  hcm.2.2 (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
                intro x hx
                have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                by_cases ex : x = c
                · subst ex; rw [Array.getElem_set_self]
                  simp only [ColMode1, length_drop_same, hmc.1]
                  exact ⟨hrK, has_drop.2 (.inr ⟨rfl, rfl, by omega⟩), hmc.2.2.1⟩
                · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                  exact colMode1_drop_ne ex (colMode1_of_bandInv2 hinv x hx0)
        | midLoose =>
          simp only [hcc] at hcm hmc
          cases hlu : lookupReply2 c st.replies with
          | none => simp [hlu] at hcm
          | some rep =>
            cases rep with
            | midLooseStep j =>
              simp only [hlu] at hcm
              have hoppLo1 : ∀ x y, y ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
                intro x y hy; rw [hinv.oppLo x y hy, has_drop]
                exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; omega⟩
              have hoppTop1 : ∀ x y, y ≤ T + 3 →
                  (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
                intro x y hy; rw [hinv.oppTop x y hy, has_drop]
                exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; omega⟩
              have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                  (y = K ∧ (b.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
                  (∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s) := by
                intro x y hy1 hy2 hh
                rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
                · rcases hinv.mid_above x y hy1 hy2 hh' with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                  · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                  · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                · exact .inl ⟨hmc.1, has_drop.2 (.inl hmc.2.1), hmc.2.2.1⟩
              have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                  st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hpk hsh hmod hh
                have hpk' := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
                rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
                · exact hinv.mid_even x y hy1 hy2 hpk' hsh hmod hh'
                · omega
              have hmid_loose1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                  st.loose.testBit x = true → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hqk hlo hmod hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
                · exact hinv.mid_loose x y hy1 hy2 hqk' hlo hmod hh'
                · omega
              have hmid_odd_K1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → st.loose.testBit x = false → ¬(b.drop p.other c).Has p.other x K := by
                intro x hqk hlo hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, _⟩
                · exact hinv.mid_odd_K x hqk' hlo hh'
                · rw [hmc.2.2.1] at hlo; cases hlo
              have hmid_odd_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                  st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
                  ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hqk hlo hsh hmod hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, _⟩
                · exact hinv.mid_odd_even x y hy1 hy2 hqk' hlo hsh hmod hh'
                · rw [hmc.2.2.1] at hlo; cases hlo
              refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
                (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hql hqt, ?_⟩
              have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
                ⟨hleg.1, by rw [length_drop_same, hmc.1]; omega⟩
              right
              refine ⟨c, hleg2, ?_⟩
              by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
              · exact .inl hwin4
              · right
                have hemp2 := empties_drop (p := p) hleg2
                obtain ⟨hmineLo2, hmineTop2⟩ := hsame_col_inv hleg2 (by omega) (by omega)
                refine band2_step_ih hcm ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                  ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize], hmineLo2, ?_, hmineTop2, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
                · intro x y hy; rw [hoppLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x y hy; rw [hoppTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x hx
                  have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                  by_cases ex : x = c
                  · subst ex
                    rw [Array.getElem_set_self, length_drop_same, length_drop_same, hmc.1]
                    exact ⟨by omega, by omega, by omega,
                      has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same, hmc.1]; omega⟩),
                      .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hmc.2.1))), hmc.2.2.1⟩⟩
                  · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                    have hmx := hinv.colMode x hx0
                    cases hcx : st.cols[x] with
                    | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                    | midLoose =>
                      simp only [hcx] at hmx ⊢
                      exact ⟨by simp [length_drop_ne _ _ ex, hmx.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.1))), hmx.2.2⟩
                    | midEven | midEvenShifted | midOdd =>
                      simp only [hcx] at hmx ⊢
                      simp only [length_drop_ne _ _ ex]
                      exact ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2.1))), hmx.2.2.2.2.2⟩
                    | midUsed =>
                      simp only [hcx] at hmx ⊢
                      simp only [length_drop_ne _ _ ex]
                      refine ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))), ?_⟩
                      rcases hmx.2.2.2.2 with ⟨hq, hl⟩ | hsh
                      · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                      · exact .inr hsh
                    | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                · intro x y hy1 hy2 hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases hmid_above1 x y hy1 hy2 hh1 with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                  · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                  · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                · intro x y hy1 hy2 hpk hsh hmod hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                  · exact hmid_even1 x y hy1 hy2 hpk1 hsh hmod hh1
                  · rw [length_drop_same, hmc.1] at hlen; omega
                · intro x y hy1 hy2 hqk hlo hmod hh
                  exact hmid_loose1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                · intro x hqk hlo hh
                  exact hmid_odd_K1 x ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                · intro x y hy1 hy2 hqk hlo hsh hmod hh
                  exact hmid_odd_even1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hsh hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
            | _ => simp [hlu] at hcm
        | midEven | midUsed =>
          simp only [hcc] at hcm hmc
          cases hlu : lookupReply2 c st.replies with
          | none => simp [hlu] at hcm
          | some rep =>
            cases rep with
            | midEvenStep j =>
              simp only [hlu] at hcm
              have hlen_bounds : K ≤ (b c).length ∧ (b c).length < K + 2 * m ∧ ((b c).length - K) % 2 = 0 ∧
                  b.Has p c ((b c).length - 1) :=
                ⟨by omega, hmc.2.1, hmc.2.2.1, by first | exact hmc.2.2.2.2.1 | exact hmc.2.2.2.1⟩
              have hoppLo1 : ∀ x y, y ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
                intro x y hy; rw [hinv.oppLo x y hy, has_drop]
                exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; omega⟩
              have hoppTop1 : ∀ x y, y ≤ T + 3 →
                  (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                    3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
                intro x y hy; rw [hinv.oppTop x y hy, has_drop]
                exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; omega⟩
              have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                  (y = K ∧ (b.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
                  (∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s) := by
                intro x y hy1 hy2 hh
                rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
                · rcases hinv.mid_above x y hy1 hy2 hh' with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                  · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                  · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                · exact .inr ⟨(b x).length - 1, by omega, has_drop.2 (.inl hlen_bounds.2.2.2)⟩
              have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                  st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hpk hsh hmod hh
                have hpk' := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
                rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
                · exact hinv.mid_even x y hy1 hy2 hpk' hsh hmod hh'
                · omega
              have hmid_loose1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                  st.loose.testBit x = true → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hqk hlo hmod hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
                · exact hinv.mid_loose x y hy1 hy2 hqk' hlo hmod hh'
                · omega
              have hmid_odd_K1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → st.loose.testBit x = false → ¬(b.drop p.other c).Has p.other x K := by
                intro x hqk hlo hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
                · exact hinv.mid_odd_K x hqk' hlo hh'
                · first | exact not_has_both hmc.2.2.2.1 hqk' | omega
              have hmid_odd_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                  st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
                  ¬(b.drop p.other c).Has p.other x y := by
                intro x y hy1 hy2 hqk hlo hsh hmod hh
                have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
                rcases has_drop.1 hh with hh' | ⟨_, rfl, _⟩
                · exact hinv.mid_odd_even x y hy1 hy2 hqk' hlo hsh hmod hh'
                · first
                  | exact not_has_both hmc.2.2.2.1 hqk'
                  | (rcases hmc.2.2.2.2 with ⟨_, hl1⟩ | ⟨hs1, _⟩
                     · rw [hl1] at hlo; cases hlo
                     · rw [hs1] at hsh; cases hsh)
              refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
                (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
                hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hql hqt, ?_⟩
              have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
                ⟨hleg.1, by rw [length_drop_same]; omega⟩
              right
              refine ⟨c, hleg2, ?_⟩
              by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
              · exact .inl hwin4
              · right
                have hemp2 := empties_drop (p := p) hleg2
                obtain ⟨hmineLo2, hmineTop2⟩ := hsame_col_inv hleg2 hlen_bounds.1 (by omega)
                have hoppLo2 : ∀ x y, y ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ ((b.drop p.other c).drop p c).Has p.other x y) := by
                  intro x y hy; rw [hoppLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                have hoppTop2 : ∀ x y, y ≤ T + 3 →
                    (st.oppTop.testBit (bit (T + 3) x y) = true ↔ 3 ≤ y ∧ y < 3 + T ∧ ((b.drop p.other c).drop p c).Has p.other x (K + 2 * m + (y - 3))) := by
                  intro x y hy; rw [hoppTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                have hma2 : ∀ x y, K ≤ y → y < K + 2 * m → ((b.drop p.other c).drop p c).Has p.other x y →
                    (y = K ∧ ((b.drop p.other c).drop p c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
                    (∃ s, y = s + 1 ∧ ((b.drop p.other c).drop p c).Has p x s) := by
                  intro x y hy1 hy2 hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases hmid_above1 x y hy1 hy2 hh1 with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                  · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                  · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                have hme2 : ∀ x y, K ≤ y → y < K + 2 * m → ((b.drop p.other c).drop p c).Has p x (K - 1) →
                    st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬((b.drop p.other c).drop p c).Has p.other x y := by
                  intro x y hy1 hy2 hpk hsh hmod hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                  · exact hmid_even1 x y hy1 hy2 hpk1 hsh hmod hh1
                  · rw [length_drop_same] at hlen; omega
                have hml2 : ∀ x y, K ≤ y → y < K + 2 * m → ((b.drop p.other c).drop p c).Has p.other x (K - 1) →
                    st.loose.testBit x = true → (y - K) % 2 = 1 → ¬((b.drop p.other c).drop p c).Has p.other x y := by
                  intro x y hy1 hy2 hqk hlo hmod hh
                  exact hmid_loose1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                have hmok2 : ∀ x, ((b.drop p.other c).drop p c).Has p.other x (K - 1) → st.loose.testBit x = false →
                    ¬((b.drop p.other c).drop p c).Has p.other x K := by
                  intro x hqk hlo hh
                  exact hmid_odd_K1 x ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                have hmoe2 : ∀ x y, K ≤ y → y < K + 2 * m → ((b.drop p.other c).drop p c).Has p.other x (K - 1) →
                    st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
                    ¬((b.drop p.other c).drop p c).Has p.other x y := by
                  intro x y hy1 hy2 hqk hlo hsh hmod hh
                  exact hmid_odd_even1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hsh hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                by_cases hstay : (b c).length + 2 < K + 2 * m
                · refine ih _ (by omega) ((b.drop p.other c).drop p c) i st rfl hget ?_ hwin4
                  refine ⟨hfits1.drop hleg2, hsize, hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_, hma2, hme2, hml2, hmok2, hmoe2⟩
                  intro x hx
                  by_cases ex : x = c
                  · subst ex
                    simp only [hcc, length_drop_same]
                    first
                    | exact ⟨by omega, hstay, by omega, has_drop.2 (.inl (has_drop.2 (.inl hmc.2.2.2.1))),
                        has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩), hmc.2.2.2.2.2⟩
                    | (refine ⟨by omega, hstay, by omega,
                        has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩), ?_⟩
                       rcases hmc.2.2.2.2 with ⟨hq, hl⟩ | hsh
                       · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                       · exact .inr hsh)
                  · have hmx := hinv.colMode x hx
                    cases hcx : st.cols[x] with
                    | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                    | midLoose =>
                      simp only [hcx] at hmx ⊢
                      exact ⟨by simp [length_drop_ne _ _ ex, hmx.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.1))), hmx.2.2⟩
                    | midEven | midEvenShifted | midOdd =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      exact ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2.1))), hmx.2.2.2.2.2⟩
                    | midUsed =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      refine ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))), ?_⟩
                      rcases hmx.2.2.2.2 with ⟨hq, hl⟩ | hsh
                      · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                      · exact .inr hsh
                    | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                · refine band2_step_ih hcm ?_ hwin4 (fun b' j' st' hemp' hget' hinv' hnp' =>
                    ih _ (by omega) b' j' st' rfl hget' hinv' hnp')
                  refine ⟨hfits1.drop hleg2, by rw [Array.size_set, hsize],
                    hmineLo2, hoppLo2, hmineTop2, hoppTop2, ?_, hma2, hme2, hml2, hmok2, hmoe2⟩
                  intro x hx
                  have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
                  by_cases ex : x = c
                  · subst ex; rw [Array.getElem_set_self, length_drop_same, length_drop_same]
                    exact ⟨by omega, Nat.zero_le _⟩
                  · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                    have hmx := hinv.colMode x hx0
                    cases hcx : st.cols[x] with
                    | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                    | midLoose =>
                      simp only [hcx] at hmx ⊢
                      exact ⟨by simp [length_drop_ne _ _ ex, hmx.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.1))), hmx.2.2⟩
                    | midEven | midEvenShifted | midOdd =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      exact ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2.1))), hmx.2.2.2.2.2⟩
                    | midUsed =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      refine ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))), ?_⟩
                      rcases hmx.2.2.2.2 with ⟨hq, hl⟩ | hsh
                      · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                      · exact .inr hsh
                    | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
            | _ => simp [hlu] at hcm
        | midOdd | midEvenShifted =>
          simp only [hcc] at hcm hmc
          cases hlu : lookupReply2 c st.replies with
          | none => simp [hlu] at hcm
          | some rep =>
            simp only [hlu] at hcm
            have hoppLo1 : ∀ x y, y ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b.drop p.other c).Has p.other x y) := by
              intro x y hy; rw [hinv.oppLo x y hy, has_drop]
              exact ⟨fun ⟨h1, h2⟩ => ⟨h1, .inl h2⟩, fun ⟨h1, h2⟩ => by rcases h2 with h2 | ⟨_, rfl, h3⟩; exact ⟨h1, h2⟩; omega⟩
            have hoppTop1 : ∀ x y, y ≤ T + 3 →
                (st.oppTop.testBit (bit (T + 3) x y) = true ↔
                  3 ≤ y ∧ y < 3 + T ∧ (b.drop p.other c).Has p.other x (K + 2 * m + (y - 3))) := by
              intro x y hy; rw [hinv.oppTop x y hy, has_drop]
              exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h1, h2, .inl h3⟩, fun ⟨h1, h2, h3⟩ => by rcases h3 with h3 | ⟨_, rfl, h4⟩; exact ⟨h1, h2, h3⟩; omega⟩
            have hmid_above1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x y →
                (y = K ∧ (b.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
                (∃ s, y = s + 1 ∧ (b.drop p.other c).Has p x s) := by
              intro x y hy1 hy2 hh
              rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
              · rcases hinv.mid_above x y hy1 hy2 hh' with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
              · exact .inr ⟨(b x).length - 1, by omega, has_drop.2 (.inl hmc.2.2.2.2.1)⟩
            have hmid_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p x (K - 1) →
                st.shifted.testBit x = false → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hpk hsh hmod hh
              have hpk' := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
              rcases has_drop.1 hh with hh' | ⟨_, rfl, _⟩
              · exact hinv.mid_even x y hy1 hy2 hpk' hsh hmod hh'
              · first | exact not_has_both hpk' hmc.2.2.2.1 | (rw [hmc.2.2.2.2.2.1] at hsh; cases hsh)
            have hmid_loose1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                st.loose.testBit x = true → (y - K) % 2 = 1 → ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hqk hlo hmod hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, _⟩
              · exact hinv.mid_loose x y hy1 hy2 hqk' hlo hmod hh'
              · rw [hmc.2.2.2.2.2.2] at hlo; cases hlo
            have hmid_odd_K1 : ∀ x, (b.drop p.other c).Has p.other x (K - 1) → st.loose.testBit x = false → ¬(b.drop p.other c).Has p.other x K := by
              intro x hqk hlo hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_K x hqk' hlo hh'
              · omega
            have hmid_odd_even1 : ∀ x y, K ≤ y → y < K + 2 * m → (b.drop p.other c).Has p.other x (K - 1) →
                st.loose.testBit x = false → st.shifted.testBit x = false → (y - K) % 2 = 0 →
                ¬(b.drop p.other c).Has p.other x y := by
              intro x y hy1 hy2 hqk hlo hsh hmod hh
              have hqk' : b.Has p.other x (K - 1) := by rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩; exact h; omega
              rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
              · exact hinv.mid_odd_even x y hy1 hy2 hqk' hlo hsh hmod hh'
              · omega
            refine ⟨quiet_band2_sound hK hm hfits1 hmineLo1 hoppLo1
              (fun x y hy1 hy2 hh => (hoppTop1 x y (by omega)).2 ⟨hy1, hy2, hh⟩)
              hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hnp1 hql hqt, ?_⟩
            by_cases hstay : (b c).length + 1 < K + 2 * m
            · -- Stay inside middle band: `p` replies immediately on top in `c`, preserving `st`!
              have hleg2 : (b.drop p.other c).Legal w (K + 2 * m + T) c :=
                ⟨hleg.1, by rw [length_drop_same]; omega⟩
              right
              refine ⟨c, hleg2, ?_⟩
              by_cases hwin4 : ((b.drop p.other c).drop p c).Four w (K + 2 * m + T) p
              · exact .inl hwin4
              · right
                have hemp2 := empties_drop (p := p) hleg2
                obtain ⟨hmineLo2, hmineTop2⟩ := hsame_col_inv hleg2 (by omega) hstay
                refine ih _ (by omega) ((b.drop p.other c).drop p c) i st rfl hget ?_ hwin4
                refine ⟨hfits1.drop hleg2, hsize, hmineLo2, ?_, hmineTop2, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
                · intro x y hy; rw [hoppLo1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x y hy; rw [hoppTop1 x y hy]; rw [has_drop (b := b.drop p.other c)]; simp [player_other_ne p]
                · intro x hx
                  by_cases ex : x = c
                  · subst ex
                    simp only [hcc, length_drop_same]
                    exact ⟨by omega, by omega, by omega, has_drop.2 (.inl (has_drop.2 (.inl hmc.2.2.2.1))),
                      has_drop.2 (.inr ⟨rfl, rfl, by rw [length_drop_same]; omega⟩), hmc.2.2.2.2.2⟩
                  · have hmx := hinv.colMode x hx
                    cases hcx : st.cols[x] with
                    | low r' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                    | midLoose =>
                      simp only [hcx] at hmx ⊢
                      exact ⟨by simp [length_drop_ne _ _ ex, hmx.1],
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.1))), hmx.2.2⟩
                    | midEven | midEvenShifted | midOdd =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      exact ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))),
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.2.1))), hmx.2.2.2.2.2⟩
                    | midUsed =>
                      simp only [hcx] at hmx ⊢; simp only [length_drop_ne _ _ ex]
                      refine ⟨hmx.1, hmx.2.1, hmx.2.2.1,
                        has_drop.2 (.inl (has_drop.2 (.inl hmx.2.2.2.1))), ?_⟩
                      rcases hmx.2.2.2.2 with ⟨hq, hl⟩ | hsh
                      · exact .inl ⟨has_drop.2 (.inl (has_drop.2 (.inl hq))), hl⟩
                      · exact .inr hsh
                    | top t' => simpa [hcx, length_drop_ne _ _ ex] using hmx
                · intro x y hy1 hy2 hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases hmid_above1 x y hy1 hy2 hh1 with ⟨hK0, hqK, hlo⟩ | ⟨s, hs, hps⟩
                  · exact .inl ⟨hK0, has_drop.2 (.inl hqK), hlo⟩
                  · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
                · intro x y hy1 hy2 hpk hsh hmod hh
                  have hh1 := (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
                  rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
                  · exact hmid_even1 x y hy1 hy2 hpk1 hsh hmod hh1
                  · rw [length_drop_same] at hlen; omega
                · intro x y hy1 hy2 hqk hlo hmod hh
                  exact hmid_loose1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                · intro x hqk hlo hh
                  exact hmid_odd_K1 x ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
                · intro x y hy1 hy2 hqk hlo hsh hmod hh
                  exact hmid_odd_even1 x y hy1 hy2 ((has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1))
                    hlo hsh hmod ((has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1))
            · -- Exited middle band to `.top 0`! Execute `rep` on `st.cols.set c (.top 0)`!
              refine band4_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
                hmineLo1 hoppLo1 hmineTop1 hoppTop1 ?_ hmid_above1 hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1
                hcm (fun b2 j st2 hemp2 hget2 hinv2 hnp2 => ih _ (by omega) b2 j st2 rfl hget2 hinv2 hnp2)
              intro x hx
              have hx0 : x < st.cols.size := by rw [Array.size_set] at hx; exact hx
              by_cases ex : x = c
              · subst ex; rw [Array.getElem_set_self]
                simp only [ColMode1, length_drop_same]; exact ⟨by omega, Nat.zero_le _⟩
              · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
                exact colMode1_drop_ne ex (colMode1_of_bandInv2 hinv x hx0)

/-! ## Top-Level Infinite-Height Entrypoints (`∀ m ≥ 2, ... (K + 2 * m + T)`) -/

private theorem bandInv4_empty {w K T m : Nat} {p : Player} {st : BandState4}
    (hK : 2 ≤ K)
    (hml : st.mineLo = 0) (hol : st.oppLo = 0) (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hsh : st.shifted = 0) (hlo : st.loose = 0)
    (hcols : st.cols = initCols2 w) :
    BandInv4 w K T m p .empty st := by
  refine ⟨fits_empty w _, by rw [hcols, initCols2, Array.size_replicate], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro c r _; simp [hml, Board.Has, Board.empty]
  · intro c r _; simp [hol, Board.Has, Board.empty]
  · intro c r _; simp [hmt, Board.Has, Board.empty]
  · intro c r _; simp [hot, Board.Has, Board.empty]
  · intro c hc
    have : st.cols[c] = .low 0 := by simp [hcols, initCols2]
    rw [this]; simp [Board.empty, hsh, hlo]; omega
  · intro c r _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c r _ _ _ _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c r _ _ _ _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c _ _ hh; simp [Board.Has, Board.empty] at hh
  · intro c r _ _ _ _ _ _ hh; simp [Board.Has, Board.empty] at hh

private theorem not_four_single4 {w h c : Nat} {p : Player} :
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

private theorem bandInv4_open {w K T m c : Nat} {st : BandState4}
    (hK : 2 ≤ K) (hc : c < w)
    (hml : st.mineLo = 2 ^ bit (K + 4) c 0) (hol : st.oppLo = 0)
    (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hsh : st.shifted = 0) (hlo : st.loose = 0)
    (hcols : st.cols = (initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)) :
    BandInv4 w K T m .first (Board.empty.drop .first c) st := by
  have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
  have hsz : (initCols2 w).size = w := by simp [initCols2]
  refine ⟨(fits_empty w _).drop hleg, by rw [hcols, Array.size_set, hsz], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x r hr
    rw [hml, Nat.testBit_two_pow, decide_eq_true_eq, bit_inj (by omega) hr, has_drop]
    simp [Board.Has, Board.empty]
    constructor
    · rintro ⟨rfl, rfl⟩; exact ⟨by omega, rfl, rfl⟩
    · rintro ⟨_, rfl, rfl⟩; exact ⟨rfl, rfl⟩
  · intro x r _; rw [hol, has_drop]; simp [Board.Has, Board.empty, Player.other]
  · intro x r _; rw [hmt, has_drop]; simp [Board.Has, Board.empty]; omega
  · intro x r _; rw [hot, has_drop]; simp [Board.Has, Board.empty, Player.other]
  · intro x hx
    have hx0 : x < (initCols2 w).size := by rw [hcols, Array.size_set] at hx; exact hx
    simp only [hcols]
    by_cases ex : x = c
    · subst ex
      rw [Array.getElem_set_self, length_drop_same]
      simp [Board.empty, hsh, hlo]; omega
    · rw [Array.getElem_set_ne _ hx0 (Ne.symm ex)]
      have : (initCols2 w)[x]'hx0 = .low 0 := by simp [initCols2]
      rw [this, length_drop_ne _ _ ex]
      simp [Board.empty, hsh, hlo]; omega
  · intro x r _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x r _ _ _ _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x r _ _ _ _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh
  · intro x r _ _ _ _ _ _ hh; rw [has_drop] at hh; simp [Board.Has, Board.empty, Player.other] at hh

theorem band4_secondWins_all {w K T : Nat} {tbl : BandTable4}
    (hK : 2 ≤ K) (hok : checkBandSecond4 w K T true tbl = true) :
    ∀ m, 2 ≤ m → SecondWins w (K + 2 * m + T) := by
  intro m hm
  rw [checkBandSecond4, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch4_elim hok.2
  have hholds := band4_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv4_empty hK hml hol hmt hot hsh hlo hcols) not_four_empty
  rw [Holds, ite_eq_left rfl, empties_empty] at hholds
  exact secondWins_of_forces hholds

theorem band4_not_firstWins_all {w K T : Nat} {tbl : BandTable4}
    (hK : 2 ≤ K) (hok : checkBandSecond4 w K T false tbl = true) :
    ∀ m, 2 ≤ m → ¬FirstWins w (K + 2 * m + T) := by
  intro m hm ⟨s₁, hs₁⟩
  rw [checkBandSecond4, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch4_elim hok.2
  have hholds := band4_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv4_empty hK hml hol hmt hot hsh hlo hcols) not_four_empty
  rw [Holds, ite_eq_right (by simp), empties_empty] at hholds
  have hdef := playFrom_defend (p := .second)
    (s := fun | .first => s₁ | .second => defend w (K + 2 * m + T) .second)
    rfl _ _ _ (empties_empty _ w) hholds
  exact hdef (hs₁ (defend w (K + 2 * m + T) .second))

theorem band4_firstWins_all {w K T c : Nat} {tbl : BandTable4}
    (hK : 2 ≤ K) (hok : checkBandFirst4 w K T true c tbl = true) :
    ∀ m, 2 ≤ m → FirstWins w (K + 2 * m + T) := by
  intro m hm
  unfold checkBandFirst4 at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch4_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band4_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv4_open hK hc hml hol hmt hot hsh hlo hcols) not_four_single4
    rw [Holds, ite_eq_left rfl] at hholds
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    refine firstWins_of_forces ?_
    rw [← hemp, Forces, ite_eq_left rfl]
    exact ⟨c, hleg, .inr hholds⟩
  · simp at hok

theorem band4_not_secondWins_all {w K T c : Nat} {tbl : BandTable4}
    (hK : 2 ≤ K) (hok : checkBandFirst4 w K T false c tbl = true) :
    ∀ m, 2 ≤ m → ¬SecondWins w (K + 2 * m + T) := by
  intro m hm ⟨s₂, hs₂⟩
  unfold checkBandFirst4 at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch4_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band4_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv4_open hK hc hml hol hmt hot hsh hlo hcols) not_four_single4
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

theorem band4_draw_of_tables {w K1 T1 K2 T2 c m1 m2 : Nat} {tblFirst tblSecond : BandTable4}
    (hK1 : 2 ≤ K1) (hm1 : 2 ≤ m1)
    (hK2 : 2 ≤ K2) (hm2 : 2 ≤ m2)
    (heq : K1 + 2 * m1 + T1 = K2 + 2 * m2 + T2)
    (h1 : checkBandFirst4 w K1 T1 false c tblFirst = true)
    (h2 : checkBandSecond4 w K2 T2 false tblSecond = true) :
    Draw w (K2 + 2 * m2 + T2) := by
  unfold checkBandFirst4 at h1
  split at h1
  · next hc =>
    rw [both_iff] at h1
    obtain ⟨htbl1, hmatch1⟩ := h1
    obtain ⟨st1, hget1, hml1, hol1, hmt1, hot1, hsh1, hlo1, hcols1⟩ := checkStateMatch4_elim hmatch1
    rw [checkBandSecond4, both_iff] at h2
    obtain ⟨st2, hget2, hml2, hol2, hmt2, hot2, hsh2, hlo2, hcols2⟩ := checkStateMatch4_elim h2.2
    have hleg : Board.empty.Legal w (K1 + 2 * m1 + T1) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hh1 := band4_table_sound (p := .first) hK1 hm1 htbl1 _ (Board.empty.drop .first c) 0 st1 rfl hget1
      (bandInv4_open hK1 hc hml1 hol1 hmt1 hot1 hsh1 hlo1 hcols1) not_four_single4
    rw [Holds, ite_eq_right (by simp)] at hh1
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    have hnf_sec1 : ¬Forces w (K1 + 2 * m1 + T1) .second (w * (K1 + 2 * m1 + T1)) .first .empty := by
      rw [← hemp, Forces, ite_eq_right (by simp)]
      intro hf; exact hh1 (hf c hleg).2
    have hnf_sec : ¬Forces w (K2 + 2 * m2 + T2) .second (w * (K2 + 2 * m2 + T2)) .first .empty := by
      rwa [← heq]
    have hh2 := band4_table_sound (p := .second) hK2 hm2 h2.1 _ .empty 0 st2 rfl hget2
      (bandInv4_empty hK2 hml2 hol2 hmt2 hot2 hsh2 hlo2 hcols2) not_four_empty
    rw [Holds, ite_eq_right (by simp), empties_empty] at hh2
    exact draw_of_not_forces hnf_sec hh2
  · simp at h1



end LeanC4PL.BandV4
