import LeanC4PL.Exports.InfiniteHeights
import LeanC4PL.Exports.Band5x6m0FirstCert
import LeanC4PL.Exports.Band4xAllDrawCert

namespace LeanC4PL.Exports.Band5xEvenDrawCert
open Connect4 LeanC4PL

/-- Complete exact infinite-height `Draw` theorem for ALL even heights `H ≥ 10` on width 5:
    combines `InfiniteHeights.not_firstWins_5_even_all` (`Band` v1) and
    `Band5x6m0FirstCert.not_secondWins_5_6_2m` (`BandV3`, `+BandAftereven`). -/
theorem draw_5_even_band : ∀ m, 2 ≤ m → Draw 5 (6 + 2 * m + 0) := by
  intro m hm
  have h1 : ¬FirstWins 5 (6 + 2 * m + 0) := by
    have h := LeanC4PL.Exports.InfiniteHeights.not_firstWins_5_even_all (m + 2) (by omega)
    have heq : 2 + 2 * (m + 2) + 0 = 6 + 2 * m + 0 := by omega
    rwa [heq] at h
  have h2 : ¬SecondWins 5 (6 + 2 * m + 0) :=
    LeanC4PL.Exports.Band5x6m0FirstCert.not_secondWins_5_6_2m m hm
  exact LeanC4PL.Exports.Band4xAllDrawCert.draw_of_not_wins h1 h2

/-- Parity-indexed corollary: every even height `h ≥ 10` on width 5 is a formally verified `Draw`. -/
theorem draw_5_even_ge_10 : ∀ h, 10 ≤ h → h % 2 = 0 → Draw 5 h := by
  intro h hh hev
  have hm : 2 ≤ (h - 6) / 2 := by omega
  have hdraw := draw_5_even_band ((h - 6) / 2) hm
  have heq : 6 + 2 * ((h - 6) / 2) + 0 = h := by omega
  rwa [heq] at hdraw

end LeanC4PL.Exports.Band5xEvenDrawCert
