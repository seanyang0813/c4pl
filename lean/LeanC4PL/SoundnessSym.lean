import LeanC4PL.SoundnessLeaves

/-!
# LeanC4PL.SoundnessSym

Soundness proofs for spatial symmetry rules in `C4Lang`:
- `mirror_sound` (`C4Expr.mirror`)
- `shift_sound` (`C4Expr.shift`)
-/

namespace LeanC4PL

open Connect4

/-! ## Mirror Symmetry (`mirror`) -/

def mirrorBoard (w : Nat) (b : Board) : Board :=
  fun c => if c < w then b (w - 1 - c) else []

theorem mirrorBoard_fits {w h : Nat} {b : Board} (hf : Fits w h b) : Fits w h (mirrorBoard w b) where
  outside c hge := by
    have hlt : ¬c < w := by omega
    simp [mirrorBoard, hlt]
  height c := by
    by_cases hcw : c < w
    · simp only [mirrorBoard, hcw, ite_true]; exact hf.height (w - 1 - c)
    · simp [mirrorBoard, hcw]

theorem mirrorBoard_has {w : Nat} {b : Board} {p : Player} {c r : Nat} :
    (mirrorBoard w b).Has p c r ↔ c < w ∧ b.Has p (w - 1 - c) r := by
  unfold Board.Has mirrorBoard
  by_cases hcw : c < w <;> simp [hcw]

theorem mirrorBoard_legal {w h : Nat} {b : Board} {c : Nat} :
    (mirrorBoard w b).Legal w h c ↔ c < w ∧ b.Legal w h (w - 1 - c) := by
  unfold Board.Legal mirrorBoard
  constructor
  · rintro ⟨hcw, hlt⟩
    simp only [hcw, ite_true] at hlt
    exact ⟨hcw, by omega, hlt⟩
  · rintro ⟨hcw, _, hlt⟩
    exact ⟨hcw, by simp only [hcw, ite_true]; exact hlt⟩

theorem mirrorBoard_drop_eq {w : Nat} {b : Board} {p : Player} {c : Nat} (hcw : c < w) :
    ∀ x, x < w → (mirrorBoard w b).drop p c x = mirrorBoard w (b.drop p (w - 1 - c)) x := by
  intro x hxw
  by_cases ex : x = c
  · subst ex; simp only [Board.drop, ite_true, mirrorBoard, hxw]
  · have hne : w - 1 - x ≠ w - 1 - c := by omega
    simp only [Board.drop, ex, ite_false, mirrorBoard, hxw, hne]

theorem mirrorBoard_inv {w : Nat} {b : Board} :
    ∀ x, x < w → mirrorBoard w (mirrorBoard w b) x = b x := by
  intro x hxw
  simp only [mirrorBoard, hxw, ite_true, show w - 1 - x < w by omega, show w - 1 - (w - 1 - x) = x by omega]

theorem mirrorBoard_four_imp {w h : Nat} {b : Board} {p : Player} :
    (mirrorBoard w b).Four w h p → b.Four w h p := by
  rintro ⟨c, hcw, r, hrh, hh | hv | hu | hd⟩
  · have hc3 : c + 3 < w := (mirrorBoard_has.1 (hh 3 (by omega))).1
    refine ⟨w - 1 - (c + 3), by omega, r, hrh, .inl fun k hk => ?_⟩
    have h := (mirrorBoard_has.1 (hh (3 - k) (by omega))).2
    rwa [show w - 1 - (c + (3 - k)) = w - 1 - (c + 3) + k by omega] at h
  · refine ⟨w - 1 - c, by omega, r, hrh, .inr (.inl fun k hk => (mirrorBoard_has.1 (hv k hk)).2)⟩
  · have hc3 : c + 3 < w := (mirrorBoard_has.1 (hu 3 (by omega))).1
    refine ⟨w - 1 - (c + 3), by omega, r, hrh, .inr (.inr (.inr fun k hk => ?_))⟩
    have h := (mirrorBoard_has.1 (hu (3 - k) (by omega))).2
    rwa [show w - 1 - (c + (3 - k)) = w - 1 - (c + 3) + k by omega,
         show r + (3 - k) = r + 3 - k by omega] at h
  · have hc3 : c + 3 < w := (mirrorBoard_has.1 (hd 3 (by omega))).1
    refine ⟨w - 1 - (c + 3), by omega, r, hrh, .inr (.inr (.inl fun k hk => ?_))⟩
    have h := (mirrorBoard_has.1 (hd (3 - k) (by omega))).2
    rwa [show w - 1 - (c + (3 - k)) = w - 1 - (c + 3) + k by omega,
         show r + 3 - (3 - k) = r + k by omega] at h

theorem four_congr {w h : Nat} {b1 b2 : Board} {p : Player}
    (heq : ∀ c, c < w → b1 c = b2 c) (hf1 : Fits w h b1) (h4 : b1.Four w h p) : b2.Four w h p := by
  obtain ⟨c, hcw, r, hrh, h⟩ := h4
  have hh : ∀ x y, b1.Has p x y → b2.Has p x y := fun x y hxy => by
    have hxw := (hf1.has hxy).1
    unfold Board.Has at hxy ⊢; rwa [← heq x hxw]
  exact ⟨c, hcw, r, hrh, h.imp (fun f i hi => hh _ _ (f i hi))
    (fun h => h.imp (fun f i hi => hh _ _ (f i hi))
      (fun h => h.imp (fun f i hi => hh _ _ (f i hi)) (fun f i hi => hh _ _ (f i hi))))⟩

theorem testBit_mirrorOnto {h : Nat} :
    ∀ (k x y c r : Nat), r ≤ h →
      (mirrorOnto h k x y).testBit (bit h c r) =
        if c < k then x.testBit (bit h (k - 1 - c) r) else y.testBit (bit h (c - k) r) := by
  intro k
  induction k with
  | zero =>
    intro x y c r _
    change y.testBit (bit h c r) = if c < 0 then _ else y.testBit (bit h (c - 0) r)
    simp
  | succ k ih =>
    intro x y c r hr
    change (mirrorOnto h k (x >>> (h + 1)) ((y <<< (h + 1)) ||| (x % 2 ^ (h + 1)))).testBit (bit h c r) = _
    rw [ih _ _ c r hr]
    by_cases hck : c < k
    · have hck1 : c < k + 1 := by omega
      simp only [hck, hck1, ite_true]
      rw [Nat.testBit_shiftRight]
      congr 1
      simp only [bit]
      have h1 : k - 1 - c + 1 = k + 1 - 1 - c := by omega
      rw [Nat.add_comm, show (k - 1 - c) * (h + 1) + r + (h + 1) = (k - 1 - c + 1) * (h + 1) + r by
        rw [Nat.add_mul, Nat.one_mul]; omega, h1]
    · by_cases eck : c = k
      · subst eck
        simp only [Nat.lt_irrefl, ite_false, show c < c + 1 by omega, ite_true, Nat.sub_self]
        rw [Nat.testBit_or, Nat.testBit_shiftLeft, Nat.testBit_mod_two_pow]
        have hlt : bit h 0 r < h + 1 := by unfold bit; omega
        have hnotge : ¬(h + 1 ≤ bit h 0 r) := by omega
        rw [decide_eq_false hnotge, Bool.false_and, Bool.false_or, decide_eq_true hlt, Bool.true_and]
        have : c + 1 - 1 - c = 0 := by omega
        rw [this]
      · have hnot1 : ¬c < k + 1 := by omega
        simp only [hck, hnot1, ite_false]
        rw [Nat.testBit_or, Nat.testBit_shiftLeft, Nat.testBit_mod_two_pow]
        have hge : h + 1 ≤ bit h (c - k) r := by
          unfold bit
          have h1 : 1 * (h + 1) ≤ (c - k) * (h + 1) := Nat.mul_le_mul_right (h + 1) (by omega)
          omega
        have hnotlt : ¬bit h (c - k) r < h + 1 := by omega
        rw [decide_eq_true hge, Bool.true_and, decide_eq_false hnotlt, Bool.false_and, Bool.or_false]
        congr 1
        unfold bit
        have hsub : c - k = (c - (k + 1)) + 1 := by omega
        rw [hsub, Nat.add_mul, Nat.one_mul]; omega

theorem testBit_mirrorMask {h w x c r : Nat} (hr : r ≤ h) :
    (mirrorMask h w x).testBit (bit h c r) = if c < w then x.testBit (bit h (w - 1 - c) r) else false := by
  unfold mirrorMask
  rw [testBit_mirrorOnto w x 0 c r hr]
  split <;> simp

noncomputable def mirrorColsAux (w F : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => Bool.rec (mirrorColsAux w F k) (Nat.lor (mirrorColsAux w F k) (Nat.pow 2 (Nat.sub (Nat.sub w 1) k))) (Nat.testBit F k)

theorem mirrorColsAux_eq_rec (w F k : Nat) :
    mirrorColsAux w F k = Nat.rec (motive := fun _ => Nat) 0
      (fun i acc => Bool.rec acc (Nat.lor acc (Nat.pow 2 (Nat.sub (Nat.sub w 1) i))) (Nat.testBit F i)) k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [mirrorColsAux, ih]

theorem testBit_mirrorColsAux {w F : Nat} :
    ∀ (k c : Nat), k ≤ w →
      ((mirrorColsAux w F k).testBit c = true ↔
       c < w ∧ w - k ≤ c ∧ F.testBit (w - 1 - c) = true) := by
  intro k
  induction k with
  | zero =>
    intro c _
    simp only [mirrorColsAux, Nat.zero_testBit, Bool.false_eq_true, false_iff]
    omega
  | succ k ih =>
    intro c hk
    simp only [mirrorColsAux]
    cases hFk : F.testBit k with
    | false =>
      dsimp only
      rw [ih c (by omega)]
      constructor
      · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by omega, h3⟩
      · rintro ⟨h1, h2, h3⟩
        refine ⟨h1, ?_, h3⟩
        by_cases ec : c = w - 1 - k
        · subst ec; rw [show w - 1 - (w - 1 - k) = k by omega, hFk] at h3; simp at h3
        · omega
    | true =>
      dsimp only
      rw [lor_eq, Nat.pow_eq, Nat.sub_eq, Nat.sub_eq, Nat.testBit_or, Bool.or_eq_true, ih c (by omega),
        Nat.testBit_two_pow, decide_eq_true_eq]
      constructor
      · rintro (⟨h1, h2, h3⟩ | rfl)
        · exact ⟨h1, by omega, h3⟩
        · exact ⟨by omega, by omega, by rw [show w - 1 - (w - 1 - k) = k by omega]; exact hFk⟩
      · rintro ⟨h1, h2, h3⟩
        by_cases ec : c = w - 1 - k
        · exact .inr ec.symm
        · exact .inl ⟨h1, by omega, h3⟩

theorem testBit_mirrorCols {w F c : Nat} :
    (mirrorCols w F).testBit c = true ↔ c < w ∧ F.testBit (w - 1 - c) = true := by
  have h := testBit_mirrorColsAux (w := w) (F := F) w c (Nat.le_refl w)
  rw [mirrorColsAux_eq_rec] at h
  simpa [mirrorCols] using h

theorem oppBlocked_of_mirror {w h F : Nat} {G : ThreatMask} {b : Board} {p : Player}
    (hbl : OppBlocked w h (mirrorCols w F) (mirrorThreats w h G) (mirrorBoard w b) p) :
    OppBlocked w h F G b p := by
  intro h4p d i hG hli
  have h4m : ¬(mirrorBoard w b).Four w h p := fun h4m => h4p (mirrorBoard_four_imp h4m)
  have mirror_line : ∃ d' i', (mirrorThreats w h G).Has h d' i' ∧
      (linesIn d' (rows h h w)).testBit i' = true ∧
      ∀ k, k < 4 → ∀ c' r', r' ≤ h → i' + k * d' = bit h c' r' → c' < w →
        ∃ k0, k0 < 4 ∧ i + k0 * d = bit h (w - 1 - c') r' := by
    obtain ⟨c0, r0, hr0, hc0w, e0⟩ := on_board_of_linesIn_rows hli 0 (by omega)
    have ei0 : i = bit h c0 r0 := by simpa using e0
    have ⟨_, h1, h2, h3⟩ := testBit_linesIn.1 hli
    rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
    · subst ed
      have hr1 : r0 + 1 < h := by
        have e1 : i + 1 = bit h c0 (r0 + 1) := by rw [ei0, bit_up]
        rw [e1, testBit_rows (by omega) (by omega)] at h1; exact h1.2
      have hr2 : r0 + 2 < h := by
        have e2 : i + 2 * 1 = bit h c0 (r0 + 2) := by rw [ei0, bit_up, bit_up]
        rw [e2, testBit_rows (by omega) (by omega)] at h2; exact h2.2
      have hr3 : r0 + 3 < h := by
        have e3 : i + 3 * 1 = bit h c0 (r0 + 3) := by rw [ei0, bit_up, bit_up, bit_up]
        rw [e3, testBit_rows (by omega) (by omega)] at h3; exact h3.2
      refine ⟨1, bit h (w - 1 - c0) r0, .inl ⟨rfl, ?_⟩, ?_, ?_⟩
      · rw [mirrorThreats, testBit_mirrorMask (Nat.le_of_lt hr0), ite_eq_left (by omega),
          show w - 1 - (w - 1 - c0) = c0 by omega, ← ei0]; exact hi
      · refine testBit_linesIn.2 ⟨?_, ?_, ?_, ?_⟩
        · exact (testBit_rows (by omega) (Nat.le_of_lt hr0)).2 ⟨by omega, hr0⟩
        · rw [← bit_up]; exact (testBit_rows (by omega) (Nat.le_of_lt hr1)).2 ⟨by omega, hr1⟩
        · rw [show bit h (w - 1 - c0) r0 + 2 * 1 = bit h (w - 1 - c0) (r0 + 2) by rw [bit_up, bit_up]]
          exact (testBit_rows (by omega) (Nat.le_of_lt hr2)).2 ⟨by omega, hr2⟩
        · rw [show bit h (w - 1 - c0) r0 + 3 * 1 = bit h (w - 1 - c0) (r0 + 3) by rw [bit_up, bit_up, bit_up]]
          exact (testBit_rows (by omega) (Nat.le_of_lt hr3)).2 ⟨by omega, hr3⟩
      · intro k hk c' r' hr' ek hc'w
        have hbit : bit h c' r' = bit h (w - 1 - c0) (r0 + k) := by unfold bit at ek ⊢; omega
        obtain ⟨rfl, rfl⟩ := (bit_inj hr' (by omega)).1 hbit
        refine ⟨k, hk, ?_⟩
        rw [show w - 1 - (w - 1 - c0) = c0 by omega]; unfold bit at ei0 ⊢; omega
    · subst ed
      have hc03 : c0 + 3 < w := by
        have e3 : i + 3 * (h + 1) = bit h (c0 + 3) r0 := by unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
        rw [e3, testBit_rows (by omega) (Nat.le_of_lt hr0)] at h3; exact h3.1
      refine ⟨h + 1, bit h (w - 1 - (c0 + 3)) r0, .inr (.inl ⟨rfl, ?_⟩), ?_, ?_⟩
      · simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight]
        rw [show 3 * (h + 1) + bit h (w - 1 - (c0 + 3)) r0 = bit h (w - 1 - c0) r0 by
          unfold bit; have : 3 + (w - 1 - (c0 + 3)) = w - 1 - c0 := by omega
          rw [← this, Nat.add_mul]; omega]
        rw [testBit_mirrorMask (Nat.le_of_lt hr0), ite_eq_left (by omega),
          show w - 1 - (w - 1 - c0) = c0 by omega, ← ei0]; exact hi
      · have hk : ∀ k, k < 4 → (rows h h w).testBit (bit h (w - 1 - (c0 + 3)) r0 + k * (h + 1)) = true := by
          intro k hk
          rw [show bit h (w - 1 - (c0 + 3)) r0 + k * (h + 1) = bit h (w - 1 - (c0 + 3) + k) r0 by
            unfold bit; rw [Nat.add_mul]; omega]
          exact (testBit_rows (by omega) (Nat.le_of_lt hr0)).2 ⟨by omega, hr0⟩
        exact testBit_linesIn.2 ⟨by simpa using hk 0 (by omega), by simpa using hk 1 (by omega),
          hk 2 (by omega), hk 3 (by omega)⟩
      · intro k hk c' r' hr' ek hc'w
        have hbit : bit h c' r' = bit h (w - 1 - (c0 + 3) + k) r0 := by
          unfold bit at ek ⊢; rw [Nat.add_mul]; omega
        obtain ⟨rfl, rfl⟩ := (bit_inj hr' (Nat.le_of_lt hr0)).1 hbit
        refine ⟨3 - k, by omega, ?_⟩
        rw [show w - 1 - (w - 1 - (c0 + 3) + k) = c0 + (3 - k) by omega]
        unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
    · subst ed
      have hr1 : r0 + 1 < h := by
        have e1 : i + (h + 2) = bit h (c0 + 1) (r0 + 1) := by unfold bit at ei0 ⊢; rw [Nat.add_mul, Nat.one_mul]; omega
        rw [e1, testBit_rows (by omega) (by omega)] at h1; exact h1.2
      have hr2 : r0 + 2 < h := by
        have e2 : i + 2 * (h + 2) = bit h (c0 + 2) (r0 + 2) := by unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
        rw [e2, testBit_rows (by omega) (by omega)] at h2; exact h2.2
      have h3' : c0 + 3 < w ∧ r0 + 3 < h := by
        have e3 : i + 3 * (h + 2) = bit h (c0 + 3) (r0 + 3) := by unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
        rw [e3, testBit_rows (by omega) (by omega)] at h3; exact h3
      obtain ⟨hc03, hr3⟩ := h3'
      refine ⟨h, bit h (w - 1 - (c0 + 3)) (r0 + 3), .inr (.inr (.inr ⟨rfl, ?_⟩)), ?_, ?_⟩
      · simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.testBit_shiftRight]
        rw [show 3 * h + bit h (w - 1 - (c0 + 3)) (r0 + 3) = bit h (w - 1 - c0) r0 by
          unfold bit; have : 3 + (w - 1 - (c0 + 3)) = w - 1 - c0 := by omega
          rw [← this, Nat.add_mul]; omega]
        rw [testBit_mirrorMask (Nat.le_of_lt hr0), ite_eq_left (by omega),
          show w - 1 - (w - 1 - c0) = c0 by omega, ← ei0]; exact hi
      · have hk : ∀ k, k < 4 → (rows h h w).testBit (bit h (w - 1 - (c0 + 3)) (r0 + 3) + k * h) = true := by
          intro k hk
          rw [show bit h (w - 1 - (c0 + 3)) (r0 + 3) + k * h = bit h (w - 1 - (c0 + 3) + k) (r0 + 3 - k) by
            simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one]; omega]
          exact (testBit_rows (by omega) (by omega)).2 ⟨by omega, by omega⟩
        exact testBit_linesIn.2 ⟨by simpa using hk 0 (by omega), by simpa using hk 1 (by omega),
          hk 2 (by omega), hk 3 (by omega)⟩
      · intro k hk c' r' hr' ek hc'w
        have hbit : bit h c' r' = bit h (w - 1 - (c0 + 3) + k) (r0 + 3 - k) := by
          simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one] at ek ⊢; omega
        obtain ⟨rfl, rfl⟩ := (bit_inj hr' (by omega)).1 hbit
        refine ⟨3 - k, by omega, ?_⟩
        rw [show w - 1 - (w - 1 - (c0 + 3) + k) = c0 + (3 - k) by omega]
        simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one] at ei0 ⊢; omega
    · rw [ed] at h1 h2 h3
      have hr0_ge1 : 1 ≤ r0 := by
        apply Classical.byContradiction; intro h0
        have er0 : r0 = 0 := by omega
        have e1 : i + h = bit h c0 h := by unfold bit at ei0 ⊢; omega
        rw [e1, testBit_rows (by omega) (Nat.le_refl h)] at h1; omega
      have hr0_ge2 : 2 ≤ r0 := by
        apply Classical.byContradiction; intro h0
        have er0 : r0 = 1 := by omega
        have e2 : i + 2 * h = bit h (c0 + 1) h := by unfold bit at ei0 ⊢; rw [Nat.add_mul, Nat.one_mul]; omega
        rw [e2, testBit_rows (by omega) (Nat.le_refl h)] at h2; omega
      have hr0_ge3 : 3 ≤ r0 := by
        apply Classical.byContradiction; intro h0
        have er0 : r0 = 2 := by omega
        have e3 : i + 3 * h = bit h (c0 + 2) h := by unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
        rw [e3, testBit_rows (by omega) (Nat.le_refl h)] at h3; omega
      have hc03 : c0 + 3 < w := by
        have e3 : i + 3 * h = bit h (c0 + 3) (r0 - 3) := by unfold bit at ei0 ⊢; rw [Nat.add_mul]; omega
        rw [e3, testBit_rows (by omega) (by omega)] at h3; exact h3.1
      refine ⟨h + 2, bit h (w - 1 - (c0 + 3)) (r0 - 3), .inr (.inr (.inl ⟨rfl, ?_⟩)), ?_, ?_⟩
      · simp only [mirrorThreats, shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight]
        rw [show 3 * (h + 2) + bit h (w - 1 - (c0 + 3)) (r0 - 3) = bit h (w - 1 - c0) r0 by
          unfold bit; have : 3 + (w - 1 - (c0 + 3)) = w - 1 - c0 := by omega
          rw [← this, Nat.add_mul]; omega]
        rw [testBit_mirrorMask (Nat.le_of_lt hr0), ite_eq_left (by omega),
          show w - 1 - (w - 1 - c0) = c0 by omega, ← ei0]; exact hi
      · have hk : ∀ k, k < 4 → (rows h h w).testBit (bit h (w - 1 - (c0 + 3)) (r0 - 3) + k * (h + 2)) = true := by
          intro k hk
          rw [show bit h (w - 1 - (c0 + 3)) (r0 - 3) + k * (h + 2) = bit h (w - 1 - (c0 + 3) + k) (r0 - 3 + k) by
            simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one]; omega]
          exact (testBit_rows (by omega) (by omega)).2 ⟨by omega, by omega⟩
        exact testBit_linesIn.2 ⟨by simpa using hk 0 (by omega), by simpa using hk 1 (by omega),
          hk 2 (by omega), hk 3 (by omega)⟩
      · intro k hk c' r' hr' ek hc'w
        have hbit : bit h c' r' = bit h (w - 1 - (c0 + 3) + k) (r0 - 3 + k) := by
          simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one] at ek ⊢; omega
        obtain ⟨rfl, rfl⟩ := (bit_inj hr' (by omega)).1 hbit
        refine ⟨3 - k, by omega, ?_⟩
        rw [show w - 1 - (w - 1 - (c0 + 3) + k) = c0 + (3 - k) by omega, ed]
        simp only [bit, Nat.add_mul, Nat.mul_add, Nat.mul_one] at ei0 ⊢; omega
  obtain ⟨d', i', hG', hli', hmap⟩ := mirror_line
  obtain ⟨k, hk, c', r', hr', ek, hc'w, hFm, hno⟩ := hbl h4m d' i' hG' hli'
  obtain ⟨k0, hk0, ek0⟩ := hmap k hk c' r' hr' ek hc'w
  have hFc : F.testBit (w - 1 - c') = true := (testBit_mirrorCols.1 hFm).2
  refine ⟨k0, hk0, w - 1 - c', r', hr', ek0, by omega, hFc, fun hh => hno (mirrorBoard_has.2 ⟨hc'w, hh⟩)⟩

theorem regionHolds_of_board_eq {w h F : Nat} {G : ThreatMask} {p : Player}
    {tempo : TempoKind} {kappa : Polarity} {b1 b2 : Board}
    (hr : RegionHolds w h p F G tempo kappa b1) (hf2 : Fits w h b2)
    (heq : ∀ c, c < w → b1 c = b2 c) :
    RegionHolds w h p F G tempo kappa b2 :=
  hr.congr' hf2 (fun c hcw _ => (heq c hcw).symm) (fun c r hh => by
    have hcw := (hr.fits.has hh).1
    unfold Board.Has at hh ⊢; rwa [← heq c hcw])

theorem regionHolds_of_mirror {w h F : Nat} {G : ThreatMask} {p : Player} :
    ∀ (n : Nat) (tempo : TempoKind) (kappa : Polarity) (b : Board),
      emptiesIn h F b w = n →
      Fits w h b →
      RegionHolds w h p (mirrorCols w F) (mirrorThreats w h G) tempo kappa (mirrorBoard w b) →
      RegionHolds w h p F G tempo kappa b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro tempo kappa b hn hfb hr
    refine RegionHolds.mkFull hfb (oppBlocked_of_mirror hr.blocked) ?_ ?_ ?_
    · intro hmu hns h4p
      have h4m : ¬(mirrorBoard w b).Four w h p := fun hm => h4p (mirrorBoard_four_imp hm)
      obtain ⟨c', hc'w, hFm, hlt⟩ := hr.win_nonempty hmu hns h4m
      simp only [mirrorBoard, hc'w, ite_true] at hlt
      exact ⟨w - 1 - c', by omega, (testBit_mirrorCols.1 hFm).2, hlt⟩
    · intro hho h4p
      have h4m : ¬(mirrorBoard w b).Four w h p := fun hm => h4p (mirrorBoard_four_imp hm)
      obtain ⟨d', hFd', hld', hres⟩ := hr.handoff_step hho h4m
      have hld : b.Legal w h (w - 1 - d') := (mirrorBoard_legal.1 hld').2
      refine ⟨w - 1 - d', (testBit_mirrorCols.1 hFd').2, hld, ?_⟩
      rcases hres with hw | hr'
      · exact .inl (mirrorBoard_four_imp (four_congr (mirrorBoard_drop_eq hld'.1) ((mirrorBoard_fits hfb).drop hld') hw))
      · right
        have e1 := emptiesIn_drop_mem (F := F) (p := p) hld (testBit_mirrorCols.1 hFd').2
        have hr'' := regionHolds_of_board_eq hr' (mirrorBoard_fits (hfb.drop hld)) (mirrorBoard_drop_eq hld'.1)
        exact ih _ (by omega) _ _ _ rfl (hfb.drop hld) hr''
    · intro h4p c hFc hlc
      have hcw : c < w := hlc.1
      have h4m : ¬(mirrorBoard w b).Four w h p := fun hm => h4p (mirrorBoard_four_imp hm)
      have hFm : (mirrorCols w F).testBit (w - 1 - c) = true :=
        testBit_mirrorCols.2 ⟨by omega, by rwa [show w - 1 - (w - 1 - c) = c by omega]⟩
      have hlm : (mirrorBoard w b).Legal w h (w - 1 - c) :=
        mirrorBoard_legal.2 ⟨by omega, by rwa [show w - 1 - (w - 1 - c) = c by omega]⟩
      obtain ⟨hbl1, hstep⟩ := hr.opp_step h4m hFm hlm
      have hdrop_eq : ∀ x, x < w → ((mirrorBoard w b).drop p.other (w - 1 - c)) x =
          mirrorBoard w (b.drop p.other c) x := fun x hxw => by
        have := mirrorBoard_drop_eq (b := b) (p := p.other) (c := w - 1 - c) (by omega) x hxw
        rwa [show w - 1 - (w - 1 - c) = c by omega] at this
      have hbl1' : OppBlocked w h (mirrorCols w F) (mirrorThreats w h G) (mirrorBoard w (b.drop p.other c)) p := by
        intro h4m' d' i' hG' hli'
        have h4m'' : ¬((mirrorBoard w b).drop p.other (w - 1 - c)).Four w h p :=
          fun hm => h4m' (four_congr hdrop_eq ((mirrorBoard_fits hfb).drop hlm) hm)
        obtain ⟨k, hk, x, r, hr, ek, hxw, hFx, hno⟩ := hbl1 h4m'' d' i' hG' hli'
        refine ⟨k, hk, x, r, hr, ek, hxw, hFx, fun hh => hno ?_⟩
        unfold Board.Has at hh ⊢; rwa [hdrop_eq x hxw]
      refine ⟨oppBlocked_of_mirror hbl1', ?_⟩
      rcases hstep with ⟨d', hFd', hld', hres⟩ | ⟨hsp, hrsp⟩ | ⟨hfullM, hem0, hnu⟩
      · left
        have hd'w : d' < w := hld'.1
        have hld : (b.drop p.other c).Legal w h (w - 1 - d') := by
          have h2 := hld'.2
          rw [hdrop_eq d' hd'w] at h2
          exact (mirrorBoard_legal.1 ⟨hd'w, h2⟩).2
        refine ⟨w - 1 - d', (testBit_mirrorCols.1 hFd').2, hld, ?_⟩
        have hdrop2_eq : ∀ x, x < w → (((mirrorBoard w b).drop p.other (w - 1 - c)).drop p d') x =
            mirrorBoard w ((b.drop p.other c).drop p (w - 1 - d')) x := fun x hxw => by
          have h1 := hdrop_eq x hxw
          have h2 := mirrorBoard_drop_eq (b := b.drop p.other c) (p := p) hd'w x hxw
          by_cases ex : x = d'
          · subst ex
            show (if x = x then ((mirrorBoard w b).drop p.other (w - 1 - c)) x ++ [p] else _) = _
            rw [ite_eq_left rfl, h1]
            simpa [Board.drop] using h2
          · show (if x = d' then _ else ((mirrorBoard w b).drop p.other (w - 1 - c)) x) = _
            rw [ite_eq_right ex, h1]
            simpa [Board.drop, ex] using h2
        rcases hres with hw | hr'
        · exact .inl (mirrorBoard_four_imp (four_congr hdrop2_eq (((mirrorBoard_fits hfb).drop hlm).drop hld') hw))
        · right
          have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := F) (p := p) hld (testBit_mirrorCols.1 hFd').2
          have hr'' := regionHolds_of_board_eq hr' (mirrorBoard_fits ((hfb.drop hlc).drop hld)) hdrop2_eq
          exact ih _ (by omega) _ _ _ rfl ((hfb.drop hlc).drop hld) hr''
      · right; left
        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
        have hrsp' := regionHolds_of_board_eq hrsp (mirrorBoard_fits (hfb.drop hlc)) hdrop_eq
        exact ⟨hsp, ih _ (by omega) _ _ _ rfl (hfb.drop hlc) hrsp'⟩
      · right; right
        have hfullF : ∀ x, x < w → F.testBit x = true := fun x hxw => by
          have := (testBit_mirrorCols.1 (hfullM (w - 1 - x) (by omega))).2
          rwa [show w - 1 - (w - 1 - x) = x by omega] at this
        have hem0' : emptiesIn h F (b.drop p.other c) w = 0 := by
          apply Classical.byContradiction; intro hne
          have aux : ∀ m, m ≤ w → 0 < emptiesIn h F (b.drop p.other c) m →
              ∃ x, x < m ∧ F.testBit x = true ∧ ((b.drop p.other c) x).length < h := by
            intro m
            induction m with
            | zero => intro _ hp; simp [emptiesIn] at hp
            | succ m ihm =>
              intro hmw hp
              simp only [emptiesIn] at hp
              cases hFm' : F.testBit m with
              | false =>
                rw [hFm'] at hp; simp only [Bool.false_eq_true, ite_false, Nat.add_zero] at hp
                obtain ⟨x, hx, h1, h2⟩ := ihm (by omega) hp
                exact ⟨x, by omega, h1, h2⟩
              | true =>
                rw [hFm'] at hp; simp only [ite_true] at hp
                by_cases hlt : ((b.drop p.other c) m).length < h
                · exact ⟨m, by omega, hFm', hlt⟩
                · obtain ⟨x, hx, h1, h2⟩ := ihm (by omega) (by omega)
                  exact ⟨x, by omega, h1, h2⟩
          obtain ⟨x, hxw, _, hlt⟩ := aux w (Nat.le_refl w) (by omega)
          have hlx : ((mirrorBoard w b).drop p.other (w - 1 - c)).Legal w h (w - 1 - x) := by
            refine ⟨by omega, ?_⟩
            rw [hdrop_eq (w - 1 - x) (by omega)]
            simp only [mirrorBoard, show w - 1 - x < w by omega, ite_true, show w - 1 - (w - 1 - x) = x by omega]
            exact hlt
          have := emptiesIn_pos_of_legal (F := mirrorCols w F) (hfullM (w - 1 - x) (by omega)) hlx
          omega
        exact ⟨hfullF, hem0', hnu⟩

theorem mirror_sound {g : Goal} (hv : Valid (mirrorGoal g)) : Valid g := by
  intro p b hgm
  have hgm_m : GoalMatches (mirrorGoal g) p (mirrorBoard g.w b) := by
    refine { fits := mirrorBoard_fits hgm.fits, mine := ?_, opp := ?_, next := ?_, not_four := ?_ }
    · intro c r hr hi
      dsimp only [mirrorGoal] at hr hi ⊢
      rw [testBit_mirrorMask hr] at hi
      by_cases hcw : c < g.w
      · rw [ite_eq_left hcw] at hi
        exact mirrorBoard_has.2 ⟨hcw, hgm.mine (g.w - 1 - c) r hr hi⟩
      · rw [ite_eq_right hcw] at hi; simp at hi
    · intro c r hcw hFc hh
      dsimp only [mirrorGoal] at hcw hFc hh ⊢
      obtain ⟨_, hh'⟩ := mirrorBoard_has.1 hh
      have hrh := (hgm.fits.has hh').2
      rw [testBit_mirrorMask (Nat.le_of_lt hrh), ite_eq_left hcw]
      exact hgm.opp (g.w - 1 - c) r (by omega) (testBit_mirrorCols.1 hFc).2 hh'
    · intro c r hr hcw hFc
      dsimp only [mirrorGoal] at hr hcw hFc ⊢
      rw [testBit_mirrorMask hr, ite_eq_left hcw]
      simp only [mirrorBoard, hcw, ite_true]
      exact hgm.next (g.w - 1 - c) r hr (by omega) (testBit_mirrorCols.1 hFc).2
    · intro hm; exact hgm.not_four (mirrorBoard_four_imp hm)
  exact regionHolds_of_mirror _ _ _ b rfl hgm.fits (hv p (mirrorBoard g.w b) hgm_m)

/-! ## Column Shift Symmetry (`shift`) -/

def shiftBoard (k : Nat) (b : Board) : Board :=
  fun c => b (c + k)

theorem shiftBoard_fits {w h k : Nat} {b : Board} (hk : k ≤ w) (hf : Fits w h b) :
    Fits (w - k) h (shiftBoard k b) where
  outside c hge := hf.outside (c + k) (by omega)
  height c := hf.height (c + k)

theorem shiftBoard_has {k : Nat} {b : Board} {p : Player} {c r : Nat} :
    (shiftBoard k b).Has p c r ↔ b.Has p (c + k) r := Iff.rfl

theorem shiftBoard_legal {w h k c : Nat} {b : Board} (hk : k ≤ w) :
    (shiftBoard k b).Legal (w - k) h c ↔ b.Legal w h (c + k) := by
  unfold Board.Legal shiftBoard; omega

theorem shiftBoard_drop_eq {k c : Nat} {b : Board} {p : Player} :
    (shiftBoard k b).drop p c = shiftBoard k (b.drop p (c + k)) := by
  funext x
  unfold Board.drop shiftBoard
  by_cases ex : x = c
  · subst ex; simp
  · have hne : x + k ≠ c + k := by omega
    simp [ex]

theorem four_of_shiftBoard {w h k : Nat} {b : Board} {p : Player} (hk : k ≤ w) :
    (shiftBoard k b).Four (w - k) h p → b.Four w h p := by
  rintro ⟨c, hcw, r, hrh, hh | hv | hu | hd⟩
  · refine ⟨c + k, by omega, r, hrh, .inl fun i hi => ?_⟩
    have := shiftBoard_has.1 (hh i hi); rwa [show c + i + k = c + k + i by omega] at this
  · refine ⟨c + k, by omega, r, hrh, .inr (.inl fun i hi => shiftBoard_has.1 (hv i hi))⟩
  · refine ⟨c + k, by omega, r, hrh, .inr (.inr (.inl fun i hi => ?_))⟩
    have := shiftBoard_has.1 (hu i hi); rwa [show c + i + k = c + k + i by omega] at this
  · refine ⟨c + k, by omega, r, hrh, .inr (.inr (.inr fun i hi => ?_))⟩
    have := shiftBoard_has.1 (hd i hi); rwa [show c + i + k = c + k + i by omega] at this

theorem oppBlocked_of_shift {w h k F : Nat} {G : ThreatMask} {b : Board} {p : Player}
    (hk : k ≤ w) (hexact : shiftThreatsExact h k G = true)
    (hbl : OppBlocked (w - k) h (F >>> k) (shiftThreats h k G) (shiftBoard k b) p) :
    OppBlocked w h F G b p := by
  intro h4p d i hG hli
  have h4s : ¬(shiftBoard k b).Four (w - k) h p := fun hs => h4p (four_of_shiftBoard hk hs)
  unfold shiftThreatsExact at hexact
  simp only [both_iff, beq_iff, shl_eq, shr_eq, Nat.mul_eq, Nat.add_eq] at hexact
  obtain ⟨hv_ex, hh_ex, hu_ex, hd_ex⟩ := hexact
  have extract_ge : ∀ {M : Nat}, ((M >>> (k * (h + 1))) <<< (k * (h + 1))) = M → M.testBit i = true →
      k * (h + 1) ≤ i ∧ (M >>> (k * (h + 1))).testBit (i - k * (h + 1)) = true := by
    intro M hM hi
    rw [← hM, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
    exact hi
  have hGs : k * (h + 1) ≤ i ∧ (shiftThreats h k G).Has h d (i - k * (h + 1)) := by
    rcases hG with ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩
    · have ⟨h1, h2⟩ := extract_ge hv_ex hi; exact ⟨h1, .inl ⟨rfl, h2⟩⟩
    · have ⟨h1, h2⟩ := extract_ge hh_ex hi; exact ⟨h1, .inr (.inl ⟨rfl, h2⟩)⟩
    · have ⟨h1, h2⟩ := extract_ge hu_ex hi; exact ⟨h1, .inr (.inr (.inl ⟨rfl, h2⟩))⟩
    · have ⟨h1, h2⟩ := extract_ge hd_ex hi; exact ⟨h1, .inr (.inr (.inr ⟨rfl, h2⟩))⟩
  obtain ⟨hge, hGs'⟩ := hGs
  have hli' : (linesIn d (rows h h (w - k))).testBit (i - k * (h + 1)) = true := by
    have cell_ok : ∀ m, m < 4 → (rows h h (w - k)).testBit (i - k * (h + 1) + m * d) = true := by
      intro m hm
      obtain ⟨c, r, hrh, hcw, em⟩ := on_board_of_linesIn_rows hli m hm
      have hck : k ≤ c := by
        apply Classical.byContradiction; intro hlt
        have h1 : (c + 1) * (h + 1) ≤ k * (h + 1) := Nat.mul_le_mul_right (h + 1) (by omega)
        rw [Nat.add_mul, Nat.one_mul] at h1
        unfold bit at em; omega
      have em' : i - k * (h + 1) + m * d = bit h (c - k) r := by
        unfold bit at em ⊢
        have : c * (h + 1) = (c - k) * (h + 1) + k * (h + 1) := by
          rw [← Nat.add_mul, show c - k + k = c by omega]
        omega
      rw [em', testBit_rows (by omega) (Nat.le_of_lt hrh)]
      exact ⟨by omega, hrh⟩
    exact testBit_linesIn.2 ⟨by simpa using cell_ok 0 (by omega), by simpa using cell_ok 1 (by omega),
      cell_ok 2 (by omega), cell_ok 3 (by omega)⟩
  obtain ⟨m, hm, c', r', hr', em', hc'w, hFc', hno⟩ := hbl h4s d (i - k * (h + 1)) hGs' hli'
  rw [Nat.testBit_shiftRight, Nat.add_comm] at hFc'
  refine ⟨m, hm, c' + k, r', hr', ?_, by omega, hFc', hno⟩
  unfold bit at em' ⊢
  rw [Nat.add_mul]; omega

theorem regionHolds_of_shift {w h k F : Nat} {G : ThreatMask} {p : Player}
    (hk : k ≤ w) (hF0 : F &&& allCols k = 0)
    (hnoFull : k = 0 ∨ ¬∀ x, x < w - k → (F >>> k).testBit x = true)
    (hexact : shiftThreatsExact h k G = true) :
    ∀ (n : Nat) (tempo : TempoKind) (kappa : Polarity) (b : Board),
      emptiesIn h F b w = n →
      Fits w h b →
      RegionHolds (w - k) h p (F >>> k) (shiftThreats h k G) tempo kappa (shiftBoard k b) →
      RegionHolds w h p F G tempo kappa b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro tempo kappa b hn hfb hr
    refine RegionHolds.mkFull hfb (oppBlocked_of_shift hk hexact hr.blocked) ?_ ?_ ?_
    · intro hmu hns h4p
      have h4s : ¬(shiftBoard k b).Four (w - k) h p := fun hs => h4p (four_of_shiftBoard hk hs)
      obtain ⟨c', hc'w, hFc', hlt⟩ := hr.win_nonempty hmu hns h4s
      rw [Nat.testBit_shiftRight, Nat.add_comm] at hFc'
      exact ⟨c' + k, by omega, hFc', hlt⟩
    · intro hho h4p
      have h4s : ¬(shiftBoard k b).Four (w - k) h p := fun hs => h4p (four_of_shiftBoard hk hs)
      obtain ⟨d', hFd', hld', hres⟩ := hr.handoff_step hho h4s
      rw [Nat.testBit_shiftRight, Nat.add_comm] at hFd'
      have hld : b.Legal w h (d' + k) := (shiftBoard_legal hk).1 hld'
      refine ⟨d' + k, hFd', hld, ?_⟩
      rw [shiftBoard_drop_eq] at hres
      rcases hres with hw | hr'
      · exact .inl (four_of_shiftBoard hk hw)
      · right
        have e1 := emptiesIn_drop_mem (F := F) (p := p) hld hFd'
        exact ih _ (by omega) _ _ _ rfl (hfb.drop hld) hr'
    · intro h4p c hFc hlc
      have h4s : ¬(shiftBoard k b).Four (w - k) h p := fun hs => h4p (four_of_shiftBoard hk hs)
      have hck : k ≤ c := by
        apply Classical.byContradiction; intro hlt
        have : (F &&& allCols k).testBit c = true := by
          rw [Nat.testBit_and, hFc, testBit_allCols.2 (by omega)]; rfl
        rw [hF0] at this; simp at this
      have hFc' : (F >>> k).testBit (c - k) = true := by
        rw [Nat.testBit_shiftRight, show k + (c - k) = c by omega]; exact hFc
      have hlc' : (shiftBoard k b).Legal (w - k) h (c - k) :=
        (shiftBoard_legal hk).2 (by rwa [show c - k + k = c by omega])
      obtain ⟨hbl1, hstep⟩ := hr.opp_step h4s hFc' hlc'
      rw [shiftBoard_drop_eq, show c - k + k = c by omega] at hbl1 hstep
      refine ⟨oppBlocked_of_shift hk hexact hbl1, ?_⟩
      rcases hstep with ⟨d', hFd', hld', hres⟩ | ⟨hsp, hrsp⟩ | ⟨hfullS, hem0, hnu⟩
      · left
        rw [Nat.testBit_shiftRight, Nat.add_comm] at hFd'
        have hld : (b.drop p.other c).Legal w h (d' + k) := (shiftBoard_legal hk).1 hld'
        refine ⟨d' + k, hFd', hld, ?_⟩
        rw [shiftBoard_drop_eq] at hres
        rcases hres with hw | hr'
        · exact .inl (four_of_shiftBoard hk hw)
        · right
          have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFd'
          exact ih _ (by omega) _ _ _ rfl ((hfb.drop hlc).drop hld) hr'
      · right; left
        have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
        exact ⟨hsp, ih _ (by omega) _ _ _ rfl (hfb.drop hlc) hrsp⟩
      · right; right
        rcases hnoFull with rfl | hnf
        · have hfullF : ∀ x, x < w → F.testBit x = true := fun x hxw => by
            have := hfullS x (by omega); simpa using this
          have hem0' : emptiesIn h F (b.drop p.other c) w = 0 := by
            have heq : emptiesIn h (F >>> 0) (shiftBoard 0 (b.drop p.other c)) (w - 0) =
                emptiesIn h F (b.drop p.other c) w := by
              rw [Nat.sub_zero, Nat.shiftRight_zero]
              exact emptiesIn_congr fun _ _ _ => rfl
            rw [← heq]; exact hem0
          exact ⟨hfullF, hem0', hnu⟩
        · exact (hnf hfullS).elim

theorem shift_sound {k : Nat} {g : Goal}
    (hk : k ≤ g.w) (hF0 : g.footprint &&& allCols k = 0)
    (hnoFull : k = 0 ∨ ¬∀ x, x < g.w - k → (g.footprint >>> k).testBit x = true)
    (hexact : shiftThreatsExact g.h k g.threats = true)
    (hv : Valid (shiftGoal k g)) : Valid g := by
  intro p b hgm
  have hgm_s : GoalMatches (shiftGoal k g) p (shiftBoard k b) := by
    refine { fits := shiftBoard_fits hk hgm.fits, mine := ?_, opp := ?_, next := ?_, not_four := ?_ }
    · intro c r hr hi
      dsimp only [shiftGoal] at hr hi ⊢
      simp only [shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hi
      have ebit : k * (g.h + 1) + bit g.h c r = bit g.h (c + k) r := by
        unfold bit; rw [Nat.add_mul]; omega
      rw [ebit] at hi
      exact hgm.mine (c + k) r hr hi
    · intro c r hcw hFc hh
      dsimp only [shiftGoal] at hcw hFc hh ⊢
      rw [Nat.sub_eq] at hcw
      simp only [shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hFc ⊢
      rw [Nat.add_comm] at hFc
      have ebit : k * (g.h + 1) + bit g.h c r = bit g.h (c + k) r := by
        unfold bit; rw [Nat.add_mul]; omega
      rw [ebit]
      exact hgm.opp (c + k) r (by omega) hFc hh
    · intro c r hr hcw hFc
      dsimp only [shiftGoal] at hr hcw hFc ⊢
      rw [Nat.sub_eq] at hcw
      simp only [shr_eq, Nat.mul_eq, Nat.add_eq, Nat.testBit_shiftRight] at hFc ⊢
      rw [Nat.add_comm] at hFc
      have ebit : k * (g.h + 1) + bit g.h c r = bit g.h (c + k) r := by
        unfold bit; rw [Nat.add_mul]; omega
      rw [ebit]
      exact hgm.next (c + k) r hr (by omega) hFc
    · intro hs; exact hgm.not_four (four_of_shiftBoard hk hs)
  exact regionHolds_of_shift hk hF0 hnoFull hexact _ _ _ b rfl hgm.fits (hv p (shiftBoard k b) hgm_s)

end LeanC4PL
