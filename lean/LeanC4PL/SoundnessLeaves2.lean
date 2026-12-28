import LeanC4PL.SoundnessLeaves

/-!
# LeanC4PL.SoundnessLeaves2

Soundness proofs for the remaining atomic leaves of `C4Lang`:
- `checkPairInF_sound`, `checkPair_sound` (`pair c1 c2` and `DuelExit.pair`)
- `checkSwitchInF_sound`, `checkSwitch_sound` (`switch c1 c2` and `DuelExit.switch`)
- `checkStaticThreat_sound` (`.tooLate`, `.safePairs`, `.steady`)
-/

namespace LeanC4PL

open Connect4

/-! ## Helper: `landing` Characterization & `stripes` / `evenlyInF` -/

theorem landing_spec {w h F next0 c : Nat} {b : Board} {p : Player} {mine0 opp0 : Nat}
    {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity}
    (hgm : GoalMatches { w, h, mine0, opp0, next0, footprint := F, threats := G, tempo, kappa } p b)
    (hcw : c < w) (hFc : F.testBit c = true) (hne : landing h next0 c ≠ 0) :
    (b c).length < h ∧ landing h next0 c = 2 ^ bit h c (b c).length := by
  have hlt : (b c).length < h := by
    obtain ⟨i, hi⟩ := ne_zero_iff.1 hne
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [landing, land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_column (by omega) hr] at hi
    obtain ⟨hnx, ex, hrh⟩ := hi
    rw [ex] at hnx
    have := (hgm.next c r hr hcw hFc).1 hnx
    omega
  refine ⟨hlt, ?_⟩
  apply Nat.eq_of_testBit_eq; intro i
  obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
  rw [landing, land_eq, Nat.testBit_and, Nat.testBit_two_pow]
  cases e : decide (bit h c (b c).length = bit h x r) with
  | true =>
    rw [decide_eq_true_eq] at e
    obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlt) hr).1 e
    rw [(hgm.next c _ hr hcw hFc).2 rfl, (testBit_column (by omega) hr).2 ⟨rfl, hlt⟩]; rfl
  | false =>
    rw [decide_eq_false_iff_not] at e
    rw [Bool.and_eq_false_iff]
    by_cases exc : x = c
    · subst exc; left; rw [Bool.eq_false_iff]; intro hnx
      exact e (by rw [(hgm.next x r hr hcw hFc).1 hnx])
    · right; rw [Bool.eq_false_iff]; intro hcol
      exact exc ((testBit_column (by omega) hr).1 hcol).1

theorem testBit_stripes {h w c r : Nat} (hr : r < h) :
    (stripes h w).testBit (bit h c r) = true ↔ c < w ∧ (h - 1 - r) % 2 = 0 := by
  induction w with
  | zero =>
    have : stripes h 0 = 0 := rfl
    rw [this]; simp
  | succ w ih =>
    have e : stripes h (w + 1) = stripes h w ||| (odds h <<< (w * (h + 1))) := rfl
    rw [e, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨hge, ho⟩)
      · exact ⟨by omega, h2⟩
      · have hc_ge : w ≤ c := by
          unfold bit at hge
          apply Classical.byContradiction; intro hlt
          have h1 : (c + 1) * (h + 1) ≤ w * (h + 1) := Nat.mul_le_mul_right (h + 1) (by omega)
          rw [Nat.add_mul, Nat.one_mul] at h1; omega
        by_cases ec : c = w
        · subst ec
          have hsub : bit h c r - c * (h + 1) = r := by unfold bit; omega
          rw [hsub, testBit_odds hr] at ho
          exact ⟨by omega, ho⟩
        · have hsub_ge : h ≤ bit h c r - w * (h + 1) := by
            unfold bit
            have h1 : (w + 1) * (h + 1) ≤ c * (h + 1) := Nat.mul_le_mul_right (h + 1) (by omega)
            rw [Nat.add_mul, Nat.one_mul] at h1; omega
          have hlt_odds : ∀ k, odds k < 2 ^ k := by
            intro k; induction k with
            | zero => show 0 < 2 ^ 0; omega
            | succ k ihk =>
              have ek : odds (k + 1) = (2 ^ (k + 1) - 1) ^^^ odds k := rfl
              rw [ek]
              exact Nat.xor_lt_two_pow (by omega) (Nat.lt_trans ihk (Nat.pow_lt_pow_right (by omega) (by omega)))
          have hlt2 : odds h < 2 ^ (bit h c r - w * (h + 1)) :=
            Nat.lt_of_lt_of_le (hlt_odds h) (Nat.pow_le_pow_right (by omega) hsub_ge)
          rw [Nat.testBit_lt_two_pow hlt2] at ho; simp at ho
    · rintro ⟨hcw, ho⟩
      by_cases ec : c = w
      · subst ec; right
        refine ⟨by unfold bit; omega, ?_⟩
        have hsub : bit h c r - c * (h + 1) = r := by unfold bit; omega
        rw [hsub, testBit_odds hr]; exact ho
      · left; exact ⟨by omega, ho⟩

/-- Number of empty cells in `F \ C` up to column `w`. -/
def emptiesDiff (h F C : Nat) (b : Board) : Nat → Nat
  | 0 => 0
  | w + 1 => emptiesDiff h F C b w +
      if F.testBit w = true ∧ C.testBit w = false then h - (b w).length else 0

theorem emptiesDiff_zero {h F : Nat} {b : Board} {w : Nat} :
    emptiesDiff h F 0 b w = emptiesIn h F b w := by
  induction w with
  | zero => rfl
  | succ w ih => simp [emptiesDiff, emptiesIn, ih]

theorem emptiesDiff_drop_ge {h F C w c : Nat} {b : Board} {p : Player} (hw : w ≤ c) :
    emptiesDiff h F C (b.drop p c) w = emptiesDiff h F C b w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    have hne : w ≠ c := by omega
    simp only [emptiesDiff, ih (by omega), length_drop_ne _ _ hne]

theorem emptiesDiff_drop_mem {w h F C c : Nat} {b : Board} {p : Player}
    (hlc : b.Legal w h c) (hFc : F.testBit c = true) (hCc : C.testBit c = false) :
    emptiesDiff h F C (b.drop p c) w + 1 = emptiesDiff h F C b w := by
  obtain ⟨hcw, hch⟩ := hlc
  induction w with
  | zero => omega
  | succ w ih =>
    rcases Nat.lt_or_ge c w with hlt | hge
    · have hne : w ≠ c := by omega
      simp only [emptiesDiff, length_drop_ne _ _ hne]
      have := ih hlt; omega
    · have ec : c = w := by omega
      subst ec
      simp only [emptiesDiff, emptiesDiff_drop_ge (Nat.le_refl c), length_drop_same, hFc, hCc, and_self, ite_true]
      omega

theorem emptiesDiff_drop_not_mem {h F C c : Nat} {b : Board} {p : Player}
    (hskip : F.testBit c = false ∨ C.testBit c = true) :
    ∀ w, emptiesDiff h F C (b.drop p c) w = emptiesDiff h F C b w := by
  intro w
  induction w with
  | zero => rfl
  | succ w ih =>
    simp only [emptiesDiff, ih]
    by_cases ec : w = c
    · subst ec
      rcases hskip with hf | ht
      · simp [hf]
      · simp [ht]
    · rw [length_drop_ne _ _ ec]

theorem emptiesDiff_pos {h F C w : Nat} {b : Board} (hp : 0 < emptiesDiff h F C b w) :
    ∃ c, c < w ∧ F.testBit c = true ∧ C.testBit c = false ∧ (b c).length < h := by
  induction w with
  | zero => simp [emptiesDiff] at hp
  | succ w ih =>
    by_cases h0 : emptiesDiff h F C b w = 0
    · simp only [emptiesDiff, h0, Nat.zero_add] at hp
      split at hp
      · next hFC => exact ⟨w, by omega, hFC.1, hFC.2, by omega⟩
      · omega
    · obtain ⟨c, h1, h2, h3, h4⟩ := ih (by omega)
      exact ⟨c, by omega, h2, h3, h4⟩

theorem evenlyInF_sound {w h F C odd : Nat} {b : Board}
    (_hfits : Fits w h b)
    (hodd : ∀ c, c < w → F.testBit c = true →
      (some? (odd &&& column h h c) = true ↔ (h - (b c).length) % 2 = 1)) :
    ∀ k, k ≤ w → (evenlyInF h odd F C k = true ↔ emptiesDiff h F C b k % 2 = 0) := by
  intro k hk
  induction k with
  | zero => change true = true ↔ 0 % 2 = 0; simp
  | succ k ih =>
    have e : evenlyInF h odd F C (k + 1) =
        Bool.rec (evenlyInF h odd F C k)
          (Bool.rec (Bool.xor (evenlyInF h odd F C k) (some? (odd &&& column h h k)))
            (evenlyInF h odd F C k) (C.testBit k)) (F.testBit k) := rfl
    rw [e, emptiesDiff]
    have ihk := ih (by omega)
    cases hFk : F.testBit k with
    | false => simpa using ihk
    | true =>
      cases hCk : C.testBit k with
      | true => simpa using ihk
      | false =>
        dsimp only
        simp only [and_self, ite_true]
        have hk_odd := hodd k (by omega) hFk
        cases hr : evenlyInF h odd F C k <;> cases hs : some? (odd &&& column h h k)
        · simp only [Bool.false_xor, Bool.false_eq_true, false_iff]
          rw [hr] at ihk; rw [hs] at hk_odd
          have h1 : emptiesDiff h F C b k % 2 ≠ 0 := by intro e; exact Bool.false_ne_true (ihk.2 e)
          have h2 : (h - (b k).length) % 2 ≠ 1 := by intro e; exact Bool.false_ne_true (hk_odd.2 e)
          omega
        · simp only [Bool.false_xor, true_iff]
          rw [hr] at ihk; rw [hs] at hk_odd
          have h1 : emptiesDiff h F C b k % 2 ≠ 0 := by intro e; exact Bool.false_ne_true (ihk.2 e)
          have h2 := hk_odd.1 rfl
          omega
        · simp only [Bool.true_xor, Bool.not_false, true_iff]
          rw [hr] at ihk; rw [hs] at hk_odd
          have h1 := ihk.1 rfl
          have h2 : (h - (b k).length) % 2 ≠ 1 := by intro e; exact Bool.false_ne_true (hk_odd.2 e)
          omega
        · simp only [Bool.true_xor, Bool.not_true, Bool.false_eq_true, false_iff]
          rw [hr] at ihk; rw [hs] at hk_odd
          have h1 := ihk.1 rfl
          have h2 := hk_odd.1 rfl
          omega

theorem next_stripes_odd_iff {w h F mine0 opp0 next0 : Nat} {G : ThreatMask} {tempo : TempoKind}
    {kappa : Polarity} {p : Player} {b : Board}
    (hgm : GoalMatches { w, h, mine0, opp0, next0, footprint := F, threats := G, tempo, kappa } p b) :
    ∀ c, c < w → F.testBit c = true →
      (some? (((next0 &&& colCells h F w) &&& stripes h w) &&& column h h c) = true ↔
        (h - (b c).length) % 2 = 1) := by
  intro c hcw hFc
  rw [some?_iff, ne_zero_iff]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_and, Bool.and_eq_true,
      Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr, testBit_column (by omega) hr] at hi
    obtain ⟨⟨⟨hnx, _, _, hrh⟩, hst⟩, ex, _⟩ := hi
    rw [ex] at hnx hst
    have er := (hgm.next c r hr hcw hFc).1 hnx
    have hpar := ((testBit_stripes hrh).1 hst).2
    omega
  · intro hodd
    have hlt : (b c).length < h := by have := hgm.fits.height c; omega
    refine ⟨bit h c (b c).length, ?_⟩
    rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_and, Bool.and_eq_true,
      Nat.testBit_and, Bool.and_eq_true, testBit_colCells (Nat.le_of_lt hlt),
      testBit_column (by omega) (Nat.le_of_lt hlt), testBit_stripes hlt]
    exact ⟨⟨⟨(hgm.next c _ (Nat.le_of_lt hlt) hcw hFc).2 rfl, hcw, hFc, hlt⟩, hcw, by omega⟩, rfl, hlt⟩

/-! ## Soundness of `checkPairInF` and `checkPair` -/

theorem checkPairInF_sound {w h mine0 opp0 next0 F : Nat} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity} {c1 c2 : Nat}
    (hc : checkPairInF w h mine0 opp0 next0 F G tempo kappa c1 c2 = true) :
    Valid { w, h, mine0, opp0, next0, footprint := F, threats := G, tempo, kappa } := by
  cases tempo with
  | swap => simp [checkPairInF] at hc
  | linear tin tout =>
    cases tin with
    | true => simp [checkPairInF] at hc
    | false =>
      cases tout with
      | true => simp [checkPairInF] at hc
      | false =>
        intro p s hgm
        unfold checkPairInF at hc
        dsimp only at hc
        simp only [both_iff, beq_iff, some?_iff, pick_iff, Bool.not_eq_true',
          lor_eq, land_eq, xor_eq, shl_eq, Nat.sub_eq, Nat.add_eq, Nat.blt_eq] at hc
        obtain ⟨hc1w, hc2w, hne_eq, hFc1, hFc2, hm1_ne, hm2_ne, htop_eq, hv, hh, hu, hd, hwin_p⟩ := hc
        have hcne : c1 ≠ c2 := fun e => by rw [e, Nat.beq_refl] at hne_eq; simp at hne_eq
        obtain ⟨hlt1, hm1_bit⟩ := landing_spec hgm hc1w hFc1 hm1_ne
        obtain ⟨hlt2, hm2_bit⟩ := landing_spec hgm hc2w hFc2 hm2_ne
        let m1 := landing h next0 c1
        let m2 := landing h next0 c2
        let pcells := m1 ||| m2
        let start := after next0 pcells &&& colCells h F w
        let low := onTop w h (winning h mine0) start
        -- Characterize `start`!
        have hstart_iff : ∀ c r, r ≤ h → (start.testBit (bit h c r) = true ↔
            c < w ∧ F.testBit c = true ∧ r < h ∧
            r = (if c = c1 ∨ c = c2 then (s c).length + 1 else (s c).length)) := by
          intro c r hr
          simp only [start, pcells, m1, m2, after, xor_eq, shl_eq, Nat.testBit_and, Bool.and_eq_true,
            testBit_colCells hr, Nat.testBit_xor, Nat.testBit_or, hm1_bit, hm2_bit,
            Nat.testBit_two_pow, Nat.testBit_shiftLeft]
          constructor
          · rintro ⟨hx, hcw, hFc, hrh⟩
            refine ⟨hcw, hFc, hrh, ?_⟩
            by_cases h12 : c = c1 ∨ c = c2
            · simp only [h12, ite_true]
              have hpm_at : (decide (bit h c1 (s c1).length = bit h c r) || decide (bit h c2 (s c2).length = bit h c r)) =
                  decide (r = (s c).length) := by
                rcases h12 with rfl | rfl
                · by_cases er : r = (s c).length
                  · subst er; simp
                  · rw [decide_eq_false er]
                    have e1 : decide (bit h c (s c).length = bit h c r) = false := by
                      rw [decide_eq_false_iff_not]; intro k; exact er ((bit_inj (Nat.le_of_lt hlt1) hr).1 k).2.symm
                    have e2 : decide (bit h c2 (s c2).length = bit h c r) = false := by
                      rw [decide_eq_false_iff_not]; intro k; exact hcne ((bit_inj (Nat.le_of_lt hlt2) hr).1 k).1.symm
                    rw [e1, e2]; rfl
                · by_cases er : r = (s c).length
                  · subst er; simp
                  · rw [decide_eq_false er]
                    have e1 : decide (bit h c1 (s c1).length = bit h c r) = false := by
                      rw [decide_eq_false_iff_not]; intro k; exact hcne ((bit_inj (Nat.le_of_lt hlt1) hr).1 k).1
                    have e2 : decide (bit h c (s c).length = bit h c r) = false := by
                      rw [decide_eq_false_iff_not]; intro k; exact er ((bit_inj (Nat.le_of_lt hlt2) hr).1 k).2.symm
                    rw [e1, e2]; rfl
              have hnx_at : next0.testBit (bit h c r) = decide (r = (s c).length) := by
                cases er : decide (r = (s c).length) with
                | true => rw [decide_eq_true_eq] at er; exact (hgm.next c r hr hcw hFc).2 er
                | false =>
                  rw [decide_eq_false_iff_not] at er
                  rw [Bool.eq_false_iff]; intro k; exact er ((hgm.next c r hr hcw hFc).1 k)
              rw [hnx_at, hpm_at, Bool.xor_self, Bool.false_xor, Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true,
                decide_eq_true_eq, decide_eq_true_eq] at hx
              rcases hx with ⟨hge, heq | heq⟩
              · have : bit h c r = bit h c1 ((s c1).length + 1) := by rw [bit_up]; omega
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this; rfl
              · have : bit h c r = bit h c2 ((s c2).length + 1) := by rw [bit_up]; omega
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this; rfl
            · simp only [h12, ite_false]
              have hne1 : c ≠ c1 := fun e => h12 (.inl e)
              have hne2 : c ≠ c2 := fun e => h12 (.inr e)
              have hpm0 : (decide (bit h c1 (s c1).length = bit h c r) || decide (bit h c2 (s c2).length = bit h c r)) = false := by
                have e1 : decide (bit h c1 (s c1).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k; exact hne1 ((bit_inj (Nat.le_of_lt hlt1) hr).1 k).1.symm
                have e2 : decide (bit h c2 (s c2).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k; exact hne2 ((bit_inj (Nat.le_of_lt hlt2) hr).1 k).1.symm
                rw [e1, e2]; rfl
              have hsh0 : (decide (1 ≤ bit h c r) &&
                  (decide (bit h c1 (s c1).length = bit h c r - 1) || decide (bit h c2 (s c2).length = bit h c r - 1))) = false := by
                by_cases h1 : 1 ≤ bit h c r
                · rw [decide_eq_true h1, Bool.true_and]
                  have e1 : decide (bit h c1 (s c1).length = bit h c r - 1) = false := by
                    rw [decide_eq_false_iff_not]; intro k
                    have : bit h c r = bit h c1 ((s c1).length + 1) := by rw [bit_up]; omega
                    exact hne1 ((bit_inj hr (by omega)).1 this).1
                  have e2 : decide (bit h c2 (s c2).length = bit h c r - 1) = false := by
                    rw [decide_eq_false_iff_not]; intro k
                    have : bit h c r = bit h c2 ((s c2).length + 1) := by rw [bit_up]; omega
                    exact hne2 ((bit_inj hr (by omega)).1 this).1
                  rw [e1, e2]; rfl
                · rw [decide_eq_false h1, Bool.false_and]
              rw [hpm0, hsh0, Bool.xor_false, Bool.xor_false] at hx
              exact (hgm.next c r hr hcw hFc).1 hx
          · rintro ⟨hcw, hFc, hrh, er⟩
            refine ⟨?_, hcw, hFc, hrh⟩
            by_cases h12 : c = c1 ∨ c = c2
            · simp only [h12, ite_true] at er
              have hnx_f : next0.testBit (bit h c r) = false := by
                rw [Bool.eq_false_iff]; intro k
                have := (hgm.next c r hr hcw hFc).1 k; omega
              have hpm_f : (decide (bit h c1 (s c1).length = bit h c r) || decide (bit h c2 (s c2).length = bit h c r)) = false := by
                have e1 : decide (bit h c1 (s c1).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k
                  obtain ⟨ec, er'⟩ := (bit_inj (Nat.le_of_lt hlt1) hr).1 k; subst ec; omega
                have e2 : decide (bit h c2 (s c2).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k
                  obtain ⟨ec, er'⟩ := (bit_inj (Nat.le_of_lt hlt2) hr).1 k; subst ec; omega
                rw [e1, e2]; rfl
              rw [hnx_f, hpm_f, Bool.xor_false, Bool.false_xor, Bool.and_eq_true, decide_eq_true_eq,
                Bool.or_eq_true, decide_eq_true_eq, decide_eq_true_eq]
              rcases h12 with rfl | rfl
              · exact ⟨by rw [er, bit_up]; omega, .inl (by rw [er, bit_up]; omega)⟩
              · exact ⟨by rw [er, bit_up]; omega, .inr (by rw [er, bit_up]; omega)⟩
            · simp only [h12, ite_false] at er
              have hne1 : c ≠ c1 := fun e => h12 (.inl e)
              have hne2 : c ≠ c2 := fun e => h12 (.inr e)
              have hnx_t := (hgm.next c r hr hcw hFc).2 er
              have hpm0 : (decide (bit h c1 (s c1).length = bit h c r) || decide (bit h c2 (s c2).length = bit h c r)) = false := by
                have e1 : decide (bit h c1 (s c1).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k; exact hne1 ((bit_inj (Nat.le_of_lt hlt1) hr).1 k).1.symm
                have e2 : decide (bit h c2 (s c2).length = bit h c r) = false := by
                  rw [decide_eq_false_iff_not]; intro k; exact hne2 ((bit_inj (Nat.le_of_lt hlt2) hr).1 k).1.symm
                rw [e1, e2]; rfl
              have hsh0 : (decide (1 ≤ bit h c r) &&
                  (decide (bit h c1 (s c1).length = bit h c r - 1) || decide (bit h c2 (s c2).length = bit h c r - 1))) = false := by
                by_cases h1 : 1 ≤ bit h c r
                · rw [decide_eq_true h1, Bool.true_and]
                  have e1 : decide (bit h c1 (s c1).length = bit h c r - 1) = false := by
                    rw [decide_eq_false_iff_not]; intro k
                    have : bit h c r = bit h c1 ((s c1).length + 1) := by rw [bit_up]; omega
                    exact hne1 ((bit_inj hr (by omega)).1 this).1
                  have e2 : decide (bit h c2 (s c2).length = bit h c r - 1) = false := by
                    rw [decide_eq_false_iff_not]; intro k
                    have : bit h c r = bit h c2 ((s c2).length + 1) := by rw [bit_up]; omega
                    exact hne2 ((bit_inj hr (by omega)).1 this).1
                  rw [e1, e2]; rfl
                · rw [decide_eq_false h1, Bool.false_and]
              rw [hnx_t, hpm0, hsh0]; rfl
        -- `low` properties via `onTop_spec` on virtual board `s' = (s.drop p c1).drop p c2`!
        let s' := (s.drop p c1).drop p c2
        have hs'_len : ∀ c, (s' c).length = if c = c1 ∨ c = c2 then (s c).length + 1 else (s c).length := by
          intro c
          by_cases e2 : c = c2
          · subst e2
            simp only [s', length_drop_same, length_drop_ne _ _ hcne.symm, or_true, ite_true]
          · by_cases e1 : c = c1
            · subst e1
              simp only [s', length_drop_ne _ _ e2, length_drop_same, true_or, ite_true]
            · simp only [s', length_drop_ne _ _ e2, length_drop_ne _ _ e1, e1, e2, or_self, ite_false]
        have hspec := onTop_spec (w := w) (h := h) (F := F) (mine := mine0) (start := start) (b := s') fun c r hr hi => by
          obtain ⟨h1, h2, h3, h4⟩ := (hstart_iff c r hr).1 hi
          exact ⟨h1, h2, by rw [hs'_len]; exact h4, h3⟩
        have hlow_room : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r + 1 < h := by
          intro c r hr hi
          obtain ⟨h1, h2, _, _⟩ := hspec.in_F c r hr hi
          have htop : (rows h (h - 1) w).testBit (bit h c r) = true := by
            rw [← htop_eq, Nat.testBit_or, hi, Bool.true_or]
          have := (testBit_rows (by omega) hr).1 htop
          exact ⟨h1, h2, by omega⟩
        have hapart : ∀ c r, r + 1 ≤ h → low.testBit (bit h c r) = true → ¬low.testBit (bit h c (r + 1)) = true := by
          intro c r hr h1 h2
          have hle1 := (hspec.in_F c r (by omega) h1).2.2.2
          have hle2 := (hspec.in_F c (r + 1) hr h2).2.2.2
          have hp1 := hspec.par c r (by omega) h1
          have hp2 := hspec.par c (r + 1) hr h2
          omega
        -- Helper: safety when opponent does NOT hold both `m1` and `m2`!
        have mk_blocked : ∀ (b : Board), Fits w h b →
            (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b.Has p c r) →
            (∀ c r, c < w → F.testBit c = true → b.Has p.other c r →
              ((opp0 &&& colCells h F w) ||| (pcells ||| low)).testBit (bit h c r) = true) →
            (∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1)) →
            ¬(b.Has p.other c1 (s c1).length ∧ b.Has p.other c2 (s c2).length) →
            OppBlocked w h F G b p := by
          intro b hfb hmb hopp hab hnotboth
          refine oppBlocked_of_theirs
            (theirs := (rows h h w ^^^ colCells h F w) ||| ((opp0 &&& colCells h F w) ||| (pcells ||| low)))
            (fun c r hcw hrh hFf => by
              rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
            (fun c r hcw hFc hh => by
              rw [Nat.testBit_or, hopp c r hcw hFc hh, Bool.or_true])
            fun d i hG hli hlt hFhas => ?_
          have not_both_pair : (linesAt d m1 &&& linesAt d m2).testBit i = false := by
            rw [Bool.eq_false_iff]; intro hbp
            rw [Nat.testBit_and, Bool.and_eq_true, testBit_linesAt, testBit_linesAt] at hbp
            have get_pair : ∀ c, c < w → F.testBit c = true → (s c).length < h →
                ((2 ^ bit h c (s c).length).testBit i = true ∨
                 (2 ^ bit h c (s c).length).testBit (i + d) = true ∨
                 (2 ^ bit h c (s c).length).testBit (i + 2 * d) = true ∨
                 (2 ^ bit h c (s c).length).testBit (i + 3 * d) = true) →
                b.Has p.other c (s c).length := by
              intro c hcw hFc hlt hor
              rcases hor with e | e | e | e <;> rw [Nat.testBit_two_pow, decide_eq_true_eq] at e
              · exact hFhas 0 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
              · exact hFhas 1 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
              · exact hFhas 2 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
              · exact hFhas 3 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
            exact hnotboth ⟨get_pair c1 hc1w hFc1 hlt1 (by simpa [m1, hm1_bit] using hbp.1),
                            get_pair c2 hc2w hFc2 hlt2 (by simpa [m2, hm2_bit] using hbp.2)⟩
          let theirsP := (rows h h w ^^^ colCells h F w) ||| ((opp0 &&& colCells h F w) ||| (pcells ||| low))
          rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
          · subst ed; exfalso
            have : (linesIn 1 theirsP &&& G.v).testBit i = true := by
              rw [Nat.testBit_and, hlt, hi]; rfl
            rw [hv] at this; simp at this
          · subst ed
            have hbi : ((linesIn (h + 1) theirsP &&& G.h) ^^^ ((linesIn (h + 1) theirsP &&& G.h) &&& (linesAt (h + 1) m1 &&& linesAt (h + 1) m2))).testBit i = true := by
              rw [testBit_diff, Nat.testBit_and, hlt, hi, not_both_pair]; simp
            exact late_sound_region hfb hlow_room hmb hab hli hFhas (every_sound _ _ _ hh i hbi)
          · subst ed
            have hbi : ((linesIn (h + 2) theirsP &&& G.u) ^^^ ((linesIn (h + 2) theirsP &&& G.u) &&& (linesAt (h + 2) m1 &&& linesAt (h + 2) m2))).testBit i = true := by
              rw [testBit_diff, Nat.testBit_and, hlt, hi, not_both_pair]; simp
            exact late_sound_region hfb hlow_room hmb hab hli hFhas (every_sound _ _ _ hu i hbi)
          · rw [ed] at hli hlt hFhas not_both_pair
            have hbi : ((linesIn h theirsP &&& G.d) ^^^ ((linesIn h theirsP &&& G.d) &&& (linesAt h m1 &&& linesAt h m2))).testBit i = true := by
              rw [testBit_diff, Nat.testBit_and, hlt, hi, not_both_pair]; simp
            exact late_sound_region hfb hlow_room hmb hab hli hFhas (every_sound _ _ _ hd i hbi)
        -- Main induction on `emptiesIn h F b w` covering both unresolved and resolved pair!
        have loop : ∀ (n : Nat) (b : Board), emptiesIn h F b w = n →
            Fits w h b →
            (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b.Has p c r) →
            (∀ c r, c < w → F.testBit c = true → b.Has p.other c r →
              ((opp0 &&& colCells h F w) ||| (pcells ||| low)).testBit (bit h c r) = true) →
            (∀ c r, r ≤ h → low.testBit (bit h c r) = true → b.Has p c (r + 1) ∨ (b c).length ≤ r) →
            -- Either pair is untouched (`len c1 = len_s c1 ∧ len c2 = len_s c2`), OR resolved (`p` owns `m1` or `m2` and both cols are `> s`)!
            (((b c1).length = (s c1).length ∧ (b c2).length = (s c2).length) ∨
             ((s c1).length < (b c1).length ∧ (s c2).length < (b c2).length ∧
              (b.Has p c1 (s c1).length ∨ b.Has p c2 (s c2).length))) →
            (∀ c, c < w → F.testBit c = true → (b c).length < h →
              ((c = c1 ∨ c = c2) ∧ (b c).length = (s c).length) ∨ low.testBit (bit h c (b c).length) = true) →
            RegionHolds w h p F G (.linear false false) kappa b := by
          intro n
          induction n using Nat.strongRecOn with
          | ind n ih =>
            intro b hn hfb hmb hopp habove hpair hnext
            have hnotboth : ¬(b.Has p.other c1 (s c1).length ∧ b.Has p.other c2 (s c2).length) := by
              rintro ⟨h1, h2⟩
              rcases hpair with ⟨e1, _⟩ | ⟨_, _, hp1 | hp2⟩
              · have := has_lt h1; omega
              · exact not_has_both hp1 h1
              · exact not_has_both hp2 h2
            have hab_b : ∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1) := by
              intro c r r' hi hlt hh
              have hr' := has_lt hh; have hrh := (hfb.has hh).2
              exact (habove c r (by omega) hi).resolve_right (by omega)
            refine RegionHolds.mk hfb (mk_blocked b hfb hmb hopp hab_b hnotboth) ?_
              (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
            · -- `kappa = .mu`: if `F` is full, `p` has all `low <<< 1` + either `m1` or `m2`!
              intro hmu _ h4
              apply Classical.byContradiction; intro hno
              have hfull : ∀ c, c < w → F.testBit c = true → h ≤ (b c).length :=
                fun c hcw hFc => Nat.le_of_not_lt fun hlt => hno ⟨c, hcw, hFc, hlt⟩
              have hlow_full : ∀ c r, r ≤ h → (mine0 ||| (low <<< 1)).testBit (bit h c r) = true → b.Has p c r := by
                intro c r hr hi
                rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
                rcases hi with hi | ⟨hge, hi⟩
                · exact hmb c r hr hi
                · obtain ⟨c', r', hr', e⟩ := exists_bit h (bit h c r - 1)
                  rw [e] at hi
                  obtain ⟨hcw', hFc', hrm'⟩ := hlow_room c' r' hr' hi
                  have : bit h c r = bit h c' (r' + 1) := by rw [bit_up]; omega
                  obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this
                  have := hfull c hcw' hFc'
                  exact (habove c r' hr' hi).resolve_right (by omega)
              subst hmu
              simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false,
                Bool.or_eq_true, both_iff] at hwin_p
              rcases hwin_p with hfour | ⟨hfour1, hfour2⟩
              · exact h4 (board_of_four hfb hlow_full hfour)
              · rcases hpair with ⟨e1, _⟩ | ⟨_, _, hp1 | hp2⟩
                · have := hfull c1 hc1w hFc1; omega
                · refine h4 (board_of_four hfb (fun c r hr hi => ?_) hfour1)
                  rw [Nat.testBit_or, Bool.or_eq_true] at hi
                  rcases hi with hi | hi
                  · exact hlow_full c r hr hi
                  · rw [hm1_bit, Nat.testBit_two_pow, decide_eq_true_eq] at hi
                    obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlt1) hr).1 hi; exact hp1
                · refine h4 (board_of_four hfb (fun c r hr hi => ?_) hfour2)
                  rw [Nat.testBit_or, Bool.or_eq_true] at hi
                  rcases hi with hi | hi
                  · exact hlow_full c r hr hi
                  · rw [hm2_bit, Nat.testBit_two_pow, decide_eq_true_eq] at hi
                    obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlt2) hr).1 hi; exact hp2
            · -- Opponent moves in `c ∈ F`
              intro h4 c hFc hlc
              have hb1_mine : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true → (b.drop p.other c).Has p x r :=
                fun x r hr hi => has_drop.2 (.inl (hmb x r hr hi))
              have hb1_ab : ∀ x r r', low.testBit (bit h x r) = true → r < r' →
                  (b.drop p.other c).Has p.other x r' → (b.drop p.other c).Has p x (r + 1) := by
                intro x r r' hi hlt hh
                have hr' : r' ≤ (b x).length := by
                  rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
                  · exact Nat.le_of_lt (has_lt hh)
                  · exact Nat.le_refl _
                have hhx := hfb.height x
                exact has_drop.2 (.inl ((habove x r (by omega) hi).resolve_right (by omega)))
              rcases hnext c hlc.1 hFc hlc.2 with ⟨hc12, helen⟩ | hlow_c
              · -- Opponent played the pair cell `c ∈ {c1, c2}`!
                have hpair_un : (b c1).length = (s c1).length ∧ (b c2).length = (s c2).length := by
                  rcases hpair with h | ⟨h1, h2, _⟩
                  · exact h
                  · rcases hc12 with rfl | rfl <;> omega
                have hpm_c : pcells.testBit (bit h c (b c).length) = true := by
                  simp only [pcells, m1, m2, Nat.testBit_or, hm1_bit, hm2_bit, Nat.testBit_two_pow, helen]
                  rcases hc12 with rfl | rfl <;> simp
                have hb1_opp : ∀ x r, x < w → F.testBit x = true → (b.drop p.other c).Has p.other x r →
                    ((opp0 &&& colCells h F w) ||| (pcells ||| low)).testBit (bit h x r) = true := by
                  intro x r hxw hFx hh
                  rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
                  · exact hopp x r hxw hFx hh
                  · rw [Nat.testBit_or, Nat.testBit_or, hpm_c]; simp
                have hb1_nb : ¬((b.drop p.other c).Has p.other c1 (s c1).length ∧ (b.drop p.other c).Has p.other c2 (s c2).length) := by
                  rintro ⟨h1, h2⟩
                  rcases hc12 with rfl | rfl
                  · have := (has_drop.1 h2).resolve_right fun k => hcne k.2.1.symm
                    have := has_lt this; omega
                  · have := (has_drop.1 h1).resolve_right fun k => hcne k.2.1
                    have := has_lt this; omega
                refine ⟨mk_blocked (b.drop p.other c) (hfb.drop hlc) hb1_mine hb1_opp hb1_ab hb1_nb, .inl ?_⟩
                -- Reply in the partner column `d`!
                let d := if c = c1 then c2 else c1
                have hd_ne : d ≠ c := by rcases hc12 with rfl | rfl <;> simp [d, hcne, hcne.symm]
                have hFd : F.testBit d = true := by rcases hc12 with rfl | rfl <;> simp [d, hcne.symm, hFc1, hFc2]
                have hdw : d < w := by rcases hc12 with rfl | rfl <;> simp [d, hcne.symm, hc1w, hc2w]
                have hld : (b.drop p.other c).Legal w h d := by
                  refine ⟨hdw, ?_⟩
                  rw [length_drop_ne _ _ hd_ne]
                  rcases hc12 with rfl | rfl <;> simp [d, hcne.symm, hpair_un.1, hpair_un.2, hlt1, hlt2]
                refine ⟨d, hFd, hld, ?_⟩
                by_cases hwin : ((b.drop p.other c).drop p d).Four w h p
                · exact .inl hwin
                · right
                  have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
                  have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFd
                  refine ih _ (by omega) _ rfl ((hfb.drop hlc).drop hld)
                    (fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)))
                    (fun x r hxw hFx hh => by
                      rcases has_theirs.1 hh with hh | ⟨rfl, rfl⟩
                      · exact hopp x r hxw hFx hh
                      · rw [Nat.testBit_or, Nat.testBit_or, hpm_c]; simp)
                    (fun x r hr hi => by
                      rcases habove x r hr hi with hh | hle
                      · exact .inl (has_mine.2 (.inl hh))
                      · right
                        have hle_s' := (hspec.in_F x r hr hi).2.2.2
                        rw [hs'_len] at hle_s'
                        by_cases ex : x = d
                        · subst ex
                          rw [length_drop_same, length_drop_ne _ _ hd_ne]
                          rcases hc12 with rfl | rfl <;> simp only [d, hcne.symm, ite_true, ite_false,
                            or_true, true_or] at hle_s' ⊢ <;> omega
                        · by_cases exc : x = c
                          · subst exc
                            rw [length_drop_ne _ _ ex, length_drop_same]
                            simp only [hc12, ite_true] at hle_s'; omega
                          · rw [length_drop_ne _ _ ex, length_drop_ne _ _ exc]; exact hle)
                    (.inr ?_) ?_
                  · rcases hc12 with ec | ec
                    · simp only [d, ec, ite_true]
                      refine ⟨?_, ?_, .inr ?_⟩
                      · rw [length_drop_ne _ _ hcne, length_drop_same]; omega
                      · rw [length_drop_same, length_drop_ne _ _ hcne.symm]; omega
                      · have hlen : ((b.drop p.other c1) c2).length = (s c2).length := by
                          rw [length_drop_ne _ _ hcne.symm]; exact hpair_un.2
                        rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                    · simp only [d, ec, hcne.symm, ite_false]
                      refine ⟨?_, ?_, .inl ?_⟩
                      · rw [length_drop_same, length_drop_ne _ _ hcne]; omega
                      · rw [length_drop_ne _ _ hcne.symm, length_drop_same]; omega
                      · have hlen : ((b.drop p.other c2) c1).length = (s c1).length := by
                          rw [length_drop_ne _ _ hcne]; exact hpair_un.1
                        rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                  · intro x hxw hFx hlt
                    right
                    by_cases ex : x = c1 ∨ x = c2
                    · have hlen_eq : (((b.drop p.other c).drop p d) x).length = (s x).length + 1 := by
                        rcases hc12 with ec | ec <;> rcases ex with ex' | ex' <;>
                          simp only [d, ec, ex', ite_true, ite_false, hcne.symm,
                            length_drop_same, length_drop_ne _ _ hcne, length_drop_ne _ _ hcne.symm,
                            hpair_un.1, hpair_un.2]
                      rw [hlen_eq] at hlt ⊢
                      exact hspec.start_mem x ((s x).length + 1) (Nat.le_of_lt hlt) <|
                        (hstart_iff x ((s x).length + 1) (Nat.le_of_lt hlt)).2 ⟨hxw, hFx, hlt, by simp [ex]⟩
                    · have hxc : x ≠ c := fun e => ex (e ▸ hc12)
                      have hxd : x ≠ d := by rcases hc12 with rfl | rfl <;> simp [d, hcne.symm] <;> intro e <;> exact ex (by simp [e])
                      rw [length_drop_ne _ _ hxd, length_drop_ne _ _ hxc] at hlt ⊢
                      exact (hnext x hxw hFx hlt).resolve_left fun k => ex k.1
              · -- Opponent played an on-top cell `low` in column `c`!
                have hrm := (hlow_room c (b c).length (Nat.le_of_lt hlc.2) hlow_c).2.2
                have hb1_opp : ∀ x r, x < w → F.testBit x = true → (b.drop p.other c).Has p.other x r →
                    ((opp0 &&& colCells h F w) ||| (pcells ||| low)).testBit (bit h x r) = true := by
                  intro x r hxw hFx hh
                  rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
                  · exact hopp x r hxw hFx hh
                  · rw [Nat.testBit_or, Nat.testBit_or, hlow_c]; simp
                have hb1_nb : ¬((b.drop p.other c).Has p.other c1 (s c1).length ∧ (b.drop p.other c).Has p.other c2 (s c2).length) := by
                  rintro ⟨h1, h2⟩
                  have hne_pair : ∀ x, (x = c1 ∨ x = c2) → (b.drop p.other c).Has p.other x (s x).length →
                      b.Has p.other x (s x).length := by
                    intro x hx hh
                    refine (has_drop.1 hh).resolve_right fun ⟨_, ex, er⟩ => ?_
                    subst ex
                    have hle := (hspec.in_F x (b x).length (Nat.le_of_lt hlc.2) hlow_c).2.2.2
                    rw [hs'_len, ite_eq_left hx] at hle; omega
                  exact hnotboth ⟨hne_pair c1 (.inl rfl) h1, hne_pair c2 (.inr rfl) h2⟩
                refine ⟨mk_blocked (b.drop p.other c) (hfb.drop hlc) hb1_mine hb1_opp hb1_ab hb1_nb, .inl ?_⟩
                have hld : (b.drop p.other c).Legal w h c := ⟨hlc.1, by rw [length_drop_same]; exact hrm⟩
                refine ⟨c, hFc, hld, ?_⟩
                by_cases hwin : ((b.drop p.other c).drop p c).Four w h p
                · exact .inl hwin
                · right
                  have hfits2 : Fits w h ((b.drop p.other c).drop p c) := (hfb.drop (p := p.other) hlc).drop (p := p) hld
                  have hmine2 : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true →
                      ((b.drop p.other c).drop p c).Has p x r :=
                    fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi))
                  have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
                  have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc
                  refine ih _ (by omega) _ rfl hfits2 hmine2
                    (fun x r hxw hFx hh => by
                      rcases has_theirs.1 hh with hh | ⟨rfl, rfl⟩
                      · exact hopp x r hxw hFx hh
                      · rw [Nat.testBit_or, Nat.testBit_or, hlow_c]; simp)
                    (fun x r hr hi => by
                      rcases habove x r hr hi with hh | hle
                      · exact .inl (has_mine.2 (.inl hh))
                      · by_cases ex : x = c
                        · subst ex
                          by_cases er : r = (b x).length
                          · subst er; exact .inl (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
                          · have hne1 : r ≠ (b x).length + 1 := by
                              rintro rfl; exact hapart x (b x).length (by omega) hlow_c hi
                            right; rw [length_drop_same, length_drop_same]; omega
                        · right; rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex]; exact hle)
                    ?_ ?_
                  · rcases hpair with ⟨e1', e2'⟩ | ⟨h1', h2', hp12⟩
                    · left
                      have hne1 : c ≠ c1 := by
                        rintro rfl; have hle := (hspec.in_F c (b c).length (Nat.le_of_lt hlc.2) hlow_c).2.2.2
                        rw [hs'_len, if_pos (.inl rfl)] at hle; omega
                      have hne2 : c ≠ c2 := by
                        rintro rfl; have hle := (hspec.in_F c (b c).length (Nat.le_of_lt hlc.2) hlow_c).2.2.2
                        rw [hs'_len, if_pos (.inr rfl)] at hle; omega
                      rw [length_drop_ne _ _ hne1.symm, length_drop_ne _ _ hne1.symm,
                          length_drop_ne _ _ hne2.symm, length_drop_ne _ _ hne2.symm]
                      exact ⟨e1', e2'⟩
                    · right
                      have hgrow : ∀ x, (b x).length ≤ (((b.drop p.other c).drop p c) x).length := fun x => by
                        by_cases ex : x = c
                        · subst ex; rw [length_drop_same, length_drop_same]; omega
                        · rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex]; omega
                      exact ⟨Nat.lt_of_lt_of_le h1' (hgrow c1), Nat.lt_of_lt_of_le h2' (hgrow c2),
                        hp12.imp (fun k => has_mine.2 (.inl k)) (fun k => has_mine.2 (.inl k))⟩
                  · intro x hxw hFx hlt
                    by_cases ex : x = c
                    · subst ex
                      rw [length_drop_same, length_drop_same] at hlt ⊢
                      right
                      rcases hspec.goes_on x (b x).length hlt hlow_c with hw | hw
                      · exfalso
                        exact hwin (four_of_disc hfits2 hmine2 (by omega) hw (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)))
                      · exact hw
                    · rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex] at hlt ⊢
                      exact hnext x hxw hFx hlt
        exact loop _ s rfl hgm.fits hgm.mine
          (fun c r hcw hFc hh => by
            have hrh := (hgm.fits.has hh).2
            rw [Nat.testBit_or, Nat.testBit_and, hgm.opp c r hcw hFc hh,
              (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl)
          (fun c r hr hi => .inr (by
            have hle := (hspec.in_F c r hr hi).2.2.2
            rw [hs'_len] at hle; split at hle <;> omega))
          (.inl ⟨rfl, rfl⟩)
          (fun c hcw hFc hlt => by
            by_cases h12 : c = c1 ∨ c = c2
            · exact .inl ⟨h12, rfl⟩
            · right; exact hspec.start_mem c (s c).length (Nat.le_of_lt hlt) <|
                (hstart_iff c (s c).length (Nat.le_of_lt hlt)).2 ⟨hcw, hFc, hlt, by simp [h12]⟩)

theorem checkPair_sound {c1 c2 : Nat} {g : Goal} (hc : checkPair c1 c2 g = true) : Valid g := by
  unfold checkPair at hc
  rw [both_iff] at hc
  exact checkPairInF_sound hc.2

/-! ## Soundness of `checkSwitchInF` and `checkSwitch` -/

theorem checkSwitchInF_sound {w h mine0 opp0 next0 F : Nat} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity} {c1 c2 : Nat}
    (hc : checkSwitchInF w h mine0 opp0 next0 F G tempo kappa c1 c2 = true) :
    Valid { w, h, mine0, opp0, next0, footprint := F, threats := G, tempo, kappa } := by
  cases tempo with
  | swap => simp [checkSwitchInF] at hc
  | linear tin tout =>
    cases tin with
    | true => simp [checkSwitchInF] at hc
    | false =>
      cases tout with
      | true => simp [checkSwitchInF] at hc
      | false =>
        intro p s hgm
        unfold checkSwitchInF at hc
        dsimp only at hc
        simp only [both_iff, beq_iff, some?_iff, pick_iff, Bool.not_eq_true',
          lor_eq, land_eq, xor_eq, shl_eq, Nat.sub_eq, Nat.add_eq, Nat.blt_eq] at hc
        obtain ⟨hc1w, hc2w, hne_eq, hFc1, hFc2, ho1, ho2, htop_eq, hv, hh, hu, hd, hwin_p⟩ := hc
        have hcne : c1 ≠ c2 := fun e => by rw [e, Nat.beq_refl] at hne_eq; simp at hne_eq
        have hm1_ne : landing h next0 c1 ≠ 0 := fun e => by rw [e, Nat.zero_and] at ho1; exact ho1 rfl
        have hm2_ne : landing h next0 c2 ≠ 0 := fun e => by rw [e, Nat.zero_and] at ho2; exact ho2 rfl
        obtain ⟨hlt1, hm1_bit⟩ := landing_spec hgm hc1w hFc1 hm1_ne
        obtain ⟨hlt2, hm2_bit⟩ := landing_spec hgm hc2w hFc2 hm2_ne
        let fi := firstsCol h next0 c1
        let si := secondsCol h next0 c1
        let fj := firstsCol h next0 c2
        let sj := secondsCol h next0 c2
        let start := (next0 &&& colCells h F w) ^^^ ((next0 &&& colCells h F w) &&& (column h h c1 ||| column h h c2))
        let low := onTop w h (winning h mine0) start
        have hlog1 : Nat.log2 (landing h next0 c1) = bit h c1 (s c1).length := by rw [hm1_bit, Nat.log2_two_pow]
        have hlog2 : Nat.log2 (landing h next0 c2) = bit h c2 (s c2).length := by rw [hm2_bit, Nat.log2_two_pow]
        have hfi_iff : ∀ c r, r ≤ h → (fi.testBit (bit h c r) = true ↔
            c = c1 ∧ (s c1).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 0) := by
          intro c r hr
          simp only [fi, firstsCol, hlog1, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_diff, testBit_column (by omega) hr, testBit_under (by omega) hr]
          constructor
          · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at ho
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh] at ho
            exact ⟨rfl, by omega, hrh, ho.2⟩
          · rintro ⟨rfl, hge, hrh, ho⟩
            refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, ?_⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
            refine ⟨by unfold bit; omega, ?_⟩
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh]; exact ho
        have hsi_iff : ∀ c r, r ≤ h → (si.testBit (bit h c r) = true ↔
            c = c1 ∧ (s c1).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 1) := by
          intro c r hr
          simp only [si, secondsCol, hlog1, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
          rw [testBit_diff, testBit_diff, testBit_column (by omega) hr, testBit_under (by omega) hr]
          constructor
          · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
            refine ⟨rfl, by omega, hrh, ?_⟩
            apply Classical.byContradiction; intro hne
            apply ho; rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
            refine ⟨by unfold bit; omega, ?_⟩
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh]; omega
          · rintro ⟨rfl, hge, hrh, ho⟩
            refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, fun h0 => ?_⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at h0
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh] at h0; omega
        have hfj_iff : ∀ c r, r ≤ h → (fj.testBit (bit h c r) = true ↔
            c = c2 ∧ (s c2).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 0) := by
          intro c r hr
          simp only [fj, firstsCol, hlog2, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_diff, testBit_column (by omega) hr, testBit_under (by omega) hr]
          constructor
          · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at ho
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh] at ho
            exact ⟨rfl, by omega, hrh, ho.2⟩
          · rintro ⟨rfl, hge, hrh, ho⟩
            refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, ?_⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
            refine ⟨by unfold bit; omega, ?_⟩
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh]; exact ho
        have hsj_iff : ∀ c r, r ≤ h → (sj.testBit (bit h c r) = true ↔
            c = c2 ∧ (s c2).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 1) := by
          intro c r hr
          simp only [sj, secondsCol, hlog2, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
          rw [testBit_diff, testBit_diff, testBit_column (by omega) hr, testBit_under (by omega) hr]
          constructor
          · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
            refine ⟨rfl, by omega, hrh, ?_⟩
            apply Classical.byContradiction; intro hne
            apply ho; rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
            refine ⟨by unfold bit; omega, ?_⟩
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh]; omega
          · rintro ⟨rfl, hge, hrh, ho⟩
            refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, fun h0 => ?_⟩
            rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at h0
            have hmod : bit h c r - c * (h + 1) = r := by unfold bit; omega
            rw [hmod, testBit_odds hrh] at h0; omega
        have hodd1 : (h - 1 - (s c1).length) % 2 = 0 := by
          obtain ⟨i, hi⟩ := ne_zero_iff.1 ho1
          obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
          rw [Nat.testBit_and, Bool.and_eq_true, hm1_bit, Nat.testBit_two_pow, decide_eq_true_eq, hfi_iff x r hr] at hi
          obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlt1) hr).1 hi.1; exact hi.2.2.2.2
        have hodd2 : (h - 1 - (s c2).length) % 2 = 0 := by
          obtain ⟨i, hi⟩ := ne_zero_iff.1 ho2
          obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
          rw [Nat.testBit_and, Bool.and_eq_true, hm2_bit, Nat.testBit_two_pow, decide_eq_true_eq, hfj_iff x r hr] at hi
          obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlt2) hr).1 hi.1; exact hi.2.2.2.2
        have hstart_iff : ∀ c r, r ≤ h → (start.testBit (bit h c r) = true ↔
            c < w ∧ F.testBit c = true ∧ c ≠ c1 ∧ c ≠ c2 ∧ r = (s c).length ∧ r < h) := by
          intro c r hr
          simp only [start, testBit_diff, Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr,
            Nat.testBit_or, Bool.or_eq_true, testBit_column (Nat.le_succ h) hr]
          constructor
          · rintro ⟨⟨hnx, hcw, hFc, hrh⟩, hnot⟩
            have hne1 : c ≠ c1 := fun e => hnot (.inl ⟨e, hrh⟩)
            have hne2 : c ≠ c2 := fun e => hnot (.inr ⟨e, hrh⟩)
            exact ⟨hcw, hFc, hne1, hne2, (hgm.next c r hr hcw hFc).1 hnx, hrh⟩
          · rintro ⟨hcw, hFc, hne1, hne2, er, hrh⟩
            refine ⟨⟨(hgm.next c r hr hcw hFc).2 er, hcw, hFc, hrh⟩, ?_⟩
            rintro (⟨e, _⟩ | ⟨e, _⟩)
            · exact hne1 e
            · exact hne2 e
        have hspec := onTop_spec (w := w) (h := h) (F := F) (mine := mine0) (start := start) (b := s) fun c r hr hi => by
          obtain ⟨h1, h2, _, _, h5, h6⟩ := (hstart_iff c r hr).1 hi
          exact ⟨h1, h2, h5, h6⟩
        have hlow_ne : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c ≠ c1 ∧ c ≠ c2 := by
          intro c r hr hi
          exact lowers_ind (h := h) (P := fun x _ => x ≠ c1 ∧ x ≠ c2)
            (fun x r' hr' hgi => by
              simp only [xor_eq, land_eq, shr_eq, Nat.sub_eq] at hgi
              rw [testBit_diff, testBit_rows (by omega) hr'] at hgi; omega)
            (fun _ _ _ k => k) _ _ (fun x r' hr' hst => let ⟨_, _, h3, h4, _, _⟩ := (hstart_iff x r' hr').1 hst; ⟨h3, h4⟩)
            c r hr hi
        have hlow_room : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r + 1 < h := by
          intro c r hr hi
          obtain ⟨h1, h2, _, _⟩ := hspec.in_F c r hr hi
          have htop : (rows h (h - 1) w).testBit (bit h c r) = true := by
            rw [← htop_eq, Nat.testBit_or, hi, Bool.true_or]
          have := (testBit_rows (by omega) hr).1 htop
          exact ⟨h1, h2, by omega⟩
        have hapart : ∀ c r, r + 1 ≤ h → low.testBit (bit h c r) = true → ¬low.testBit (bit h c (r + 1)) = true := by
          intro c r hr h1 h2
          have hle1 := (hspec.in_F c r (by omega) h1).2.2.2
          have hle2 := (hspec.in_F c (r + 1) hr h2).2.2.2
          have hp1 := hspec.par c r (by omega) h1
          have hp2 := hspec.par c (r + 1) hr h2
          omega
        -- Switch state: `0` = neither switched; `1` = `c1` switched at `y` (`c2` full normal); `2` = `c2` switched at `y` (`c1` full normal).
        -- Unified invariant `SwInv (mode : Nat) (y : Nat) (b : Board)`!
        let SwInv (mode y : Nat) (b : Board) : Prop :=
          Fits w h b ∧
          (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b.Has p c r) ∧
          (∀ c r, c < w → F.testBit c = true → c ≠ c1 → c ≠ c2 → b.Has p.other c r →
            ((opp0 &&& colCells h F w) ||| low).testBit (bit h c r) = true) ∧
          (∀ c r, r < (s c).length → (c = c1 ∨ c = c2) → b.Has p.other c r → opp0.testBit (bit h c r) = true) ∧
          (∀ c r, r ≤ h → low.testBit (bit h c r) = true → b.Has p c (r + 1) ∨ (b c).length ≤ r) ∧
          (∀ c, c < w → F.testBit c = true → c ≠ c1 → c ≠ c2 → (b c).length < h → low.testBit (bit h c (b c).length) = true) ∧
          ((mode = 0 ∧
            (s c1).length ≤ (b c1).length ∧ (b c1).length < h ∧ (h - 1 - (b c1).length) % 2 = 0 ∧
            (s c2).length ≤ (b c2).length ∧ (b c2).length < h ∧ (h - 1 - (b c2).length) % 2 = 0 ∧
            (∀ r, (s c1).length ≤ r → r < (b c1).length →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c1 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c1 r)) ∧
            (∀ r, (s c2).length ≤ r → r < (b c2).length →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c2 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c2 r)))
          ∨
           (mode = 1 ∧ (b c2).length = h ∧
            (s c1).length ≤ y ∧ y < (b c1).length ∧ (h - 1 - y) % 2 = 0 ∧ (h - (b c1).length) % 2 = 0 ∧
            (∀ r, (s c2).length ≤ r → r < h →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c2 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c2 r)) ∧
            (∀ r, (s c1).length ≤ r → r < y →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c1 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c1 r)) ∧
            (∀ r, y ≤ r → r < (b c1).length →
              ((h - 1 - r) % 2 = 0 → b.Has p c1 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p.other c1 r)))
          ∨
           (mode = 2 ∧ (b c1).length = h ∧
            (s c2).length ≤ y ∧ y < (b c2).length ∧ (h - 1 - y) % 2 = 0 ∧ (h - (b c2).length) % 2 = 0 ∧
            (∀ r, (s c1).length ≤ r → r < h →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c1 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c1 r)) ∧
            (∀ r, (s c2).length ≤ r → r < y →
              ((h - 1 - r) % 2 = 0 → b.Has p.other c2 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c2 r)) ∧
            (∀ r, y ≤ r → r < (b c2).length →
              ((h - 1 - r) % 2 = 0 → b.Has p c2 r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p.other c2 r))))
        -- Safety from `SwInv` (also holds right after opponent's move in `c ∈ F`)!
        have mk_blocked_sw : ∀ (b : Board) (mode y : Nat),
            Fits w h b →
            (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b.Has p c r) →
            (∀ c r, c < w → F.testBit c = true → c ≠ c1 → c ≠ c2 → b.Has p.other c r →
              ((opp0 &&& colCells h F w) ||| low).testBit (bit h c r) = true) →
            (∀ c r, r < (s c).length → (c = c1 ∨ c = c2) → b.Has p.other c r → opp0.testBit (bit h c r) = true) →
            (∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1)) →
            -- What we know about opponent discs in `c1, c2` at `r ≥ (s c).length`:
            (∀ r, (s c1).length ≤ r → r + 1 < h → b.Has p.other c1 r → ¬b.Has p.other c1 (r + 1)) →
            (∀ r, (s c2).length ≤ r → r + 1 < h → b.Has p.other c2 r → ¬b.Has p.other c2 (r + 1)) →
            -- At most one of `si` / `sj` is touched by opponent, and touching `si` implies `p` owns all `sj`, and touching `fi` above `r ∈ fi` implies `p` owns `r+1`:
            ((∀ r, (s c1).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → ¬b.Has p.other c1 r) ∨
             (∀ r, (s c2).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → b.Has p c2 r)) →
            ((∀ r, (s c2).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → ¬b.Has p.other c2 r) ∨
             (∀ r, (s c1).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → b.Has p c1 r)) →
            (∀ r r', (s c1).length ≤ r → r < r' → r' < h → (h - 1 - r) % 2 = 0 → (h - 1 - r') % 2 = 0 →
              b.Has p.other c1 r' → b.Has p c1 (r + 1)) →
            (∀ r r', (s c2).length ≤ r → r < r' → r' < h → (h - 1 - r) % 2 = 0 → (h - 1 - r') % 2 = 0 →
              b.Has p.other c2 r' → b.Has p c2 (r + 1)) →
            OppBlocked w h F G b p := by
          intro b _ _ hfb hmb hopp_o hold hab_o hap1 hap2 hsi_sj hsj_si hfi_ab hfj_ab
          let theirs := (rows h h w ^^^ colCells h F w) ||| ((opp0 &&& colCells h F w) ||| (low ||| (fi ||| fj)))
          let all := theirs ||| (si ||| sj)
          refine oppBlocked_of_theirs (theirs := all)
            (fun c r hcw hrh hFf => by
              rw [Nat.testBit_or, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or, Bool.true_or])
            (fun c r hcw hFc hh => by
              have hrh := (hfb.has hh).2
              simp only [all, theirs]
              by_cases ec1 : c = c1
              · rw [ec1] at hcw hFc hh ⊢
                by_cases hlt : r < (s c1).length
                · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hold c1 r hlt (.inl rfl) hh,
                    (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; simp
                · by_cases ho : (h - 1 - r) % 2 = 0
                  · simp only [Nat.testBit_or, (hfi_iff c1 r (by omega)).2 ⟨rfl, by omega, hrh, ho⟩, Bool.or_true, Bool.true_or]
                  · simp only [Nat.testBit_or, (hsi_iff c1 r (by omega)).2 ⟨rfl, by omega, hrh, by omega⟩, Bool.or_true, Bool.true_or]
              · by_cases ec2 : c = c2
                · rw [ec2] at hcw hFc hh ⊢
                  by_cases hlt : r < (s c2).length
                  · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hold c2 r hlt (.inr rfl) hh,
                      (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; simp
                  · by_cases ho : (h - 1 - r) % 2 = 0
                    · simp only [Nat.testBit_or, (hfj_iff c2 r (by omega)).2 ⟨rfl, by omega, hrh, ho⟩, Bool.or_true, Bool.true_or]
                    · simp only [Nat.testBit_or, (hsj_iff c2 r (by omega)).2 ⟨rfl, by omega, hrh, by omega⟩, Bool.or_true, Bool.true_or]
                · have ho := hopp_o c r hcw hFc ec1 ec2 hh
                  rw [Nat.testBit_or, Bool.or_eq_true] at ho
                  rcases ho with ho | ho
                  · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, ho]; simp
                  · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, ho]; simp)
            fun d i hG hli hlt hFhas => ?_
          -- Helper for horizontal/diagonal directions using `lateSwitch`:
          have late_sw : lateSwitch h mine0 low fi si fj sj d i = true → b.Four w h p := by
            intro hls
            unfold lateSwitch at hls
            dsimp only at hls
            simp only [lor_eq, land_eq, shl_eq, Nat.add_eq, Nat.mul_eq, Nat.pow_eq] at hls
            generalize hline_eq : (2 ^ i ||| 2 ^ (i + d)) ||| (2 ^ (i + 2 * d) ||| 2 ^ (i + 3 * d)) = line at hls
            have hline_iff : ∀ idx, line.testBit idx = true ↔
                idx = i ∨ idx = i + d ∨ idx = i + 2 * d ∨ idx = i + 3 * d := fun idx => by
              rw [← hline_eq]
              simp only [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
              constructor
              · rintro ((e | e) | (e | e))
                · exact .inl e.symm
                · exact .inr (.inl e.symm)
                · exact .inr (.inr (.inl e.symm))
                · exact .inr (.inr (.inr e.symm))
              · rintro (e | e | e | e)
                · exact .inl (.inl e.symm)
                · exact .inl (.inr e.symm)
                · exact .inr (.inl e.symm)
                · exact .inr (.inr e.symm)
            have hline_has : ∀ c r, r ≤ h → line.testBit (bit h c r) = true → c < w → F.testBit c = true →
                b.Has p.other c r := by
              intro c r hr hlin hcw hFc
              rcases (hline_iff _).1 hlin with e | e | e | e
              · exact hFhas 0 (by omega) c r hr (by omega) hcw hFc
              · exact hFhas 1 (by omega) c r hr (by omega) hcw hFc
              · exact hFhas 2 (by omega) c r hr (by omega) hcw hFc
              · exact hFhas 3 (by omega) c r hr (by omega) hcw hFc
            have hti_imp : some? (line &&& si) = true →
                ∃ r, (s c1).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 1 ∧ b.Has p.other c1 r := by
              intro hti
              obtain ⟨idx, hidx⟩ := ne_zero_iff.1 (some?_iff.1 hti)
              obtain ⟨x, r, hr, rfl⟩ := exists_bit h idx
              rw [Nat.testBit_and, Bool.and_eq_true, hsi_iff x r hr] at hidx
              obtain ⟨hlin, ex, h1, h2, h3⟩ := hidx
              rw [ex] at hlin
              exact ⟨r, h1, h2, h3, hline_has c1 r hr hlin hc1w hFc1⟩
            have htj_imp : some? (line &&& sj) = true →
                ∃ r, (s c2).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 1 ∧ b.Has p.other c2 r := by
              intro htj
              obtain ⟨idx, hidx⟩ := ne_zero_iff.1 (some?_iff.1 htj)
              obtain ⟨x, r, hr, rfl⟩ := exists_bit h idx
              rw [Nat.testBit_and, Bool.and_eq_true, hsj_iff x r hr] at hidx
              obtain ⟨hlin, ex, h1, h2, h3⟩ := hidx
              rw [ex] at hlin
              exact ⟨r, h1, h2, h3, hline_has c2 r hr hlin hc2w hFc2⟩
            rw [pick_iff, both_iff] at hls
            rcases hls with ⟨⟨hti, htj⟩, _⟩ | ⟨_, hfour⟩
            · exfalso
              obtain ⟨r1, h1a, h1b, h1c, h1h⟩ := hti_imp hti
              obtain ⟨r2, h2a, h2b, h2c, h2h⟩ := htj_imp htj
              rcases hsi_sj with hno1 | hall2
              · exact hno1 r1 h1a h1b h1c h1h
              · exact not_has_both (hall2 r2 h2a h2b h2c) h2h
            · refine board_of_four hfb (fun c r hr hi => ?_) hfour
              rw [Nat.testBit_or, Bool.or_eq_true] at hi
              rcases hi with hi | hi
              · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                rcases hi with hi | hi
                · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                  rcases hi with hi | hi
                  · exact hmb c r hr hi
                  · rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
                    obtain ⟨hge, hi⟩ := hi
                    obtain ⟨c', r', hr', e⟩ := exists_bit h (bit h c r - 1)
                    rw [e, Nat.testBit_and, Bool.and_eq_true] at hi
                    obtain ⟨hlf, hu⟩ := hi
                    have get_above : ∃ r'', r' < r'' ∧ r'' < h ∧ line.testBit (bit h c' r'') = true ∧
                        c' < w ∧ (F.testBit c' = true → b.Has p.other c' r'') := by
                      have mk : ∀ k, k < 4 → (under h (i + k * d)).testBit (bit h c' r') = true →
                          ∃ r'', r' < r'' ∧ r'' < h ∧ line.testBit (bit h c' r'') = true ∧
                            c' < w ∧ (F.testBit c' = true → b.Has p.other c' r'') := by
                        intro k hk huk
                        obtain ⟨cx, rx, hrx, hcxw, ek⟩ := on_board_of_linesIn_rows hli k hk
                        rw [ek, testBit_under (by omega) hr'] at huk
                        obtain ⟨rfl, hlt⟩ := huk
                        refine ⟨rx, hlt, hrx, (hline_iff _).2 ?_, hcxw, fun hFc' => hFhas k hk c' rx (by omega) ek hcxw hFc'⟩
                        match k, hk with
                        | 0, _ => left; omega
                        | 1, _ => right; left; omega
                        | 2, _ => right; right; left; omega
                        | 3, _ => right; right; right; omega
                      simp only [underLine, lor_eq, Nat.add_eq, Nat.mul_eq, Nat.testBit_or, Bool.or_eq_true] at hu
                      rcases hu with (hu | hu) | (hu | hu)
                      · exact mk 0 (by omega) (by simpa using hu)
                      · exact mk 1 (by omega) (by simpa using hu)
                      · exact mk 2 (by omega) hu
                      · exact mk 3 (by omega) hu
                    obtain ⟨r'', hlt'', hr''h, hlin'', hc'w, hh''⟩ := get_above
                    have hbit : bit h c r = bit h c' (r' + 1) := by rw [bit_up]; omega
                    obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 hbit
                    rw [Nat.testBit_or, Bool.or_eq_true] at hlf
                    rcases hlf with hlo | hff
                    · obtain ⟨_, hFc', _⟩ := hlow_room c r' hr' hlo
                      exact hab_o c r' r'' hlo hlt'' (hh'' hFc')
                    · rw [Nat.testBit_or, Bool.or_eq_true] at hff
                      rcases hff with hci | hcj
                      · cases hti : some? (line &&& si) with
                        | true => rw [hti] at hci; simp [cellsIf] at hci
                        | false =>
                          rw [hti] at hci
                          change fi.testBit (bit h c r') = true at hci
                          obtain ⟨ec, h1, _, h3⟩ := (hfi_iff c r' hr').1 hci
                          rw [ec] at hlin'' hh'' ⊢
                          have hh_r'' := hh'' hFc1
                          have hpar'' : (h - 1 - r'') % 2 = 0 := by
                            apply Classical.byContradiction; intro ho
                            have hbit_si : (line &&& si).testBit (bit h c1 r'') = true := by
                              rw [Nat.testBit_and, hlin'', (hsi_iff c1 r'' (by omega)).2 ⟨rfl, by omega, hr''h, by omega⟩]; rfl
                            have hne0 : line &&& si ≠ 0 := ne_zero_iff.2 ⟨_, hbit_si⟩
                            exact Bool.false_ne_true (hti ▸ some?_iff.2 hne0)
                          exact hfi_ab r' r'' h1 hlt'' hr''h h3 hpar'' hh_r''
                      · cases htj : some? (line &&& sj) with
                        | true => rw [htj] at hcj; simp [cellsIf] at hcj
                        | false =>
                          rw [htj] at hcj
                          change fj.testBit (bit h c r') = true at hcj
                          obtain ⟨ec, h1, _, h3⟩ := (hfj_iff c r' hr').1 hcj
                          rw [ec] at hlin'' hh'' ⊢
                          have hh_r'' := hh'' hFc2
                          have hpar'' : (h - 1 - r'') % 2 = 0 := by
                            apply Classical.byContradiction; intro ho
                            have hbit_sj : (line &&& sj).testBit (bit h c2 r'') = true := by
                              rw [Nat.testBit_and, hlin'', (hsj_iff c2 r'' (by omega)).2 ⟨rfl, by omega, hr''h, by omega⟩]; rfl
                            have hne0 : line &&& sj ≠ 0 := ne_zero_iff.2 ⟨_, hbit_sj⟩
                            exact Bool.false_ne_true (htj ▸ some?_iff.2 hne0)
                          exact hfj_ab r' r'' h1 hlt'' hr''h h3 hpar'' hh_r''
                · cases htj : some? (line &&& sj) with
                  | false => rw [htj] at hi; simp [cellsIf] at hi
                  | true =>
                    rw [htj] at hi
                    change si.testBit (bit h c r) = true at hi
                    obtain ⟨ec, h1, h2, h3⟩ := (hsi_iff c r hr).1 hi
                    rw [ec]
                    obtain ⟨r2, h2a, h2b, h2c, h2h⟩ := htj_imp htj
                    rcases hsj_si with hno2 | hall1
                    · exact absurd h2h (hno2 r2 h2a h2b h2c)
                    · exact hall1 r h1 h2 h3
              · cases hti : some? (line &&& si) with
                | false => rw [hti] at hi; simp [cellsIf] at hi
                | true =>
                  rw [hti] at hi
                  change sj.testBit (bit h c r) = true at hi
                  obtain ⟨ec, h1, h2, h3⟩ := (hsj_iff c r hr).1 hi
                  rw [ec]
                  obtain ⟨r1, h1a, h1b, h1c, h1h⟩ := hti_imp hti
                  rcases hsi_sj with hno1 | hall2
                  · exact absurd h1h (hno1 r1 h1a h1b h1c)
                  · exact hall2 r h1 h2 h3
          rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
          · -- Vertical line: impossible by `hv` + `hap1`/`hap2`!
            subst ed; exfalso
            have hall_th : ∀ k, k < 4 → theirs.testBit (i + k * 1) = true := by
              intro k hk
              obtain ⟨x, r, hrh, hxw, ek⟩ := on_board_of_linesIn_rows hli k hk
              rw [ek]
              by_cases hFx : F.testBit x = true
              · have hhas_k := hFhas k hk x r (by omega) ek hxw hFx
                by_cases ec1 : x = c1
                · subst ec1
                  by_cases hlt : r < (s x).length
                  · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hold x r hlt (.inl rfl) hhas_k,
                      (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; simp
                  · by_cases er : r = (s x).length
                    · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Nat.testBit_or,
                        (hfi_iff x r (by omega)).2 ⟨rfl, by omega, hrh, by rw [er]; exact hodd1⟩]; simp
                    · exfalso
                      by_cases hk0 : k = 0
                      · subst hk0
                        obtain ⟨x1, r1, hr1, _, ek1⟩ := on_board_of_linesIn_rows hli 1 (by omega)
                        have hbit1 : bit h x1 r1 = bit h x (r + 1) := by rw [bit_up]; omega
                        obtain ⟨ex1, er1⟩ := (bit_inj (by omega) (by omega)).1 hbit1
                        rw [ex1, er1] at ek1; rw [er1] at hr1
                        exact hap1 r (by omega) hr1 hhas_k (hFhas 1 (by omega) x (r + 1) (by omega) ek1 hxw hFx)
                      · obtain ⟨x0, r0, hr0, _, ek0⟩ := on_board_of_linesIn_rows hli (k - 1) (by omega)
                        have hbit0 : bit h x r = bit h x0 (r0 + 1) := by rw [bit_up]; omega
                        obtain ⟨ex0, hr_eq⟩ := (bit_inj (by omega) (by omega)).1 hbit0
                        rw [← ex0] at ek0
                        exact hap1 r0 (by omega) (by omega) (hFhas (k - 1) (by omega) x r0 (by omega) ek0 hxw hFx) (by rwa [hr_eq] at hhas_k)
                · by_cases ec2 : x = c2
                  · subst ec2
                    by_cases hlt : r < (s x).length
                    · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hold x r hlt (.inr rfl) hhas_k,
                        (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; simp
                    · by_cases er : r = (s x).length
                      · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Nat.testBit_or,
                          (hfj_iff x r (by omega)).2 ⟨rfl, by omega, hrh, by rw [er]; exact hodd2⟩]; simp
                      · exfalso
                        by_cases hk0 : k = 0
                        · subst hk0
                          obtain ⟨x1, r1, hr1, _, ek1⟩ := on_board_of_linesIn_rows hli 1 (by omega)
                          have hbit1 : bit h x1 r1 = bit h x (r + 1) := by rw [bit_up]; omega
                          obtain ⟨ex1, er1⟩ := (bit_inj (by omega) (by omega)).1 hbit1
                          rw [ex1, er1] at ek1; rw [er1] at hr1
                          exact hap2 r (by omega) hr1 hhas_k (hFhas 1 (by omega) x (r + 1) (by omega) ek1 hxw hFx)
                        · obtain ⟨x0, r0, hr0, _, ek0⟩ := on_board_of_linesIn_rows hli (k - 1) (by omega)
                          have hbit0 : bit h x r = bit h x0 (r0 + 1) := by rw [bit_up]; omega
                          obtain ⟨ex0, hr_eq⟩ := (bit_inj (by omega) (by omega)).1 hbit0
                          rw [← ex0] at ek0
                          exact hap2 r0 (by omega) (by omega) (hFhas (k - 1) (by omega) x r0 (by omega) ek0 hxw hFx) (by rwa [hr_eq] at hhas_k)
                  · have ho := hopp_o x r hxw hFx ec1 ec2 hhas_k
                    rw [Nat.testBit_or, Bool.or_eq_true] at ho
                    rcases ho with ho | ho
                    · rw [Nat.testBit_or, Nat.testBit_or, ho]; simp
                    · rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, ho]; simp
              · have hFf := Bool.eq_false_iff.2 hFx
                rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hxw, hrh, hFf⟩, Bool.true_or]
            have hln : (linesIn 1 theirs).testBit i = true :=
              testBit_linesIn.2 ⟨by simpa using hall_th 0 (by omega), by simpa using hall_th 1 (by omega),
                by simpa using hall_th 2 (by omega), by simpa using hall_th 3 (by omega)⟩
            have : (linesIn 1 theirs &&& G.v).testBit i = true := by rw [Nat.testBit_and, hln, hi]; rfl
            rw [hv] at this; simp at this
          · subst ed
            have hbi : (linesIn (h + 1) all &&& G.h).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
            exact late_sw (every_sound _ _ _ hh i hbi)
          · subst ed
            have hbi : (linesIn (h + 2) all &&& G.u).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
            exact late_sw (every_sound _ _ _ hu i hbi)
          · rw [ed] at hli hlt hFhas late_sw
            have hbi : (linesIn h all &&& G.d).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
            exact late_sw (every_sound _ _ _ hd i hbi)
        -- Helper: extract safety obligations from `SwInv` (before or after opponent drop in `c ∈ F`)!
        have sw_blocked : ∀ mode y b, SwInv mode y b → OppBlocked w h F G b p := by
          intro mode y b ⟨hfb, hmb, hopp_o, hold, hab_o, _, hmode⟩
          have hab' : ∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1) := by
            intro c r r' hi hlt hh
            have hr' := has_lt hh; have hrh := (hfb.has hh).2
            exact (hab_o c r (by omega) hi).resolve_right (by omega)
          rcases hmode with ⟨rfl, h1a, h1b, h1c, h2a, h2b, h2c, hn1, hn2⟩ |
                            ⟨rfl, h2f, hy1, hy2, hyo, h1e, hn2, hb1, ha1⟩ |
                            ⟨rfl, h1f, hy1, hy2, hyo, h2e, hn1, hb2, ha2⟩
          · refine mk_blocked_sw b 0 y hfb hmb hopp_o hold hab'
              (fun r hr1 _ h1 h2 => by
                by_cases ho : (h - 1 - r) % 2 = 0
                · exact not_has_both ((hn1 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                · exact not_has_both ((hn1 r hr1 (has_lt h1)).2 (by omega)) h1)
              (fun r hr1 _ h1 h2 => by
                by_cases ho : (h - 1 - r) % 2 = 0
                · exact not_has_both ((hn2 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                · exact not_has_both ((hn2 r hr1 (has_lt h1)).2 (by omega)) h1)
              (.inl fun r hr1 _ ho hh => not_has_both ((hn1 r hr1 (has_lt hh)).2 ho) hh)
              (.inl fun r hr1 _ ho hh => not_has_both ((hn2 r hr1 (has_lt hh)).2 ho) hh)
              (fun r r' hr1 hlt _ ho _ hh => (hn1 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega))
              (fun r r' hr1 hlt _ ho _ hh => (hn2 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega))
          · refine mk_blocked_sw b 1 y hfb hmb hopp_o hold hab'
              (fun r hr1 _ h1 h2 => by
                have hl1 := has_lt h1; have hl2 := has_lt h2
                by_cases hlt : r + 1 < y
                · by_cases ho : (h - 1 - r) % 2 = 0
                  · exact not_has_both ((hb1 (r + 1) (by omega) hlt).2 (by omega)) h2
                  · exact not_has_both ((hb1 r hr1 (by omega)).2 (by omega)) h1
                · by_cases hle : y ≤ r
                  · by_cases ho : (h - 1 - r) % 2 = 0
                    · exact not_has_both ((ha1 r hle hl1).1 ho) h1
                    · exact not_has_both ((ha1 (r + 1) (by omega) hl2).1 (by omega)) h2
                  · have er : r + 1 = y := by omega
                    exact not_has_both (er.symm ▸ (ha1 y (Nat.le_refl y) hy2).1 hyo) h2)
              (fun r hr1 _ h1 h2 => by
                by_cases ho : (h - 1 - r) % 2 = 0
                · exact not_has_both ((hn2 (r + 1) (by omega) (by have := has_lt h2; omega)).2 (by omega)) h2
                · exact not_has_both ((hn2 r hr1 (by have := has_lt h1; omega)).2 (by omega)) h1)
              (.inr fun r hr1 hr2 ho => (hn2 r hr1 hr2).2 ho)
              (.inl fun r hr1 _ ho hh => not_has_both ((hn2 r hr1 (by have := has_lt hh; omega)).2 ho) hh)
              (fun r r' hr1 hlt _ ho ho' hh => by
                have hlt_y : r' < y := by
                  apply Classical.byContradiction; intro hge
                  exact not_has_both ((ha1 r' (by omega) (has_lt hh)).1 ho') hh
                exact (hb1 (r + 1) (by omega) (by omega)).2 (by omega))
              (fun r r' hr1 hlt _ ho _ hh => (hn2 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega))
          · refine mk_blocked_sw b 2 y hfb hmb hopp_o hold hab'
              (fun r hr1 _ h1 h2 => by
                by_cases ho : (h - 1 - r) % 2 = 0
                · exact not_has_both ((hn1 (r + 1) (by omega) (by have := has_lt h2; omega)).2 (by omega)) h2
                · exact not_has_both ((hn1 r hr1 (by have := has_lt h1; omega)).2 (by omega)) h1)
              (fun r hr1 _ h1 h2 => by
                have hl1 := has_lt h1; have hl2 := has_lt h2
                by_cases hlt : r + 1 < y
                · by_cases ho : (h - 1 - r) % 2 = 0
                  · exact not_has_both ((hb2 (r + 1) (by omega) hlt).2 (by omega)) h2
                  · exact not_has_both ((hb2 r hr1 (by omega)).2 (by omega)) h1
                · by_cases hle : y ≤ r
                  · by_cases ho : (h - 1 - r) % 2 = 0
                    · exact not_has_both ((ha2 r hle hl1).1 ho) h1
                    · exact not_has_both ((ha2 (r + 1) (by omega) hl2).1 (by omega)) h2
                  · have er : r + 1 = y := by omega
                    exact not_has_both (er.symm ▸ (ha2 y (Nat.le_refl y) hy2).1 hyo) h2)
              (.inl fun r hr1 _ ho hh => not_has_both ((hn1 r hr1 (by have := has_lt hh; omega)).2 ho) hh)
              (.inr fun r hr1 hr2 ho => (hn1 r hr1 hr2).2 ho)
              (fun r r' hr1 hlt _ ho _ hh => (hn1 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega))
              (fun r r' hr1 hlt _ ho ho' hh => by
                have hlt_y : r' < y := by
                  apply Classical.byContradiction; intro hge
                  exact not_has_both ((ha2 r' (by omega) (has_lt hh)).1 ho') hh
                exact (hb2 (r + 1) (by omega) (by omega)).2 (by omega))
        -- Main induction on `emptiesIn h F b w`!
        have loop : ∀ (n : Nat) (mode y : Nat) (b : Board),
            emptiesIn h F b w = n → SwInv mode y b →
            RegionHolds w h p F G (.linear false false) kappa b := by
          intro n
          induction n using Nat.strongRecOn with
          | ind n ih =>
            intro mode y b hn hinv
            have ⟨hfb, hmb, hopp_o, hold, hab_o, hnext_o, hmode⟩ := hinv
            refine RegionHolds.mk hfb (sw_blocked mode y b hinv) ?_
              (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
            · -- `kappa = .mu`: if `F` is full, we MUST be in `mode = 1` or `mode = 2`, giving 4-in-a-row!
              intro hmu _ h4
              apply Classical.byContradiction; intro hno
              have hfull : ∀ c, c < w → F.testBit c = true → h ≤ (b c).length :=
                fun c hcw hFc => Nat.le_of_not_lt fun hlt => hno ⟨c, hcw, hFc, hlt⟩
              have hours_has : ∀ c r, r ≤ h → (mine0 ||| (low <<< 1)).testBit (bit h c r) = true → b.Has p c r := by
                intro c r hr hi
                rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
                rcases hi with hi | ⟨hge, hi⟩
                · exact hmb c r hr hi
                · obtain ⟨c', r', hr', e⟩ := exists_bit h (bit h c r - 1)
                  rw [e] at hi
                  obtain ⟨hcw', hFc', hrm'⟩ := hlow_room c' r' hr' hi
                  have : bit h c r = bit h c' (r' + 1) := by rw [bit_up]; omega
                  obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this
                  have := hfull c hcw' hFc'
                  exact (hab_o c r' hr' hi).resolve_right (by omega)
              subst hmu
              simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false,
                Bool.or_eq_true, both_iff] at hwin_p
              rcases hwin_p with hfour | ⟨hla1, hla2⟩
              · exact h4 (board_of_four hfb hours_has hfour)
              · rcases hmode with ⟨rfl, _, h1b, _⟩ | ⟨rfl, h2f, hy1, hy2, hyo, _, hn2, hb1, ha1⟩ |
                                  ⟨rfl, h1f, hy1, hy2, hyo, _, hn1, hb2, ha2⟩
                · have := hfull c1 hc1w hFc1; omega
                · have hyh : y < h := Nat.lt_of_lt_of_le hy2 (hfb.height c1)
                  have hfy : fi.testBit (bit h c1 y) = true := (hfi_iff c1 y (Nat.le_of_lt hyh)).2 ⟨rfl, hy1, hyh, hyo⟩
                  unfold lineAnyway at hla1
                  have hfour := every_sound _ _ _ hla1 (bit h c1 y) hfy
                  refine h4 (board_of_four hfb (fun c r hr hi => ?_) hfour)
                  simp only [lor_eq, land_eq, xor_eq] at hi
                  rw [Nat.testBit_or, Bool.or_eq_true] at hi
                  rcases hi with hi | hi
                  · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                    rcases hi with hi | hi
                    · exact hours_has c r hr hi
                    · obtain ⟨ec, h1, h2, h3⟩ := (hsj_iff c r hr).1 hi
                      rw [ec]; exact (hn2 r h1 h2).2 h3
                  · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                    rcases hi with hi | hi
                    · rw [Nat.testBit_and, Bool.and_eq_true, hsi_iff c r hr, testBit_under (Nat.le_of_lt hyh) hr] at hi
                      obtain ⟨⟨ec, h1, _, h3⟩, _, hlt⟩ := hi
                      rw [ec]; exact (hb1 r h1 hlt).2 h3
                    · rw [testBit_diff, hfi_iff c r hr, testBit_under (Nat.le_of_lt hyh) hr] at hi
                      obtain ⟨⟨ec, _, h2, h3⟩, hge⟩ := hi
                      rw [ec]
                      have hyle : y ≤ r := by apply Classical.byContradiction; intro k; exact hge ⟨ec, by omega⟩
                      have := hfull c1 hc1w hFc1
                      exact (ha1 r hyle (by omega)).1 h3
                · have hyh : y < h := Nat.lt_of_lt_of_le hy2 (hfb.height c2)
                  have hfy : fj.testBit (bit h c2 y) = true := (hfj_iff c2 y (Nat.le_of_lt hyh)).2 ⟨rfl, hy1, hyh, hyo⟩
                  unfold lineAnyway at hla2
                  have hfour := every_sound _ _ _ hla2 (bit h c2 y) hfy
                  refine h4 (board_of_four hfb (fun c r hr hi => ?_) hfour)
                  simp only [lor_eq, land_eq, xor_eq] at hi
                  rw [Nat.testBit_or, Bool.or_eq_true] at hi
                  rcases hi with hi | hi
                  · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                    rcases hi with hi | hi
                    · exact hours_has c r hr hi
                    · obtain ⟨ec, h1, h2, h3⟩ := (hsi_iff c r hr).1 hi
                      rw [ec]; exact (hn1 r h1 h2).2 h3
                  · rw [Nat.testBit_or, Bool.or_eq_true] at hi
                    rcases hi with hi | hi
                    · rw [Nat.testBit_and, Bool.and_eq_true, hsj_iff c r hr, testBit_under (Nat.le_of_lt hyh) hr] at hi
                      obtain ⟨⟨ec, h1, _, h3⟩, _, hlt⟩ := hi
                      rw [ec]; exact (hb2 r h1 hlt).2 h3
                    · rw [testBit_diff, hfj_iff c r hr, testBit_under (Nat.le_of_lt hyh) hr] at hi
                      obtain ⟨⟨ec, _, h2, h3⟩, hge⟩ := hi
                      rw [ec]
                      have hyle : y ≤ r := by apply Classical.byContradiction; intro k; exact hge ⟨ec, by omega⟩
                      have := hfull c2 hc2w hFc2
                      exact (ha2 r hyle (by omega)).1 h3
            · -- Opponent moves in `c ∈ F`!
              intro h4 c hFc hlc
              have hb1_mine : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true → (b.drop p.other c).Has p x r :=
                fun x r hr hi => has_drop.2 (.inl (hmb x r hr hi))
              have hb1_ab_o : ∀ x r r', low.testBit (bit h x r) = true → r < r' →
                  (b.drop p.other c).Has p.other x r' → (b.drop p.other c).Has p x (r + 1) := by
                intro x r r' hi hlt hh
                have hr' : r' ≤ (b x).length := by
                  rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
                  · exact Nat.le_of_lt (has_lt hh)
                  · exact Nat.le_refl _
                have hhx := hfb.height x
                exact has_drop.2 (.inl ((hab_o x r (by omega) hi).resolve_right (by omega)))
              -- First check if `c ∉ {c1, c2}` (answer on top in `c`)!
              by_cases hnot12 : c ≠ c1 ∧ c ≠ c2
              · have hlow_c := hnext_o c hlc.1 hFc hnot12.1 hnot12.2 hlc.2
                have hrm := (hlow_room c (b c).length (Nat.le_of_lt hlc.2) hlow_c).2.2
                have hb1_opp_o : ∀ x r, x < w → F.testBit x = true → x ≠ c1 → x ≠ c2 →
                    (b.drop p.other c).Has p.other x r → ((opp0 &&& colCells h F w) ||| low).testBit (bit h x r) = true := by
                  intro x r hxw hFx h1 h2 hh
                  rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
                  · exact hopp_o x r hxw hFx h1 h2 hh
                  · rw [Nat.testBit_or, hlow_c, Bool.or_true]
                -- `c ∉ {c1, c2}` doesn't touch `c1` or `c2` at all, so `b.drop p.other c` preserves all `c1, c2` predicates!
                have hdrop_ne12 : ∀ x r, (x = c1 ∨ x = c2) → ((b.drop p.other c).Has p.other x r ↔ b.Has p.other x r) ∧
                    ((b.drop p.other c).Has p x r ↔ b.Has p x r) := by
                  intro x r hx
                  have hne : x ≠ c := match hx with | .inl e => e ▸ hnot12.1.symm | .inr e => e ▸ hnot12.2.symm
                  exact ⟨⟨fun hh => (has_drop.1 hh).resolve_right fun k => hne k.2.1, fun hh => has_drop.2 (.inl hh)⟩,
                         ⟨fun hh => (has_drop.1 hh).resolve_right fun k => hne k.2.1, fun hh => has_drop.2 (.inl hh)⟩⟩
                have hbl1 : OppBlocked w h F G (b.drop p.other c) p := by
                  -- Reuse `sw_blocked` on `b` via identical `c1, c2` state!
                  have hb1_inv_mode :
                      (∀ r, (s c1).length ≤ r → r + 1 < h → (b.drop p.other c).Has p.other c1 r → ¬(b.drop p.other c).Has p.other c1 (r + 1)) ∧
                      (∀ r, (s c2).length ≤ r → r + 1 < h → (b.drop p.other c).Has p.other c2 r → ¬(b.drop p.other c).Has p.other c2 (r + 1)) ∧
                      ((∀ r, (s c1).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → ¬(b.drop p.other c).Has p.other c1 r) ∨
                       (∀ r, (s c2).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → (b.drop p.other c).Has p c2 r)) ∧
                      ((∀ r, (s c2).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → ¬(b.drop p.other c).Has p.other c2 r) ∨
                       (∀ r, (s c1).length ≤ r → r < h → (h - 1 - r) % 2 = 1 → (b.drop p.other c).Has p c1 r)) ∧
                      (∀ r r', (s c1).length ≤ r → r < r' → r' < h → (h - 1 - r) % 2 = 0 → (h - 1 - r') % 2 = 0 →
                        (b.drop p.other c).Has p.other c1 r' → (b.drop p.other c).Has p c1 (r + 1)) ∧
                      (∀ r r', (s c2).length ≤ r → r < r' → r' < h → (h - 1 - r) % 2 = 0 → (h - 1 - r') % 2 = 0 →
                        (b.drop p.other c).Has p.other c2 r' → (b.drop p.other c).Has p c2 (r + 1)) := by
                    -- Note: all of these follow from `b`'s `hmode` via `hdrop_ne12`!
                    simp only [(hdrop_ne12 c1 _ (.inl rfl)).1, (hdrop_ne12 c1 _ (.inl rfl)).2,
                               (hdrop_ne12 c2 _ (.inr rfl)).1, (hdrop_ne12 c2 _ (.inr rfl)).2]
                    rcases hmode with ⟨rfl, _, _, _, _, _, _, hn1, hn2⟩ |
                                      ⟨rfl, _, _, hy2, hyo, _, hn2, hb1, ha1⟩ |
                                      ⟨rfl, _, _, hy2, hyo, _, hn1, hb2, ha2⟩
                    · refine ⟨fun r hr1 _ h1 h2 => by
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn1 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                        · exact not_has_both ((hn1 r hr1 (has_lt h1)).2 (by omega)) h1,
                        fun r hr1 _ h1 h2 => by
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn2 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                        · exact not_has_both ((hn2 r hr1 (has_lt h1)).2 (by omega)) h1,
                        .inl fun r hr1 _ ho hh => not_has_both ((hn1 r hr1 (has_lt hh)).2 ho) hh,
                        .inl fun r hr1 _ ho hh => not_has_both ((hn2 r hr1 (has_lt hh)).2 ho) hh,
                        fun r r' hr1 hlt _ ho _ hh => (hn1 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega),
                        fun r r' hr1 hlt _ ho _ hh => (hn2 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega)⟩
                    · refine ⟨fun r hr1 _ h1 h2 => by
                        have hl1 := has_lt h1; have hl2 := has_lt h2
                        by_cases hlt : r + 1 < y
                        · by_cases ho : (h - 1 - r) % 2 = 0
                          · exact not_has_both ((hb1 (r + 1) (by omega) hlt).2 (by omega)) h2
                          · exact not_has_both ((hb1 r hr1 (by omega)).2 (by omega)) h1
                        · by_cases hle : y ≤ r
                          · by_cases ho : (h - 1 - r) % 2 = 0
                            · exact not_has_both ((ha1 r hle hl1).1 ho) h1
                            · exact not_has_both ((ha1 (r + 1) (by omega) hl2).1 (by omega)) h2
                          · have er : r + 1 = y := by omega
                            exact not_has_both (er.symm ▸ (ha1 y (Nat.le_refl y) hy2).1 hyo) h2,
                        fun r hr1 _ h1 h2 => by
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn2 (r + 1) (by omega) (by have := has_lt h2; omega)).2 (by omega)) h2
                        · exact not_has_both ((hn2 r hr1 (by have := has_lt h1; omega)).2 (by omega)) h1,
                        .inr fun r hr1 hr2 ho => (hn2 r hr1 hr2).2 ho,
                        .inl fun r hr1 _ ho hh => not_has_both ((hn2 r hr1 (by have := has_lt hh; omega)).2 ho) hh,
                        fun r r' hr1 hlt _ ho ho' hh => by
                          have hlt_y : r' < y := by
                            apply Classical.byContradiction; intro hge
                            exact not_has_both ((ha1 r' (by omega) (has_lt hh)).1 ho') hh
                          exact (hb1 (r + 1) (by omega) (by omega)).2 (by omega),
                        fun r r' hr1 hlt _ ho _ hh => (hn2 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega)⟩
                    · refine ⟨fun r hr1 _ h1 h2 => by
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn1 (r + 1) (by omega) (by have := has_lt h2; omega)).2 (by omega)) h2
                        · exact not_has_both ((hn1 r hr1 (by have := has_lt h1; omega)).2 (by omega)) h1,
                        fun r hr1 _ h1 h2 => by
                        have hl1 := has_lt h1; have hl2 := has_lt h2
                        by_cases hlt : r + 1 < y
                        · by_cases ho : (h - 1 - r) % 2 = 0
                          · exact not_has_both ((hb2 (r + 1) (by omega) hlt).2 (by omega)) h2
                          · exact not_has_both ((hb2 r hr1 (by omega)).2 (by omega)) h1
                        · by_cases hle : y ≤ r
                          · by_cases ho : (h - 1 - r) % 2 = 0
                            · exact not_has_both ((ha2 r hle hl1).1 ho) h1
                            · exact not_has_both ((ha2 (r + 1) (by omega) hl2).1 (by omega)) h2
                          · have er : r + 1 = y := by omega
                            exact not_has_both (er.symm ▸ (ha2 y (Nat.le_refl y) hy2).1 hyo) h2,
                        .inl fun r hr1 _ ho hh => not_has_both ((hn1 r hr1 (by have := has_lt hh; omega)).2 ho) hh,
                        .inr fun r hr1 hr2 ho => (hn1 r hr1 hr2).2 ho,
                        fun r r' hr1 hlt _ ho _ hh => (hn1 (r + 1) (by omega) (by have := has_lt hh; omega)).2 (by omega),
                        fun r r' hr1 hlt _ ho ho' hh => by
                          have hlt_y : r' < y := by
                            apply Classical.byContradiction; intro hge
                            exact not_has_both ((ha2 r' (by omega) (has_lt hh)).1 ho') hh
                          exact (hb2 (r + 1) (by omega) (by omega)).2 (by omega)⟩
                  exact mk_blocked_sw (b.drop p.other c) mode y (hfb.drop hlc) hb1_mine hb1_opp_o
                    (fun x r hr hx hh => hold x r hr hx ((hdrop_ne12 x r hx).1.1 hh)) hb1_ab_o
                    hb1_inv_mode.1 hb1_inv_mode.2.1 hb1_inv_mode.2.2.1 hb1_inv_mode.2.2.2.1
                    hb1_inv_mode.2.2.2.2.1 hb1_inv_mode.2.2.2.2.2
                have hld : (b.drop p.other c).Legal w h c := ⟨hlc.1, by rw [length_drop_same]; exact hrm⟩
                refine ⟨hbl1, .inl ⟨c, hFc, hld, ?_⟩⟩
                by_cases hwin : ((b.drop p.other c).drop p c).Four w h p
                · exact .inl hwin
                · right
                  have hfits2 : Fits w h ((b.drop p.other c).drop p c) := (hfb.drop (p := p.other) hlc).drop (p := p) hld
                  have hmine2 : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true →
                      ((b.drop p.other c).drop p c).Has p x r :=
                    fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi))
                  have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
                  have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc
                  refine ih _ (by omega) mode y _ rfl ⟨hfits2, hmine2, ?_, ?_, ?_, ?_, ?_⟩
                  · intro x r hxw hFx h1 h2 hh
                    rcases has_theirs.1 hh with hh | ⟨rfl, rfl⟩
                    · exact hopp_o x r hxw hFx h1 h2 hh
                    · rw [Nat.testBit_or, hlow_c, Bool.or_true]
                  · intro x r hr hx hh
                    have hne : x ≠ c := match hx with | .inl e => e ▸ hnot12.1.symm | .inr e => e ▸ hnot12.2.symm
                    exact hold x r hr hx ((has_theirs.1 hh).resolve_right fun k => hne k.1)
                  · intro x r hr hi
                    rcases hab_o x r hr hi with hh | hle
                    · exact .inl (has_mine.2 (.inl hh))
                    · by_cases ex : x = c
                      · subst ex
                        by_cases er : r = (b x).length
                        · subst er; exact .inl (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
                        · have hne1 : r ≠ (b x).length + 1 := by
                            rintro rfl; exact hapart x (b x).length (by omega) hlow_c hi
                          right; rw [length_drop_same, length_drop_same]; omega
                      · right; rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex]; exact hle
                  · intro x hxw hFx h1 h2 hlt
                    by_cases ex : x = c
                    · subst ex
                      rw [length_drop_same, length_drop_same] at hlt ⊢
                      rcases hspec.goes_on x (b x).length hlt hlow_c with hw | hw
                      · exfalso
                        exact hwin (four_of_disc hfits2 hmine2 (by omega) hw (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)))
                      · exact hw
                    · rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex] at hlt ⊢
                      exact hnext_o x hxw hFx h1 h2 hlt
                  · have hl1 : (((b.drop p.other c).drop p c) c1).length = (b c1).length := by
                      rw [length_drop_ne _ _ hnot12.1.symm, length_drop_ne _ _ hnot12.1.symm]
                    have hl2 : (((b.drop p.other c).drop p c) c2).length = (b c2).length := by
                      rw [length_drop_ne _ _ hnot12.2.symm, length_drop_ne _ _ hnot12.2.symm]
                    have lift : ∀ {q x r}, b.Has q x r → ((b.drop p.other c).drop p c).Has q x r :=
                      fun hh => has_drop.2 (.inl (has_drop.2 (.inl hh)))
                    rw [hl1, hl2]
                    rcases hmode with ⟨rfl, h1a, h1b, h1c, h2a, h2b, h2c, hn1, hn2⟩ |
                                      ⟨rfl, h2f, hy1, hy2, hyo, h1e, hn2, hb1, ha1⟩ |
                                      ⟨rfl, h1f, hy1, hy2, hyo, h2e, hn1, hb2, ha2⟩
                    · exact .inl ⟨rfl, h1a, h1b, h1c, h2a, h2b, h2c,
                        fun r h1 h2 => ⟨fun k => lift ((hn1 r h1 h2).1 k), fun k => lift ((hn1 r h1 h2).2 k)⟩,
                        fun r h1 h2 => ⟨fun k => lift ((hn2 r h1 h2).1 k), fun k => lift ((hn2 r h1 h2).2 k)⟩⟩
                    · exact .inr (.inl ⟨rfl, h2f, hy1, hy2, hyo, h1e,
                        fun r h1 h2 => ⟨fun k => lift ((hn2 r h1 h2).1 k), fun k => lift ((hn2 r h1 h2).2 k)⟩,
                        fun r h1 h2 => ⟨fun k => lift ((hb1 r h1 h2).1 k), fun k => lift ((hb1 r h1 h2).2 k)⟩,
                        fun r h1 h2 => ⟨fun k => lift ((ha1 r h1 h2).1 k), fun k => lift ((ha1 r h1 h2).2 k)⟩⟩)
                    · exact .inr (.inr ⟨rfl, h1f, hy1, hy2, hyo, h2e,
                        fun r h1 h2 => ⟨fun k => lift ((hn1 r h1 h2).1 k), fun k => lift ((hn1 r h1 h2).2 k)⟩,
                        fun r h1 h2 => ⟨fun k => lift ((hb2 r h1 h2).1 k), fun k => lift ((hb2 r h1 h2).2 k)⟩,
                        fun r h1 h2 => ⟨fun k => lift ((ha2 r h1 h2).1 k), fun k => lift ((ha2 r h1 h2).2 k)⟩⟩)
              · -- Opponent played in `c = c1` or `c = c2`!
                have hc12 : c = c1 ∨ c = c2 := by
                  by_cases e1 : c = c1
                  · exact .inl e1
                  · by_cases e2 : c = c2
                    · exact .inr e2
                    · exact absurd ⟨e1, e2⟩ hnot12
                have hb1_opp_o : ∀ x r, x < w → F.testBit x = true → x ≠ c1 → x ≠ c2 →
                    (b.drop p.other c).Has p.other x r → ((opp0 &&& colCells h F w) ||| low).testBit (bit h x r) = true := by
                  intro x r hxw hFx h1 h2 hh
                  have hne : x ≠ c := by rcases hc12 with rfl | rfl <;> assumption
                  exact hopp_o x r hxw hFx h1 h2 ((has_drop.1 hh).resolve_right fun k => hne k.2.1)
                have hb1_hold : ∀ x r, r < (s x).length → (x = c1 ∨ x = c2) →
                    (b.drop p.other c).Has p.other x r → opp0.testBit (bit h x r) = true := by
                  intro x r hr hx hh
                  rcases has_drop.1 hh with hh | ⟨_, rfl, er⟩
                  · exact hold x r hr hx hh
                  · rcases hmode with ⟨_, h1a, _, _, h2a, _⟩ | ⟨_, h2f, hy1, hy2, _, _⟩ | ⟨_, h1f, hy1, hy2, _, _⟩
                    · rcases hx with rfl | rfl <;> omega
                    · rcases hx with rfl | rfl <;> omega
                    · rcases hx with rfl | rfl <;> omega
                have hgrow_low : ∀ {d}, (d = c1 ∨ d = c2) → ∀ x r, r ≤ h → low.testBit (bit h x r) = true →
                    ((b.drop p.other c).drop p d).Has p x (r + 1) ∨ (((b.drop p.other c).drop p d) x).length ≤ r := by
                  intro d hd x r hr hi
                  have ⟨hne1, hne2⟩ := hlow_ne x r hr hi
                  have hxc : x ≠ c := by rcases hc12 with rfl | rfl <;> assumption
                  have hxd : x ≠ d := by rcases hd with rfl | rfl <;> assumption
                  rcases hab_o x r hr hi with hh | hle
                  · exact .inl (has_mine.2 (.inl hh))
                  · right; rw [length_drop_ne _ _ hxd, length_drop_ne _ _ hxc]; exact hle
                have hnext_keep : ∀ {d}, (d = c1 ∨ d = c2) → ∀ x, x < w → F.testBit x = true → x ≠ c1 → x ≠ c2 →
                    (((b.drop p.other c).drop p d) x).length < h →
                    low.testBit (bit h x (((b.drop p.other c).drop p d) x).length) = true := by
                  intro d hd x hxw hFx h1 h2 hlt
                  have hxc : x ≠ c := by rcases hc12 with rfl | rfl <;> assumption
                  have hxd : x ≠ d := by rcases hd with rfl | rfl <;> assumption
                  rw [length_drop_ne _ _ hxd, length_drop_ne _ _ hxc] at hlt ⊢
                  exact hnext_o x hxw hFx h1 h2 hlt
                -- Split on `(mode, c = c1 vs c = c2)`:
                rcases hmode with ⟨rfl, h1a, h1b, h1c, h2a, h2b, h2c, hn1, hn2⟩ |
                                  ⟨rfl, h2f, hy1, hy2, hyo, h1e, hn2, hb1, ha1⟩ |
                                  ⟨rfl, h1f, hy1, hy2, hyo, h2e, hn1, hb2, ha2⟩
                · -- `mode = 0`: neither switched yet!
                  rcases hc12 with ec | ec
                  · subst c
                    -- Opponent played in `c1`!
                    have hbl1 : OppBlocked w h F G (b.drop p.other c1) p :=
                      mk_blocked_sw (b.drop p.other c1) 0 y (hfb.drop hlc) hb1_mine hb1_opp_o hb1_hold hb1_ab_o
                        (fun r hr1 _ h1 h2 => by
                          rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
                          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                            · by_cases ho : (h - 1 - r) % 2 = 0
                              · exact not_has_both ((hn1 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                              · exact not_has_both ((hn1 r hr1 (has_lt h1)).2 (by omega)) h1
                            · exact not_has_both ((hn1 r hr1 (by omega)).2 (by omega)) h1
                          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                            · have := has_lt h2; omega
                            · omega)
                        (fun r hr1 _ h1 h2 => by
                          have h1' := (has_drop.1 h1).resolve_right fun k => hcne k.2.1.symm
                          have h2' := (has_drop.1 h2).resolve_right fun k => hcne k.2.1.symm
                          by_cases ho : (h - 1 - r) % 2 = 0
                          · exact not_has_both ((hn2 (r + 1) (by omega) (has_lt h2')).2 (by omega)) h2'
                          · exact not_has_both ((hn2 r hr1 (has_lt h1')).2 (by omega)) h1')
                        (.inl fun r hr1 _ ho hh => by
                          rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                          · exact not_has_both ((hn1 r hr1 (has_lt hh)).2 ho) hh
                          · omega)
                        (.inl fun r hr1 _ ho hh => by
                          have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1.symm
                          exact not_has_both ((hn2 r hr1 (has_lt hh')).2 ho) hh')
                        (fun r r' hr1 hlt _ ho _ hh => by
                          have hr' : r' ≤ (b c1).length := by
                            rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                            · exact Nat.le_of_lt (has_lt hh)
                            · subst er; exact Nat.le_refl _
                          exact has_drop.2 (.inl ((hn1 (r + 1) (by omega) (by omega)).2 (by omega))))
                        (fun r r' hr1 hlt _ ho _ hh => by
                          have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1.symm
                          exact has_drop.2 (.inl ((hn2 (r + 1) (by omega) (by have := has_lt hh'; omega)).2 (by omega))))
                    by_cases hroom : (b c1).length + 1 < h
                    · -- Answer on top in `c1`, staying in `mode = 0`!
                      have hld : (b.drop p.other c1).Legal w h c1 := ⟨hc1w, by rw [length_drop_same]; exact hroom⟩
                      refine ⟨hbl1, .inl ⟨c1, hFc1, hld, ?_⟩⟩
                      by_cases hwin : ((b.drop p.other c1).drop p c1).Four w h p
                      · exact .inl hwin
                      · right
                        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc1
                        have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc1
                        refine ih _ (by omega) 0 0 _ rfl ⟨(hfb.drop hlc).drop hld,
                          fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                          fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h1 k.1),
                          fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                          hgrow_low (.inl rfl), hnext_keep (.inl rfl), .inl ?_⟩
                        refine ⟨rfl, by rw [length_drop_same, length_drop_same]; omega,
                          by rw [length_drop_same, length_drop_same]; omega,
                          by rw [length_drop_same, length_drop_same]; omega,
                          by rw [length_drop_ne _ _ hcne.symm, length_drop_ne _ _ hcne.symm]; omega,
                          by rw [length_drop_ne _ _ hcne.symm, length_drop_ne _ _ hcne.symm]; omega,
                          by rw [length_drop_ne _ _ hcne.symm, length_drop_ne _ _ hcne.symm]; omega, ?_, ?_⟩
                        · intro r hr1 hr2
                          rw [length_drop_same, length_drop_same] at hr2
                          by_cases hlt' : r < (b c1).length
                          · exact ⟨fun k => has_theirs.2 (.inl ((hn1 r hr1 hlt').1 k)),
                                   fun k => has_mine.2 (.inl ((hn1 r hr1 hlt').2 k))⟩
                          · by_cases er : r = (b c1).length
                            · subst er; exact ⟨fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩), fun k => by omega⟩
                            · have er1 : r = (b c1).length + 1 := by omega
                              subst er1; exact ⟨fun k => by omega, fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)⟩
                        · intro r hr1 hr2
                          rw [length_drop_ne _ _ hcne.symm, length_drop_ne _ _ hcne.symm] at hr2
                          exact ⟨fun k => has_theirs.2 (.inl ((hn2 r hr1 hr2).1 k)),
                                 fun k => has_mine.2 (.inl ((hn2 r hr1 hr2).2 k))⟩
                    · -- Opponent filled `c1`! Switch into `c2` (`mode = 2`, `y = (b c2).length`)!
                      have hld : (b.drop p.other c1).Legal w h c2 := ⟨hc2w, by rw [length_drop_ne _ _ hcne.symm]; exact h2b⟩
                      refine ⟨hbl1, .inl ⟨c2, hFc2, hld, ?_⟩⟩
                      by_cases hwin : ((b.drop p.other c1).drop p c2).Four w h p
                      · exact .inl hwin
                      · right
                        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc1
                        have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc2
                        refine ih _ (by omega) 2 (b c2).length _ rfl ⟨(hfb.drop hlc).drop hld,
                          fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                          fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h1 k.1),
                          fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                          hgrow_low (.inr rfl), hnext_keep (.inr rfl), .inr (.inr ?_)⟩
                        refine ⟨rfl, by rw [length_drop_ne _ _ hcne, length_drop_same]; omega, h2a,
                          by rw [length_drop_same, length_drop_ne _ _ hcne.symm]; omega, h2c,
                          by rw [length_drop_same, length_drop_ne _ _ hcne.symm]; omega, ?_, ?_, ?_⟩
                        · intro r hr1 hr2
                          by_cases hlt' : r < (b c1).length
                          · exact ⟨fun k => has_theirs.2 (.inl ((hn1 r hr1 hlt').1 k)),
                                   fun k => has_mine.2 (.inl ((hn1 r hr1 hlt').2 k))⟩
                          · have er : r = (b c1).length := by omega
                            subst er; exact ⟨fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩), fun k => by omega⟩
                        · intro r hr1 hr2
                          exact ⟨fun k => has_theirs.2 (.inl ((hn2 r hr1 hr2).1 k)),
                                 fun k => has_mine.2 (.inl ((hn2 r hr1 hr2).2 k))⟩
                        · intro r hr1 hr2
                          rw [length_drop_same, length_drop_ne _ _ hcne.symm] at hr2
                          have er : r = (b c2).length := by omega
                          subst er
                          exact ⟨fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_ne _ _ hcne.symm).symm⟩), fun k => by omega⟩
                  · subst c
                    -- Opponent played in `c2` (exact mirror of `c1`)!
                    have hbl1 : OppBlocked w h F G (b.drop p.other c2) p :=
                      mk_blocked_sw (b.drop p.other c2) 0 y (hfb.drop hlc) hb1_mine hb1_opp_o hb1_hold hb1_ab_o
                        (fun r hr1 _ h1 h2 => by
                          have h1' := (has_drop.1 h1).resolve_right fun k => hcne k.2.1
                          have h2' := (has_drop.1 h2).resolve_right fun k => hcne k.2.1
                          by_cases ho : (h - 1 - r) % 2 = 0
                          · exact not_has_both ((hn1 (r + 1) (by omega) (has_lt h2')).2 (by omega)) h2'
                          · exact not_has_both ((hn1 r hr1 (has_lt h1')).2 (by omega)) h1')
                        (fun r hr1 _ h1 h2 => by
                          rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
                          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                            · by_cases ho : (h - 1 - r) % 2 = 0
                              · exact not_has_both ((hn2 (r + 1) (by omega) (has_lt h2)).2 (by omega)) h2
                              · exact not_has_both ((hn2 r hr1 (has_lt h1)).2 (by omega)) h1
                            · exact not_has_both ((hn2 r hr1 (by omega)).2 (by omega)) h1
                          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                            · have := has_lt h2; omega
                            · omega)
                        (.inl fun r hr1 _ ho hh => by
                          have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1
                          exact not_has_both ((hn1 r hr1 (has_lt hh')).2 ho) hh')
                        (.inl fun r hr1 _ ho hh => by
                          rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                          · exact not_has_both ((hn2 r hr1 (has_lt hh)).2 ho) hh
                          · omega)
                        (fun r r' hr1 hlt _ ho _ hh => by
                          have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1
                          exact has_drop.2 (.inl ((hn1 (r + 1) (by omega) (by have := has_lt hh'; omega)).2 (by omega))))
                        (fun r r' hr1 hlt _ ho _ hh => by
                          have hr' : r' ≤ (b c2).length := by
                            rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                            · exact Nat.le_of_lt (has_lt hh)
                            · subst er; exact Nat.le_refl _
                          exact has_drop.2 (.inl ((hn2 (r + 1) (by omega) (by omega)).2 (by omega))))
                    by_cases hroom : (b c2).length + 1 < h
                    · have hld : (b.drop p.other c2).Legal w h c2 := ⟨hc2w, by rw [length_drop_same]; exact hroom⟩
                      refine ⟨hbl1, .inl ⟨c2, hFc2, hld, ?_⟩⟩
                      by_cases hwin : ((b.drop p.other c2).drop p c2).Four w h p
                      · exact .inl hwin
                      · right
                        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc2
                        have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc2
                        refine ih _ (by omega) 0 0 _ rfl ⟨(hfb.drop hlc).drop hld,
                          fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                          fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h2 k.1),
                          fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                          hgrow_low (.inr rfl), hnext_keep (.inr rfl), .inl ?_⟩
                        refine ⟨rfl, by rw [length_drop_ne _ _ hcne, length_drop_ne _ _ hcne]; omega,
                          by rw [length_drop_ne _ _ hcne, length_drop_ne _ _ hcne]; omega,
                          by rw [length_drop_ne _ _ hcne, length_drop_ne _ _ hcne]; omega,
                          by rw [length_drop_same, length_drop_same]; omega,
                          by rw [length_drop_same, length_drop_same]; omega,
                          by rw [length_drop_same, length_drop_same]; omega, ?_, ?_⟩
                        · intro r hr1 hr2
                          rw [length_drop_ne _ _ hcne, length_drop_ne _ _ hcne] at hr2
                          exact ⟨fun k => has_theirs.2 (.inl ((hn1 r hr1 hr2).1 k)),
                                 fun k => has_mine.2 (.inl ((hn1 r hr1 hr2).2 k))⟩
                        · intro r hr1 hr2
                          rw [length_drop_same, length_drop_same] at hr2
                          by_cases hlt' : r < (b c2).length
                          · exact ⟨fun k => has_theirs.2 (.inl ((hn2 r hr1 hlt').1 k)),
                                   fun k => has_mine.2 (.inl ((hn2 r hr1 hlt').2 k))⟩
                          · by_cases er : r = (b c2).length
                            · subst er; exact ⟨fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩), fun k => by omega⟩
                            · have er1 : r = (b c2).length + 1 := by omega
                              subst er1; exact ⟨fun k => by omega, fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)⟩
                    · -- Opponent filled `c2`! Switch into `c1` (`mode = 1`, `y = (b c1).length`)!
                      have hld : (b.drop p.other c2).Legal w h c1 := ⟨hc1w, by rw [length_drop_ne _ _ hcne]; exact h1b⟩
                      refine ⟨hbl1, .inl ⟨c1, hFc1, hld, ?_⟩⟩
                      by_cases hwin : ((b.drop p.other c2).drop p c1).Four w h p
                      · exact .inl hwin
                      · right
                        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc2
                        have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc1
                        refine ih _ (by omega) 1 (b c1).length _ rfl ⟨(hfb.drop hlc).drop hld,
                          fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                          fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h2 k.1),
                          fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                          hgrow_low (.inl rfl), hnext_keep (.inl rfl), .inr (.inl ?_)⟩
                        refine ⟨rfl, by rw [length_drop_ne _ _ hcne.symm, length_drop_same]; omega, h1a,
                          by rw [length_drop_same, length_drop_ne _ _ hcne]; omega, h1c,
                          by rw [length_drop_same, length_drop_ne _ _ hcne]; omega, ?_, ?_, ?_⟩
                        · intro r hr1 hr2
                          by_cases hlt' : r < (b c2).length
                          · exact ⟨fun k => has_theirs.2 (.inl ((hn2 r hr1 hlt').1 k)),
                                   fun k => has_mine.2 (.inl ((hn2 r hr1 hlt').2 k))⟩
                          · have er : r = (b c2).length := by omega
                            subst er; exact ⟨fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩), fun k => by omega⟩
                        · intro r hr1 hr2
                          exact ⟨fun k => has_theirs.2 (.inl ((hn1 r hr1 hr2).1 k)),
                                 fun k => has_mine.2 (.inl ((hn1 r hr1 hr2).2 k))⟩
                        · intro r hr1 hr2
                          rw [length_drop_same, length_drop_ne _ _ hcne] at hr2
                          have er : r = (b c1).length := by omega
                          subst er
                          exact ⟨fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_ne _ _ hcne).symm⟩), fun k => by omega⟩
                · -- `mode = 1`: `c2` is full, `c1` has even empties left, so `c = c1` and we answer on top in `c1`!
                  have ec : c = c1 := hc12.resolve_right fun e => by have := hlc.2; rw [e, h2f] at this; omega
                  subst c
                  have hroom : (b c1).length + 1 < h := by have := hlc.2; omega
                  have hbl1 : OppBlocked w h F G (b.drop p.other c1) p :=
                    mk_blocked_sw (b.drop p.other c1) 1 y (hfb.drop hlc) hb1_mine hb1_opp_o hb1_hold hb1_ab_o
                      (fun r hr1 _ h1 h2 => by
                        rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
                        · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                          · have hl1 := has_lt h1; have hl2 := has_lt h2
                            by_cases hlt : r + 1 < y
                            · by_cases ho : (h - 1 - r) % 2 = 0
                              · exact not_has_both ((hb1 (r + 1) (by omega) hlt).2 (by omega)) h2
                              · exact not_has_both ((hb1 r hr1 (by omega)).2 (by omega)) h1
                            · by_cases hle : y ≤ r
                              · by_cases ho : (h - 1 - r) % 2 = 0
                                · exact not_has_both ((ha1 r hle hl1).1 ho) h1
                                · exact not_has_both ((ha1 (r + 1) (by omega) hl2).1 (by omega)) h2
                              · have er : r + 1 = y := by omega
                                exact not_has_both (er.symm ▸ (ha1 y (Nat.le_refl y) hy2).1 hyo) h2
                          · exact not_has_both ((ha1 r (by omega) (by omega)).1 (by omega)) h1
                        · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                          · have := has_lt h2; omega
                          · omega)
                      (fun r hr1 _ h1 h2 => by
                        have h1' := (has_drop.1 h1).resolve_right fun k => hcne k.2.1.symm
                        have h2' := (has_drop.1 h2).resolve_right fun k => hcne k.2.1.symm
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn2 (r + 1) (by omega) (by have := has_lt h2'; omega)).2 (by omega)) h2'
                        · exact not_has_both ((hn2 r hr1 (by have := has_lt h1'; omega)).2 (by omega)) h1')
                      (.inr fun r hr1 hr2 ho => has_drop.2 (.inl ((hn2 r hr1 hr2).2 ho)))
                      (.inl fun r hr1 _ ho hh => by
                        have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1.symm
                        exact not_has_both ((hn2 r hr1 (by have := has_lt hh'; omega)).2 ho) hh')
                      (fun r r' hr1 hlt _ ho ho' hh => by
                        rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                        · have hlt_y : r' < y := by
                            apply Classical.byContradiction; intro hge
                            exact not_has_both ((ha1 r' (by omega) (has_lt hh)).1 ho') hh
                          exact has_drop.2 (.inl ((hb1 (r + 1) (by omega) (by omega)).2 (by omega)))
                        · omega)
                      (fun r r' hr1 hlt _ ho _ hh => by
                        have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1.symm
                        exact has_drop.2 (.inl ((hn2 (r + 1) (by omega) (by have := has_lt hh'; omega)).2 (by omega))))
                  have hld : (b.drop p.other c1).Legal w h c1 := ⟨hc1w, by rw [length_drop_same]; exact hroom⟩
                  refine ⟨hbl1, .inl ⟨c1, hFc1, hld, ?_⟩⟩
                  by_cases hwin : ((b.drop p.other c1).drop p c1).Four w h p
                  · exact .inl hwin
                  · right
                    have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc1
                    have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc1
                    refine ih _ (by omega) 1 y _ rfl ⟨(hfb.drop hlc).drop hld,
                      fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                      fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h1 k.1),
                      fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                      hgrow_low (.inl rfl), hnext_keep (.inl rfl), .inr (.inl ?_)⟩
                    refine ⟨rfl, by rw [length_drop_ne _ _ hcne.symm, length_drop_ne _ _ hcne.symm]; exact h2f,
                      hy1, by rw [length_drop_same, length_drop_same]; omega, hyo,
                      by rw [length_drop_same, length_drop_same]; omega,
                      fun r h1 h2 => ⟨fun k => has_theirs.2 (.inl ((hn2 r h1 h2).1 k)),
                                      fun k => has_mine.2 (.inl ((hn2 r h1 h2).2 k))⟩,
                      fun r h1 h2 => ⟨fun k => has_theirs.2 (.inl ((hb1 r h1 h2).1 k)),
                                      fun k => has_mine.2 (.inl ((hb1 r h1 h2).2 k))⟩,
                      fun r h1 h2 => by
                        rw [length_drop_same, length_drop_same] at h2
                        by_cases hlt' : r < (b c1).length
                        · exact ⟨fun k => has_mine.2 (.inl ((ha1 r h1 hlt').1 k)),
                                 fun k => has_theirs.2 (.inl ((ha1 r h1 hlt').2 k))⟩
                        · by_cases er : r = (b c1).length
                          · subst er; exact ⟨fun k => by omega, fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩)⟩
                          · have er1 : r = (b c1).length + 1 := by omega
                            subst er1; exact ⟨fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩), fun k => by omega⟩⟩
                · -- `mode = 2`: `c1` is full, `c2` has even empties left, so `c = c2` and we answer on top in `c2`!
                  have ec : c = c2 := hc12.resolve_left fun e => by have := hlc.2; rw [e, h1f] at this; omega
                  subst c
                  have hroom : (b c2).length + 1 < h := by have := hlc.2; omega
                  have hbl1 : OppBlocked w h F G (b.drop p.other c2) p :=
                    mk_blocked_sw (b.drop p.other c2) 2 y (hfb.drop hlc) hb1_mine hb1_opp_o hb1_hold hb1_ab_o
                      (fun r hr1 _ h1 h2 => by
                        have h1' := (has_drop.1 h1).resolve_right fun k => hcne k.2.1
                        have h2' := (has_drop.1 h2).resolve_right fun k => hcne k.2.1
                        by_cases ho : (h - 1 - r) % 2 = 0
                        · exact not_has_both ((hn1 (r + 1) (by omega) (by have := has_lt h2'; omega)).2 (by omega)) h2'
                        · exact not_has_both ((hn1 r hr1 (by have := has_lt h1'; omega)).2 (by omega)) h1')
                      (fun r hr1 _ h1 h2 => by
                        rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
                        · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                          · have hl1 := has_lt h1; have hl2 := has_lt h2
                            by_cases hlt : r + 1 < y
                            · by_cases ho : (h - 1 - r) % 2 = 0
                              · exact not_has_both ((hb2 (r + 1) (by omega) hlt).2 (by omega)) h2
                              · exact not_has_both ((hb2 r hr1 (by omega)).2 (by omega)) h1
                            · by_cases hle : y ≤ r
                              · by_cases ho : (h - 1 - r) % 2 = 0
                                · exact not_has_both ((ha2 r hle hl1).1 ho) h1
                                · exact not_has_both ((ha2 (r + 1) (by omega) hl2).1 (by omega)) h2
                              · have er : r + 1 = y := by omega
                                exact not_has_both (er.symm ▸ (ha2 y (Nat.le_refl y) hy2).1 hyo) h2
                          · exact not_has_both ((ha2 r (by omega) (by omega)).1 (by omega)) h1
                        · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
                          · have := has_lt h2; omega
                          · omega)
                      (.inl fun r hr1 _ ho hh => by
                        have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1
                        exact not_has_both ((hn1 r hr1 (by have := has_lt hh'; omega)).2 ho) hh')
                      (.inr fun r hr1 hr2 ho => has_drop.2 (.inl ((hn1 r hr1 hr2).2 ho)))
                      (fun r r' hr1 hlt _ ho _ hh => by
                        have hh' := (has_drop.1 hh).resolve_right fun k => hcne k.2.1
                        exact has_drop.2 (.inl ((hn1 (r + 1) (by omega) (by have := has_lt hh'; omega)).2 (by omega))))
                      (fun r r' hr1 hlt _ ho ho' hh => by
                        rcases has_drop.1 hh with hh | ⟨_, _, er⟩
                        · have hlt_y : r' < y := by
                            apply Classical.byContradiction; intro hge
                            exact not_has_both ((ha2 r' (by omega) (has_lt hh)).1 ho') hh
                          exact has_drop.2 (.inl ((hb2 (r + 1) (by omega) (by omega)).2 (by omega)))
                        · omega)
                  have hld : (b.drop p.other c2).Legal w h c2 := ⟨hc2w, by rw [length_drop_same]; exact hroom⟩
                  refine ⟨hbl1, .inl ⟨c2, hFc2, hld, ?_⟩⟩
                  by_cases hwin : ((b.drop p.other c2).drop p c2).Four w h p
                  · exact .inl hwin
                  · right
                    have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc2
                    have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc2
                    refine ih _ (by omega) 2 y _ rfl ⟨(hfb.drop hlc).drop hld,
                      fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
                      fun x r hxw hFx h1 h2 hh => hopp_o x r hxw hFx h1 h2 ((has_theirs.1 hh).resolve_right fun k => h2 k.1),
                      fun x r hr hx hh => hold x r hr hx ((has_theirs.1 hh).resolve_right fun ⟨ex, er⟩ => by subst x; omega),
                      hgrow_low (.inr rfl), hnext_keep (.inr rfl), .inr (.inr ?_)⟩
                    refine ⟨rfl, by rw [length_drop_ne _ _ hcne, length_drop_ne _ _ hcne]; exact h1f,
                      hy1, by rw [length_drop_same, length_drop_same]; omega, hyo,
                      by rw [length_drop_same, length_drop_same]; omega,
                      fun r h1 h2 => ⟨fun k => has_theirs.2 (.inl ((hn1 r h1 h2).1 k)),
                                      fun k => has_mine.2 (.inl ((hn1 r h1 h2).2 k))⟩,
                      fun r h1 h2 => ⟨fun k => has_theirs.2 (.inl ((hb2 r h1 h2).1 k)),
                                      fun k => has_mine.2 (.inl ((hb2 r h1 h2).2 k))⟩,
                      fun r h1 h2 => by
                        rw [length_drop_same, length_drop_same] at h2
                        by_cases hlt' : r < (b c2).length
                        · exact ⟨fun k => has_mine.2 (.inl ((ha2 r h1 hlt').1 k)),
                                 fun k => has_theirs.2 (.inl ((ha2 r h1 hlt').2 k))⟩
                        · by_cases er : r = (b c2).length
                          · subst er; exact ⟨fun k => by omega, fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩)⟩
                          · have er1 : r = (b c2).length + 1 := by omega
                            subst er1; exact ⟨fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩), fun k => by omega⟩⟩
        exact loop _ 0 0 s rfl ⟨hgm.fits, hgm.mine,
          (fun c r hcw hFc _ _ hh => by
            have hrh := (hgm.fits.has hh).2
            rw [Nat.testBit_or, Nat.testBit_and, hgm.opp c r hcw hFc hh,
              (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl),
          (fun c r _ hx hh => hgm.opp c r (by rcases hx with rfl | rfl <;> assumption)
            (by rcases hx with rfl | rfl <;> assumption) hh),
          (fun c r hr hi => .inr (hspec.in_F c r hr hi).2.2.2),
          (fun c hcw hFc h1 h2 hlt => hspec.start_mem c (s c).length (Nat.le_of_lt hlt) <|
            (hstart_iff c (s c).length (Nat.le_of_lt hlt)).2 ⟨hcw, hFc, h1, h2, rfl, hlt⟩),
          .inl ⟨rfl, Nat.le_refl _, hlt1, hodd1, Nat.le_refl _, hlt2, hodd2,
            (fun _ h1 h2 => by omega), (fun _ h1 h2 => by omega)⟩⟩

theorem checkSwitch_sound {c1 c2 : Nat} {g : Goal} (hc : checkSwitch c1 c2 g = true) : Valid g := by
  unfold checkSwitch at hc
  rw [both_iff] at hc
  exact checkSwitchInF_sound hc.2

/-! ## Soundness of `checkStaticThreat` (`.tooLate`, `.safePairs`, `.steady`) -/

/-- Decoded active list of disjoint landing pairs from `withPairsInF`. -/
def decodePairs (n q : Nat) : List (Nat × Nat) :=
  match n with
  | 0 => []
  | n + 1 => if q = 0 then [] else (q % 32, (q / 32) % 32) :: decodePairs n (q / 1024)

theorem withPairsInF_sound {w h next0 F : Nat} {k : Nat → Bool} :
    ∀ (n q cells : Nat),
      withPairsInF w h next0 F n q cells k = true →
      (∃ cells', k cells' = true) ∧
      (∀ c1 c2, (c1, c2) ∈ decodePairs n q →
        c1 < w ∧ c2 < w ∧ F.testBit c1 = true ∧ F.testBit c2 = true ∧
        landing h next0 c1 ≠ 0 ∧ landing h next0 c2 ≠ 0 ∧
        landing h next0 c1 &&& cells = 0 ∧ landing h next0 c2 &&& cells = 0 ∧
        landing h next0 c1 &&& landing h next0 c2 = 0) ∧
      (∀ (l1 : List (Nat × Nat)) (a b : Nat) (l2 : List (Nat × Nat)),
        decodePairs n q = l1 ++ (a, b) :: l2 →
        ∀ c d, (c, d) ∈ l2 →
          landing h next0 c &&& (landing h next0 a ||| landing h next0 b) = 0 ∧
          landing h next0 d &&& (landing h next0 a ||| landing h next0 b) = 0) := by
  intro n
  induction n with
  | zero =>
    intro q cells hw
    exact ⟨⟨cells, hw⟩, fun _ _ hm => by simp [decodePairs] at hm,
      fun l1 a b l2 heq => by simp [decodePairs] at heq⟩
  | succ n ih =>
    intro q cells hw
    change pick (Nat.beq q 0) (k cells) _ = true at hw
    rw [pick_iff] at hw
    rcases hw with ⟨hq0, hk⟩ | ⟨hqne, hrest⟩
    · have h0 := beq_iff.1 hq0; subst h0
      exact ⟨⟨cells, hk⟩, fun _ _ hm => by simp [decodePairs] at hm,
        fun l1 a b l2 heq => by simp [decodePairs] at heq⟩
    · have hqne' : q ≠ 0 := fun e => by subst e; simp at hqne
      simp only [both_iff, beq_iff, some?_iff, land_eq, lor_eq, Nat.blt_eq] at hrest
      obtain ⟨hca, hcb, hFca, hFcb, ha_ne, hb_ne, hdisj_a, hdisj_b, hmore⟩ := hrest
      change (cells &&& landing h next0 (q % 32)) = 0 at hdisj_a
      change ((cells ||| landing h next0 (q % 32)) &&& landing h next0 (q / 32 % 32)) = 0 at hdisj_b
      have hab_disj : landing h next0 (q % 32) &&& landing h next0 (q / 32 % 32) = 0 := by
        apply Nat.eq_of_testBit_eq; intro i
        apply Classical.byContradiction; intro hne
        have h1 : (landing h next0 (q % 32) &&& landing h next0 (q / 32 % 32)).testBit i = true := by
          cases ht : (landing h next0 (q % 32) &&& landing h next0 (q / 32 % 32)).testBit i <;> simp_all
        rw [Nat.testBit_and, Bool.and_eq_true] at h1
        have h2 : ((cells ||| landing h next0 (q % 32)) &&& landing h next0 (q / 32 % 32)).testBit i = true := by
          rw [Nat.testBit_and, Nat.testBit_or, h1.1, h1.2]; simp
        rw [hdisj_b] at h2; simp at h2
      have hb_cells : landing h next0 (q / 32 % 32) &&& cells = 0 := by
        apply Nat.eq_of_testBit_eq; intro i
        apply Classical.byContradiction; intro hne
        have h1 : (landing h next0 (q / 32 % 32) &&& cells).testBit i = true := by
          cases ht : (landing h next0 (q / 32 % 32) &&& cells).testBit i <;> simp_all
        rw [Nat.testBit_and, Bool.and_eq_true] at h1
        have h2 : ((cells ||| landing h next0 (q % 32)) &&& landing h next0 (q / 32 % 32)).testBit i = true := by
          rw [Nat.testBit_and, Nat.testBit_or, h1.1, h1.2]; simp
        rw [hdisj_b] at h2; simp at h2
      obtain ⟨hk_ex, hmem, hpair_disj⟩ := ih (q / 1024) ((cells ||| landing h next0 (q % 32)) ||| landing h next0 (q / 32 % 32)) hmore
      have hsub_disj : ∀ x, x &&& ((cells ||| landing h next0 (q % 32)) ||| landing h next0 (q / 32 % 32)) = 0 →
          x &&& cells = 0 ∧ x &&& (landing h next0 (q % 32) ||| landing h next0 (q / 32 % 32)) = 0 := by
        intro x hx
        constructor <;> (apply Nat.eq_of_testBit_eq; intro i; apply Classical.byContradiction; intro hne)
        · have h1 : (x &&& cells).testBit i = true := by cases ht : (x &&& cells).testBit i <;> simp_all
          rw [Nat.testBit_and, Bool.and_eq_true] at h1
          have h2 : (x &&& ((cells ||| landing h next0 (q % 32)) ||| landing h next0 (q / 32 % 32))).testBit i = true := by
            rw [Nat.testBit_and, Nat.testBit_or, Nat.testBit_or, h1.1, h1.2]; simp
          rw [hx] at h2; simp at h2
        · have h1 : (x &&& (landing h next0 (q % 32) ||| landing h next0 (q / 32 % 32))).testBit i = true := by
            cases ht : (x &&& (landing h next0 (q % 32) ||| landing h next0 (q / 32 % 32))).testBit i <;> simp_all
          rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_or, Bool.or_eq_true] at h1
          have h2 : (x &&& ((cells ||| landing h next0 (q % 32)) ||| landing h next0 (q / 32 % 32))).testBit i = true := by
            rw [Nat.testBit_and, Nat.testBit_or, Nat.testBit_or, h1.1]
            rcases h1.2 with h | h <;> simp [h]
          rw [hx] at h2; simp at h2
      refine ⟨hk_ex, ?_, ?_⟩
      · intro c1 c2 hm
        simp only [decodePairs, hqne', ite_false, List.mem_cons, Prod.mk.injEq] at hm
        rcases hm with ⟨rfl, rfl⟩ | hm
        · exact ⟨hca, hcb, hFca, hFcb, ha_ne, hb_ne, by rw [Nat.and_comm]; exact hdisj_a, hb_cells, hab_disj⟩
        · obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := hmem c1 c2 hm
          exact ⟨h1, h2, h3, h4, h5, h6, (hsub_disj _ h7).1, (hsub_disj _ h8).1, h9⟩
      · intro l1 a b l2 heq c d hcd
        simp only [decodePairs, hqne', ite_false] at heq
        cases l1 with
        | nil =>
          simp only [List.nil_append, List.cons.injEq, Prod.mk.injEq] at heq
          obtain ⟨⟨rfl, rfl⟩, rfl⟩ := heq
          obtain ⟨_, _, _, _, _, _, h7, h8, _⟩ := hmem c d hcd
          exact ⟨(hsub_disj _ h7).2, (hsub_disj _ h8).2⟩
        | cons x xs =>
          simp only [List.cons_append, List.cons.injEq] at heq
          exact hpair_disj xs a b l2 heq.2 c d hcd

theorem blockedByPairs_sound {h next0 d : Nat} :
    ∀ (n q s : Nat), blockedByPairs h next0 d n q s = true →
      ∀ i, s.testBit i = true →
        ∃ c1 c2, (c1, c2) ∈ decodePairs n q ∧
          (linesAt d (landing h next0 c1)).testBit i = true ∧
          (linesAt d (landing h next0 c2)).testBit i = true := by
  intro n
  induction n with
  | zero =>
    intro q s hb i hi
    have h0 := beq_iff.1 hb; subst h0; simp at hi
  | succ n ih =>
    intro q s hb i hi
    change pick (Nat.beq s 0) true (pick (Nat.beq q 0) false _) = true at hb
    rw [pick_iff] at hb
    rcases hb with ⟨hs0, _⟩ | ⟨_, hb⟩
    · have h0 := beq_iff.1 hs0; subst h0; simp at hi
    · rw [pick_iff] at hb
      rcases hb with ⟨_, hfalse⟩ | ⟨hqne, hmore⟩
      · simp at hfalse
      · have hqne' : q ≠ 0 := fun e => by subst e; simp at hqne
        simp only [xor_eq, land_eq] at hmore
        by_cases hhit : (linesAt d (landing h next0 (q % 32)) &&& linesAt d (landing h next0 (q / 32 % 32))).testBit i = true
        · rw [Nat.testBit_and, Bool.and_eq_true] at hhit
          refine ⟨q % 32, q / 32 % 32, ?_, hhit.1, hhit.2⟩
          simp [decodePairs, hqne']
        · have hi' : (s ^^^ (s &&& (linesAt d (landing h next0 (q % 32)) &&& linesAt d (landing h next0 (q / 32 % 32))))).testBit i = true := by
            rw [testBit_diff]; exact ⟨hi, hhit⟩
          obtain ⟨c1, c2, hmem, h1, h2⟩ := ih (q / 1024) _ hmore i hi'
          exact ⟨c1, c2, by simp [decodePairs, hqne', hmem], h1, h2⟩

/-- Removing pair `(ca, cb)` from a list of pairwise disjoint column pairs. -/
def dropPair (c : Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => []
  | (a, b) :: rest => if c == a || c == b then rest else (a, b) :: dropPair c rest

theorem checkStaticThreat_sound {tag : StaticTag} {g : Goal}
    (hc : checkStaticThreat tag g = true) : Valid g := by
  cases tag with
  | tooLate =>
    exact checkOnTopCore_sound hc
  | safePairs pairs =>
    cases htempo : g.tempo with
    | swap => simp [checkStaticThreat, htempo] at hc
    | linear tin tout =>
      cases tin with
      | true => simp [checkStaticThreat, htempo] at hc
      | false =>
        cases hkap : g.kappa with
        | mu => simp [checkStaticThreat, htempo, hkap] at hc
        | nu =>
          intro p s hgm
          simp only [checkStaticThreat, htempo, hkap] at hc
          rw [both_iff] at hc
          obtain ⟨heven_check, hwp⟩ := hc
          obtain ⟨⟨_, hdir⟩, hmem, hdisj⟩ := withPairsInF_sound (g.w + 1) pairs 0 hwp
          simp only [both_iff, beq_iff, lor_eq, land_eq, xor_eq, Nat.add_eq] at hdir
          obtain ⟨hv, hh, hu, hd⟩ := hdir
          -- Helper: distinctness of columns in `decodePairs (g.w + 1) pairs`
          have hpair_cols : ∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
              c1 < g.w ∧ c2 < g.w ∧ g.footprint.testBit c1 = true ∧ g.footprint.testBit c2 = true ∧
              c1 ≠ c2 ∧ (s c1).length < g.h ∧ (s c2).length < g.h ∧
              landing g.h g.next0 c1 = 2 ^ bit g.h c1 (s c1).length ∧
              landing g.h g.next0 c2 = 2 ^ bit g.h c2 (s c2).length := by
            intro c1 c2 hm
            obtain ⟨h1, h2, h3, h4, h5, h6, _, _, h9⟩ := hmem c1 c2 hm
            obtain ⟨hlt1, hb1⟩ := landing_spec hgm h1 h3 h5
            obtain ⟨hlt2, hb2⟩ := landing_spec hgm h2 h4 h6
            have hne : c1 ≠ c2 := by
              rintro rfl
              have : (landing g.h g.next0 c1 &&& landing g.h g.next0 c1).testBit (bit g.h c1 (s c1).length) = true := by
                rw [hb1, Nat.testBit_and, Nat.testBit_two_pow]; simp
              rw [h9] at this; simp at this
            exact ⟨h1, h2, h3, h4, hne, hlt1, hlt2, hb1, hb2⟩
          -- All columns appearing across distinct pairs are pairwise distinct:
          have hpair_nodup : ∀ l1 a b l2, decodePairs (g.w + 1) pairs = l1 ++ (a, b) :: l2 →
              ∀ c d, (c, d) ∈ l2 → c ≠ a ∧ c ≠ b ∧ d ≠ a ∧ d ≠ b := by
            intro l1 a b l2 heq c d hcd
            have hm_ab : (a, b) ∈ decodePairs (g.w + 1) pairs := by rw [heq]; simp
            have hm_cd : (c, d) ∈ decodePairs (g.w + 1) pairs := by rw [heq]; simp [hcd]
            obtain ⟨_, _, _, _, _, _, _, hba, hbb⟩ := hpair_cols a b hm_ab
            obtain ⟨_, _, _, _, _, _, _, hbc, hbd⟩ := hpair_cols c d hm_cd
            obtain ⟨hc_disj, hd_disj⟩ := hdisj l1 a b l2 heq c d hcd
            have kill_eq : ∀ {x y : Nat}, landing g.h g.next0 x = 2 ^ bit g.h x (s x).length →
                landing g.h g.next0 y = 2 ^ bit g.h y (s y).length →
                (landing g.h g.next0 x &&& (landing g.h g.next0 a ||| landing g.h g.next0 b) = 0) →
                (y = a ∨ y = b) → x ≠ y := by
              intro x y hbx hby h0 hy e; subst e
              have : (landing g.h g.next0 x &&& (landing g.h g.next0 a ||| landing g.h g.next0 b)).testBit (bit g.h x (s x).length) = true := by
                rw [Nat.testBit_and, Nat.testBit_or, hbx, Nat.testBit_two_pow, decide_eq_true rfl]
                rcases hy with rfl | rfl
                · rw [hba]; simp
                · rw [hbb]; simp
              rw [h0] at this; simp at this
            exact ⟨kill_eq hbc hba hc_disj (.inl rfl), kill_eq hbc hbb hc_disj (.inr rfl),
                   kill_eq hbd hba hd_disj (.inl rfl), kill_eq hbd hbb hd_disj (.inr rfl)⟩
          -- Safety from "no pair in `decodePairs` has BOTH landing cells owned by opponent"!
          have mk_blocked : ∀ (b : Board), Fits g.w g.h b →
              (∀ c r, r ≤ g.h → g.mine0.testBit (bit g.h c r) = true → b.Has p c r) →
              (∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
                ¬(b.Has p.other c1 (s c1).length ∧ b.Has p.other c2 (s c2).length)) →
              OppBlocked g.w g.h g.footprint g.threats b p := by
            intro b hfb hmb hno_pair
            let cells := colCells g.h g.footprint g.w
            let theirs := (rows g.h g.h g.w ^^^ cells) ||| (cells ^^^ (cells &&& g.mine0))
            refine oppBlocked_of_theirs (theirs := theirs)
              (fun c r hcw hrh hFf => by
                rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
              (fun c r hcw hFc hh => by
                have hrh := (hfb.has hh).2
                rw [Nat.testBit_or, Bool.or_eq_true]; right
                rw [testBit_diff]
                exact ⟨(testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩,
                  fun hm => not_has_both (hmb c r (by omega) hm) hh⟩)
              fun d i hG hli hlt hFhas => ?_
            exfalso
            have kill_pair : ∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
                (linesAt d (landing g.h g.next0 c1)).testBit i = true →
                (linesAt d (landing g.h g.next0 c2)).testBit i = true → False := by
              intro c1 c2 hm h1 h2
              obtain ⟨hc1w, hc2w, hFc1, hFc2, _, hlt1, hlt2, hb1, hb2⟩ := hpair_cols c1 c2 hm
              have get_one : ∀ c, c < g.w → g.footprint.testBit c = true → (s c).length < g.h →
                  (linesAt d (2 ^ bit g.h c (s c).length)).testBit i = true → b.Has p.other c (s c).length := by
                intro c hcw hFc hlt hl
                rw [testBit_linesAt] at hl
                rcases hl with e | e | e | e <;> rw [Nat.testBit_two_pow, decide_eq_true_eq] at e
                · exact hFhas 0 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
                · exact hFhas 1 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
                · exact hFhas 2 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
                · exact hFhas 3 (by omega) c (s c).length (Nat.le_of_lt hlt) (by omega) hcw hFc
              exact hno_pair c1 c2 hm ⟨get_one c1 hc1w hFc1 hlt1 (hb1 ▸ h1), get_one c2 hc2w hFc2 hlt2 (hb2 ▸ h2)⟩
            rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
            · subst ed
              have : (linesIn 1 theirs &&& g.threats.v).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
              rw [hv] at this; simp at this
            · subst ed
              have hbi : (linesIn (g.h + 1) theirs &&& g.threats.h).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
              obtain ⟨c1, c2, hm, h1, h2⟩ := blockedByPairs_sound (g.w + 1) pairs _ hh i hbi
              exact kill_pair c1 c2 hm h1 h2
            · subst ed
              have hbi : (linesIn (g.h + 2) theirs &&& g.threats.u).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
              obtain ⟨c1, c2, hm, h1, h2⟩ := blockedByPairs_sound (g.w + 1) pairs _ hu i hbi
              exact kill_pair c1 c2 hm h1 h2
            · rw [ed] at hli hlt hFhas kill_pair
              have hbi : (linesIn g.h theirs &&& g.threats.d).testBit i = true := by rw [Nat.testBit_and, hlt, hi]; rfl
              obtain ⟨c1, c2, hm, h1, h2⟩ := blockedByPairs_sound (g.w + 1) pairs _ hd i hbi
              exact kill_pair c1 c2 hm h1 h2
          -- Main induction on `emptiesIn g.h g.footprint b g.w`, tracking active pairs `act`!
          let fullF : Prop := ∀ x, x < g.w → g.footprint.testBit x = true
          have loop : ∀ (n : Nat) (act : List (Nat × Nat)) (b : Board),
              emptiesIn g.h g.footprint b g.w = n →
              Fits g.w g.h b →
              (∀ c r, r ≤ g.h → g.mine0.testBit (bit g.h c r) = true → b.Has p c r) →
              (tout = false → ¬fullF → n % 2 = 0) →
              (∀ c1 c2, (c1, c2) ∈ act →
                c1 < g.w ∧ c2 < g.w ∧ g.footprint.testBit c1 = true ∧ g.footprint.testBit c2 = true ∧
                c1 ≠ c2 ∧ (b c1).length = (s c1).length ∧ (b c2).length = (s c2).length ∧
                (s c1).length < g.h ∧ (s c2).length < g.h) →
              (∀ l1 a b' l2, act = l1 ++ (a, b') :: l2 → ∀ c d, (c, d) ∈ l2 → c ≠ a ∧ c ≠ b' ∧ d ≠ a ∧ d ≠ b') →
              (∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
                (c1, c2) ∈ act ∨ b.Has p c1 (s c1).length ∨ b.Has p c2 (s c2).length) →
              RegionHolds g.w g.h p g.footprint g.threats (.linear false tout) .nu b := by
            intro n
            induction n using Nat.strongRecOn with
            | ind n ih =>
              intro act b hn hfb hmb heven hact hnd hcov
              have hno_pair : ∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
                  ¬(b.Has p.other c1 (s c1).length ∧ b.Has p.other c2 (s c2).length) := by
                intro c1 c2 hm ⟨h1, h2⟩
                rcases hcov c1 c2 hm with hma | hp1 | hp2
                · have ⟨_, _, _, _, _, e1, _⟩ := hact c1 c2 hma
                  have := has_lt h1; omega
                · exact not_has_both hp1 h1
                · exact not_has_both hp2 h2
              refine RegionHolds.mkFull hfb (mk_blocked b hfb hmb hno_pair) (fun h => by cases h)
                (fun h => by simp [TempoKind.canHandoff] at h) ?_
              intro _ c hFc hlc
              have hb1_mine : ∀ x r, r ≤ g.h → g.mine0.testBit (bit g.h x r) = true → (b.drop p.other c).Has p x r :=
                fun x r hr hi => has_drop.2 (.inl (hmb x r hr hi))
              have hb1_no_pair : ∀ c1 c2, (c1, c2) ∈ decodePairs (g.w + 1) pairs →
                  ¬((b.drop p.other c).Has p.other c1 (s c1).length ∧ (b.drop p.other c).Has p.other c2 (s c2).length) := by
                intro c1 c2 hm ⟨h1, h2⟩
                rcases hcov c1 c2 hm with hma | hp1 | hp2
                · obtain ⟨_, _, _, _, hne, e1, e2, _, _⟩ := hact c1 c2 hma
                  rcases has_drop.1 h1 with h1 | ⟨_, rfl, _⟩
                  · have := has_lt h1; omega
                  · rcases has_drop.1 h2 with h2 | ⟨_, ec, _⟩
                    · have := has_lt h2; omega
                    · exact hne ec.symm
                · exact not_has_both (has_drop.2 (.inl hp1)) h1
                · exact not_has_both (has_drop.2 (.inl hp2)) h2
              have hbl1 := mk_blocked (b.drop p.other c) (hfb.drop hlc) hb1_mine hb1_no_pair
              refine ⟨hbl1, ?_⟩
              -- Check if `c` is in an active pair `(a, b') ∈ act`!
              have find_pair : (∃ a b', (a, b') ∈ act ∧ (c = a ∨ c = b')) ∨
                  (∀ a b', (a, b') ∈ act → c ≠ a ∧ c ≠ b') := by
                by_cases ex : ∃ a b', (a, b') ∈ act ∧ (c = a ∨ c = b')
                · exact .inl ex
                · right; intro a b' hm; exact ⟨fun e => ex ⟨a, b', hm, .inl e⟩, fun e => ex ⟨a, b', hm, .inr e⟩⟩
              -- Helper for removing an element from `act` while preserving `hnd`!
              have filter_nd : ∀ (xs : List (Nat × Nat)) (q : Nat × Nat → Bool),
                  (∀ l1 a b' l2, xs = l1 ++ (a, b') :: l2 → ∀ x y, (x, y) ∈ l2 → x ≠ a ∧ x ≠ b' ∧ y ≠ a ∧ y ≠ b') →
                  ∀ l1 a b' l2, xs.filter q = l1 ++ (a, b') :: l2 → ∀ x y, (x, y) ∈ l2 → x ≠ a ∧ x ≠ b' ∧ y ≠ a ∧ y ≠ b' := by
                intro xs q
                induction xs with
                | nil => intro _ l1 a b' l2 heq; simp at heq
                | cons hd tl iht =>
                  intro hnd_xs l1 a b' l2 heq x y hxy
                  have hnd_tl : ∀ l1' a' b'' l2', tl = l1' ++ (a', b'') :: l2' →
                      ∀ x' y', (x', y') ∈ l2' → x' ≠ a' ∧ x' ≠ b'' ∧ y' ≠ a' ∧ y' ≠ b'' :=
                    fun l1' a' b'' l2' e => hnd_xs (hd :: l1') a' b'' l2' (by simpa using e)
                  simp only [List.filter_cons] at heq
                  cases hq : q hd with
                  | false => exact iht hnd_tl l1 a b' l2 (by simpa [hq] using heq) x y hxy
                  | true =>
                    simp only [hq, ite_true] at heq
                    cases l1 with
                    | nil =>
                      simp only [List.nil_append, List.cons.injEq] at heq
                      obtain ⟨rfl, rfl⟩ := heq
                      have hmem_tl : (x, y) ∈ tl := (List.mem_filter.1 hxy).1
                      exact hnd_xs [] a b' tl rfl x y hmem_tl
                    | cons z zs =>
                      simp only [List.cons_append, List.cons.injEq] at heq
                      exact iht hnd_tl zs a b' l2 heq.2 x y hxy
              rcases find_pair with ⟨a, b', hm_ab, hc_ab⟩ | hno_c
              · -- `c` hit an active pair `(a, b')`: reply in its partner `d` and retire `(a, b')`!
                obtain ⟨haw, hbw, hFa, hFb, hab_ne, ea, eb, hlta, hltb⟩ := hact a b' hm_ab
                let d := if c = a then b' else a
                have hd_ne : d ≠ c := by
                  rcases hc_ab with ec | ec
                  · subst c; simp [d, hab_ne.symm]
                  · subst c; simp [d, hab_ne.symm, hab_ne]
                have hFd : g.footprint.testBit d = true := by
                  rcases hc_ab with ec | ec
                  · subst c; simp [d, hFb]
                  · subst c; simp [d, hab_ne.symm, hFa]
                have hld : (b.drop p.other c).Legal g.w g.h d := by
                  rcases hc_ab with ec | ec
                  · subst c; simp only [d, ite_true]
                    exact ⟨hbw, by rw [length_drop_ne _ _ hab_ne.symm]; omega⟩
                  · subst c; simp only [d, hab_ne.symm, ite_false]
                    exact ⟨haw, by rw [length_drop_ne _ _ hab_ne]; omega⟩
                left; refine ⟨d, hFd, hld, ?_⟩
                by_cases hwin : ((b.drop p.other c).drop p d).Four g.w g.h p
                · exact .inl hwin
                · right
                  have e1 := emptiesIn_drop_mem (F := g.footprint) (p := p.other) hlc hFc
                  have e2 := emptiesIn_drop_mem (F := g.footprint) (p := p) hld hFd
                  let act' := act.filter fun pr => !(pr.1 == a && pr.2 == b')
                  have hne_other : ∀ x y, (x, y) ∈ act' → x ≠ c ∧ x ≠ d ∧ y ≠ c ∧ y ≠ d := by
                    intro x y hm'
                    obtain ⟨hm_xy, hneq⟩ := List.mem_filter.1 hm'
                    obtain ⟨l1, l2, heq⟩ := List.append_of_mem hm_ab
                    have hmem_l : (x, y) ∈ l1 ∨ (x, y) ∈ l2 := by
                      have : (x, y) ∈ l1 ++ (a, b') :: l2 := heq ▸ hm_xy
                      simp only [List.mem_append, List.mem_cons] at this
                      rcases this with h | ⟨rfl, rfl⟩ | h
                      · exact .inl h
                      · simp at hneq
                      · exact .inr h
                    have hdisj4 : x ≠ a ∧ x ≠ b' ∧ y ≠ a ∧ y ≠ b' := by
                      rcases hmem_l with h1 | h2
                      · obtain ⟨l1a, l1b, e1'⟩ := List.append_of_mem h1
                        have heq' : act = l1a ++ (x, y) :: (l1b ++ (a, b') :: l2) := by
                          rw [heq, e1']; simp [List.append_assoc]
                        have ⟨k1, k2, k3, k4⟩ := hnd l1a x y (l1b ++ (a, b') :: l2) heq' a b' (by simp)
                        exact ⟨k1.symm, k3.symm, k2.symm, k4.symm⟩
                      · exact hnd l1 a b' l2 heq x y h2
                    rcases hc_ab with ec | ec
                    · subst c; simp only [d, ite_true]
                      exact ⟨hdisj4.1, hdisj4.2.1, hdisj4.2.2.1, hdisj4.2.2.2⟩
                    · subst c; simp only [d, hab_ne.symm, ite_false]
                      exact ⟨hdisj4.2.1, hdisj4.1, hdisj4.2.2.2, hdisj4.2.2.1⟩
                  refine ih _ (by omega) act' _ rfl ((hfb.drop hlc).drop hld)
                    (fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)))
                    (fun htf hnf => by have := heven htf hnf; omega)
                    (fun x y hm' => by
                      have ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := hact x y (List.mem_filter.1 hm').1
                      have ⟨k1, k2, k3, k4⟩ := hne_other x y hm'
                      exact ⟨h1, h2, h3, h4, h5,
                        by rw [length_drop_ne _ _ k2, length_drop_ne _ _ k1]; exact h6,
                        by rw [length_drop_ne _ _ k4, length_drop_ne _ _ k3]; exact h7, h8, h9⟩)
                    (filter_nd act _ hnd)
                    (fun c1 c2 hm => by
                      rcases hcov c1 c2 hm with hma | hp1 | hp2
                      · by_cases eqp : c1 = a ∧ c2 = b'
                        · obtain ⟨ec1, ec2⟩ := eqp
                          subst c1; subst c2
                          rcases hc_ab with ec | ec
                          · subst c; right; right
                            have hlen : ((b.drop p.other a) b').length = (s b').length := by
                              rw [length_drop_ne _ _ hab_ne.symm]; exact eb
                            simp only [d, ite_true]
                            rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                          · subst c; right; left
                            have hlen : ((b.drop p.other b') a).length = (s a).length := by
                              rw [length_drop_ne _ _ hab_ne]; exact ea
                            simp only [d, hab_ne.symm, ite_false]
                            rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                        · left; apply List.mem_filter.2; refine ⟨hma, ?_⟩
                          by_cases h1 : c1 = a
                          · have h2 : c2 ≠ b' := fun e => eqp ⟨h1, e⟩
                            have hf : (c2 == b') = false := beq_false_of_ne h2
                            simp [hf]
                          · have hf : (c1 == a) = false := beq_false_of_ne h1
                            simp [hf]
                      · exact .inr (.inl (has_mine.2 (.inl hp1)))
                      · exact .inr (.inr (has_mine.2 (.inl hp2))))
              · -- `c` is NOT in any active pair!
                have e1 := emptiesIn_drop_mem (F := g.footprint) (p := p.other) hlc hFc
                by_cases hrem : emptiesIn g.h g.footprint (b.drop p.other c) g.w = 0
                · -- Footprint `F` is now completely full!
                  cases tout with
                  | false =>
                    by_cases hf : fullF
                    · right; right; exact ⟨hf, hrem, rfl⟩
                    · have := heven rfl hf; omega
                  | true =>
                    right; left
                    refine ⟨rfl, RegionHolds.mk (hfb.drop hlc) hbl1 (fun h => by cases h)
                      (fun h => by simp [TempoKind.canHandoff, TempoKind.afterSpill] at h) ?_⟩
                    intro _ x hFx hlx
                    have := emptiesIn_pos_of_legal hFx hlx; omega
                · -- At least 1 empty cell remains in `F`! Pick any legal `d ∈ F`!
                  have hpos : 0 < emptiesDiff g.h g.footprint 0 (b.drop p.other c) g.w := by
                    rw [emptiesDiff_zero]; omega
                  obtain ⟨d, hdw, hFd, _, hdh⟩ := emptiesDiff_pos hpos
                  have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, hdh⟩
                  left; refine ⟨d, hFd, hld, ?_⟩
                  by_cases hwin : ((b.drop p.other c).drop p d).Four g.w g.h p
                  · exact .inl hwin
                  · right
                    have e2 := emptiesIn_drop_mem (F := g.footprint) (p := p) hld hFd
                    -- Retire any active pair containing `d` (which `p` just occupied, blocking it permanently!)
                    let act' := act.filter fun pr => !(pr.1 == d || pr.2 == d)
                    refine ih _ (by omega) act' _ rfl ((hfb.drop hlc).drop hld)
                      (fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)))
                      (fun htf hnf => by have := heven htf hnf; omega)
                      (fun x y hm' => by
                        obtain ⟨hm_xy, hnd'⟩ := List.mem_filter.1 hm'
                        have ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := hact x y hm_xy
                        have ⟨hxc, hyc⟩ := hno_c x y hm_xy
                        have hxd : x ≠ d := fun e => by subst e; simp at hnd'
                        have hyd : y ≠ d := fun e => by subst e; simp at hnd'
                        exact ⟨h1, h2, h3, h4, h5,
                          by rw [length_drop_ne _ _ hxd, length_drop_ne _ _ hxc.symm]; exact h6,
                          by rw [length_drop_ne _ _ hyd, length_drop_ne _ _ hyc.symm]; exact h7, h8, h9⟩)
                      (filter_nd act _ hnd)
                      (fun c1 c2 hm => by
                        rcases hcov c1 c2 hm with hma | hp1 | hp2
                        · by_cases hd1 : c1 = d
                          · subst hd1
                            have ⟨_, _, _, _, _, e1', _, _, _⟩ := hact c1 c2 hma
                            have hne_c : c1 ≠ c := (hno_c c1 c2 hma).1.symm
                            have hlen : ((b.drop p.other c) c1).length = (s c1).length := by
                              rw [length_drop_ne _ _ hne_c]; exact e1'
                            right; left; rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                          · by_cases hd2 : c2 = d
                            · subst hd2
                              have ⟨_, _, _, _, _, _, e2', _, _⟩ := hact c1 c2 hma
                              have hne_c : c2 ≠ c := (hno_c c1 c2 hma).2.symm
                              have hlen : ((b.drop p.other c) c2).length = (s c2).length := by
                                rw [length_drop_ne _ _ hne_c]; exact e2'
                              right; right; rw [← hlen]; exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                            · left; apply List.mem_filter.2; refine ⟨hma, ?_⟩
                              have f1 : (c1 == d) = false := beq_false_of_ne hd1
                              have f2 : (c2 == d) = false := beq_false_of_ne hd2
                              simp [f1, f2]
                        · exact .inr (.inl (has_mine.2 (.inl hp1)))
                        · exact .inr (.inr (has_mine.2 (.inl hp2))))
          have heven0 : tout = false → ¬fullF → emptiesIn g.h g.footprint s g.w % 2 = 0 := by
            intro htf hnf
            have hfb_false : Nat.beq (g.footprint &&& allCols g.w) (allCols g.w) = false := by
              rw [Bool.eq_false_iff]; intro ht
              have heq := beq_iff.1 ht
              apply hnf; intro x hxw
              have h1 : (g.footprint &&& allCols g.w).testBit x = true := by
                rw [heq]; exact testBit_allCols.2 hxw
              rw [Nat.testBit_and, Bool.and_eq_true] at h1; exact h1.1
            simp only [land_eq] at heven_check
            rw [htf, hfb_false] at heven_check
            simp only [Bool.false_or, pick_iff, Bool.false_eq_true, false_and, true_and, false_or] at heven_check
            have hiff := evenlyInF_sound (C := 0) hgm.fits (next_stripes_odd_iff hgm) g.w (Nat.le_refl _)
            rw [emptiesDiff_zero] at hiff
            exact hiff.1 heven_check
          have hres := loop _ (decodePairs (g.w + 1) pairs) s rfl hgm.fits hgm.mine heven0
            (fun c1 c2 hm => by
              obtain ⟨h1, h2, h3, h4, h5, h6, h7, _, _⟩ := hpair_cols c1 c2 hm
              exact ⟨h1, h2, h3, h4, h5, rfl, rfl, h6, h7⟩)
            hpair_nodup (fun _ _ hm => .inl hm)
          rw [htempo, hkap]
          exact hres
  | steady C =>
    cases htempo : g.tempo with
    | swap => simp [checkStaticThreat, htempo] at hc
    | linear tin tout =>
      cases tin with
      | true => simp [checkStaticThreat, htempo] at hc
      | false =>
        intro p s hgm
        simp only [checkStaticThreat, htempo] at hc
        simp only [both_iff, beq_iff, some?_iff, some?_eq_false, pick_iff, Bool.not_eq_true',
          lor_eq, land_eq, xor_eq, shl_eq, shr_eq, Nat.sub_eq, Nat.add_eq, Nat.pow_eq] at hc
        obtain ⟨hCF_sub, heven_C, htout_c, hwin_c, hv, hbh, hbu, hbd⟩ := hc
        have hCF : Sub C g.footprint := maskSub_iff.1 hCF_sub
        let cellsF := colCells g.h g.footprint g.w
        let cellsC := colCells g.h C g.w
        let outsideF := rows g.h g.h g.w ^^^ cellsF
        let room := g.next0 &&& cellsF
        let freeF := cellsF ^^^ (cellsF &&& (g.mine0 ||| g.opp0))
        let lowAll := onTop g.w g.h (winning g.h g.mine0) room
        let low := lowAll &&& cellsC
        let top := rows g.h (g.h - 1) g.w
        let lowAns := low &&& top
        let theirs := outsideF ||| ((g.opp0 &&& cellsF) ||| (low ||| (freeF ^^^ (freeF &&& cellsC))))
        let vTheirs := outsideF ||| ((g.opp0 &&& cellsF) ||| room)
        let loose := ((g.opp0 &&& cellsF) ||| room) ^^^ (((g.opp0 &&& cellsF) ||| room) &&& ((g.mine0 &&& top) <<< 1))
        -- `low` inherits `OnTopSpec` inside `C`!
        have hstart_all : ∀ c r, r ≤ g.h → room.testBit (bit g.h c r) = true →
            c < g.w ∧ g.footprint.testBit c = true ∧ r = (s c).length ∧ r < g.h := by
          intro c r hr hi
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
          exact ⟨hi.2.1, hi.2.2.1, (hgm.next c r hr hi.2.1 hi.2.2.1).1 hi.1, hi.2.2.2⟩
        have hspec := onTop_spec (w := g.w) (h := g.h) (F := g.footprint) (mine := g.mine0) (start := room) (b := s) hstart_all
        have hlow_in : ∀ c r, r ≤ g.h → low.testBit (bit g.h c r) = true →
            c < g.w ∧ C.testBit c = true ∧ g.footprint.testBit c = true ∧ r < g.h ∧ (s c).length ≤ r := by
          intro c r hr hi
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
          obtain ⟨h1, h2, h3, h4⟩ := hspec.in_F c r hr hi.1
          exact ⟨h1, hi.2.2.1, h2, h3, h4⟩
        have hlow_goes : ∀ c r, r + 2 < g.h → low.testBit (bit g.h c r) = true →
            (winning g.h g.mine0).testBit (bit g.h c (r + 1)) = true ∨ low.testBit (bit g.h c (r + 2)) = true := by
          intro c r hlt hi
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells (by omega)] at hi
          exact (hspec.goes_on c r hlt hi.1).imp id fun h2 => by
            rw [Nat.testBit_and, h2, (testBit_colCells (by omega)).2 ⟨hi.2.1, hi.2.2.1, hlt⟩]; rfl
        have hlow_apart : ∀ c r, r + 1 ≤ g.h → low.testBit (bit g.h c r) = true → ¬low.testBit (bit g.h c (r + 1)) = true := by
          intro c r hr h1 h2
          rw [Nat.testBit_and, Bool.and_eq_true] at h1 h2
          have hle1 := (hspec.in_F c r (by omega) h1.1).2.2.2
          have hle2 := (hspec.in_F c (r + 1) hr h2.1).2.2.2
          have hp1 := hspec.par c r (by omega) h1.1
          have hp2 := hspec.par c (r + 1) hr h2.1
          omega
        let singleMode : Prop :=
          g.kappa = .nu ∧ (∀ x y, C.testBit x = true → C.testBit y = true → x = y) ∧
          (tout = true ∨ ∀ x, x < g.w → g.footprint.testBit x = true)
        have hmode : (tout = false ∧ ∀ c r, r ≤ g.h → low.testBit (bit g.h c r) = true → r + 1 < g.h) ∨ singleMode := by
          have parse_single : ((g.kappa == .nu) = true ∧ C = 2 ^ Nat.log2 C ∧ C ≠ 0) →
              g.kappa = .nu ∧ ∀ x y, C.testBit x = true → C.testBit y = true → x = y := by
            intro ⟨hnu, hpow, _⟩
            have hnu' : g.kappa = .nu := by cases hkg : g.kappa <;> simp [hkg] at hnu ⊢
            refine ⟨hnu', fun x y hx hy => ?_⟩
            rw [hpow, Nat.testBit_two_pow, decide_eq_true_eq] at hx hy
            exact hx.symm.trans hy
          cases tout with
          | true =>
            simp only [true_and, Bool.true_eq_false, false_and, or_false] at htout_c
            have ⟨h1, h2⟩ := parse_single htout_c
            exact .inr ⟨h1, h2, .inl rfl⟩
          | false =>
            simp only [Bool.false_eq_true, false_and, true_and, false_or, Bool.or_eq_true,
              both_iff, beq_iff, some?_iff] at htout_c
            rcases htout_c with hlt_top | ⟨hfullEq, hsng⟩
            · left; refine ⟨rfl, fun c r hr hi => ?_⟩
              have h1 : (low ||| top).testBit (bit g.h c r) = true := by rw [Nat.testBit_or, hi, Bool.true_or]
              have h2 : top.testBit (bit g.h c r) = true := by
                change (low ||| top) = top at hlt_top
                rwa [hlt_top] at h1
              have := (testBit_rows (by omega) hr).1 h2; omega
            · have ⟨h1, h2⟩ := parse_single hsng
              right; refine ⟨h1, h2, .inr fun x hxw => ?_⟩
              have hbit : (g.footprint &&& allCols g.w).testBit x = true := by
                rw [hfullEq]; exact testBit_allCols.2 hxw
              rw [Nat.testBit_and, Bool.and_eq_true] at hbit; exact hbit.1
        -- `Since` invariant restricted to footprint `F`!
        let StSince (b : Board) : Prop :=
          Fits g.w g.h b ∧
          (∀ c r, r ≤ g.h → g.mine0.testBit (bit g.h c r) = true → b.Has p c r) ∧
          (∀ c r, c < g.w → g.footprint.testBit c = true → r < (s c).length → b.Has p.other c r →
            g.opp0.testBit (bit g.h c r) = true) ∧
          (∀ c r, c < g.w → g.footprint.testBit c = true → b.Has p.other c r → (s c).length ≤ r →
            r = (s c).length ∨ ∃ t, r = t + 1 ∧ b.Has p c t) ∧
          (∀ c r, c < g.w → C.testBit c = true → b.Has p.other c r → (s c).length ≤ r →
            low.testBit (bit g.h c r) = true)
        -- Key safety lemma: `StSince b` implies `OppBlocked g.w g.h g.footprint g.threats b p`!
        have since_blocked : ∀ b, StSince b → OppBlocked g.w g.h g.footprint g.threats b p := by
          intro b ⟨hfb, hmb, hold, hnew, hsec⟩
          refine oppBlocked_of_theirs (theirs := theirs)
            (fun c r hcw hrh hFf => by
              rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
            (fun c r hcw hFc hh => by
              have hrh := (hfb.has hh).2
              rw [Nat.testBit_or, Bool.or_eq_true]; right
              rw [Nat.testBit_or, Bool.or_eq_true]
              by_cases ho : g.opp0.testBit (bit g.h c r) = true
              · left; rw [Nat.testBit_and, ho, (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl
              · have hge : (s c).length ≤ r := by
                  apply Classical.byContradiction; intro hlt
                  exact ho (hold c r hcw hFc (by omega) hh)
                right; rw [Nat.testBit_or, Bool.or_eq_true]
                by_cases hCc : C.testBit c = true
                · left; exact hsec c r hcw hCc hh hge
                · right
                  rw [testBit_diff, testBit_diff]
                  refine ⟨⟨(testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩, fun hm => ?_⟩,
                    fun hcc => hCc ((testBit_colCells (by omega)).1 hcc).2.1⟩
                  rw [Nat.testBit_or, Bool.or_eq_true] at hm
                  rcases hm with hm | ho'
                  · exact not_has_both (hmb c r (by omega) hm) hh
                  · exact ho ho')
            fun d i hG hli hlt hFhas => ?_
          -- Helper: from `badDir = false`, every cell of line `(d, i)` sits on top of a disc of `p`, giving `b.Four g.w g.h p`!
          have shift_down_win : ∀ (th : Nat),
              (d = g.h + 1 ∨ d = g.h + 2 ∨ d = g.h) →
              th.testBit i = true →
              ((linesIn d theirs &&& th) &&&
                (((loose ||| (loose >>> d)) ||| ((loose ||| (loose >>> d)) >>> (d + d))) ||| linesAt d outsideF)) = 0 →
              b.Four g.w g.h p := by
            intro th hd_cases hthi hbad0
            have hli_th : (linesIn d theirs &&& th).testBit i = true := by rw [Nat.testBit_and, hlt, hthi]; rfl
            have hnot_bad : (((loose ||| (loose >>> d)) ||| ((loose ||| (loose >>> d)) >>> (d + d))) ||| linesAt d outsideF).testBit i = false := by
              rw [Bool.eq_false_iff]; intro hb
              have : ((linesIn d theirs &&& th) &&& (((loose ||| (loose >>> d)) ||| ((loose ||| (loose >>> d)) >>> (d + d))) ||| linesAt d outsideF)).testBit i = true := by
                rw [Nat.testBit_and, hli_th, hb]; rfl
              rw [hbad0] at this; simp at this
            rw [Nat.testBit_or, Bool.or_eq_false_iff] at hnot_bad
            obtain ⟨hno_loose, hno_out⟩ := hnot_bad
            have hloose_eq : ∀ k, k < 4 → loose.testBit (i + k * d) = false := by
              intro k hk
              rw [Bool.eq_false_iff]; intro hlk
              have htouch : ((loose ||| (loose >>> d)) ||| ((loose ||| (loose >>> d)) >>> (d + d))).testBit i = true := by
                simp only [Nat.testBit_or, Nat.testBit_shiftRight, Bool.or_eq_true]
                match k, hk with
                | 0, _ => left; left; simpa using hlk
                | 1, _ => left; right; rw [Nat.add_comm]; simpa using hlk
                | 2, _ => right; left; rwa [show d + d + i = i + 2 * d by omega]
                | 3, _ => right; right; rwa [show d + (d + d + i) = i + 3 * d by omega]
              rw [hno_loose] at htouch; simp at htouch
            have hbelow : ∀ k, k < 4 → ∃ c r, c < g.w ∧ r < g.h ∧ i + k * d = bit g.h c (r + 1) ∧ b.Has p c r := by
              intro k hk
              obtain ⟨c, r, hrh, hcw, ek⟩ := on_board_of_linesIn_rows hli k hk
              have hFc : g.footprint.testBit c = true := by
                apply Classical.byContradiction; intro hFf
                have hFf' := Bool.eq_false_iff.2 hFf
                have hout_k : outsideF.testBit (i + k * d) = true := by
                  rw [ek]; exact (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf'⟩
                have hlat : (linesAt d outsideF).testBit i = true := by
                  rw [testBit_linesAt]
                  match k, hk with
                  | 0, _ => exact .inl (by simpa using hout_k)
                  | 1, _ => exact .inr (.inl (by simpa using hout_k))
                  | 2, _ => exact .inr (.inr (.inl hout_k))
                  | 3, _ => exact .inr (.inr (.inr hout_k))
                rw [hno_out] at hlat; simp at hlat
              have hh := hFhas k hk c r (by omega) ek hcw hFc
              have hnot_loose : loose.testBit (bit g.h c r) = false := by rw [← ek]; exact hloose_eq k hk
              have from_or : ((g.opp0 &&& cellsF) ||| room).testBit (bit g.h c r) = true →
                  ∃ t, r = t + 1 ∧ b.Has p c t := by
                intro hor
                have hmsh : ((g.mine0 &&& top) <<< 1).testBit (bit g.h c r) = true := by
                  apply Classical.byContradiction; intro hnf
                  have hlo_t : loose.testBit (bit g.h c r) = true := (testBit_diff).2 ⟨hor, hnf⟩
                  rw [hnot_loose] at hlo_t; simp at hlo_t
                rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hmsh
                obtain ⟨hge, hmt⟩ := hmsh
                obtain ⟨c', t, ht, e'⟩ := exists_bit g.h (bit g.h c r - 1)
                rw [e', Nat.testBit_and, Bool.and_eq_true, testBit_rows (by omega) ht] at hmt
                have hbit : bit g.h c r = bit g.h c' (t + 1) := by rw [bit_up]; omega
                obtain ⟨rfl, rfl⟩ := (bit_inj (by omega) (by omega)).1 hbit
                exact ⟨t, rfl, hmb c t ht hmt.1⟩
              have hex_t : ∃ t, r = t + 1 ∧ b.Has p c t := by
                by_cases hlt' : r < (s c).length
                · refine from_or ?_
                  rw [Nat.testBit_or, Nat.testBit_and, hold c r hcw hFc hlt' hh,
                    (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; simp
                · rcases hnew c r hcw hFc hh (by omega) with er | ⟨t, er, hpt⟩
                  · refine from_or ?_
                    rw [Nat.testBit_or, Bool.or_eq_true]; right
                    rw [Nat.testBit_and, (hgm.next c r (by omega) hcw hFc).2 er,
                      (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl
                  · exact ⟨t, er, hpt⟩
              obtain ⟨t, rfl, hpt⟩ := hex_t
              exact ⟨c, t, hcw, by omega, ek, hpt⟩
            obtain ⟨c0, t0, _, _, e0, _⟩ := hbelow 0 (by omega)
            have hi_ge : 1 ≤ i := by
              have : i = bit g.h c0 (t0 + 1) := by simpa using e0
              rw [this, bit_up]; omega
            have hline_down : ∀ k, k < 4 → ∃ c t, c < g.w ∧ t < g.h ∧ (i - 1) + k * d = bit g.h c t ∧ b.Has p c t := by
              intro k hk
              obtain ⟨ck, tk, hcw, hth, ek, hpk⟩ := hbelow k hk
              exact ⟨ck, tk, hcw, hth, by rw [bit_up] at ek; omega, hpk⟩
            let m4 := (2 ^ (i - 1) ||| 2 ^ (i - 1 + d)) ||| (2 ^ (i - 1 + 2 * d) ||| 2 ^ (i - 1 + 3 * d))
            have hm4_has : ∀ c r, r ≤ g.h → m4.testBit (bit g.h c r) = true → b.Has p c r := by
              intro c r hr hm
              simp only [m4, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hm
              rcases hm with (e | e) | (e | e)
              · obtain ⟨ck, tk, _, hth, ek, hpk⟩ := hline_down 0 (by omega)
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 (by omega : bit g.h c r = bit g.h ck tk); exact hpk
              · obtain ⟨ck, tk, _, hth, ek, hpk⟩ := hline_down 1 (by omega)
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 (by omega : bit g.h c r = bit g.h ck tk); exact hpk
              · obtain ⟨ck, tk, _, hth, ek, hpk⟩ := hline_down 2 (by omega)
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 (by omega : bit g.h c r = bit g.h ck tk); exact hpk
              · obtain ⟨ck, tk, _, hth, ek, hpk⟩ := hline_down 3 (by omega)
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 (by omega : bit g.h c r = bit g.h ck tk); exact hpk
            have hm4_li : (linesIn d m4).testBit (i - 1) = true :=
              testBit_linesIn.2 ⟨by simp [m4], by simp [m4], by simp [m4], by simp [m4]⟩
            have hm4_four : four g.h m4 = true := by
              rw [four_iff]
              have hstep : IsStep g.h d := by
                rcases hd_cases with rfl | rfl | rfl
                · exact .inr (.inl rfl)
                · exact .inr (.inr (.inl rfl))
                · exact .inr (.inr (.inr rfl))
              exact ⟨d, i - 1, hstep, testBit_linesIn.1 hm4_li⟩
            exact board_of_four hfb hm4_has hm4_four
          rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
          · subst ed; exfalso
            have hv4 : ∀ k, k < 4 → vTheirs.testBit (i + k * 1) = true := by
              intro k hk
              obtain ⟨ck, rk, hrhk, hcwk, ekk⟩ := on_board_of_linesIn_rows hli k hk
              by_cases hFk : g.footprint.testBit ck = true
              · have hhk := hFhas k hk ck rk (by omega) ekk hcwk hFk
                by_cases hlt_s : rk < (s ck).length
                · have ho := hold ck rk hcwk hFk hlt_s hhk
                  rw [ekk, Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, ho,
                    (testBit_colCells (by omega)).2 ⟨hcwk, hFk, hrhk⟩]; simp
                · by_cases heq_s : rk = (s ck).length
                  · have hrm : room.testBit (bit g.h ck rk) = true := by
                      rw [Nat.testBit_and, (hgm.next ck rk (by omega) hcwk hFk).2 heq_s,
                        (testBit_colCells (by omega)).2 ⟨hcwk, hFk, hrhk⟩]; rfl
                    rw [ekk, Nat.testBit_or, Nat.testBit_or, hrm]; simp
                  · exfalso
                    rcases hnew ck rk hcwk hFk hhk (by omega) with er | ⟨t, er, hpt⟩
                    · exact heq_s er
                    · by_cases ek0z : k = 0
                      · subst ek0z
                        obtain ⟨c1, r1, hrh1, hcw1, ek1⟩ := on_board_of_linesIn_rows hli 1 (by omega)
                        have hb1 : bit g.h c1 r1 = bit g.h ck (rk + 1) := by rw [bit_up]; omega
                        obtain ⟨ec1, er1⟩ := (bit_inj (by omega) (by omega)).1 hb1
                        subst ec1; rw [er1] at ek1
                        have hh1 := hFhas 1 (by omega) c1 (rk + 1) (by omega) ek1 hcw1 hFk
                        rcases hnew c1 (rk + 1) hcw1 hFk hh1 (by omega) with e1 | ⟨t1, e1, hpt1⟩
                        · omega
                        · have : t1 = rk := by omega
                          subst this; exact not_has_both hpt1 hhk
                      · obtain ⟨cp, rp, hrhp, hcwp, ekp⟩ := on_board_of_linesIn_rows hli (k - 1) (by omega)
                        have hbp : bit g.h ck (t + 1) = bit g.h cp (rp + 1) := by
                          rw [← er, ← ekk, bit_up, ← ekp]; omega
                        obtain ⟨ecp, erp⟩ := (bit_inj (by omega) (by omega)).1 hbp
                        have htp : rp = t := by omega
                        subst ecp; subst htp
                        have hhp := hFhas (k - 1) (by omega) ck rp (by omega) ekp hcwk hFk
                        exact not_has_both hpt hhp
              · have hFkf := Bool.eq_false_iff.2 hFk
                rw [ekk, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcwk, hrhk, hFkf⟩]; simp
            have hli_v : (linesIn 1 vTheirs).testBit i = true :=
              testBit_linesIn.2 ⟨by simpa using hv4 0 (by omega), by simpa using hv4 1 (by omega),
                hv4 2 (by omega), hv4 3 (by omega)⟩
            have : (linesIn 1 vTheirs &&& g.threats.v).testBit i = true := by rw [Nat.testBit_and, hli_v, hi]; rfl
            rw [hv] at this; simp at this
          · subst ed; exact shift_down_win g.threats.h (.inl rfl) hi hbh
          · subst ed; exact shift_down_win g.threats.u (.inr (.inl rfl)) hi hbu
          · rw [ed] at hli hlt hFhas shift_down_win
            exact shift_down_win g.threats.d (.inr (.inr rfl)) hi hbd
        -- `StBefore` invariant!
        let StBefore (b : Board) : Prop :=
          StSince b ∧
          (emptiesDiff g.h g.footprint C b g.w % 2 = 0 ∨
            (singleMode ∧ ∀ c, c < g.w → C.testBit c = true → g.h ≤ (b c).length)) ∧
          (∀ c, c < g.w → C.testBit c = true → (b c).length < g.h → low.testBit (bit g.h c (b c).length) = true) ∧
          (∀ c, c < g.w → g.footprint.testBit c = true → (s c).length ≤ (b c).length) ∧
          (∀ c, c < g.w → g.footprint.testBit c = true → (b c).length < g.h → (s c).length < (b c).length →
            ∃ t, (b c).length = t + 1 ∧ b.Has p c t) ∧
          (¬singleMode → ∀ c r, r ≤ g.h → low.testBit (bit g.h c r) = true → b.Has p c (r + 1) ∨ (b c).length ≤ r)
        have before_since_drop : ∀ b c, StBefore b → g.footprint.testBit c = true → b.Legal g.w g.h c →
            StSince (b.drop p.other c) := by
          intro b c ⟨⟨hfb, hmb, hold, hnew, hsec⟩, _, hst, hlon, htop_b, _⟩ hFc hlc
          refine ⟨hfb.drop hlc, fun x r hr hi => has_drop.2 (.inl (hmb x r hr hi)),
            fun x r hxw hFx hr hh => hold x r hxw hFx hr ((has_drop.1 hh).resolve_right fun ⟨_, ex, er⟩ => by
              subst ex; have := hlon x hxw hFx; omega),
            fun x r hxw hFx hh hge => ?_,
            fun x r hxw hCx hh hge => ?_⟩
          · rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
            · exact (hnew x r hxw hFx hh hge).imp id fun ⟨t, e, k⟩ => ⟨t, e, has_drop.2 (.inl k)⟩
            · by_cases e : (s x).length = (b x).length
              · exact .inl e.symm
              · obtain ⟨t, e', k⟩ := htop_b x hxw hFx hlc.2 (by have := hlon x hxw hFx; omega)
                exact .inr ⟨t, e', has_drop.2 (.inl k)⟩
          · rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
            · exact hsec x r hxw hCx hh hge
            · exact hst x hxw hCx hlc.2
        have before_step : ∀ b c d, StBefore b → g.footprint.testBit c = true → b.Legal g.w g.h c →
            g.footprint.testBit d = true → (b.drop p.other c).Legal g.w g.h d →
            (d = c ∨ ((b c).length + 1 = g.h ∧ C.testBit d = false ∧ (C.testBit c = false ∨ singleMode))) →
            ¬((b.drop p.other c).drop p d).Four g.w g.h p →
            StBefore ((b.drop p.other c).drop p d) := by
          intro b c d hb hFc hlc hFd hld hcd h4
          have hsd := before_since_drop b c hb hFc hlc
          obtain ⟨⟨hfb, hmb, hold, hnew, hsec⟩, heven, hst, hlon, htop_b, hab_b⟩ := hb
          have hfit2 : Fits g.w g.h ((b.drop p.other c).drop p d) := (hfb.drop hlc).drop hld
          have grows : ∀ x, (b x).length ≤ (((b.drop p.other c).drop p d) x).length := fun x => by
            by_cases e1 : x = d
            · subst e1; rw [length_drop_same]
              by_cases e2 : x = c
              · subst e2; rw [length_drop_same]; omega
              · rw [length_drop_ne _ _ e2]; omega
            · rw [length_drop_ne _ _ e1]
              by_cases e2 : x = c
              · subst e2; rw [length_drop_same]; omega
              · rw [length_drop_ne _ _ e2]; omega
          have hdC : C.testBit d = true → d = c := fun hCd => by
            rcases hcd with rfl | ⟨_, hCf, _⟩
            · rfl
            · rw [hCd] at hCf; cases hCf
          have hdc : ∀ x, (((b.drop p.other c).drop p d) x).length < g.h → x = c → d = c := by
            rintro x hx rfl
            rcases hcd with rfl | ⟨efull, _, _⟩
            · rfl
            · apply Classical.byContradiction; intro hne
              rw [length_drop_ne _ _ (Ne.symm hne), length_drop_same] at hx; omega
          refine ⟨⟨hfit2, fun x r hr hi => has_mine.2 (.inl (hmb x r hr hi)),
            fun x r hxw hFx hr hh => hsd.2.2.1 x r hxw hFx hr ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1),
            fun x r hxw hFx hh hge => (hsd.2.2.2.1 x r hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1) hge).imp id
              fun ⟨t, e, k⟩ => ⟨t, e, has_drop.2 (.inl k)⟩,
            fun x r hxw hCx hh hge => hsd.2.2.2.2 x r hxw hCx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1) hge⟩,
            ?_, ?_, ?_, ?_, ?_⟩
          · rcases heven with hev | ⟨hsng, hfullC⟩
            · rcases hcd with edc | ⟨efull, hCd_f, hCc_f | hsng⟩
              · subst d; left
                cases hCc : C.testBit c with
                | true =>
                  rw [emptiesDiff_drop_not_mem (.inr hCc), emptiesDiff_drop_not_mem (.inr hCc)]; exact hev
                | false =>
                  have e1 := emptiesDiff_drop_mem (p := p.other) hlc hFc hCc
                  have e2 := emptiesDiff_drop_mem (p := p) hld hFd hCc
                  omega
              · left
                have e1 := emptiesDiff_drop_mem (p := p.other) hlc hFc hCc_f
                have e2 := emptiesDiff_drop_mem (p := p) hld hFd hCd_f
                omega
              · cases hCc : C.testBit c with
                | false =>
                  left
                  have e1 := emptiesDiff_drop_mem (p := p.other) hlc hFc hCc
                  have e2 := emptiesDiff_drop_mem (p := p) hld hFd hCd_f
                  omega
                | true =>
                  right
                  refine ⟨hsng, fun x hxw hCx => ?_⟩
                  have ex : x = c := hsng.2.1 x c hCx hCc
                  subst ex
                  have hne : x ≠ d := fun e => by rw [e, hCd_f] at hCx; cases hCx
                  rw [length_drop_ne _ _ hne, length_drop_same]; omega
            · exact .inr ⟨hsng, fun x hxw hCx => Nat.le_trans (hfullC x hxw hCx) (grows x)⟩
          · intro x hxw hCx hlt
            have hlt_b : (b x).length < g.h := Nat.lt_of_le_of_lt (grows x) hlt
            have h0 := hst x hxw hCx hlt_b
            by_cases ex : x = c
            · have edc := hdc x hlt ex
              subst edc; subst ex
              rw [length_drop_same, length_drop_same] at hlt ⊢
              rcases hlow_goes x (b x).length hlt h0 with hw | hw
              · exfalso
                exact h4 (four_of_disc hfit2 (fun x' r hr hi => has_mine.2 (.inl (hmb x' r hr hi)))
                  (by omega) hw (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)))
              · exact hw
            · have hxd : x ≠ d := fun k => ex (k.trans (hdC (k ▸ hCx)))
              rw [length_drop_ne _ _ hxd, length_drop_ne _ _ ex]; exact h0
          · intro x hxw hFx; exact Nat.le_trans (hlon x hxw hFx) (grows x)
          · intro x hxw hFx hlt1 hlt2
            by_cases ex : x = d
            · subst ex; exact ⟨_, length_drop_same _ _ _, has_drop.2 (.inr ⟨rfl, rfl, rfl⟩)⟩
            · have hxc : x ≠ c := fun k => ex (by rw [k, hdc x hlt1 k])
              rw [length_drop_ne _ _ ex, length_drop_ne _ _ hxc] at hlt1 hlt2 ⊢
              obtain ⟨t, et, hpt⟩ := htop_b x hxw hFx hlt1 hlt2
              exact ⟨t, et, has_mine.2 (.inl hpt)⟩
          · intro hnsng x r hr hi
            rcases hab_b hnsng x r hr hi with hh | hle
            · exact .inl (has_mine.2 (.inl hh))
            · obtain ⟨hxw, hCx, _, _, _⟩ := hlow_in x r hr hi
              by_cases ex : x = c
              · subst ex
                have h0 := hst x hxw hCx hlc.2
                have hlt_top := (hmode.resolve_right hnsng).2 x (b x).length (Nat.le_of_lt hlc.2) h0
                have edc : d = x := hcd.resolve_right fun k => by omega
                subst edc
                by_cases er : r = (b d).length
                · subst er; exact .inl (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
                · have hne1 : r ≠ (b d).length + 1 := by
                    rintro rfl; exact hlow_apart d (b d).length (by omega) h0 hi
                  right; rw [length_drop_same, length_drop_same]; omega
              · have hxd : x ≠ d := fun k => ex (k.trans (hdC (k ▸ hCx)))
                rw [length_drop_ne _ _ hxd, length_drop_ne _ _ ex]; exact .inr hle
        -- Main induction on `emptiesIn g.h g.footprint b g.w`!
        have loop : ∀ (n : Nat) (b : Board), emptiesIn g.h g.footprint b g.w = n → StBefore b →
            RegionHolds g.w g.h p g.footprint g.threats (.linear false tout) g.kappa b := by
          intro n
          induction n using Nat.strongRecOn with
          | ind n ih =>
            intro b hn hb
            obtain ⟨hsb, heven, hst, hlon, htop_b, hab_b⟩ := hb
            refine RegionHolds.mkFull hsb.1 (since_blocked b hsb) ?_
              (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
            · intro hmu hns h4
              have hnsng : ¬singleMode := fun hs => by rw [hs.1] at hmu; cases hmu
              apply Classical.byContradiction; intro hno
              have hfull : ∀ c, c < g.w → g.footprint.testBit c = true → g.h ≤ (b c).length :=
                fun c hcw hFc => Nat.le_of_not_lt fun hlt => hno ⟨c, hcw, hFc, hlt⟩
              rw [hmu] at hwin_c
              simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false] at hwin_c
              refine h4 (board_of_four hsb.1 (fun c r hr hi => ?_) hwin_c)
              rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
              rcases hi with hi | ⟨hge, hi⟩
              · exact hsb.2.1 c r hr hi
              · obtain ⟨c', s', hs', e⟩ := exists_bit g.h (bit g.h c r - 1)
                rw [e, Nat.testBit_and, Bool.and_eq_true, testBit_rows (by omega) hs'] at hi
                obtain ⟨hlo, _, hlt_top⟩ := hi
                obtain ⟨hcw', _, hFc', _, _⟩ := hlow_in c' s' hs' hlo
                have : bit g.h c r = bit g.h c' (s' + 1) := by rw [bit_up]; omega
                obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this
                have := hfull c hcw' hFc'
                exact (hab_b hnsng c s' hs' hlo).resolve_right (by omega)
            · intro h4 c hFc hlc
              have hsd := before_since_drop b c ⟨hsb, heven, hst, hlon, htop_b, hab_b⟩ hFc hlc
              have hbl1 := since_blocked (b.drop p.other c) hsd
              refine ⟨hbl1, ?_⟩
              by_cases hroom : (b c).length + 1 < g.h
              · left
                have hld : (b.drop p.other c).Legal g.w g.h c := ⟨hlc.1, by rw [length_drop_same]; exact hroom⟩
                refine ⟨c, hFc, hld, ?_⟩
                by_cases hwin : ((b.drop p.other c).drop p c).Four g.w g.h p
                · exact .inl hwin
                · right
                  have e1 := emptiesIn_drop_mem (F := g.footprint) (p := p.other) hlc hFc
                  have e2 := emptiesIn_drop_mem (F := g.footprint) (p := p) hld hFc
                  exact ih _ (by omega) _ rfl
                    (before_step b c c ⟨hsb, heven, hst, hlon, htop_b, hab_b⟩ hFc hlc hFc hld (.inl rfl) hwin)
              · have efull : (b c).length + 1 = g.h := by have := hlc.2; omega
                by_cases hpos : 0 < emptiesDiff g.h g.footprint C (b.drop p.other c) g.w
                · obtain ⟨d, hdw, hFd, hCd_f, hdh⟩ := emptiesDiff_pos hpos
                  have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, hdh⟩
                  have hcd_ok : C.testBit c = false ∨ singleMode := by
                    cases hCc : C.testBit c with
                    | false => exact .inl rfl
                    | true =>
                      rcases hmode with ⟨_, hlt_top⟩ | hsng
                      · have := hlt_top c (b c).length (Nat.le_of_lt hlc.2) (hst c hlc.1 hCc hlc.2)
                        omega
                      · exact .inr hsng
                  left
                  refine ⟨d, hFd, hld, ?_⟩
                  by_cases hwin : ((b.drop p.other c).drop p d).Four g.w g.h p
                  · exact .inl hwin
                  · right
                    have e1 := emptiesIn_drop_mem (F := g.footprint) (p := p.other) hlc hFc
                    have e2 := emptiesIn_drop_mem (F := g.footprint) (p := p) hld hFd
                    exact ih _ (by omega) _ rfl
                      (before_step b c d ⟨hsb, heven, hst, hlon, htop_b, hab_b⟩ hFc hlc hFd hld
                        (.inr ⟨efull, hCd_f, hcd_ok⟩) hwin)
                · have hdiff0 : emptiesDiff g.h g.footprint C (b.drop p.other c) g.w = 0 := by omega
                  have hsng : singleMode := by
                    rcases heven with hev | ⟨hs, _⟩
                    · rcases hmode with ⟨_, hlt_top⟩ | hsng
                      · exfalso
                        cases hCc : C.testBit c with
                        | false =>
                          have := emptiesDiff_drop_mem (p := p.other) hlc hFc hCc; omega
                        | true =>
                          have := hlt_top c (b c).length (Nat.le_of_lt hlc.2) (hst c hlc.1 hCc hlc.2); omega
                      · exact hsng
                    · exact hs
                  obtain ⟨hnu, huniqC, htor⟩ := hsng
                  have hno_legal : ∀ x, g.footprint.testBit x = true → ¬(b.drop p.other c).Legal g.w g.h x := by
                    intro x hFx hlx
                    cases hCx : C.testBit x with
                    | false =>
                      have := emptiesDiff_drop_mem (p := p) hlx hFx hCx; omega
                    | true =>
                      rcases heven with hev | ⟨_, hfullC⟩
                      · have hCc : C.testBit c = true := by
                          cases hCc' : C.testBit c with
                          | true => rfl
                          | false => have := emptiesDiff_drop_mem (p := p.other) hlc hFc hCc'; omega
                        have ex : x = c := huniqC x c hCx hCc
                        subst ex
                        have := hlx.2; rw [length_drop_same] at this; omega
                      · have hle := hfullC x hlx.1 hCx
                        have hlt := hlx.2
                        by_cases ex : x = c
                        · subst ex; rw [length_drop_same] at hlt; omega
                        · rw [length_drop_ne _ _ ex] at hlt; omega
                  rcases htor with htt | hfullF
                  · subst htt
                    right; left
                    refine ⟨rfl, RegionHolds.mk (hsb.1.drop hlc) hbl1
                      (fun h => by rw [hnu] at h; cases h)
                      (fun h => by simp [TempoKind.canHandoff, TempoKind.afterSpill] at h) ?_⟩
                    intro _ x hFx hlx; exact (hno_legal x hFx hlx).elim
                  · have hem0 : emptiesIn g.h g.footprint (b.drop p.other c) g.w = 0 := by
                      have aux : ∀ m, m ≤ g.w → emptiesIn g.h g.footprint (b.drop p.other c) m = 0 := by
                        intro m
                        induction m with
                        | zero => intro _; rfl
                        | succ m ihm =>
                          intro hmw
                          simp only [emptiesIn, ihm (by omega), Nat.zero_add]
                          cases hFm : g.footprint.testBit m with
                          | false => simp
                          | true =>
                            simp only [ite_true]
                            have hge : g.h ≤ ((b.drop p.other c) m).length :=
                              Nat.le_of_not_lt fun hlt => hno_legal m hFm ⟨by omega, hlt⟩
                            omega
                      exact aux g.w (Nat.le_refl g.w)
                    right; right; exact ⟨hfullF, hem0, hnu⟩
        have heven0 : emptiesDiff g.h g.footprint C s g.w % 2 = 0 :=
          (evenlyInF_sound hgm.fits (next_stripes_odd_iff hgm) g.w (Nat.le_refl _)).1 heven_C
        have hres := loop _ s rfl ⟨⟨hgm.fits, hgm.mine,
          fun c r hcw hFc _ hh => hgm.opp c r hcw hFc hh,
          fun c r _ _ hh hge => by have := has_lt hh; omega,
          fun c r _ _ hh hge => by have := has_lt hh; omega⟩,
          .inl heven0,
          fun c hcw hCc hlt => by
            have hFc := hCF c hCc
            rw [Nat.testBit_and, (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hcw, hCc, hlt⟩, Bool.and_true]
            exact hspec.start_mem c (s c).length (Nat.le_of_lt hlt) <| by
              rw [Nat.testBit_and, (hgm.next c _ (Nat.le_of_lt hlt) hcw hFc).2 rfl,
                (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hcw, hFc, hlt⟩]; rfl,
          fun _ _ _ => Nat.le_refl _,
          fun _ _ _ _ hlt => by omega,
          fun _ c r hr hi => .inr (hlow_in c r hr hi).2.2.2.2⟩
        rw [htempo]
        exact hres

end LeanC4PL
