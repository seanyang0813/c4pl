import LeanC4PL.Exports.Band6x2m2.Chk0
import LeanC4PL.Exports.Band6x2m2.Chk1
import LeanC4PL.Exports.Band6x2m2.Chk2
import LeanC4PL.Exports.Band6x2m2.Chk3
import LeanC4PL.Exports.Band6x2m2.Chk4
import LeanC4PL.Exports.Band6x2m2.Chk5
import LeanC4PL.Exports.Band6x2m2.Chk6
import LeanC4PL.Exports.Band6x2m2.Chk7

namespace LeanC4PL.Exports.Band6x2m2Cert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.Exports.Band6x2m2

private theorem chk_root : checkBandTree 6 2 2 false rootTable rootTable.tree = true :=
  (checkBandTree_node (checkBandTree_node (checkBandTree_node chk_part_0 chk_part_1) (checkBandTree_node chk_part_2 chk_part_3)) (checkBandTree_node (checkBandTree_node chk_part_4 chk_part_5) (checkBandTree_node chk_part_6 chk_part_7)))
private theorem chk_init : checkStateMatch rootTable 0 0 0 0 0 (initCols 6) = true := by rfl

theorem not_firstWins_6_even_band : ∀ m, 2 ≤ m → ¬FirstWins 6 (2 + 2 * m + 2) :=
  band_not_firstWins_all (tbl := rootTable) (by decide) (checkBandSecond_intro chk_root chk_init)

end LeanC4PL.Exports.Band6x2m2Cert
