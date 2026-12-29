import LeanC4PL.Exports.Band4x3m0FirstCert
import LeanC4PL.Exports.Band4x3m2Cert

namespace LeanC4PL.Exports.Band4xOddDrawCert
open Connect4 LeanC4PL LeanC4PL.Band

/-- Complete exact infinite-height `Draw` theorem for all odd heights `H ≥ 9` on width 4:
    combines `Band4x3m0FirstCert` (`¬SecondWins 4 (3 + 2*(m+1) + 0)`) and
    `Band4x3m2Cert` (`¬FirstWins 4 (3 + 2*m + 2)`). -/
theorem draw_4_odd_band : ∀ m, 2 ≤ m → Draw 4 (3 + 2 * m + 2) := by
  intro m hm
  exact band_draw_of_tables (K1 := 3) (T1 := 0) (K2 := 3) (T2 := 2) (c := 1)
    (m1 := m + 1) (m2 := m) (by decide) (by omega) (by decide) hm (by omega)
    LeanC4PL.Exports.Band4x3m0FirstCert.check_ok
    LeanC4PL.Exports.Band4x3m2Cert.check_ok

end LeanC4PL.Exports.Band4xOddDrawCert
