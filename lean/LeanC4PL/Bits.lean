import Connect4.Rules

/-!
# LeanC4PL.Bits

Self-contained bitboard operations, board-to-bitboard correspondence (`Shows`),
and Connect Four determinacy (`Forces`, `Holds`), depending ONLY on the unchanged
TCB specification `Connect4.Rules`.

Bit layout (aligned with `Connect4/Position.lean` for zero boundary conversion):
Cell `(c, r)` is bit `bit h c r = c * (h + 1) + r`.
Row `h` in each column is a 0 sentinel bit preventing cross-column wraparound.
Direction strides `IsStep h d`: `1` (vertical), `h + 1` (horiz), `h + 2` (diag up), `h` (diag down).
-/

namespace LeanC4PL

open Connect4

local infixl:60 " &. " => Nat.land
local infixl:55 " |. " => Nat.lor
local infixl:58 " ^. " => Nat.xor
local infixl:75 " <<. " => Nat.shiftLeft
local infixl:75 " >>. " => Nat.shiftRight

/-! ## Kernel-fast boolean & nat combinators -/

noncomputable def both (a b : Bool) : Bool := Bool.rec false b a
noncomputable def pick (c t e : Bool) : Bool := Bool.rec e t c
noncomputable def some? (x : Nat) : Bool := Bool.rec true false (Nat.beq x 0)
noncomputable def pickNat (c : Bool) (t e : Nat) : Nat := Bool.rec e t c

@[simp] theorem both_iff {a b : Bool} : both a b = true ↔ a = true ∧ b = true := by
  cases a <;> simp [both]

@[simp] theorem pick_iff {c t e : Bool} :
    pick c t e = true ↔ (c = true ∧ t = true) ∨ (c = false ∧ e = true) := by
  cases c <;> simp [pick]

@[simp] theorem some?_iff {x : Nat} : some? x = true ↔ x ≠ 0 := by
  unfold some?
  cases h : Nat.beq x 0
  · simp only [true_iff]
    intro e; subst e; simp at h
  · simp only [Bool.false_eq_true, false_iff, Decidable.not_not]
    exact Nat.eq_of_beq_eq_true h

@[simp] theorem some?_eq_false {x : Nat} : some? x = false ↔ x = 0 := by
  rw [← Bool.not_eq_true, some?_iff, Decidable.not_not]

theorem beq_iff {x y : Nat} : Nat.beq x y = true ↔ x = y := by
  rw [Nat.beq_eq]

theorem land_eq (x y : Nat) : x &. y = x &&& y := rfl
theorem lor_eq (x y : Nat) : x |. y = x ||| y := rfl
theorem xor_eq (x y : Nat) : x ^. y = x ^^^ y := rfl
theorem shl_eq (x y : Nat) : x <<. y = x <<< y := rfl
theorem shr_eq (x y : Nat) : x >>. y = x >>> y := rfl

theorem ne_zero_iff {x : Nat} : x ≠ 0 ↔ ∃ i, x.testBit i = true :=
  ⟨Nat.exists_testBit_of_ne_zero, fun ⟨_, hi⟩ h => by simp [h] at hi⟩

def Sub (x y : Nat) : Prop := ∀ i, x.testBit i = true → y.testBit i = true

theorem testBit_diff {x y i : Nat} : (x ^^^ (x &&& y)).testBit i = true ↔
    x.testBit i = true ∧ ¬y.testBit i = true := by
  rw [Nat.testBit_xor, Nat.testBit_and]
  cases x.testBit i <;> cases y.testBit i <;> decide

/-! ## Player & Board basics -/

@[simp] theorem player_other_other (p : Player) : p.other.other = p := by cases p <;> rfl
theorem player_other_ne (p : Player) : p.other ≠ p := by cases p <;> simp [Player.other]
theorem player_ne_other (p : Player) : p ≠ p.other := fun e => player_other_ne p e.symm
theorem player_eq_or_eq_other (p q : Player) : q = p ∨ q = p.other := by
  cases p <;> cases q <;> simp [Player.other]

@[simp] theorem board_drop_same (b : Board) (p : Player) (c : Nat) : b.drop p c c = b c ++ [p] := by
  simp [Board.drop]

theorem board_drop_ne (b : Board) (p : Player) {c c' : Nat} (hc : c' ≠ c) :
    b.drop p c c' = b c' := by
  simp [Board.drop, hc]

theorem length_drop_same (b : Board) (q : Player) (c : Nat) :
    ((b.drop q c) c).length = (b c).length + 1 := by simp

theorem length_drop_ne (b : Board) (q : Player) {c c' : Nat} (hc : c' ≠ c) :
    ((b.drop q c) c').length = (b c').length := by rw [board_drop_ne _ _ hc]

theorem has_lt {b : Board} {p : Player} {c r : Nat} (hr : b.Has p c r) : r < (b c).length :=
  (List.getElem?_eq_some_iff.1 hr).1

theorem not_has_both {b : Board} {p : Player} {c r : Nat} (h₁ : b.Has p c r) : ¬b.Has p.other c r := by
  unfold Board.Has at *
  rw [h₁]; simpa using player_ne_other p

theorem not_has_top {b : Board} {q : Player} {c : Nat} : ¬b.Has q c (b c).length := fun hh =>
  absurd (has_lt hh) (Nat.lt_irrefl _)

theorem has_drop {b : Board} {p q : Player} {c c' r : Nat} :
    (b.drop p c).Has q c' r ↔ b.Has q c' r ∨ (q = p ∧ c' = c ∧ r = (b c).length) := by
  by_cases e : c' = c
  · subst e
    unfold Board.Has
    rw [board_drop_same, List.getElem?_append]
    split
    · next hr =>
      constructor
      · exact .inl
      · rintro (h | ⟨_, _, h⟩)
        · exact h
        · omega
    · next hr =>
      rw [List.getElem?_eq_none (by omega : (b c').length ≤ r)]
      constructor
      · intro h
        have h1 := (List.getElem?_eq_some_iff.1 h).1
        simp only [List.length_singleton] at h1
        have h2 : r = (b c').length := by omega
        subst h2
        simp only [Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at h
        exact .inr ⟨h.symm, rfl, rfl⟩
      · rintro (h | ⟨h1, _, h2⟩)
        · simp at h
        · subst h1 h2; simp
  · unfold Board.Has
    rw [board_drop_ne _ _ e]
    simp [e]

theorem has_mine {b : Board} {p : Player} {c d c' r : Nat} :
    ((b.drop p.other c).drop p d).Has p c' r ↔
      b.Has p c' r ∨ (c' = d ∧ r = ((b.drop p.other c) d).length) := by
  rw [has_drop, has_drop]; simp [player_ne_other]

theorem has_theirs {b : Board} {p : Player} {c d c' r : Nat} :
    ((b.drop p.other c).drop p d).Has p.other c' r ↔
      b.Has p.other c' r ∨ (c' = c ∧ r = (b c).length) := by
  rw [has_drop, has_drop]; simp [player_other_ne]

theorem not_four_drop {w h : Nat} {p q : Player} {b : Board} {d : Nat} (hpq : p ≠ q) (h4 : ¬b.Four w h p) :
    ¬(b.drop q d).Four w h p := by
  have old : ∀ c r, (b.drop q d).Has p c r → b.Has p c r := fun c r hh =>
    (has_drop.1 hh).resolve_right fun k => hpq k.1
  rintro ⟨c, hc, r, hr, k⟩
  exact h4 ⟨c, hc, r, hr, k.imp (fun k i hi => old _ _ (k i hi)) (Or.imp (fun k i hi => old _ _ (k i hi))
    (Or.imp (fun k i hi => old _ _ (k i hi)) fun k i hi => old _ _ (k i hi)))⟩

theorem four_mono_board {w h : Nat} {p : Player} {b b' : Board}
    (hmore : ∀ c r, b.Has p c r → b'.Has p c r) (h4 : b.Four w h p) : b'.Four w h p := by
  rcases h4 with ⟨c, hc, r, hr, k⟩
  exact ⟨c, hc, r, hr, k.imp (fun k i hi => hmore _ _ (k i hi)) (Or.imp (fun k i hi => hmore _ _ (k i hi))
    (Or.imp (fun k i hi => hmore _ _ (k i hi)) fun k i hi => hmore _ _ (k i hi)))⟩

/-! ## Fits and Empties -/

structure Fits (w h : Nat) (b : Board) : Prop where
  outside : ∀ c, w ≤ c → b c = []
  height : ∀ c, (b c).length ≤ h

theorem fits_empty (w h : Nat) : Fits w h .empty :=
  ⟨fun _ _ => rfl, fun _ => Nat.zero_le _⟩

theorem Fits.drop {w h : Nat} {b : Board} (hb : Fits w h b) {p : Player} {c : Nat}
    (hc : b.Legal w h c) : Fits w h (b.drop p c) := by
  constructor
  · intro c' hc'
    rw [board_drop_ne _ _ (by have := hc.1; omega)]
    exact hb.outside c' hc'
  · intro c'
    by_cases e : c' = c
    · subst e; rw [length_drop_same]; exact hc.2
    · rw [length_drop_ne _ _ e]; exact hb.height c'

theorem Fits.has {w h : Nat} {b : Board} (hb : Fits w h b) {p : Player} {c r : Nat}
    (hr : b.Has p c r) : c < w ∧ r < h := by
  have h1 := has_lt hr
  have h2 := hb.height c
  refine ⟨?_, by omega⟩
  apply Classical.byContradiction
  intro hc
  rw [hb.outside c (by omega)] at h1
  simp at h1

def empties (h : Nat) (b : Board) : Nat → Nat
  | 0 => 0
  | w + 1 => empties h b w + (h - (b w).length)

def emptiesIn (h F : Nat) (b : Board) : Nat → Nat
  | 0 => 0
  | w + 1 => emptiesIn h F b w + if F.testBit w = true then h - (b w).length else 0

theorem empties_empty (h w : Nat) : empties h .empty w = w * h := by
  induction w with
  | zero => simp [empties]
  | succ w ih => simp [empties, ih, Board.empty, Nat.succ_mul]

theorem empties_drop_ge {h : Nat} {b : Board} {p : Player} {c w : Nat} (hw : w ≤ c) :
    empties h (b.drop p c) w = empties h b w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    have : w ≠ c := by omega
    simp [empties, ih (by omega), board_drop_ne _ _ this]

theorem empties_drop {w h : Nat} {b : Board} {p : Player} {c : Nat} (hc : b.Legal w h c) :
    empties h (b.drop p c) w + 1 = empties h b w := by
  obtain ⟨hcw, hch⟩ := hc
  induction w with
  | zero => omega
  | succ w ih =>
    rcases Nat.lt_or_ge c w with hlt | hge
    · have : w ≠ c := by omega
      simp only [empties, board_drop_ne _ _ this]
      have := ih hlt; omega
    · have : c = w := by omega
      subst this
      simp only [empties, empties_drop_ge (Nat.le_refl c), length_drop_same]
      omega

theorem empties_eq_zero {w h : Nat} {b : Board} (hb : ∀ c, ¬b.Legal w h c) : empties h b w = 0 := by
  have : ∀ w', w' ≤ w → empties h b w' = 0 := by
    intro w' hw'
    induction w' with
    | zero => rfl
    | succ w' ih =>
      have := hb w'
      simp only [Board.Legal, not_and, Nat.not_lt] at this
      have := this (by omega)
      simp only [empties, ih (by omega)]; omega
  exact this w (Nat.le_refl w)

theorem emptiesIn_drop_ge {h F : Nat} {b : Board} {p : Player} {c w : Nat} (hw : w ≤ c) :
    emptiesIn h F (b.drop p c) w = emptiesIn h F b w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    have : w ≠ c := by omega
    simp [emptiesIn, ih (by omega), board_drop_ne _ _ this]

theorem emptiesIn_drop_mem {w h F : Nat} {b : Board} {p : Player} {c : Nat}
    (hc : b.Legal w h c) (hF : F.testBit c = true) :
    emptiesIn h F (b.drop p c) w + 1 = emptiesIn h F b w := by
  obtain ⟨hcw, hch⟩ := hc
  induction w with
  | zero => omega
  | succ w ih =>
    rcases Nat.lt_or_ge c w with hlt | hge
    · have : w ≠ c := by omega
      simp only [emptiesIn, board_drop_ne _ _ this]
      have := ih hlt; omega
    · have : c = w := by omega
      subst this
      simp only [emptiesIn, emptiesIn_drop_ge (Nat.le_refl c), length_drop_same, hF, ite_true]
      omega

theorem emptiesIn_drop_not_mem {w h F : Nat} {b : Board} {p : Player} {c : Nat}
    (hF : F.testBit c = false) :
    emptiesIn h F (b.drop p c) w = emptiesIn h F b w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    simp only [emptiesIn, ih]
    by_cases e : w = c
    · subst e; simp [hF]
    · rw [board_drop_ne _ _ e]

/-! ## Determinacy & Bridge to Connect4/Rules.lean -/

open Classical in
def Forces (w h : Nat) (p : Player) : Nat → Player → Board → Prop
  | 0, _, _ => False
  | n + 1, q, b =>
    if q = p then
      ∃ c, b.Legal w h c ∧ ((b.drop q c).Four w h q ∨ Forces w h p n q.other (b.drop q c))
    else
      ∀ c, b.Legal w h c → ¬(b.drop q c).Four w h q ∧ Forces w h p n q.other (b.drop q c)

open Classical in
noncomputable def attack (w h : Nat) (p : Player) : Strategy := fun b =>
  if H : ∃ c, b.Legal w h c ∧ ((b.drop p c).Four w h p ∨
      Forces w h p (empties h b w - 1) p.other (b.drop p c)) then H.choose else 0

open Classical in
noncomputable def defend (w h : Nat) (p : Player) : Strategy := fun b =>
  if H : ∃ c, b.Legal w h c ∧ ((b.drop p c).Four w h p ∨
      ¬Forces w h p.other (empties h b w - 1) p.other (b.drop p c)) then H.choose else 0

theorem playFrom_attack {w h : Nat} {p : Player} {s : Player → Strategy} (hs : s p = attack w h p) :
    ∀ n q b, empties h b w = n → Forces w h p n q b → playFrom w h s n q b = .wins p := by
  intro n
  induction n with
  | zero => intro q b _ hf; exact hf.elim
  | succ n ih =>
    intro q b hn hf
    rw [playFrom]
    rcases player_eq_or_eq_other p q with rfl | rfl
    · rw [Forces, ite_eq_left rfl] at hf
      have hn' : n = empties h b w - 1 := by omega
      rw [hn'] at hf
      have hc : s q b = hf.choose := by rw [hs, attack, dite_eq_left hf]
      obtain ⟨hl, hw⟩ := hf.choose_spec
      rw [← hc] at hl hw
      simp only [hl, ite_true]
      split
      · rfl
      · next h4 =>
        have := empties_drop (p := q) hl
        rcases hw with hw | hw
        · exact absurd hw h4
        · exact ih _ _ (by omega) (hn' ▸ hw)
    · rw [Forces, ite_eq_right (player_other_ne p)] at hf
      split
      · next hl =>
        obtain ⟨h4, hw⟩ := hf _ hl
        have := empties_drop (p := p.other) hl
        simp only [h4, ite_false]
        exact ih _ _ (by omega) hw
      · simp

theorem playFrom_defend {w h : Nat} {p : Player} {s : Player → Strategy} (hs : s p = defend w h p) :
    ∀ n q b, empties h b w = n → ¬Forces w h p.other n q b →
      playFrom w h s n q b ≠ .wins p.other := by
  intro n
  induction n with
  | zero => intro q b _ _; simp [playFrom]
  | succ n ih =>
    intro q b hn hf
    rw [playFrom]
    rcases player_eq_or_eq_other p q with rfl | rfl
    · rw [Forces, ite_eq_right (fun e => player_other_ne q e.symm)] at hf
      have hn' : n = empties h b w - 1 := by omega
      have hf' : ∃ c, b.Legal w h c ∧ ((b.drop q c).Four w h q ∨
          ¬Forces w h q.other (empties h b w - 1) q.other (b.drop q c)) := by
        apply Classical.byContradiction
        intro H; apply hf; intro c hl
        refine ⟨fun h4 => H ⟨c, hl, .inl h4⟩, Classical.byContradiction fun hw => ?_⟩
        exact H ⟨c, hl, .inr (hn' ▸ hw)⟩
      have hc : s q b = hf'.choose := by rw [hs, defend, dite_eq_left hf']
      obtain ⟨hl, hw⟩ := hf'.choose_spec
      rw [← hc] at hl hw
      simp only [hl, ite_true]
      split
      · simpa using fun e => player_other_ne q e.symm
      · next h4 =>
        have := empties_drop (p := q) hl
        rcases hw with hw | hw
        · exact absurd hw h4
        · exact ih _ _ (by omega) (hn' ▸ hw)
    · rw [Forces, ite_eq_left rfl] at hf
      split
      · next hl =>
        have := empties_drop (p := p.other) hl
        have h4 : ¬(b.drop p.other (s p.other b)).Four w h p.other :=
          fun h4 => hf ⟨_, hl, .inl h4⟩
        simp only [h4, ite_false]
        exact ih _ _ (by omega) (fun hw => hf ⟨_, hl, .inr hw⟩)
      · simpa using fun e => player_other_ne p e.symm

theorem firstWins_of_forces {w h : Nat} (hf : Forces w h .first (w * h) .first .empty) : FirstWins w h :=
  ⟨attack w h .first, fun s₂ => playFrom_attack
    (s := fun | .first => attack w h .first | .second => s₂) rfl _ _ _ (empties_empty h w) hf⟩

theorem secondWins_of_forces {w h : Nat} (hf : Forces w h .second (w * h) .first .empty) : SecondWins w h :=
  ⟨attack w h .second, fun s₁ => playFrom_attack
    (s := fun | .first => s₁ | .second => attack w h .second) rfl _ _ _ (empties_empty h w) hf⟩

theorem draw_of_not_forces {w h : Nat}
    (h₁ : ¬Forces w h .second (w * h) .first .empty)
    (h₂ : ¬Forces w h .first (w * h) .first .empty) : Draw w h :=
  ⟨⟨defend w h .first, fun s₂ => playFrom_defend (p := .first)
      (s := fun | .first => defend w h .first | .second => s₂) rfl _ _ _ (empties_empty h w) h₁⟩,
   ⟨defend w h .second, fun s₁ => playFrom_defend (p := .second)
      (s := fun | .first => s₁ | .second => defend w h .second) rfl _ _ _ (empties_empty h w) h₂⟩⟩

def Holds (w h : Nat) (win : Bool) (p : Player) (b : Board) : Prop :=
  if win = true then Forces w h p (empties h b w) p.other b
  else ¬Forces w h p.other (empties h b w) p.other b

theorem Holds.step {w h : Nat} {win : Bool} {p : Player} {b : Board}
    (hw : win = true → ∃ c, b.Legal w h c)
    (H : ∀ c, b.Legal w h c → ¬(b.drop p.other c).Four w h p.other ∧
      ((win = false ∧ ∀ d, ¬(b.drop p.other c).Legal w h d) ∨
       ∃ d, (b.drop p.other c).Legal w h d ∧ (((b.drop p.other c).drop p d).Four w h p ∨
        Holds w h win p ((b.drop p.other c).drop p d)))) :
    Holds w h win p b := by
  unfold Holds
  cases win with
  | true =>
    rw [ite_eq_left rfl]
    obtain ⟨c₀, h₀⟩ := hw rfl
    have e₀ := empties_drop (p := p.other) h₀
    obtain ⟨n, hn⟩ : ∃ n, empties h b w = n + 1 := ⟨_, e₀.symm⟩
    rw [hn, Forces, ite_eq_right (player_other_ne p)]
    intro c hc
    obtain ⟨h4, h5⟩ := H c hc
    refine ⟨h4, ?_⟩
    rcases h5 with ⟨h5, _⟩ | ⟨d, hd, h5⟩
    · simp at h5
    · have e₁ := empties_drop (p := p.other) hc
      have e₂ := empties_drop (p := p) hd
      obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      rw [hm, player_other_other, Forces, ite_eq_left rfl]
      refine ⟨d, hd, h5.imp id fun h5 => ?_⟩
      rw [Holds, ite_eq_left rfl] at h5
      have : empties h ((b.drop p.other c).drop p d) w = m := by omega
      rwa [this] at h5
  | false =>
    rw [ite_eq_right (by simp)]
    intro hf
    cases hn : empties h b w with
    | zero => rw [hn] at hf; exact hf
    | succ n =>
      rw [hn, Forces, ite_eq_left rfl] at hf
      obtain ⟨c, hc, hf⟩ := hf
      obtain ⟨h4, h5⟩ := H c hc
      have hf := hf.resolve_left h4
      have e₁ := empties_drop (p := p.other) hc
      rcases h5 with ⟨_, h5⟩ | ⟨d, hd, h5⟩
      · have := empties_eq_zero h5
        have : n = 0 := by omega
        subst this; exact hf
      · have e₂ := empties_drop (p := p) hd
        obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        rw [hm, player_other_other, Forces, ite_eq_right (player_ne_other p)] at hf
        obtain ⟨k4, hf⟩ := hf d hd
        have h5 := h5.resolve_left k4
        rw [Holds, ite_eq_right (by simp)] at h5
        have : empties h ((b.drop p.other c).drop p d) w = m := by omega
        rw [this] at h5
        exact h5 hf

/-! ## Bit indexing & Four-in-a-row bitboard primitives -/

def bit (h c r : Nat) : Nat := c * (h + 1) + r

theorem bit_inj {h c r c' r' : Nat} (hr : r ≤ h) (hr' : r' ≤ h) :
    bit h c r = bit h c' r' ↔ c = c' ∧ r = r' := by
  constructor
  · intro e
    have e1 := congrArg (· / (h + 1)) e
    have e2 := congrArg (· % (h + 1)) e
    simp only [bit] at e1 e2
    rw [Nat.mul_comm c, Nat.mul_comm c', Nat.mul_add_div (by omega), Nat.mul_add_div (by omega),
      Nat.div_eq_of_lt (by omega), Nat.div_eq_of_lt (by omega)] at e1
    rw [Nat.mul_comm c, Nat.mul_comm c', Nat.mul_add_mod, Nat.mul_add_mod,
      Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at e2
    omega
  · rintro ⟨rfl, rfl⟩; rfl

theorem exists_bit (h i : Nat) : ∃ c r, r ≤ h ∧ i = bit h c r := by
  refine ⟨i / (h + 1), i % (h + 1), ?_, ?_⟩
  · have := Nat.mod_lt i (show 0 < h + 1 by omega); omega
  · rw [bit, Nat.mul_comm, Nat.div_add_mod]

theorem bit_right (h c r : Nat) : bit h (c + 1) r = bit h c r + (h + 1) := by
  simp only [bit, Nat.add_mul]; omega

theorem bit_up (h c r : Nat) : bit h c (r + 1) = bit h c r + 1 := by
  simp only [bit]; omega

def IsStep (h d : Nat) : Prop := d = 1 ∨ d = h + 1 ∨ d = h + 2 ∨ d = h

def linesIn (d x : Nat) : Nat :=
  let y := x &. (x >>. d)
  y &. (y >>. Nat.add d d)

def linesAt (d x : Nat) : Nat :=
  let y := x |. (x >>. d)
  y |. (y >>. Nat.add d d)

noncomputable def hit (d x : Nat) : Bool := some? (linesIn d x)

noncomputable def four (h x : Nat) : Bool :=
  Bool.or (hit 1 x) (Bool.or (hit (Nat.add h 1) x) (Bool.or (hit (Nat.add h 2) x) (hit h x)))

def completes (d x : Nat) : Nat :=
  ((x >>. d) &. (x >>. Nat.mul 2 d) &. ((x >>. Nat.mul 3 d) |. (x <<. d))) |.
  ((x <<. d) &. (x <<. Nat.mul 2 d) &. ((x <<. Nat.mul 3 d) |. (x >>. d)))

def winning (h x : Nat) : Nat :=
  completes 1 x |. completes (Nat.add h 1) x |. completes (Nat.add h 2) x |. completes h x

def column (h k c : Nat) : Nat := Nat.shiftLeft (Nat.sub (Nat.pow 2 k) 1) (Nat.mul c (Nat.add h 1))

def rows (h k : Nat) : Nat → Nat
  | 0 => 0
  | w + 1 => Nat.lor (rows h k w) (column h k w)

def landing (h next c : Nat) : Nat := Nat.land next (column h h c)
def after (next m : Nat) : Nat := Nat.xor (Nat.xor next m) (Nat.shiftLeft m 1)
def under (h i : Nat) : Nat := column h (Nat.mod i (Nat.add h 1)) (Nat.div i (Nat.add h 1))

def allCols (w : Nat) : Nat := Nat.sub (Nat.pow 2 w) 1

noncomputable def colCells (h F w : Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat) 0
    (fun c acc => Bool.rec acc (acc |. column h h c) (Nat.testBit F c)) w

theorem testBit_linesIn {d x i : Nat} : (linesIn d x).testBit i = true ↔
    x.testBit i = true ∧ x.testBit (i + d) = true ∧ x.testBit (i + 2 * d) = true ∧ x.testBit (i + 3 * d) = true := by
  simp only [linesIn, land_eq, shr_eq, Nat.add_eq, Nat.testBit_and, Nat.testBit_shiftRight, Bool.and_eq_true]
  constructor
  · rintro ⟨⟨h0, h1⟩, h2, h3⟩
    refine ⟨h0, ?_, ?_, ?_⟩
    · rw [Nat.add_comm]; exact h1
    · rw [show i + 2 * d = d + d + i by omega]; exact h2
    · rw [show i + 3 * d = d + (d + d + i) by omega]; exact h3
  · rintro ⟨h0, h1, h2, h3⟩
    refine ⟨⟨h0, ?_⟩, ?_, ?_⟩
    · rw [Nat.add_comm]; exact h1
    · rw [show d + d + i = i + 2 * d by omega]; exact h2
    · rw [show d + (d + d + i) = i + 3 * d by omega]; exact h3

theorem hit_iff {d x : Nat} : hit d x = true ↔
    ∃ i, x.testBit i = true ∧ x.testBit (i + d) = true ∧
      x.testBit (i + 2 * d) = true ∧ x.testBit (i + 3 * d) = true := by
  rw [hit, some?_iff, ne_zero_iff]
  exact exists_congr fun _ => testBit_linesIn

theorem four_iff {h x : Nat} : four h x = true ↔ ∃ d i, IsStep h d ∧ x.testBit i = true ∧
    x.testBit (i + d) = true ∧ x.testBit (i + 2 * d) = true ∧ x.testBit (i + 3 * d) = true := by
  have : four h x = true ↔ hit 1 x = true ∨ hit (h + 1) x = true ∨ hit (h + 2) x = true ∨ hit h x = true := by
    simp [four, Bool.or_eq_true]
  rw [this]
  simp only [hit_iff, IsStep]
  constructor
  · rintro (⟨i, hi⟩ | ⟨i, hi⟩ | ⟨i, hi⟩ | ⟨i, hi⟩)
    · exact ⟨_, i, .inl rfl, hi⟩
    · exact ⟨_, i, .inr (.inl rfl), hi⟩
    · exact ⟨_, i, .inr (.inr (.inl rfl)), hi⟩
    · exact ⟨_, i, .inr (.inr (.inr rfl)), hi⟩
  · rintro ⟨d, i, rfl | rfl | rfl | rfl, hi⟩
    · exact .inl ⟨i, hi⟩
    · exact .inr (.inl ⟨i, hi⟩)
    · exact .inr (.inr (.inl ⟨i, hi⟩))
    · exact .inr (.inr (.inr ⟨i, hi⟩))

theorem completes_iff {d x i : Nat} : (completes d x).testBit i = true ↔
    (x.testBit (i + d) = true ∧ x.testBit (i + 2 * d) = true ∧ x.testBit (i + 3 * d) = true) ∨
    (d ≤ i ∧ x.testBit (i - d) = true ∧ x.testBit (i + d) = true ∧ x.testBit (i + 2 * d) = true) ∨
    (2 * d ≤ i ∧ x.testBit (i - 2 * d) = true ∧ x.testBit (i - d) = true ∧ x.testBit (i + d) = true) ∨
    (3 * d ≤ i ∧ x.testBit (i - 3 * d) = true ∧ x.testBit (i - 2 * d) = true ∧ x.testBit (i - d) = true) := by
  simp only [completes, land_eq, lor_eq, shl_eq, shr_eq, Nat.mul_eq, Nat.testBit_or, Nat.testBit_and,
    Nat.testBit_shiftRight, Nat.testBit_shiftLeft, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, ge_iff_le, Nat.add_comm _ i]
  constructor
  · rintro (⟨⟨h1, h2⟩, h3 | h3⟩ | ⟨⟨h1, h2⟩, h3 | h3⟩)
    · exact .inl ⟨h1, h2, h3⟩
    · exact .inr (.inl ⟨h3.1, h3.2, h1, h2⟩)
    · exact .inr (.inr (.inr ⟨h3.1, h3.2, h2.2, h1.2⟩))
    · exact .inr (.inr (.inl ⟨h2.1, h2.2, h1.2, h3⟩))
  · rintro (⟨h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩)
    · exact .inl ⟨⟨h1, h2⟩, .inl h3⟩
    · exact .inl ⟨⟨h2, h3⟩, .inr ⟨h0, h1⟩⟩
    · exact .inr ⟨⟨⟨by omega, h2⟩, ⟨h0, h1⟩⟩, .inr h3⟩
    · exact .inr ⟨⟨⟨by omega, h3⟩, ⟨by omega, h2⟩⟩, .inl ⟨h0, h1⟩⟩

theorem winning_iff {h x i : Nat} : (winning h x).testBit i = true ↔
    ∃ d, IsStep h d ∧ (completes d x).testBit i = true := by
  simp only [winning, lor_eq, Nat.testBit_or, Bool.or_eq_true, IsStep]
  constructor
  · rintro (((h | h) | h) | h)
    · exact ⟨_, .inl rfl, h⟩
    · exact ⟨_, .inr (.inl rfl), h⟩
    · exact ⟨_, .inr (.inr (.inl rfl)), h⟩
    · exact ⟨_, .inr (.inr (.inr rfl)), h⟩
  · rintro ⟨d, rfl | rfl | rfl | rfl, h⟩
    · exact .inl (.inl (.inl h))
    · exact .inl (.inl (.inr h))
    · exact .inl (.inr h)
    · exact .inr h

theorem four_of_winning {h x y i : Nat} (hi : (winning h x).testBit i = true) (hxy : Sub x y)
    (hy : y.testBit i = true) : four h y = true := by
  obtain ⟨d, hd, hc⟩ := winning_iff.1 hi
  rw [four_iff]
  rcases completes_iff.1 hc with ⟨h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩
  · exact ⟨d, i, hd, hy, hxy _ h1, hxy _ h2, hxy _ h3⟩
  · refine ⟨d, i - d, hd, hxy _ h1, ?_, ?_, ?_⟩
    · rw [show i - d + d = i by omega]; exact hy
    · rw [show i - d + 2 * d = i + d by omega]; exact hxy _ h2
    · rw [show i - d + 3 * d = i + 2 * d by omega]; exact hxy _ h3
  · refine ⟨d, i - 2 * d, hd, hxy _ h1, ?_, ?_, ?_⟩
    · rw [show i - 2 * d + d = i - d by omega]; exact hxy _ h2
    · rw [show i - 2 * d + 2 * d = i by omega]; exact hy
    · rw [show i - 2 * d + 3 * d = i + d by omega]; exact hxy _ h3
  · refine ⟨d, i - 3 * d, hd, hxy _ h1, ?_, ?_, ?_⟩
    · rw [show i - 3 * d + d = i - 2 * d by omega]; exact hxy _ h2
    · rw [show i - 3 * d + 2 * d = i - d by omega]; exact hxy _ h3
    · rw [show i - 3 * d + 3 * d = i by omega]; exact hy

theorem line_of_board {w h : Nat} {b : Board} {p : Player} {P : Nat → Prop}
    (hx : ∀ c r, b.Has p c r → P (bit h c r)) (h4 : b.Four w h p) :
    ∃ d i, IsStep h d ∧ P i ∧ P (i + d) ∧ P (i + 2 * d) ∧ P (i + 3 * d) := by
  obtain ⟨c, _, r, _, h4 | h4 | h4 | h4⟩ := h4
  · refine ⟨h + 1, bit h c r, .inr (.inl rfl), hx _ _ (h4 0 (by omega)), ?_, ?_, ?_⟩
    · rw [← bit_right]; exact hx _ _ (h4 1 (by omega))
    · rw [show bit h c r + 2 * (h + 1) = bit h (c + 2) r by rw [bit_right, bit_right]; omega]
      exact hx _ _ (h4 2 (by omega))
    · rw [show bit h c r + 3 * (h + 1) = bit h (c + 3) r by rw [bit_right, bit_right, bit_right]; omega]
      exact hx _ _ (h4 3 (by omega))
  · exact ⟨1, bit h c r, .inl rfl, hx _ _ (h4 0 (by omega)), hx _ _ (h4 1 (by omega)),
      hx _ _ (h4 2 (by omega)), hx _ _ (h4 3 (by omega))⟩
  · refine ⟨h + 2, bit h c r, .inr (.inr (.inl rfl)), hx _ _ (h4 0 (by omega)), ?_, ?_, ?_⟩
    · rw [show bit h c r + (h + 2) = bit h (c + 1) (r + 1) by rw [bit_right, bit_up]; omega]
      exact hx _ _ (h4 1 (by omega))
    · rw [show bit h c r + 2 * (h + 2) = bit h (c + 2) (r + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega]
      exact hx _ _ (h4 2 (by omega))
    · rw [show bit h c r + 3 * (h + 2) = bit h (c + 3) (r + 3) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega]
      exact hx _ _ (h4 3 (by omega))
  · refine ⟨h, bit h c (r + 3), .inr (.inr (.inr rfl)), hx _ _ (h4 0 (by omega)), ?_, ?_, ?_⟩
    · rw [show bit h c (r + 3) + h = bit h (c + 1) (r + 2) by rw [bit_right, bit_up, bit_up, bit_up]; omega]
      exact hx _ _ (h4 1 (by omega))
    · rw [show bit h c (r + 3) + 2 * h = bit h (c + 2) (r + 1) by rw [bit_right, bit_right, bit_up, bit_up, bit_up]; omega]
      exact hx _ _ (h4 2 (by omega))
    · rw [show bit h c (r + 3) + 3 * h = bit h (c + 3) r by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega]
      exact hx _ _ (h4 3 (by omega))

theorem board_of_four {w h : Nat} {b : Board} {p : Player} {x : Nat} (hb : Fits w h b)
    (hx : ∀ c r, r ≤ h → x.testBit (bit h c r) = true → b.Has p c r) (h4 : four h x = true) :
    b.Four w h p := by
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := four_iff.1 h4
  obtain ⟨c, r, hr, rfl⟩ := exists_bit h i
  have k0 := hx _ _ hr h0
  have f0 := hb.has k0
  rcases hd with rfl | rfl | rfl | rfl
  · have k1 := hx c (r + 1) (by omega) (by rwa [bit_up])
    have f1 := hb.has k1
    have k2 := hx c (r + 2) (by omega) (by rw [show bit h c (r + 2) = bit h c r + 2 * 1 by rw [bit_up, bit_up]]; exact h2)
    have f2 := hb.has k2
    have k3 := hx c (r + 3) (by omega) (by rw [show bit h c (r + 3) = bit h c r + 3 * 1 by rw [bit_up, bit_up, bit_up]]; exact h3)
    refine ⟨c, f0.1, r, f0.2, .inr (.inl fun j hj => ?_)⟩
    match j, hj with
    | 0, _ => exact k0 | 1, _ => exact k1 | 2, _ => exact k2 | 3, _ => exact k3
  · have k1 := hx (c + 1) r hr (by rw [bit_right]; exact h1)
    have k2 := hx (c + 2) r hr (by rw [show bit h (c + 2) r = bit h c r + 2 * (h + 1) by rw [bit_right, bit_right]; omega]; exact h2)
    have k3 := hx (c + 3) r hr (by rw [show bit h (c + 3) r = bit h c r + 3 * (h + 1) by rw [bit_right, bit_right, bit_right]; omega]; exact h3)
    refine ⟨c, f0.1, r, f0.2, .inl fun j hj => ?_⟩
    match j, hj with
    | 0, _ => exact k0 | 1, _ => exact k1 | 2, _ => exact k2 | 3, _ => exact k3
  · have k1 := hx (c + 1) (r + 1) (by omega) (by rw [show bit h (c + 1) (r + 1) = bit h c r + (h + 2) by rw [bit_right, bit_up]; omega]; exact h1)
    have f1 := hb.has k1
    have k2 := hx (c + 2) (r + 2) (by omega) (by rw [show bit h (c + 2) (r + 2) = bit h c r + 2 * (h + 2) by rw [bit_right, bit_right, bit_up, bit_up]; omega]; exact h2)
    have f2 := hb.has k2
    have k3 := hx (c + 3) (r + 3) (by omega) (by rw [show bit h (c + 3) (r + 3) = bit h c r + 3 * (h + 2) by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega]; exact h3)
    refine ⟨c, f0.1, r, f0.2, .inr (.inr (.inl fun j hj => ?_))⟩
    match j, hj with
    | 0, _ => exact k0 | 1, _ => exact k1 | 2, _ => exact k2 | 3, _ => exact k3
  · have spare : ∀ c', x.testBit (bit d c' d) = true → False := fun c' hc => by
      have := (hb.has (hx c' d (Nat.le_refl d) hc)).2; omega
    match r, hr, h0, h1, h2, h3, k0, f0 with
    | 0, _, _, h1, _, _, _, _ =>
      rw [show bit d c 0 + d = bit d c d by simp only [bit]; omega] at h1
      exact (spare _ h1).elim
    | 1, _, _, _, h2, _, _, _ =>
      rw [show bit d c 1 + 2 * d = bit d (c + 1) d by simp only [bit, Nat.add_mul]; omega] at h2
      exact (spare _ h2).elim
    | 2, _, _, _, _, h3, _, _ =>
      rw [show bit d c 2 + 3 * d = bit d (c + 2) d by simp only [bit, Nat.add_mul]; omega] at h3
      exact (spare _ h3).elim
    | r + 3, hr, _, h1, h2, h3, k0, f0 =>
      rw [show bit d c (r + 3) + d = bit d (c + 1) (r + 2) by rw [bit_right, bit_up, bit_up, bit_up]; omega] at h1
      rw [show bit d c (r + 3) + 2 * d = bit d (c + 2) (r + 1) by rw [bit_right, bit_right, bit_up, bit_up, bit_up]; omega] at h2
      rw [show bit d c (r + 3) + 3 * d = bit d (c + 3) r by rw [bit_right, bit_right, bit_right, bit_up, bit_up, bit_up]; omega] at h3
      refine ⟨c, f0.1, r, by omega, .inr (.inr (.inr fun j hj => ?_))⟩
      match j, hj with
      | 0, _ => exact k0
      | 1, _ => exact hx _ _ (by omega) h1
      | 2, _ => exact hx _ _ (by omega) h2
      | 3, _ => exact hx _ _ (by omega) h3

theorem four_of_disc {w h : Nat} {b : Board} {p : Player} {mine c r : Nat} (hb : Fits w h b)
    (hm : ∀ c r, r ≤ h → mine.testBit (bit h c r) = true → b.Has p c r) (hr : r ≤ h)
    (hw : (winning h mine).testBit (bit h c r) = true) (hd : b.Has p c r) : b.Four w h p := by
  have key : ∀ i, (mine ||| 2 ^ bit h c r).testBit i = true ↔
      mine.testBit i = true ∨ i = bit h c r := by
    intro i
    rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq]
    exact or_congr Iff.rfl eq_comm
  refine board_of_four (x := mine ||| 2 ^ bit h c r) hb ?_
    (four_of_winning hw (fun i hi => (key i).2 (.inl hi)) ((key _).2 (.inr rfl)))
  intro c' r' hr' hi
  rcases (key _).1 hi with hi | hi
  · exact hm _ _ hr' hi
  · obtain ⟨rfl, rfl⟩ := (bit_inj hr' hr).1 hi; exact hd

theorem testBit_column {h k c c' r : Nat} (hk : k ≤ h + 1) (hr : r ≤ h) :
    (column h k c).testBit (bit h c' r) = true ↔ c' = c ∧ r < k := by
  have : column h k c = (2 ^ k - 1) <<< (c * (h + 1)) := rfl
  rw [this, Nat.testBit_shiftLeft, Nat.testBit_two_pow_sub_one, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq]
  constructor
  · intro ⟨h1, h2⟩
    simp only [bit] at h1 h2
    have hc : c' = c := by
      rcases Nat.lt_trichotomy c' c with hlt | rfl | hgt
      · have := Nat.mul_le_mul_right (h + 1) (Nat.succ_le_of_lt hlt)
        simp only [Nat.succ_eq_add_one, Nat.add_mul] at this; omega
      · rfl
      · have := Nat.mul_le_mul_right (h + 1) (Nat.succ_le_of_lt hgt)
        simp only [Nat.succ_eq_add_one, Nat.add_mul] at this; omega
    subst hc; exact ⟨rfl, by omega⟩
  · rintro ⟨rfl, h2⟩; simp only [bit]; omega

theorem testBit_rows {h k w c r : Nat} (hk : k ≤ h + 1) (hr : r ≤ h) :
    (rows h k w).testBit (bit h c r) = true ↔ c < w ∧ r < k := by
  induction w with
  | zero => simp [rows]
  | succ w ih =>
    rw [rows, lor_eq, Nat.testBit_or, Bool.or_eq_true, ih, testBit_column hk hr]
    omega

theorem testBit_under {h c r c' s : Nat} (hr : r ≤ h) (hs : s ≤ h) :
    (under h (bit h c r)).testBit (bit h c' s) = true ↔ c' = c ∧ s < r := by
  have h1 : bit h c r % (h + 1) = r := by
    rw [bit, Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
  have h2 : bit h c r / (h + 1) = c := by
    rw [bit, Nat.mul_comm, Nat.mul_add_div (by omega), Nat.div_eq_of_lt (by omega), Nat.add_zero]
  unfold under
  change (column h (bit h c r % (h + 1)) (bit h c r / (h + 1))).testBit (bit h c' s) = true ↔ _
  rw [h1, h2, testBit_column (by omega) hs]

theorem testBit_allCols {w c : Nat} : (allCols w).testBit c = true ↔ c < w := by
  show (2 ^ w - 1).testBit c = true ↔ c < w
  rw [Nat.testBit_two_pow_sub_one, decide_eq_true_eq]

theorem testBit_colCells {h F w c r : Nat} (hr : r ≤ h) :
    (colCells h F w).testBit (bit h c r) = true ↔ c < w ∧ F.testBit c = true ∧ r < h := by
  induction w with
  | zero =>
    have e : colCells h F 0 = 0 := rfl
    rw [e]; simp
  | succ w ih =>
    have e : colCells h F (w + 1) = Bool.rec (colCells h F w) (colCells h F w ||| column h h w) (F.testBit w) := rfl
    rw [e]
    cases hFw : F.testBit w with
    | false =>
      dsimp only
      rw [ih]
      constructor
      · intro ⟨h1, h2, h3⟩; exact ⟨by omega, h2, h3⟩
      · intro ⟨h1, h2, h3⟩
        have hne : c ≠ w := fun e => by subst e; rw [hFw] at h2; simp at h2
        exact ⟨by omega, h2, h3⟩
    | true =>
      dsimp only
      rw [Nat.testBit_or, Bool.or_eq_true, ih, testBit_column (by omega) hr]
      constructor
      · rintro (⟨h1, h2, h3⟩ | ⟨rfl, h3⟩)
        · exact ⟨by omega, h2, h3⟩
        · exact ⟨by omega, hFw, h3⟩
      · rintro ⟨h1, h2, h3⟩
        by_cases e : c = w
        · subst e; exact .inr ⟨rfl, h3⟩
        · exact .inl ⟨by omega, h2, h3⟩

noncomputable def lowers (go n x : Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun x => x)
    (fun _ more x => x |. more ((x &. go) <<. 2)) n x

noncomputable def onTop (w h W nx : Nat) : Nat :=
  let go := rows h (Nat.sub h 2) w
  lowers (go ^. (go &. (W >>. 1))) (Nat.div (Nat.sub h 1) 2) nx

noncomputable def every (f : Nat → Bool) (n : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun s => Nat.beq s 0)
    (fun _ more s => pick (Nat.beq s 0) true <|
      both (f (Nat.log2 s)) (more (s ^. Nat.pow 2 (Nat.log2 s)))) n

theorem every_sound (f : Nat → Bool) :
    ∀ n s, every f n s = true → ∀ i, s.testBit i = true → f i = true := by
  intro n
  induction n with
  | zero =>
    intro s hs i hi
    have h0 : s = 0 := beq_iff.1 hs
    subst h0; simp at hi
  | succ n ih =>
    intro s hs i hi
    change pick (Nat.beq s 0) true (both (f (Nat.log2 s)) (every f n (s ^^^ 2 ^ Nat.log2 s))) = true at hs
    rw [pick_iff] at hs
    rcases hs with ⟨h0, _⟩ | ⟨hne, hrest⟩
    · have := beq_iff.1 h0; subst this; simp at hi
    · rw [both_iff] at hrest
      by_cases e : i = Nat.log2 s
      · subst e; exact hrest.1
      · apply ih _ hrest.2
        rw [Nat.testBit_xor, hi, Nat.testBit_two_pow, decide_eq_false (Ne.symm e)]
        rfl

noncomputable def mirrorOnto (h w : Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat) (fun _ y => y)
    (fun _ more x y => more (x >>. Nat.add h 1)
      ((y <<. Nat.add h 1) |. Nat.mod x (Nat.pow 2 (Nat.add h 1)))) w

noncomputable def mirrorMask (h w x : Nat) : Nat := mirrorOnto h w x 0

noncomputable def mirrorCols (w F : Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat) 0
    (fun c acc => Bool.rec acc (acc |. Nat.pow 2 (Nat.sub (Nat.sub w 1) c)) (Nat.testBit F c)) w

theorem not_four_empty {w h : Nat} {p : Player} : ¬Board.empty.Four w h p := by
  rintro ⟨c, _, r, _, h4 | h4 | h4 | h4⟩ <;>
    simpa [Board.Has, Board.empty] using h4 0 (by omega)

end LeanC4PL
