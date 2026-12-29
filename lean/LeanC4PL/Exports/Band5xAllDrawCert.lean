import LeanC4PL.Exports.Band5xEvenDrawCert
import LeanC4PL.Exports.Band5x3m0FirstCert
import LeanC4PL.Exports.Band5x7m0SecondCert
import LeanC4PL.Exports.Band4xAllDrawCert

namespace LeanC4PL.Exports.Band5xAllDrawCert
open Connect4 LeanC4PL

/-- Complete exact infinite-height `Draw` theorem for ALL odd heights `H ≥ 11` on width 5:
    combines `Band5x7m0SecondCert.not_firstWins_5_7_2m` (`BandV4`, `+BandClaimOdd`) and
    `Band5x3m0FirstCert.not_secondWins_5_odd_band` (`BandV2`). -/
theorem draw_5_odd_band : ∀ m, 2 ≤ m → Draw 5 (7 + 2 * m + 0) := by
  intro m hm
  have h1 : ¬FirstWins 5 (7 + 2 * m + 0) :=
    LeanC4PL.Exports.Band5x7m0SecondCert.not_firstWins_5_7_2m m hm
  have h2 : ¬SecondWins 5 (7 + 2 * m + 0) := by
    have h := LeanC4PL.Exports.Band5x3m0FirstCert.not_secondWins_5_odd_band (m + 2) (by omega)
    have heq : 3 + 2 * (m + 2) + 0 = 7 + 2 * m + 0 := by omega
    rwa [heq] at h
  exact LeanC4PL.Exports.Band4xAllDrawCert.draw_of_not_wins h1 h2

/-- Parity-indexed corollary: every odd height `h ≥ 11` on width 5 is a formally verified `Draw`. -/
theorem draw_5_odd_ge_11 : ∀ h, 11 ≤ h → h % 2 = 1 → Draw 5 h := by
  intro h hh hodd
  have hm : 2 ≤ (h - 7) / 2 := by omega
  have hdraw := draw_5_odd_band ((h - 7) / 2) hm
  have heq : 7 + 2 * ((h - 7) / 2) + 0 = h := by omega
  rwa [heq] at hdraw

/-- Complete parity-free universal infinite-height `Draw` theorem for width 5:
    EVERY height `h ≥ 10` (both even and odd) is a formally verified `Draw`! -/
theorem draw_5_all_ge_10 : ∀ h, 10 ≤ h → Draw 5 h := by
  intro h hh
  by_cases hev : h % 2 = 0
  · exact LeanC4PL.Exports.Band5xEvenDrawCert.draw_5_even_ge_10 h hh hev
  · exact draw_5_odd_ge_11 h (by omega) (by omega)

end LeanC4PL.Exports.Band5xAllDrawCert
