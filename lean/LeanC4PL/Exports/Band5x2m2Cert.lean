import LeanC4PL.Exports.Band5x2m2.Chk0
import LeanC4PL.Exports.Band5x2m2.Chk1
import LeanC4PL.Exports.Band5x2m2.Chk2
import LeanC4PL.Exports.Band5x2m2.Chk3

namespace LeanC4PL.Exports.Band5x2m2Cert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.Exports.Band5x2m2

private theorem chk_root : checkBandTree 5 2 2 false rootTable rootTable.tree = true :=
  (checkBandTree_node (checkBandTree_node chk_part_0 chk_part_1) (checkBandTree_node chk_part_2 chk_part_3))
private theorem chk_init : checkStateMatch rootTable 0 0 0 0 0 (initCols 5) = true := by rfl

theorem not_firstWins_5_even_band : ∀ m, 2 ≤ m → ¬FirstWins 5 (2 + 2 * m + 2) :=
  band_not_firstWins_all (tbl := rootTable) (by decide) (checkBandSecond_intro chk_root chk_init)

end LeanC4PL.Exports.Band5x2m2Cert
