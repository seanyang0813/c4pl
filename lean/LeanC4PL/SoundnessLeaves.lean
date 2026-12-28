import LeanC4PL.Typecheck

/-!
# LeanC4PL.SoundnessLeaves

Soundness proofs for all atomic leaves of `C4Lang`:
- `noDirectThreats_sound`, `threatsSafeLate_sound`
- `lowers` / `onTop` characterization lemmas
- `checkOnTopCore_sound` (`claimEven` across `0->0`, `0->1`, `1->tout`, `swap`, plus `tooLate` & `DuelExit.onTop`)
- `checkPairInF_sound` (`pair` & `DuelExit.pair`)
- `checkSwitchInF_sound` (`switch` & `DuelExit.switch`)
- `checkStaticThreat_sound` (`tooLate`, `safePairs`, `steady`)
-/

namespace LeanC4PL

open Connect4

/-! ## Bitmask & ThreatMask Soundness Lemmas -/

theorem testBit_linesAt {d x i : Nat} : (linesAt d x).testBit i = true ↔
    x.testBit i = true ∨ x.testBit (i + d) = true ∨ x.testBit (i + 2 * d) = true ∨ x.testBit (i + 3 * d) = true := by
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

theorem maskSub_iff {a b : Nat} : maskSub a b = true ↔ Sub a b := by
  unfold maskSub Sub
  rw [beq_iff]
  constructor
  · intro h i hi
    rw [← h, land_eq, Nat.testBit_and, Bool.and_eq_true] at hi
    exact hi.2
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [land_eq, Nat.testBit_and]
    cases ha : a.testBit i
    · simp
    · simp [h i ha]

theorem threatSubset_sound {h : Nat} {a b : ThreatMask} (hs : a.subset b = true) :
    ∀ d i, a.Has h d i → b.Has h d i := by
  unfold ThreatMask.subset at hs
  simp only [both_iff] at hs
  have hv := maskSub_iff.1 hs.1
  have hh := maskSub_iff.1 hs.2.1
  have hu := maskSub_iff.1 hs.2.2.1
  have hd := maskSub_iff.1 hs.2.2.2
  intro d i hA
  rcases hA with ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩
  · exact .inl ⟨rfl, hv i hi⟩
  · exact .inr (.inl ⟨rfl, hh i hi⟩)
  · exact .inr (.inr (.inl ⟨rfl, hu i hi⟩))
  · exact .inr (.inr (.inr ⟨rfl, hd i hi⟩))

theorem on_board_of_linesIn_rows {w h d i : Nat}
    (hli : (linesIn d (rows h h w)).testBit i = true) :
    ∀ k, k < 4 → ∃ c r, r < h ∧ c < w ∧ i + k * d = bit h c r := by
  have ⟨h0, h1, h2, h3⟩ := testBit_linesIn.1 hli
  intro k hk
  have hb : (rows h h w).testBit (i + k * d) = true := by
    match k, hk with
    | 0, _ => simpa using h0
    | 1, _ => simpa using h1
    | 2, _ => exact h2
    | 3, _ => exact h3
  obtain ⟨c, r, hr, e⟩ := exists_bit h (i + k * d)
  rw [e, testBit_rows (by omega) hr] at hb
  exact ⟨c, r, hb.2, hb.1, e⟩

theorem testBit_outside {w h F c r : Nat} (hr : r ≤ h) :
    (rows h h w ^^^ colCells h F w).testBit (bit h c r) = true ↔
      c < w ∧ r < h ∧ F.testBit c = false := by
  rw [Nat.testBit_xor]
  have hrw := testBit_rows (h := h) (k := h) (w := w) (c := c) (r := r) (by omega) hr
  have hcc := testBit_colCells (h := h) (F := F) (w := w) (c := c) (r := r) hr
  cases h1 : (rows h h w).testBit (bit h c r) <;> cases h2 : (colCells h F w).testBit (bit h c r)
  · simp only [Bool.false_xor, Bool.false_eq_true, false_iff]
    rintro ⟨hcw, hrh, _⟩; exact Bool.false_ne_true (h1 ▸ hrw.2 ⟨hcw, hrh⟩)
  · simp only [Bool.false_xor, true_iff]
    have ⟨hcw, _, hrh⟩ := hcc.1 h2
    exact absurd (hrw.2 ⟨hcw, hrh⟩) (by rw [h1]; decide)
  · simp only [Bool.true_xor, Bool.not_false, true_iff]
    have ⟨hcw, hrh⟩ := hrw.1 h1
    refine ⟨hcw, hrh, Bool.eq_false_iff.2 fun hFc => ?_⟩
    exact Bool.false_ne_true (h2 ▸ hcc.2 ⟨hcw, hFc, hrh⟩)
  · simp only [Bool.xor_self, Bool.false_eq_true, false_iff]
    have ⟨_, hFc, _⟩ := hcc.1 h2
    rintro ⟨_, _, hFf⟩; rw [hFc] at hFf; simp at hFf

/-- Master reduction from bitwise `theirs` over-approximation to `OppBlocked`. -/
theorem oppBlocked_of_theirs {w h F theirs : Nat} {G : ThreatMask} {b : Board} {p : Player}
    (hout : ∀ c r, c < w → r < h → F.testBit c = false → theirs.testBit (bit h c r) = true)
    (hin : ∀ c r, c < w → F.testBit c = true → b.Has p.other c r → theirs.testBit (bit h c r) = true)
    (hno : ∀ d i, G.Has h d i → (linesIn d (rows h h w)).testBit i = true →
      (linesIn d theirs).testBit i = true →
      (∀ k, k < 4 → ∀ c r, r ≤ h → i + k * d = bit h c r → c < w → F.testBit c = true → b.Has p.other c r) →
      b.Four w h p) :
    OppBlocked w h F G b p := by
  intro h4 d i hG hli
  apply Classical.byContradiction
  intro hcontra
  have hcells_in_F : ∀ k, k < 4 → ∀ c r, r ≤ h → i + k * d = bit h c r →
      c < w → F.testBit c = true → b.Has p.other c r := by
    intro k hk c r hr e hcw hFc
    apply Classical.byContradiction
    intro hnoHas
    exact hcontra ⟨k, hk, c, r, hr, e, hcw, hFc, hnoHas⟩
  have hall : ∀ k, k < 4 → theirs.testBit (i + k * d) = true := by
    intro k hk
    obtain ⟨c, r, hrh, hcw, e⟩ := on_board_of_linesIn_rows hli k hk
    rw [e]
    cases hFc : F.testBit c with
    | false => exact hout c r hcw hrh hFc
    | true => exact hin c r hcw hFc (hcells_in_F k hk c r (by omega) e hcw hFc)
  exact h4 (hno d i hG hli
    (testBit_linesIn.2 ⟨by simpa using hall 0 (by omega),
      by simpa using hall 1 (by omega), hall 2 (by omega), hall 3 (by omega)⟩)
    hcells_in_F)

theorem noDirectThreats_sound {w h F theirs : Nat} {G : ThreatMask} {b : Board} {p : Player}
    (hnd : noDirectThreats h theirs G = true)
    (hout : ∀ c r, c < w → r < h → F.testBit c = false → theirs.testBit (bit h c r) = true)
    (hin : ∀ c r, c < w → F.testBit c = true → b.Has p.other c r → theirs.testBit (bit h c r) = true) :
    OppBlocked w h F G b p := by
  unfold noDirectThreats at hnd
  simp only [both_iff, beq_iff] at hnd
  obtain ⟨hv, hh, hu, hd⟩ := hnd
  refine oppBlocked_of_theirs hout hin fun d i hG _ hlt _ => ?_
  exfalso
  have kill : ∀ {x y : Nat}, Nat.land x y = 0 → x.testBit i = true → y.testBit i = true → False := by
    intro x y h0 hx hy
    have : (Nat.land x y).testBit i = true := by rw [land_eq, Nat.testBit_and, hx, hy]; rfl
    rw [h0] at this; simp at this
  rcases hG with ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩
  · exact kill hv hlt hi
  · exact kill hh hlt hi
  · exact kill hu hlt hi
  · exact kill hd hlt hi

/-- Soundness of `late` inside region `F`: only uses `low` bits inside `F`, which are strictly below cells of line `(d, i)` in `F`. -/
theorem late_sound_region {w h F mine low d i : Nat} {b : Board} {p : Player}
    (hf : Fits w h b)
    (hroom : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r + 1 < h)
    (hm : ∀ c r, r ≤ h → mine.testBit (bit h c r) = true → b.Has p c r)
    (hab : ∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1))
    (hli : (linesIn d (rows h h w)).testBit i = true)
    (hFhas : ∀ k, k < 4 → ∀ c r, r ≤ h → i + k * d = bit h c r → c < w → F.testBit c = true → b.Has p.other c r)
    (hlate : late h mine low d i = true) :
    b.Four w h p := by
  refine board_of_four hf (fun c r hr hi => ?_) hlate
  simp only [lor_eq, shl_eq, land_eq, Nat.testBit_or, Bool.or_eq_true,
    Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
  rcases hi with hi | ⟨h1, hi⟩
  · exact hm c r hr hi
  · obtain ⟨c', s', hs', e⟩ := exists_bit h (bit h c r - 1)
    rw [e, Nat.testBit_and, Bool.and_eq_true] at hi
    obtain ⟨hlo, hu⟩ := hi
    obtain ⟨hcw', hFc', hroom'⟩ := hroom c' s' hs' hlo
    have hbit : bit h c r = bit h c' (s' + 1) := by rw [bit_up]; omega
    obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 hbit
    have hbelow : ∀ k, k < 4 → (under h (i + k * d)).testBit (bit h c s') = true → b.Has p c (s' + 1) := by
      intro k hk huk
      obtain ⟨c'', r'', hr'', hcw'', ek⟩ := on_board_of_linesIn_rows hli k hk
      rw [ek, testBit_under (by omega) hs'] at huk
      obtain ⟨rfl, hlt⟩ := huk
      have hhas := hFhas k hk c r'' (by omega) ek hcw' hFc'
      exact hab c s' r'' hlo hlt hhas
    simp only [underLine, lor_eq, Nat.add_eq, Nat.mul_eq, Nat.testBit_or, Bool.or_eq_true] at hu
    rcases hu with (hu | hu) | (hu | hu)
    · exact hbelow 0 (by omega) (by simpa using hu)
    · exact hbelow 1 (by omega) (by simpa using hu)
    · exact hbelow 2 (by omega) hu
    · exact hbelow 3 (by omega) hu

theorem threatsSafeLate_sound {w h F mine low theirs : Nat} {G : ThreatMask} {b : Board} {p : Player}
    (hf : Fits w h b)
    (hts : threatsSafeLate h mine low theirs G = true)
    (hroom : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r + 1 < h)
    (hm : ∀ c r, r ≤ h → mine.testBit (bit h c r) = true → b.Has p c r)
    (hab : ∀ c r r', low.testBit (bit h c r) = true → r < r' → b.Has p.other c r' → b.Has p c (r + 1))
    (hout : ∀ c r, c < w → r < h → F.testBit c = false → theirs.testBit (bit h c r) = true)
    (hin : ∀ c r, c < w → F.testBit c = true → b.Has p.other c r → theirs.testBit (bit h c r) = true) :
    OppBlocked w h F G b p := by
  unfold threatsSafeLate at hts
  simp only [both_iff, beq_iff] at hts
  obtain ⟨hv, hh, hu, hd⟩ := hts
  refine oppBlocked_of_theirs hout hin fun d i hG hli hlt hFhas => ?_
  rcases hG with ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩ | ⟨ed, hi⟩
  · subst ed; exfalso
    have : (Nat.land (linesIn 1 theirs) G.v).testBit i = true := by rw [land_eq, Nat.testBit_and, hlt, hi]; rfl
    rw [hv] at this; simp at this
  · subst ed
    have hbi : (Nat.land (linesIn (h + 1) theirs) G.h).testBit i = true := by rw [land_eq, Nat.testBit_and, hlt, hi]; rfl
    exact late_sound_region hf hroom hm hab hli hFhas (every_sound _ _ _ hh i hbi)
  · subst ed
    have hbi : (Nat.land (linesIn (h + 2) theirs) G.u).testBit i = true := by rw [land_eq, Nat.testBit_and, hlt, hi]; rfl
    exact late_sound_region hf hroom hm hab hli hFhas (every_sound _ _ _ hu i hbi)
  · rw [ed] at hli hlt hFhas
    have hbi : (Nat.land (linesIn h theirs) G.d).testBit i = true := by rw [land_eq, Nat.testBit_and, hlt, hi]; rfl
    exact late_sound_region hf hroom hm hab hli hFhas (every_sound _ _ _ hd i hbi)

/-! ## `lowers` and `onTop` Characterization -/

theorem lowers_start {go n x i : Nat} (hi : x.testBit i = true) : (lowers go n x).testBit i = true := by
  cases n with
  | zero => exact hi
  | succ n =>
    change (x ||| lowers go n ((x &&& go) <<< 2)).testBit i = true
    rw [Nat.testBit_or, hi, Bool.true_or]

theorem lowers_ind {h go : Nat} {P : Nat → Nat → Prop}
    (hgo : ∀ c r, r ≤ h → go.testBit (bit h c r) = true → r + 2 < h)
    (hstep : ∀ c r, r + 2 < h → P c r → P c (r + 2)) :
    ∀ n x, (∀ c r, r ≤ h → x.testBit (bit h c r) = true → P c r) →
      ∀ c r, r ≤ h → (lowers go n x).testBit (bit h c r) = true → P c r := by
  intro n
  induction n with
  | zero => intro x hx c r hr hi; exact hx c r hr hi
  | succ n ih =>
    intro x hx c r hr hi
    change (x ||| lowers go n ((x &&& go) <<< 2)).testBit (bit h c r) = true at hi
    rw [Nat.testBit_or, Bool.or_eq_true] at hi
    rcases hi with hi | hi
    · exact hx c r hr hi
    · refine ih _ (fun c' r' hr' h' => ?_) c r hr hi
      rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at h'
      obtain ⟨hge, htb⟩ := h'
      obtain ⟨c0, r0, hr0, e⟩ := exists_bit h (bit h c' r' - 2)
      rw [e, Nat.testBit_and, Bool.and_eq_true] at htb
      have hlt := hgo c0 r0 hr0 htb.2
      have hbit : bit h c' r' = bit h c0 (r0 + 2) := by rw [bit_up, bit_up]; omega
      obtain ⟨ec, er⟩ := (bit_inj hr' (by omega)).1 hbit
      rw [ec, er]
      exact hstep c0 r0 hlt (hx c0 r0 hr0 htb.1)

theorem lowers_goes_on {h go : Nat}
    (hgo : ∀ c r, r ≤ h → go.testBit (bit h c r) = true → r + 2 < h)
    {n x : Nat} (hn : ∀ c r, r ≤ h → x.testBit (bit h c r) = true → r + 2 * n + 2 ≥ h) :
    ∀ c r, r ≤ h → (lowers go n x).testBit (bit h c r) = true →
      go.testBit (bit h c r) = true → (lowers go n x).testBit (bit h c (r + 2)) = true := by
  have aux : ∀ n x, (∀ c r, r ≤ h → x.testBit (bit h c r) = true → h ≤ r + 2 * n + 2) →
      ∀ c r, r ≤ h → (lowers go n x).testBit (bit h c r) = true →
        go.testBit (bit h c r) = true → (lowers go n x).testBit (bit h c (r + 2)) = true := by
    intro n
    induction n with
    | zero =>
      intro x hx c r hr hi hgi
      have h1 := hx c r hr hi
      have h2 := hgo c r hr hgi
      omega
    | succ n ih =>
      intro x hx c r hr hi hgi
      change (x ||| lowers go n ((x &&& go) <<< 2)).testBit (bit h c r) = true at hi
      change (x ||| lowers go n ((x &&& go) <<< 2)).testBit (bit h c (r + 2)) = true
      rw [Nat.testBit_or, Bool.or_eq_true] at hi ⊢
      right
      rcases hi with hi | hi
      · apply lowers_start
        rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
        refine ⟨by rw [bit_up, bit_up]; omega, ?_⟩
        rw [bit_up, bit_up, show bit h c r + 1 + 1 - 2 = bit h c r by omega,
          Nat.testBit_and, hi, hgi]; rfl
      · refine ih _ (fun c' r' hr' h' => ?_) c r hr hi hgi
        rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at h'
        obtain ⟨hge, htb⟩ := h'
        obtain ⟨c0, r0, hr0, e⟩ := exists_bit h (bit h c' r' - 2)
        rw [e, Nat.testBit_and, Bool.and_eq_true] at htb
        have hlt := hgo c0 r0 hr0 htb.2
        have hbit : bit h c' r' = bit h c0 (r0 + 2) := by rw [bit_up, bit_up]; omega
        obtain ⟨ec, er⟩ := (bit_inj hr' (by omega)).1 hbit
        have := hx c0 r0 hr0 htb.1
        omega
  exact aux n x hn

/-- Structural properties of `low = onTop w h (winning h mine) start`. -/
structure OnTopSpec (w h F mine start low : Nat) (b : Board) : Prop where
  in_F : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r < h ∧ (b c).length ≤ r
  par : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → (r - (b c).length) % 2 = 0
  start_mem : ∀ c r, r ≤ h → start.testBit (bit h c r) = true → low.testBit (bit h c r) = true
  goes_on : ∀ c r, r + 2 < h → low.testBit (bit h c r) = true →
    (winning h mine).testBit (bit h c (r + 1)) = true ∨ low.testBit (bit h c (r + 2)) = true

theorem onTop_spec {w h F mine start : Nat} {b : Board}
    (hstart : ∀ c r, r ≤ h → start.testBit (bit h c r) = true →
      c < w ∧ F.testBit c = true ∧ r = (b c).length ∧ r < h) :
    OnTopSpec w h F mine start (onTop w h (winning h mine) start) b := by
  have hgo : ∀ c r, r ≤ h →
      (rows h (h - 2) w ^^^ (rows h (h - 2) w &&& (winning h mine >>> 1))).testBit (bit h c r) = true →
      r + 2 < h := by
    intro c r hr hi
    rw [testBit_diff, testBit_rows (by omega) hr] at hi
    omega
  refine { in_F := ?_, par := ?_, start_mem := fun _ _ _ => lowers_start, goes_on := ?_ }
  · refine lowers_ind (P := fun c r => c < w ∧ F.testBit c = true ∧ r < h ∧ (b c).length ≤ r) hgo
      (fun c r hlt ⟨h1, h2, _, h4⟩ => ⟨h1, h2, by omega, by omega⟩) _ _ fun c r hr hi => ?_
    obtain ⟨h1, h2, h3, h4⟩ := hstart c r hr hi
    exact ⟨h1, h2, h4, by omega⟩
  · refine lowers_ind (P := fun c r => (b c).length ≤ r ∧ (r - (b c).length) % 2 = 0) hgo
      (fun c r _ ⟨h1, h2⟩ => ⟨by omega, by omega⟩) _ _ (fun c r hr hi => ?_) |> fun H c r hr hi => (H c r hr hi).2
    obtain ⟨_, _, h3, _⟩ := hstart c r hr hi
    exact ⟨by omega, by omega⟩
  · intro c r hlt hlo
    have hcw : c < w := (lowers_ind (P := fun c _ => c < w) hgo (fun _ _ _ k => k) _ _
      (fun c' r' hr' hi' => (hstart c' r' hr' hi').1) c r (by omega) hlo)
    by_cases hw : (winning h mine).testBit (bit h c (r + 1)) = true
    · exact .inl hw
    · right
      have hgi : (rows h (h - 2) w ^^^ (rows h (h - 2) w &&& (winning h mine >>> 1))).testBit (bit h c r) = true := by
        rw [testBit_diff, testBit_rows (by omega) (by omega), Nat.testBit_shiftRight]
        refine ⟨⟨hcw, by omega⟩, ?_⟩
        rw [show 1 + bit h c r = bit h c (r + 1) by rw [bit_up]; omega]
        exact hw
      exact lowers_goes_on hgo (fun c' r' _ _ => by change r' + 2 * ((h - 1) / 2) + 2 ≥ h; omega) c r (by omega) hlo hgi

/-! ## Soundness of `checkOnTopCore` (all 4 tempo modes) -/

/-- Playing answer-on-top inside `F` with `tempo = linear false false` or `linear false true` (single odd col). -/
theorem onTop_running_sound {w h F mine0 opp0 low : Nat} {G : ThreatMask} {p : Player}
    {tout : Bool} {kappa : Polarity}
    (hspec_in : ∀ c r, r ≤ h → low.testBit (bit h c r) = true → c < w ∧ F.testBit c = true ∧ r < h)
    (hspec_goes : ∀ c r, r + 2 < h → low.testBit (bit h c r) = true →
      (winning h mine0).testBit (bit h c (r + 1)) = true ∨ low.testBit (bit h c (r + 2)) = true)
    (hspec_apart : ∀ c r, r + 1 ≤ h → low.testBit (bit h c r) = true → ¬low.testBit (bit h c (r + 1)) = true)
    (htop : tout = false → ∀ c r, r ≤ h → low.testBit (bit h c r) = true → r + 1 < h)
    (hsingle : tout = true → kappa = .nu ∧ ∀ c1 c2, c1 < w → c2 < w → F.testBit c1 = true → F.testBit c2 = true → c1 = c2)
    (hsafe : threatsSafeLate h mine0 (low &&& rows h (h - 1) w)
      ((rows h h w ^^^ colCells h F w) ||| ((opp0 &&& colCells h F w) ||| low)) G = true)
    (hwin_line : kappa = .mu → four h (mine0 ||| ((low &&& rows h (h - 1) w) <<< 1)) = true) :
    ∀ (n : Nat) (b : Board),
      emptiesIn h F b w = n →
      Fits w h b →
      (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b.Has p c r) →
      (∀ c r, c < w → F.testBit c = true → b.Has p.other c r →
        ((opp0 &&& colCells h F w) ||| low).testBit (bit h c r) = true) →
      (∀ c r, r ≤ h → (low &&& rows h (h - 1) w).testBit (bit h c r) = true →
        b.Has p c (r + 1) ∨ (b c).length ≤ r) →
      (∀ c, c < w → F.testBit c = true → (b c).length < h → low.testBit (bit h c (b c).length) = true) →
      RegionHolds w h p F G (.linear false tout) kappa b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b hn hfits hmine hopp habove hnext
    have hlowAns_room : ∀ c r, r ≤ h → (low &&& rows h (h - 1) w).testBit (bit h c r) = true →
        c < w ∧ F.testBit c = true ∧ r + 1 < h := by
      intro c r hr hi
      rw [Nat.testBit_and, Bool.and_eq_true, testBit_rows (by omega) hr] at hi
      obtain ⟨h1, h2, _⟩ := hspec_in c r hr hi.1
      exact ⟨h1, h2, by omega⟩
    have mk_blocked : ∀ (b' : Board), Fits w h b' →
        (∀ c r, r ≤ h → mine0.testBit (bit h c r) = true → b'.Has p c r) →
        (∀ c r, c < w → F.testBit c = true → b'.Has p.other c r →
          ((opp0 &&& colCells h F w) ||| low).testBit (bit h c r) = true) →
        (∀ c r r', (low &&& rows h (h - 1) w).testBit (bit h c r) = true → r < r' →
          b'.Has p.other c r' → b'.Has p c (r + 1)) →
        OppBlocked w h F G b' p := by
      intro b' hf' hm' ho' hab'
      exact threatsSafeLate_sound hf' hsafe hlowAns_room hm' hab'
        (fun c r hcw hrh hFf => by
          rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hcw, hrh, hFf⟩, Bool.true_or])
        (fun c r hcw hFc hh => by
          rw [Nat.testBit_or, ho' c r hcw hFc hh, Bool.or_true])
    have hab_b : ∀ c r r', (low &&& rows h (h - 1) w).testBit (bit h c r) = true → r < r' →
        b.Has p.other c r' → b.Has p c (r + 1) := by
      intro c r r' hi hlt hh
      have hrlt := has_lt hh
      have hrh := (hfits.has hh).2
      exact (habove c r (by omega) hi).resolve_right (by omega)
    refine RegionHolds.mk hfits (mk_blocked b hfits hmine hopp hab_b) ?_
      (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
    · intro hmu hns h4
      have htout_f : tout = false := by cases tout <;> simp [TempoKind.canSpill] at hns ⊢
      apply Classical.byContradiction
      intro hno
      have hfull : ∀ c, c < w → F.testBit c = true → h ≤ (b c).length :=
        fun c hcw hFc => Nat.le_of_not_lt fun hlt => hno ⟨c, hcw, hFc, hlt⟩
      refine h4 (board_of_four hfits (fun c r hr hi => ?_) (hwin_line hmu))
      rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hi
      rcases hi with hi | ⟨hge, hi⟩
      · exact hmine c r hr hi
      · obtain ⟨c', s, hs', e⟩ := exists_bit h (bit h c r - 1)
        rw [e] at hi
        obtain ⟨hcw', hFc', hroom'⟩ := hlowAns_room c' s hs' hi
        have : bit h c r = bit h c' (s + 1) := by rw [bit_up]; omega
        obtain ⟨rfl, rfl⟩ := (bit_inj hr (by omega)).1 this
        have := hfull c hcw' hFc'
        exact (habove c s hs' hi).resolve_right (by omega)
    · intro h4 c hFc hlc
      have hlow_c : low.testBit (bit h c (b c).length) = true := hnext c hlc.1 hFc hlc.2
      have hb1_opp : ∀ x r, x < w → F.testBit x = true → (b.drop p.other c).Has p.other x r →
          ((opp0 &&& colCells h F w) ||| low).testBit (bit h x r) = true := by
        intro x r hxw hFx hh
        rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
        · exact hopp x r hxw hFx hh
        · rw [Nat.testBit_or, hlow_c, Bool.or_true]
      have hb1_mine : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true → (b.drop p.other c).Has p x r :=
        fun x r hr hi => has_drop.2 (.inl (hmine x r hr hi))
      have hb1_ab : ∀ x r r', (low &&& rows h (h - 1) w).testBit (bit h x r) = true → r < r' →
          (b.drop p.other c).Has p.other x r' → (b.drop p.other c).Has p x (r + 1) := by
        intro x r r' hi hlt hh
        have hr' : r' ≤ (b x).length := by
          rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
          · exact Nat.le_of_lt (has_lt hh)
          · exact Nat.le_refl _
        have hhx := hfits.height x
        exact has_drop.2 (.inl ((habove x r (by omega) hi).resolve_right (by omega)))
      have hbl1 := mk_blocked (b.drop p.other c) (hfits.drop hlc) hb1_mine hb1_opp hb1_ab
      refine ⟨hbl1, ?_⟩
      by_cases hroom : (b c).length + 1 < h
      · -- Local answer on top in column `c`!
        left
        have hld : (b.drop p.other c).Legal w h c := ⟨hlc.1, by rw [length_drop_same]; exact hroom⟩
        refine ⟨c, hFc, hld, ?_⟩
        by_cases hwin : ((b.drop p.other c).drop p c).Four w h p
        · exact .inl hwin
        · right
          have hfits2 := (hfits.drop (p := p.other) hlc).drop (p := p) hld
          have hmine2 : ∀ x r, r ≤ h → mine0.testBit (bit h x r) = true →
              ((b.drop p.other c).drop p c).Has p x r :=
            fun x r hr hi => has_mine.2 (.inl (hmine x r hr hi))
          have e1 := emptiesIn_drop_mem (F := F) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := F) (p := p) hld hFc
          refine ih _ (by omega) _ rfl hfits2 hmine2 ?_ ?_ ?_
          · intro x r hxw hFx hh
            rcases has_theirs.1 hh with hh | ⟨rfl, rfl⟩
            · exact hopp x r hxw hFx hh
            · rw [Nat.testBit_or, hlow_c, Bool.or_true]
          · intro x r hr hi
            rcases habove x r hr hi with hh | hle
            · exact .inl (has_mine.2 (.inl hh))
            · by_cases ex : x = c
              · subst ex
                by_cases er : r = (b x).length
                · subst er
                  exact .inl (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
                · have hne1 : r ≠ (b x).length + 1 := by
                    rintro rfl
                    rw [Nat.testBit_and, Bool.and_eq_true] at hi
                    exact hspec_apart x (b x).length (by omega) hlow_c hi.1
                  right; rw [length_drop_same, length_drop_same]; omega
              · right; rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex]; exact hle
          · intro x hxw hFx hlt
            by_cases ex : x = c
            · subst ex
              rw [length_drop_same, length_drop_same] at hlt ⊢
              rcases hspec_goes x (b x).length hlt hlow_c with hw | hw
              · exfalso
                refine hwin (four_of_disc hfits2 hmine2 (by omega) hw ?_)
                exact has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)
              · exact hw
            · rw [length_drop_ne _ _ ex, length_drop_ne _ _ ex] at hlt ⊢
              exact hnext x hxw hFx hlt
      · -- Opponent filled the top row `h - 1` of column `c`! Must have `tout = true` and emit `SPILL`!
        cases tout with
        | false =>
          have := htop rfl c (b c).length (hfits.height c) hlow_c
          omega
        | true =>
          right
          obtain ⟨rfl, huniq⟩ := hsingle rfl
          refine ⟨rfl, RegionHolds.mk (hfits.drop hlc) hbl1 (fun h => by cases h)
            (fun h => by simp [TempoKind.canHandoff, TempoKind.afterSpill] at h) ?_⟩
          intro _ x hFx hlx
          have hxc : x = c := huniq x c hlx.1 hlc.1 hFx hFc
          subst hxc
          have := hlx.2
          rw [length_drop_same] at this
          omega

/-- Helper: `F &&& (F - 1) = 0` implies `F` has at most one bit set. -/
theorem unique_bit_of_pow2 {w F : Nat} (hpow : F &&& (F - 1) = 0) :
    ∀ c1 c2, c1 < w → c2 < w → F.testBit c1 = true → F.testBit c2 = true → c1 = c2 := by
  have no_lt : ∀ k m, k < m → F.testBit k = true → F.testBit m = true → False := by
    intro k m hlt hk hm
    have hmod_pos : 0 < F % 2 ^ m := by
      have htb : (F % 2 ^ m).testBit k = true := by
        rw [Nat.testBit_mod_two_pow, decide_eq_true hlt, Bool.true_and]; exact hk
      cases h0 : F % 2 ^ m with
      | zero => rw [h0] at htb; simp at htb
      | succ _ => omega
    have hdiv_eq : (F - 1) / 2 ^ m = F / 2 ^ m := by
      have hdm := Nat.div_add_mod F (2 ^ m)
      have hltm : F % 2 ^ m < 2 ^ m := Nat.mod_lt F (Nat.two_pow_pos m)
      have hltm' : F % 2 ^ m - 1 < 2 ^ m := by omega
      have hsub : F - 1 = 2 ^ m * (F / 2 ^ m) + (F % 2 ^ m - 1) := by omega
      rw [hsub, Nat.mul_add_div (Nat.two_pow_pos m), Nat.div_eq_of_lt hltm', Nat.add_zero]
    have hm1 : (F - 1).testBit m = true := by
      rw [Nat.testBit_eq_decide_div_mod_eq, hdiv_eq, ← Nat.testBit_eq_decide_div_mod_eq]
      exact hm
    have hboth : (F &&& (F - 1)).testBit m = true := by
      rw [Nat.testBit_and, hm, hm1]; rfl
    rw [hpow] at hboth; simp at hboth
  intro c1 c2 _ _ h1 h2
  rcases Nat.lt_trichotomy c1 c2 with hlt | rfl | hgt
  · exact absurd h2 (fun h2' => no_lt c1 c2 hlt h1 h2')
  · rfl
  · exact absurd h1 (fun h1' => no_lt c2 c1 hgt h2 h1')

theorem testBit_odds {n r : Nat} (hr : r < n) : (odds n).testBit r = true ↔ (n - 1 - r) % 2 = 0 := by
  induction n generalizing r with
  | zero => omega
  | succ n ih =>
    have e : odds (n + 1) = (2 ^ (n + 1) - 1) ^^^ odds n := rfl
    rw [e, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, decide_eq_true (by omega)]
    by_cases hlt : r < n
    · rw [Bool.true_xor, Bool.not_eq_true', ← Bool.not_eq_true, ih hlt]
      omega
    · have er : r = n := by omega
      subst er
      have h0 : (odds r).testBit r = false := by
        have hlt_odds : ∀ k, odds k < 2 ^ k := by
          intro k; induction k with
          | zero => show 0 < 2 ^ 0; omega
          | succ k ihk =>
            have ek : odds (k + 1) = (2 ^ (k + 1) - 1) ^^^ odds k := rfl
            rw [ek]
            exact Nat.xor_lt_two_pow (by omega) (Nat.lt_trans ihk (Nat.pow_lt_pow_right (by omega) (by omega)))
        exact Nat.testBit_lt_two_pow (hlt_odds r)
      rw [h0]; simp

/-- Soundness of single-column `swap` (`checkOnTopCore` with `tempo = .swap`). -/
theorem swap_col_sound {w h c mine0 opp0 next0 : Nat} {G : ThreatMask} {p : Player} {kappa : Polarity}
    {s : Board} (hcw : c < w)
    (hgm : GoalMatches { w, h, mine0, opp0, next0, footprint := 2 ^ c, threats := G, tempo := .swap, kappa } p s)
    (hland : landing h next0 c ≠ 0)
    (hodd_land : landing h next0 c &&& firstsCol h next0 c ≠ 0)
    (hv : linesIn 1 ((rows h h w ^^^ colCells h (2 ^ c) w) ||| ((opp0 &&& colCells h (2 ^ c) w) ||| firstsCol h next0 c)) &&& G.v = 0)
    (hh : linesIn (h + 1) ((rows h h w ^^^ colCells h (2 ^ c) w) ||| ((opp0 &&& colCells h (2 ^ c) w) ||| (firstsCol h next0 c ||| secondsCol h next0 c))) &&& G.h = 0)
    (hu : linesIn (h + 2) ((rows h h w ^^^ colCells h (2 ^ c) w) ||| ((opp0 &&& colCells h (2 ^ c) w) ||| (firstsCol h next0 c ||| secondsCol h next0 c))) &&& G.u = 0)
    (hd : linesIn h ((rows h h w ^^^ colCells h (2 ^ c) w) ||| ((opp0 &&& colCells h (2 ^ c) w) ||| (firstsCol h next0 c ||| secondsCol h next0 c))) &&& G.d = 0)
    (hwin_all : kappa = .mu → every (fun k => four h (mine0 ||| ((secondsCol h next0 c &&& under h k) |||
      (firstsCol h next0 c ^^^ (firstsCol h next0 c &&& under h k))))) h (firstsCol h next0 c) = true) :
    RegionHolds w h p (2 ^ c) G .swap kappa s := by
  have hFc : (2 ^ c).testBit c = true := by rw [Nat.testBit_two_pow]; simp
  have hF_iff : ∀ x, (2 ^ c).testBit x = true ↔ x = c := fun x => by
    rw [Nat.testBit_two_pow, decide_eq_true_eq, eq_comm]
  have hsl_lt : (s c).length < h := by
    obtain ⟨i, hi⟩ := ne_zero_iff.1 hland
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [landing, land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_column (by omega) hr] at hi
    obtain ⟨hnx, ex, hrh⟩ := hi
    rw [ex] at hnx
    have := (hgm.next c r hr hcw hFc).1 hnx
    omega
  have hland_bit : landing h next0 c = 2 ^ bit h c (s c).length := by
    apply Nat.eq_of_testBit_eq; intro i
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [landing, land_eq, Nat.testBit_and, Nat.testBit_two_pow]
    cases e : decide (bit h c (s c).length = bit h x r) with
    | true =>
      rw [decide_eq_true_eq] at e
      obtain ⟨rfl, rfl⟩ := (bit_inj (by omega) hr).1 e
      rw [(hgm.next c _ hr hcw hFc).2 rfl, (testBit_column (by omega) hr).2 ⟨rfl, hsl_lt⟩]; rfl
    | false =>
      rw [decide_eq_false_iff_not] at e
      rw [Bool.and_eq_false_iff]
      by_cases exc : x = c
      · subst exc
        left; rw [Bool.eq_false_iff]; intro hnx
        have er := (hgm.next x r hr hcw hFc).1 hnx
        exact e (by subst er; rfl)
      · right; rw [Bool.eq_false_iff]; intro hcol
        exact exc ((testBit_column (by omega) hr).1 hcol).1
  have hlog : Nat.log2 (landing h next0 c) = bit h c (s c).length := by
    rw [hland_bit, Nat.log2_two_pow]
  have hfi_iff : ∀ x r, r ≤ h → ((firstsCol h next0 c).testBit (bit h x r) = true ↔
      x = c ∧ (s c).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 0) := by
    intro x r hr
    simp only [firstsCol, hlog, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
    rw [Nat.testBit_and, Bool.and_eq_true, testBit_diff,
      testBit_column (by omega) hr, testBit_under (by omega) hr]
    constructor
    · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
      rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at ho
      have hmod : bit h x r - x * (h + 1) = r := by unfold bit; omega
      rw [hmod, testBit_odds hrh] at ho
      exact ⟨rfl, by omega, hrh, ho.2⟩
    · rintro ⟨rfl, hge, hrh, ho⟩
      refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, ?_⟩
      rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨by unfold bit; omega, ?_⟩
      have hmod : bit h x r - x * (h + 1) = r := by unfold bit; omega
      rw [hmod, testBit_odds hrh]; exact ho
  have hsi_iff : ∀ x r, r ≤ h → ((secondsCol h next0 c).testBit (bit h x r) = true ↔
      x = c ∧ (s c).length ≤ r ∧ r < h ∧ (h - 1 - r) % 2 = 1) := by
    intro x r hr
    simp only [secondsCol, hlog, land_eq, xor_eq, shl_eq, Nat.mul_eq, Nat.add_eq]
    rw [testBit_diff, testBit_diff, testBit_column (by omega) hr, testBit_under (by omega) hr]
    constructor
    · rintro ⟨⟨⟨rfl, hrh⟩, hge⟩, ho⟩
      refine ⟨rfl, by omega, hrh, ?_⟩
      apply Classical.byContradiction; intro hne
      apply ho; rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨by unfold bit; omega, ?_⟩
      have hmod : bit h x r - x * (h + 1) = r := by unfold bit; omega
      rw [hmod, testBit_odds hrh]; omega
    · rintro ⟨rfl, hge, hrh, ho⟩
      refine ⟨⟨⟨rfl, hrh⟩, fun k => by omega⟩, fun h0 => ?_⟩
      rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at h0
      have hmod : bit h x r - x * (h + 1) = r := by unfold bit; omega
      rw [hmod, testBit_odds hrh] at h0; omega
  have hs_odd : (h - 1 - (s c).length) % 2 = 0 := by
    obtain ⟨i, hi⟩ := ne_zero_iff.1 hodd_land
    obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
    rw [Nat.testBit_and, Bool.and_eq_true, hland_bit, Nat.testBit_two_pow, decide_eq_true_eq,
      hfi_iff x r hr] at hi
    obtain ⟨rfl, rfl⟩ := (bit_inj (by omega) hr).1 hi.1
    exact hi.2.2.2.2
  -- Helper: safety for ANY board `b` where in col `c` opponent discs above `(s c).length` have no two adjacent discs!
  have mk_blocked : ∀ (b : Board), Fits w h b →
      (∀ r, r < (s c).length → b.Has p.other c r → opp0.testBit (bit h c r) = true) →
      (∀ r, (s c).length ≤ r → r + 1 < h → b.Has p.other c r → ¬b.Has p.other c (r + 1)) →
      OppBlocked w h (2 ^ c) G b p := by
    intro b hfb hold hapart
    refine oppBlocked_of_theirs
      (theirs := (rows h h w ^^^ colCells h (2 ^ c) w) ||| ((opp0 &&& colCells h (2 ^ c) w) ||| (firstsCol h next0 c ||| secondsCol h next0 c)))
      (fun x r hxw hrh hFx => by
        rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hxw, hrh, hFx⟩, Bool.true_or])
      (fun x r hxw hFx hhas => by
        have rfl_x : x = c := (hF_iff x).1 hFx
        subst rfl_x
        have hrh := (hfb.has hhas).2
        rw [Nat.testBit_or, Bool.or_eq_true]; right
        rw [Nat.testBit_or, Bool.or_eq_true]
        by_cases hlt : r < (s x).length
        · left; rw [Nat.testBit_and, hold r hlt hhas, (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; rfl
        · right; rw [Nat.testBit_or, Bool.or_eq_true]
          by_cases ho : (h - 1 - r) % 2 = 0
          · left; exact (hfi_iff x r (by omega)).2 ⟨rfl, by omega, hrh, ho⟩
          · right; exact (hsi_iff x r (by omega)).2 ⟨rfl, by omega, hrh, by omega⟩)
      fun d i hG hli hlt hFhas => ?_
    exfalso
    have kill : ∀ {x y : Nat}, x &&& y = 0 → x.testBit i = true → y.testBit i = true → False := by
      intro x y h0 hx hy
      have : (x &&& y).testBit i = true := by rw [Nat.testBit_and, hx, hy]; rfl
      rw [h0] at this; simp at this
    rcases hG with ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩
    · -- Vertical line: show all 4 bits lie in `theirsNorm` (impossible by `hv`!)
      have hall_norm : ∀ k, k < 4 → ((rows h h w ^^^ colCells h (2 ^ c) w) |||
          ((opp0 &&& colCells h (2 ^ c) w) ||| firstsCol h next0 c)).testBit (i + k * 1) = true := by
        intro k hk
        obtain ⟨x, r, hrh, hxw, ek⟩ := on_board_of_linesIn_rows hli k hk
        rw [ek]
        by_cases hFx : (2 ^ c).testBit x = true
        · have rfl_x : x = c := (hF_iff x).1 hFx; subst rfl_x
          have hhas_k : b.Has p.other x r := hFhas k hk x r (by omega) ek hxw hFx
          rw [Nat.testBit_or, Bool.or_eq_true]; right
          rw [Nat.testBit_or, Bool.or_eq_true]
          by_cases hlt : r < (s x).length
          · left; rw [Nat.testBit_and, hold r hlt hhas_k, (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; rfl
          · -- If `r ≥ (s x).length`, check neighbor in the vertical 4-in-a-row: two adjacent cells in `≥ (s x).length` contradict `hapart`!
            -- Even if `k = 3` and `r = (s x).length`, `(s x).length` IS in `firstsCol` because `hs_odd`!
            by_cases er : r = (s x).length
            · right; exact (hfi_iff x r (by omega)).2 ⟨rfl, by omega, hrh, by rw [er]; exact hs_odd⟩
            · -- Then `r > (s x).length`. Look at `k`: if `k > 0`, `k - 1` is at `(x, r - 1)` with `r - 1 ≥ (s x).length`!
              -- If `k = 0`, `k + 1` is at `(x, r + 1)` with `r + 1 < h`! Both contradict `hapart`!
              exfalso
              by_cases hk0 : k = 0
              · subst hk0
                obtain ⟨x1, r1, hr1, hx1w, ek1⟩ := on_board_of_linesIn_rows hli 1 (by omega)
                have hbit1 : bit h x1 r1 = bit h x (r + 1) := by rw [bit_up]; omega
                obtain ⟨ex1, er1⟩ := (bit_inj (by omega) (by omega)).1 hbit1
                rw [ex1, er1] at ek1; rw [er1] at hr1
                have hhas1 := hFhas 1 (by omega) x (r + 1) (by omega) ek1 hxw hFx
                exact hapart r (by omega) hr1 hhas_k hhas1
              · obtain ⟨x0, r0, hr0, hx0w, ek0⟩ := on_board_of_linesIn_rows hli (k - 1) (by omega)
                have hbit0 : bit h x r = bit h x0 (r0 + 1) := by rw [bit_up]; omega
                obtain ⟨ex0, hr_eq⟩ := (bit_inj (by omega) (by omega)).1 hbit0
                rw [← ex0] at ek0
                have hhas0 := hFhas (k - 1) (by omega) x r0 (by omega) ek0 hxw hFx
                exact hapart r0 (by omega) (by omega) hhas0 (by rwa [hr_eq] at hhas_k)
        · have hFf := Bool.eq_false_iff.2 hFx
          rw [Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hxw, hrh, hFf⟩, Bool.true_or]
      have hln : (linesIn 1 ((rows h h w ^^^ colCells h (2 ^ c) w) |||
          ((opp0 &&& colCells h (2 ^ c) w) ||| firstsCol h next0 c))).testBit i = true :=
        testBit_linesIn.2 ⟨by simpa using hall_norm 0 (by omega), by simpa using hall_norm 1 (by omega),
          by simpa using hall_norm 2 (by omega), by simpa using hall_norm 3 (by omega)⟩
      exact kill hv hln hi
    · exact kill hh hlt hi
    · exact kill hu hlt hi
    · exact kill hd hlt hi
  -- Post-switch helper: after `p` took row `y` (`(h - 1 - y) % 2 = 0`), column `c` has EVEN empties!
  have after_switch : ∀ (y : Nat), (s c).length ≤ y → y < h → (h - 1 - y) % 2 = 0 →
      ∀ (n : Nat) (b : Board), emptiesIn h (2 ^ c) b w = n →
      Fits w h b →
      (∀ x r, r ≤ h → mine0.testBit (bit h x r) = true → b.Has p x r) →
      (∀ r, r < (s c).length → b.Has p.other c r → opp0.testBit (bit h c r) = true) →
      (y < (b c).length ∧ (h - (b c).length) % 2 = 0) →
      (∀ r, (s c).length ≤ r → r < y → ((h - 1 - r) % 2 = 0 → b.Has p.other c r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c r)) →
      (∀ r, y ≤ r → r < (b c).length → ((h - 1 - r) % 2 = 0 → b.Has p c r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p.other c r)) →
      RegionHolds w h p (2 ^ c) G (.linear false false) kappa b := by
    intro y hy1 hy2 hyo n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hn hfb hmb hold ⟨hylt, heven⟩ hbel habv
      have hapart_b : ∀ r, (s c).length ≤ r → r + 1 < h → b.Has p.other c r → ¬b.Has p.other c (r + 1) := by
        intro r hr1 hr2 h1 h2
        have hl1 := has_lt h1; have hl2 := has_lt h2
        by_cases hlt : r + 1 < y
        · by_cases ho : (h - 1 - r) % 2 = 0
          · exact not_has_both ((hbel (r + 1) (by omega) hlt).2 (by omega)) h2
          · exact not_has_both ((hbel r hr1 (by omega)).2 (by omega)) h1
        · by_cases hle : y ≤ r
          · by_cases ho : (h - 1 - r) % 2 = 0
            · exact not_has_both ((habv r hle hl1).1 ho) h1
            · exact not_has_both ((habv (r + 1) (by omega) hl2).1 (by omega)) h2
          · have er : r + 1 = y := by omega
            have := (habv y (Nat.le_refl y) (by omega)).1 hyo
            rw [← er] at this
            exact not_has_both this h2
      refine RegionHolds.mk hfb (mk_blocked b hfb hold hapart_b) ?_
        (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
      · intro hmu _ h4
        apply Classical.byContradiction; intro hno
        have hfull : (b c).length = h := by
          have := hfb.height c
          have : ¬(b c).length < h := fun hlt => hno ⟨c, hcw, hFc, hlt⟩
          omega
        have hfy : (firstsCol h next0 c).testBit (bit h c y) = true :=
          (hfi_iff c y (by omega)).2 ⟨rfl, hy1, hy2, hyo⟩
        have hfour := every_sound _ _ _ (hwin_all hmu) (bit h c y) hfy
        refine h4 (board_of_four hfb (fun x r hr hi => ?_) hfour)
        rw [Nat.testBit_or, Bool.or_eq_true] at hi
        rcases hi with hi | hi
        · exact hmb x r hr hi
        · rw [Nat.testBit_or, Bool.or_eq_true] at hi
          rcases hi with hi | hi
          · rw [Nat.testBit_and, Bool.and_eq_true, hsi_iff x r hr, testBit_under (by omega) hr] at hi
            obtain ⟨⟨rfl, h1, h2, h3⟩, _, hlt⟩ := hi
            exact (hbel x |> fun _ => (hbel r h1 hlt).2 h3)
          · rw [testBit_diff, hfi_iff x r hr, testBit_under (by omega) hr] at hi
            obtain ⟨⟨rfl, h1, h2, h3⟩, hge⟩ := hi
            have hyle : y ≤ r := by
              apply Classical.byContradiction; intro k; exact hge ⟨rfl, by omega⟩
            exact (habv r hyle (by omega)).1 h3
      · intro h4 x hFx hlx
        have rfl_x : x = c := (hF_iff x).1 hFx; subst rfl_x
        have hroom : (b x).length + 1 < h := by have := hlx.2; omega
        have hold1 : ∀ r, r < (s x).length → (b.drop p.other x).Has p.other x r → opp0.testBit (bit h x r) = true := by
          intro r hlt hh
          rcases has_drop.1 hh with hh | ⟨_, _, er⟩
          · exact hold r hlt hh
          · omega
        have hapart1 : ∀ r, (s x).length ≤ r → r + 1 < h →
            (b.drop p.other x).Has p.other x r → ¬(b.drop p.other x).Has p.other x (r + 1) := by
          intro r hr1 hr2 h1 h2
          rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
            · exact hapart_b r hr1 hr2 h1 h2
            · -- `r + 1 = (b x).length`, so `r = (b x).length - 1` has `(h - 1 - r) % 2 = 0`, which is `p`'s cell!
              have hge_y : y ≤ r := by omega
              exact not_has_both ((habv r hge_y (by omega)).1 (by omega)) h1
          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
            · have := has_lt h2; omega
            · omega
        refine ⟨mk_blocked (b.drop p.other x) (hfb.drop hlx) hold1 hapart1, .inl ?_⟩
        have hld : (b.drop p.other x).Legal w h x := ⟨hlx.1, by rw [length_drop_same]; exact hroom⟩
        refine ⟨x, hFx, hld, ?_⟩
        by_cases hwin : ((b.drop p.other x).drop p x).Four w h p
        · exact .inl hwin
        · right
          have e1 := emptiesIn_drop_mem (F := 2 ^ x) (p := p.other) hlx hFx
          have e2 := emptiesIn_drop_mem (F := 2 ^ x) (p := p) hld hFx
          refine ih _ (by omega) _ rfl ((hfb.drop hlx).drop hld)
            (fun x' r hr hi => has_mine.2 (.inl (hmb x' r hr hi)))
            (fun r hlt hh => by
              rcases has_theirs.1 hh with hh | ⟨_, er⟩
              · exact hold r hlt hh
              · omega)
            ⟨by rw [length_drop_same, length_drop_same]; omega,
             by rw [length_drop_same, length_drop_same]; omega⟩
            (fun r h1 h2 => ⟨fun ho => has_theirs.2 (.inl ((hbel r h1 h2).1 ho)),
                             fun ho => has_mine.2 (.inl ((hbel r h1 h2).2 ho))⟩)
            (fun r h1 h2 => by
              rw [length_drop_same, length_drop_same] at h2
              by_cases hlt : r < (b x).length
              · exact ⟨fun ho => has_mine.2 (.inl ((habv r h1 hlt).1 ho)),
                       fun ho => has_theirs.2 (.inl ((habv r h1 hlt).2 ho))⟩
              · by_cases er : r = (b x).length
                · subst er
                  exact ⟨fun ho => by omega, fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩)⟩
                · have er1 : r = (b x).length + 1 := by omega
                  subst er1
                  exact ⟨fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩),
                         fun ho => by omega⟩)
  -- Pre-switch phase: `b` in column `c` matches `Normal` up to `(b c).length`, with odd empties left!
  have before_switch : ∀ (n : Nat) (b : Board), emptiesIn h (2 ^ c) b w = n →
      Fits w h b →
      (∀ x r, r ≤ h → mine0.testBit (bit h x r) = true → b.Has p x r) →
      (∀ r, r < (s c).length → b.Has p.other c r → opp0.testBit (bit h c r) = true) →
      ((s c).length ≤ (b c).length ∧ (b c).length < h ∧ (h - 1 - (b c).length) % 2 = 0) →
      (∀ r, (s c).length ≤ r → r < (b c).length →
        ((h - 1 - r) % 2 = 0 → b.Has p.other c r) ∧ ((h - 1 - r) % 2 = 1 → b.Has p c r)) →
      RegionHolds w h p (2 ^ c) G .swap kappa b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hn hfb hmb hold ⟨hle, hlt, ho⟩ hnorm
      have hapart_b : ∀ r, (s c).length ≤ r → r + 1 < h → b.Has p.other c r → ¬b.Has p.other c (r + 1) := by
        intro r hr1 hr2 h1 h2
        have hl1 := has_lt h1; have hl2 := has_lt h2
        by_cases heo : (h - 1 - r) % 2 = 0
        · exact not_has_both ((hnorm (r + 1) (by omega) hl2).2 (by omega)) h2
        · exact not_has_both ((hnorm r hr1 hl1).2 (by omega)) h1
      refine RegionHolds.mk hfb (mk_blocked b hfb hold hapart_b)
        (fun _ hns => by simp [TempoKind.canSpill] at hns) ?_ ?_
      · -- Incoming `HANDOFF`: `p` drops in column `c` at `y = (b c).length` and enters `after_switch`!
        intro _ _
        have hlc : b.Legal w h c := ⟨hcw, hlt⟩
        refine ⟨c, hFc, hlc, ?_⟩
        by_cases hwin : (b.drop p c).Four w h p
        · exact .inl hwin
        · right
          refine after_switch (b c).length hle hlt ho _ (b.drop p c) rfl (hfb.drop hlc)
            (fun x r hr hi => has_drop.2 (.inl (hmb x r hr hi)))
            (fun r hr hh => hold r hr ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1))
            ⟨by rw [length_drop_same]; omega, by rw [length_drop_same]; omega⟩
            (fun r h1 h2 => ⟨fun k => has_drop.2 (.inl ((hnorm r h1 h2).1 k)),
                             fun k => has_drop.2 (.inl ((hnorm r h1 h2).2 k))⟩)
            (fun r h1 h2 => by
              rw [length_drop_same] at h2
              have er : r = (b c).length := by omega
              subst er
              exact ⟨fun _ => has_drop.2 (.inr ⟨rfl, rfl, rfl⟩), fun k => by omega⟩)
      · intro h4 x hFx hlx
        have rfl_x : x = c := (hF_iff x).1 hFx; subst rfl_x
        have hold1 : ∀ r, r < (s x).length → (b.drop p.other x).Has p.other x r → opp0.testBit (bit h x r) = true := by
          intro r hr hh
          rcases has_drop.1 hh with hh | ⟨_, _, er⟩
          · exact hold r hr hh
          · omega
        have hapart1 : ∀ r, (s x).length ≤ r → r + 1 < h →
            (b.drop p.other x).Has p.other x r → ¬(b.drop p.other x).Has p.other x (r + 1) := by
          intro r hr1 hr2 h1 h2
          rcases has_drop.1 h1 with h1 | ⟨_, _, er1⟩
          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
            · exact hapart_b r hr1 hr2 h1 h2
            · exact not_has_both ((hnorm r hr1 (by omega)).2 (by omega)) h1
          · rcases has_drop.1 h2 with h2 | ⟨_, _, er2⟩
            · have := has_lt h2; omega
            · omega
        have hbl1 := mk_blocked (b.drop p.other x) (hfb.drop hlx) hold1 hapart1
        refine ⟨hbl1, ?_⟩
        by_cases hroom : (b x).length + 1 < h
        · left
          have hld : (b.drop p.other x).Legal w h x := ⟨hlx.1, by rw [length_drop_same]; exact hroom⟩
          refine ⟨x, hFx, hld, ?_⟩
          by_cases hwin : ((b.drop p.other x).drop p x).Four w h p
          · exact .inl hwin
          · right
            have e1 := emptiesIn_drop_mem (F := 2 ^ x) (p := p.other) hlx hFx
            have e2 := emptiesIn_drop_mem (F := 2 ^ x) (p := p) hld hFx
            refine ih _ (by omega) _ rfl ((hfb.drop hlx).drop hld)
              (fun x' r hr hi => has_mine.2 (.inl (hmb x' r hr hi)))
              (fun r hr hh => by
                rcases has_theirs.1 hh with hh | ⟨_, er⟩
                · exact hold r hr hh
                · omega)
              ⟨by rw [length_drop_same, length_drop_same]; omega,
               by rw [length_drop_same, length_drop_same]; omega,
               by rw [length_drop_same, length_drop_same]; omega⟩
              (fun r h1 h2 => by
                rw [length_drop_same, length_drop_same] at h2
                by_cases hlt' : r < (b x).length
                · exact ⟨fun k => has_theirs.2 (.inl ((hnorm r h1 hlt').1 k)),
                         fun k => has_mine.2 (.inl ((hnorm r h1 hlt').2 k))⟩
                · by_cases er : r = (b x).length
                  · subst er; exact ⟨fun _ => has_theirs.2 (.inr ⟨rfl, rfl⟩), fun k => by omega⟩
                  · have er1 : r = (b x).length + 1 := by omega
                    subst er1; exact ⟨fun k => by omega, fun _ => has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩)⟩)
        · -- Opponent filled the top cell `h - 1` of column `x`: emit `SPILL` into full `0 -> 0, .nu`!
          right
          refine ⟨rfl, RegionHolds.mk (hfb.drop hlx) hbl1
            (fun h => by simp [TempoKind.spillKappa] at h)
            (fun h => by simp [TempoKind.canHandoff, TempoKind.afterSpill] at h) ?_⟩
          intro _ y hFy hly
          have rfl_y : y = x := (hF_iff y).1 hFy; subst rfl_y
          have := hly.2; rw [length_drop_same] at this; omega
  exact before_switch _ s rfl hgm.fits hgm.mine (fun r _ hh => hgm.opp c r hcw hFc hh)
    ⟨Nat.le_refl _, hsl_lt, hs_odd⟩ (fun _ h1 h2 => by omega)

/-- Complete soundness of `checkOnTopCore` across all `TempoKind`s. -/
theorem checkOnTopCore_sound {w h mine0 opp0 next0 F : Nat} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity}
    (hc : checkOnTopCore w h mine0 opp0 next0 F G tempo kappa = true) :
    Valid { w, h, mine0, opp0, next0, footprint := F, threats := G, tempo, kappa } := by
  intro p b hgm
  have hstart : ∀ c r, r ≤ h → (next0 &&& colCells h F w).testBit (bit h c r) = true →
      c < w ∧ F.testBit c = true ∧ r = (b c).length ∧ r < h := by
    intro c r hr hi
    rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
    obtain ⟨hnx, hcw, hFc, hrh⟩ := hi
    exact ⟨hcw, hFc, (hgm.next c r hr hcw hFc).1 hnx, hrh⟩
  have hspec := onTop_spec (w := w) (h := h) (F := F) (mine := mine0) (start := next0 &&& colCells h F w) (b := b) hstart
  have hapart : ∀ c r, r + 1 ≤ h → (onTop w h (winning h mine0) (next0 &&& colCells h F w)).testBit (bit h c r) = true →
      ¬(onTop w h (winning h mine0) (next0 &&& colCells h F w)).testBit (bit h c (r + 1)) = true := by
    intro c r hr h1 h2
    have hle1 := (hspec.in_F c r (by omega) h1).2.2.2
    have hle2 := (hspec.in_F c (r + 1) hr h2).2.2.2
    have hp1 := hspec.par c r (by omega) h1
    have hp2 := hspec.par c (r + 1) hr h2
    omega
  cases tempo with
  | linear tin tout =>
    cases tin with
    | false =>
      cases tout with
      | false =>
        unfold checkOnTopCore at hc
        simp only [both_iff, beq_iff, pick_iff, lor_eq, land_eq, xor_eq, shl_eq, Nat.sub_eq] at hc
        obtain ⟨htop_eq, hts, hwin⟩ := hc
        refine onTop_running_sound
          (fun c r hr hi => let ⟨h1, h2, h3, _⟩ := hspec.in_F c r hr hi; ⟨h1, h2, h3⟩)
          hspec.goes_on hapart
          (fun _ c r hr hi => by
            have : (rows h (h - 1) w).testBit (bit h c r) = true := by
              rw [← htop_eq, Nat.testBit_or, hi, Bool.true_or]
            have := (testBit_rows (by omega) hr).1 this
            omega)
          (fun h => by simp at h)
          hts
          (fun hmu => by
            subst hmu
            simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false] at hwin
            exact hwin)
          _ b rfl hgm.fits hgm.mine
          (fun c r hcw hFc hh => by
            have hrh := (hgm.fits.has hh).2
            rw [Nat.testBit_or, Nat.testBit_and, hgm.opp c r hcw hFc hh,
              (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl)
          (fun c r hr hi => by
            rw [Nat.testBit_and, Bool.and_eq_true] at hi
            exact .inr (hspec.in_F c r hr hi.1).2.2.2)
          (fun c hcw hFc hlt => hspec.start_mem c (b c).length (Nat.le_of_lt hlt) <| by
            rw [Nat.testBit_and, (hgm.next c _ (Nat.le_of_lt hlt) hcw hFc).2 rfl,
              (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hcw, hFc, hlt⟩]; rfl)
      | true =>
        unfold checkOnTopCore at hc
        simp only [both_iff, beq_iff, some?_iff, lor_eq, land_eq, xor_eq, Nat.sub_eq] at hc
        obtain ⟨hnu, hpow, _, hts⟩ := hc
        have hnu' : kappa = .nu := by cases kappa <;> simp at hnu ⊢
        refine onTop_running_sound
          (fun c r hr hi => let ⟨h1, h2, h3, _⟩ := hspec.in_F c r hr hi; ⟨h1, h2, h3⟩)
          hspec.goes_on hapart
          (fun h => by simp at h)
          (fun _ => ⟨hnu', unique_bit_of_pow2 hpow⟩)
          hts
          (fun hmu => by rw [hnu'] at hmu; simp at hmu)
          _ b rfl hgm.fits hgm.mine
          (fun c r hcw hFc hh => by
            have hrh := (hgm.fits.has hh).2
            rw [Nat.testBit_or, Nat.testBit_and, hgm.opp c r hcw hFc hh,
              (testBit_colCells (by omega)).2 ⟨hcw, hFc, hrh⟩]; rfl)
          (fun c r hr hi => by
            rw [Nat.testBit_and, Bool.and_eq_true] at hi
            exact .inr (hspec.in_F c r hr hi.1).2.2.2)
          (fun c hcw hFc hlt => hspec.start_mem c (b c).length (Nat.le_of_lt hlt) <| by
            rw [Nat.testBit_and, (hgm.next c _ (Nat.le_of_lt hlt) hcw hFc).2 rfl,
              (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hcw, hFc, hlt⟩]; rfl)
    | true =>
      -- Linear absorber `1 -> tout` via immediate winning cell above `landing h next0 c`!
      unfold checkOnTopCore at hc
      dsimp only at hc
      simp only [both_iff, beq_iff, some?_iff, lor_eq, land_eq, xor_eq, shl_eq, Nat.sub_eq, Nat.pow_eq, Nat.blt_eq] at hc
      obtain ⟨hFeq, hclt, hmne, hwin_u, hnd, hpost⟩ := hc
      have hcw : Nat.log2 F < w := hclt
      generalize hc_eq : Nat.log2 F = c at *
      have hFc : F.testBit c = true := by rw [hFeq, Nat.testBit_two_pow]; simp
      have hF_iff : ∀ x, F.testBit x = true ↔ x = c := fun x => by
        rw [hFeq, Nat.testBit_two_pow, decide_eq_true_eq, eq_comm]
      have hlc : b.Legal w h c := by
        obtain ⟨i, hi⟩ := ne_zero_iff.1 hmne
        obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
        rw [landing, land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_column (by omega) hr] at hi
        obtain ⟨hnx, ex, hrh⟩ := hi
        rw [ex] at hnx
        have := (hgm.next c r hr hcw hFc).1 hnx
        exact ⟨hcw, by omega⟩
      have hm_bit : landing h next0 c = 2 ^ bit h c (b c).length := by
        apply Nat.eq_of_testBit_eq; intro i
        obtain ⟨x, r, hr, rfl⟩ := exists_bit h i
        rw [landing, land_eq, Nat.testBit_and, Nat.testBit_two_pow]
        cases e : decide (bit h c (b c).length = bit h x r) with
        | true =>
          rw [decide_eq_true_eq] at e
          obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlc.2) hr).1 e
          rw [(hgm.next c _ hr hcw hFc).2 rfl, (testBit_column (by omega) hr).2 ⟨rfl, hlc.2⟩]; rfl
        | false =>
          rw [decide_eq_false_iff_not] at e
          rw [Bool.and_eq_false_iff]
          by_cases exc : x = c
          · subst exc; left; rw [Bool.eq_false_iff]; intro hnx
            exact e (by rw [(hgm.next x r hr hcw hFc).1 hnx])
          · right; rw [Bool.eq_false_iff]; intro hcol
            exact exc ((testBit_column (by omega) hr).1 hcol).1
      have hbl_now : OppBlocked w h F G b p :=
        noDirectThreats_sound hnd
          (fun x r hxw hrh hFx => by
            rw [Nat.testBit_or, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hxw, hrh, hFx⟩, Bool.true_or, Bool.true_or])
          (fun x r hxw hFx hh => by
            have hrh := (hgm.fits.has hh).2
            rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hgm.opp x r hxw hFx hh,
              (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; simp)
      refine RegionHolds.mk hgm.fits hbl_now (fun _ _ _ => ⟨c, hcw, hFc, hlc.2⟩) ?_ ?_
      · -- Incoming `HANDOFF`: drop in `c`, then apply `checkOnTopCore` for `linear false tout`!
        intro _ _
        refine ⟨c, hFc, hlc, ?_⟩
        by_cases hw1 : (b.drop p c).Four w h p
        · exact .inl hw1
        · right
          have hgm1 : GoalMatches (Goal.mk w h (mine0 ||| landing h next0 c) opp0
              (after next0 (landing h next0 c)) F G (.linear false tout) kappa) p (b.drop p c) := by
            refine { fits := hgm.fits.drop hlc, mine := ?_, opp := ?_, next := ?_, not_four := hw1 }
            · intro x r hr hi
              rw [Nat.testBit_or, Bool.or_eq_true, hm_bit, Nat.testBit_two_pow, decide_eq_true_eq] at hi
              rcases hi with hi | hi
              · exact has_drop.2 (.inl (hgm.mine x r hr hi))
              · obtain ⟨rfl, rfl⟩ := (bit_inj (Nat.le_of_lt hlc.2) hr).1 hi
                exact has_drop.2 (.inr ⟨rfl, rfl, rfl⟩)
            · intro x r hxw hFx hh
              exact hgm.opp x r hxw hFx ((has_drop.1 hh).resolve_right fun k => player_other_ne p k.1)
            · intro x r hr hxw hFx
              dsimp only at hr hxw hFx ⊢
              have rfl_x : x = c := (hF_iff x).1 hFx; subst rfl_x
              have hblt : (b x).length < h := hlc.2
              rw [after, xor_eq, xor_eq, shl_eq, Nat.testBit_xor, Nat.testBit_xor,
                hm_bit, Nat.testBit_two_pow, Nat.testBit_shiftLeft, Nat.testBit_two_pow, length_drop_same]
              by_cases er0 : r = (b x).length
              · subst er0
                have h1 := (hgm.next x (b x).length hr hxw hFx).2 rfl
                have h2 : decide (bit h x (b x).length = bit h x (b x).length) = true := decide_eq_true rfl
                have h3 : (decide (1 ≤ bit h x (b x).length) && decide (bit h x (b x).length = bit h x (b x).length - 1)) = false := by
                  by_cases h0 : 1 ≤ bit h x (b x).length
                  · rw [decide_eq_true h0, Bool.true_and, decide_eq_false (by omega)]
                  · rw [decide_eq_false h0, Bool.false_and]
                rw [h1, h2, h3]; simp
              · have h1 : next0.testBit (bit h x r) = false := by
                  rw [Bool.eq_false_iff]; intro k; exact er0 ((hgm.next x r hr hxw hFx).1 k)
                have h2 : decide (bit h x (b x).length = bit h x r) = false := by
                  rw [decide_eq_false_iff_not]; intro k
                  exact er0 ((bit_inj (Nat.le_of_lt hblt) hr).1 k).2.symm
                rw [h1, h2]; simp only [Bool.xor_self, Bool.false_xor, Bool.and_eq_true, decide_eq_true_eq]
                constructor
                · rintro ⟨hge, heq⟩
                  have : bit h x r = bit h x ((b x).length + 1) := by rw [bit_up]; omega
                  exact ((bit_inj hr (by omega)).1 this).2
                · rintro rfl
                  refine ⟨by rw [bit_up]; omega, by rw [bit_up]; omega⟩
          have hstart1 : ∀ x r, r ≤ h → (after next0 (landing h next0 c) &&& colCells h F w).testBit (bit h x r) = true →
              x < w ∧ F.testBit x = true ∧ r = ((b.drop p c) x).length ∧ r < h := by
            intro x r hr hi
            rw [Nat.testBit_and, Bool.and_eq_true, testBit_colCells hr] at hi
            exact ⟨hi.2.1, hi.2.2.1, (hgm1.next x r hr hi.2.1 hi.2.2.1).1 hi.1, hi.2.2.2⟩
          have hspec1 := onTop_spec (w := w) (h := h) (F := F) (mine := mine0 ||| landing h next0 c)
            (start := after next0 (landing h next0 c) &&& colCells h F w) (b := b.drop p c) hstart1
          have hapart1 : ∀ x r, r + 1 ≤ h → (onTop w h (winning h (mine0 ||| landing h next0 c))
              (after next0 (landing h next0 c) &&& colCells h F w)).testBit (bit h x r) = true →
              ¬(onTop w h (winning h (mine0 ||| landing h next0 c))
              (after next0 (landing h next0 c) &&& colCells h F w)).testBit (bit h x (r + 1)) = true := by
            intro x r hr h1 h2
            have hle1 := (hspec1.in_F x r (by omega) h1).2.2.2
            have hle2 := (hspec1.in_F x (r + 1) hr h2).2.2.2
            have hp1 := hspec1.par x r (by omega) h1
            have hp2 := hspec1.par x (r + 1) hr h2
            omega
          cases tout with
          | false =>
            simp only [both_iff, beq_iff, pick_iff] at hpost
            obtain ⟨htop1, hts1, hwin1⟩ := hpost
            exact onTop_running_sound
              (fun x r hr hi => let ⟨h1, h2, h3, _⟩ := hspec1.in_F x r hr hi; ⟨h1, h2, h3⟩)
              hspec1.goes_on hapart1
              (fun _ x r hr hi => by
                have : (rows h (h - 1) w).testBit (bit h x r) = true := by
                  rw [← htop1, Nat.testBit_or, hi, Bool.true_or]
                have := (testBit_rows (by omega) hr).1 this; omega)
              (fun h => by simp at h)
              hts1
              (fun hmu => by
                subst hmu
                simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false] at hwin1
                exact hwin1)
              _ (b.drop p c) rfl hgm1.fits hgm1.mine
              (fun x r hxw hFx hh => by
                have hrh := (hgm1.fits.has hh).2
                rw [Nat.testBit_or, Nat.testBit_and, hgm1.opp x r hxw hFx hh,
                  (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; rfl)
              (fun x r hr hi => by
                rw [Nat.testBit_and, Bool.and_eq_true] at hi
                exact .inr (hspec1.in_F x r hr hi.1).2.2.2)
              (fun x hxw hFx hlt => hspec1.start_mem x _ (Nat.le_of_lt hlt) <| by
                rw [Nat.testBit_and, (hgm1.next x _ (Nat.le_of_lt hlt) hxw hFx).2 rfl,
                  (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hxw, hFx, hlt⟩]; rfl)
          | true =>
            simp only [both_iff] at hpost
            obtain ⟨hnu1, hts1⟩ := hpost
            have hnu' : kappa = .nu := by cases kappa <;> simp at hnu1 ⊢
            exact onTop_running_sound
              (fun x r hr hi => let ⟨h1, h2, h3, _⟩ := hspec1.in_F x r hr hi; ⟨h1, h2, h3⟩)
              hspec1.goes_on hapart1
              (fun h => by simp at h)
              (fun _ => ⟨hnu', fun c1 c2 _ _ h1 h2 => by rw [(hF_iff c1).1 h1, (hF_iff c2).1 h2]⟩)
              hts1
              (fun hmu => by rw [hnu'] at hmu; simp at hmu)
              _ (b.drop p c) rfl hgm1.fits hgm1.mine
              (fun x r hxw hFx hh => by
                have hrh := (hgm1.fits.has hh).2
                rw [Nat.testBit_or, Nat.testBit_and, hgm1.opp x r hxw hFx hh,
                  (testBit_colCells (by omega)).2 ⟨hxw, hFx, hrh⟩]; rfl)
              (fun x r hr hi => by
                rw [Nat.testBit_and, Bool.and_eq_true] at hi
                exact .inr (hspec1.in_F x r hr hi.1).2.2.2)
              (fun x hxw hFx hlt => hspec1.start_mem x _ (Nat.le_of_lt hlt) <| by
                rw [Nat.testBit_and, (hgm1.next x _ (Nat.le_of_lt hlt) hxw hFx).2 rfl,
                  (testBit_colCells (Nat.le_of_lt hlt)).2 ⟨hxw, hFx, hlt⟩]; rfl)
      · -- Opponent moves in `c`: `p` immediately wins on top via `hwin_u`!
        intro _ x hFx hlx
        have rfl_x : x = c := (hF_iff x).1 hFx; subst rfl_x
        have hbl1 : OppBlocked w h F G (b.drop p.other x) p :=
          noDirectThreats_sound hnd
            (fun y r hyw hrh hFy => by
              rw [Nat.testBit_or, Nat.testBit_or, (testBit_outside (by omega)).2 ⟨hyw, hrh, hFy⟩, Bool.true_or, Bool.true_or])
            (fun y r hyw hFy hh => by
              rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
              · have hrh := (hgm.fits.has hh).2
                rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_and, hgm.opp y r hyw hFy hh,
                  (testBit_colCells (by omega)).2 ⟨hyw, hFy, hrh⟩]; simp
              · rw [Nat.testBit_or, hm_bit, Nat.testBit_two_pow, decide_eq_true rfl, Bool.or_true])
        obtain ⟨i, hi⟩ := ne_zero_iff.1 hwin_u
        obtain ⟨x', r', hr', rfl⟩ := exists_bit h i
        rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_and, Bool.and_eq_true,
          testBit_column (by omega) hr', Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq,
          hm_bit, Nat.testBit_two_pow, decide_eq_true_eq] at hi
        obtain ⟨hw_bit, ⟨⟨hge, heq⟩, rfl, hr'_lt⟩⟩ := hi
        have hblt : (b x').length < h := hlx.2
        have hbit : bit h x' r' = bit h x' ((b x').length + 1) := by rw [bit_up]; omega
        obtain ⟨_, rfl⟩ := (bit_inj hr' (by omega)).1 hbit
        have hld : (b.drop p.other x').Legal w h x' := ⟨hlx.1, by rw [length_drop_same]; exact hr'_lt⟩
        refine ⟨hbl1, .inl ⟨x', hFx, hld, .inl ?_⟩⟩
        exact four_of_disc ((hgm.fits.drop hlx).drop hld)
          (fun y r hr hi => has_mine.2 (.inl (hgm.mine y r hr hi)))
          (by omega) hw_bit (has_mine.2 (.inr ⟨rfl, (length_drop_same _ _ _).symm⟩))
  | swap =>
    unfold checkOnTopCore at hc
    dsimp only at hc
    simp only [both_iff, beq_iff, some?_iff, pick_iff, lor_eq, land_eq, xor_eq,
      Nat.add_eq, Nat.pow_eq, Nat.blt_eq] at hc
    obtain ⟨hFeq, hclt, hland, hodd_land, hv, hh, hu, hd, hwin_p⟩ := hc
    have hcw : Nat.log2 F < w := hclt
    generalize hc_eq : Nat.log2 F = c at *
    rw [hFeq] at hgm hv hh hu hd ⊢
    exact swap_col_sound hcw hgm hland hodd_land hv hh hu hd (fun hmu => by
      subst hmu
      simp only [beq_self_eq_true, true_and, Bool.true_eq_false, false_and, or_false] at hwin_p
      exact hwin_p)

end LeanC4PL
