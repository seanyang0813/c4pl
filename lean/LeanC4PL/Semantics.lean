import LeanC4PL.Syntax

/-!
# LeanC4PL.Semantics

Denotational game semantics for `C4Lang`, defined directly in terms of `Connect4.Rules`:
- `OppBlocked w h F G b p`: compositional threat safety (frame-invariant & closed under union)
- `RegionHolds w h p F G tempo kappa b`: reactive game invariant defined by structural recursion
  on `emptiesIn h F b w`, supporting Separation Logic (`frame`), Linear Logic (`handoff`),
  mutual odd-parity swap (`exchange`), and both coinductive (`nu`) and inductive (`mu`) polarities
- `GoalMatches g p b` and `Valid g`
- Structural soundness theorems (`RegionHolds.congr`, `RegionHolds.weaken`, `frame_sound`,
  `handoff_sound`, `exchange_sound`, `valid_to_FirstWins`, `valid_to_SecondWins`, `valid_to_Draw`)
-/

namespace LeanC4PL

open Connect4

/-! ## Compositional Threat Safety (`OppBlocked`) -/

/-- No on-board line `(d, i) ∈ G` has all of its cells inside `F` occupied by `p.other`,
    unless `p` has already completed a 4-in-a-row on `b`. -/
def OppBlocked (w h : Nat) (F : Nat) (G : ThreatMask) (b : Board) (p : Player) : Prop :=
  ¬b.Four w h p →
  ∀ d i, G.Has h d i → (linesIn d (rows h h w)).testBit i = true →
    ∃ k, k < 4 ∧ ∃ c r, r ≤ h ∧ i + k * d = bit h c r ∧
      c < w ∧ F.testBit c = true ∧ ¬b.Has p.other c r

theorem OppBlocked.congr {w h F : Nat} {G : ThreatMask} {b b' : Board} {p : Player}
    (hb : OppBlocked w h F G b p)
    (hsame : ∀ c, c < w → F.testBit c = true → b' c = b c)
    (hmore : ∀ c r, b.Has p c r → b'.Has p c r) :
    OppBlocked w h F G b' p := by
  intro h4' d i hG hli
  have h4 : ¬b.Four w h p := fun k => h4' (four_mono_board hmore k)
  obtain ⟨k, hk, c, r, hr, e, hcw, hFc, hno⟩ := hb h4 d i hG hli
  refine ⟨k, hk, c, r, hr, e, hcw, hFc, ?_⟩
  unfold Board.Has at hno ⊢
  rwa [hsame c hcw hFc]

theorem OppBlocked.union {w h F1 F2 : Nat} {G1 G2 : ThreatMask} {b : Board} {p : Player}
    (h1 : OppBlocked w h F1 G1 b p) (h2 : OppBlocked w h F2 G2 b p) :
    OppBlocked w h (Nat.lor F1 F2) (G1.union G2) b p := by
  intro h4 d i hG hli
  have hmem : G1.Has h d i ∨ G2.Has h d i := by
    rcases hG with ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩ | ⟨rfl, hi⟩
    · simp only [ThreatMask.union, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hi
      exact hi.imp (fun k => .inl ⟨rfl, k⟩) (fun k => .inl ⟨rfl, k⟩)
    · simp only [ThreatMask.union, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hi
      exact hi.imp (fun k => .inr (.inl ⟨rfl, k⟩)) (fun k => .inr (.inl ⟨rfl, k⟩))
    · simp only [ThreatMask.union, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hi
      exact hi.imp (fun k => .inr (.inr (.inl ⟨rfl, k⟩))) (fun k => .inr (.inr (.inl ⟨rfl, k⟩)))
    · simp only [ThreatMask.union, lor_eq, Nat.testBit_or, Bool.or_eq_true] at hi
      exact hi.imp (fun k => .inr (.inr (.inr ⟨rfl, k⟩))) (fun k => .inr (.inr (.inr ⟨rfl, k⟩)))
  rcases hmem with hG1 | hG2
  · obtain ⟨k, hk, c, r, hr, e, hcw, hFc, hno⟩ := h1 h4 d i hG1 hli
    exact ⟨k, hk, c, r, hr, e, hcw, by rw [lor_eq, Nat.testBit_or, hFc]; rfl, hno⟩
  · obtain ⟨k, hk, c, r, hr, e, hcw, hFc, hno⟩ := h2 h4 d i hG2 hli
    exact ⟨k, hk, c, r, hr, e, hcw, by rw [lor_eq, Nat.testBit_or, hFc, Bool.or_true], hno⟩

theorem OppBlocked.subset {w h F F' : Nat} {G G' : ThreatMask} {b : Board} {p : Player}
    (hb : OppBlocked w h F G b p)
    (hF : ∀ c, c < w → F.testBit c = true → F'.testBit c = true)
    (hG : ∀ d i, G'.Has h d i → G.Has h d i) :
    OppBlocked w h F' G' b p := by
  intro h4 d i hi hli
  obtain ⟨k, hk, c, r, hr, e, hcw, hFc, hno⟩ := hb h4 d i (hG d i hi) hli
  exact ⟨k, hk, c, r, hr, e, hcw, hF c hcw hFc, hno⟩

/-- Whole-board safety: `OppBlocked` on `allCols w` and `ThreatMask.all w h` implies `¬b.Four w h p.other`. -/
theorem OppBlocked.not_four_opp {w h : Nat} {b : Board} {p : Player}
    (hf : Fits w h b) (h4p : ¬b.Four w h p)
    (hb : OppBlocked w h (allCols w) (ThreatMask.all w h) b p) :
    ¬b.Four w h p.other := by
  intro h4o
  obtain ⟨d, i, hd, h0, h1, h2, h3⟩ := line_of_board
    (P := fun idx => (rows h h w).testBit idx = true ∧ ∃ c r, r ≤ h ∧ idx = bit h c r ∧ b.Has p.other c r)
    (fun c r hh =>
      let ⟨hcw, hrh⟩ := hf.has hh
      ⟨(testBit_rows (by omega) (by omega)).2 ⟨hcw, hrh⟩, c, r, by omega, rfl, hh⟩) h4o
  have hli : (linesIn d (rows h h w)).testBit i = true :=
    testBit_linesIn.2 ⟨h0.1, h1.1, h2.1, h3.1⟩
  have hG : (ThreatMask.all w h).Has h d i := by
    rcases hd with rfl | rfl | rfl | rfl
    · exact .inl ⟨rfl, hli⟩
    · exact .inr (.inl ⟨rfl, hli⟩)
    · exact .inr (.inr (.inl ⟨rfl, hli⟩))
    · exact .inr (.inr (.inr ⟨rfl, hli⟩))
  obtain ⟨k, hk, c, r, hr, e, _, _, hno⟩ := hb h4p d i hG hli
  have hcell : ∃ c' r', r' ≤ h ∧ i + k * d = bit h c' r' ∧ b.Has p.other c' r' := by
    match k, hk with
    | 0, _ => simpa using h0.2
    | 1, _ => simpa using h1.2
    | 2, _ => exact h2.2
    | 3, _ => exact h3.2
  obtain ⟨c', r', hr', e', hh'⟩ := hcell
  have : bit h c r = bit h c' r' := e.symm.trans e'
  obtain ⟨rfl, rfl⟩ := (bit_inj hr hr').1 this
  exact hno hh'

/-! ## Reactive Game Semantics (`RegionHolds`) -/

def TempoKind.afterHandoff : TempoKind → TempoKind
  | .linear _ tout => .linear false tout
  | .swap => .linear false false

def TempoKind.afterSpill : TempoKind → TempoKind
  | .linear tin _ => .linear tin false
  | .swap => .linear false false

def TempoKind.canHandoff : TempoKind → Bool
  | .linear tin _ => tin
  | .swap => true

def TempoKind.canSpill : TempoKind → Bool
  | .linear _ tout => tout
  | .swap => true

def TempoKind.spillKappa : TempoKind → Polarity → Polarity
  | .swap, _ => .nu
  | .linear _ _, k => k

theorem emptiesIn_congr {h F w : Nat} {b b' : Board}
    (hsame : ∀ c, c < w → F.testBit c = true → b' c = b c) :
    emptiesIn h F b' w = emptiesIn h F b w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    simp only [emptiesIn, ih (fun c hc => hsame c (by omega))]
    cases hF : F.testBit w with
    | false => simp
    | true => simp [hsame w (by omega) hF]

theorem emptiesIn_pos_of_legal {w h F : Nat} {b : Board} {c : Nat}
    (hFc : F.testBit c = true) (hlc : b.Legal w h c) : 0 < emptiesIn h F b w := by
  have := emptiesIn_drop_mem (p := .first) hlc hFc
  omega

/-- Structural recursion on `n = emptiesIn h F b w` defining the reactive game semantics of region `F`. -/
def RegionHoldsFuel (w h : Nat) (p : Player) (F : Nat) (G : ThreatMask) :
    Nat → TempoKind → Polarity → Board → Prop
  | 0, tempo, kappa, b =>
      Fits w h b ∧
      OppBlocked w h F G b p ∧
      (kappa = .mu → tempo.canSpill = false → ¬b.Four w h p → False) ∧
      (tempo.canHandoff = true → ¬b.Four w h p → False)
  | n + 1, tempo, kappa, b =>
      Fits w h b ∧
      OppBlocked w h F G b p ∧
      (kappa = .mu → tempo.canSpill = false → ¬b.Four w h p →
        ∃ c, c < w ∧ F.testBit c = true ∧ (b c).length < h) ∧
      (tempo.canHandoff = true → ¬b.Four w h p →
        ∃ d, F.testBit d = true ∧ b.Legal w h d ∧
          ((b.drop p d).Four w h p ∨
           RegionHoldsFuel w h p F G n tempo.afterHandoff kappa (b.drop p d))) ∧
      (¬b.Four w h p → ∀ c, F.testBit c = true → b.Legal w h c →
        OppBlocked w h F G (b.drop p.other c) p ∧
        ((∃ d, F.testBit d = true ∧ (b.drop p.other c).Legal w h d ∧
            (((b.drop p.other c).drop p d).Four w h p ∨
             RegionHoldsFuel w h p F G (n - 1) tempo kappa ((b.drop p.other c).drop p d)))
          ∨
          (tempo.canSpill = true ∧
           RegionHoldsFuel w h p F G n tempo.afterSpill (tempo.spillKappa kappa) (b.drop p.other c))
          ∨
          ((∀ x, x < w → F.testBit x = true) ∧ n = 0 ∧ kappa = .nu)))

/-- Reactive game validity for region `F` on board `b`. -/
def RegionHolds (w h : Nat) (p : Player) (F : Nat) (G : ThreatMask)
    (tempo : TempoKind) (kappa : Polarity) (b : Board) : Prop :=
  RegionHoldsFuel w h p F G (emptiesIn h F b w) tempo kappa b

/-- Uniform constructor for `RegionHolds` supporting whole-board terminal draws (`emptiesIn = 0` after opponent's move). -/
theorem RegionHolds.mkFull {w h : Nat} {p : Player} {F : Nat} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hfits : Fits w h b)
    (hblocked : OppBlocked w h F G b p)
    (hwin_nonempty : kappa = .mu → tempo.canSpill = false → ¬b.Four w h p →
      ∃ c, c < w ∧ F.testBit c = true ∧ (b c).length < h)
    (hhandoff : tempo.canHandoff = true → ¬b.Four w h p →
      ∃ d, F.testBit d = true ∧ b.Legal w h d ∧
        ((b.drop p d).Four w h p ∨
         RegionHolds w h p F G tempo.afterHandoff kappa (b.drop p d)))
    (hopp : ¬b.Four w h p → ∀ c, F.testBit c = true → b.Legal w h c →
      OppBlocked w h F G (b.drop p.other c) p ∧
      ((∃ d, F.testBit d = true ∧ (b.drop p.other c).Legal w h d ∧
          (((b.drop p.other c).drop p d).Four w h p ∨
           RegionHolds w h p F G tempo kappa ((b.drop p.other c).drop p d)))
        ∨
        (tempo.canSpill = true ∧
         RegionHolds w h p F G tempo.afterSpill (tempo.spillKappa kappa) (b.drop p.other c))
        ∨
        ((∀ x, x < w → F.testBit x = true) ∧ emptiesIn h F (b.drop p.other c) w = 0 ∧ kappa = .nu))) :
    RegionHolds w h p F G tempo kappa b := by
  unfold RegionHolds
  cases hn : emptiesIn h F b w with
  | zero =>
    simp only [RegionHoldsFuel]
    refine ⟨hfits, hblocked, ?_, ?_⟩
    · intro hmu hns h4
      obtain ⟨c, hcw, hFc, hlt⟩ := hwin_nonempty hmu hns h4
      have := emptiesIn_pos_of_legal hFc ⟨hcw, hlt⟩
      omega
    · intro hcan h4
      obtain ⟨d, hFd, hld, _⟩ := hhandoff hcan h4
      have := emptiesIn_pos_of_legal hFd hld
      omega
  | succ n =>
    simp only [RegionHoldsFuel]
    refine ⟨hfits, hblocked, hwin_nonempty, ?_, ?_⟩
    · intro hcan h4
      obtain ⟨d, hFd, hld, hres⟩ := hhandoff hcan h4
      refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
      have e := emptiesIn_drop_mem (p := p) hld hFd
      have heq : emptiesIn h F (b.drop p d) w = n := by omega
      rwa [RegionHolds, heq] at hnext
    · intro h4 c hFc hlc
      obtain ⟨hbl1, hbr⟩ := hopp h4 c hFc hlc
      refine ⟨hbl1, ?_⟩
      rcases hbr with ⟨d, hFd, hld, hres⟩ | ⟨hsp, hnext⟩ | ⟨hfullF, hem0, hnu⟩
      · left
        refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        have e2 := emptiesIn_drop_mem (p := p) hld hFd
        have heq : emptiesIn h F ((b.drop p.other c).drop p d) w = n - 1 := by omega
        rwa [RegionHolds, heq] at hnext
      · right; left
        refine ⟨hsp, ?_⟩
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        have heq : emptiesIn h F (b.drop p.other c) w = n := by omega
        rwa [RegionHolds, heq] at hnext
      · right; right
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        exact ⟨hfullF, by omega, hnu⟩

/-- Uniform constructor for `RegionHolds` (abstracting over `emptiesIn h F b w = 0` vs `n + 1`). -/
theorem RegionHolds.mk {w h : Nat} {p : Player} {F : Nat} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hfits : Fits w h b)
    (hblocked : OppBlocked w h F G b p)
    (hwin_nonempty : kappa = .mu → tempo.canSpill = false → ¬b.Four w h p →
      ∃ c, c < w ∧ F.testBit c = true ∧ (b c).length < h)
    (hhandoff : tempo.canHandoff = true → ¬b.Four w h p →
      ∃ d, F.testBit d = true ∧ b.Legal w h d ∧
        ((b.drop p d).Four w h p ∨
         RegionHolds w h p F G tempo.afterHandoff kappa (b.drop p d)))
    (hopp : ¬b.Four w h p → ∀ c, F.testBit c = true → b.Legal w h c →
      OppBlocked w h F G (b.drop p.other c) p ∧
      ((∃ d, F.testBit d = true ∧ (b.drop p.other c).Legal w h d ∧
          (((b.drop p.other c).drop p d).Four w h p ∨
           RegionHolds w h p F G tempo kappa ((b.drop p.other c).drop p d)))
        ∨
        (tempo.canSpill = true ∧
         RegionHolds w h p F G tempo.afterSpill (tempo.spillKappa kappa) (b.drop p.other c)))) :
    RegionHolds w h p F G tempo kappa b :=
  RegionHolds.mkFull hfits hblocked hwin_nonempty hhandoff fun h4 c hFc hlc =>
    let ⟨hbl, hbr⟩ := hopp h4 c hFc hlc
    ⟨hbl, hbr.imp id .inl⟩

theorem RegionHolds.fits {w h F : Nat} {p : Player} {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b) : Fits w h b := by
  unfold RegionHolds at hr
  cases hn : emptiesIn h F b w <;> rw [hn, RegionHoldsFuel] at hr <;> exact hr.1

theorem RegionHolds.blocked {w h F : Nat} {p : Player} {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b) : OppBlocked w h F G b p := by
  unfold RegionHolds at hr
  cases hn : emptiesIn h F b w <;> rw [hn, RegionHoldsFuel] at hr <;> exact hr.2.1

theorem RegionHolds.win_nonempty {w h F : Nat} {p : Player} {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b)
    (hmu : kappa = .mu) (hns : tempo.canSpill = false) (h4 : ¬b.Four w h p) :
    ∃ c, c < w ∧ F.testBit c = true ∧ (b c).length < h := by
  unfold RegionHolds at hr
  cases hn : emptiesIn h F b w with
  | zero => rw [hn, RegionHoldsFuel] at hr; exact (hr.2.2.1 hmu hns h4).elim
  | succ n => rw [hn, RegionHoldsFuel] at hr; exact hr.2.2.1 hmu hns h4

theorem RegionHolds.handoff_step {w h F : Nat} {p : Player} {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b)
    (hcan : tempo.canHandoff = true) (h4 : ¬b.Four w h p) :
    ∃ d, F.testBit d = true ∧ b.Legal w h d ∧
      ((b.drop p d).Four w h p ∨ RegionHolds w h p F G tempo.afterHandoff kappa (b.drop p d)) := by
  unfold RegionHolds at hr
  cases hn : emptiesIn h F b w with
  | zero => rw [hn, RegionHoldsFuel] at hr; exact (hr.2.2.2 hcan h4).elim
  | succ n =>
    rw [hn, RegionHoldsFuel] at hr
    obtain ⟨d, hFd, hld, hres⟩ := hr.2.2.2.1 hcan h4
    refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
    have e := emptiesIn_drop_mem (p := p) hld hFd
    have heq : emptiesIn h F (b.drop p d) w = n := by omega
    rw [RegionHolds, heq]; exact hnext

theorem RegionHolds.opp_step {w h F : Nat} {p : Player} {G : ThreatMask} {tempo : TempoKind} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b) (h4 : ¬b.Four w h p)
    {c : Nat} (hFc : F.testBit c = true) (hlc : b.Legal w h c) :
    OppBlocked w h F G (b.drop p.other c) p ∧
    ((∃ d, F.testBit d = true ∧ (b.drop p.other c).Legal w h d ∧
        (((b.drop p.other c).drop p d).Four w h p ∨
         RegionHolds w h p F G tempo kappa ((b.drop p.other c).drop p d)))
      ∨
      (tempo.canSpill = true ∧
       RegionHolds w h p F G tempo.afterSpill (tempo.spillKappa kappa) (b.drop p.other c))
      ∨
      ((∀ x, x < w → F.testBit x = true) ∧ emptiesIn h F (b.drop p.other c) w = 0 ∧ kappa = .nu)) := by
  have hpos := emptiesIn_pos_of_legal hFc hlc
  unfold RegionHolds at hr
  cases hn : emptiesIn h F b w with
  | zero => omega
  | succ n =>
    rw [hn, RegionHoldsFuel] at hr
    obtain ⟨hbl1, hbr⟩ := hr.2.2.2.2 h4 c hFc hlc
    refine ⟨hbl1, ?_⟩
    rcases hbr with ⟨d, hFd, hld, hres⟩ | ⟨hsp, hnext⟩ | ⟨hfullF, hn0, hnu⟩
    · left
      refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
      have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
      have e2 := emptiesIn_drop_mem (p := p) hld hFd
      have heq : emptiesIn h F ((b.drop p.other c).drop p d) w = n - 1 := by omega
      rw [RegionHolds, heq]; exact hnext
    · right; left
      refine ⟨hsp, ?_⟩
      have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
      have heq : emptiesIn h F (b.drop p.other c) w = n := by omega
      rw [RegionHolds, heq]; exact hnext
    · right; right
      have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
      exact ⟨hfullF, by omega, hnu⟩

/-! ## Frame Invariance & Weakening -/

theorem RegionHolds.congr {w h F : Nat} {p : Player} {G : ThreatMask} :
    ∀ (n : Nat) (tempo : TempoKind) (kappa : Polarity) (b b' : Board),
      emptiesIn h F b w = n →
      RegionHolds w h p F G tempo kappa b →
      Fits w h b' →
      (∀ c, c < w → F.testBit c = true → b' c = b c) →
      (∀ c r, b.Has p c r → b'.Has p c r) →
      RegionHolds w h p F G tempo kappa b' := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro tempo kappa b b' hn hr hfits' hsame hmore
    refine RegionHolds.mkFull hfits' (hr.blocked.congr hsame hmore) ?_ ?_ ?_
    · intro hmu hns h4'
      have h4 : ¬b.Four w h p := fun k => h4' (four_mono_board hmore k)
      obtain ⟨c, hcw, hFc, hlt⟩ := hr.win_nonempty hmu hns h4
      exact ⟨c, hcw, hFc, by rw [hsame c hcw hFc]; exact hlt⟩
    · intro hcan h4'
      have h4 : ¬b.Four w h p := fun k => h4' (four_mono_board hmore k)
      obtain ⟨d, hFd, hld, hres⟩ := hr.handoff_step hcan h4
      have hld' : b'.Legal w h d := ⟨hld.1, by rw [hsame d hld.1 hFd]; exact hld.2⟩
      refine ⟨d, hFd, hld', ?_⟩
      have hmore' : ∀ c r, (b.drop p d).Has p c r → (b'.drop p d).Has p c r := by
        intro c r hh
        rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
        · exact has_drop.2 (.inl (hmore c r hh))
        · exact has_drop.2 (.inr ⟨rfl, rfl, by rw [hsame c hld.1 hFd]⟩)
      rcases hres with hwin | hnext
      · exact .inl (four_mono_board hmore' hwin)
      · have e := emptiesIn_drop_mem (p := p) hld hFd
        refine .inr (ih _ (by omega) _ _ _ _ rfl hnext (hfits'.drop hld') ?_ hmore')
        intro c hcw hFc
        by_cases ec : c = d
        · subst ec; simp [board_drop_same, hsame c hcw hFc]
        · rw [board_drop_ne _ _ ec, board_drop_ne _ _ ec, hsame c hcw hFc]
    · intro h4' c hFc hlc'
      have h4 : ¬b.Four w h p := fun k => h4' (four_mono_board hmore k)
      have hlc : b.Legal w h c := ⟨hlc'.1, by rw [← hsame c hlc'.1 hFc]; exact hlc'.2⟩
      obtain ⟨hbl1, hbr⟩ := hr.opp_step h4 hFc hlc
      have hsame1 : ∀ x, x < w → F.testBit x = true → (b'.drop p.other c) x = (b.drop p.other c) x := by
        intro x hxw hFx
        by_cases e : x = c
        · subst e; simp [board_drop_same, hsame x hxw hFx]
        · rw [board_drop_ne _ _ e, board_drop_ne _ _ e, hsame x hxw hFx]
      have hmore1 : ∀ x r, (b.drop p.other c).Has p x r → (b'.drop p.other c).Has p x r := by
        intro x r hh
        rcases has_drop.1 hh with hh | ⟨heq, _, _⟩
        · exact has_drop.2 (.inl (hmore x r hh))
        · exact absurd heq (player_ne_other p)
      refine ⟨hbl1.congr hsame1 hmore1, ?_⟩
      rcases hbr with ⟨d, hFd, hld, hres⟩ | ⟨hsp, hnext⟩ | ⟨hfullF, hem0, hnu⟩
      · left
        have hld' : (b'.drop p.other c).Legal w h d := ⟨hld.1, by rw [hsame1 d hld.1 hFd]; exact hld.2⟩
        refine ⟨d, hFd, hld', ?_⟩
        have hmore2 : ∀ x r, ((b.drop p.other c).drop p d).Has p x r →
            ((b'.drop p.other c).drop p d).Has p x r := by
          intro x r hh
          rcases has_drop.1 hh with hh | ⟨_, rfl, rfl⟩
          · exact has_drop.2 (.inl (hmore1 x r hh))
          · exact has_drop.2 (.inr ⟨rfl, rfl, by rw [hsame1 x hld.1 hFd]⟩)
        rcases hres with hwin | hnext
        · exact .inl (four_mono_board hmore2 hwin)
        · have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (p := p) hld hFd
          refine .inr (ih _ (by omega) _ _ _ _ rfl hnext ((hfits'.drop hlc').drop hld') ?_ hmore2)
          intro x hxw hFx
          by_cases e : x = d
          · subst e; simp [board_drop_same, hsame1 x hxw hFx]
          · rw [board_drop_ne _ _ e, board_drop_ne _ _ e, hsame1 x hxw hFx]
      · right; left
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        exact ⟨hsp, ih _ (by omega) _ _ _ _ rfl hnext (hfits'.drop hlc') hsame1 hmore1⟩
      · right; right
        exact ⟨hfullF, by rw [emptiesIn_congr hsame1]; exact hem0, hnu⟩

theorem RegionHolds.weaken {w h F : Nat} {p : Player} {G G' : ThreatMask}
    (hG : ∀ d i, G'.Has h d i → G.Has h d i) :
    ∀ (n : Nat) (tempo : TempoKind) (kappa kappa' : Polarity) (b : Board),
      emptiesIn h F b w = n →
      RegionHolds w h p F G tempo kappa b →
      kappa.ge kappa' = true →
      RegionHolds w h p F G' tempo kappa' b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro tempo kappa kappa' b hn hr hk
    refine RegionHolds.mkFull hr.fits (hr.blocked.subset (fun _ _ h => h) hG) ?_ ?_ ?_
    · intro hmu hns h4
      have hkm : kappa = .mu := by cases kappa <;> cases kappa' <;> simp [Polarity.ge] at hk hmu ⊢
      exact hr.win_nonempty hkm hns h4
    · intro hcan h4
      obtain ⟨d, hFd, hld, hres⟩ := hr.handoff_step hcan h4
      refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
      have e := emptiesIn_drop_mem (p := p) hld hFd
      exact ih _ (by omega) _ _ _ _ rfl hnext hk
    · intro h4 c hFc hlc
      obtain ⟨hbl1, hbr⟩ := hr.opp_step h4 hFc hlc
      refine ⟨hbl1.subset (fun _ _ h => h) hG, ?_⟩
      rcases hbr with ⟨d, hFd, hld, hres⟩ | ⟨hsp, hnext⟩ | ⟨hfullF, hem0, hnu⟩
      · left
        refine ⟨d, hFd, hld, hres.imp id fun hnext => ?_⟩
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        have e2 := emptiesIn_drop_mem (p := p) hld hFd
        exact ih _ (by omega) _ _ _ _ rfl hnext hk
      · right; left
        have e1 := emptiesIn_drop_mem (p := p.other) hlc hFc
        refine ⟨hsp, ih _ (by omega) _ _ _ _ rfl hnext ?_⟩
        cases tempo <;> simp [TempoKind.spillKappa, Polarity.ge] at hk ⊢
        exact hk
      · right; right
        have hknu' : kappa' = .nu := by subst hnu; cases kappa' <;> simp [Polarity.ge] at hk ⊢
        exact ⟨hfullF, hem0, hknu'⟩

theorem RegionHolds.congr' {w h F : Nat} {p : Player} {G : ThreatMask}
    {tempo : TempoKind} {kappa : Polarity} {b b' : Board}
    (hr : RegionHolds w h p F G tempo kappa b)
    (hfits' : Fits w h b')
    (hsame : ∀ c, c < w → F.testBit c = true → b' c = b c)
    (hmore : ∀ c r, b.Has p c r → b'.Has p c r) :
    RegionHolds w h p F G tempo kappa b' :=
  RegionHolds.congr _ tempo kappa b b' rfl hr hfits' hsame hmore

theorem RegionHolds.weaken' {w h F : Nat} {p : Player} {G G' : ThreatMask}
    {tempo : TempoKind} {kappa kappa' : Polarity} {b : Board}
    (hr : RegionHolds w h p F G tempo kappa b)
    (hG : ∀ d i, G'.Has h d i → G.Has h d i)
    (hk : kappa.ge kappa' = true) :
    RegionHolds w h p F G' tempo kappa' b :=
  RegionHolds.weaken hG _ tempo kappa kappa' b rfl hr hk

/-! ## Separation Logic Frame Rule (`*`) -/

private theorem disj_bit {F1 F2 : Nat} (hdisj : F1 &&& F2 = 0) {c : Nat} (hc1 : F1.testBit c = true) :
    F2.testBit c = false := by
  rw [Bool.eq_false_iff]; intro hc2
  have : (F1 &&& F2).testBit c = true := by rw [Nat.testBit_and, hc1, hc2]; rfl
  rw [hdisj] at this; simp at this

private theorem disj_bit_symm {F1 F2 : Nat} (hdisj : F1 &&& F2 = 0) {c : Nat} (hc2 : F2.testBit c = true) :
    F1.testBit c = false := by
  rw [Bool.eq_false_iff]; intro hc1
  have := disj_bit hdisj hc1
  rw [hc2] at this; simp at this

private theorem not_full_of_disj_ne {w F1 F2 : Nat} (hdisj : F1 &&& F2 = 0)
    (hne : ∃ x, x < w ∧ F2.testBit x = true) (hfull : ∀ x, x < w → F1.testBit x = true) : False := by
  obtain ⟨x, hxw, h2⟩ := hne
  have := disj_bit hdisj (hfull x hxw)
  rw [h2] at this; cases this

private theorem not_full_of_disj_ne_symm {w F1 F2 : Nat} (hdisj : F1 &&& F2 = 0)
    (hne : ∃ x, x < w ∧ F1.testBit x = true) (hfull : ∀ x, x < w → F2.testBit x = true) : False := by
  obtain ⟨x, hxw, h1⟩ := hne
  have := disj_bit hdisj h1
  rw [hfull x hxw] at this; cases this

/-- Separation-Logic Frame Rule (`frame_sound`):
    Disjoint footprints `F1 &&& F2 = 0` with `tout = false` compose under `nu * nu → nu` and `mu * nu → mu`. -/
theorem frame_sound {w h F1 F2 : Nat} {p : Player} {G1 G2 : ThreatMask}
    {k1 k2 : Polarity} (hdisj : F1 &&& F2 = 0)
    (hF1_ne : ∃ x, x < w ∧ F1.testBit x = true) (hF2_ne : ∃ x, x < w ∧ F2.testBit x = true) :
    ∀ (n : Nat) (b : Board),
      emptiesIn h (Nat.lor F1 F2) b w = n →
      RegionHolds w h p F1 G1 (.linear false false) k1 b →
      RegionHolds w h p F2 G2 (.linear false false) k2 b →
      RegionHolds w h p (Nat.lor F1 F2) (G1.union G2) (.linear false false) (k1.join k2) b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b hn h1 h2
    refine RegionHolds.mk h1.fits (h1.blocked.union h2.blocked) ?_
      (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
    · intro hmu _ h4
      have hk : k1 = .mu ∨ k2 = .mu := by cases k1 <;> cases k2 <;> simp [Polarity.join] at hmu ⊢
      rcases hk with rfl | rfl
      · obtain ⟨c, hcw, hFc, hlt⟩ := h1.win_nonempty rfl rfl h4
        exact ⟨c, hcw, by rw [lor_eq, Nat.testBit_or, hFc]; rfl, hlt⟩
      · obtain ⟨c, hcw, hFc, hlt⟩ := h2.win_nonempty rfl rfl h4
        exact ⟨c, hcw, by rw [lor_eq, Nat.testBit_or, hFc, Bool.or_true], hlt⟩
    · intro h4 c hFc hlc
      have hFc' : F1.testBit c = true ∨ F2.testBit c = true := by
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at hFc; exact hFc
      rcases hFc' with hFc1 | hFc2
      · have hFc2 := disj_bit hdisj hFc1
        obtain ⟨hbl1', hbr⟩ := h1.opp_step h4 hFc1 hlc
        have hbl2' := h2.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd1, hld, hres⟩ | ⟨hsp, _⟩ | ⟨hfull1, _, _⟩
        · left
          have hFd2 := disj_bit hdisj hFd1
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd1]; rfl
          refine ⟨d, hFd, hld, hres.imp id fun h1' => ?_⟩
          have h2' := h2.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc2] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd2] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · simp [TempoKind.canSpill] at hsp
        · exact (not_full_of_disj_ne hdisj hF2_ne hfull1).elim
      · have hFc1 := disj_bit_symm hdisj hFc2
        obtain ⟨hbl2', hbr⟩ := h2.opp_step h4 hFc2 hlc
        have hbl1' := h1.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd2, hld, hres⟩ | ⟨hsp, _⟩ | ⟨hfull2, _, _⟩
        · left
          have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres.imp id fun h2' => ?_⟩
          have h1' := h1.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc1] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd1] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · simp [TempoKind.canSpill] at hsp
        · exact (not_full_of_disj_ne_symm hdisj hF1_ne hfull2).elim

/-! ## Linear Logic Tempo Handoff (`-o`) -/

theorem frame_right_spill {w h F1 F2 : Nat} {p : Player} {G1 G2 : ThreatMask}
    {tout : Bool} {k1 k2 : Polarity} (hdisj : F1 &&& F2 = 0)
    (hF1_ne : ∃ x, x < w ∧ F1.testBit x = true) (hF2_ne : ∃ x, x < w ∧ F2.testBit x = true) :
    ∀ (n : Nat) (b : Board),
      emptiesIn h (Nat.lor F1 F2) b w = n →
      RegionHolds w h p F1 G1 (.linear false false) k1 b →
      RegionHolds w h p F2 G2 (.linear false tout) k2 b →
      RegionHolds w h p (Nat.lor F1 F2) (G1.union G2) (.linear false tout) (k1.join k2) b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b hn h1 h2
    cases tout with
    | false => exact frame_sound hdisj hF1_ne hF2_ne n b hn h1 h2
    | true =>
      refine RegionHolds.mk h1.fits (h1.blocked.union h2.blocked)
        (fun _ hns => by simp [TempoKind.canSpill] at hns)
        (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
      intro h4 c hFc hlc
      have hFc' : F1.testBit c = true ∨ F2.testBit c = true := by
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at hFc; exact hFc
      rcases hFc' with hFc1 | hFc2
      · have hFc2 := disj_bit hdisj hFc1
        obtain ⟨hbl1', hbr⟩ := h1.opp_step h4 hFc1 hlc
        have hbl2' := h2.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd1, hld, hres⟩ | ⟨hsp, _⟩ | ⟨hfull1, _, _⟩
        · left
          have hFd2 := disj_bit hdisj hFd1
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd1]; rfl
          refine ⟨d, hFd, hld, hres.imp id fun h1' => ?_⟩
          have h2' := h2.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc2] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd2] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · simp [TempoKind.canSpill] at hsp
        · exact (not_full_of_disj_ne hdisj hF2_ne hfull1).elim
      · have hFc1 := disj_bit_symm hdisj hFc2
        obtain ⟨hbl2', hbr⟩ := h2.opp_step h4 hFc2 hlc
        have hbl1' := h1.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd2, hld, hres⟩ | ⟨_, h2'⟩ | ⟨hfull2, _, _⟩
        · left
          have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres.imp id fun h2' => ?_⟩
          have h1' := h1.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc1] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd1] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · right
          have h1' := h1.congr' (h1.fits.drop (p := p.other) hlc)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          exact ⟨rfl, frame_sound hdisj hF1_ne hF2_ne _ _ rfl h1' h2'⟩
        · exact (not_full_of_disj_ne_symm hdisj hF1_ne hfull2).elim

/-- Linear Logic Tempo Handoff (`handoff_sound`):
    Routes `e1`'s outgoing spill (`0 -> 1`) into `e2`'s linear absorber (`1 -> tout2`). -/
theorem handoff_sound {w h F1 F2 : Nat} {p : Player} {G1 G2 : ThreatMask}
    {k1 k2 : Polarity} (hdisj : F1 &&& F2 = 0)
    (hF1_ne : ∃ x, x < w ∧ F1.testBit x = true) (hF2_ne : ∃ x, x < w ∧ F2.testBit x = true) :
    ∀ (n : Nat) (tout2 : Bool) (b : Board),
      emptiesIn h (Nat.lor F1 F2) b w = n →
      RegionHolds w h p F1 G1 (.linear false true) k1 b →
      RegionHolds w h p F2 G2 (.linear true tout2) k2 b →
      RegionHolds w h p (Nat.lor F1 F2) (G1.union G2) (.linear false tout2) (k1.join k2) b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro tout2 b hn h1 h2
    refine RegionHolds.mk h1.fits (h1.blocked.union h2.blocked) ?_
      (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
    · intro _ _ h4
      obtain ⟨d, hFd2, hld, _⟩ := h2.handoff_step rfl h4
      exact ⟨d, hld.1, by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true], hld.2⟩
    · intro h4 c hFc hlc
      have hFc' : F1.testBit c = true ∨ F2.testBit c = true := by
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at hFc; exact hFc
      rcases hFc' with hFc1 | hFc2
      · have hFc2 := disj_bit hdisj hFc1
        obtain ⟨hbl1', hbr⟩ := h1.opp_step h4 hFc1 hlc
        have hbl2' := h2.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd1, hld, hres⟩ | ⟨_, h1_sp⟩ | ⟨hfull1, _, _⟩
        · left
          have hFd2 := disj_bit hdisj hFd1
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd1]; rfl
          refine ⟨d, hFd, hld, hres.imp id fun h1' => ?_⟩
          have h2' := h2.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc2] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd2] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) tout2 _ rfl h1' h2'
        · left
          have h2_1 := h2.congr' (h1.fits.drop (p := p.other) hlc)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          obtain ⟨d, hFd2, hld, hres2⟩ := h2_1.handoff_step rfl (not_four_drop (player_ne_other p) h4)
          have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres2.imp id fun h2' => ?_⟩
          have h1'' := h1_sp.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFd1] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          exact frame_right_spill hdisj hF1_ne hF2_ne _ _ rfl h1'' h2'
        · exact (not_full_of_disj_ne hdisj hF2_ne hfull1).elim
      · have hFc1 := disj_bit_symm hdisj hFc2
        obtain ⟨hbl2', hbr⟩ := h2.opp_step h4 hFc2 hlc
        have hbl1' := h1.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', ?_⟩
        rcases hbr with ⟨d, hFd2, hld, hres⟩ | ⟨hsp2, h2_sp⟩ | ⟨hfull2, _, _⟩
        · left
          have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres.imp id fun h2' => ?_⟩
          have h1' := h1.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc1] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd1] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) tout2 _ rfl h1' h2'
        · right
          refine ⟨hsp2, ?_⟩
          have h1' := h1.congr' (h1.fits.drop (p := p.other) hlc)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          exact ih _ (by omega) false _ rfl h1' h2_sp
        · exact (not_full_of_disj_ne_symm hdisj hF1_ne hfull2).elim

/-! ## Mutual Odd-Parity Exchange (`exchange_sound`) -/

/-- Mutual Odd-Parity Exchange (`exchange_sound`):
    Two disjoint `swap` regions (`1 ↔ 1`) absorb each other's spill, yielding `0 -> 0`
    with polarity `k1.meet k2`. -/
theorem exchange_sound {w h F1 F2 : Nat} {p : Player} {G1 G2 : ThreatMask}
    {k1 k2 : Polarity} (hdisj : F1 &&& F2 = 0)
    (hF1_ne : ∃ x, x < w ∧ F1.testBit x = true) (hF2_ne : ∃ x, x < w ∧ F2.testBit x = true) :
    ∀ (n : Nat) (b : Board),
      emptiesIn h (Nat.lor F1 F2) b w = n →
      RegionHolds w h p F1 G1 .swap k1 b →
      RegionHolds w h p F2 G2 .swap k2 b →
      RegionHolds w h p (Nat.lor F1 F2) (G1.union G2) (.linear false false) (k1.meet k2) b := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro b hn h1 h2
    refine RegionHolds.mk h1.fits (h1.blocked.union h2.blocked) ?_
      (fun hc => by simp [TempoKind.canHandoff] at hc) ?_
    · intro _ _ h4
      obtain ⟨d, hFd1, hld, _⟩ := h1.handoff_step rfl h4
      exact ⟨d, hld.1, by rw [lor_eq, Nat.testBit_or, hFd1]; rfl, hld.2⟩
    · intro h4 c hFc hlc
      have hFc' : F1.testBit c = true ∨ F2.testBit c = true := by
        rw [lor_eq, Nat.testBit_or, Bool.or_eq_true] at hFc; exact hFc
      rcases hFc' with hFc1 | hFc2
      · have hFc2 := disj_bit hdisj hFc1
        obtain ⟨hbl1', hbr⟩ := h1.opp_step h4 hFc1 hlc
        have hbl2' := h2.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', .inl ?_⟩
        rcases hbr with ⟨d, hFd1, hld, hres⟩ | ⟨_, h1_sp⟩ | ⟨hfull1, _, _⟩
        · have hFd2 := disj_bit hdisj hFd1
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd1]; rfl
          refine ⟨d, hFd, hld, hres.imp id fun h1' => ?_⟩
          have h2' := h2.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc2] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd2] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · have h2_1 := h2.congr' (h1.fits.drop (p := p.other) hlc)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc2] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          obtain ⟨d, hFd2, hld, hres2⟩ := h2_1.handoff_step rfl (not_four_drop (player_ne_other p) h4)
          have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres2.imp id fun h2' => ?_⟩
          have h1'' := h1_sp.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFd1] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          have hfr := frame_sound hdisj hF1_ne hF2_ne _ _ rfl h1'' h2'
          exact hfr.weaken' (fun _ _ h => h) (by cases k1 <;> cases k2 <;> rfl)
        · exact (not_full_of_disj_ne hdisj hF2_ne hfull1).elim
      · have hFc1 := disj_bit_symm hdisj hFc2
        obtain ⟨hbl2', hbr⟩ := h2.opp_step h4 hFc2 hlc
        have hbl1' := h1.blocked.congr (b' := b.drop p.other c)
          (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
          (fun x r hh => has_drop.2 (.inl hh))
        refine ⟨hbl1'.union hbl2', .inl ?_⟩
        rcases hbr with ⟨d, hFd2, hld, hres⟩ | ⟨_, h2_sp⟩ | ⟨hfull2, _, _⟩
        · have hFd1 := disj_bit_symm hdisj hFd2
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd2, Bool.or_true]
          refine ⟨d, hFd, hld, hres.imp id fun h2' => ?_⟩
          have h1' := h1.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => by
              have hne1 : x ≠ c := fun e => by subst e; rw [hFc1] at hFx; simp at hFx
              have hne2 : x ≠ d := fun e => by subst e; rw [hFd1] at hFx; simp at hFx
              rw [board_drop_ne _ _ hne2, board_drop_ne _ _ hne1])
            (fun x r hh => has_mine.2 (.inl hh))
          have e1 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p.other) hlc hFc
          have e2 := emptiesIn_drop_mem (F := Nat.lor F1 F2) (p := p) hld hFd
          exact ih _ (by omega) _ rfl h1' h2'
        · have h1_1 := h1.congr' (h1.fits.drop (p := p.other) hlc)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFc1] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          obtain ⟨d, hFd1, hld, hres1⟩ := h1_1.handoff_step rfl (not_four_drop (player_ne_other p) h4)
          have hFd2 := disj_bit hdisj hFd1
          have hFd : (Nat.lor F1 F2).testBit d = true := by rw [lor_eq, Nat.testBit_or, hFd1]; rfl
          refine ⟨d, hFd, hld, hres1.imp id fun h1' => ?_⟩
          have h2'' := h2_sp.congr' ((h1.fits.drop (p := p.other) hlc).drop (p := p) hld)
            (fun x _ hFx => board_drop_ne _ _ (fun e => by subst e; rw [hFd2] at hFx; simp at hFx))
            (fun x r hh => has_drop.2 (.inl hh))
          have hfr := frame_sound hdisj hF1_ne hF2_ne _ _ rfl h1' h2''
          exact hfr.weaken' (fun _ _ h => h) (by cases k1 <;> cases k2 <;> rfl)
        · exact (not_full_of_disj_ne_symm hdisj hF1_ne hfull2).elim

/-! ## Bridge from `RegionHolds` to `Connect4.Rules` (`FirstWins`, `SecondWins`, `Draw`) -/

theorem RegionHolds.to_holds {w h : Nat} {p : Player} {kappa : Polarity} {b : Board}
    (hr : RegionHolds w h p (allCols w) (ThreatMask.all w h) (.linear false false) kappa b)
    (h4 : ¬b.Four w h p) :
    Holds w h (kappa == .mu) p b := by
  have aux : ∀ (n : Nat) (b : Board), empties h b w = n →
      RegionHolds w h p (allCols w) (ThreatMask.all w h) (.linear false false) kappa b →
      ¬b.Four w h p → Holds w h (kappa == .mu) p b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hn hr h4
      apply Holds.step
      · intro hwin
        have hmu : kappa = .mu := by cases kappa <;> simp at hwin ⊢
        obtain ⟨c, hcw, _, hlt⟩ := hr.win_nonempty hmu rfl h4
        exact ⟨c, hcw, hlt⟩
      · intro c hlc
        have hFc : (allCols w).testBit c = true := testBit_allCols.2 hlc.1
        obtain ⟨hbl1, hbr⟩ := hr.opp_step h4 hFc hlc
        have hno4 : ¬(b.drop p.other c).Four w h p.other :=
          hbl1.not_four_opp (hr.fits.drop hlc) (not_four_drop (player_ne_other p) h4)
        refine ⟨hno4, ?_⟩
        rcases hbr with ⟨d, _, hld, hres⟩ | ⟨hsp, _⟩ | ⟨_, hem0, hnu⟩
        · refine .inr ⟨d, hld, ?_⟩
          by_cases k4 : ((b.drop p.other c).drop p d).Four w h p
          · exact .inl k4
          · rcases hres with hwin | hnext
            · exact .inl hwin
            · have e1 := empties_drop (p := p.other) hlc
              have e2 := empties_drop (p := p) hld
              exact .inr (ih _ (by omega) _ rfl hnext k4)
        · simp [TempoKind.canSpill] at hsp
        · left
          refine ⟨by rw [hnu]; rfl, fun d hld => ?_⟩
          have hpos := emptiesIn_pos_of_legal (F := allCols w) (testBit_allCols.2 hld.1) hld
          omega
  exact aux _ b rfl hr h4

structure GoalMatches (g : Goal) (p : Player) (b : Board) : Prop where
  fits : Fits g.w g.h b
  mine : ∀ c r, r ≤ g.h → g.mine0.testBit (bit g.h c r) = true → b.Has p c r
  opp : ∀ c r, c < g.w → g.footprint.testBit c = true → b.Has p.other c r →
    g.opp0.testBit (bit g.h c r) = true
  next : ∀ c r, r ≤ g.h → c < g.w → g.footprint.testBit c = true →
    (g.next0.testBit (bit g.h c r) = true ↔ r = (b c).length)
  not_four : ¬b.Four g.w g.h p

/-- Semantic validity of a `Goal`. -/
def Valid (g : Goal) : Prop :=
  ∀ (p : Player) (b : Board), GoalMatches g p b →
    RegionHolds g.w g.h p g.footprint g.threats g.tempo g.kappa b

def firstGoal (w h c : Nat) (kappa : Polarity) : Goal :=
  let m := landing h (rows h 1 w) c
  let nx := after (rows h 1 w) m
  { w, h, mine0 := m, opp0 := 0, next0 := nx,
    footprint := allCols w, threats := ThreatMask.all w h,
    tempo := .linear false false, kappa }

def secondGoal (w h : Nat) (kappa : Polarity) : Goal :=
  { w, h, mine0 := 0, opp0 := 0, next0 := rows h 1 w,
    footprint := allCols w, threats := ThreatMask.all w h,
    tempo := .linear false false, kappa }

theorem goalMatches_second (w h : Nat) (p : Player) (kappa : Polarity) :
    GoalMatches (secondGoal w h kappa) p .empty where
  fits := fits_empty w h
  mine _ _ _ hi := by simp [secondGoal] at hi
  opp _ _ _ _ hh := by simp [Board.Has, Board.empty] at hh
  next c r hr hcw _ := by
    simp only [secondGoal] at hr hcw ⊢
    rw [testBit_rows (by omega) hr]
    simp only [Board.empty, List.length_nil]
    omega
  not_four := not_four_empty

theorem goalMatches_first {w h c : Nat} (hc : c < w) (hh : 0 < h) (kappa : Polarity) :
    GoalMatches (firstGoal w h c kappa) .first (Board.empty.drop .first c) := by
  have hl : Board.empty.Legal w h c := ⟨hc, by simp [Board.empty, hh]⟩
  have hland : ∀ c' r, r ≤ h → ((landing h (rows h 1 w) c).testBit (bit h c' r) = true ↔ c' = c ∧ r = 0) := by
    intro c' r hr
    rw [landing, land_eq, Nat.testBit_and, Bool.and_eq_true, testBit_rows (by omega) hr,
      testBit_column (by omega) hr]
    constructor
    · rintro ⟨⟨_, h1⟩, rfl, _⟩; exact ⟨rfl, by omega⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨⟨hc, by omega⟩, rfl, hh⟩
  refine { fits := (fits_empty w h).drop hl, mine := ?_, opp := ?_, next := ?_, not_four := ?_ }
  · intro c' r hr hi
    simp only [firstGoal] at hr hi
    obtain ⟨rfl, rfl⟩ := (hland c' r hr).1 hi
    exact has_drop.2 (.inr ⟨rfl, rfl, rfl⟩)
  · intro c' r _ _ hhas
    rcases has_drop.1 hhas with hhas | ⟨heq, _, _⟩
    · simp [Board.Has, Board.empty] at hhas
    · exact absurd heq (by decide)
  · intro c' r hr hcw _
    simp only [firstGoal] at hr hcw ⊢
    rw [after, xor_eq, xor_eq, shl_eq, Nat.testBit_xor, Nat.testBit_xor]
    have hr0 := testBit_rows (h := h) (k := 1) (w := w) (c := c') (r := r) (by omega) hr
    have hl0 := hland c' r hr
    have hsh : ((landing h (rows h 1 w) c) <<< 1).testBit (bit h c' r) = true ↔ c' = c ∧ r = 1 := by
      rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq]
      constructor
      · rintro ⟨hge, htb⟩
        obtain ⟨x, y, hy, e⟩ := exists_bit h (bit h c' r - 1)
        rw [e, hland x y hy] at htb
        obtain ⟨rfl, rfl⟩ := htb
        have : bit h c' r = bit h x 1 := by rw [bit_up]; omega
        exact (bit_inj hr (by omega)).1 this
      · rintro ⟨rfl, rfl⟩
        refine ⟨by rw [bit_up]; omega, ?_⟩
        rw [bit_up, Nat.add_sub_cancel, hland c' 0 (by omega)]
        exact ⟨rfl, rfl⟩
    by_cases e : c' = c
    · subst e
      rw [length_drop_same, Board.empty, List.length_nil]
      by_cases er0 : r = 0
      · subst er0
        have a1 : (rows h 1 w).testBit (bit h c' 0) = true := hr0.2 ⟨hcw, by omega⟩
        have a2 : (landing h (rows h 1 w) c').testBit (bit h c' 0) = true := hl0.2 ⟨rfl, rfl⟩
        have a3 : ((landing h (rows h 1 w) c') <<< 1).testBit (bit h c' 0) = false := by
          rw [Bool.eq_false_iff]; intro k; have := (hsh.1 k).2; omega
        rw [a1, a2, a3]; decide
      · have a1 : (rows h 1 w).testBit (bit h c' r) = false := by
          rw [Bool.eq_false_iff]; intro k; have := (hr0.1 k).2; omega
        have a2 : (landing h (rows h 1 w) c').testBit (bit h c' r) = false := by
          rw [Bool.eq_false_iff]; intro k; exact er0 (hl0.1 k).2
        rw [a1, a2]
        simp only [Bool.xor_self, Bool.false_xor, hsh, true_and]
    · rw [length_drop_ne _ _ e, Board.empty, List.length_nil]
      have a2 : (landing h (rows h 1 w) c).testBit (bit h c' r) = false := by
        rw [Bool.eq_false_iff]; intro k; exact e (hl0.1 k).1
      have a3 : ((landing h (rows h 1 w) c) <<< 1).testBit (bit h c' r) = false := by
        rw [Bool.eq_false_iff]; intro k; exact e (hsh.1 k).1
      rw [a2, a3, Bool.xor_false, Bool.xor_false, hr0]
      constructor
      · intro ⟨_, h1⟩; omega
      · intro h1; exact ⟨hcw, by omega⟩
  · simp only [firstGoal]
    rintro ⟨c', _, r', _, h4 | h4 | h4 | h4⟩
    · have h0 := has_drop.1 (h4 0 (by omega))
      have h1 := has_drop.1 (h4 1 (by omega))
      rcases h0 with h0 | ⟨_, h0a, _⟩
      · simp [Board.Has, Board.empty] at h0
      · rcases h1 with h1 | ⟨_, h1a, _⟩
        · simp [Board.Has, Board.empty] at h1
        · omega
    · have h0 := has_drop.1 (h4 0 (by omega))
      have h1 := has_drop.1 (h4 1 (by omega))
      rcases h0 with h0 | ⟨_, _, h0b⟩
      · simp [Board.Has, Board.empty] at h0
      · rcases h1 with h1 | ⟨_, _, h1b⟩
        · simp [Board.Has, Board.empty] at h1
        · simp [Board.empty] at h0b h1b
    · have h0 := has_drop.1 (h4 0 (by omega))
      have h1 := has_drop.1 (h4 1 (by omega))
      rcases h0 with h0 | ⟨_, h0a, _⟩
      · simp [Board.Has, Board.empty] at h0
      · rcases h1 with h1 | ⟨_, h1a, _⟩
        · simp [Board.Has, Board.empty] at h1
        · omega
    · have h0 := has_drop.1 (h4 0 (by omega))
      have h1 := has_drop.1 (h4 1 (by omega))
      rcases h0 with h0 | ⟨_, h0a, _⟩
      · simp [Board.Has, Board.empty] at h0
      · rcases h1 with h1 | ⟨_, h1a, _⟩
        · simp [Board.Has, Board.empty] at h1
        · omega

theorem valid_to_FirstWins {w h c : Nat} (hc : c < w) (hh : 0 < h)
    (hv : Valid (firstGoal w h c .mu)) : FirstWins w h := by
  have hl : Board.empty.Legal w h c := ⟨hc, by simp [Board.empty, hh]⟩
  have hgm := goalMatches_first hc hh .mu
  have hrh := hv .first _ hgm
  have hhlds := hrh.to_holds hgm.not_four
  apply firstWins_of_forces
  rw [← empties_empty h w, ← empties_drop (p := .first) hl, Forces, ite_eq_left rfl]
  exact ⟨c, hl, .inr hhlds⟩

theorem valid_to_SecondWins {w h : Nat} (hv : Valid (secondGoal w h .mu)) : SecondWins w h := by
  have hgm := goalMatches_second w h .second .mu
  have hhlds := (hv .second _ hgm).to_holds hgm.not_four
  apply secondWins_of_forces
  rw [← empties_empty h w]
  exact hhlds

theorem valid_to_NotSecondWins {w h c : Nat} (hc : c < w) (hh : 0 < h)
    (hv : Valid (firstGoal w h c .nu)) : ¬SecondWins w h := by
  have hl : Board.empty.Legal w h c := ⟨hc, by simp [Board.empty, hh]⟩
  have hgm := goalMatches_first hc hh .nu
  have hhlds := (hv .first _ hgm).to_holds hgm.not_four
  intro ⟨s₂, hs₂⟩
  have hf : Forces w h .second (w * h) .first .empty := by
    apply Classical.byContradiction
    intro hnf
    exact playFrom_defend (p := .first) (s := fun | .first => defend w h .first | .second => s₂)
      rfl _ _ _ (empties_empty h w) hnf (hs₂ (defend w h .first))
  rw [← empties_empty h w, ← empties_drop (p := .first) hl, Forces, ite_eq_right (by decide)] at hf
  exact hhlds (hf c hl).2

theorem valid_to_NotFirstWins {w h : Nat} (hv : Valid (secondGoal w h .nu)) : ¬FirstWins w h := by
  have hgm := goalMatches_second w h .second .nu
  have hhlds := (hv .second _ hgm).to_holds hgm.not_four
  intro ⟨s₁, hs₁⟩
  have hf : Forces w h .first (w * h) .first .empty := by
    apply Classical.byContradiction
    intro hnf
    exact playFrom_defend (p := .second) (s := fun | .first => s₁ | .second => defend w h .second)
      rfl _ _ _ (empties_empty h w) hnf (hs₁ (defend w h .second))
  rw [← empties_empty h w] at hf
  exact hhlds hf

theorem valid_to_Draw {w h c : Nat} (hc : c < w) (hh : 0 < h)
    (hv1 : Valid (firstGoal w h c .nu)) (hv2 : Valid (secondGoal w h .nu)) : Draw w h := by
  have hl : Board.empty.Legal w h c := ⟨hc, by simp [Board.empty, hh]⟩
  have hgm1 := goalMatches_first hc hh .nu
  have hhlds1 := (hv1 .first _ hgm1).to_holds hgm1.not_four
  have hgm2 := goalMatches_second w h .second .nu
  have hhlds2 := (hv2 .second _ hgm2).to_holds hgm2.not_four
  apply draw_of_not_forces
  · intro hf
    rw [← empties_empty h w, ← empties_drop (p := .first) hl, Forces, ite_eq_right (by decide)] at hf
    exact hhlds1 (hf c hl).2
  · intro hf
    rw [← empties_empty h w] at hf
    exact hhlds2 hf

end LeanC4PL
