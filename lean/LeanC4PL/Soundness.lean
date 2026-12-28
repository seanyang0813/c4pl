import LeanC4PL.SoundnessLeaves2
import LeanC4PL.SoundnessSym

/-!
# LeanC4PL.Soundness

Master soundness proof of the `C4Lang` bidirectional typechecker:
- `checkDuel_sound` (2–4 column topologically-ordered DAG Duel checker)
- `typecheck_sound : typecheck e g = true → Valid g`
- Top-level end-to-end theorems connecting directly to unchanged `Connect4/Rules.lean`:
  - `firstWins_of_typecheck`
  - `secondWins_of_typecheck`
  - `draw_of_typecheck`
-/

namespace LeanC4PL

open Connect4

/-! ## Helper Lemmas for Lists, `columnsAll`, `nextInCol`, `after`, and `landing` -/

theorem columnsAll_sound {f : Nat → Bool} {w : Nat} (h : columnsAll f w = true) :
    ∀ c, c < w → f c = true := by
  induction w with
  | zero => intro c hc; omega
  | succ w ih =>
    change both (columnsAll f w) (f w) = true at h
    rw [both_iff] at h
    intro c hc
    by_cases ec : c = w
    · subst ec; exact h.2
    · exact ih h.1 c (by omega)

theorem colsMask_testBit {cs : List Nat} {c : Nat} :
    (colsMask cs).testBit c = true ↔ c ∈ cs := by
  induction cs with
  | nil => simp [colsMask]
  | cons a rest ih =>
    simp only [colsMask, lor_eq, Nat.pow_eq, Nat.testBit_or, Bool.or_eq_true,
      Nat.testBit_two_pow, decide_eq_true_eq, ih, List.mem_cons]
    exact ⟨fun h => h.imp Eq.symm id, fun h => h.imp Eq.symm id⟩

theorem colsDistinctInBounds_mem {w : Nat} {cs : List Nat}
    (h : colsDistinctInBounds w cs = true) : ∀ c, c ∈ cs → c < w := by
  induction cs with
  | nil => intro c hm; simp at hm
  | cons a rest ih =>
    simp only [colsDistinctInBounds, Bool.and_eq_true, decide_eq_true_eq] at h
    intro c hm
    simp only [List.mem_cons] at hm
    rcases hm with rfl | hm
    · exact h.1.1
    · exact ih h.2 c hm

theorem landing_of_legal_lt {w h F nx c : Nat} {b : Board}
    (hFc : F.testBit c = true) (hlc : b.Legal w h c)
    (hnx : ∀ x r, r < h → x < w → F.testBit x = true → (nx.testBit (bit h x r) = true ↔ r = (b x).length)) :
    landing h nx c = 2 ^ bit h c (b c).length ∧ landing h nx c ≠ 0 := by
  have heq : landing h nx c = 2 ^ bit h c (b c).length := by
    apply Nat.eq_of_testBit_eq; intro i
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [landing, land_eq, Nat.testBit_and, Nat.testBit_two_pow]
    by_cases hxr : bit h c (b c).length = bit h x r
    · obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlc.2) hr).1 hxr
      rw [decide_eq_true rfl, (hnx c (b c).length hlc.2 hlc.1 hFc).2 rfl,
        (testBit_column (Nat.le_succ h) (Nat.le_of_lt hlc.2)).2 ⟨rfl, hlc.2⟩]; rfl
    · rw [decide_eq_false hxr, Bool.and_eq_false_iff]
      by_cases hc : x = c ∧ r < h
      · left; rw [Bool.eq_false_iff]; intro ht
        have er := (hnx x r hc.2 (hc.1.symm ▸ hlc.1) (hc.1.symm ▸ hFc)).1 ht
        rw [hc.1] at er; exact hxr (by rw [hc.1, er])
      · right; rw [Bool.eq_false_iff]; intro ht
        exact hc ((testBit_column (Nat.le_succ h) hr).1 ht)
  exact ⟨heq, by rw [heq]; exact Nat.ne_of_gt (Nat.two_pow_pos _)⟩

theorem landing_spec_lt {w h F nx c : Nat} {b : Board}
    (hcw : c < w) (hFc : F.testBit c = true)
    (hnx : ∀ x r, r < h → x < w → F.testBit x = true → (nx.testBit (bit h x r) = true ↔ r = (b x).length))
    (hne : landing h nx c ≠ 0) :
    (b c).length < h ∧ landing h nx c = 2 ^ bit h c (b c).length := by
  obtain ⟨i, hi⟩ := ne_zero_iff.1 hne
  obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
  rw [landing, land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_column (Nat.le_succ h) hr] at hi
  obtain ⟨hbit, rfl, hrh⟩ := hi
  have er := (hnx x r hrh hcw hFc).1 hbit
  have hlt : (b x).length < h := by omega
  exact ⟨hlt, (landing_of_legal_lt hFc ⟨hcw, hlt⟩ hnx).1⟩

theorem nextInCol_testBit_lt {w h F nx c : Nat} {b : Board} {p : Player}
    (hFc : F.testBit c = true) (hlc : b.Legal w h c)
    (hnx : ∀ x r, r < h → x < w → F.testBit x = true → (nx.testBit (bit h x r) = true ↔ r = (b x).length)) :
    ∀ x r, r < h → x < w → F.testBit x = true →
      ((nextInCol h nx (2 ^ bit h c (b c).length) c).testBit (bit h x r) = true ↔ r = ((b.drop p c) x).length) := by
  intro x r hr hxw hFx
  unfold nextInCol
  simp only [lor_eq, xor_eq, shl_eq, land_eq, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_xor,
    Nat.testBit_two_pow, Nat.testBit_and, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq,
    testBit_column (Nat.le_succ h) (Nat.le_of_lt hr)]
  by_cases exc : x = c
  · subst exc
    rw [length_drop_same]
    by_cases er0 : r = (b x).length
    · subst er0
      have h1 := (hnx x (b x).length hr hxw hFx).2 rfl
      have h2 : decide (bit h x (b x).length = bit h x (b x).length) = true := decide_eq_true rfl
      rw [h1, h2]
      simp only [Bool.xor_self, Bool.false_eq_true, false_or]
      constructor
      · rintro ⟨⟨_, heq⟩, _, _⟩; omega
      · intro k; omega
    · have h1 : nx.testBit (bit h x r) = false := by
        rw [Bool.eq_false_iff]; intro k; exact er0 ((hnx x r hr hxw hFx).1 k)
      have h2 : decide (bit h x (b x).length = bit h x r) = false := by
        rw [decide_eq_false_iff_not]; intro k; exact er0 ((bit_inj (Nat.le_of_lt hlc.2) (Nat.le_of_lt hr)).1 k).2.symm
      rw [h1, h2, Bool.xor_self]
      simp only [Bool.false_eq_true, false_or]
      constructor
      · rintro ⟨⟨hge, heq⟩, _, _⟩
        have hlt := hlc.2
        have : bit h x r = bit h x ((b x).length + 1) := by rw [bit_up]; omega
        exact ((bit_inj (Nat.le_of_lt hr) (by omega)).1 this).2
      · rintro rfl
        have hlt := hlc.2
        exact ⟨⟨by rw [bit_up]; omega, by rw [bit_up]; omega⟩, trivial, hr⟩
  · rw [length_drop_ne _ _ exc]
    have h2 : decide (bit h c (b c).length = bit h x r) = false := by
      rw [decide_eq_false_iff_not]; intro k; exact exc ((bit_inj (Nat.le_of_lt hlc.2) (Nat.le_of_lt hr)).1 k).1.symm
    rw [h2, Bool.xor_false]
    constructor
    · rintro (h | ⟨_, ex, _⟩)
      · exact (hnx x r hr hxw hFx).1 h
      · exact absurd ex exc
    · intro h; exact .inl ((hnx x r hr hxw hFx).2 h)

theorem after_testBit {w h F nx c : Nat} {b : Board} {p : Player}
    (hlc : b.Legal w h c)
    (hnx : ∀ x r, r ≤ h → x < w → F.testBit x = true → (nx.testBit (bit h x r) = true ↔ r = (b x).length)) :
    ∀ x r, r ≤ h → x < w → F.testBit x = true →
      ((after nx (2 ^ bit h c (b c).length)).testBit (bit h x r) = true ↔ r = ((b.drop p c) x).length) := by
  intro x r hr hxw hFx
  unfold after
  simp only [xor_eq, shl_eq, Nat.testBit_xor, Nat.testBit_two_pow, Nat.testBit_shiftLeft]
  have hlc2 := hlc.2
  by_cases exc : x = c
  · subst exc
    rw [length_drop_same]
    by_cases er0 : r = (b x).length
    · subst er0
      have h1 := (hnx x (b x).length hr hxw hFx).2 rfl
      have h2 : decide (bit h x (b x).length = bit h x (b x).length) = true := decide_eq_true rfl
      have h3 : (decide (1 ≤ bit h x (b x).length) && decide (bit h x (b x).length = bit h x (b x).length - 1)) = false := by
        by_cases h0 : 1 ≤ bit h x (b x).length
        · rw [decide_eq_true h0, Bool.true_and, decide_eq_false (by omega)]
        · rw [decide_eq_false h0, Bool.false_and]
      rw [h1, h2, h3]; simp
    · have h1 : nx.testBit (bit h x r) = false := by
        rw [Bool.eq_false_iff]; intro k; exact er0 ((hnx x r hr hxw hFx).1 k)
      have h2 : decide (bit h x (b x).length = bit h x r) = false := by
        rw [decide_eq_false_iff_not]; intro k; exact er0 ((bit_inj (Nat.le_of_lt hlc2) hr).1 k).2.symm
      rw [h1, h2, Bool.xor_self, Bool.false_xor, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq]
      constructor
      · rintro ⟨hge, heq⟩
        have : bit h x r = bit h x ((b x).length + 1) := by rw [bit_up]; omega
        exact ((bit_inj hr (by omega)).1 this).2
      · rintro rfl
        exact ⟨by rw [bit_up]; omega, by rw [bit_up]; omega⟩
  · rw [length_drop_ne _ _ exc]
    have h2 : decide (bit h c (b c).length = bit h x r) = false := by
      rw [decide_eq_false_iff_not]; intro k; exact exc ((bit_inj (Nat.le_of_lt hlc2) hr).1 k).1.symm
    have h3 : (decide (1 ≤ bit h x r) && decide (bit h c (b c).length = bit h x r - 1)) = false := by
      by_cases h1 : 1 ≤ bit h x r
      · rw [decide_eq_true h1, Bool.true_and, decide_eq_false_iff_not]; intro k
        have : bit h x r = bit h c ((b c).length + 1) := by rw [bit_up]; omega
        exact exc ((bit_inj hr (by omega)).1 this).1
      · rw [decide_eq_false h1, Bool.false_and]
    rw [h2, h3, Bool.xor_false, Bool.xor_false]
    exact hnx x r hr hxw hFx

/-! ## Sentinel-Row Completion for `checkDuelExit` -/

/-- Sets sentinel bit `(c, h)` for every full column `c < w` in `F`, leaving all cells `r < h` untouched. -/
def fullMask (h F : Nat) (b : Board) : Nat → Nat
  | 0 => 0
  | w + 1 =>
    let rest := fullMask h F b w
    if F.testBit w = true ∧ (b w).length = h then rest ||| 2 ^ bit h w h else rest

theorem testBit_fullMask {h F : Nat} {b : Board} :
    ∀ (w c r : Nat), r ≤ h →
      ((fullMask h F b w).testBit (bit h c r) = true ↔
        c < w ∧ F.testBit c = true ∧ r = h ∧ (b c).length = h) := by
  intro w
  induction w with
  | zero => intro c r _; simp [fullMask]
  | succ w ih =>
    intro c r hr
    unfold fullMask
    split
    · next hcond =>
      rw [Nat.testBit_or, Bool.or_eq_true, ih c r hr, Nat.testBit_two_pow, decide_eq_true_eq]
      constructor
      · rintro (⟨h1, h2, h3, h4⟩ | heq)
        · exact ⟨by omega, h2, h3, h4⟩
        · obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_refl h) hr).1 heq
          exact ⟨by omega, hcond.1, rfl, hcond.2⟩
      · rintro ⟨h1, h2, rfl, h4⟩
        by_cases ec : c = w
        · subst ec; exact .inr rfl
        · exact .inl ⟨by omega, h2, rfl, h4⟩
    · next hcond =>
      rw [ih c r hr]
      constructor
      · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, h2, h3, h4⟩
      · rintro ⟨h1, h2, rfl, h4⟩
        have hne : c ≠ w := fun e => by subst e; exact hcond ⟨h2, h4⟩
        exact ⟨by omega, h2, rfl, h4⟩

/-- Completing `nx` on sentinel row `h` does not change any mask restricted to `r < h`. -/
theorem eq_and_of_lt_h {h x y m : Nat}
    (hxy : ∀ c r, r < h → x.testBit (bit h c r) = y.testBit (bit h c r))
    (hm : ∀ c, m.testBit (bit h c h) = false) :
    (x &&& m) = (y &&& m) := by
  apply Nat.eq_of_testBit_eq; intro i
  obtain ⟨c, r, hr, rfl⟩ := exists_bit h i
  rw [Nat.testBit_and, Nat.testBit_and]
  by_cases erh : r = h
  · subst erh; rw [hm c, Bool.and_false, Bool.and_false]
  · rw [hxy c r (by omega)]

theorem nx_pad_on_lt {h F w nx : Nat} {b : Board} :
    ∀ c r, r < h →
      ((nx &&& colCells h F w) ||| fullMask h F b w).testBit (bit h c r) =
      (nx &&& colCells h F w).testBit (bit h c r) := by
  intro c r hr
  rw [Nat.testBit_or]
  have hf : (fullMask h F b w).testBit (bit h c r) = false := by
    rw [Bool.eq_false_iff]; intro ht
    have := (testBit_fullMask w c r (Nat.le_of_lt hr)).1 ht; omega
  rw [hf, Bool.or_false]

theorem colCells_sentinel_false {h F w c : Nat} : (colCells h F w).testBit (bit h c h) = false := by
  rw [Bool.eq_false_iff]; intro ht
  have := (testBit_colCells (Nat.le_refl h)).1 ht; omega

theorem column_sentinel_false {h k c : Nat} : (column h h k).testBit (bit h c h) = false := by
  rw [Bool.eq_false_iff]; intro ht
  have := (testBit_column (Nat.le_succ h) (Nat.le_refl h)).1 ht; omega

theorem checkDuelExit_pad {g : Goal} {mine opp nx : Nat} {tempo : TempoKind} {kappa : Polarity}
    {ex : DuelExit} {b : Board} :
    checkDuelExit g mine opp nx tempo kappa ex =
    checkDuelExit g mine opp ((nx &&& colCells g.h g.footprint g.w) ||| fullMask g.h g.footprint b g.w) tempo kappa ex := by
  generalize hnx'_def : (nx &&& colCells g.h g.footprint g.w) ||| fullMask g.h g.footprint b g.w = nx'
  have hcells_eq : (nx &&& colCells g.h g.footprint g.w) = (nx' &&& colCells g.h g.footprint g.w) := by
    apply Nat.eq_of_testBit_eq; intro i
    obtain ⟨c, r, hr, rfl⟩ := exists_bit g.h i
    rw [Nat.testBit_and, Nat.testBit_and]
    by_cases erh : r = g.h
    · subst erh; rw [colCells_sentinel_false, Bool.and_false, Bool.and_false]
    · have hrh : r < g.h := by omega
      rw [← hnx'_def, nx_pad_on_lt c r hrh, Nat.testBit_and, Bool.and_assoc, Bool.and_self]
  have hland_in : ∀ c, g.footprint.testBit c = true → c < g.w → landing g.h nx c = landing g.h nx' c := by
    intro c hFc hcw
    apply Nat.eq_of_testBit_eq; intro i
    obtain ⟨x, r, hr, rfl⟩ := exists_bit g.h i
    rw [landing, landing, land_eq, land_eq, Nat.testBit_and, Nat.testBit_and]
    by_cases erh : r = g.h
    · subst erh; rw [column_sentinel_false, Bool.and_false, Bool.and_false]
    · have hrh : r < g.h := by omega
      rw [← hnx'_def, nx_pad_on_lt x r hrh, Nat.testBit_and]
      by_cases exc : x = c
      · subst exc
        have hc1 : (colCells g.h g.footprint g.w).testBit (bit g.h x r) = true :=
          (testBit_colCells hr).2 ⟨hcw, hFc, hrh⟩
        rw [hc1, Bool.and_true]
      · have hc0 : (column g.h g.h c).testBit (bit g.h x r) = false := by
          rw [Bool.eq_false_iff]; intro ht; exact exc ((testBit_column (Nat.le_succ g.h) hr).1 ht).1
        rw [hc0, Bool.and_false, Bool.and_false]
  have hafter_cells : ∀ m, (after nx m &&& colCells g.h g.footprint g.w) =
      (after nx' m &&& colCells g.h g.footprint g.w) := by
    intro m
    apply Nat.eq_of_testBit_eq; intro i
    obtain ⟨x, r, hr, rfl⟩ := exists_bit g.h i
    rw [Nat.testBit_and, Nat.testBit_and]
    by_cases erh : r = g.h
    · subst erh; rw [colCells_sentinel_false, Bool.and_false, Bool.and_false]
    · have hrh : r < g.h := by omega
      by_cases hxf : x < g.w ∧ g.footprint.testBit x = true
      · have hc1 : (colCells g.h g.footprint g.w).testBit (bit g.h x r) = true :=
          (testBit_colCells hr).2 ⟨hxf.1, hxf.2, hrh⟩
        rw [hc1, Bool.and_true, Bool.and_true]
        rw [← hnx'_def, after, after, xor_eq, xor_eq, xor_eq, xor_eq,
          Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_xor,
          nx_pad_on_lt x r hrh, Nat.testBit_and, hc1, Bool.and_true]
      · have hc0 : (colCells g.h g.footprint g.w).testBit (bit g.h x r) = false := by
          rw [Bool.eq_false_iff]; intro ht
          have k := (testBit_colCells hr).1 ht; exact hxf ⟨k.1, k.2.1⟩
        rw [hc0, Bool.and_false, Bool.and_false]
  clear hnx'_def
  cases ex with
  | win => rfl
  | onTop =>
    simp only [checkDuelExit, checkOnTopCore]
    cases tempo with
    | linear tin tout =>
      cases tin with
      | false =>
        cases tout <;> (dsimp only; simp only [land_eq]; rw [hcells_eq])
      | true =>
        by_cases h1 : g.footprint = 2 ^ Nat.log2 g.footprint ∧ Nat.log2 g.footprint < g.w
        · have hFc : g.footprint.testBit (Nat.log2 g.footprint) = true := by
            generalize hc : Nat.log2 g.footprint = c
            rw [hc] at h1
            rw [h1.1, Nat.testBit_two_pow, decide_eq_true rfl]
          have hfl := hland_in (Nat.log2 g.footprint) hFc h1.2
          cases tout <;> (dsimp only; rw [hfl]; simp only [land_eq]; rw [hafter_cells])
        · have hf : ∀ a, both (Nat.beq g.footprint (Nat.pow 2 (Nat.log2 g.footprint)))
              (both (Nat.blt (Nat.log2 g.footprint) g.w) a) = false := by
            intro a; rw [Bool.eq_false_iff]; intro ht
            simp only [both_iff, beq_iff, Nat.blt_eq, Nat.pow_eq] at ht
            exact h1 ⟨ht.1, ht.2.1⟩
          cases tout <;> (dsimp only; rw [hf, hf])
    | swap =>
      by_cases h1 : g.footprint = 2 ^ Nat.log2 g.footprint ∧ Nat.log2 g.footprint < g.w
      · have hFc : g.footprint.testBit (Nat.log2 g.footprint) = true := by
          generalize hc : Nat.log2 g.footprint = c
          rw [hc] at h1
          rw [h1.1, Nat.testBit_two_pow, decide_eq_true rfl]
        have hfl := hland_in (Nat.log2 g.footprint) hFc h1.2
        have hfi : firstsCol g.h nx (Nat.log2 g.footprint) = firstsCol g.h nx' (Nat.log2 g.footprint) := by
          simp only [firstsCol, hfl]
        have hsi : secondsCol g.h nx (Nat.log2 g.footprint) = secondsCol g.h nx' (Nat.log2 g.footprint) := by
          simp only [secondsCol, hfl]
        dsimp only; rw [hfl, hfi, hsi]
      · have hf : ∀ a, both (Nat.beq g.footprint (Nat.pow 2 (Nat.log2 g.footprint)))
            (both (Nat.blt (Nat.log2 g.footprint) g.w) a) = false := by
          intro a; rw [Bool.eq_false_iff]; intro ht
          simp only [both_iff, beq_iff, Nat.blt_eq, Nat.pow_eq] at ht
          exact h1 ⟨ht.1, ht.2.1⟩
        dsimp only; rw [hf, hf]
  | pair c1 c2 =>
    simp only [checkDuelExit, checkPairInF]
    cases tempo with
    | swap => rfl
    | linear tin tout =>
      cases tin with
      | true => rfl
      | false =>
        cases tout with
        | true => rfl
        | false =>
          by_cases hc : c1 < g.w ∧ c2 < g.w ∧ g.footprint.testBit c1 = true ∧ g.footprint.testBit c2 = true
          · obtain ⟨hc1, hc2, hf1, hf2⟩ := hc
            dsimp only
            rw [hland_in c1 hf1 hc1, hland_in c2 hf2 hc2]
            have hac := hafter_cells (Nat.lor (landing g.h nx' c1) (landing g.h nx' c2))
            simp only [land_eq]
            rw [hac]
          · have hf : ∀ a, both (Nat.blt c1 g.w) (both (Nat.blt c2 g.w)
                (both (Bool.not (Nat.beq c1 c2)) (both (Nat.testBit g.footprint c1)
                  (both (Nat.testBit g.footprint c2) a)))) = false := by
              intro a
              rw [Bool.eq_false_iff]; intro ht
              simp only [both_iff, Nat.blt_eq] at ht
              exact hc ⟨ht.1, ht.2.1, ht.2.2.2.1, ht.2.2.2.2.1⟩
            dsimp only; rw [hf, hf]
  | switch c1 c2 =>
    simp only [checkDuelExit, checkSwitchInF]
    cases tempo with
    | swap => rfl
    | linear tin tout =>
      cases tin with
      | true => rfl
      | false =>
        cases tout with
        | true => rfl
        | false =>
          by_cases hc : c1 < g.w ∧ c2 < g.w ∧ g.footprint.testBit c1 = true ∧ g.footprint.testBit c2 = true
          · obtain ⟨hc1, hc2, hf1, hf2⟩ := hc
            have hfl1 := hland_in c1 hf1 hc1
            have hfl2 := hland_in c2 hf2 hc2
            have hfi : firstsCol g.h nx c1 = firstsCol g.h nx' c1 := by simp only [firstsCol, hfl1]
            have hsi : secondsCol g.h nx c1 = secondsCol g.h nx' c1 := by simp only [secondsCol, hfl1]
            have hfj : firstsCol g.h nx c2 = firstsCol g.h nx' c2 := by simp only [firstsCol, hfl2]
            have hsj : secondsCol g.h nx c2 = secondsCol g.h nx' c2 := by simp only [secondsCol, hfl2]
            dsimp only
            simp only [land_eq, xor_eq]
            rw [hfl1, hfl2, hfi, hsi, hfj, hsj, hcells_eq]
          · have hf : ∀ a, both (Nat.blt c1 g.w) (both (Nat.blt c2 g.w)
                (both (Bool.not (Nat.beq c1 c2)) (both (Nat.testBit g.footprint c1)
                  (both (Nat.testBit g.footprint c2) a)))) = false := by
              intro a
              rw [Bool.eq_false_iff]; intro ht
              simp only [both_iff, Nat.blt_eq] at ht
              exact hc ⟨ht.1, ht.2.1, ht.2.2.2.1, ht.2.2.2.2.1⟩
            dsimp only; rw [hf, hf]

/-! ## Soundness of Generalized 2–4 Column DAG `checkDuel` -/

theorem checkDuelStates_lt {g : Goal} {t : DuelTable} :
    ∀ n, checkDuelStates g t n = true → ∀ idx, idx < n → checkDuelState g t idx = true := by
  intro n
  induction n with
  | zero => intro _ idx hlt; omega
  | succ n ih =>
    intro h idx hlt
    change both (checkDuelStates g t n) (checkDuelState g t n) = true at h
    rw [both_iff] at h
    by_cases e : idx = n
    · subst e; exact h.2
    · exact ih h.1 idx (by omega)

theorem checkDuel_sound {t : DuelTable} {g : Goal} (hc : checkDuel t g = true) : Valid g := by
  unfold checkDuel at hc
  dsimp only at hc
  simp only [both_iff, beq_iff, Nat.blt_eq, Nat.ble_eq] at hc
  obtain ⟨_, _, hcols_ok, hmask_eq, hnpos, hstates_ok, hroot_ok⟩ := hc
  have hF_iff : ∀ c, g.footprint.testBit c = true ↔ c ∈ t.cols := fun c => by
    rw [← hmask_eq, colsMask_testBit]
  have hcol_lt : ∀ c, c ∈ t.cols → c < g.w := colsDistinctInBounds_mem hcols_ok
  let cells := colCells g.h g.footprint g.w
  -- Strong induction on state index `idx < t.states.size` (topological order `j < idx`).
  have state_sound : ∀ idx, idx < t.states.size → ∀ st, t.states[idx]? = some st →
      ∀ p b,
        Fits g.w g.h b →
        (∀ c r, r ≤ g.h → (g.mine0 ||| st.pb).testBit (bit g.h c r) = true → b.Has p c r) →
        (∀ c r, c < g.w → g.footprint.testBit c = true → b.Has p.other c r →
          ((g.opp0 &&& cells) ||| st.ob).testBit (bit g.h c r) = true) →
        (∀ c r, r < g.h → c < g.w → g.footprint.testBit c = true →
          (st.nx.testBit (bit g.h c r) = true ↔ r = (b c).length)) →
        ¬b.Four g.w g.h p →
        RegionHolds g.w g.h p g.footprint g.threats st.tempo st.kappa b := by
    intro idx
    induction idx using Nat.strongRecOn with
    | ind idx ih =>
      intro hidx st hst p b hfb hmine hopp hnx hnot4
      have hcs := checkDuelStates_lt t.states.size hstates_ok idx hidx
      unfold checkDuelState at hcs
      rw [hst] at hcs
      dsimp only at hcs
      cases hex : st.exit? with
      | some ex =>
        rw [hex] at hcs
        dsimp only at hcs
        rw [checkDuelExit_pad (b := b)] at hcs
        have hgm_pad : GoalMatches
            ({ w := g.w, h := g.h, mine0 := g.mine0 ||| st.pb,
               opp0 := (g.opp0 &&& cells) ||| st.ob,
               next0 := (st.nx &&& cells) ||| fullMask g.h g.footprint b g.w,
               footprint := g.footprint, threats := g.threats,
               tempo := st.tempo, kappa := st.kappa } : Goal) p b := by
          refine { fits := hfb, mine := hmine, opp := hopp, next := ?_, not_four := hnot4 }
          intro c r hr hcw hFc
          dsimp only at hr hcw hFc
          by_cases erh : r = g.h
          · subst erh
            rw [Nat.testBit_or, Nat.testBit_and, colCells_sentinel_false, Bool.and_false,
              Bool.false_or, testBit_fullMask g.w c g.h (Nat.le_refl _)]
            constructor
            · rintro ⟨_, _, _, e⟩; exact e.symm
            · intro e; exact ⟨hcw, hFc, rfl, e.symm⟩
          · have hrh : r < g.h := by omega
            rw [nx_pad_on_lt c r hrh, Nat.testBit_and,
              (testBit_colCells hr).2 ⟨hcw, hFc, hrh⟩, Bool.and_true]
            exact hnx c r hrh hcw hFc
        cases ex with
        | onTop => exact checkOnTopCore_sound hcs p b hgm_pad
        | pair c1 c2 => exact checkPairInF_sound hcs p b hgm_pad
        | switch c1 c2 => exact checkSwitchInF_sound hcs p b hgm_pad
        | win =>
          exfalso
          exact hnot4 (board_of_four hfb hmine hcs)
      | none =>
        rw [hex] at hcs
        simp only [both_iff] at hcs
        obtain ⟨hokBlk, hokNE, hokHO, hokMv⟩ := hcs
        have hbl : OppBlocked g.w g.h g.footprint g.threats b p :=
          noDirectThreats_sound hokBlk
            (fun c r hcw hrh hFf => by
              rw [lor_eq, xor_eq, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
            (fun c r hcw hFc hh => by
              rw [lor_eq, lor_eq, land_eq, Nat.testBit_or, hopp c r hcw hFc hh, Bool.or_true])
        refine RegionHolds.mk hfb hbl ?_ ?_ ?_
        · -- `kappa = .mu ∧ canSpill = false → nonempty`
          intro hmu hns _
          rw [hmu, hns] at hokNE
          simp only [beq_self_eq_true, Bool.and_self, ite_true, some?_iff, ne_zero_iff, land_eq] at hokNE
          obtain ⟨i, hi⟩ := hokNE
          obtain ⟨c, r, hr, rfl⟩ := exists_bit g.h i
          rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
          obtain ⟨hbit, hcw, hFc, hrh⟩ := hi
          have er := (hnx c r hrh hcw hFc).1 hbit
          exact ⟨c, hcw, hFc, by omega⟩
        · -- `canHandoff = true → handoff_step`
          intro hch _
          simp only [hch, ite_true] at hokHO
          cases hho : st.handoff? with
          | none => rw [hho] at hokHO; simp at hokHO
          | some pair =>
            obtain ⟨d, nextOpt⟩ := pair
            rw [hho] at hokHO
            simp only [both_iff, some?_iff, List.contains_iff_mem] at hokHO
            obtain ⟨hd_mem, hy_ne, hrest⟩ := hokHO
            have hdw : d < g.w := hcol_lt d hd_mem
            have hFd : g.footprint.testBit d = true := (hF_iff d).2 hd_mem
            obtain ⟨hld_lt, hy_eq⟩ := landing_spec_lt hdw hFd hnx hy_ne
            have hld : b.Legal g.w g.h d := ⟨hdw, hld_lt⟩
            refine ⟨d, hFd, hld, ?_⟩
            cases nextOpt with
            | none =>
              left
              obtain ⟨i, hi⟩ := ne_zero_iff.1 (some?_iff.1 hrest)
              rw [land_eq, Nat.testBit_and, Bool.and_eq_true, hy_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hi
              have hw : (winning g.h (g.mine0 ||| st.pb)).testBit (bit g.h d (b d).length) = true := hi.2 ▸ hi.1
              exact four_of_disc (hfb.drop hld) (fun x r hr hm => has_drop.2 (.inl (hmine x r hr hm)))
                (Nat.le_of_lt hld_lt) hw (has_drop.2 (.inr ⟨rfl, rfl, rfl⟩))
            | some j =>
              simp only [both_iff, Nat.blt_eq] at hrest
              obtain ⟨hj_lt, hjs⟩ := hrest
              cases hsj : t.states[j]? with
              | none => rw [hsj] at hjs; simp at hjs
              | some sj =>
                rw [hsj] at hjs
                simp only [both_iff, beq_iff, beq_iff_eq] at hjs
                obtain ⟨he_ob, he_pb, he_nx, he_t, he_k⟩ := hjs
                by_cases hwin : (b.drop p d).Four g.w g.h p
                · exact .inl hwin
                · right
                  have hr := ih j hj_lt (by omega) sj hsj p (b.drop p d) (hfb.drop hld)
                    (fun x r hr hm => by
                      rw [he_pb, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hm
                      rcases hm with hm | hy
                      · exact has_drop.2 (.inl (hmine x r hr (by rw [Nat.testBit_or, hm]; rfl)))
                      · rw [Nat.testBit_or, Bool.or_eq_true] at hy
                        rcases hy with hp | hy
                        · exact has_drop.2 (.inl (hmine x r hr (by rw [Nat.testBit_or, hp, Bool.or_true])))
                        · rw [hy_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hy
                          obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hld_lt) hr).1 hy
                          exact has_drop.2 (.inr ⟨rfl, rfl, rfl⟩))
                    (fun x r hxw hFx hh => by
                      rw [he_ob]
                      exact hopp x r hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1))
                    (fun x r hr hxw hFx => by
                      rw [he_nx, hy_eq]; exact nextInCol_testBit_lt hFd hld hnx x r hr hxw hFx)
                    hwin
                  rwa [he_t, he_k] at hr
        · -- `opp_step`
          intro h4 c hFc hlc
          have hc_mem : c ∈ t.cols := (hF_iff c).1 hFc
          have hmv := List.all_eq_true.1 hokMv c hc_mem
          obtain ⟨hm_eq, hm_ne⟩ := landing_of_legal_lt hFc hlc hnx
          have hm0 : Nat.beq (landing g.h st.nx c) 0 = false := by
            rw [Bool.eq_false_iff]; intro h0; exact hm_ne (beq_iff.1 h0)
          rw [hm0] at hmv
          change both _ _ = true at hmv
          rw [both_iff] at hmv
          obtain ⟨hokOpp, hbr_chk⟩ := hmv
          have hopp1 : ∀ x r, x < g.w → g.footprint.testBit x = true → (b.drop p.other c).Has p.other x r →
              ((g.opp0 &&& cells) ||| (st.ob ||| landing g.h st.nx c)).testBit (bit g.h x r) = true := by
            intro x r hxw hFx hh
            rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
            · have h0 := hopp x r hxw hFx hh
              rw [Nat.testBit_or, Bool.or_eq_true] at h0
              rw [Nat.testBit_or, Nat.testBit_or]
              rcases h0 with h0 | h0 <;> simp [h0]
            · rw [Nat.testBit_or, Nat.testBit_or, hm_eq, Nat.testBit_two_pow, decide_eq_true rfl]; simp
          have hbl1 : OppBlocked g.w g.h g.footprint g.threats (b.drop p.other c) p :=
            noDirectThreats_sound hokOpp
              (fun x r hxw hrh hFf => by
                rw [lor_eq, lor_eq, xor_eq, Nat.testBit_or, Nat.testBit_or,
                  (testBit_outside (by omega)).2 ⟨hxw, hrh, hFf⟩, Bool.true_or, Bool.true_or])
              (fun x r hxw hFx hh => by
                have h1 := hopp1 x r hxw hFx hh
                rw [Nat.testBit_or, Bool.or_eq_true] at h1
                simp only [lor_eq, land_eq, Nat.testBit_or, Bool.or_eq_true]
                rcases h1 with h1 | h1
                · left; right; exact h1
                · right; rw [Nat.testBit_or, Bool.or_eq_true] at h1; exact h1)
          refine ⟨hbl1, ?_⟩
          cases hlu : lookupBranch c st.moves with
          | none => rw [hlu] at hbr_chk; simp at hbr_chk
          | some br =>
            rw [hlu] at hbr_chk
            have hnx1 : ∀ x r, r < g.h → x < g.w → g.footprint.testBit x = true →
                ((nextInCol g.h st.nx (landing g.h st.nx c) c).testBit (bit g.h x r) = true ↔
                  r = ((b.drop p.other c) x).length) := by
              rw [hm_eq]; exact nextInCol_testBit_lt hFc hlc hnx
            cases br with
            | winTop =>
              left
              obtain ⟨i, hi⟩ := ne_zero_iff.1 (some?_iff.1 hbr_chk)
              obtain ⟨x, r, hr, rfl⟩ := exists_bit g.h i
              simp only [land_eq, shl_eq, Nat.testBit_and, Bool.and_eq_true, Nat.testBit_shiftLeft,
                decide_eq_true_eq, testBit_column (Nat.le_succ g.h) hr] at hi
              obtain ⟨hw, ⟨hge, hm_sh⟩, rfl, hrh⟩ := hi
              rw [hm_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hm_sh
              have hbit : bit g.h x r = bit g.h x ((b x).length + 1) := by rw [bit_up]; omega
              have hlc2 := hlc.2
              obtain ⟨_, rfl⟩ := (bit_inj hr (by omega)).1 hbit
              have hld : (b.drop p.other x).Legal g.w g.h x := ⟨hlc.1, by rw [length_drop_same]; exact hrh⟩
              refine ⟨x, hFc, hld, .inl ?_⟩
              exact four_of_disc ((hfb.drop hlc).drop hld)
                (fun y ry hry hm => has_mine.2 (.inl (hmine y ry hry hm)))
                (Nat.le_of_lt hrh) hw (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
            | replyWin d =>
              left
              simp only [both_iff, some?_iff, List.contains_iff_mem] at hbr_chk
              obtain ⟨hd_mem, hy_ne, hw_ne⟩ := hbr_chk
              have hdw : d < g.w := hcol_lt d hd_mem
              have hFd : g.footprint.testBit d = true := (hF_iff d).2 hd_mem
              obtain ⟨hld_lt, hy_eq⟩ := landing_spec_lt hdw hFd hnx1 hy_ne
              have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, hld_lt⟩
              refine ⟨d, hFd, hld, .inl ?_⟩
              obtain ⟨i, hi⟩ := ne_zero_iff.1 hw_ne
              rw [land_eq, Nat.testBit_and, Bool.and_eq_true, hy_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hi
              have hw : (winning g.h (g.mine0 ||| st.pb)).testBit (bit g.h d ((b.drop p.other c) d).length) = true :=
                hi.2 ▸ hi.1
              exact four_of_disc ((hfb.drop hlc).drop hld)
                (fun y ry hry hm => has_mine.2 (.inl (hmine y ry hry hm)))
                (Nat.le_of_lt hld_lt) hw (has_mine.2 (.inr ⟨rfl, rfl⟩))
            | reply d j =>
              left
              simp only [both_iff, some?_iff, Nat.blt_eq, List.contains_iff_mem] at hbr_chk
              obtain ⟨hd_mem, hy_ne, hj_lt, hjs⟩ := hbr_chk
              have hdw : d < g.w := hcol_lt d hd_mem
              have hFd : g.footprint.testBit d = true := (hF_iff d).2 hd_mem
              obtain ⟨hld_lt, hy_eq⟩ := landing_spec_lt hdw hFd hnx1 hy_ne
              have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, hld_lt⟩
              refine ⟨d, hFd, hld, ?_⟩
              cases hsj : t.states[j]? with
              | none => rw [hsj] at hjs; simp at hjs
              | some sj =>
                rw [hsj] at hjs
                simp only [both_iff, beq_iff, beq_iff_eq] at hjs
                obtain ⟨he_ob, he_pb, he_nx, he_t, he_k⟩ := hjs
                by_cases hwin : ((b.drop p.other c).drop p d).Four g.w g.h p
                · exact .inl hwin
                · right
                  have hr := ih j hj_lt (by omega) sj hsj p ((b.drop p.other c).drop p d) ((hfb.drop hlc).drop hld)
                    (fun x r hr hm => by
                      rw [he_pb, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hm
                      rcases hm with hm | hy
                      · exact has_mine.2 (.inl (hmine x r hr (by rw [Nat.testBit_or, hm]; rfl)))
                      · rw [Nat.testBit_or, Bool.or_eq_true] at hy
                        rcases hy with hp | hy
                        · exact has_mine.2 (.inl (hmine x r hr (by rw [Nat.testBit_or, hp, Bool.or_true])))
                        · rw [hy_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hy
                          obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hld_lt) hr).1 hy
                          exact has_mine.2 (.inr ⟨rfl, rfl⟩))
                    (fun x r hxw hFx hh => by
                      rw [he_ob]
                      exact hopp1 x r hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1))
                    (fun x r hr hxw hFx => by
                      rw [he_nx, hy_eq]; exact nextInCol_testBit_lt hFd hld hnx1 x r hr hxw hFx)
                    hwin
                  rwa [he_t, he_k] at hr
            | spill j =>
              right
              simp only [both_iff, Nat.blt_eq] at hbr_chk
              obtain ⟨hsp, hj_lt, hjs⟩ := hbr_chk
              cases hsj : t.states[j]? with
              | none => rw [hsj] at hjs; simp at hjs
              | some sj =>
                rw [hsj] at hjs
                simp only [both_iff, beq_iff, beq_iff_eq] at hjs
                obtain ⟨he_ob, he_pb, he_nx, he_t, he_k⟩ := hjs
                refine ⟨hsp, ?_⟩
                have hr := ih j hj_lt (by omega) sj hsj p (b.drop p.other c) (hfb.drop hlc)
                  (fun x r hr hm => by rw [he_pb] at hm; exact has_drop.2 (.inl (hmine x r hr hm)))
                  (fun x r hxw hFx hh => by rw [he_ob]; exact hopp1 x r hxw hFx hh)
                  (fun x r hr hxw hFx => by rw [he_nx]; exact hnx1 x r hr hxw hFx)
                  (not_four_drop (player_ne_other p) h4)
                rwa [he_t, he_k] at hr
  -- Instantiate `state_sound` at root `t.states.size - 1`.
  cases hroot : t.states[t.states.size - 1]? with
  | none => rw [hroot] at hroot_ok; simp at hroot_ok
  | some root =>
    rw [hroot] at hroot_ok
    simp only [both_iff, beq_iff, beq_iff_eq] at hroot_ok
    obtain ⟨hob0, hpb0, hnx0, htempo0, hkap0⟩ := hroot_ok
    intro p b hgm
    have hr := state_sound (t.states.size - 1) (by omega) root hroot p b hgm.fits
      (fun c r hr hm => by rw [hpb0, Nat.or_zero] at hm; exact hgm.mine c r hr hm)
      (fun c r hcw hFc hh => by
        rw [hob0, Nat.or_zero, Nat.testBit_and, hgm.opp c r hcw hFc hh,
          (testBit_colCells (Nat.le_of_lt (hgm.fits.has hh).2)).2 ⟨hcw, hFc, (hgm.fits.has hh).2⟩]; rfl)
      (fun c r hr hcw hFc => by
        rw [hnx0, land_eq, Nat.testBit_and, (testBit_colCells (Nat.le_of_lt hr)).2 ⟨hcw, hFc, hr⟩, Bool.and_true]
        exact hgm.next c r (Nat.le_of_lt hr) hcw hFc)
      hgm.not_four
    rwa [htempo0, hkap0] at hr

/-! ## Helper Lemmas for `DagTree` and Whole-Board Safety -/

theorem not_four_of_no_winning {w h opp nx c : Nat} {b : Board} {q : Player}
    (hfb : Fits w h b) (hno4 : ¬b.Four w h q) (hlc : b.Legal w h c)
    (hopp : ∀ x r, x < w → b.Has q x r → opp.testBit (bit h x r) = true)
    (hnx : ∀ x r, r ≤ h → x < w → (nx.testBit (bit h x r) = true ↔ r = (b x).length))
    (hwin0 : (winning h opp &&& rows h h w) &&& nx = 0) :
    ¬(b.drop q c).Four w h q := by
  intro h4
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := line_of_board
    (P := fun idx => ∃ x r, x < w ∧ r < h ∧ idx = bit h x r ∧ (b.drop q c).Has q x r)
    (fun x r hh =>
      let ⟨hxw, hrh⟩ := (hfb.drop hlc).has hh
      ⟨x, r, hxw, hrh, rfl, hh⟩) h4
  have hstep_pos : 0 < d := by rcases hd with rfl | rfl | rfl | rfl <;> omega
  -- Either all 4 cells are already in `b` (contradicting `hno4`), or one of them is the newly dropped `(c, (b c).length)`.
  have old_or_new : ∀ idx, (∃ x r, x < w ∧ r < h ∧ idx = bit h x r ∧ (b.drop q c).Has q x r) →
      opp.testBit idx = true ∨ idx = bit h c (b c).length := by
    rintro idx ⟨x, r, hxw, hrh, rfl, hh⟩
    rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
    · exact .inl (hopp x r hxw hh)
    · exact .inr rfl
  have kill_compl : (completes d opp).testBit (bit h c (b c).length) = true → False := by
    intro hc_bit
    have hw : (winning h opp).testBit (bit h c (b c).length) = true := winning_iff.2 ⟨d, hd, hc_bit⟩
    have hrow : (rows h h w).testBit (bit h c (b c).length) = true :=
      (testBit_rows (Nat.le_succ h) (Nat.le_of_lt hlc.2)).2 ⟨hlc.1, hlc.2⟩
    have hnx_c : nx.testBit (bit h c (b c).length) = true :=
      (hnx c (b c).length (Nat.le_of_lt hlc.2) hlc.1).2 rfl
    have ht : (((winning h opp &&& rows h h w) &&& nx).testBit (bit h c (b c).length)) = true := by
      rw [Nat.testBit_and, Nat.testBit_and, hw, hrow, hnx_c]; rfl
    rw [hwin0] at ht; simp at ht
  rcases old_or_new i h0 with o0 | e0
  · rcases old_or_new (i + d) h1 with o1 | e1
    · rcases old_or_new (i + 2 * d) h2 with o2 | e2
      · rcases old_or_new (i + 3 * d) h3 with o3 | e3
        · -- None of the 4 cells is `(c, (b c).length)`, so `b.Four w h q`!
          have all_old : ∀ idx, (∃ x r, x < w ∧ r < h ∧ idx = bit h x r ∧ (b.drop q c).Has q x r) →
              idx ≠ bit h c (b c).length → ∃ x r, x < w ∧ r < h ∧ idx = bit h x r ∧ b.Has q x r := by
            rintro idx ⟨x, r, hxw, hrh, rfl, hh⟩ hne
            rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
            · exact ⟨x, r, hxw, hrh, rfl, hh⟩
            · exact absurd rfl hne
          -- Even simpler: construct 4-bit mask and use `board_of_four` if none equals `bit h c (b c).length`,
          -- or check directly whether any of the 4 equals `bit h c (b c).length`:
          by_cases k0 : i = bit h c (b c).length
          · exact kill_compl (completes_iff.2 (.inl (by rw [← k0]; exact ⟨o1, o2, o3⟩)))
          · by_cases k1 : i + d = bit h c (b c).length
            · exact kill_compl (completes_iff.2 (.inr (.inl ⟨by omega, by rw [show bit h c (b c).length - d = i by omega]; exact o0,
                by rw [show bit h c (b c).length + d = i + 2 * d by omega]; exact o2,
                by rw [show bit h c (b c).length + 2 * d = i + 3 * d by omega]; exact o3⟩)))
            · by_cases k2 : i + 2 * d = bit h c (b c).length
              · exact kill_compl (completes_iff.2 (.inr (.inr (.inl ⟨by omega, by rw [show bit h c (b c).length - 2 * d = i by omega]; exact o0,
                  by rw [show bit h c (b c).length - d = i + d by omega]; exact o1,
                  by rw [show bit h c (b c).length + d = i + 3 * d by omega]; exact o3⟩))))
              · by_cases k3 : i + 3 * d = bit h c (b c).length
                · exact kill_compl (completes_iff.2 (.inr (.inr (.inr ⟨by omega, by rw [show bit h c (b c).length - 3 * d = i by omega]; exact o0,
                    by rw [show bit h c (b c).length - 2 * d = i + d by omega]; exact o1,
                    by rw [show bit h c (b c).length - d = i + 2 * d by omega]; exact o2⟩))))
                · obtain ⟨x0, r0, _, hr0, ex0, hb0⟩ := all_old i h0 k0
                  obtain ⟨x1, r1, _, hr1, ex1, hb1⟩ := all_old (i + d) h1 k1
                  obtain ⟨x2, r2, _, hr2, ex2, hb2⟩ := all_old (i + 2 * d) h2 k2
                  obtain ⟨x3, r3, _, hr3, ex3, hb3⟩ := all_old (i + 3 * d) h3 k3
                  let m4 := (2 ^ i ||| 2 ^ (i + d)) ||| (2 ^ (i + 2 * d) ||| 2 ^ (i + 3 * d))
                  apply hno4
                  refine board_of_four hfb (x := m4) ?_ (four_iff.2 ⟨d, i, hd, ?_, ?_, ?_, ?_⟩)
                  · intro x r hr hm
                    simp only [m4, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hm
                    rcases hm with (e | e) | (e | e)
                    · obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr0)).1 (e.symm.trans ex0); exact hb0
                    · obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr1)).1 (e.symm.trans ex1); exact hb1
                    · obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr2)).1 (e.symm.trans ex2); exact hb2
                    · obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr3)).1 (e.symm.trans ex3); exact hb3
                  · simp [m4]
                  · simp [m4]
                  · simp [m4]
                  · simp [m4]
        · exact kill_compl (completes_iff.2 (.inr (.inr (.inr ⟨by omega,
            by rw [show bit h c (b c).length - 3 * d = i by omega]; exact o0,
            by rw [show bit h c (b c).length - 2 * d = i + d by omega]; exact o1,
            by rw [show bit h c (b c).length - d = i + 2 * d by omega]; exact o2⟩))))
      · have o3 := (old_or_new (i + 3 * d) h3).resolve_right (by omega)
        exact kill_compl (completes_iff.2 (.inr (.inr (.inl ⟨by omega,
          by rw [show bit h c (b c).length - 2 * d = i by omega]; exact o0,
          by rw [show bit h c (b c).length - d = i + d by omega]; exact o1,
          by rw [show bit h c (b c).length + d = i + 3 * d by omega]; exact o3⟩))))
    · have o2 := (old_or_new (i + 2 * d) h2).resolve_right (by omega)
      have o3 := (old_or_new (i + 3 * d) h3).resolve_right (by omega)
      exact kill_compl (completes_iff.2 (.inr (.inl ⟨by omega,
        by rw [show bit h c (b c).length - d = i by omega]; exact o0,
        by rw [show bit h c (b c).length + d = i + 2 * d by omega]; exact o2,
        by rw [show bit h c (b c).length + 2 * d = i + 3 * d by omega]; exact o3⟩)))
  · have o1 := (old_or_new (i + d) h1).resolve_right (by omega)
    have o2 := (old_or_new (i + 2 * d) h2).resolve_right (by omega)
    have o3 := (old_or_new (i + 3 * d) h3).resolve_right (by omega)
    exact kill_compl (completes_iff.2 (.inl (by rw [← e0]; exact ⟨o1, o2, o3⟩)))

theorem oppBlocked_of_not_four_opp {w h : Nat} {b : Board} {p : Player}
    (hfb : Fits w h b) (hno4 : ¬b.Four w h p.other) :
    OppBlocked w h (allCols w) (ThreatMask.all w h) b p := by
  intro _ d i hG hli
  apply Classical.byContradiction; intro hnone
  have hall : ∀ k, k < 4 → ∃ c r, c < w ∧ r < h ∧ i + k * d = bit h c r ∧ b.Has p.other c r := by
    intro k hk
    obtain ⟨c, r, hrh, hcw, ek⟩ := on_board_of_linesIn_rows hli k hk
    have hhas : b.Has p.other c r := by
      apply Classical.byContradiction; intro hnh
      exact hnone ⟨k, hk, c, r, Nat.le_of_lt hrh, ek, hcw, testBit_allCols.2 hcw, hnh⟩
    exact ⟨c, r, hcw, hrh, ek, hhas⟩
  have hstep : IsStep h d := by
    rcases hG with ⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩
    · exact .inl rfl
    · exact .inr (.inl rfl)
    · exact .inr (.inr (.inl rfl))
    · exact .inr (.inr (.inr rfl))
  let m4 := (2 ^ i ||| 2 ^ (i + d)) ||| (2 ^ (i + 2 * d) ||| 2 ^ (i + 3 * d))
  apply hno4
  refine board_of_four hfb (x := m4) ?_ (four_iff.2 ⟨d, i, hstep, ?_, ?_, ?_, ?_⟩)
  · intro x r hr hm
    simp only [m4, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hm
    rcases hm with (e | e) | (e | e)
    · obtain ⟨c, r0, _, hr0, ek, hh⟩ := hall 0 (by omega)
      obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr0)).1 (by omega : bit h x r = bit h c r0); exact hh
    · obtain ⟨c, r0, _, hr0, ek, hh⟩ := hall 1 (by omega)
      obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr0)).1 (by omega : bit h x r = bit h c r0); exact hh
    · obtain ⟨c, r0, _, hr0, ek, hh⟩ := hall 2 (by omega)
      obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr0)).1 (by omega : bit h x r = bit h c r0); exact hh
    · obtain ⟨c, r0, _, hr0, ek, hh⟩ := hall 3 (by omega)
      obtain ⟨rfl, rfl⟩ := (bit_inj hr (Nat.le_of_lt hr0)).1 (by omega : bit h x r = bit h c r0); exact hh
  · simp [m4]
  · simp [m4]
  · simp [m4]
  · simp [m4]

theorem not_four_opp_of_four_false {w h opp : Nat} {b : Board} {p : Player}
    (hopp : ∀ c r, c < w → b.Has p.other c r → opp.testBit (bit h c r) = true)
    (hfb : Fits w h b) (hf : four h opp = false) : ¬b.Four w h p.other := by
  intro h4
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := line_of_board (P := fun idx => opp.testBit idx = true)
    (fun c r hh => hopp c r (hfb.has hh).1 hh) h4
  have ht : four h opp = true := four_iff.2 ⟨d, i, hd, h0, h1, h2, h3⟩
  rw [hf] at ht; simp at ht

/-- Semantic soundness predicate for a single `DagReply` checked under `(w, h, kappa, root)`. -/
def DagReplyValid (w h : Nat) (kappa : Polarity) (root : DagTree) (mine opp1 nx1 : Nat) : DagReply → Prop
  | .toTable d =>
    let r := landing h nx1 d
    d < w ∧ r ≠ 0 ∧ root.find ((mine ||| r) + after nx1 r) (mine ||| r) opp1 (after nx1 r) = true
  | .toMirror d =>
    let r := landing h nx1 d
    let mm := mirrorMask h w (mine ||| r)
    let mo := mirrorMask h w opp1
    let mn := mirrorMask h w (after nx1 r)
    d < w ∧ r ≠ 0 ∧ root.find (mm + mn) mm mo mn = true
  | .toExpr d _ =>
    let r := landing h nx1 d
    d < w ∧ r ≠ 0 ∧
      Valid (Goal.mk w h (mine ||| r) opp1 (after nx1 r) (allCols w) (ThreatMask.all w h) (.linear false false) kappa)

/-- Semantic soundness predicate for every entry inside a `DagTree`. -/
def DagTreeValid (w h : Nat) (kappa : Polarity) (root : DagTree) : DagTree → Prop
  | .entry mine opp next _ =>
    ((winning h opp &&& rows h h w) &&& next) = 0 ∧
    (kappa = .mu → (next &&& rows h h w) ≠ 0) ∧
    ∀ c, c < w → landing h next c ≠ 0 →
      ((winning h mine &&& rows h h w) &&& after next (landing h next c)) ≠ 0 ∨
      (kappa = .nu ∧ (after next (landing h next c) &&& rows h h w) = 0) ∨
      ∃ rep, DagReplyValid w h kappa root mine (opp ||| landing h next c) (after next (landing h next c)) rep
  | .split l _ r =>
    DagTreeValid w h kappa root l ∧ DagTreeValid w h kappa root r

theorem DagTree.find_valid {w h : Nat} {kappa : Polarity} {root t : DagTree}
    {key mine opp next : Nat}
    (hf : t.find key mine opp next = true)
    (hv : DagTreeValid w h kappa root t) :
    ((winning h opp &&& rows h h w) &&& next) = 0 ∧
    (kappa = .mu → (next &&& rows h h w) ≠ 0) ∧
    ∀ c, c < w → landing h next c ≠ 0 →
      ((winning h mine &&& rows h h w) &&& after next (landing h next c)) ≠ 0 ∨
      (kappa = .nu ∧ (after next (landing h next c) &&& rows h h w) = 0) ∨
      ∃ rep, DagReplyValid w h kappa root mine (opp ||| landing h next c) (after next (landing h next c)) rep := by
  cases t with
  | entry m o nx rs =>
    simp only [DagTree.find, both_iff, beq_iff] at hf
    obtain ⟨rfl, rfl, rfl⟩ := hf
    exact hv
  | split l k r =>
    simp only [DagTree.find] at hf
    cases hle : Nat.ble key k with
    | true => rw [hle] at hf; exact DagTree.find_valid hf hv.1
    | false => rw [hle] at hf; exact DagTree.find_valid hf hv.2

/-- Soundness of executing a validated `DagTree`, by strong induction on remaining empty cells. -/
theorem dagTree_exec_sound {w h : Nat} {kappa : Polarity} {root : DagTree}
    (hv : DagTreeValid w h kappa root root) :
    ∀ (n : Nat) (mine opp next : Nat) (p : Player) (b : Board),
      empties h b w = n →
      root.find (mine + next) mine opp next = true →
      GoalMatches (Goal.mk w h mine opp next (allCols w) (ThreatMask.all w h) (.linear false false) kappa) p b →
      ¬b.Four w h p.other →
      RegionHolds w h p (allCols w) (ThreatMask.all w h) (.linear false false) kappa b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro mine opp next p b hn hfind hgm hno4o
    obtain ⟨hwin_opp0, hmu_ne, hcols⟩ := DagTree.find_valid hfind hv
    refine RegionHolds.mkFull hgm.fits (oppBlocked_of_not_four_opp hgm.fits hno4o) ?_
      (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
    · intro hmu _ _
      obtain ⟨i, hi⟩ := ne_zero_iff.1 (hmu_ne hmu)
      obtain ⟨c, r, hr, rfl⟩ := exists_bit h i
      rw [Nat.testBit_and, Bool.and_eq_true, testBit_rows (Nat.le_succ h) hr] at hi
      obtain ⟨hbit, hcw, hrh⟩ := hi
      have er := (hgm.next c r hr hcw (testBit_allCols.2 hcw)).1 hbit
      exact ⟨c, hcw, testBit_allCols.2 hcw, by omega⟩
    · intro h4 c hFc hlc
      have hcw : c < w := hlc.1
      have hno4_1 : ¬(b.drop p.other c).Four w h p.other :=
        not_four_of_no_winning hgm.fits hno4o hlc
          (fun x r hxw hh => hgm.opp x r hxw (testBit_allCols.2 hxw) hh)
          (fun x r hr hxw => hgm.next x r hr hxw (testBit_allCols.2 hxw))
          hwin_opp0
      refine ⟨oppBlocked_of_not_four_opp (hgm.fits.drop hlc) hno4_1, ?_⟩
      obtain ⟨hm_eq, hm_ne⟩ := landing_of_legal_lt hFc hlc
        (fun x r hr hxw hFx => hgm.next x r (Nat.le_of_lt hr) hxw hFx)
      have hnx1 : ∀ x r, r ≤ h → x < w → (allCols w).testBit x = true →
          ((after next (landing h next c)).testBit (bit h x r) = true ↔ r = ((b.drop p.other c) x).length) := by
        rw [hm_eq]; exact after_testBit hlc hgm.next
      have hopp1 : ∀ x r, x < w → (allCols w).testBit x = true → (b.drop p.other c).Has p.other x r →
          (opp ||| landing h next c).testBit (bit h x r) = true := by
        intro x r hxw hFx hh
        rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
        · rw [Nat.testBit_or, hgm.opp x r hxw hFx hh]; rfl
        · rw [Nat.testBit_or, hm_eq, Nat.testBit_two_pow, decide_eq_true rfl, Bool.or_true]
      rcases hcols c hcw hm_ne with hwin_imm | ⟨hnu, hnx1_zero⟩ | ⟨rep, hrep⟩
      · -- Immediate winning move `d` in `wins &&& nx1`!
        left
        obtain ⟨i, hi⟩ := ne_zero_iff.1 hwin_imm
        obtain ⟨d, r, hr, rfl⟩ := exists_bit h i
        rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_and, Bool.and_eq_true,
          testBit_rows (Nat.le_succ h) hr] at hi
        obtain ⟨⟨hw_bit, hdw, hrh⟩, hnx_bit⟩ := hi
        have er := (hnx1 d r hr hdw (testBit_allCols.2 hdw)).1 hnx_bit
        have hld : (b.drop p.other c).Legal w h d := ⟨hdw, by omega⟩
        refine ⟨d, testBit_allCols.2 hdw, hld, .inl ?_⟩
        exact four_of_disc ((hgm.fits.drop hlc).drop hld)
          (fun x rx hrx hm => has_mine.2 (.inl (hgm.mine x rx hrx hm)))
          hr hw_bit (er ▸ has_mine.2 (.inr ⟨rfl, rfl⟩))
      · -- Terminal draw: board is full after opponent's move and `kappa = .nu`.
        right; right
        refine ⟨fun x hxw => testBit_allCols.2 hxw, ?_, hnu⟩
        have hfull : ∀ x, x < w → ((b.drop p.other c) x).length = h := by
          intro x hxw
          have hle : ((b.drop p.other c) x).length ≤ h := (hgm.fits.drop hlc).2 x
          by_cases hlt : ((b.drop p.other c) x).length < h
          · exfalso
            have h1 := (hnx1 x ((b.drop p.other c) x).length hle hxw (testBit_allCols.2 hxw)).2 rfl
            have h2 := (testBit_rows (Nat.le_succ h) hle).2 ⟨hxw, hlt⟩
            have h3 : (after next (landing h next c) &&& rows h h w).testBit (bit h x ((b.drop p.other c) x).length) = true := by
              rw [Nat.testBit_and, h1, h2]; rfl
            rw [hnx1_zero, Nat.zero_testBit] at h3; simp at h3
          · omega
        have aux : ∀ k, k ≤ w → emptiesIn h (allCols w) (b.drop p.other c) k = 0 := by
          intro k
          induction k with
          | zero => intro _; rfl
          | succ k ihk =>
            intro hk
            unfold emptiesIn
            rw [ihk (by omega), hfull k (by omega)]
            simp
        exact aux w (Nat.le_refl w)
      · -- Reply via `.toTable d`, `.toMirror d`, or `.toExpr d eSub`!
        left
        have mk_gm2 : ∀ d, d < w → landing h (after next (landing h next c)) d ≠ 0 →
            ∃ (hld : (b.drop p.other c).Legal w h d),
              let b2 := (b.drop p.other c).drop p d
              let r := landing h (after next (landing h next c)) d
              ¬b2.Four w h p →
              GoalMatches (Goal.mk w h (mine ||| r) (opp ||| landing h next c)
                (after (after next (landing h next c)) r)
                (allCols w) (ThreatMask.all w h) (.linear false false) kappa) p b2 := by
          intro d hdw hr_ne
          obtain ⟨hld_lt, hr_eq⟩ := landing_spec_lt hdw (testBit_allCols.2 hdw)
            (fun x r hr hxw hFx => hnx1 x r (Nat.le_of_lt hr) hxw hFx) hr_ne
          have hld : (b.drop p.other c).Legal w h d := ⟨hdw, hld_lt⟩
          refine ⟨hld, fun hnot4_2 => { fits := (hgm.fits.drop hlc).drop hld, mine := ?_, opp := ?_, next := ?_, not_four := hnot4_2 }⟩
          · intro x rx hrx hm
            rw [Nat.testBit_or, Bool.or_eq_true] at hm
            rcases hm with hm | hy
            · exact has_mine.2 (.inl (hgm.mine x rx hrx hm))
            · rw [hr_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hy
              obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hld_lt) hrx).1 hy
              exact has_mine.2 (.inr ⟨rfl, rfl⟩)
          · intro x rx hxw hFx hh
            exact hopp1 x rx hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1)
          · intro x rx hrx hxw hFx
            rw [hr_eq]; exact after_testBit hld hnx1 x rx hrx hxw hFx
        cases rep with
        | toTable d =>
          obtain ⟨hdw, hr_ne, hfind2⟩ := hrep
          obtain ⟨hld, hgm2_fn⟩ := mk_gm2 d hdw hr_ne
          refine ⟨d, testBit_allCols.2 hdw, hld, ?_⟩
          by_cases hwin2 : ((b.drop p.other c).drop p d).Four w h p
          · exact .inl hwin2
          · right
            have e1 := empties_drop (p := p.other) hlc
            have e2 := empties_drop (p := p) hld
            exact ih _ (by omega) _ _ _ p _ rfl hfind2 (hgm2_fn hwin2)
              (not_four_drop (player_other_ne p) hno4_1)
        | toMirror d =>
          obtain ⟨hdw, hr_ne, hfind2⟩ := hrep
          obtain ⟨hld, hgm2_fn⟩ := mk_gm2 d hdw hr_ne
          refine ⟨d, testBit_allCols.2 hdw, hld, ?_⟩
          by_cases hwin2 : ((b.drop p.other c).drop p d).Four w h p
          · exact .inl hwin2
          · right
            have hgm2 := hgm2_fn hwin2
            let b2 := (b.drop p.other c).drop p d
            have hno4_2o : ¬b2.Four w h p.other := not_four_drop (player_other_ne p) hno4_1
            have hgm2_m : GoalMatches
                (Goal.mk w h (mirrorMask h w (mine ||| landing h (after next (landing h next c)) d))
                  (mirrorMask h w (opp ||| landing h next c))
                  (mirrorMask h w (after (after next (landing h next c)) (landing h (after next (landing h next c)) d)))
                  (allCols w) (ThreatMask.all w h) (.linear false false) kappa) p (mirrorBoard w b2) := by
              refine GoalMatches.mk (mirrorBoard_fits hgm2.fits) ?_ ?_ ?_ (fun h4m => hwin2 (mirrorBoard_four_imp h4m))
              · intro x rx hrx hm
                rw [testBit_mirrorMask hrx] at hm
                by_cases hxw : x < w
                · rw [ite_eq_left hxw] at hm
                  exact mirrorBoard_has.2 ⟨hxw, hgm2.mine (w - 1 - x) rx hrx hm⟩
                · rw [ite_eq_right hxw] at hm; simp at hm
              · intro x rx hxw _ hh
                have hxw' : x < w := hxw
                have hrh := ((mirrorBoard_fits hgm2.fits).has hh).2
                rw [testBit_mirrorMask (Nat.le_of_lt hrh), ite_eq_left hxw']
                exact hgm2.opp (w - 1 - x) rx (show w - 1 - x < w by omega)
                  (testBit_allCols.2 (by omega)) (mirrorBoard_has.1 hh).2
              · intro x rx hrx hxw _
                have hxw' : x < w := hxw
                rw [testBit_mirrorMask hrx, ite_eq_left hxw']
                simp only [mirrorBoard, hxw', ite_true]
                exact hgm2.next (w - 1 - x) rx hrx (show w - 1 - x < w by omega)
                  (testBit_allCols.2 (by omega))
            have hm_emp : empties h (mirrorBoard w b2) w = empties h b2 w := by
              let sumF (f : Nat → Nat) (k : Nat) : Nat :=
                Nat.rec (motive := fun _ => Nat) 0 (fun c acc => acc + f c) k
              have sum_shift : ∀ (f : Nat → Nat) (k : Nat),
                  sumF (fun c => f (c + 1)) k + f 0 = sumF f (k + 1) := by
                intro f k
                induction k with
                | zero => rfl
                | succ k ihk =>
                  change (sumF (fun c => f (c + 1)) k + f (k + 1)) + f 0 = sumF f (k + 1) + f (k + 1)
                  omega
              have sum_rev : ∀ (k : Nat) (f : Nat → Nat),
                  sumF (fun c => f (k - 1 - c)) k = sumF f k := by
                intro k
                induction k with
                | zero => intro _; rfl
                | succ k ihk =>
                  intro f
                  have h1 : ∀ m, m ≤ k →
                      sumF (fun c => f (k - c)) m = sumF (fun c => f ((k - 1 - c) + 1)) m := by
                    intro m
                    induction m with
                    | zero => intro _; rfl
                    | succ m ihm =>
                      intro hmk
                      change sumF (fun c => f (k - c)) m + f (k - m) =
                        sumF (fun c => f ((k - 1 - c) + 1)) m + f ((k - 1 - m) + 1)
                      rw [ihm (by omega), show k - m = (k - 1 - m) + 1 by omega]
                  change sumF (fun c => f (k - c)) k + f (k - k) = sumF f (k + 1)
                  rw [h1 k (Nat.le_refl k), Nat.sub_self, ihk (fun c => f (c + 1)), sum_shift]
              have emp_eq : ∀ (b' : Board) (k : Nat),
                  empties h b' k = sumF (fun c => h - (b' c).length) k := by
                intro b' k
                induction k with
                | zero => rfl
                | succ k ihk =>
                  change empties h b' k + (h - (b' k).length) =
                    sumF (fun c => h - (b' c).length) k + (h - (b' k).length)
                  rw [ihk]
              have hmb_eq : ∀ m, m ≤ w →
                  sumF (fun c => h - (mirrorBoard w b2 c).length) m =
                  sumF (fun c => h - (b2 (w - 1 - c)).length) m := by
                intro m
                induction m with
                | zero => intro _; rfl
                | succ m ihm =>
                  intro hmw
                  change sumF (fun c => h - (mirrorBoard w b2 c).length) m + (h - (mirrorBoard w b2 m).length) =
                    sumF (fun c => h - (b2 (w - 1 - c)).length) m + (h - (b2 (w - 1 - m)).length)
                  rw [ihm (by omega)]
                  have hm' : m < w := by omega
                  simp only [mirrorBoard, hm', ite_true]
              rw [emp_eq, emp_eq, hmb_eq w (Nat.le_refl w)]
              exact sum_rev w (fun c => h - (b2 c).length)
            have e1 := empties_drop (p := p.other) hlc
            have e2 : empties h b2 w + 1 = empties h (b.drop p.other c) w := empties_drop (p := p) hld
            have hr_m := ih _ (by omega) _ _ _ p (mirrorBoard w b2) rfl hfind2 hgm2_m
              (fun h4m => hno4_2o (mirrorBoard_four_imp h4m))
            have hmc : mirrorCols w (allCols w) = allCols w := by
              apply Nat.eq_of_testBit_eq; intro x
              rw [Bool.eq_iff_iff, testBit_mirrorCols, testBit_allCols, testBit_allCols]
              exact ⟨fun k => k.1, fun k => ⟨k, by omega⟩⟩
            have hr_m' : RegionHolds w h p (mirrorCols w (allCols w)) (mirrorThreats w h (ThreatMask.all w h))
                (.linear false false) kappa (mirrorBoard w b2) := by
              rw [hmc]
              refine hr_m.weaken' ?_ (by cases kappa <;> rfl)
              intro d' i' hG
              rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
              · -- vertical
                subst ed
                obtain ⟨c0, r0, hr0, rfl⟩ := exists_bit h i'
                rw [mirrorThreats, testBit_mirrorMask hr0] at hi
                by_cases hcw' : c0 < w
                · rw [ite_eq_left hcw'] at hi
                  have ⟨hli0, hli1, hli2, hli3⟩ := testBit_linesIn.1 hi
                  have h0 := (testBit_rows (Nat.le_succ h) hr0).1 hli0
                  have h1 := (testBit_rows (Nat.le_succ h) (by omega : r0 + 1 ≤ h)).1 (by rwa [← bit_up] at hli1)
                  have h2 := (testBit_rows (Nat.le_succ h) (by omega : r0 + 2 ≤ h)).1
                    (by rwa [show bit h (w - 1 - c0) r0 + 2 * 1 = bit h (w - 1 - c0) (r0 + 2) by unfold bit; omega] at hli2)
                  have h3 := (testBit_rows (Nat.le_succ h) (by omega : r0 + 3 ≤ h)).1
                    (by rwa [show bit h (w - 1 - c0) r0 + 3 * 1 = bit h (w - 1 - c0) (r0 + 3) by unfold bit; omega] at hli3)
                  refine .inl ⟨rfl, testBit_linesIn.2 ⟨?_, ?_, ?_, ?_⟩⟩
                  · exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨hcw', h0.2⟩
                  · rw [← bit_up]; exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨hcw', h1.2⟩
                  · rw [show bit h c0 r0 + 2 * 1 = bit h c0 (r0 + 2) by unfold bit; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨hcw', h2.2⟩
                  · rw [show bit h c0 r0 + 3 * 1 = bit h c0 (r0 + 3) by unfold bit; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨hcw', h3.2⟩
                · rw [ite_eq_right hcw'] at hi; simp at hi
              · -- horizontal
                subst ed
                obtain ⟨c0, r0, hr0, rfl⟩ := exists_bit h i'
                simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hi
                rw [show 3 * (h + 1) + bit h c0 r0 = bit h (c0 + 3) r0 by unfold bit; rw [Nat.add_mul]; omega,
                  testBit_mirrorMask hr0] at hi
                by_cases hc3 : c0 + 3 < w
                · rw [ite_eq_left hc3] at hi
                  have h0 := (testBit_rows (Nat.le_succ h) hr0).1 (testBit_linesIn.1 hi).1
                  refine .inr (.inl ⟨rfl, testBit_linesIn.2 ⟨?_, ?_, ?_, ?_⟩⟩)
                  · exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨by omega, h0.2⟩
                  · rw [← bit_right]; exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨by omega, h0.2⟩
                  · rw [show bit h c0 r0 + 2 * (h + 1) = bit h (c0 + 2) r0 by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨by omega, h0.2⟩
                  · rw [show bit h c0 r0 + 3 * (h + 1) = bit h (c0 + 3) r0 by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨hc3, h0.2⟩
                · rw [ite_eq_right hc3] at hi; simp at hi
              · -- diag up (`u` comes from `d` shifted by `3 * (h + 2)`)
                subst ed
                obtain ⟨c0, r0, hr0, rfl⟩ := exists_bit h i'
                simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hi
                obtain ⟨c1, r1, hr1, e1'⟩ := exists_bit h (3 * (h + 2) + bit h c0 r0)
                rw [e1', testBit_mirrorMask hr1] at hi
                by_cases hc1 : c1 < w
                · rw [ite_eq_left hc1] at hi
                  have ⟨hli0, hli1, hli2, hli3⟩ := testBit_linesIn.1 hi
                  have h0 := (testBit_rows (Nat.le_succ h) hr1).1 hli0
                  have hr1_ge : 3 ≤ r1 := by
                    by_cases h3 : 3 ≤ r1
                    · exact h3
                    · exfalso
                      have h1_lt : r1 < 3 := by omega
                      match r1, h1_lt with
                      | 0, _ =>
                        rw [show bit h (w - 1 - c1) 0 + h = bit h (w - 1 - c1) h by unfold bit; omega,
                          testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli1; omega
                      | 1, _ =>
                        rw [show bit h (w - 1 - c1) 1 + 2 * h = bit h (w - 1 - c1 + 1) h by unfold bit; rw [Nat.add_mul]; omega,
                          testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli2; omega
                      | 2, _ =>
                        rw [show bit h (w - 1 - c1) 2 + 3 * h = bit h (w - 1 - c1 + 2) h by unfold bit; rw [Nat.add_mul]; omega,
                          testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli3; omega
                  have hr0_le : r0 + 3 ≤ h := by
                    by_cases hle : r0 + 3 ≤ h
                    · exact hle
                    · exfalso; unfold bit at e1'
                      have hrem : (3 * (h + 2) + (c0 * (h + 1) + r0)) % (h + 1) = r1 := by
                        rw [e1', Nat.mul_comm c1, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
                      have : 3 * (h + 2) + (c0 * (h + 1) + r0) = (c0 + 4) * (h + 1) + (r0 + 2 - h) := by
                        rw [Nat.add_mul]; omega
                      rw [this, Nat.mul_comm (c0 + 4), Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)] at hrem
                      omega
                  have hbit_eq : bit h c1 r1 = bit h (c0 + 3) (r0 + 3) := by
                    rw [← e1']; unfold bit; rw [Nat.add_mul]; omega
                  obtain ⟨rfl, er1⟩ := (bit_inj hr1 hr0_le).1 hbit_eq
                  have hr0_3 : r0 + 3 < h := by omega
                  refine .inr (.inr (.inl ⟨rfl, testBit_linesIn.2 ⟨?_, ?_, ?_, ?_⟩⟩))
                  · exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + (h + 2) = bit h (c0 + 1) (r0 + 1) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + 2 * (h + 2) = bit h (c0 + 2) (r0 + 2) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + 3 * (h + 2) = bit h (c0 + 3) (r0 + 3) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨hc1, hr0_3⟩
                · rw [ite_eq_right hc1] at hi; simp at hi
              · -- diag down (`d` comes from `u` shifted by `3 * h`)
                subst d'
                obtain ⟨c0, r0, hr0, rfl⟩ := exists_bit h i'
                simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hi
                obtain ⟨c1, r1, hr1, e1'⟩ := exists_bit h (3 * h + bit h c0 r0)
                rw [e1', testBit_mirrorMask hr1] at hi
                by_cases hc1 : c1 < w
                · rw [ite_eq_left hc1] at hi
                  have ⟨hli0, hli1, hli2, hli3⟩ := testBit_linesIn.1 hi
                  have h0 := (testBit_rows (Nat.le_succ h) hr1).1 hli0
                  have hr1_3 : r1 + 3 < h := by
                    by_cases hlt : r1 + 3 < h
                    · exact hlt
                    · exfalso
                      by_cases e1 : r1 + 1 = h
                      · rw [show bit h (w - 1 - c1) r1 + (h + 2) = bit h (w - 1 - c1 + 1) h by unfold bit; rw [Nat.add_mul]; omega,
                          testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli1; omega
                      · by_cases e2 : r1 + 2 = h
                        · rw [show bit h (w - 1 - c1) r1 + 2 * (h + 2) = bit h (w - 1 - c1 + 2) h by unfold bit; rw [Nat.add_mul]; omega,
                            testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli2; omega
                        · rw [show bit h (w - 1 - c1) r1 + 3 * (h + 2) = bit h (w - 1 - c1 + 3) h by unfold bit; rw [Nat.add_mul]; omega,
                            testBit_rows (Nat.le_succ h) (Nat.le_refl h)] at hli3; omega
                  have hr0_ge : 3 ≤ r0 := by
                    by_cases hge : 3 ≤ r0
                    · exact hge
                    · exfalso; unfold bit at e1'
                      have hrem : (3 * h + (c0 * (h + 1) + r0)) % (h + 1) = r1 := by
                        rw [e1', Nat.mul_comm c1, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
                      have : 3 * h + (c0 * (h + 1) + r0) = (c0 + 2) * (h + 1) + (r0 + h - 2) := by
                        rw [Nat.add_mul]; omega
                      rw [this, Nat.mul_comm (c0 + 2), Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)] at hrem
                      omega
                  have hbit_eq : bit h c1 r1 = bit h (c0 + 3) (r0 - 3) := by
                    rw [← e1']; unfold bit; rw [Nat.add_mul]; omega
                  obtain ⟨rfl, er1⟩ := (bit_inj hr1 (by omega)).1 hbit_eq
                  refine .inr (.inr (.inr ⟨rfl, testBit_linesIn.2 ⟨?_, ?_, ?_, ?_⟩⟩))
                  · exact (testBit_rows (Nat.le_succ h) hr0).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + h = bit h (c0 + 1) (r0 - 1) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + 2 * h = bit h (c0 + 2) (r0 - 2) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨by omega, by omega⟩
                  · rw [show bit h c0 r0 + 3 * h = bit h (c0 + 3) (r0 - 3) by unfold bit; rw [Nat.add_mul]; omega]
                    exact (testBit_rows (Nat.le_succ h) (by omega)).2 ⟨hc1, by omega⟩
                · rw [ite_eq_right hc1] at hi; simp at hi
            exact regionHolds_of_mirror _ _ _ b2 rfl hgm2.fits hr_m'
        | toExpr d _ =>
          obtain ⟨hdw, hr_ne, hval⟩ := hrep
          obtain ⟨hld, hgm2_fn⟩ := mk_gm2 d hdw hr_ne
          refine ⟨d, testBit_allCols.2 hdw, hld, ?_⟩
          by_cases hwin2 : ((b.drop p.other c).drop p d).Four w h p
          · exact .inl hwin2
          · exact .inr (hval p _ (hgm2_fn hwin2))

theorem exists_col_of_some?_allCols {F w : Nat} (h : some? (F &&& allCols w) = true) :
    ∃ x, x < w ∧ F.testBit x = true := by
  obtain ⟨i, hi⟩ := ne_zero_iff.1 (some?_iff.1 h)
  rw [Nat.testBit_and, Bool.and_eq_true, testBit_allCols] at hi
  exact ⟨i, hi.2, hi.1⟩

/-! ## Master Mutual Soundness Proof (`typecheck_sound`) -/

mutual

theorem checkCaseLookup_sound {g : Goal} {c opp1 nx1 : Nat} {branches : List (Nat × Nat × C4Expr)}
    (hc : checkCaseLookup g c opp1 nx1 branches = true) :
    ∃ d, d < g.w ∧ g.footprint.testBit d = true ∧ landing g.h nx1 d ≠ 0 ∧
      Valid { g with mine0 := g.mine0 ||| landing g.h nx1 d, opp0 := opp1,
                     next0 := after nx1 (landing g.h nx1 d) } := by
  cases branches with
  | nil => simp [checkCaseLookup] at hc
  | cons hd rest =>
    obtain ⟨c', d, eSub⟩ := hd
    unfold checkCaseLookup at hc
    rw [pick_iff] at hc
    rcases hc with ⟨_, hbr⟩ | ⟨_, hrest⟩
    · simp only [both_iff, Nat.blt_eq, some?_iff] at hbr
      obtain ⟨hdw, hFd, hr_ne, htc⟩ := hbr
      exact ⟨d, hdw, hFd, hr_ne, typecheck_sound htc⟩
    · exact checkCaseLookup_sound hrest

theorem checkDagReplyLookup_sound {w h : Nat} {kappa : Polarity} {root : DagTree}
    {mine opp1 nx1 c : Nat} {replies : List (Nat × DagReply)}
    (hc : checkDagReplyLookup w h kappa root mine opp1 nx1 c replies = true) :
    ∃ rep, DagReplyValid w h kappa root mine opp1 nx1 rep := by
  cases replies with
  | nil => simp [checkDagReplyLookup] at hc
  | cons hd rest =>
    obtain ⟨c', rep⟩ := hd
    unfold checkDagReplyLookup at hc
    rw [pick_iff] at hc
    rcases hc with ⟨_, hbr⟩ | ⟨_, hrest⟩
    · refine ⟨rep, ?_⟩
      cases rep with
      | toTable d =>
        simp only [both_iff, Nat.blt_eq, some?_iff, lor_eq, Nat.add_eq] at hbr
        exact hbr
      | toMirror d =>
        simp only [both_iff, Nat.blt_eq, some?_iff, lor_eq, Nat.add_eq] at hbr
        exact hbr
      | toExpr d eSub =>
        simp only [both_iff, Nat.blt_eq, some?_iff] at hbr
        obtain ⟨hdw, hr_ne, htc⟩ := hbr
        exact ⟨hdw, hr_ne, typecheck_sound htc⟩
    · exact checkDagReplyLookup_sound hrest

theorem checkDagTree_sound {w h : Nat} {kappa : Polarity} {root t : DagTree}
    (hc : checkDagTree w h kappa root t = true) :
    DagTreeValid w h kappa root t := by
  cases t with
  | entry mine opp next replies =>
    unfold checkDagTree at hc
    dsimp only at hc
    simp only [both_iff, beq_iff, pick_iff, some?_iff, land_eq] at hc
    obtain ⟨hwin_opp0, hmu_chk, hcols⟩ := hc
    refine ⟨hwin_opp0, ?_, ?_⟩
    · intro hmu
      rw [hmu] at hmu_chk
      rcases hmu_chk with ⟨_, hne⟩ | ⟨hf, _⟩
      · exact hne
      · simp at hf
    · intro c hcw hm_ne
      have hcol := columnsAll_sound hcols c hcw
      have hm0 : Nat.beq (landing h next c) 0 = false := by
        rw [Bool.eq_false_iff]; intro h0; exact hm_ne (beq_iff.1 h0)
      rw [hm0] at hcol
      change pick (some? _) true (pick (both _ _) true _) = true at hcol
      rw [pick_iff] at hcol
      rcases hcol with ⟨hwin_imm, _⟩ | ⟨_, hrest⟩
      · exact .inl (some?_iff.1 hwin_imm)
      · rw [pick_iff] at hrest
        rcases hrest with ⟨hterm, _⟩ | ⟨_, hlu⟩
        · simp only [both_iff, beq_iff_eq, beq_iff, land_eq] at hterm
          exact .inr (.inl hterm)
        · exact .inr (.inr (checkDagReplyLookup_sound hlu))
  | split l k r =>
    unfold checkDagTree at hc
    rw [both_iff] at hc
    exact ⟨checkDagTree_sound hc.1, checkDagTree_sound hc.2⟩

/-- Master Type Soundness of `C4Lang`: proved once with zero `sorry`. -/
theorem typecheck_sound {e : C4Expr} {g : Goal} (hc : typecheck e g = true) : Valid g := by
  cases e with
  | claimEven c =>
    unfold typecheck checkClaimEven at hc
    rw [both_iff, both_iff] at hc
    exact checkOnTopCore_sound hc.2.2
  | pair c1 c2 =>
    exact checkPair_sound hc
  | switch c1 c2 =>
    exact checkSwitch_sound hc
  | staticThreat tag =>
    exact checkStaticThreat_sound hc
  | duel t =>
    exact checkDuel_sound hc
  | frame g1 e1 g2 e2 =>
    unfold typecheck at hc
    simp only [both_iff, beq_iff, beq_iff_eq, land_eq, lor_eq] at hc
    obtain ⟨ht0, ht1, ht2, hw1, hw2, hh1, hh2, hm1, hm2, ho1, ho2, hn1, hn2,
      hdisj, hunion, hF1_s, hF2_s, hsubG, hgeK, hc1, hc2⟩ := hc
    have hv1 := typecheck_sound hc1
    have hv2 := typecheck_sound hc2
    intro p b hgm
    have hgm1 : GoalMatches g1 p b :=
      { fits := hw1.symm ▸ hh1.symm ▸ hgm.fits
        mine := fun c r hr hm => by simp only [hh1, hm1] at hr hm; exact hgm.mine c r hr hm
        opp := fun c r hcw hFc hh => by
          simp only [hw1, hh1, ho1] at hcw ⊢
          exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl) hh
        next := fun c r hr hcw hFc => by
          simp only [hw1, hh1, hn1] at hr hcw ⊢
          exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl)
        not_four := hw1.symm ▸ hh1.symm ▸ hgm.not_four }
    have hgm2 : GoalMatches g2 p b :=
      { fits := hw2.symm ▸ hh2.symm ▸ hgm.fits
        mine := fun c r hr hm => by simp only [hh2, hm2] at hr hm; exact hgm.mine c r hr hm
        opp := fun c r hcw hFc hh => by
          simp only [hw2, hh2, ho2] at hcw ⊢
          exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true]) hh
        next := fun c r hr hcw hFc => by
          simp only [hw2, hh2, hn2] at hr hcw ⊢
          exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true])
        not_four := hw2.symm ▸ hh2.symm ▸ hgm.not_four }
    have hr1 : RegionHolds g.w g.h p g1.footprint g1.threats (.linear false false) g1.kappa b := by
      have r := hv1 p b hgm1; rwa [hw1, hh1, ht1] at r
    have hr2 : RegionHolds g.w g.h p g2.footprint g2.threats (.linear false false) g2.kappa b := by
      have r := hv2 p b hgm2; rwa [hw2, hh2, ht2] at r
    have hfr := frame_sound hdisj (exists_col_of_some?_allCols hF1_s) (exists_col_of_some?_allCols hF2_s) _ b rfl hr1 hr2
    rw [ht0, ← hunion]
    exact hfr.weaken' (threatSubset_sound hsubG) hgeK
  | handoff g1 e1 g2 e2 =>
    unfold typecheck at hc
    cases ht0 : g.tempo with
    | swap => simp [ht0] at hc
    | linear tin0 tout0 =>
      cases tin0 with
      | true => simp [ht0] at hc
      | false =>
        cases ht1 : g1.tempo with
        | swap => simp [ht0, ht1] at hc
        | linear tin1 tout1 =>
          cases tin1 with
          | true => simp [ht0, ht1] at hc
          | false =>
            cases tout1 with
            | false => simp [ht0, ht1] at hc
            | true =>
              cases ht2 : g2.tempo with
              | swap => simp [ht0, ht1, ht2] at hc
              | linear tin2 tout2 =>
                cases tin2 with
                | false => simp [ht0, ht1, ht2] at hc
                | true =>
                  simp only [ht0, ht1, ht2, both_iff, beq_iff, beq_iff_eq, land_eq, lor_eq] at hc
                  obtain ⟨htout_eq, hw1, hw2, hh1, hh2, hm1, hm2, ho1, ho2, hn1, hn2,
                    hdisj, hunion, hF1_s, hF2_s, hsubG, hgeK, hc1, hc2⟩ := hc
                  have hv1 := typecheck_sound hc1
                  have hv2 := typecheck_sound hc2
                  intro p b hgm
                  have hgm1 : GoalMatches g1 p b :=
                    { fits := hw1.symm ▸ hh1.symm ▸ hgm.fits
                      mine := fun c r hr hm => by simp only [hh1, hm1] at hr hm; exact hgm.mine c r hr hm
                      opp := fun c r hcw hFc hh => by
                        simp only [hw1, hh1, ho1] at hcw ⊢
                        exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl) hh
                      next := fun c r hr hcw hFc => by
                        simp only [hw1, hh1, hn1] at hr hcw ⊢
                        exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl)
                      not_four := hw1.symm ▸ hh1.symm ▸ hgm.not_four }
                  have hgm2 : GoalMatches g2 p b :=
                    { fits := hw2.symm ▸ hh2.symm ▸ hgm.fits
                      mine := fun c r hr hm => by simp only [hh2, hm2] at hr hm; exact hgm.mine c r hr hm
                      opp := fun c r hcw hFc hh => by
                        simp only [hw2, hh2, ho2] at hcw ⊢
                        exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true]) hh
                      next := fun c r hr hcw hFc => by
                        simp only [hw2, hh2, hn2] at hr hcw ⊢
                        exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true])
                      not_four := hw2.symm ▸ hh2.symm ▸ hgm.not_four }
                  have hr1 : RegionHolds g.w g.h p g1.footprint g1.threats (.linear false true) g1.kappa b := by
                    have r := hv1 p b hgm1; rwa [hw1, hh1, ht1] at r
                  have hr2 : RegionHolds g.w g.h p g2.footprint g2.threats (.linear true tout2) g2.kappa b := by
                    have r := hv2 p b hgm2; rwa [hw2, hh2, ht2] at r
                  have hho := handoff_sound hdisj (exists_col_of_some?_allCols hF1_s) (exists_col_of_some?_allCols hF2_s) _ tout2 b rfl hr1 hr2
                  rw [ht0, htout_eq, ← hunion]
                  exact hho.weaken' (threatSubset_sound hsubG) hgeK
  | exchange g1 e1 g2 e2 =>
    unfold typecheck at hc
    simp only [both_iff, beq_iff, beq_iff_eq, land_eq, lor_eq] at hc
    obtain ⟨ht0, ht1, ht2, hw1, hw2, hh1, hh2, hm1, hm2, ho1, ho2, hn1, hn2,
      hdisj, hunion, hF1_s, hF2_s, hsubG, hgeK, hc1, hc2⟩ := hc
    have hv1 := typecheck_sound hc1
    have hv2 := typecheck_sound hc2
    intro p b hgm
    have hgm1 : GoalMatches g1 p b :=
      { fits := hw1.symm ▸ hh1.symm ▸ hgm.fits
        mine := fun c r hr hm => by simp only [hh1, hm1] at hr hm; exact hgm.mine c r hr hm
        opp := fun c r hcw hFc hh => by
          simp only [hw1, hh1, ho1] at hcw ⊢
          exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl) hh
        next := fun c r hr hcw hFc => by
          simp only [hw1, hh1, hn1] at hr hcw ⊢
          exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc]; rfl)
        not_four := hw1.symm ▸ hh1.symm ▸ hgm.not_four }
    have hgm2 : GoalMatches g2 p b :=
      { fits := hw2.symm ▸ hh2.symm ▸ hgm.fits
        mine := fun c r hr hm => by simp only [hh2, hm2] at hr hm; exact hgm.mine c r hr hm
        opp := fun c r hcw hFc hh => by
          simp only [hw2, hh2, ho2] at hcw ⊢
          exact hgm.opp c r hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true]) hh
        next := fun c r hr hcw hFc => by
          simp only [hw2, hh2, hn2] at hr hcw ⊢
          exact hgm.next c r hr hcw (by rw [← hunion, Nat.testBit_or, hFc, Bool.or_true])
        not_four := hw2.symm ▸ hh2.symm ▸ hgm.not_four }
    have hr1 : RegionHolds g.w g.h p g1.footprint g1.threats .swap g1.kappa b := by
      have r := hv1 p b hgm1; rwa [hw1, hh1, ht1] at r
    have hr2 : RegionHolds g.w g.h p g2.footprint g2.threats .swap g2.kappa b := by
      have r := hv2 p b hgm2; rwa [hw2, hh2, ht2] at r
    have hex := exchange_sound hdisj (exists_col_of_some?_allCols hF1_s) (exists_col_of_some?_allCols hF2_s) _ b rfl hr1 hr2
    rw [ht0, ← hunion]
    exact hex.weaken' (threatSubset_sound hsubG) hgeK
  | caseOpp branches =>
    unfold typecheck at hc
    cases ht0 : g.tempo with
    | swap => simp [ht0] at hc
    | linear tin tout =>
      cases tin with
      | true => simp [ht0] at hc
      | false =>
        cases tout with
        | true => simp [ht0] at hc
        | false =>
          simp only [ht0, both_iff, pick_iff, some?_iff] at hc
          obtain ⟨hokBlk, hmu_chk, hcols⟩ := hc
          intro p b hgm
          rw [ht0]
          have hbl : OppBlocked g.w g.h g.footprint g.threats b p :=
            noDirectThreats_sound hokBlk
              (fun c r hcw hrh hFf => by
                rw [lor_eq, xor_eq, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
              (fun c r hcw hFc hh => by
                rw [lor_eq, land_eq, Nat.testBit_or, Nat.testBit_and, hgm.opp c r hcw hFc hh,
                  (testBit_colCells (Nat.le_of_lt (hgm.fits.has hh).2)).2 ⟨hcw, hFc, (hgm.fits.has hh).2⟩]; simp)
          refine RegionHolds.mk hgm.fits hbl ?_ (fun h => by simp [TempoKind.canHandoff] at h) ?_
          · intro hmu _ _
            rw [hmu] at hmu_chk
            rcases hmu_chk with ⟨_, hne⟩ | ⟨hf, _⟩
            · obtain ⟨i, hi⟩ := ne_zero_iff.1 hne
              obtain ⟨c, r, hr, rfl⟩ := exists_bit g.h i
              rw [land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
              obtain ⟨hbit, hcw, hFc, hrh⟩ := hi
              have er := (hgm.next c r hr hcw hFc).1 hbit
              exact ⟨c, hcw, hFc, by omega⟩
            · simp at hf
          · intro _ c hFc hlc
            have hcol := columnsAll_sound hcols c hlc.1
            rw [hFc] at hcol
            obtain ⟨hm_eq, hm_ne⟩ := landing_of_legal_lt hFc hlc
              (fun x r hr hxw hFx => hgm.next x r (Nat.le_of_lt hr) hxw hFx)
            have hm0 : Nat.beq (landing g.h g.next0 c) 0 = false := by
              rw [Bool.eq_false_iff]; intro h0; exact hm_ne (beq_iff.1 h0)
            change pick (Nat.beq (landing g.h g.next0 c) 0) true _ = true at hcol
            rw [hm0] at hcol
            change both _ _ = true at hcol
            rw [both_iff] at hcol
            obtain ⟨hokOpp, hrest⟩ := hcol
            have hopp1 : ∀ x r, x < g.w → g.footprint.testBit x = true → (b.drop p.other c).Has p.other x r →
                (g.opp0 ||| landing g.h g.next0 c).testBit (bit g.h x r) = true := by
              intro x r hxw hFx hh
              rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
              · rw [Nat.testBit_or, hgm.opp x r hxw hFx hh]; rfl
              · rw [Nat.testBit_or, hm_eq, Nat.testBit_two_pow, decide_eq_true rfl, Bool.or_true]
            have hbl1 : OppBlocked g.w g.h g.footprint g.threats (b.drop p.other c) p :=
              noDirectThreats_sound hokOpp
                (fun x r hxw hrh hFf => by
                  rw [lor_eq, xor_eq, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hxw, hrh, hFf⟩, Bool.true_or])
                (fun x r hxw hFx hh => by
                  rw [lor_eq, lor_eq, land_eq, Nat.testBit_or, Nat.testBit_and, hopp1 x r hxw hFx hh,
                    (testBit_colCells (Nat.le_of_lt ((hgm.fits.drop hlc).has hh).2)).2 ⟨hxw, hFx, ((hgm.fits.drop hlc).has hh).2⟩]; simp)
            refine ⟨hbl1, .inl ?_⟩
            have hnx1 : ∀ x r, r ≤ g.h → x < g.w → g.footprint.testBit x = true →
                ((after g.next0 (landing g.h g.next0 c)).testBit (bit g.h x r) = true ↔
                  r = ((b.drop p.other c) x).length) := by
              rw [hm_eq]; exact after_testBit hlc hgm.next
            rw [pick_iff] at hrest
            rcases hrest with ⟨hwin_imm, _⟩ | ⟨_, hbr⟩
            · obtain ⟨i, hi⟩ := ne_zero_iff.1 (some?_iff.1 hwin_imm)
              obtain ⟨d, r, hr, rfl⟩ := exists_bit g.h i
              rw [land_eq, land_eq, Nat.testBit_and, Bool.and_eq_true, Nat.testBit_and, Bool.and_eq_true,
                testBit_colCells hr] at hi
              obtain ⟨⟨hw_bit, hdw, hFd, hrh⟩, hnx_bit⟩ := hi
              have er := (hnx1 d r hr hdw hFd).1 hnx_bit
              have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, by omega⟩
              refine ⟨d, hFd, hld, .inl ?_⟩
              exact four_of_disc ((hgm.fits.drop hlc).drop hld)
                (fun x rx hrx hm => has_mine.2 (.inl (hgm.mine x rx hrx hm)))
                hr hw_bit (er ▸ has_mine.2 (.inr ⟨rfl, rfl⟩))
            · obtain ⟨d, hdw, hFd, hr_ne, hval_sub⟩ := checkCaseLookup_sound hbr
              obtain ⟨hld_lt, hr_eq⟩ := landing_spec_lt hdw hFd
                (fun x r hr hxw hFx => hnx1 x r (Nat.le_of_lt hr) hxw hFx) hr_ne
              have hld : (b.drop p.other c).Legal g.w g.h d := ⟨hdw, hld_lt⟩
              refine ⟨d, hFd, hld, ?_⟩
              by_cases hwin2 : ((b.drop p.other c).drop p d).Four g.w g.h p
              · exact .inl hwin2
              · right
                have hgm2 : GoalMatches
                    ({ g with mine0 := g.mine0 ||| landing g.h (after g.next0 (landing g.h g.next0 c)) d,
                              opp0 := g.opp0 ||| landing g.h g.next0 c,
                              next0 := after (after g.next0 (landing g.h g.next0 c))
                                (landing g.h (after g.next0 (landing g.h g.next0 c)) d) } : Goal)
                    p ((b.drop p.other c).drop p d) := by
                  refine { fits := (hgm.fits.drop hlc).drop hld, mine := ?_, opp := ?_, next := ?_, not_four := hwin2 }
                  · intro x rx hrx hm
                    rw [Nat.testBit_or, Bool.or_eq_true] at hm
                    rcases hm with hm | hy
                    · exact has_mine.2 (.inl (hgm.mine x rx hrx hm))
                    · rw [hr_eq, Nat.testBit_two_pow, decide_eq_true_eq] at hy
                      obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hld_lt) hrx).1 hy
                      exact has_mine.2 (.inr ⟨rfl, rfl⟩)
                  · intro x rx hxw hFx hh
                    exact hopp1 x rx hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1)
                  · intro x rx hrx hxw hFx
                    rw [hr_eq]; exact after_testBit hld hnx1 x rx hrx hxw hFx
                have hr := hval_sub p _ hgm2
                rwa [ht0] at hr
  | dag tree =>
    unfold typecheck at hc
    simp only [both_iff, beq_iff, beq_iff_eq, Bool.not_eq_true', Nat.add_eq] at hc
    obtain ⟨ht0, hF, hG, hno4_bit, hfind, hchk⟩ := hc
    have hv := checkDagTree_sound hchk
    intro p b hgm
    have hno4o : ¬b.Four g.w g.h p.other :=
      not_four_opp_of_four_false (fun c r hcw hh => hgm.opp c r hcw (by rw [hF]; exact testBit_allCols.2 hcw) hh)
        hgm.fits hno4_bit
    have hgm' : GoalMatches
        (Goal.mk g.w g.h g.mine0 g.opp0 g.next0 (allCols g.w) (ThreatMask.all g.w g.h) (.linear false false) g.kappa)
        p b := by
      refine { fits := hgm.fits, mine := hgm.mine, opp := ?_, next := ?_, not_four := hgm.not_four }
      · intro c r hcw hFc hh; exact hgm.opp c r hcw (hF ▸ hFc) hh
      · intro c r hr hcw hFc; exact hgm.next c r hr hcw (hF ▸ hFc)
    have hr := dagTree_exec_sound hv _ g.mine0 g.opp0 g.next0 p b rfl hfind hgm' hno4o
    rwa [ht0, hF, hG]
  | weaken gInner e =>
    unfold typecheck at hc
    simp only [both_iff, beq_iff, beq_iff_eq, land_eq] at hc
    obtain ⟨hw, hh, hF, htempo, hgeK, hsubG, hsubM, hsubO, hnx_eq, htc⟩ := hc
    have hv := typecheck_sound htc
    intro p b hgm
    have hgm_in : GoalMatches gInner p b := by
      refine GoalMatches.mk (hw.symm ▸ hh.symm ▸ hgm.fits) ?_ ?_ ?_ (hw.symm ▸ hh.symm ▸ hgm.not_four)
      · intro c r hr hm
        simp only [hh] at hr hm
        exact hgm.mine c r hr (maskSub_iff.1 hsubM _ hm)
      · intro c r hcw hFc hh'
        simp only [hw, hh, hF] at hcw hFc ⊢
        have h1 : (g.opp0 &&& colCells g.h g.footprint g.w).testBit (bit g.h c r) = true := by
          rw [Nat.testBit_and, hgm.opp c r hcw hFc hh',
            (testBit_colCells (Nat.le_of_lt (hgm.fits.has hh').2)).2 ⟨hcw, hFc, (hgm.fits.has hh').2⟩]; rfl
        have h2 := maskSub_iff.1 hsubO _ h1
        rw [Nat.testBit_and, Bool.and_eq_true] at h2
        exact h2.1
      · intro c r hr hcw hFc
        simp only [hw, hh, hF, hnx_eq] at hr hcw hFc ⊢
        exact hgm.next c r hr hcw hFc
    have hr := hv p b hgm_in
    rw [hw, hh, hF, htempo] at hr
    exact hr.weaken' (threatSubset_sound hsubG) hgeK
  | mirror e =>
    unfold typecheck at hc
    simp only [both_iff] at hc
    exact mirror_sound (typecheck_sound hc.2.2)
  | shift k e =>
    unfold typecheck at hc
    simp only [both_iff, Nat.ble_eq, beq_iff, land_eq] at hc
    obtain ⟨hkw, hlow0, hnoFull_b, hexact, htc⟩ := hc
    have hnoFull : k = 0 ∨ ¬∀ x, x < g.w - k → (g.footprint >>> k).testBit x = true := by
      rw [pick_iff] at hnoFull_b
      rcases hnoFull_b with ⟨hk0, _⟩ | ⟨_, hne⟩
      · exact .inl (beq_iff.1 hk0)
      · right; intro hall
        have heq : (g.footprint >>> k) &&& allCols (g.w - k) = allCols (g.w - k) := by
          apply Nat.eq_of_testBit_eq; intro x
          rw [Nat.testBit_and, Bool.eq_iff_iff, Bool.and_eq_true, testBit_allCols]
          exact ⟨fun h => h.2, fun hxw => ⟨hall x hxw, hxw⟩⟩
        simp only [shr_eq, land_eq, Nat.sub_eq, Bool.not_eq_true', Bool.eq_false_iff] at hne
        exact hne (beq_iff.2 heq)
    exact shift_sound hkw hlow0 hnoFull hexact (typecheck_sound htc)

end

/-! ## Top-Level End-to-End Theorems Targeting Unchanged `Connect4/Rules.lean` -/

theorem firstWins_of_typecheck {w h c : Nat} (hc : c < w) (hh : 0 < h) {e : C4Expr}
    (htc : typecheck e (firstGoal w h c .mu) = true) : FirstWins w h :=
  valid_to_FirstWins hc hh (typecheck_sound htc)

theorem secondWins_of_typecheck {w h : Nat} {e : C4Expr}
    (htc : typecheck e (secondGoal w h .mu) = true) : SecondWins w h :=
  valid_to_SecondWins (typecheck_sound htc)

theorem notSecondWins_of_typecheck {w h c : Nat} (hc : c < w) (hh : 0 < h) {e : C4Expr}
    (htc : typecheck e (firstGoal w h c .nu) = true) : ¬SecondWins w h :=
  valid_to_NotSecondWins hc hh (typecheck_sound htc)

theorem notFirstWins_of_typecheck {w h : Nat} {e : C4Expr}
    (htc : typecheck e (secondGoal w h .nu) = true) : ¬FirstWins w h :=
  valid_to_NotFirstWins (typecheck_sound htc)

theorem draw_of_typecheck {w h c : Nat} (hc : c < w) (hh : 0 < h) {e₁ e₂ : C4Expr}
    (htc₁ : typecheck e₁ (firstGoal w h c .nu) = true)
    (htc₂ : typecheck e₂ (secondGoal w h .nu) = true) : Draw w h :=
  valid_to_Draw hc hh (typecheck_sound htc₁) (typecheck_sound htc₂)

end LeanC4PL
