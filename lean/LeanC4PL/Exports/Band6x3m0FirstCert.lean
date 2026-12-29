import LeanC4PL.BandV2Sound
import LeanC4PL.Exports.Band6x3m0First.Chk0
import LeanC4PL.Exports.Band6x3m0First.Chk1
import LeanC4PL.Exports.Band6x3m0First.Chk2
import LeanC4PL.Exports.Band6x3m0First.Chk3
import LeanC4PL.Exports.Band6x3m0First.Chk4
import LeanC4PL.Exports.Band6x3m0First.Chk5
import LeanC4PL.Exports.Band6x3m0First.Chk6
import LeanC4PL.Exports.Band6x3m0First.Chk7

namespace LeanC4PL.Exports.Band6x3m0FirstCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.Exports.Band6x3m0First

private theorem chk_root : checkBandTree2 6 3 0 false rootTable rootTable.tree = true :=
  (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node chk_part_0 chk_part_1) (checkBandTree2_node chk_part_2 chk_part_3)) (checkBandTree2_node (checkBandTree2_node chk_part_4 chk_part_5) (checkBandTree2_node chk_part_6 chk_part_7)))
private theorem chk_init : checkStateMatch2 rootTable 0 (2 ^ bit (3 + 4) 2 0) 0 0 0 0 0 ((initCols2 6).set 2 (.low 1) (by decide)) = true := by rfl

theorem check_ok : checkBandFirst2 6 3 0 false 2 rootTable = true :=
  checkBandFirst2_intro (by decide) chk_root chk_init

theorem not_secondWins_6_odd_band : ∀ m, 2 ≤ m → ¬SecondWins 6 (3 + 2 * m + 0) :=
  band2_not_secondWins_all (c := 2) (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band6x3m0FirstCert
