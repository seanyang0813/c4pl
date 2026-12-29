import LeanC4PL.BandV2Sound
import LeanC4PL.Exports.Band7x3m0First.Chk0
import LeanC4PL.Exports.Band7x3m0First.Chk1
import LeanC4PL.Exports.Band7x3m0First.Chk2
import LeanC4PL.Exports.Band7x3m0First.Chk3
import LeanC4PL.Exports.Band7x3m0First.Chk4
import LeanC4PL.Exports.Band7x3m0First.Chk5
import LeanC4PL.Exports.Band7x3m0First.Chk6
import LeanC4PL.Exports.Band7x3m0First.Chk7
import LeanC4PL.Exports.Band7x3m0First.Chk8
import LeanC4PL.Exports.Band7x3m0First.Chk9
import LeanC4PL.Exports.Band7x3m0First.Chk10
import LeanC4PL.Exports.Band7x3m0First.Chk11
import LeanC4PL.Exports.Band7x3m0First.Chk12
import LeanC4PL.Exports.Band7x3m0First.Chk13
import LeanC4PL.Exports.Band7x3m0First.Chk14
import LeanC4PL.Exports.Band7x3m0First.Chk15
import LeanC4PL.Exports.Band7x3m0First.Chk16
import LeanC4PL.Exports.Band7x3m0First.Chk17
import LeanC4PL.Exports.Band7x3m0First.Chk18
import LeanC4PL.Exports.Band7x3m0First.Chk19
import LeanC4PL.Exports.Band7x3m0First.Chk20
import LeanC4PL.Exports.Band7x3m0First.Chk21
import LeanC4PL.Exports.Band7x3m0First.Chk22
import LeanC4PL.Exports.Band7x3m0First.Chk23
import LeanC4PL.Exports.Band7x3m0First.Chk24
import LeanC4PL.Exports.Band7x3m0First.Chk25
import LeanC4PL.Exports.Band7x3m0First.Chk26
import LeanC4PL.Exports.Band7x3m0First.Chk27
import LeanC4PL.Exports.Band7x3m0First.Chk28
import LeanC4PL.Exports.Band7x3m0First.Chk29
import LeanC4PL.Exports.Band7x3m0First.Chk30
import LeanC4PL.Exports.Band7x3m0First.Chk31

namespace LeanC4PL.Exports.Band7x3m0FirstCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.Exports.Band7x3m0First

private theorem chk_root : checkBandTree2 7 3 0 false rootTable rootTable.tree = true :=
  (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node chk_part_0 chk_part_1) (checkBandTree2_node chk_part_2 chk_part_3)) (checkBandTree2_node (checkBandTree2_node chk_part_4 chk_part_5) (checkBandTree2_node chk_part_6 chk_part_7))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node chk_part_8 chk_part_9) (checkBandTree2_node chk_part_10 chk_part_11)) (checkBandTree2_node (checkBandTree2_node chk_part_12 chk_part_13) (checkBandTree2_node chk_part_14 chk_part_15)))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node chk_part_16 chk_part_17) (checkBandTree2_node chk_part_18 chk_part_19)) (checkBandTree2_node (checkBandTree2_node chk_part_20 chk_part_21) (checkBandTree2_node chk_part_22 chk_part_23))) (checkBandTree2_node (checkBandTree2_node (checkBandTree2_node chk_part_24 chk_part_25) (checkBandTree2_node chk_part_26 chk_part_27)) (checkBandTree2_node (checkBandTree2_node chk_part_28 chk_part_29) (checkBandTree2_node chk_part_30 chk_part_31)))))
private theorem chk_init : checkStateMatch2 rootTable 0 (2 ^ bit (3 + 4) 3 0) 0 0 0 0 0 ((initCols2 7).set 3 (.low 1) (by decide)) = true := by rfl

theorem check_ok : checkBandFirst2 7 3 0 false 3 rootTable = true :=
  checkBandFirst2_intro (by decide) chk_root chk_init

theorem not_secondWins_7_odd_band : ∀ m, 2 ≤ m → ¬SecondWins 7 (3 + 2 * m + 0) :=
  band2_not_secondWins_all (c := 3) (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band7x3m0FirstCert
