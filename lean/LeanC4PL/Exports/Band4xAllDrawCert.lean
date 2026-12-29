import LeanC4PL.Exports.InfiniteHeights
import LeanC4PL.Exports.Band4xOddDrawCert
import LeanC4PL.Exports.Band4x4m0FirstCert

namespace LeanC4PL.Exports.Band4xAllDrawCert
open Connect4 LeanC4PL

/-- Any board where neither player has a winning strategy is a `Draw` (from finite-game determinacy). -/
theorem draw_of_not_wins {w h : Nat} (h1 : ¬FirstWins w h) (h2 : ¬SecondWins w h) : Draw w h :=
  draw_of_not_forces (fun hf => h2 (secondWins_of_forces hf)) (fun hf => h1 (firstWins_of_forces hf))

/-- Complete exact infinite-height `Draw` theorem for ALL even heights `H ≥ 8` on width 4:
    combines `InfiniteHeights.not_firstWins_4_even_all` (`Band` v1) and
    `Band4x4m0FirstCert.not_secondWins_4_even_band` (`BandV2`). -/
theorem draw_4_even_band : ∀ m, 2 ≤ m → Draw 4 (4 + 2 * m + 0) := by
  intro m hm
  have h1 : ¬FirstWins 4 (4 + 2 * m + 0) := by
    have h := LeanC4PL.Exports.InfiniteHeights.not_firstWins_4_even_all (m + 1) (by omega)
    have heq : 2 + 2 * (m + 1) + 0 = 4 + 2 * m + 0 := by omega
    rwa [heq] at h
  have h2 : ¬SecondWins 4 (4 + 2 * m + 0) :=
    LeanC4PL.Exports.Band4x4m0FirstCert.not_secondWins_4_even_band m hm
  exact draw_of_not_wins h1 h2

/-- Complete parity-free universal infinite-height `Draw` theorem for width 4:
    EVERY height `h ≥ 8` (both even and odd) is a formally verified `Draw`! -/
theorem draw_4_all_ge_8 : ∀ h, 8 ≤ h → Draw 4 h := by
  intro h hh
  by_cases hev : h % 2 = 0
  · have hm : 2 ≤ (h - 4) / 2 := by omega
    have hdraw := draw_4_even_band ((h - 4) / 2) hm
    have heq : 4 + 2 * ((h - 4) / 2) + 0 = h := by omega
    rwa [heq] at hdraw
  · have hm : 2 ≤ (h - 5) / 2 := by omega
    have hdraw := LeanC4PL.Exports.Band4xOddDrawCert.draw_4_odd_band ((h - 5) / 2) hm
    have heq : 3 + 2 * ((h - 5) / 2) + 2 = h := by omega
    rwa [heq] at hdraw

end LeanC4PL.Exports.Band4xAllDrawCert
