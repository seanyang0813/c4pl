import LeanC4PL.BandV2

/-!
# LeanC4PL.BandV2Sound — Soundness Proofs for `BandV2`

Proves once against the unchanged TCB `Connect4/Rules.lean` that every `BandTable2`
accepted by `checkBandFirst2` / `checkBandSecond2` certifies all heights
`H(m) = K + 2 * m + T` (`m ≥ 2`), with zero `sorry` and zero `native_decide`.
-/

namespace LeanC4PL.BandV2

open Connect4 LeanC4PL LeanC4PL.Band

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## Semantic Invariant `BandInv2` -/

structure BandInv2 (w K T m : Nat) (p : Player) (b : Board) (st : BandState2) : Prop where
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

/-! ## Helper Bitmask & Tree Lemmas -/

private theorem has_p_of_not_other {b : Board} {p : Player} {c r : Nat}
    (hlen : r < (b c).length) (hno : ¬b.Has p.other c r) : b.Has p c r := by
  obtain ⟨q, hq⟩ : ∃ q, b.Has q c r := ⟨(b c)[r]'hlen, List.getElem?_eq_getElem hlen⟩
  rcases player_eq_or_eq_other p q with rfl | rfl
  · exact hq
  · exact absurd hq hno

private theorem checkBandTree2_lookup {w K T : Nat} {win : Bool} {tbl : BandTable2} :
    ∀ d t i st, checkBandTree2 w K T win tbl t = true →
      BandTree2.lookup d t i = some st →
      checkBandState2 w K T win tbl st = true := by
  intro d
  induction d with
  | zero =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree2.lookup] at hlu
    | leaf st' =>
      simp only [BandTree2.lookup, Option.some.injEq] at hlu
      subst hlu; exact hchk
    | node _ _ => simp [BandTree2.lookup] at hlu
  | succ d ih =>
    intro t i st hchk hlu
    cases t with
    | empty => simp [BandTree2.lookup] at hlu
    | leaf _ => simp [BandTree2.lookup] at hlu
    | node l r =>
      simp only [checkBandTree2, both_iff] at hchk
      simp only [BandTree2.lookup] at hlu
      split at hlu
      · exact ih r i st hchk.2 hlu
      · exact ih l i st hchk.1 hlu

private theorem checkAllCols2_get {w K T : Nat} {win : Bool} {tbl : BandTable2} {st : BandState2} :
    ∀ n, checkAllCols2 w K T win tbl st n = true →
      ∀ c, c < n → checkColMove2 w K T win tbl st c = true := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    simp only [checkAllCols2, both_iff] at h
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
    · exact ih h.1 c hlt
    · exact h.2

private theorem checkStateMatch2_elim {tbl : BandTable2}
    {j mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2}
    (h : checkStateMatch2 tbl j mineLo oppLo mineTop oppTop shifted loose cols = true) :
    ∃ st, tbl.get? j = some st ∧ st.mineLo = mineLo ∧ st.oppLo = oppLo ∧
      st.mineTop = mineTop ∧ st.oppTop = oppTop ∧
      st.shifted = shifted ∧ st.loose = loose ∧ st.cols = cols := by
  unfold checkStateMatch2 at h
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

/-! ## Mirror Symmetry for `BandInv2` -/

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
    {mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2} {st : BandState2}
    (hinv : BandInv2 w K T m p b { mineLo, oppLo, mineTop, oppTop, shifted, loose, cols })
    (hml : st.mineLo = mirrorMask (K + 4) w mineLo)
    (hol : st.oppLo = mirrorMask (K + 4) w oppLo)
    (hmt : st.mineTop = mirrorMask (T + 3) w mineTop)
    (hot : st.oppTop = mirrorMask (T + 3) w oppTop)
    (hsh : st.shifted = mirrorColMask w shifted w)
    (hlo : st.loose = mirrorColMask w loose w)
    (hcols : eqColsRev2 w st.cols cols = true) :
    BandInv2 w K T m p (mirrorBoard w b) st := by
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

private theorem band2_step_ih {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable2}
    {b2 : Board} {j mineLo oppLo mineTop oppTop shifted loose : Nat} {cols : Array ColBand2}
    (hmatch : checkStateMatchOrMirror2 w K T tbl j mineLo oppLo mineTop oppTop shifted loose cols = true)
    (hinv : BandInv2 w K T m p b2 { mineLo, oppLo, mineTop, oppTop, shifted, loose, cols })
    (hnp : ¬b2.Four w (K + 2 * m + T) p)
    (hIH : ∀ b' j' st', empties (K + 2 * m + T) b' w = empties (K + 2 * m + T) b2 w →
      tbl.get? j' = some st' → BandInv2 w K T m p b' st' → ¬b'.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b') :
    Holds w (K + 2 * m + T) win p b2 := by
  unfold checkStateMatchOrMirror2 at hmatch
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

/-! ## `TopQuietAll2` Leaf Soundness -/

private theorem testBit_colAllBits2 {T c : Nat} :
    ∀ fuel r0 x y, y ≤ T + 3 → T ≤ r0 + fuel →
      ((colAllBits T c fuel r0).testBit (bit (T + 3) x y) = true ↔
        x = c ∧ 3 + r0 ≤ y ∧ y < 3 + T) := by
  intro fuel
  induction fuel with
  | zero =>
    intro r0 x y _ hf
    simp only [colAllBits, Nat.zero_testBit, Bool.false_eq_true, false_iff]; omega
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
    · rw [ite_eq_right hlt]; simp only [Nat.zero_testBit, Bool.false_eq_true, false_iff]; omega

private theorem testBit_topAllFill2 {T : Nat} {cols : Array ColBand2} :
    ∀ n c r, r < T → c < n → (hc : c < cols.size) →
      (match cols[c] with
        | .midEven | .midEvenShifted | .midOdd | .midUsed => True
        | .top t => t ≤ r
        | .low _ | .midLoose => False) →
      (topAllFill2 T cols n).testBit (bit (T + 3) c (3 + r)) = true := by
  intro n
  induction n with
  | zero => intro c _ _ hlt; omega
  | succ n ih =>
    intro c r hr hcn hc hmode
    unfold topAllFill2
    by_cases e : c = n
    · subst e
      rw [dite_eq_left hc]
      cases hcc : cols[c] with
      | midEven | midEvenShifted | midOdd | midUsed =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits2 T 0 c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | top t =>
        simp only [hcc] at hmode ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact (testBit_colAllBits2 T t c (3 + r) (by omega) (by omega)).2 ⟨rfl, by omega, by omega⟩
      | low _ | midLoose => simp [hcc] at hmode
    · have hih := ih c r hr (by omega) hc hmode
      split
      · cases cols[n] <;> simp [Nat.testBit_or, hih]
      · exact hih

private theorem colsAllPastLo2_get {T : Nat} {cols : Array ColBand2} :
    ∀ n, colsAllPastLo2 T cols n = true →
      ∀ c, c < n → ∃ hc : c < cols.size,
        match cols[c] with
        | .midEven | .midEvenShifted | .midOdd | .midUsed => True
        | .top t => t ≤ T
        | .low _ | .midLoose => False := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc
    unfold colsAllPastLo2 at h
    split at h
    · next hn =>
      rw [both_iff] at h
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
      · exact ih h.1 c hlt
      · refine ⟨hn, ?_⟩
        have h2 := h.2
        cases hcn : cols[c] with
        | midEven | midEvenShifted | midOdd | midUsed => simp
        | top t => simp only [hcn, Nat.ble_eq] at h2; exact h2
        | low _ | midLoose => simp [hcn] at h2
    · simp at h

private theorem topQuietAll2_sound {w K T m : Nat} {p : Player} {b : Board} {st : BandState2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hinv : BandInv2 w K T m p b st) (hnp : ¬b.Four w (K + 2 * m + T) p)
    (htqa : checkTopQuietAll2 w K T st = true) :
    Holds w (K + 2 * m + T) false p b := by
  simp only [checkTopQuietAll2, both_iff] at htqa
  obtain ⟨hall, hqlAll, hqtAll⟩ := htqa
  let oppTopAll := st.oppTop ||| topAllFill2 T st.cols w
  have key : ∀ n (b' : Board), empties (K + 2 * m + T) b' w = n →
      Fits w (K + 2 * m + T) b' →
      (∀ c r, r ≤ K + 4 → (st.mineLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b'.Has p c r)) →
      (∀ c r, r ≤ K + 4 → (st.oppLo.testBit (bit (K + 4) c r) = true ↔ r < K ∧ b'.Has p.other c r)) →
      (∀ c r, 3 ≤ r → r < 3 + T → b'.Has p.other c (K + 2 * m + (r - 3)) →
        oppTopAll.testBit (bit (T + 3) c r) = true) →
      (∀ c, c < w →
        K ≤ (b' c).length ∧
        ((b' c).length < K + 2 * m → b'.Has p c ((b' c).length - 1)) ∧
        (∀ r, (b' c).length ≤ K + 2 * m + r → r < T →
          oppTopAll.testBit (bit (T + 3) c (3 + r)) = true)) →
      (∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c r →
        (r = K ∧ b'.Has p.other c (K - 1) ∧ st.loose.testBit c = true) ∨
        (∃ s, r = s + 1 ∧ b'.Has p c s)) →
      (∀ c, b'.Has p.other c (K - 1) → st.loose.testBit c = false → ¬b'.Has p.other c K) →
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
      have hml1 : ∀ x y, y ≤ K + 4 →
          (st.mineLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p x y) := by
        intro x y hy; rw [hml x y hy, has_drop]; simp [player_ne_other p]
      have hol1 : ∀ x y, y ≤ K + 4 →
          (st.oppLo.testBit (bit (K + 4) x y) = true ↔ y < K ∧ (b'.drop p.other c).Has p.other x y) := by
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
          rw [hyr]; exact hcc.2.2 (y - 3) (by omega) (by omega)
      have hma1 : ∀ x y, K ≤ y → y < K + 2 * m → (b'.drop p.other c).Has p.other x y →
          (y = K ∧ (b'.drop p.other c).Has p.other x (K - 1) ∧ st.loose.testBit x = true) ∨
          (∃ s, y = s + 1 ∧ (b'.drop p.other c).Has p x s) := by
        intro x y hy1 hy2 hh
        rcases has_drop.1 hh with hh' | ⟨_, rfl, rfl⟩
        · rcases hma x y hy1 hy2 hh' with ⟨hK', hqK, hlo⟩ | ⟨s, hs, hps⟩
          · exact .inl ⟨hK', has_drop.2 (.inl hqK), hlo⟩
          · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
        · exact .inr ⟨(b' x).length - 1, by omega, has_drop.2 (.inl (hcc.2.1 hy2))⟩
      have hmo1 : ∀ x, (b'.drop p.other c).Has p.other x (K - 1) →
          st.loose.testBit x = false → ¬(b'.drop p.other c).Has p.other x K := by
        intro x hqk hlo hh
        have hqk' : b'.Has p.other x (K - 1) := by
          rcases has_drop.1 hqk with h | ⟨_, rfl, hlen⟩
          · exact h
          · omega
        rcases has_drop.1 hh with hh' | ⟨_, rfl, hlen⟩
        · exact hmo x hqk' hlo hh'
        · have hpK1 : b'.Has p x (K - 1) := by
            have := hcc.2.1 (by omega)
            rwa [show (b' x).length - 1 = K - 1 by omega] at this
          exact not_has_both hpK1 hqk'
      refine ⟨quiet_band2_all_sound hK hm hfits1 hml1 hol1 hot1 hma1 hmo1 hnp1 hqlAll hqtAll, ?_⟩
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
              · rw [has_drop]; right; exact ⟨rfl, rfl, by omega⟩
              · by_cases edc : x = c
                · subst edc; rw [length_drop_same] at hr1; exact hcc.2.2 r (by omega) hr2
                · rw [length_drop_ne _ _ edc] at hr1; exact (hcol x hx).2.2 r (by omega) hr2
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
            rcases hma1 x y hy1 hy2 hh1 with ⟨hK', hqK, hlo⟩ | ⟨s, hs, hps⟩
            · exact .inl ⟨hK', has_drop.2 (.inl hqK), hlo⟩
            · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
          · intro x hqk hlo hh
            have hh1 : (b'.drop p.other c).Has p.other x K :=
              (has_drop.1 hh).resolve_right (fun k => player_other_ne p k.1)
            have hqk1 : (b'.drop p.other c).Has p.other x (K - 1) :=
              (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmo1 x hqk1 hlo hh1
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
    hinv.mid_above hinv.mid_odd_K hnp
  · intro c r hr1 hr2 hh
    rw [Nat.testBit_or, Bool.or_eq_true]; left
    exact (hinv.oppTop c r (by omega)).2 ⟨hr1, hr2, hh⟩
  · intro c hcw
    obtain ⟨hc, hmode⟩ := colsAllPastLo2_get w hall c hcw
    have hmc := hinv.colMode c hc
    cases hcc : st.cols[c] with
    | midEven =>
      simp only [hcc] at hmc hmode
      refine ⟨hmc.1, fun _ => hmc.2.2.2.2.1, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]; right
      exact testBit_topAllFill2 w c r hr2 hcw hc (by simp [hcc])
    | midEvenShifted =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun _ => hmc.2.2.2.2.1, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]; right
      exact testBit_topAllFill2 w c r hr2 hcw hc (by simp [hcc])
    | midOdd =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun _ => hmc.2.2.2.2.1, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]; right
      exact testBit_topAllFill2 w c r hr2 hcw hc (by simp [hcc])
    | midUsed =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun _ => hmc.2.2.2.1, fun r _ hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]; right
      exact testBit_topAllFill2 w c r hr2 hcw hc (by simp [hcc])
    | top t =>
      simp only [hcc] at hmc hmode
      refine ⟨by omega, fun hlt => by omega, fun r hr1 hr2 => ?_⟩
      rw [Nat.testBit_or, Bool.or_eq_true]; right
      exact testBit_topAllFill2 w c r hr2 hcw hc (by simp [hcc]; omega)
    | low _ | midLoose => simp [hcc] at hmode

/-! ## Unified `TopClaimEven2` + `BandBaseInverse2` Soundness -/

private theorem testBit_shiftLo2 {K c r s x : Nat} (hr : s ≤ r)
    (hx : x.testBit (bit (K + 4) c (r - s)) = true) :
    (x <<< s).testBit (bit (K + 4) c r) = true := by
  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨by simp [bit]; omega, ?_⟩
  rwa [show bit (K + 4) c r - s = bit (K + 4) c (r - s) by simp [bit]; omega]

private theorem testBit_shiftTop2 {T c r x : Nat} (hx : x.testBit (bit (T + 3) c 0) = true) :
    (x <<< r).testBit (bit (T + 3) c r) = true := by
  rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨by simp [bit], ?_⟩
  rwa [show bit (T + 3) c r - r = bit (T + 3) c 0 by simp [bit]]

private theorem testBit_sub_mask2 {a b i : Nat}
    (ha : a.testBit i = true) (hb : b.testBit i = false) :
    (a ^^^ (a &&& b)).testBit i = true := by
  rw [Nat.testBit_xor, Nat.testBit_and, ha, hb]; rfl

private theorem linesSubsetKilled_spec {d n v killed i : Nat}
    (h : linesSubsetKilled d n v killed = true)
    (h1 : (linesIn d n).testBit i = true)
    (h2 : (linesAt d v).testBit i = true) :
    killed.testBit i = true := by
  unfold linesSubsetKilled at h
  rw [beq_iff] at h
  simp only [land_eq] at h
  have h12 : (linesIn d n &&& linesAt d v).testBit i = true := by
    rw [Nat.testBit_and, h1, h2]; rfl
  rw [← h, Nat.testBit_and, Bool.and_eq_true] at h12
  exact h12.2

private def slopeBase (H x r : Nat) : Slope → Nat
  | .flat => bit H x r
  | .up   => bit H x r
  | .down => bit H x (r + 3)

private theorem slopeBase_bit {H x r j : Nat} (s : Slope) (hj : j < 4) :
    bit H (x + j) (s.row r j) = slopeBase H x r s + j * s.step H := by
  cases s with
  | flat => simp [slopeBase, Slope.row, Slope.step, bit, Nat.add_mul]; omega
  | up   => simp [slopeBase, Slope.row, Slope.step, bit, Nat.add_mul, Nat.mul_add]; omega
  | down =>
    match j, hj with
    | 0, _ => simp [slopeBase, Slope.row, Slope.step, bit]
    | 1, _ => simp [slopeBase, Slope.row, Slope.step, bit, Nat.add_mul]; omega
    | 2, _ => simp [slopeBase, Slope.row, Slope.step, bit, Nat.add_mul]; omega
    | 3, _ => simp [slopeBase, Slope.row, Slope.step, bit, Nat.add_mul]; omega

private theorem slope_linesIn_linesAt {H x r n v : Nat} (s : Slope)
    (hn : ∀ j, j < 4 → n.testBit (bit H (x + j) (s.row r j)) = true)
    (hv : ∃ i, i < 4 ∧ v.testBit (bit H (x + i) (s.row r i)) = true) :
    (linesIn (s.step H) n).testBit (slopeBase H x r s) = true ∧
    (linesAt (s.step H) v).testBit (slopeBase H x r s) = true := by
  rw [testBit_linesIn, testBit_linesAt]
  obtain ⟨i, hi, hvi⟩ := hv
  have h0 : bit H (x + 0) (s.row r 0) = slopeBase H x r s := by
    simpa using slopeBase_bit (H := H) (x := x) (r := r) s (show 0 < 4 by omega)
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rw [← h0]; exact hn 0 (by omega)
  · simpa [slopeBase_bit s (show 1 < 4 by omega)] using hn 1 (by omega)
  · simpa [slopeBase_bit s (show 2 < 4 by omega)] using hn 2 (by omega)
  · simpa [slopeBase_bit s (show 3 < 4 by omega)] using hn 3 (by omega)
  · match i, hi, hvi with
    | 0, _, h => exact .inl (by rw [← h0]; exact h)
    | 1, _, h => exact .inr (.inl (by simpa [slopeBase_bit s (show 1 < 4 by omega)] using h))
    | 2, _, h => exact .inr (.inr (.inl (by simpa [slopeBase_bit s (show 2 < 4 by omega)] using h)))
    | 3, _, h => exact .inr (.inr (.inr (by simpa [slopeBase_bit s (show 3 < 4 by omega)] using h)))

private theorem linesAt_two_pow_mem_slope {H x r c rc : Nat} (s : Slope)
    (hrc : rc ≤ H)
    (hrow_le : ∀ j, j < 4 → s.row r j ≤ H)
    (h : (linesAt (s.step H) (2 ^ bit H c rc)).testBit (slopeBase H x r s) = true) :
    ∃ j, j < 4 ∧ c = x + j ∧ rc = s.row r j := by
  rw [testBit_linesAt] at h
  rcases h with h0 | h1 | h2 | h3
  · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h0
    have heq : bit H c rc = bit H (x + 0) (s.row r 0) := by
      rw [slopeBase_bit s (show 0 < 4 by omega)]; simpa using h0
    obtain ⟨hc, hr⟩ := (bit_inj hrc (hrow_le 0 (by omega))).1 heq
    exact ⟨0, by omega, hc, hr⟩
  · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h1
    have heq : bit H c rc = bit H (x + 1) (s.row r 1) := by
      rw [slopeBase_bit s (show 1 < 4 by omega)]; simpa using h1
    obtain ⟨hc, hr⟩ := (bit_inj hrc (hrow_le 1 (by omega))).1 heq
    exact ⟨1, by omega, hc, hr⟩
  · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h2
    have heq : bit H c rc = bit H (x + 2) (s.row r 2) := by
      rw [slopeBase_bit s (show 2 < 4 by omega)]; simpa using h2
    obtain ⟨hc, hr⟩ := (bit_inj hrc (hrow_le 2 (by omega))).1 heq
    exact ⟨2, by omega, hc, hr⟩
  · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h3
    have heq : bit H c rc = bit H (x + 3) (s.row r 3) := by
      rw [slopeBase_bit s (show 3 < 4 by omega)]; simpa using h3
    obtain ⟨hc, hr⟩ := (bit_inj hrc (hrow_le 3 (by omega))).1 heq
    exact ⟨3, by omega, hc, hr⟩

private theorem killedLoMask_elim {K d idx : Nat} {cols : Array ColBand2} :
    ∀ pairs, (killedLoMask K d cols pairs).testBit idx = true →
      ∃ a b ba bb, (a, b) ∈ pairs ∧
        oddLoTriggerBit? K a cols = some ba ∧
        oddLoTriggerBit? K b cols = some bb ∧
        (linesAt d (2 ^ ba)).testBit idx = true ∧
        (linesAt d (2 ^ bb)).testBit idx = true := by
  intro pairs
  induction pairs with
  | nil => intro h; simp [killedLoMask] at h
  | cons ab rest ih =>
    rcases ab with ⟨a, b⟩
    intro h
    unfold killedLoMask at h
    cases ha : oddLoTriggerBit? K a cols with
    | none =>
      simp only [ha] at h
      obtain ⟨a', b', ba, bb, hmem, h1, h2, h3, h4⟩ := ih h
      exact ⟨a', b', ba, bb, List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
    | some ba =>
      cases hb : oddLoTriggerBit? K b cols with
      | none =>
        simp only [ha, hb] at h
        obtain ⟨a', b', ba', bb', hmem, h1, h2, h3, h4⟩ := ih h
        exact ⟨a', b', ba', bb', List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
      | some bb =>
        simp only [ha, hb, lor_eq, land_eq, Nat.testBit_or, Nat.testBit_and,
          Bool.or_eq_true, Bool.and_eq_true] at h
        rcases h with hrest | ⟨h1, h2⟩
        · obtain ⟨a', b', ba', bb', hmem, h1, h2, h3, h4⟩ := ih hrest
          exact ⟨a', b', ba', bb', List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
        · exact ⟨a, b, ba, bb, List.mem_cons_self, ha, hb, h1, h2⟩

private theorem killedTopMask_elim {T d idx : Nat} {cols : Array ColBand2} :
    ∀ pairs, (killedTopMask T d cols pairs).testBit idx = true →
      ∃ a b ba bb, (a, b) ∈ pairs ∧
        oddTopTriggerBit? T a cols = some ba ∧
        oddTopTriggerBit? T b cols = some bb ∧
        (linesAt d (2 ^ ba)).testBit idx = true ∧
        (linesAt d (2 ^ bb)).testBit idx = true := by
  intro pairs
  induction pairs with
  | nil => intro h; simp [killedTopMask] at h
  | cons ab rest ih =>
    rcases ab with ⟨a, b⟩
    intro h
    unfold killedTopMask at h
    cases ha : oddTopTriggerBit? T a cols with
    | none =>
      simp only [ha] at h
      obtain ⟨a', b', ba, bb, hmem, h1, h2, h3, h4⟩ := ih h
      exact ⟨a', b', ba, bb, List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
    | some ba =>
      cases hb : oddTopTriggerBit? T b cols with
      | none =>
        simp only [ha, hb] at h
        obtain ⟨a', b', ba', bb', hmem, h1, h2, h3, h4⟩ := ih h
        exact ⟨a', b', ba', bb', List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
      | some bb =>
        simp only [ha, hb, lor_eq, land_eq, Nat.testBit_or, Nat.testBit_and,
          Bool.or_eq_true, Bool.and_eq_true] at h
        rcases h with hrest | ⟨h1, h2⟩
        · obtain ⟨a', b', ba', bb', hmem, h1, h2, h3, h4⟩ := ih hrest
          exact ⟨a', b', ba', bb', List.mem_cons_of_mem _ hmem, h1, h2, h3, h4⟩
        · exact ⟨a, b, ba, bb, List.mem_cons_self, ha, hb, h1, h2⟩

private theorem oddLoTriggerBit_spec {K c ba : Nat} {cols : Array ColBand2}
    (h : oddLoTriggerBit? K c cols = some ba) :
    ∃ (hc : c < cols.size) (r : Nat), cols[c] = .low r ∧ r < K ∧ (K - r) % 2 = 1 ∧ ba = bit (K + 4) c r := by
  unfold oddLoTriggerBit? at h
  split at h
  · next hc =>
    cases hcc : cols[c] with
    | low r =>
      simp only [hcc] at h
      split at h
      · next hcond =>
        simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Option.some.injEq] at hcond h
        exact ⟨hc, r, hcc, hcond.1, hcond.2, h.symm⟩
      · simp at h
    | midLoose | midEven | midEvenShifted | midOdd | midUsed | top _ => simp [hcc] at h
  · simp at h

private theorem oddTopTriggerBit_spec {T c ba : Nat} {cols : Array ColBand2}
    (h : oddTopTriggerBit? T c cols = some ba) :
    ∃ (hc : c < cols.size) (tr : Nat), tr < T + 3 ∧ ba = bit (T + 3) c tr ∧
      ((cols[c] = .midOdd ∨ cols[c] = .midEvenShifted) ∧ tr = 2 ∨
       ∃ tt, cols[c] = .top tt ∧ tt < T ∧ (T - tt) % 2 = 1 ∧ tr = 3 + tt) := by
  unfold oddTopTriggerBit? at h
  split at h
  · next hc =>
    cases hcc : cols[c] with
    | midOdd =>
      simp only [hcc, Option.some.injEq] at h
      exact ⟨hc, 2, by omega, h.symm, .inl ⟨.inl hcc, rfl⟩⟩
    | midEvenShifted =>
      simp only [hcc, Option.some.injEq] at h
      exact ⟨hc, 2, by omega, h.symm, .inl ⟨.inr hcc, rfl⟩⟩
    | top tt =>
      simp only [hcc] at h
      split at h
      · next hcond =>
        simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Option.some.injEq] at hcond h
        exact ⟨hc, 3 + tt, by omega, h.symm, .inr ⟨tt, hcc, hcond.1, hcond.2, rfl⟩⟩
      · simp at h
    | low _ | midLoose | midEven | midUsed => simp [hcc] at h
  · simp at h

private theorem quiet_band2_killed_sound {w K T m : Nat} {p : Player} {b : Board}
    {mineLo oppLo oppTop shifted loose : Nat} {cols : Array ColBand2} {pairs : List (Nat × Nat)}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hb : Fits w (K + 2 * m + T) b)
    (hmineLoK1 : ∀ c, b.Has p c (K - 1) →
      mineLo.testBit (bit (K + 4) c (K - 1)) = true ∨
      (oppLo.testBit (bit (K + 4) c (K - 1)) = true ∧ loose.testBit c = true ∧ shifted.testBit c = false))
    (hoppLo : ∀ c r, r < K → b.Has p.other c r → oppLo.testBit (bit (K + 4) c r) = true)
    (hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
      b.Has p.other c (K + 2 * m + (r - 3)) → oppTop.testBit (bit (T + 3) c r) = true)
    (hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c r →
      (r = K ∧ oppLo.testBit (bit (K + 4) c (K - 1)) = true ∧ loose.testBit c = true) ∨
      (∃ s, r = s + 1 ∧ b.Has p c s))
    (hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p c (K - 1) →
      shifted.testBit c = false → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = true → (r - K) % 2 = 1 → ¬b.Has p.other c r)
    (hmid_odd_K : ∀ c, b.Has p.other c (K - 1) → loose.testBit c = false → ¬b.Has p.other c K)
    (hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b.Has p.other c (K - 1) →
      loose.testBit c = false → shifted.testBit c = false → (r - K) % 2 = 0 → ¬b.Has p.other c r)
    (hpair_lo : ∀ a b_col ra rb, (a, b_col) ∈ pairs →
      oddLoTriggerBit? K a cols = some (bit (K + 4) a ra) →
      oddLoTriggerBit? K b_col cols = some (bit (K + 4) b_col rb) →
      ¬(b.Has p.other a ra ∧ b.Has p.other b_col rb))
    (hpair_top : ∀ a b_col ta tb, (a, b_col) ∈ pairs →
      oddTopTriggerBit? T a cols = some (bit (T + 3) a ta) →
      oddTopTriggerBit? T b_col cols = some (bit (T + 3) b_col tb) →
      ¬(b.Has p.other a (K + 2 * m - 3 + ta) ∧ b.Has p.other b_col (K + 2 * m - 3 + tb)))
    (hp : ¬b.Four w (K + 2 * m + T) p)
    (hql : quietLo2Killed w K mineLo oppLo shifted loose cols pairs = true)
    (hqt : quietTop2Killed w K T mineLo oppLo oppTop shifted loose cols pairs = true) :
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
  have hql' : hit 1 (oppLo ||| looseK) = false ∧
      ∀ s : Slope, linesSubsetKilled (s.step (K + 4)) (oppLo ||| highs) unsupLo
        (killedLoMask K (s.step (K + 4)) cols pairs) = true := by
    simp only [quietLo2Killed, both_iff, Bool.not_eq_true'] at hql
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
  have hqt' : hit 1 (oppTop ||| (fOddTop <<< 2)) = false ∧
      ∀ s : Slope, linesSubsetKilled (s.step (T + 3)) (oppTop ||| lowsTop) unsupTop
        (killedTopMask T (s.step (T + 3)) cols pairs) = true := by
    unfold quietTop2Killed at hqt
    cases h0 : Nat.beq oppTop 0 with
    | false =>
      rw [h0] at hqt
      simp only [quietTop2KilledCore, both_iff, Bool.not_eq_true'] at hqt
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
      · simp [linesSubsetKilled, unsupTop, linesAt]
  have hrowK1 : ∀ c r, K ≤ r → b.Has p.other c r → b.Has p c (K - 1) ∨ b.Has p.other c (K - 1) := by
    intro c r hr hh
    have hlen := has_lt hh
    obtain ⟨q, hq⟩ : ∃ q, b.Has q c (K - 1) :=
      ⟨(b c)[K - 1]'(by omega), List.getElem?_eq_getElem (by omega)⟩
    rcases player_eq_or_eq_other p q with rfl | rfl
    · exact .inl hq
    · exact .inr hq
  have hlooseK_bit : ∀ c, c < w → oppLo.testBit (bit (K + 4) c (K - 1)) = true → loose.testBit c = true →
      looseK.testBit (bit (K + 4) c K) = true := by
    intro c hcw hqbit hlc
    refine testBit_shiftLo2 (by omega) ?_
    simp only [ml, mq, rm, loLo, Nat.testBit_and, Bool.and_eq_true]
    exact ⟨⟨hqbit, (testBit_rowMaskLo2 (by omega) (by omega)).2 ⟨hcw, rfl⟩⟩,
      (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlc⟩⟩
  have hfOddTop_bit : ∀ c r, K ≤ r → r < K + 2 * m → (r - K) % 2 = 1 →
      b.Has p.other c r → fOddTop.testBit (bit (T + 3) c 0) = true := by
    intro c r hr1 hr2 hmod hh
    have hcw := (hb.has hh).1
    simp only [fOddTop, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · cases hsh : shifted.testBit c with
      | false => exact absurd hh (hmid_even c r hr1 hr2 hpK hsh hmod)
      | true =>
        rcases hmineLoK1 c hpK with hmp_bit | ⟨_, _, hsh0⟩
        · right
          simp only [fs, fp, shTop, Nat.testBit_and, Bool.and_eq_true,
            testBit_projectRowK1_2 (Nat.zero_le _), testBit_projectMaskTop (Nat.zero_le _)]
          exact ⟨⟨hcw, trivial, hmp_bit⟩, ⟨hcw, trivial, hsh⟩⟩
        · rw [hsh] at hsh0; simp at hsh0
    · left
      cases hlo : loose.testBit c with
      | true => exact absurd hh (hmid_loose c r hr1 hr2 hqK hlo hmod)
      | false =>
        refine testBit_sub_mask2 ?_ ?_
        · rw [testBit_projectRowK1_2 (Nat.zero_le _)]
          exact ⟨hcw, rfl, hoppLo c (K - 1) (by omega) hqK⟩
        · cases h : loTop.testBit (bit (T + 3) c 0) with
          | false => rfl
          | true =>
            have := (testBit_projectMaskTop (T := T) (mask16 := loose) (w := w) (c := c) (r := 0) (Nat.zero_le _)).1 h
            rw [hlo] at this; simp at this
  have hfMidEvenQ_bit : ∀ c r, K ≤ r → r < K + 2 * m → (r - K) % 2 = 0 →
      b.Has p.other c r → fMidEvenQ.testBit (bit (T + 3) c 0) = true := by
    intro c r hr1 hr2 hmod hh
    have hcw := (hb.has hh).1
    simp only [fMidEvenQ, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · rcases hmineLoK1 c hpK with hmp_bit | ⟨hq_bit, hlo, _⟩
      · left; left; left
        rw [testBit_projectRowK1_2 (Nat.zero_le _)]
        exact ⟨hcw, rfl, hmp_bit⟩
      · left; right
        simp only [fl, fq, loTop, Nat.testBit_and, Bool.and_eq_true,
          testBit_projectRowK1_2 (Nat.zero_le _), testBit_projectMaskTop (Nat.zero_le _)]
        exact ⟨⟨hcw, trivial, hq_bit⟩, ⟨hcw, trivial, hlo⟩⟩
    · cases hlo : loose.testBit c with
      | true =>
        left; right
        simp only [fl, fq, loTop, Nat.testBit_and, Bool.and_eq_true,
          testBit_projectRowK1_2 (Nat.zero_le _), testBit_projectMaskTop (Nat.zero_le _)]
        exact ⟨⟨hcw, trivial, hoppLo c (K - 1) (by omega) hqK⟩, ⟨hcw, trivial, hlo⟩⟩
      | false =>
        cases hsh : shifted.testBit c with
        | false => exact absurd hh (hmid_odd_even c r hr1 hr2 hqK hlo hsh hmod)
        | true =>
          right
          simp only [fqSh, shTop, Nat.testBit_and, Bool.and_eq_true, testBit_projectMaskTop (Nat.zero_le _)]
          refine ⟨?_, ⟨hcw, trivial, hsh⟩⟩
          refine testBit_sub_mask2 ?_ ?_
          · rw [testBit_projectRowK1_2 (Nat.zero_le _)]
            exact ⟨hcw, rfl, hoppLo c (K - 1) (by omega) hqK⟩
          · cases h : loTop.testBit (bit (T + 3) c 0) with
            | false => rfl
            | true =>
              have := (testBit_projectMaskTop (T := T) (mask16 := loose) (w := w) (c := c) (r := 0) (Nat.zero_le _)).1 h
              rw [hlo] at this; simp at this
  have hhighs_bit : ∀ c r, K ≤ r → r ≤ K + 3 → b.Has p.other c r →
      highs.testBit (bit (K + 4) c r) = true := by
    intro c r hr1 hr2 hh
    have hcw := (hb.has hh).1
    have hrm := (testBit_rowMaskLo2 (w := w) (K := K) (c := c) (r := K - 1) (by omega) (by omega)).2 ⟨hcw, rfl⟩
    simp only [highs, Nat.testBit_or, Bool.or_eq_true]
    rcases hrowK1 c r hr1 hh with hpK | hqK
    · rcases hmineLoK1 c hpK with hmp_bit | ⟨hq_bit, hlo, hsh0⟩
      · have hmp : mp.testBit (bit (K + 4) c (K - 1)) = true := by
          simp only [mp, rm, Nat.testBit_and, Bool.and_eq_true]; exact ⟨hmp_bit, hrm⟩
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr]; left; left; left; left; left; left; left; left
          exact testBit_shiftLo2 (by omega) (by simpa [show K - 1 = K - 1 from rfl] using hmp)
        · rw [hr] at hh ⊢
          cases hsh : shifted.testBit c with
          | false => exact absurd hh (hmid_even c (K + 1) (by omega) (by omega) hpK hsh (by omega))
          | true =>
            left; left; left; left; left; left; right
            refine testBit_shiftLo2 (by omega) ?_
            simp only [ms, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 1 - 2 = K - 1 by omega]
            exact ⟨hmp, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
        · rw [hr]; left; left; left; left; left; left; left; right
          exact testBit_shiftLo2 (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hmp)
        · rw [hr] at hh ⊢
          cases hsh : shifted.testBit c with
          | false => exact absurd hh (hmid_even c (K + 3) (by omega) (by omega) hpK hsh (by omega))
          | true =>
            left; left; left; left; left; right
            refine testBit_shiftLo2 (by omega) ?_
            simp only [ms, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 3 - 4 = K - 1 by omega]
            exact ⟨hmp, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
      · have hml : ml.testBit (bit (K + 4) c (K - 1)) = true := by
          simp only [ml, mq, rm, loLo, Nat.testBit_and, Bool.and_eq_true]
          exact ⟨⟨hq_bit, hrm⟩, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlo⟩⟩
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr]; left; left; left; left; right
          exact hlooseK_bit c hcw hq_bit hlo
        · rw [hr] at hh; exact absurd hh (hmid_even c (K + 1) (by omega) (by omega) hpK hsh0 (by omega))
        · rw [hr]; left; left; left; right
          exact testBit_shiftLo2 (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hml)
        · rw [hr] at hh; exact absurd hh (hmid_even c (K + 3) (by omega) (by omega) hpK hsh0 (by omega))
    · have hmq : mq.testBit (bit (K + 4) c (K - 1)) = true := by
        simp only [mq, rm, Nat.testBit_and, Bool.and_eq_true]
        exact ⟨hoppLo c (K - 1) (by omega) hqK, hrm⟩
      cases hlo : loose.testBit c with
      | true =>
        have hml : ml.testBit (bit (K + 4) c (K - 1)) = true := by
          simp only [ml, loLo, Nat.testBit_and, Bool.and_eq_true]
          exact ⟨hmq, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hlo⟩⟩
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr]; left; left; left; left; right
          exact hlooseK_bit c hcw (hoppLo c (K - 1) (by omega) hqK) hlo
        · rw [hr] at hh; exact absurd hh (hmid_loose c (K + 1) (by omega) (by omega) hqK hlo (by omega))
        · rw [hr]; left; left; left; right
          exact testBit_shiftLo2 (by omega) (by simpa [show K + 2 - 3 = K - 1 by omega] using hml)
        · rw [hr] at hh; exact absurd hh (hmid_loose c (K + 3) (by omega) (by omega) hqK hlo (by omega))
      | false =>
        have hmqnl : mqNonLoose.testBit (bit (K + 4) c (K - 1)) = true := by
          refine testBit_sub_mask2 hmq ?_
          cases h : loLo.testBit (bit (K + 4) c (K - 1)) with
          | false => rfl
          | true =>
            have := (testBit_colRowK1Lo2 (K := K) (mask16 := loose) (w := w) (c := c) (r := K - 1) (by omega) (by omega)).1 h
            rw [hlo] at this; simp at this
        have hcases : r = K ∨ r = K + 1 ∨ r = K + 2 ∨ r = K + 3 := by omega
        rcases hcases with hr | hr | hr | hr
        · rw [hr] at hh; exact absurd hh (hmid_odd_K c hqK hlo)
        · rw [hr]; left; left; right
          exact testBit_shiftLo2 (by omega) (by simpa [show K + 1 - 2 = K - 1 by omega] using hmqnl)
        · rw [hr] at hh ⊢
          cases hsh : shifted.testBit c with
          | false => exact absurd hh (hmid_odd_even c (K + 2) (by omega) (by omega) hqK hlo hsh (by omega))
          | true =>
            right
            refine testBit_shiftLo2 (by omega) ?_
            simp only [mqSh, shLo, Nat.testBit_and, Bool.and_eq_true, show K + 2 - 3 = K - 1 by omega]
            exact ⟨hmqnl, (testBit_colRowK1Lo2 (by omega) (by omega)).2 ⟨hcw, rfl, hsh⟩⟩
        · rw [hr]; left; right
          exact testBit_shiftLo2 (by omega) (by simpa [show K + 3 - 4 = K - 1 by omega] using hmqnl)
  rw [four_iff_line hb]
  rintro (⟨x, r, h4⟩ | ⟨s, x, r, h4⟩)
  · by_cases hlow : r + 3 ≤ K
    · have hcell : ∀ j, j < 4 → (oppLo ||| looseK).testBit (bit (K + 4) x (r + j)) = true := by
        intro j hj
        have hhas := h4 j hj
        rw [Nat.testBit_or, Bool.or_eq_true]
        by_cases hlt : r + j < K
        · exact .inl (hoppLo x (r + j) hlt hhas)
        · have heq : r + j = K := by omega
          rw [heq] at hhas ⊢
          rcases hmid_above x K (Nat.le_refl _) (by omega) hhas with ⟨_, hqbit, hlo⟩ | ⟨s', hs', hps'⟩
          · exact .inr (hlooseK_bit x (hb.has hhas).1 hqbit hlo)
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
                exact testBit_shiftTop2 (hfOddTop_bit x (r + j) (by omega) (by omega) (by omega) hhas)
            have hstep : ∀ j, bit (T + 3) x (r + j - (K + 2 * m - 3)) =
                bit (T + 3) x (r - (K + 2 * m - 3)) + j := fun j => by simp [bit]; omega
            have : hit 1 (oppTop ||| (fOddTop <<< 2)) = true := hit_iff.2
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
      · have ⟨hin, hat⟩ := slope_linesIn_linesAt (H := K + 4) (x := x) (r := r)
          (n := oppLo ||| highs) (v := unsupLo) s
          (fun j hj => by
            have hle := s.row_le (r := r) hj hi
            have hhas := h4 j hj
            rw [Nat.testBit_or, Bool.or_eq_true]
            by_cases hjk : s.row r j < K
            · exact .inl (hoppLo _ _ hjk hhas)
            · exact .inr (hhighs_bit (x + j) (s.row r j) (by omega) (by omega) hhas))
          ⟨i, hi, by
            simp only [unsupLo, Nat.testBit_or, Bool.or_eq_true]
            by_cases hik : s.row r i < K
            · left
              rw [Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true,
                testBit_rows (by omega) (by omega)]
              refine ⟨hoppLo _ _ hik (h4 i hi), ?_⟩
              cases hr0 : s.row r i with
              | zero => exact .inr ⟨(hb.has (h4 i hi)).1, by omega⟩
              | succ s' =>
                left
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq, bit_up, Nat.add_sub_cancel]
                refine ⟨by omega, ?_⟩
                have hlen := has_lt (h4 i hi)
                obtain ⟨q, hq⟩ : ∃ q, b.Has q (x + i) s' :=
                  ⟨(b (x + i))[s']'(by omega), List.getElem?_eq_getElem (by omega)⟩
                rcases player_eq_or_eq_other p q with rfl | rfl
                · exact absurd ⟨s', hr0, hq⟩ hno
                · exact hoppLo _ _ (by omega) hq
            · right
              have heq : s.row r i = K := by omega
              rw [heq]
              have hhas := h4 i hi
              rw [heq] at hhas
              rcases hmid_above (x + i) K (Nat.le_refl _) (by omega) hhas with ⟨_, hqbit, hlo⟩ | ⟨s', hs', hps'⟩
              · exact hlooseK_bit (x + i) (hb.has hhas).1 hqbit hlo
              · exact absurd ⟨s', by omega, hps'⟩ hno⟩
        have hkill := linesSubsetKilled_spec (hql'.2 s) hin hat
        obtain ⟨a, b_col, ba, bb, hmem, ha_trig, hb_trig, hka, hkb⟩ := killedLoMask_elim pairs hkill
        obtain ⟨_, ra, _, hraK, _, rfl⟩ := oddLoTriggerBit_spec ha_trig
        obtain ⟨_, rb, _, hrbK, _, rfl⟩ := oddLoTriggerBit_spec hb_trig
        have hrow_le : ∀ j, j < 4 → s.row r j ≤ K + 4 := fun j hj => by
          have := s.row_le (r := r) hj hi; omega
        obtain ⟨ja, hja, ha_eq, hra_eq⟩ := linesAt_two_pow_mem_slope s (by omega) hrow_le hka
        obtain ⟨jb, hjb, hb_eq, hrb_eq⟩ := linesAt_two_pow_mem_slope s (by omega) hrow_le hkb
        have hhasa : b.Has p.other a ra := by rw [ha_eq, hra_eq]; exact h4 ja hja
        have hhasb : b.Has p.other b_col rb := by rw [hb_eq, hrb_eq]; exact h4 jb hjb
        exact hpair_lo a b_col ra rb hmem ha_trig hb_trig ⟨hhasa, hhasb⟩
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
        have ⟨hin, hat⟩ := slope_linesIn_linesAt (H := T + 3) (x := x) (r := r0)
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
                exact testBit_shiftTop2 (hfMidEvenQ_bit (x + j) (s.row r j) (by omega) (by omega) (by omega) hhas)
              · rw [hb2]; right
                exact testBit_shiftTop2 (hfOddTop_bit (x + j) (s.row r j) (by omega) (by omega) (by omega) hhas))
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
              exact testBit_shiftTop2 (hfOddTop_bit (x + i) (s.row r i - 1) (by omega) (by omega) (by omega) hq_other)⟩
        have hkill := linesSubsetKilled_spec (hqt'.2 s) hin hat
        obtain ⟨a, b_col, ba, bb, hmem, ha_trig, hb_trig, hka, hkb⟩ := killedTopMask_elim pairs hkill
        obtain ⟨_, ta, hta, rfl, _⟩ := oddTopTriggerBit_spec ha_trig
        obtain ⟨_, tb, htb, rfl, _⟩ := oddTopTriggerBit_spec hb_trig
        have hadd : (T + 3) + (K + 2 * m - 3) = K + 2 * m + T := by
          have : 3 ≤ K + 2 * m := Nat.le_add_left_of_le (Nat.le_trans (by decide : 3 ≤ 4) (Nat.mul_le_mul_left 2 hm))
          calc (T + 3) + (K + 2 * m - 3)
              = T + (3 + (K + 2 * m - 3)) := Nat.add_assoc T 3 _
            _ = T + (K + 2 * m) := by rw [Nat.add_comm 3, Nat.sub_add_cancel this]
            _ = K + 2 * m + T := Nat.add_comm T _
        have hrow_le : ∀ j, j < 4 → s.row r0 j ≤ T + 3 := fun j hj => by
          have hfx := (hb.has (h4 j hj)).2
          rw [hrow_shift j hj]
          exact Nat.sub_le_of_le_add (by rw [hadd]; exact Nat.le_of_lt hfx)
        obtain ⟨ja, hja, ha_eq, hta_eq⟩ := linesAt_two_pow_mem_slope s (Nat.le_of_lt hta) hrow_le hka
        obtain ⟨jb, hjb, hb_eq, htb_eq⟩ := linesAt_two_pow_mem_slope s (Nat.le_of_lt htb) hrow_le hkb
        have hhasa : b.Has p.other a (K + 2 * m - 3 + ta) := by
          have hge := s.row_ge (r := r) hja hi
          have hle_ja : K + 2 * m - 3 ≤ s.row r ja :=
            Nat.le_trans (Nat.sub_le_sub_right htop_i 3) (Nat.sub_le_of_le_add hge)
          have heq : K + 2 * m - 3 + ta = s.row r ja := by
            rw [hta_eq, hrow_shift ja hja, Nat.add_sub_of_le hle_ja]
          rw [ha_eq, heq]; exact h4 ja hja
        have hhasb : b.Has p.other b_col (K + 2 * m - 3 + tb) := by
          have hge := s.row_ge (r := r) hjb hi
          have hle_jb : K + 2 * m - 3 ≤ s.row r jb :=
            Nat.le_trans (Nat.sub_le_sub_right htop_i 3) (Nat.sub_le_of_le_add hge)
          have heq : K + 2 * m - 3 + tb = s.row r jb := by
            rw [htb_eq, hrow_shift jb hjb, Nat.add_sub_of_le hle_jb]
          rw [hb_eq, heq]; exact h4 jb hjb
        exact hpair_top a b_col ta tb hmem ha_trig hb_trig ⟨hhasa, hhasb⟩

/-! ## `baseInverse2_sound` (Unified `TopClaimEven2` + `BandBaseInverse2`) -/

private theorem testBit_colLoStepBits_ne_col {K n c r : Nat} (hne : n ≠ c) (hr : r ≤ K + 4) :
    ∀ fuel s, (colLoStepBits K n fuel s).testBit (bit (K + 4) c r) = false := by
  intro fuel
  induction fuel with
  | zero => intro _; simp [colLoStepBits]
  | succ fuel ih =>
    intro s
    unfold colLoStepBits
    by_cases hs : s < K
    · rw [ite_eq_left hs, lor_eq, Nat.testBit_or, Nat.testBit_two_pow,
        decide_eq_false (by intro heq; exact hne ((bit_inj (by omega) hr).1 heq).1),
        Bool.false_or]
      exact ih (s + 2)
    · rw [ite_eq_right hs]; simp

private theorem testBit_colLoStepBits_k1_false {K c : Nat} (hK : 2 ≤ K) :
    ∀ fuel s, (K - 1 - s) % 2 = 1 →
      (colLoStepBits K c fuel s).testBit (bit (K + 4) c (K - 1)) = false := by
  intro fuel
  induction fuel with
  | zero => intro _ _; simp [colLoStepBits]
  | succ fuel ih =>
    intro s hs
    unfold colLoStepBits
    by_cases hsK : s < K
    · rw [ite_eq_left hsK, lor_eq, Nat.testBit_or, Nat.testBit_two_pow,
        decide_eq_false (by intro heq; have := (bit_inj (by omega) (by omega)).1 heq; omega),
        Bool.false_or]
      by_cases hs2 : s + 2 < K
      · exact ih (s + 2) (by omega)
      · cases fuel with
        | zero => simp [colLoStepBits]
        | succ _ => unfold colLoStepBits; rw [ite_eq_right hs2]; simp
    · rw [ite_eq_right hsK]; simp

private theorem testBit_biOppLoFill_k1_false {K c : Nat} {cols : Array ColBand2}
    (hK : 2 ≤ K)
    (hlow_lt : ∀ i (hi : i < cols.size) r, cols[i] = .low r → r < K)
    (hc_no : ∀ (hc : c < cols.size) r, cols[c] = .low r → r + 1 < K) :
    ∀ n, (biOppLoFill K cols n).testBit (bit (K + 4) c (K - 1)) = false := by
  intro n
  induction n with
  | zero => simp [biOppLoFill]
  | succ n ih =>
    unfold biOppLoFill
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn]
      cases hcn : cols[n] with
      | low r0 =>
        dsimp only
        have hr0K := hlow_lt n hn r0 hcn
        by_cases e : n = c
        · subst e
          have hr0_lt := hc_no hn r0 hcn
          by_cases hpar : (K - r0) % 2 = 0
          · have hcond : ((K - r0) % 2 == 0) = true := beq_iff_eq.2 hpar
            simp only [hcond, ↓reduceIte, lor_eq, Nat.testBit_or, ih,
              testBit_colLoStepBits_k1_false hK K r0 (by omega), Bool.or_self]
          · have hcond : ((K - r0) % 2 == 0) = false := beq_false_of_ne hpar
            have hne1 : bit (K + 4) n r0 ≠ bit (K + 4) n (K - 1) := by
              intro heq; have := (bit_inj (by omega) (by omega)).1 heq; omega
            simp only [hcond, Bool.false_eq_true, ↓reduceIte, ite_eq_left hr0_lt,
              lor_eq, Nat.testBit_or, ih, Nat.testBit_two_pow,
              decide_eq_false hne1, testBit_colLoStepBits_k1_false hK K (r0 + 1) (by omega),
              Bool.or_self]
        · have hne_col := testBit_colLoStepBits_ne_col (K := K) (r := K - 1) e (by omega)
          by_cases hpar : (K - r0) % 2 = 0
          · have hcond : ((K - r0) % 2 == 0) = true := beq_iff_eq.2 hpar
            simp only [hcond, ↓reduceIte, lor_eq, Nat.testBit_or, ih, hne_col K r0, Bool.or_self]
          · have hcond : ((K - r0) % 2 == 0) = false := beq_false_of_ne hpar
            have hne1 : bit (K + 4) n r0 ≠ bit (K + 4) c (K - 1) := by
              intro heq; exact e ((bit_inj (by omega) (by omega)).1 heq).1
            simp only [hcond, Bool.false_eq_true, ↓reduceIte]
            by_cases hlt : r0 + 1 < K
            · simp only [ite_eq_left hlt, lor_eq, Nat.testBit_or, ih, Nat.testBit_two_pow,
                decide_eq_false hne1, hne_col K (r0 + 1), Bool.or_self]
            · simp only [ite_eq_right hlt, lor_eq, Nat.testBit_or, ih, Nat.testBit_two_pow,
                decide_eq_false hne1, Bool.or_self]
      | _ => exact ih
    · rw [dite_eq_right hn]; exact ih

private theorem testBit_colLoStepBits {K c : Nat} :
    ∀ fuel r0 r, r0 ≤ r → r < K → (r - r0) % 2 = 0 → r < r0 + 2 * fuel →
      (colLoStepBits K c fuel r0).testBit (bit (K + 4) c r) = true := by
  intro fuel
  induction fuel with
  | zero => intro r0 r h1 _ _ h4; omega
  | succ fuel ih =>
    intro r0 r h1 h2 h3 h4
    unfold colLoStepBits
    rw [ite_eq_left (by omega : r0 < K), lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases hEq : r = r0
    · subst hEq; left; rw [Nat.testBit_two_pow, decide_eq_true_eq]
    · right
      exact ih (r0 + 2) r (by omega) h2 (by omega) (by omega)

private theorem testBit_biMineLoFill {K : Nat} {cols : Array ColBand2} :
    ∀ n c r, c < n → (hc : c < cols.size) →
      (∃ r0, cols[c] = .low r0 ∧ r0 < r ∧ r < K ∧
        (((K - r0) % 2 = 0 ∧ (r - r0) % 2 = 1) ∨
         ((K - r0) % 2 = 1 ∧ r0 + 1 < K ∧ (r - r0) % 2 = 0))) →
      (biMineLoFill K cols n).testBit (bit (K + 4) c r) = true := by
  intro n
  induction n with
  | zero => intro c _ hcn; omega
  | succ n ih =>
    intro c r hcn hc hspec
    unfold biMineLoFill
    by_cases heq : c = n
    · subst heq
      rw [dite_eq_left hc]
      obtain ⟨r0, hcr, hr0, hrK, hcase⟩ := hspec
      rw [hcr]
      rcases hcase with ⟨hev, hmod⟩ | ⟨hodd, hlt, hmod⟩
      · have hcond : ((K - r0) % 2 == 0) = true := beq_iff_eq.2 hev
        simp only [hcond, ↓reduceIte, lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact testBit_colLoStepBits K (r0 + 1) r (by omega) hrK (by omega) (by omega)
      · have hcond : ((K - r0) % 2 == 0) = false := beq_false_of_ne (by omega)
        simp only [hcond, Bool.false_eq_true, ↓reduceIte, ite_eq_left hlt, lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact testBit_colLoStepBits K (r0 + 2) r (by omega) hrK (by omega) (by omega)
    · have hlt : c < n := by omega
      have hih := ih c r hlt hc hspec
      by_cases hn : n < cols.size
      · rw [dite_eq_left hn]
        cases cols[n] with
        | low r0 =>
          dsimp only
          split
          · rw [lor_eq, Nat.testBit_or, hih]; rfl
          · split
            · rw [lor_eq, Nat.testBit_or, hih]; rfl
            · exact hih
        | _ => exact hih
      · rw [dite_eq_right hn]; exact hih

private theorem testBit_biOppLoFill {K : Nat} {cols : Array ColBand2} :
    ∀ n c r, c < n → (hc : c < cols.size) →
      (∃ r0, cols[c] = .low r0 ∧ r0 ≤ r ∧ r < K ∧
        (((K - r0) % 2 = 0 ∧ (r - r0) % 2 = 0) ∨
         ((K - r0) % 2 = 1 ∧ (r = r0 ∨ (r0 < r ∧ (r - r0) % 2 = 1))))) →
      (biOppLoFill K cols n).testBit (bit (K + 4) c r) = true := by
  intro n
  induction n with
  | zero => intro c _ hcn; omega
  | succ n ih =>
    intro c r hcn hc hspec
    unfold biOppLoFill
    by_cases heq : c = n
    · subst heq
      rw [dite_eq_left hc]
      obtain ⟨r0, hcr, hr0, hrK, hcase⟩ := hspec
      rw [hcr]
      rcases hcase with ⟨hev, hmod⟩ | ⟨hodd, hr_or⟩
      · have hcond : ((K - r0) % 2 == 0) = true := beq_iff_eq.2 hev
        simp only [hcond, ↓reduceIte, lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact testBit_colLoStepBits K r0 r hr0 hrK hmod (by omega)
      · have hcond : ((K - r0) % 2 == 0) = false := beq_false_of_ne (by omega)
        simp only [hcond, Bool.false_eq_true, ↓reduceIte]
        by_cases hlt : r0 + 1 < K
        · rw [ite_eq_left hlt, lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true]
          rcases hr_or with rfl | ⟨hgt, hmod⟩
          · left; right; rw [Nat.testBit_two_pow, decide_eq_true_eq]
          · right; exact testBit_colLoStepBits K (r0 + 1) r (by omega) hrK (by omega) (by omega)
        · rw [ite_eq_right hlt, lor_eq, Nat.testBit_or, Bool.or_eq_true]
          rcases hr_or with rfl | ⟨hgt, _⟩
          · right; rw [Nat.testBit_two_pow, decide_eq_true_eq]
          · omega
    · have hlt : c < n := by omega
      have hih := ih c r hlt hc hspec
      by_cases hn : n < cols.size
      · rw [dite_eq_left hn]
        cases cols[n] with
        | low r0 =>
          dsimp only
          split
          · rw [lor_eq, Nat.testBit_or, hih]; rfl
          · split
            · rw [lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, hih]; rfl
            · rw [lor_eq, Nat.testBit_or, hih]; rfl
        | _ => exact hih
      · rw [dite_eq_right hn]; exact hih

private theorem testBit_colEvenBits_band2 {T c : Nat} :
    ∀ fuel t0 t, t0 ≤ t → t < T → (t - t0) % 2 = 0 → t < t0 + 2 * fuel →
      (colEvenBits T c fuel t0).testBit (bit (T + 3) c (3 + t)) = true := by
  intro fuel
  induction fuel with
  | zero => intro t0 t h1 _ _ h4; omega
  | succ fuel ih =>
    intro t0 t h1 h2 h3 h4
    unfold colEvenBits
    rw [ite_eq_left (by omega : t0 < T), lor_eq, Nat.testBit_or, Bool.or_eq_true]
    by_cases hEq : t = t0
    · subst hEq; left; rw [Nat.testBit_two_pow, decide_eq_true_eq]
    · right; exact ih (t0 + 2) t (by omega) h2 (by omega) (by omega)

private theorem testBit_biOppTopFill {T : Nat} {cols : Array ColBand2} :
    ∀ n c t, c < n → (hc : c < cols.size) → t < T →
      (match cols[c] with
       | .top tt =>
         tt ≤ t ∧
         (((T - tt) % 2 = 0 ∧ (t - tt) % 2 = 0) ∨
          ((T - tt) % 2 = 1 ∧ (t = tt ∨ (tt < t ∧ (t - tt) % 2 = 1))))
       | _ => t % 2 = 0) →
      (biOppTopFill T cols n).testBit (bit (T + 3) c (3 + t)) = true := by
  intro n
  induction n with
  | zero => intro c _ hcn; omega
  | succ n ih =>
    intro c t hcn hc htT hspec
    unfold biOppTopFill
    by_cases heq : c = n
    · subst heq
      rw [dite_eq_left hc]
      cases hcc : cols[c] with
      | top tt =>
        simp only [hcc] at hspec ⊢
        rcases hspec with ⟨htt, ⟨hev, hmod⟩ | ⟨hodd, ht_or⟩⟩
        · have hcond : ((T - tt) % 2 == 0) = true := beq_iff_eq.2 hev
          simp only [hcond, ↓reduceIte, lor_eq, Nat.testBit_or, Bool.or_eq_true]
          right
          exact testBit_colEvenBits_band2 T tt t htt htT hmod (by omega)
        · have hcond : ((T - tt) % 2 == 0) = false := beq_false_of_ne (by omega)
          simp only [hcond, Bool.false_eq_true, ↓reduceIte, lor_eq, Nat.testBit_or, Bool.or_eq_true]
          rcases ht_or with rfl | ⟨hgt, hmod⟩
          · left; right; rw [Nat.testBit_two_pow, decide_eq_true_eq]
          · right; exact testBit_colEvenBits_band2 T (tt + 1) t (by omega) htT (by omega) (by omega)
      | _ =>
        simp only [hcc] at hspec ⊢
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]
        right
        exact testBit_colEvenBits_band2 T 0 t (Nat.zero_le _) htT (by omega) (by omega)
    · have hlt : c < n := by omega
      have hih := ih c t hlt hc htT hspec
      by_cases hn : n < cols.size
      · rw [dite_eq_left hn]
        cases cols[n] with
        | top tt =>
          dsimp only
          split
          · rw [lor_eq, Nat.testBit_or, hih]; rfl
          · rw [lor_eq, lor_eq, Nat.testBit_or, Nat.testBit_or, hih]; rfl
        | _ => rw [lor_eq, Nat.testBit_or, hih]; rfl
      · rw [dite_eq_right hn]; exact hih

private theorem testBit_biShiftedFill {cols : Array ColBand2} :
    ∀ n c, (biShiftedFill cols n).testBit c = true ↔
      ∃ (hc : c < cols.size), c < n ∧ (cols[c] = .midOdd ∨ cols[c] = .midEvenShifted) := by
  intro n
  induction n with
  | zero => intro c; simp [biShiftedFill]
  | succ n ih =>
    intro c
    unfold biShiftedFill
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn]
      cases hcn : cols[n] with
      | midOdd | midEvenShifted =>
        dsimp only
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_two_pow, decide_eq_true_eq]
        constructor
        · rintro (⟨hc, hlt, hm⟩ | rfl)
          · exact ⟨hc, by omega, hm⟩
          · exact ⟨hn, by omega, by simp [hcn]⟩
        · rintro ⟨hc, hlt, hm⟩
          by_cases e : c = n
          · exact .inr e.symm
          · exact .inl ⟨hc, by omega, hm⟩
      | _ =>
        dsimp only; rw [ih]
        constructor
        · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩
        · rintro ⟨hc, hlt, hm⟩
          by_cases e : c = n
          · subst e; rw [hcn] at hm; rcases hm with h | h <;> cases h
          · exact ⟨hc, by omega, hm⟩
    · rw [dite_eq_right hn, ih]
      constructor
      · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩
      · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩

private theorem testBit_biLooseFill {K : Nat} {cols : Array ColBand2} :
    ∀ n c, (biLooseFill K cols n).testBit c = true ↔
      ∃ (hc : c < cols.size), c < n ∧ (cols[c] = .midLoose ∨ ∃ r, cols[c] = .low r ∧ r + 1 = K) := by
  intro n
  induction n with
  | zero => intro c; simp [biLooseFill]
  | succ n ih =>
    intro c
    unfold biLooseFill
    by_cases hn : n < cols.size
    · rw [dite_eq_left hn]
      cases hcn : cols[n] with
      | midLoose =>
        dsimp only
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_two_pow, decide_eq_true_eq]
        constructor
        · rintro (⟨hc, hlt, hm⟩ | rfl)
          · exact ⟨hc, by omega, hm⟩
          · exact ⟨hn, by omega, .inl hcn⟩
        · rintro ⟨hc, hlt, hm⟩
          by_cases e : c = n
          · exact .inr e.symm
          · exact .inl ⟨hc, by omega, hm⟩
      | low r =>
        dsimp only
        by_cases hrK : r + 1 = K
        · rw [ite_eq_left (by simp [hrK]), lor_eq, Nat.testBit_or, Bool.or_eq_true, ih,
            Nat.testBit_two_pow, decide_eq_true_eq]
          constructor
          · rintro (⟨hc, hlt, hm⟩ | rfl)
            · exact ⟨hc, by omega, hm⟩
            · exact ⟨hn, by omega, .inr ⟨r, hcn, hrK⟩⟩
          · rintro ⟨hc, hlt, hm⟩
            by_cases e : c = n
            · exact .inr e.symm
            · exact .inl ⟨hc, by omega, hm⟩
        · rw [ite_eq_right (by simp [hrK]), ih]
          constructor
          · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩
          · rintro ⟨hc, hlt, hm⟩
            by_cases e : c = n
            · subst e; rw [hcn] at hm
              rcases hm with h | ⟨r', h, hK'⟩
              · cases h
              · cases h; exact absurd hK' hrK
            · exact ⟨hc, by omega, hm⟩
      | _ =>
        dsimp only; rw [ih]
        constructor
        · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩
        · rintro ⟨hc, hlt, hm⟩
          by_cases e : c = n
          · subst e; rw [hcn] at hm
            rcases hm with h | ⟨_, h, _⟩ <;> cases h
          · exact ⟨hc, by omega, hm⟩
    · rw [dite_eq_right hn, ih]
      constructor
      · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩
      · rintro ⟨hc, hlt, hm⟩; exact ⟨hc, by omega, hm⟩

private theorem checkPairsAux_spec {w K T loose : Nat} {cols : Array ColBand2} :
    ∀ pairs used pmask,
      checkPairsAux w K T loose cols used pairs = some pmask →
      (∀ c, pmask.testBit c = true ↔
        used.testBit c = true ∨ ∃ ab ∈ pairs, ab.1 = c ∨ ab.2 = c) ∧
      (∀ a b_col, (a, b_col) ∈ pairs →
        a < w ∧ b_col < w ∧ a ≠ b_col ∧
        used.testBit a = false ∧ used.testBit b_col = false ∧
        ∃ (ha : a < cols.size) (hb : b_col < cols.size),
          isOddBandCol K T loose a cols[a] = true ∧
          isOddBandCol K T loose b_col cols[b_col] = true) ∧
      (∀ c, (∃ ab ∈ pairs, ab.1 = c ∨ ab.2 = c) →
        ∀ p1 p2, p1 ∈ pairs → p2 ∈ pairs →
          (p1.1 = c ∨ p1.2 = c) → (p2.1 = c ∨ p2.2 = c) → p1 = p2) := by
  intro pairs
  induction pairs with
  | nil =>
    intro used pmask h
    simp only [checkPairsAux, Option.some.injEq] at h
    subst h
    refine ⟨fun c => by simp, fun _ _ hm => by simp at hm, fun _ ⟨_, hm, _⟩ => by simp at hm⟩
  | cons ab rest ih =>
    rcases ab with ⟨a, b_col⟩
    intro used pmask h
    unfold checkPairsAux at h
    split at h
    · next ha =>
      split at h
      · next hb =>
        split at h
        · next hcond =>
          split at h
          · next ha' =>
            split at h
            · next hb' =>
              split at h
              · next hodd =>
                simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, Bool.not_eq_true'] at hcond hodd
                obtain ⟨⟨hne, hua⟩, hub⟩ := hcond
                obtain ⟨hoa, hob⟩ := hodd
                let used' := used |. 2 ^ a |. 2 ^ b_col
                have hused' : ∀ c, used'.testBit c = true ↔ used.testBit c = true ∨ c = a ∨ c = b_col := by
                  intro c
                  simp only [used', lor_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
                  constructor
                  · rintro ((h1 | h2) | h3)
                    · exact .inl h1
                    · exact .inr (.inl h2.symm)
                    · exact .inr (.inr h3.symm)
                  · rintro (h1 | rfl | rfl)
                    · exact .inl (.inl h1)
                    · exact .inl (.inr rfl)
                    · exact .inr rfl
                obtain ⟨hmask, hmem, huniq⟩ := ih used' pmask h
                have hnot_rest_a : ∀ p ∈ rest, p.1 ≠ a ∧ p.2 ≠ a := by
                  intro ⟨x, y⟩ hxy
                  have hspec := hmem x y hxy
                  have ha_in : used'.testBit a = true := (hused' a).2 (.inr (.inl rfl))
                  exact ⟨fun e => (by dsimp only at e; subst x; rw [hspec.2.2.2.1] at ha_in; cases ha_in),
                         fun e => (by dsimp only at e; subst y; rw [hspec.2.2.2.2.1] at ha_in; cases ha_in)⟩
                have hnot_rest_b : ∀ p ∈ rest, p.1 ≠ b_col ∧ p.2 ≠ b_col := by
                  intro ⟨x, y⟩ hxy
                  have hspec := hmem x y hxy
                  have hb_in : used'.testBit b_col = true := (hused' b_col).2 (.inr (.inr rfl))
                  exact ⟨fun e => (by dsimp only at e; subst x; rw [hspec.2.2.2.1] at hb_in; cases hb_in),
                         fun e => (by dsimp only at e; subst y; rw [hspec.2.2.2.2.1] at hb_in; cases hb_in)⟩
                refine ⟨?_, ?_, ?_⟩
                · intro c
                  rw [hmask c, hused' c]
                  constructor
                  · rintro ((hu | ha_eq | hb_eq) | ⟨p, hp, hc⟩)
                    · exact .inl hu
                    · exact .inr ⟨(a, b_col), List.mem_cons_self, .inl ha_eq.symm⟩
                    · exact .inr ⟨(a, b_col), List.mem_cons_self, .inr hb_eq.symm⟩
                    · exact .inr ⟨p, List.mem_cons_of_mem _ hp, hc⟩
                  · rintro (hu | ⟨p, hp, hc⟩)
                    · exact .inl (.inl hu)
                    · rcases List.mem_cons.1 hp with rfl | hp'
                      · rcases hc with rfl | rfl
                        · exact .inl (.inr (.inl rfl))
                        · exact .inl (.inr (.inr rfl))
                      · exact .inr ⟨p, hp', hc⟩
                · intro x y hxy
                  rcases List.mem_cons.1 hxy with hEq | hxy'
                  · injection hEq with h1 h2; subst h1; subst h2
                    exact ⟨ha, hb, hne, hua, hub, ha', hb', hoa, hob⟩
                  · have hs := hmem x y hxy'
                    have hx0 : used.testBit x = false := by
                      cases hx : used.testBit x
                      · rfl
                      · have := (hused' x).2 (.inl hx); rw [hs.2.2.2.1] at this; cases this
                    have hy0 : used.testBit y = false := by
                      cases hy : used.testBit y
                      · rfl
                      · have := (hused' y).2 (.inl hy); rw [hs.2.2.2.2.1] at this; cases this
                    exact ⟨hs.1, hs.2.1, hs.2.2.1, hx0, hy0, hs.2.2.2.2.2⟩
                · intro c _ p1 p2 hp1 hp2 hc1 hc2
                  rcases List.mem_cons.1 hp1 with rfl | hp1' <;> rcases List.mem_cons.1 hp2 with rfl | hp2'
                  · rfl
                  · rcases hc1 with rfl | rfl
                    · rcases hc2 with h | h
                      · exact absurd h (hnot_rest_a p2 hp2').1
                      · exact absurd h (hnot_rest_a p2 hp2').2
                    · rcases hc2 with h | h
                      · exact absurd h (hnot_rest_b p2 hp2').1
                      · exact absurd h (hnot_rest_b p2 hp2').2
                  · rcases hc2 with rfl | rfl
                    · rcases hc1 with h | h
                      · exact absurd h (hnot_rest_a p1 hp1').1
                      · exact absurd h (hnot_rest_a p1 hp1').2
                    · rcases hc1 with h | h
                      · exact absurd h (hnot_rest_b p1 hp1').1
                      · exact absurd h (hnot_rest_b p1 hp1').2
                  · exact huniq c ⟨p1, hp1', hc1⟩ p1 p2 hp1' hp2' hc1 hc2
              · simp at h
            · simp at h
          · simp at h
        · simp at h
      · simp at h
    · simp at h

private theorem colsUnpairedEven_get {K T pmask : Nat} {cols : Array ColBand2} :
    ∀ n, colsUnpairedEven K T pmask cols n = true →
      ∀ c, c < n → pmask.testBit c = false →
        ∃ (hc : c < cols.size), isEvenBandCol K T cols[c] = true := by
  intro n
  induction n with
  | zero => intro _ c hc; omega
  | succ n ih =>
    intro h c hc hpm
    unfold colsUnpairedEven at h
    split at h
    · next hn =>
      rw [both_iff] at h
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hc) with hlt | rfl
      · exact ih h.1 c hlt hpm
      · refine ⟨hn, ?_⟩
        have h2 := h.2
        rw [hpm] at h2
        exact h2
    · simp at h

/-- Trigger row of a paired odd column `c` in `st.cols`. -/
private def biTrigRow (K m : Nat) (cb : ColBand2) : Nat :=
  match cb with
  | .low r0 => r0
  | .midOdd | .midEvenShifted => K + 2 * m - 1
  | .top tt => K + 2 * m + tt
  | _ => 0

/-- Column `c` is in its resolved even-remaining ClaimEven phase in `b'`. -/
private def biColEven (K T m : Nat) (p : Player) (oppLoAll looseAll : Nat)
    (cb : ColBand2) (c : Nat) (b' : Board) : Prop :=
  (K + 2 * m + T - (b' c).length) % 2 = 0 ∧
  (K < (b' c).length → (b' c).length < K + 2 * m → b'.Has p c ((b' c).length - 1)) ∧
  ((b' c).length = K →
    b'.Has p c (K - 1) ∨ (oppLoAll.testBit (bit (K + 4) c (K - 1)) = true ∧ looseAll.testBit c = true)) ∧
  (match cb with
   | .low r0 =>
     r0 ≤ (b' c).length ∧
     ((K - r0) % 2 = 1 → r0 < (b' c).length)
   | .top tt =>
     K + 2 * m + tt ≤ (b' c).length ∧
     ((T - tt) % 2 = 1 → K + 2 * m + tt < (b' c).length)
   | _ => K ≤ (b' c).length)

/-- Column `c` (paired odd) is still in its active odd-remaining phase in `b'`. -/
private def biColOddActive (K m : Nat) (p : Player) (cb : ColBand2) (c : Nat) (b' : Board) : Prop :=
  match cb with
  | .low r0 => (b' c).length = r0
  | .midOdd | .midEvenShifted =>
    K < (b' c).length ∧ (b' c).length < K + 2 * m ∧ ((b' c).length - K) % 2 = 1 ∧
    b'.Has p c ((b' c).length - 1)
  | .top tt => (b' c).length = K + 2 * m + tt
  | _ => False

/-- Column `c`'s trigger cell is permanently blocked for `p.other` in `b'`. -/
private def biTrigBlocked (K m : Nat) (p : Player) (cb : ColBand2) (c : Nat) (b' : Board) : Prop :=
  match cb with
  | .low r0 => b'.Has p c r0
  | .midOdd | .midEvenShifted => (b' c).length < K + 2 * m ∨ b'.Has p c (K + 2 * m - 1)
  | .top tt => b'.Has p c (K + 2 * m + tt)
  | _ => True

/-- Inductive endgame state invariant for `baseInverse2_sound`. -/
private structure BIInv (w K T m : Nat) (p : Player)
    (mineLoAll oppLoAll oppTopAll shiftedAll looseAll pmask : Nat)
    (cols : Array ColBand2) (pairs : List (Nat × Nat)) (b' : Board) : Prop where
  fits : Fits w (K + 2 * m + T) b'
  hmineLoK1 : ∀ c, b'.Has p c (K - 1) →
    mineLoAll.testBit (bit (K + 4) c (K - 1)) = true ∨
    (oppLoAll.testBit (bit (K + 4) c (K - 1)) = true ∧ looseAll.testBit c = true ∧ shiftedAll.testBit c = false)
  hoppLo : ∀ c r, r < K → b'.Has p.other c r → oppLoAll.testBit (bit (K + 4) c r) = true
  hoppTop : ∀ c r, 3 ≤ r → r < 3 + T →
    b'.Has p.other c (K + 2 * m + (r - 3)) → oppTopAll.testBit (bit (T + 3) c r) = true
  hmid_above : ∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c r →
    (r = K ∧ oppLoAll.testBit (bit (K + 4) c (K - 1)) = true ∧ looseAll.testBit c = true) ∨
    (∃ s, r = s + 1 ∧ b'.Has p c s)
  hmid_even : ∀ c r, K ≤ r → r < K + 2 * m → b'.Has p c (K - 1) →
    shiftedAll.testBit c = false → (r - K) % 2 = 1 → ¬b'.Has p.other c r
  hmid_loose : ∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c (K - 1) →
    looseAll.testBit c = true → (r - K) % 2 = 1 → ¬b'.Has p.other c r
  hmid_odd_K : ∀ c, b'.Has p.other c (K - 1) → looseAll.testBit c = false → ¬b'.Has p.other c K
  hmid_odd_even : ∀ c r, K ≤ r → r < K + 2 * m → b'.Has p.other c (K - 1) →
    looseAll.testBit c = false → shiftedAll.testBit c = false → (r - K) % 2 = 0 → ¬b'.Has p.other c r
  unpaired : ∀ c (hc : c < cols.size), c < w → pmask.testBit c = false →
    biColEven K T m p oppLoAll looseAll cols[c] c b'
  paired : ∀ a b_col, (a, b_col) ∈ pairs → ∀ (ha : a < cols.size) (hb : b_col < cols.size),
    (biColOddActive K m p cols[a] a b' ∧ biColOddActive K m p cols[b_col] b_col b') ∨
    (biColEven K T m p oppLoAll looseAll cols[a] a b' ∧
     biColEven K T m p oppLoAll looseAll cols[b_col] b_col b' ∧
     (biTrigBlocked K m p cols[a] a b' ∨ biTrigBlocked K m p cols[b_col] b_col b'))

private theorem biColEven_drop_ne {K T m : Nat} {p q : Player} {oppLoAll looseAll c d : Nat}
    {cb : ColBand2} {b : Board} (hne : c ≠ d)
    (h : biColEven K T m p oppLoAll looseAll cb c b) :
    biColEven K T m p oppLoAll looseAll cb c (b.drop q d) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨by rw [length_drop_ne _ _ hne]; exact h1,
    fun hl1 hl2 => by
      rw [length_drop_ne _ _ hne] at hl1 hl2 ⊢
      exact has_drop.2 (.inl (h2 hl1 hl2)),
    fun hl => by
      rw [length_drop_ne _ _ hne] at hl
      rcases h3 hl with hp | ho
      · exact .inl (has_drop.2 (.inl hp))
      · exact .inr ho,
    by cases cb <;> simpa [length_drop_ne _ _ hne] using h4⟩

private theorem biColOddActive_drop_ne {K m : Nat} {p q : Player} {c d : Nat}
    {cb : ColBand2} {b : Board} (hne : c ≠ d)
    (h : biColOddActive K m p cb c b) :
    biColOddActive K m p cb c (b.drop q d) := by
  cases cb with
  | low r0 => simpa [biColOddActive, length_drop_ne _ _ hne] using h
  | midOdd | midEvenShifted =>
    simp only [biColOddActive] at h ⊢
    rw [length_drop_ne _ _ hne]
    exact ⟨h.1, h.2.1, h.2.2.1, has_drop.2 (.inl h.2.2.2)⟩
  | top tt => simpa [biColOddActive, length_drop_ne _ _ hne] using h
  | _ => exact h

private theorem biTrigBlocked_drop_ne {K m : Nat} {p q : Player} {c d : Nat}
    {cb : ColBand2} {b : Board} (hne : c ≠ d)
    (h : biTrigBlocked K m p cb c b) :
    biTrigBlocked K m p cb c (b.drop q d) := by
  cases cb with
  | low r0 => exact has_drop.2 (.inl h)
  | midOdd | midEvenShifted =>
    simp only [biTrigBlocked] at h ⊢
    rcases h with hlt | hhas
    · exact .inl (by rw [length_drop_ne _ _ hne]; exact hlt)
    · exact .inr (has_drop.2 (.inl hhas))
  | top tt => exact has_drop.2 (.inl h)
  | _ => trivial

theorem baseInverse2_sound {w K T m : Nat} {p : Player} {b : Board} {st : BandState2}
    {pairs : List (Nat × Nat)}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (hinv : BandInv2 w K T m p b st)
    (hnp : ¬b.Four w (K + 2 * m + T) p)
    (hbi : checkBaseInverse2 w K T st pairs = true) :
    Holds w (K + 2 * m + T) false p b := by
  unfold checkBaseInverse2 at hbi
  rw [both_iff, beq_iff] at hbi
  obtain ⟨hTeven0, hrest⟩ := hbi
  have hTeven : T % 2 = 0 := hTeven0
  cases hpa : checkPairsAux w K T st.loose st.cols 0 pairs with
  | none => simp [hpa] at hrest
  | some pmask =>
    simp only [hpa, both_iff] at hrest
    obtain ⟨hunp_ok, hql, hqt⟩ := hrest
    let mineLoAll := st.mineLo |. biMineLoFill K st.cols w
    let oppLoAll := st.oppLo |. biOppLoFill K st.cols w
    let oppTopAll := st.oppTop |. biOppTopFill T st.cols w
    let shiftedAll := st.shifted |. biShiftedFill st.cols w
    let looseAll := st.loose |. biLooseFill K st.cols w
    obtain ⟨hpmask_iff, hpairs_spec, hpairs_uniq⟩ := checkPairsAux_spec pairs 0 pmask hpa
    have hsize := hinv.size
    -- Helper: properties of any column `c < w` in `st.cols`
    have hcol_even_spec : ∀ c (hc : c < st.cols.size), pmask.testBit c = false →
        isEvenBandCol K T st.cols[c] = true := fun c hc hpm => by
      obtain ⟨_, hev⟩ := colsUnpairedEven_get w hunp_ok c (by omega) hpm
      exact hev
    have hcol_odd_spec : ∀ a b_col, (a, b_col) ∈ pairs →
        a < w ∧ b_col < w ∧ a ≠ b_col ∧
        ∃ (ha : a < st.cols.size) (hb : b_col < st.cols.size),
          isOddBandCol K T st.loose a st.cols[a] = true ∧
          isOddBandCol K T st.loose b_col st.cols[b_col] = true := fun a b_col hmem => by
      have hs := hpairs_spec a b_col hmem
      exact ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.2.2⟩
    -- Helper: `p.other` dropping in `c` on a `BIInv` board `b'` preserves all 9 quietness invariants
    -- AND guarantees `hpair_lo` / `hpair_top` on `b1 = b'.drop p.other c`!
    have hstep_quiet : ∀ b' c,
        BIInv w K T m p mineLoAll oppLoAll oppTopAll shiftedAll looseAll pmask st.cols pairs b' →
        ¬b'.Four w (K + 2 * m + T) p →
        b'.Legal w (K + 2 * m + T) c →
        let b1 := b'.drop p.other c
        (∀ x, b1.Has p x (K - 1) →
          mineLoAll.testBit (bit (K + 4) x (K - 1)) = true ∨
          (oppLoAll.testBit (bit (K + 4) x (K - 1)) = true ∧ looseAll.testBit x = true ∧ shiftedAll.testBit x = false)) ∧
        (∀ x r, r < K → b1.Has p.other x r → oppLoAll.testBit (bit (K + 4) x r) = true) ∧
        (∀ x r, 3 ≤ r → r < 3 + T →
          b1.Has p.other x (K + 2 * m + (r - 3)) → oppTopAll.testBit (bit (T + 3) x r) = true) ∧
        (∀ x r, K ≤ r → r < K + 2 * m → b1.Has p.other x r →
          (r = K ∧ oppLoAll.testBit (bit (K + 4) x (K - 1)) = true ∧ looseAll.testBit x = true) ∨
          (∃ s, r = s + 1 ∧ b1.Has p x s)) ∧
        (∀ x r, K ≤ r → r < K + 2 * m → b1.Has p x (K - 1) →
          shiftedAll.testBit x = false → (r - K) % 2 = 1 → ¬b1.Has p.other x r) ∧
        (∀ x r, K ≤ r → r < K + 2 * m → b1.Has p.other x (K - 1) →
          looseAll.testBit x = true → (r - K) % 2 = 1 → ¬b1.Has p.other x r) ∧
        (∀ x, b1.Has p.other x (K - 1) → looseAll.testBit x = false → ¬b1.Has p.other x K) ∧
        (∀ x r, K ≤ r → r < K + 2 * m → b1.Has p.other x (K - 1) →
          looseAll.testBit x = false → shiftedAll.testBit x = false → (r - K) % 2 = 0 → ¬b1.Has p.other x r) ∧
        ¬b1.Four w (K + 2 * m + T) p.other := by
      intro b' c hbi' hnp' hleg
      have hc_sz : c < st.cols.size := by have := hleg.1; omega
      -- Extract column `c`'s phase in `b'`: either even-rem (`biColEven`) or active odd-rem (`biColOddActive`)
      have hcol_c : biColEven K T m p oppLoAll looseAll st.cols[c] c b' ∨
          (isOddBandCol K T st.loose c st.cols[c] = true ∧ biColOddActive K m p st.cols[c] c b') := by
        cases hpm : pmask.testBit c with
        | false => exact .inl (hbi'.unpaired c hc_sz hleg.1 hpm)
        | true =>
          obtain ⟨⟨a, b_col⟩, hmem, hcab⟩ := (hpmask_iff c).1 hpm |>.resolve_left (by simp)
          have hs := hcol_odd_spec a b_col hmem
          obtain ⟨ha_sz, hb_sz, hoa, hob⟩ := hs.2.2.2
          rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨hactA, hactB⟩ | ⟨hevA, hevB, _⟩
          · rcases hcab with rfl | rfl
            · exact .inr ⟨hoa, hactA⟩
            · exact .inr ⟨hob, hactB⟩
          · rcases hcab with rfl | rfl
            · exact .inl hevA
            · exact .inl hevB
      have hmineLoK1' : ∀ x, (b'.drop p.other c).Has p x (K - 1) →
          mineLoAll.testBit (bit (K + 4) x (K - 1)) = true ∨
          (oppLoAll.testBit (bit (K + 4) x (K - 1)) = true ∧ looseAll.testBit x = true ∧ shiftedAll.testBit x = false) := by
        intro x hx
        exact hbi'.hmineLoK1 x ((has_drop.1 hx).resolve_right (fun k => player_ne_other p k.1))
      have hoppLo' : ∀ x r, r < K → (b'.drop p.other c).Has p.other x r →
          oppLoAll.testBit (bit (K + 4) x r) = true := by
        intro x r hrK hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · exact hbi'.hoppLo x r hrK hx0
        · subst x
          rw [hlen] at hrK ⊢
          dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
          rcases hcol_c with hev | ⟨hodd, hact⟩
          · cases hcc : st.cols[c] with
            | low r0 =>
              simp only [biColEven, hcc] at hev
              have hrem : (K - (b' c).length) % 2 = 0 := by omega
              refine testBit_biOppLoFill w c (b' c).length hleg.1 hc_sz ⟨r0, hcc, hev.2.2.2.1, hrK, ?_⟩
              by_cases hpar : (K - r0) % 2 = 0
              · exact .inl ⟨hpar, by omega⟩
              · exact .inr ⟨by omega, .inr ⟨hev.2.2.2.2 (by omega), by omega⟩⟩
            | top tt => simp only [biColEven, hcc] at hev; omega
            | _ => simp only [biColEven, hcc] at hev; omega
          · cases hcc : st.cols[c] with
            | low r0 =>
              simp only [isOddBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hodd
              simp only [biColOddActive, hcc] at hact
              refine testBit_biOppLoFill w c (b' c).length hleg.1 hc_sz
                ⟨r0, hcc, by omega, hrK, .inr ⟨hodd.2, .inl hact⟩⟩
            | midOdd | midEvenShifted => simp only [biColOddActive, hcc] at hact; omega
            | top tt => simp only [biColOddActive, hcc] at hact; omega
            | _ => simp only [biColOddActive, hcc] at hact
      have hoppTop' : ∀ x r, 3 ≤ r → r < 3 + T →
          (b'.drop p.other c).Has p.other x (K + 2 * m + (r - 3)) →
          oppTopAll.testBit (bit (T + 3) x r) = true := by
        intro x r hr1 hr2 hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · exact hbi'.hoppTop x r hr1 hr2 hx0
        · subst x
          dsimp only [oppTopAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
          have hreq : r = 3 + (r - 3) := by omega
          rw [hreq]
          refine testBit_biOppTopFill w c (r - 3) hleg.1 hc_sz (by omega) ?_
          rcases hcol_c with hev | ⟨hodd, hact⟩
          · cases hcc : st.cols[c] with
            | top tt =>
              simp only [biColEven, hcc] at hev ⊢
              refine ⟨by omega, ?_⟩
              by_cases hpar : (T - tt) % 2 = 0
              · exact .inl ⟨hpar, by omega⟩
              · exact .inr ⟨by omega, .inr ⟨by have := hev.2.2.2.2 (by omega); omega, by omega⟩⟩
            | _ => simp only [biColEven, hcc] at hev ⊢; omega
          · cases hcc : st.cols[c] with
            | top tt =>
              simp only [isOddBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hodd
              simp only [biColOddActive, hcc] at hact
              exact ⟨by omega, .inr ⟨hodd.2, .inl (by omega)⟩⟩
            | low r0 =>
              simp only [isOddBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq] at hodd
              simp only [biColOddActive, hcc] at hact; omega
            | midOdd | midEvenShifted => simp only [biColOddActive, hcc] at hact; omega
            | _ => simp only [biColOddActive, hcc] at hact
      have hmid_above' : ∀ x r, K ≤ r → r < K + 2 * m → (b'.drop p.other c).Has p.other x r →
          (r = K ∧ oppLoAll.testBit (bit (K + 4) x (K - 1)) = true ∧ looseAll.testBit x = true) ∨
          (∃ s, r = s + 1 ∧ (b'.drop p.other c).Has p x s) := by
        intro x r hr1 hr2 hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · rcases hbi'.hmid_above x r hr1 hr2 hx0 with hK0 | ⟨s, hs, hps⟩
          · exact .inl hK0
          · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
        · subst x
          rcases hcol_c with hev | ⟨_, hact⟩
          · by_cases hEq : (b' c).length = K
            · rcases hev.2.2.1 hEq with hpK | ⟨ho, hl⟩
              · exact .inr ⟨K - 1, by omega, has_drop.2 (.inl hpK)⟩
              · exact .inl ⟨by omega, ho, hl⟩
            · exact .inr ⟨(b' c).length - 1, by omega, has_drop.2 (.inl (hev.2.1 (by omega) (by omega)))⟩
          · cases hcc : st.cols[c] with
            | midOdd | midEvenShifted =>
              simp only [biColOddActive, hcc] at hact
              exact .inr ⟨(b' c).length - 1, by omega, has_drop.2 (.inl hact.2.2.2)⟩
            | low r0 =>
              simp only [biColOddActive, hcc] at hact
              have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc; omega
            | top tt => simp only [biColOddActive, hcc] at hact; omega
            | _ => simp only [biColOddActive, hcc] at hact
      have hmid_even' : ∀ x r, K ≤ r → r < K + 2 * m → (b'.drop p.other c).Has p x (K - 1) →
          shiftedAll.testBit x = false → (r - K) % 2 = 1 → ¬(b'.drop p.other c).Has p.other x r := by
        intro x r hr1 hr2 hpk hsh hmod hx
        have hpk0 : b'.Has p x (K - 1) := (has_drop.1 hpk).resolve_right (fun k => player_ne_other p k.1)
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · exact hbi'.hmid_even x r hr1 hr2 hpk0 hsh hmod hx0
        · subst x
          rcases hcol_c with hev | ⟨_, hact⟩
          · have := hev.1; omega
          · cases hcc : st.cols[c] with
            | midOdd | midEvenShifted =>
              have hsh1 : shiftedAll.testBit c = true := by
                dsimp only [shiftedAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                exact (testBit_biShiftedFill w c).2 ⟨hc_sz, hleg.1, by simp [hcc]⟩
              rw [hsh] at hsh1; cases hsh1
            | low r0 =>
              simp only [biColOddActive, hcc] at hact
              have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc; omega
            | top tt => simp only [biColOddActive, hcc] at hact; omega
            | _ => simp only [biColOddActive, hcc] at hact
      have hmid_loose' : ∀ x r, K ≤ r → r < K + 2 * m → (b'.drop p.other c).Has p.other x (K - 1) →
          looseAll.testBit x = true → (r - K) % 2 = 1 → ¬(b'.drop p.other c).Has p.other x r := by
        intro x r hr1 hr2 hqk hlo hmod hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · rcases has_drop.1 hqk with hqk0 | ⟨_, rfl, hlen⟩
          · exact hbi'.hmid_loose x r hr1 hr2 hqk0 hlo hmod hx0
          · have := has_lt hx0; omega
        · subst x
          rcases hcol_c with hev | ⟨hodd, hact⟩
          · have := hev.1; omega
          · cases hcc : st.cols[c] with
            | midOdd | midEvenShifted =>
              simp only [isOddBandCol, hcc, Bool.not_eq_true'] at hodd
              have hlo0 : looseAll.testBit c = false := by
                cases hlc : looseAll.testBit c
                · rfl
                · dsimp only [looseAll] at hlc
                  rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, testBit_biLooseFill] at hlc
                  rcases hlc with h1 | ⟨_, _, h2 | ⟨_, h2, _⟩⟩
                  · rw [hodd] at h1; cases h1
                  · rw [hcc] at h2; cases h2
                  · rw [hcc] at h2; cases h2
              rw [hlo] at hlo0; cases hlo0
            | low r0 =>
              simp only [biColOddActive, hcc] at hact
              have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc; omega
            | top tt => simp only [biColOddActive, hcc] at hact; omega
            | _ => simp only [biColOddActive, hcc] at hact
      have hmid_odd_K' : ∀ x, (b'.drop p.other c).Has p.other x (K - 1) →
          looseAll.testBit x = false → ¬(b'.drop p.other c).Has p.other x K := by
        intro x hqk hlo hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · rcases has_drop.1 hqk with hqk0 | ⟨_, rfl, hlen⟩
          · exact hbi'.hmid_odd_K x hqk0 hlo hx0
          · have := has_lt hx0; omega
        · subst x
          rcases has_drop.1 hqk with hqk0 | ⟨_, _, hlen2⟩
          · rcases hcol_c with hev | ⟨_, hact⟩
            · rcases hev.2.2.1 hlen.symm with hpK | ⟨_, hl⟩
              · exact not_has_both hpK hqk0
              · rw [hlo] at hl; cases hl
            · cases hcc : st.cols[c] with
              | low r0 =>
                simp only [biColOddActive, hcc] at hact
                have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc; omega
              | midOdd | midEvenShifted => simp only [biColOddActive, hcc] at hact; omega
              | top tt => simp only [biColOddActive, hcc] at hact; omega
              | _ => simp only [biColOddActive, hcc] at hact
          · omega
      have hlow_lt : ∀ i (hi : i < st.cols.size) r, st.cols[i] = .low r → r < K := fun i hi r hcr => by
        have hmi := hinv.colMode i hi; simp only [hcr] at hmi; exact hmi.2.1
      have hmid_odd_even' : ∀ x r, K ≤ r → r < K + 2 * m → (b'.drop p.other c).Has p.other x (K - 1) →
          looseAll.testBit x = false → shiftedAll.testBit x = false → (r - K) % 2 = 0 →
          ¬(b'.drop p.other c).Has p.other x r := by
        intro x r hr1 hr2 hqk hlo hsh hmod hx
        rcases has_drop.1 hx with hx0 | ⟨_, hxc, hlen⟩
        · rcases has_drop.1 hqk with hqk0 | ⟨_, rfl, hlen⟩
          · exact hbi'.hmid_odd_even x r hr1 hr2 hqk0 hlo hsh hmod hx0
          · have := has_lt hx0; omega
        · subst x
          rcases has_drop.1 hqk with hqk0 | ⟨_, _, hlen2⟩
          · rcases hcol_c with hev | ⟨_, hact⟩
            · cases hcc : st.cols[c] with
              | midOdd | midEvenShifted =>
                have hsh1 : shiftedAll.testBit c = true := by
                  dsimp only [shiftedAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                  exact (testBit_biShiftedFill w c).2 ⟨hc_sz, hleg.1, by simp [hcc]⟩
                rw [hsh] at hsh1; cases hsh1
              | midLoose =>
                have hlo1 : looseAll.testBit c = true := by
                  dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                  exact (testBit_biLooseFill w c).2 ⟨hc_sz, hleg.1, .inl hcc⟩
                rw [hlo] at hlo1; cases hlo1
              | low r0 =>
                by_cases hrK1 : r0 + 1 = K
                · have hlo1 : looseAll.testBit c = true := by
                    dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                    exact (testBit_biLooseFill w c).2 ⟨hc_sz, hleg.1, .inr ⟨r0, hcc, hrK1⟩⟩
                  rw [hlo] at hlo1; cases hlo1
                · have ho := hbi'.hoppLo c (K - 1) (by omega) hqk0
                  dsimp only [oppLoAll] at ho
                  rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at ho
                  rcases ho with h1 | h2
                  · have := (hinv.oppLo c (K - 1) (by omega)).1 h1
                    have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc
                    have := has_lt this.2; omega
                  · have hno := testBit_biOppLoFill_k1_false hK hlow_lt (fun _ r' hr' => by
                      rw [hcc] at hr'; cases hr'; have := hlow_lt c hc_sz r0 hcc; omega) w
                    rw [hno] at h2; cases h2
              | midEven =>
                have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc
                have ho := hbi'.hoppLo c (K - 1) (by omega) hqk0
                dsimp only [oppLoAll] at ho
                rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at ho
                rcases ho with h1 | h2
                · exact not_has_both hmc.2.2.2.1 ((hinv.oppLo c (K - 1) (by omega)).1 h1).2
                · have hno := testBit_biOppLoFill_k1_false hK hlow_lt (fun _ r' hr' => by
                    rw [hcc] at hr'; cases hr') w
                  rw [hno] at h2; cases h2
              | midUsed =>
                have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc
                rcases hmc.2.2.2.2 with ⟨_, hlo0⟩ | ⟨hsh0, _⟩
                · have : looseAll.testBit c = true := by dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, hlo0]; rfl
                  rw [hlo] at this; cases this
                · have : shiftedAll.testBit c = true := by dsimp only [shiftedAll]; rw [lor_eq, Nat.testBit_or, hsh0]; rfl
                  rw [hsh] at this; cases this
              | top tt => simp only [biColEven, hcc] at hev; omega
            · cases hcc : st.cols[c] with
              | midOdd | midEvenShifted => simp only [biColOddActive, hcc] at hact; omega
              | low r0 =>
                simp only [biColOddActive, hcc] at hact
                have hmc := hinv.colMode c hc_sz; simp only [hcc] at hmc; omega
              | top tt => simp only [biColOddActive, hcc] at hact; omega
              | _ => simp only [biColOddActive, hcc] at hact
          · omega
      -- Helper: trigger mutual exclusion on `b' .drop p.other c` for every pair in `pairs`
      have hpair_lo' : ∀ a b_col ra rb, (a, b_col) ∈ pairs →
          oddLoTriggerBit? K a st.cols = some (bit (K + 4) a ra) →
          oddLoTriggerBit? K b_col st.cols = some (bit (K + 4) b_col rb) →
          ¬((b'.drop p.other c).Has p.other a ra ∧ (b'.drop p.other c).Has p.other b_col rb) := by
        intro a b_col ra rb hmem ha_t hb_t ⟨hha, hhb⟩
        obtain ⟨ha_sz, ra', hca, hraK, _, heqa⟩ := oddLoTriggerBit_spec ha_t
        obtain ⟨hb_sz, rb', hcb, hrbK, _, heqb⟩ := oddLoTriggerBit_spec hb_t
        have ha_eq : ra = ra' := by simp only [bit] at heqa; omega
        have hb_eq : rb = rb' := by simp only [bit] at heqb; omega
        subst ha_eq; subst hb_eq
        have hne_ab := (hcol_odd_spec a b_col hmem).2.2.1
        rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨hactA, hactB⟩ | ⟨_, _, hblk⟩
        · simp only [biColOddActive, hca] at hactA
          simp only [biColOddActive, hcb] at hactB
          rcases has_drop.1 hha with ha0 | ⟨_, hac, _⟩
          · have := has_lt ha0; omega
          · rcases has_drop.1 hhb with hb0 | ⟨_, hbc, _⟩
            · have := has_lt hb0; omega
            · exact hne_ab (hac.trans hbc.symm)
        · rcases hblk with hba | hbb
          · simp only [biTrigBlocked, hca] at hba
            exact not_has_both (has_drop.2 (.inl hba)) hha
          · simp only [biTrigBlocked, hcb] at hbb
            exact not_has_both (has_drop.2 (.inl hbb)) hhb
      have hpair_top' : ∀ a b_col ta tb, (a, b_col) ∈ pairs →
          oddTopTriggerBit? T a st.cols = some (bit (T + 3) a ta) →
          oddTopTriggerBit? T b_col st.cols = some (bit (T + 3) b_col tb) →
          ¬((b'.drop p.other c).Has p.other a (K + 2 * m - 3 + ta) ∧
            (b'.drop p.other c).Has p.other b_col (K + 2 * m - 3 + tb)) := by
        intro a b_col ta tb hmem ha_t hb_t ⟨hha, hhb⟩
        obtain ⟨ha_sz, ta', hta', heqa, hca_spec⟩ := oddTopTriggerBit_spec ha_t
        obtain ⟨hb_sz, tb', htb', heqb, hcb_spec⟩ := oddTopTriggerBit_spec hb_t
        have ha_eq : ta = ta' := by simp only [bit] at heqa; omega
        have hb_eq : tb = tb' := by simp only [bit] at heqb; omega
        subst ha_eq; subst hb_eq
        have hne_ab := (hcol_odd_spec a b_col hmem).2.2.1
        have hact_le : ∀ u (hu : u < st.cols.size) tu,
            (((st.cols[u] = .midOdd ∨ st.cols[u] = .midEvenShifted) ∧ tu = 2) ∨
             (∃ tt, st.cols[u] = .top tt ∧ tt < T ∧ (T - tt) % 2 = 1 ∧ tu = 3 + tt)) →
            biColOddActive K m p st.cols[u] u b' → (b' u).length ≤ K + 2 * m - 3 + tu := by
          intro u hu tu hspec hact
          rcases hspec with ⟨hc1 | hc2, rfl⟩ | ⟨tt, hct, _, _, rfl⟩
          · simp only [biColOddActive, hc1] at hact; omega
          · simp only [biColOddActive, hc2] at hact; omega
          · simp only [biColOddActive, hct] at hact; omega
        have hblk_no : ∀ u (hu : u < st.cols.size) tu,
            (((st.cols[u] = .midOdd ∨ st.cols[u] = .midEvenShifted) ∧ tu = 2) ∨
             (∃ tt, st.cols[u] = .top tt ∧ tt < T ∧ (T - tt) % 2 = 1 ∧ tu = 3 + tt)) →
            biColEven K T m p oppLoAll looseAll st.cols[u] u b' →
            biTrigBlocked K m p st.cols[u] u b' →
            ¬(b'.drop p.other c).Has p.other u (K + 2 * m - 3 + tu) := by
          intro u hu tu hspec hev hblk hhu
          rcases hspec with ⟨hc1 | hc2, rfl⟩ | ⟨tt, hct, _, _, rfl⟩
          · simp only [biTrigBlocked, hc1] at hblk
            rcases hblk with hlt | hhas
            · have hrem := hev.1
              rcases has_drop.1 hhu with h0 | ⟨_, huc, hlen⟩
              · have := has_lt h0; omega
              · rw [huc] at hrem hlt; omega
            · exact not_has_both (has_drop.2 (.inl hhas)) (by rwa [show K + 2 * m - 3 + 2 = K + 2 * m - 1 by omega] at hhu)
          · simp only [biTrigBlocked, hc2] at hblk
            rcases hblk with hlt | hhas
            · have hrem := hev.1
              rcases has_drop.1 hhu with h0 | ⟨_, huc, hlen⟩
              · have := has_lt h0; omega
              · rw [huc] at hrem hlt; omega
            · exact not_has_both (has_drop.2 (.inl hhas)) (by rwa [show K + 2 * m - 3 + 2 = K + 2 * m - 1 by omega] at hhu)
          · simp only [biTrigBlocked, hct] at hblk
            exact not_has_both (has_drop.2 (.inl hblk)) (by rwa [show K + 2 * m - 3 + (3 + tt) = K + 2 * m + tt by omega] at hhu)
        rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨hactA, hactB⟩ | ⟨hevA, hevB, hblk⟩
        · have hleA := hact_le a ha_sz ta hca_spec hactA
          have hleB := hact_le b_col hb_sz tb hcb_spec hactB
          rcases has_drop.1 hha with ha0 | ⟨_, hac, _⟩
          · have := has_lt ha0; omega
          · rcases has_drop.1 hhb with hb0 | ⟨_, hbc, _⟩
            · have := has_lt hb0; omega
            · exact hne_ab (hac.trans hbc.symm)
        · rcases hblk with hba | hbb
          · exact hblk_no a ha_sz ta hca_spec hevA hba hha
          · exact hblk_no b_col hb_sz tb hcb_spec hevB hbb hhb
      have hnot4 : ¬(b'.drop p.other c).Four w (K + 2 * m + T) p.other :=
        quiet_band2_killed_sound hK hm (hbi'.fits.drop hleg)
          hmineLoK1' hoppLo' hoppTop' hmid_above' hmid_even' hmid_loose' hmid_odd_K' hmid_odd_even'
          hpair_lo' hpair_top' (not_four_drop (player_ne_other p) hnp') hql hqt
      exact ⟨hmineLoK1', hoppLo', hoppTop', hmid_above', hmid_even', hmid_loose',
        hmid_odd_K', hmid_odd_even', hnot4⟩
    -- Main induction on remaining empties `n`
    have hmain : ∀ n b', empties (K + 2 * m + T) b' w = n →
        BIInv w K T m p mineLoAll oppLoAll oppTopAll shiftedAll looseAll pmask st.cols pairs b' →
        ¬b'.Four w (K + 2 * m + T) p →
        Holds w (K + 2 * m + T) false p b' := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro b' hn hbi' hnp'
        refine Holds.step (fun h => by cases h) (fun c hleg => ?_)
        have hc_sz : c < st.cols.size := by have := hleg.1; omega
        obtain ⟨hmineLoK1_1, hoppLo_1, hoppTop_1, hmid_above_1, hmid_even_1, hmid_loose_1,
          hmid_odd_K_1, hmid_odd_even_1, hnot4_1⟩ := hstep_quiet b' c hbi' hnp' hleg
        refine ⟨hnot4_1, ?_⟩
        let b1 := b'.drop p.other c
        have hfits1 : Fits w (K + 2 * m + T) b1 := hbi'.fits.drop hleg
        have hemp1 : empties (K + 2 * m + T) b1 w + 1 = empties (K + 2 * m + T) b' w :=
          empties_drop (p := p.other) hleg
        -- Helper: given a legal reply column `d` for `p` on `b1` that preserves `BIInv`, finish!
        have hfinish : ∀ d (hleg2 : b1.Legal w (K + 2 * m + T) d),
            BIInv w K T m p mineLoAll oppLoAll oppTopAll shiftedAll looseAll pmask st.cols pairs (b1.drop p d) →
            (false = false ∧ ∀ d', ¬b1.Legal w (K + 2 * m + T) d') ∨
              ∃ d', b1.Legal w (K + 2 * m + T) d' ∧
                ((b1.drop p d').Four w (K + 2 * m + T) p ∨ Holds w (K + 2 * m + T) false p (b1.drop p d')) := by
          intro d hleg2 hbi2
          right
          refine ⟨d, hleg2, ?_⟩
          by_cases hwin : (b1.drop p d).Four w (K + 2 * m + T) p
          · exact .inl hwin
          · right
            have hemp2 := empties_drop (p := p) hleg2
            exact ih _ (by omega) (b1.drop p d) rfl hbi2 hwin
        -- Helper: lift the 8 quietness properties from `b1` across `b1.drop p d`
        -- (only `hmineLoK1` and `hmid_even` can gain a new `b2.Has p d (K - 1)`!)
        have hlift_p : ∀ d (hleg2 : b1.Legal w (K + 2 * m + T) d),
            ((b1 d).length = K - 1 →
              mineLoAll.testBit (bit (K + 4) d (K - 1)) = true ∨
              (oppLoAll.testBit (bit (K + 4) d (K - 1)) = true ∧ looseAll.testBit d = true ∧ shiftedAll.testBit d = false)) →
            ((∀ x (hx : x < st.cols.size), x < w → pmask.testBit x = false →
              biColEven K T m p oppLoAll looseAll st.cols[x] x (b1.drop p d)) ∧
             (∀ a b_col, (a, b_col) ∈ pairs → ∀ (ha : a < st.cols.size) (hb : b_col < st.cols.size),
              (biColOddActive K m p st.cols[a] a (b1.drop p d) ∧ biColOddActive K m p st.cols[b_col] b_col (b1.drop p d)) ∨
              (biColEven K T m p oppLoAll looseAll st.cols[a] a (b1.drop p d) ∧
               biColEven K T m p oppLoAll looseAll st.cols[b_col] b_col (b1.drop p d) ∧
               (biTrigBlocked K m p st.cols[a] a (b1.drop p d) ∨ biTrigBlocked K m p st.cols[b_col] b_col (b1.drop p d))))) →
            BIInv w K T m p mineLoAll oppLoAll oppTopAll shiftedAll looseAll pmask st.cols pairs (b1.drop p d) := by
          intro d hleg2 hnewK1 ⟨hunp2, hpair2⟩
          refine ⟨hfits1.drop hleg2, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, hunp2, hpair2⟩
          · intro x hx
            rcases has_drop.1 hx with hx1 | ⟨_, rfl, hlen⟩
            · exact hmineLoK1_1 x hx1
            · exact hnewK1 hlen.symm
          · intro x r hrK hx
            exact hoppLo_1 x r hrK ((has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1))
          · intro x r hr1 hr2 hx
            exact hoppTop_1 x r hr1 hr2 ((has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1))
          · intro x r hr1 hr2 hx
            have hx1 : b1.Has p.other x r := (has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1)
            rcases hmid_above_1 x r hr1 hr2 hx1 with hK0 | ⟨s, hs, hps⟩
            · exact .inl hK0
            · exact .inr ⟨s, hs, has_drop.2 (.inl hps)⟩
          · intro x r hr1 hr2 hpk hsh hmod hx
            have hx1 : b1.Has p.other x r := (has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1)
            rcases has_drop.1 hpk with hpk1 | ⟨_, rfl, hlen⟩
            · exact hmid_even_1 x r hr1 hr2 hpk1 hsh hmod hx1
            · have := has_lt hx1; omega
          · intro x r hr1 hr2 hqk hlo hmod hx
            have hx1 : b1.Has p.other x r := (has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1)
            have hqk1 : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmid_loose_1 x r hr1 hr2 hqk1 hlo hmod hx1
          · intro x hqk hlo hx
            have hx1 : b1.Has p.other x K := (has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1)
            have hqk1 : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmid_odd_K_1 x hqk1 hlo hx1
          · intro x r hr1 hr2 hqk hlo hsh hmod hx
            have hx1 : b1.Has p.other x r := (has_drop.1 hx).resolve_right (fun k => player_other_ne p k.1)
            have hqk1 : b1.Has p.other x (K - 1) := (has_drop.1 hqk).resolve_right (fun k => player_other_ne p k.1)
            exact hmid_odd_even_1 x r hr1 hr2 hqk1 hlo hsh hmod hx1
        -- Helper: same-column reply on a `biColEven` column `c` preserves `biColEven` (and `biTrigBlocked` if applicable)
        have hsame_even : biColEven K T m p oppLoAll looseAll st.cols[c] c b' →
            ∃ (hleg2 : b1.Legal w (K + 2 * m + T) c),
              ((b1 c).length = K - 1 →
                mineLoAll.testBit (bit (K + 4) c (K - 1)) = true ∨
                (oppLoAll.testBit (bit (K + 4) c (K - 1)) = true ∧ looseAll.testBit c = true ∧ shiftedAll.testBit c = false)) ∧
              biColEven K T m p oppLoAll looseAll st.cols[c] c (b1.drop p c) ∧
              (biTrigBlocked K m p st.cols[c] c b' → biTrigBlocked K m p st.cols[c] c (b1.drop p c)) := by
          intro hev
          have hrem := hev.1
          have hlen_lt := hleg.2
          have hleg2 : b1.Legal w (K + 2 * m + T) c := ⟨hleg.1, by simp only [b1, length_drop_same]; omega⟩
          refine ⟨hleg2, ?_, ?_, ?_⟩
          · intro hlenK1
            simp only [b1, length_drop_same] at hlenK1
            left; dsimp only [mineLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
            cases hcc : st.cols[c] with
            | low r0 =>
              simp only [biColEven, hcc] at hev
              refine testBit_biMineLoFill w c (K - 1) hleg.1 hc_sz ⟨r0, hcc, by omega, by omega, ?_⟩
              by_cases hpar : (K - r0) % 2 = 0
              · exact .inl ⟨hpar, by omega⟩
              · exact .inr ⟨by omega, by have := hev.2.2.2.2 (by omega); omega, by omega⟩
            | top tt => simp only [biColEven, hcc] at hev; omega
            | _ => simp only [biColEven, hcc] at hev; omega
          · refine ⟨by simp only [b1, length_drop_same]; omega,
              fun hl1 hl2 => by
                simp only [b1, length_drop_same] at hl1 hl2 ⊢
                rw [has_drop]; right; exact ⟨rfl, rfl, by simp only [length_drop_same]; omega⟩,
              fun hl => by
                simp only [b1, length_drop_same] at hl
                left; rw [has_drop]; right; exact ⟨rfl, rfl, by simp only [b1, length_drop_same]; omega⟩,
              by
                cases hcc : st.cols[c] <;> simp only [biColEven, hcc, b1, length_drop_same] at hev ⊢
                · exact ⟨by omega, fun h => by have := hev.2.2.2.2 h; omega⟩
                · omega
                · omega
                · omega
                · omega
                · omega
                · exact ⟨by omega, fun h => by have := hev.2.2.2.2 h; omega⟩⟩
          · intro hblk
            cases hcc : st.cols[c] with
            | low r0 =>
              simp only [biTrigBlocked, hcc] at hblk ⊢
              exact has_drop.2 (.inl (has_drop.2 (.inl hblk)))
            | midOdd | midEvenShifted =>
              simp only [biTrigBlocked, hcc] at hblk ⊢
              rcases hblk with hlt | hhas
              · by_cases hlt2 : (b' c).length + 2 < K + 2 * m
                · left; simp only [b1, length_drop_same]; exact hlt2
                · right; rw [has_drop]; right
                  exact ⟨rfl, rfl, by simp only [b1, length_drop_same]; omega⟩
              · right; exact has_drop.2 (.inl (has_drop.2 (.inl hhas)))
            | top tt =>
              simp only [biTrigBlocked, hcc] at hblk ⊢
              exact has_drop.2 (.inl (has_drop.2 (.inl hblk)))
            | _ => trivial
        -- Now branch on whether `c` is unpaired or paired!
        cases hpm : pmask.testBit c with
        | false =>
          obtain ⟨hleg2, hnewK1, hev2, _⟩ := hsame_even (hbi'.unpaired c hc_sz hleg.1 hpm)
          refine hfinish c hleg2 (hlift_p c hleg2 hnewK1 ⟨?_, ?_⟩)
          · intro x hx hxw hxpm
            by_cases e : x = c
            · subst e; exact hev2
            · exact biColEven_drop_ne e (biColEven_drop_ne e (hbi'.unpaired x hx hxw hxpm))
          · intro a b_col hmem ha_sz hb_sz
            have hca : a ≠ c := fun e => by
              subst e
              have := (hpmask_iff a).2 (.inr ⟨(a, b_col), hmem, .inl rfl⟩)
              rw [hpm] at this; cases this
            have hcb : b_col ≠ c := fun e => by
              subst e
              have := (hpmask_iff b_col).2 (.inr ⟨(a, b_col), hmem, .inr rfl⟩)
              rw [hpm] at this; cases this
            rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
            · exact .inl ⟨biColOddActive_drop_ne hca (biColOddActive_drop_ne hca h1),
                          biColOddActive_drop_ne hcb (biColOddActive_drop_ne hcb h2)⟩
            · refine .inr ⟨biColEven_drop_ne hca (biColEven_drop_ne hca h1),
                           biColEven_drop_ne hcb (biColEven_drop_ne hcb h2), ?_⟩
              rcases h3 with h3a | h3b
              · exact .inl (biTrigBlocked_drop_ne hca (biTrigBlocked_drop_ne hca h3a))
              · exact .inr (biTrigBlocked_drop_ne hcb (biTrigBlocked_drop_ne hcb h3b))
        | true =>
          obtain ⟨⟨a0, b0⟩, hmem0, hc0⟩ := (hpmask_iff c).1 hpm |>.resolve_left (by simp)
          have hs0 := hcol_odd_spec a0 b0 hmem0
          obtain ⟨ha0_w, hb0_w, hne0, ha0_sz, hb0_sz, hoa0, hob0⟩ := hs0
          rcases hbi'.paired a0 b0 hmem0 ha0_sz hb0_sz with ⟨hactA, hactB⟩ | ⟨hevA, hevB, hblk0⟩
          · -- Active pair `(a0, b0)`! Let `d` be the partner of `c` in `(a0, b0)`.
            have hactC : biColOddActive K m p st.cols[c] c b' := by
              rcases hc0 with rfl | rfl; exact hactA; exact hactB
            -- Subcase: `c` is `.midOdd`/`.midEvenShifted` and `(b' c).length + 1 < K + 2 * m` (stay in active pair!)
            by_cases hmid_stay : (st.cols[c] = .midOdd ∨ st.cols[c] = .midEvenShifted) ∧ (b' c).length + 1 < K + 2 * m
            · have hleg2 : b1.Legal w (K + 2 * m + T) c := ⟨hleg.1, by simp only [b1, length_drop_same]; omega⟩
              have hactC_mid : K < (b' c).length ∧ (b' c).length < K + 2 * m ∧ ((b' c).length - K) % 2 = 1 := by
                rcases hmid_stay.1 with hcc | hcc <;>
                · simp only [biColOddActive, hcc] at hactC
                  exact ⟨hactC.1, hactC.2.1, hactC.2.2.1⟩
              refine hfinish c hleg2 (hlift_p c hleg2 (fun hlen => by simp only [b1, length_drop_same] at hlen; omega) ⟨?_, ?_⟩)
              · intro x hx hxw hxpm
                have hne : x ≠ c := fun e => by subst e; rw [hpm] at hxpm; cases hxpm
                exact biColEven_drop_ne hne (biColEven_drop_ne hne (hbi'.unpaired x hx hxw hxpm))
              · intro a b_col hmem ha_sz hb_sz
                by_cases hEqp : (a, b_col) = (a0, b0)
                · injection hEqp with h1 h2; subst a; subst b_col
                  left
                  have hactC2 : biColOddActive K m p st.cols[c] c (b1.drop p c) := by
                    rcases hmid_stay.1 with hcc | hcc <;>
                    · simp only [biColOddActive, hcc, b1, length_drop_same]
                      refine ⟨by omega, by omega, by omega, ?_⟩
                      rw [has_drop]; right; exact ⟨rfl, rfl, by simp only [length_drop_same]; omega⟩
                  rcases hc0 with hca | hcb
                  · subst hca
                    exact ⟨hactC2, biColOddActive_drop_ne hne0.symm (biColOddActive_drop_ne hne0.symm hactB)⟩
                  · subst hcb
                    exact ⟨biColOddActive_drop_ne hne0 (biColOddActive_drop_ne hne0 hactA), hactC2⟩
                · have hca : a ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inl e) hc0)
                  have hcb : b_col ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inr e) hc0)
                  rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
                  · exact .inl ⟨biColOddActive_drop_ne hca (biColOddActive_drop_ne hca h1),
                                biColOddActive_drop_ne hcb (biColOddActive_drop_ne hcb h2)⟩
                  · refine .inr ⟨biColEven_drop_ne hca (biColEven_drop_ne hca h1),
                                 biColEven_drop_ne hcb (biColEven_drop_ne hcb h2), ?_⟩
                    rcases h3 with h3a | h3b
                    · exact .inl (biTrigBlocked_drop_ne hca (biTrigBlocked_drop_ne hca h3a))
                    · exact .inr (biTrigBlocked_drop_ne hcb (biTrigBlocked_drop_ne hcb h3b))
            · -- TRIGGERED! `p` replies in the partner column `d`!
              let d := if c = a0 then b0 else a0
              have hd_w : d < w := by dsimp [d]; split <;> assumption
              have hd_sz : d < st.cols.size := by omega
              have hne_cd : c ≠ d := by dsimp [d]; rcases hc0 with rfl | rfl; simp [hne0]; simp [hne0.symm]
              have hactD : biColOddActive K m p st.cols[d] d b' := by
                dsimp [d]; rcases hc0 with rfl | rfl; simp [hactB]; simp [hne0.symm, hactA]
              have hoddC : isOddBandCol K T st.loose c st.cols[c] = true := by
                rcases hc0 with rfl | rfl; exact hoa0; exact hob0
              have hoddD : isOddBandCol K T st.loose d st.cols[d] = true := by
                dsimp [d]; rcases hc0 with rfl | rfl; simp [hob0]; simp [hne0.symm, hoa0]
              have hlenD_lt : (b' d).length < K + 2 * m + T := by
                cases hcd : st.cols[d] with
                | low r0 =>
                  simp only [isOddBandCol, hcd, Bool.and_eq_true, decide_eq_true_eq] at hoddD
                  simp only [biColOddActive, hcd] at hactD; omega
                | midOdd | midEvenShifted => simp only [biColOddActive, hcd] at hactD; omega
                | top tt =>
                  simp only [isOddBandCol, hcd, Bool.and_eq_true, decide_eq_true_eq] at hoddD
                  simp only [biColOddActive, hcd] at hactD; omega
                | _ => simp only [biColOddActive, hcd] at hactD
              have hleg2 : b1.Legal w (K + 2 * m + T) d :=
                ⟨hd_w, by simp only [b1, length_drop_ne _ _ hne_cd.symm]; exact hlenD_lt⟩
              -- Column `c` became `biColEven` after `b1 = b'.drop p.other c` (and untouched by `drop p d`)
              have hevC1 : biColEven K T m p oppLoAll looseAll st.cols[c] c b1 := by
                cases hcc : st.cols[c] with
                | low r0 =>
                  simp only [isOddBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hoddC
                  simp only [biColOddActive, hcc] at hactC
                  refine ⟨by simp only [b1, length_drop_same]; omega,
                    fun hl1 => by simp only [b1, length_drop_same] at hl1; omega,
                    fun hl => by
                      simp only [b1, length_drop_same] at hl
                      right
                      have hrK1 : r0 + 1 = K := by omega
                      refine ⟨?_, ?_⟩
                      · dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                        exact testBit_biOppLoFill w c (K - 1) hleg.1 hc_sz
                          ⟨r0, hcc, by omega, by omega, .inr ⟨hoddC.2, .inl (by omega)⟩⟩
                      · dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                        exact (testBit_biLooseFill w c).2 ⟨hc_sz, hleg.1, .inr ⟨r0, hcc, hrK1⟩⟩,
                    by simp only [b1, length_drop_same]; exact ⟨by omega, fun _ => by omega⟩⟩
                | midOdd | midEvenShifted =>
                  simp only [biColOddActive, hcc] at hactC
                  have hlast : (b' c).length + 1 = K + 2 * m := by
                    have : ¬((b' c).length + 1 < K + 2 * m) := fun h => hmid_stay ⟨by simp [hcc], h⟩
                    omega
                  refine ⟨by simp only [b1, length_drop_same]; omega,
                    fun _ hl2 => by simp only [b1, length_drop_same] at hl2; omega,
                    fun hl => by simp only [b1, length_drop_same] at hl; omega,
                    by simp only [b1, length_drop_same]; omega⟩
                | top tt =>
                  simp only [isOddBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hoddC
                  simp only [biColOddActive, hcc] at hactC
                  refine ⟨by simp only [b1, length_drop_same]; omega,
                    fun _ hl2 => by simp only [b1, length_drop_same] at hl2; omega,
                    fun hl => by simp only [b1, length_drop_same] at hl; omega,
                    by simp only [b1, length_drop_same]; exact ⟨by omega, fun _ => by omega⟩⟩
                | _ => simp only [biColOddActive, hcc] at hactC
              -- Column `d` becomes `biColEven` AND `biTrigBlocked` after `b1.drop p d`!
              have hnewK1 : (b1 d).length = K - 1 →
                  mineLoAll.testBit (bit (K + 4) d (K - 1)) = true ∨
                  (oppLoAll.testBit (bit (K + 4) d (K - 1)) = true ∧ looseAll.testBit d = true ∧ shiftedAll.testBit d = false) := by
                intro hlen
                simp only [b1, length_drop_ne _ _ hne_cd.symm] at hlen
                cases hcd : st.cols[d] with
                | low r0 =>
                  simp only [isOddBandCol, hcd, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hoddD
                  simp only [biColOddActive, hcd] at hactD
                  right
                  have hmd := hinv.colMode d hd_sz; simp only [hcd] at hmd
                  refine ⟨?_, ?_, ?_⟩
                  · dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                    exact testBit_biOppLoFill w d (K - 1) hd_w hd_sz
                      ⟨r0, hcd, by omega, by omega, .inr ⟨hoddD.2, .inl (by omega)⟩⟩
                  · dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; right
                    exact (testBit_biLooseFill w d).2 ⟨hd_sz, hd_w, .inr ⟨r0, hcd, by omega⟩⟩
                  · cases hshd : shiftedAll.testBit d
                    · rfl
                    · dsimp only [shiftedAll] at hshd
                      rw [lor_eq, Nat.testBit_or, Bool.or_eq_true, testBit_biShiftedFill] at hshd
                      rcases hshd with h1 | ⟨_, _, h2 | h2⟩
                      · rw [hmd.2.2.1] at h1; cases h1
                      · rw [hcd] at h2; cases h2
                      · rw [hcd] at h2; cases h2
                | midOdd | midEvenShifted => simp only [biColOddActive, hcd] at hactD; omega
                | top tt => simp only [biColOddActive, hcd] at hactD; omega
                | _ => simp only [biColOddActive, hcd] at hactD
              have hevD2 : biColEven K T m p oppLoAll looseAll st.cols[d] d (b1.drop p d) := by
                cases hcd : st.cols[d] with
                | low r0 =>
                  simp only [isOddBandCol, hcd, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hoddD
                  simp only [biColOddActive, hcd] at hactD
                  refine ⟨by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; omega,
                    fun hl1 => by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl1; omega,
                    fun hl => by
                      simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl
                      left; rw [has_drop]; right
                      exact ⟨rfl, rfl, by simp only [b1, length_drop_ne _ _ hne_cd.symm]; omega⟩,
                    by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; exact ⟨by omega, fun _ => by omega⟩⟩
                | midOdd | midEvenShifted =>
                  simp only [biColOddActive, hcd] at hactD
                  refine ⟨by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; omega,
                    fun hl1 hl2 => by
                      simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl1 hl2 ⊢
                      rw [has_drop]; right
                      exact ⟨rfl, rfl, by simp only [length_drop_ne _ _ hne_cd.symm]; omega⟩,
                    fun hl => by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl; omega,
                    by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; omega⟩
                | top tt =>
                  simp only [isOddBandCol, hcd, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hoddD
                  simp only [biColOddActive, hcd] at hactD
                  refine ⟨by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; omega,
                    fun _ hl2 => by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl2; omega,
                    fun hl => by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm] at hl; omega,
                    by simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; exact ⟨by omega, fun _ => by omega⟩⟩
                | _ => simp only [biColOddActive, hcd] at hactD
              have hblkD2 : biTrigBlocked K m p st.cols[d] d (b1.drop p d) := by
                cases hcd : st.cols[d] with
                | low r0 =>
                  simp only [biColOddActive, hcd] at hactD
                  simp only [biTrigBlocked]
                  rw [has_drop]; right; exact ⟨rfl, rfl, by simp only [b1, length_drop_ne _ _ hne_cd.symm]; omega⟩
                | midOdd | midEvenShifted =>
                  simp only [biColOddActive, hcd] at hactD
                  simp only [biTrigBlocked]
                  by_cases hlt : (b' d).length + 1 < K + 2 * m
                  · left; simp only [b1, length_drop_same, length_drop_ne _ _ hne_cd.symm]; exact hlt
                  · right; rw [has_drop]; right
                    exact ⟨rfl, rfl, by simp only [b1, length_drop_ne _ _ hne_cd.symm]; omega⟩
                | top tt =>
                  simp only [biColOddActive, hcd] at hactD
                  simp only [biTrigBlocked]
                  rw [has_drop]; right; exact ⟨rfl, rfl, by simp only [b1, length_drop_ne _ _ hne_cd.symm]; omega⟩
                | _ => simp only [biColOddActive, hcd] at hactD
              refine hfinish d hleg2 (hlift_p d hleg2 hnewK1 ⟨?_, ?_⟩)
              · intro x hx hxw hxpm
                have hxc : x ≠ c := fun e => by subst x; rw [hpm] at hxpm; cases hxpm
                have hxd : x ≠ d := fun e => by
                  subst x
                  have hd_in : pmask.testBit d = true := (hpmask_iff d).2 (.inr ⟨(a0, b0), hmem0, by
                    dsimp only [d]; rcases hc0 with hca | hcb
                    · dsimp only at hca; rw [← hca]; simp
                    · dsimp only at hcb; rw [← hcb]; simp [hne0.symm]⟩)
                  rw [hxpm] at hd_in; cases hd_in
                exact biColEven_drop_ne hxd (biColEven_drop_ne hxc (hbi'.unpaired x hx hxw hxpm))
              · intro a b_col hmem ha_sz hb_sz
                by_cases hEqp : (a, b_col) = (a0, b0)
                · injection hEqp with h1 h2; subst a; subst b_col
                  right
                  rcases hc0 with hca | hcb
                  · dsimp only at hca
                    have hd_eq : d = b0 := by dsimp only [d]; rw [← hca]; simp
                    have hevA2 : biColEven K T m p oppLoAll looseAll st.cols[a0] a0 (b1.drop p d) := by
                      have := biColEven_drop_ne (q := p) hne_cd hevC1; simpa [hca] using this
                    refine ⟨hevA2, by simpa [hd_eq] using hevD2, .inr (by simpa [hd_eq] using hblkD2)⟩
                  · dsimp only at hcb
                    have hd_eq : d = a0 := by dsimp only [d]; rw [← hcb]; simp [hne0.symm]
                    have hevB2 : biColEven K T m p oppLoAll looseAll st.cols[b0] b0 (b1.drop p d) := by
                      have := biColEven_drop_ne (q := p) hne_cd hevC1; simpa [hcb] using this
                    refine ⟨by simpa [hd_eq] using hevD2, hevB2, .inl (by simpa [hd_eq] using hblkD2)⟩
                · have hca : a ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inl e) hc0)
                  have hcb : b_col ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inr e) hc0)
                  have hd_in0 : a0 = d ∨ b0 = d := by
                    dsimp [d]; rcases hc0 with rfl | rfl; simp; simp [hne0.symm]
                  have hda : a ≠ d := fun e => hEqp (hpairs_uniq d ⟨(a0, b0), hmem0, hd_in0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inl e) hd_in0)
                  have hdb : b_col ≠ d := fun e => hEqp (hpairs_uniq d ⟨(a0, b0), hmem0, hd_in0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inr e) hd_in0)
                  rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
                  · exact .inl ⟨biColOddActive_drop_ne hda (biColOddActive_drop_ne hca h1),
                                biColOddActive_drop_ne hdb (biColOddActive_drop_ne hcb h2)⟩
                  · refine .inr ⟨biColEven_drop_ne hda (biColEven_drop_ne hca h1),
                                 biColEven_drop_ne hdb (biColEven_drop_ne hcb h2), ?_⟩
                    rcases h3 with h3a | h3b
                    · exact .inl (biTrigBlocked_drop_ne hda (biTrigBlocked_drop_ne hca h3a))
                    · exact .inr (biTrigBlocked_drop_ne hdb (biTrigBlocked_drop_ne hcb h3b))
          · -- Already-resolved pair `(a0, b0)`: `c` is in `biColEven`, so same-column reply!
            have hevC : biColEven K T m p oppLoAll looseAll st.cols[c] c b' := by
              rcases hc0 with rfl | rfl; exact hevA; exact hevB
            obtain ⟨hleg2, hnewK1, hevC2, hblkC2⟩ := hsame_even hevC
            refine hfinish c hleg2 (hlift_p c hleg2 hnewK1 ⟨?_, ?_⟩)
            · intro x hx hxw hxpm
              have hne : x ≠ c := fun e => by subst e; rw [hpm] at hxpm; cases hxpm
              exact biColEven_drop_ne hne (biColEven_drop_ne hne (hbi'.unpaired x hx hxw hxpm))
            · intro a b_col hmem ha_sz hb_sz
              by_cases hEqp : (a, b_col) = (a0, b0)
              · injection hEqp with h1 h2; subst h1; subst h2
                right
                rcases hc0 with rfl | rfl
                · refine ⟨hevC2, biColEven_drop_ne hne0.symm (biColEven_drop_ne hne0.symm hevB), ?_⟩
                  rcases hblk0 with hba | hbb
                  · exact .inl (hblkC2 hba)
                  · exact .inr (biTrigBlocked_drop_ne hne0.symm (biTrigBlocked_drop_ne hne0.symm hbb))
                · refine ⟨biColEven_drop_ne hne0 (biColEven_drop_ne hne0 hevA), hevC2, ?_⟩
                  rcases hblk0 with hba | hbb
                  · exact .inl (biTrigBlocked_drop_ne hne0 (biTrigBlocked_drop_ne hne0 hba))
                  · exact .inr (hblkC2 hbb)
              · have hca : a ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inl e) hc0)
                have hcb : b_col ≠ c := fun e => hEqp (hpairs_uniq c ⟨(a0, b0), hmem0, hc0⟩ (a, b_col) (a0, b0) hmem hmem0 (.inr e) hc0)
                rcases hbi'.paired a b_col hmem ha_sz hb_sz with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
                · exact .inl ⟨biColOddActive_drop_ne hca (biColOddActive_drop_ne hca h1),
                              biColOddActive_drop_ne hcb (biColOddActive_drop_ne hcb h2)⟩
                · refine .inr ⟨biColEven_drop_ne hca (biColEven_drop_ne hca h1),
                               biColEven_drop_ne hcb (biColEven_drop_ne hcb h2), ?_⟩
                  rcases h3 with h3a | h3b
                  · exact .inl (biTrigBlocked_drop_ne hca (biTrigBlocked_drop_ne hca h3a))
                  · exact .inr (biTrigBlocked_drop_ne hcb (biTrigBlocked_drop_ne hcb h3b))
    -- Establish initial `BIInv` on `b` from `BandInv2`!
    refine hmain (empties (K + 2 * m + T) b w) b rfl ?_ hnp
    refine ⟨hinv.fits, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro c hc
      left; dsimp only [mineLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; left
      exact (hinv.mineLo c (K - 1) (by omega)).2 ⟨by omega, hc⟩
    · intro c r hrK hc
      dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; left
      exact (hinv.oppLo c r (by omega)).2 ⟨hrK, hc⟩
    · intro c r hr1 hr2 hc
      dsimp only [oppTopAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; left
      exact (hinv.oppTop c r (by omega)).2 ⟨hr1, hr2, hc⟩
    · intro c r hr1 hr2 hc
      rcases hinv.mid_above c r hr1 hr2 hc with ⟨hK0, hqK, hlo⟩ | hsup
      · left; refine ⟨hK0, ?_, ?_⟩
        · dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; left
          exact (hinv.oppLo c (K - 1) (by omega)).2 ⟨by omega, hqK⟩
        · dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, hlo]; rfl
      · exact .inr hsup
    · intro c r hr1 hr2 hpk hsh hmod
      have hsh0 : st.shifted.testBit c = false := by
        cases hs : st.shifted.testBit c; rfl
        have : shiftedAll.testBit c = true := by dsimp only [shiftedAll]; rw [lor_eq, Nat.testBit_or, hs]; rfl
        rw [hsh] at this; cases this
      exact hinv.mid_even c r hr1 hr2 hpk hsh0 hmod
    · intro c r hr1 hr2 hqk hlo hmod
      cases hl0 : st.loose.testBit c with
      | true => exact hinv.mid_loose c r hr1 hr2 hqk hl0 hmod
      | false =>
        dsimp only [looseAll] at hlo
        rw [lor_eq, Nat.testBit_or, hl0, Bool.false_or, testBit_biLooseFill] at hlo
        obtain ⟨hc_sz, _, hml | ⟨r0, hcr, _⟩⟩ := hlo
        · have hmc := hinv.colMode c hc_sz; simp only [hml] at hmc
          intro hx; have := has_lt hx; omega
        · have hmc := hinv.colMode c hc_sz; simp only [hcr] at hmc
          intro hx; have := has_lt hx; omega
    · intro c hqk hlo
      have hlo0 : st.loose.testBit c = false := by
        cases hl : st.loose.testBit c; rfl
        have : looseAll.testBit c = true := by dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, hl]; rfl
        rw [hlo] at this; cases this
      exact hinv.mid_odd_K c hqk hlo0
    · intro c r hr1 hr2 hqk hlo hsh hmod
      have hlo0 : st.loose.testBit c = false := by
        cases hl : st.loose.testBit c; rfl
        have : looseAll.testBit c = true := by dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, hl]; rfl
        rw [hlo] at this; cases this
      have hsh0 : st.shifted.testBit c = false := by
        cases hs : st.shifted.testBit c; rfl
        have : shiftedAll.testBit c = true := by dsimp only [shiftedAll]; rw [lor_eq, Nat.testBit_or, hs]; rfl
        rw [hsh] at this; cases this
      exact hinv.mid_odd_even c r hr1 hr2 hqk hlo0 hsh0 hmod
    · -- Initial unpaired columns satisfy `biColEven`
      intro c hc hcw hpm
      have hev := hcol_even_spec c hc hpm
      have hmc := hinv.colMode c hc
      cases hcc : st.cols[c] with
      | low r0 =>
        simp only [isEvenBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hev
        simp only [hcc] at hmc
        refine ⟨by omega, fun hl1 => by omega, fun hl => by omega,
          by exact ⟨by omega, fun h => by omega⟩⟩
      | midLoose =>
        simp only [hcc] at hmc
        refine ⟨by omega, fun hl1 => by omega, fun _ => ?_, by omega⟩
        right; refine ⟨?_, ?_⟩
        · dsimp only [oppLoAll]; rw [lor_eq, Nat.testBit_or, Bool.or_eq_true]; left
          exact (hinv.oppLo c (K - 1) (by omega)).2 ⟨by omega, hmc.2.1⟩
        · dsimp only [looseAll]; rw [lor_eq, Nat.testBit_or, hmc.2.2.1]; rfl
      | midEven =>
        simp only [hcc] at hmc
        refine ⟨by omega, fun _ _ => hmc.2.2.2.2.1, fun _ => .inl hmc.2.2.2.1, by omega⟩
      | midUsed =>
        simp only [hcc] at hmc
        refine ⟨by omega, fun _ _ => hmc.2.2.2.1, fun hl => by omega, by omega⟩
      | top tt =>
        simp only [isEvenBandCol, hcc, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hev
        simp only [hcc] at hmc
        refine ⟨by omega, fun _ hl2 => by omega, fun hl => by omega,
          by exact ⟨by omega, fun h => by omega⟩⟩
      | midOdd | midEvenShifted => simp only [isEvenBandCol, hcc] at hev; cases hev
    · -- Initial paired columns satisfy `biColOddActive`
      intro a b_col hmem ha_sz hb_sz
      have hs := hcol_odd_spec a b_col hmem
      obtain ⟨_, _, hoa, hob⟩ := hs.2.2.2
      have hact_of_odd : ∀ u (hu : u < st.cols.size),
          isOddBandCol K T st.loose u st.cols[u] = true → biColOddActive K m p st.cols[u] u b := by
        intro u hu ho
        have hmu := hinv.colMode u hu
        cases hcu : st.cols[u] with
        | low r0 => simp only [hcu] at hmu; exact hmu.1
        | midOdd | midEvenShifted =>
          simp only [hcu] at hmu
          exact ⟨hmu.1, hmu.2.1, hmu.2.2.1, hmu.2.2.2.2.1⟩
        | top tt => simp only [hcu] at hmu; exact hmu.1
        | _ => simp only [isOddBandCol, hcu] at ho; cases ho
      exact .inl ⟨hact_of_odd a ha_sz hoa, hact_of_odd b_col hb_sz hob⟩

/-! ## `band2_reply_sound` and `band2_table_sound` -/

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

private theorem colMode1_of_bandInv2 {w K T m : Nat} {p : Player} {b : Board} {st : BandState2}
    (hinv : BandInv2 w K T m p b st) (c : Nat) (hc : c < st.cols.size) :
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

private theorem band2_reply_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable2}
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
    (hrep : checkReplyAfter2 w K T win tbl mineLo oppLo mineTop oppTop shifted loose cols1 rep = true)
    (hIH : ∀ b2 j st2, empties (K + 2 * m + T) b2 w < empties (K + 2 * m + T) b1 w →
      tbl.get? j = some st2 → BandInv2 w K T m p b2 st2 → ¬b2.Four w (K + 2 * m + T) p →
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
    simp only [checkReplyAfter2] at hrep
    exact absurd (checkPSureWin2_sound hK hm hfits1 hmineLo1 hoppLo1 hmineTop1
      hpsure_lo_mode hmid_even1 hmid_loose1 hmid_odd_K1 hmid_odd_even1 hrep) hnp1
  | winLow d =>
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
    simp only [checkReplyAfter2] at hrep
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
  | enterMidOdd _ | midLooseStep _ | midEvenStep _ => simp [checkReplyAfter2] at hrep

theorem band2_table_sound {w K T m : Nat} {win : Bool} {p : Player} {tbl : BandTable2}
    (hK : 2 ≤ K) (hm : 2 ≤ m)
    (htbl : checkBandTable2 w K T win tbl = true) :
    ∀ n b (i : Nat) st, empties (K + 2 * m + T) b w = n →
      tbl.get? i = some st → BandInv2 w K T m p b st → ¬b.Four w (K + 2 * m + T) p →
      Holds w (K + 2 * m + T) win p b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b i st hn hget hinv hnp
    have hchk : checkBandState2 w K T win tbl st = true :=
      checkBandTree2_lookup tbl.depth tbl.tree i st htbl hget
    simp only [checkBandState2, both_iff, beq_iff] at hchk
    obtain ⟨hsize, hql, hqt, hleaf⟩ := hchk
    cases hlf : st.leaf with
    | pSureWin =>
      simp only [hlf] at hleaf
      exact absurd (checkPSureWin2_sound hK hm hinv.fits hinv.mineLo hinv.oppLo hinv.mineTop
        (fun c hc => by
          have hm' := hinv.colMode c hc
          cases hcc : st.cols[c] <;> simp only [hcc] at hm' ⊢ <;> try trivial
          · exact hm'.1
          · exact hm'.1
          · omega)
        hinv.mid_even hinv.mid_loose hinv.mid_odd_K hinv.mid_odd_even hleaf) hnp
    | topQuietAll =>
      simp only [hlf, both_iff, Bool.not_eq_true'] at hleaf
      rcases hleaf with ⟨rfl, htqa⟩
      exact topQuietAll2_sound hK hm hinv hnp htqa
    | baseInverse pairs =>
      simp only [hlf, both_iff, Bool.not_eq_true'] at hleaf
      rcases hleaf with ⟨rfl, hbi⟩
      exact baseInverse2_sound hK hm hinv hnp hbi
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
        have hcm := checkAllCols2_get w hcols_ok c hleg.1
        unfold checkColMove2 at hcm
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
            refine band2_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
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
              refine band2_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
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
                refine band2_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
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
              refine band2_reply_sound hK hm hfits1 hnp1 (by rw [Array.size_set, hsize])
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

private theorem bandInv2_empty {w K T m : Nat} {p : Player} {st : BandState2}
    (hK : 2 ≤ K)
    (hml : st.mineLo = 0) (hol : st.oppLo = 0) (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hsh : st.shifted = 0) (hlo : st.loose = 0)
    (hcols : st.cols = initCols2 w) :
    BandInv2 w K T m p .empty st := by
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

private theorem not_four_single2 {w h c : Nat} {p : Player} :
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

private theorem bandInv2_open {w K T m c : Nat} {st : BandState2}
    (hK : 2 ≤ K) (hc : c < w)
    (hml : st.mineLo = 2 ^ bit (K + 4) c 0) (hol : st.oppLo = 0)
    (hmt : st.mineTop = 0) (hot : st.oppTop = 0)
    (hsh : st.shifted = 0) (hlo : st.loose = 0)
    (hcols : st.cols = (initCols2 w).set c (.low 1) (by simp [initCols2]; exact hc)) :
    BandInv2 w K T m .first (Board.empty.drop .first c) st := by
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

theorem band2_secondWins_all {w K T : Nat} {tbl : BandTable2}
    (hK : 2 ≤ K) (hok : checkBandSecond2 w K T true tbl = true) :
    ∀ m, 2 ≤ m → SecondWins w (K + 2 * m + T) := by
  intro m hm
  rw [checkBandSecond2, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch2_elim hok.2
  have hholds := band2_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv2_empty hK hml hol hmt hot hsh hlo hcols) not_four_empty
  rw [Holds, ite_eq_left rfl, empties_empty] at hholds
  exact secondWins_of_forces hholds

theorem band2_not_firstWins_all {w K T : Nat} {tbl : BandTable2}
    (hK : 2 ≤ K) (hok : checkBandSecond2 w K T false tbl = true) :
    ∀ m, 2 ≤ m → ¬FirstWins w (K + 2 * m + T) := by
  intro m hm ⟨s₁, hs₁⟩
  rw [checkBandSecond2, both_iff] at hok
  obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch2_elim hok.2
  have hholds := band2_table_sound (p := .second) hK hm hok.1 _ .empty 0 st rfl hget
    (bandInv2_empty hK hml hol hmt hot hsh hlo hcols) not_four_empty
  rw [Holds, ite_eq_right (by simp), empties_empty] at hholds
  have hdef := playFrom_defend (p := .second)
    (s := fun | .first => s₁ | .second => defend w (K + 2 * m + T) .second)
    rfl _ _ _ (empties_empty _ w) hholds
  exact hdef (hs₁ (defend w (K + 2 * m + T) .second))

theorem band2_firstWins_all {w K T c : Nat} {tbl : BandTable2}
    (hK : 2 ≤ K) (hok : checkBandFirst2 w K T true c tbl = true) :
    ∀ m, 2 ≤ m → FirstWins w (K + 2 * m + T) := by
  intro m hm
  unfold checkBandFirst2 at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch2_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band2_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv2_open hK hc hml hol hmt hot hsh hlo hcols) not_four_single2
    rw [Holds, ite_eq_left rfl] at hholds
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    refine firstWins_of_forces ?_
    rw [← hemp, Forces, ite_eq_left rfl]
    exact ⟨c, hleg, .inr hholds⟩
  · simp at hok

theorem band2_not_secondWins_all {w K T c : Nat} {tbl : BandTable2}
    (hK : 2 ≤ K) (hok : checkBandFirst2 w K T false c tbl = true) :
    ∀ m, 2 ≤ m → ¬SecondWins w (K + 2 * m + T) := by
  intro m hm ⟨s₂, hs₂⟩
  unfold checkBandFirst2 at hok
  split at hok
  · next hc =>
    rw [both_iff] at hok
    obtain ⟨htbl, hmatch⟩ := hok
    obtain ⟨st, hget, hml, hol, hmt, hot, hsh, hlo, hcols⟩ := checkStateMatch2_elim hmatch
    have hleg : Board.empty.Legal w (K + 2 * m + T) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hholds := band2_table_sound (p := .first) hK hm htbl _ (Board.empty.drop .first c) 0 st rfl hget
      (bandInv2_open hK hc hml hol hmt hot hsh hlo hcols) not_four_single2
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

theorem band2_draw_of_tables {w K1 T1 K2 T2 c m1 m2 : Nat} {tblFirst tblSecond : BandTable2}
    (hK1 : 2 ≤ K1) (hm1 : 2 ≤ m1)
    (hK2 : 2 ≤ K2) (hm2 : 2 ≤ m2)
    (heq : K1 + 2 * m1 + T1 = K2 + 2 * m2 + T2)
    (h1 : checkBandFirst2 w K1 T1 false c tblFirst = true)
    (h2 : checkBandSecond2 w K2 T2 false tblSecond = true) :
    Draw w (K2 + 2 * m2 + T2) := by
  unfold checkBandFirst2 at h1
  split at h1
  · next hc =>
    rw [both_iff] at h1
    obtain ⟨htbl1, hmatch1⟩ := h1
    obtain ⟨st1, hget1, hml1, hol1, hmt1, hot1, hsh1, hlo1, hcols1⟩ := checkStateMatch2_elim hmatch1
    rw [checkBandSecond2, both_iff] at h2
    obtain ⟨st2, hget2, hml2, hol2, hmt2, hot2, hsh2, hlo2, hcols2⟩ := checkStateMatch2_elim h2.2
    have hleg : Board.empty.Legal w (K1 + 2 * m1 + T1) c := ⟨hc, by simp [Board.empty]; omega⟩
    have hh1 := band2_table_sound (p := .first) hK1 hm1 htbl1 _ (Board.empty.drop .first c) 0 st1 rfl hget1
      (bandInv2_open hK1 hc hml1 hol1 hmt1 hot1 hsh1 hlo1 hcols1) not_four_single2
    rw [Holds, ite_eq_right (by simp)] at hh1
    have hemp := empties_drop (p := .first) hleg
    rw [empties_empty] at hemp
    have hnf_sec1 : ¬Forces w (K1 + 2 * m1 + T1) .second (w * (K1 + 2 * m1 + T1)) .first .empty := by
      rw [← hemp, Forces, ite_eq_right (by simp)]
      intro hf; exact hh1 (hf c hleg).2
    have hnf_sec : ¬Forces w (K2 + 2 * m2 + T2) .second (w * (K2 + 2 * m2 + T2)) .first .empty := by
      rwa [← heq]
    have hh2 := band2_table_sound (p := .second) hK2 hm2 h2.1 _ .empty 0 st2 rfl hget2
      (bandInv2_empty hK2 hml2 hol2 hmt2 hot2 hsh2 hlo2 hcols2) not_four_empty
    rw [Holds, ite_eq_right (by simp), empties_empty] at hh2
    exact draw_of_not_forces hnf_sec hh2
  · simp at h1

end LeanC4PL.BandV2
