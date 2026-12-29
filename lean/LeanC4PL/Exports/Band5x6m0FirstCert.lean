import LeanC4PL.BandV3Sound
import LeanC4PL.Exports.Band5x6m0First.Chk0
import LeanC4PL.Exports.Band5x6m0First.Chk1
import LeanC4PL.Exports.Band5x6m0First.Chk2
import LeanC4PL.Exports.Band5x6m0First.Chk3
import LeanC4PL.Exports.Band5x6m0First.Chk4
import LeanC4PL.Exports.Band5x6m0First.Chk5
import LeanC4PL.Exports.Band5x6m0First.Chk6
import LeanC4PL.Exports.Band5x6m0First.Chk7
import LeanC4PL.Exports.Band5x6m0First.Chk8
import LeanC4PL.Exports.Band5x6m0First.Chk9
import LeanC4PL.Exports.Band5x6m0First.Chk10
import LeanC4PL.Exports.Band5x6m0First.Chk11
import LeanC4PL.Exports.Band5x6m0First.Chk12
import LeanC4PL.Exports.Band5x6m0First.Chk13
import LeanC4PL.Exports.Band5x6m0First.Chk14
import LeanC4PL.Exports.Band5x6m0First.Chk15
import LeanC4PL.Exports.Band5x6m0First.Chk16
import LeanC4PL.Exports.Band5x6m0First.Chk17
import LeanC4PL.Exports.Band5x6m0First.Chk18
import LeanC4PL.Exports.Band5x6m0First.Chk19
import LeanC4PL.Exports.Band5x6m0First.Chk20
import LeanC4PL.Exports.Band5x6m0First.Chk21
import LeanC4PL.Exports.Band5x6m0First.Chk22
import LeanC4PL.Exports.Band5x6m0First.Chk23
import LeanC4PL.Exports.Band5x6m0First.Chk24
import LeanC4PL.Exports.Band5x6m0First.Chk25
import LeanC4PL.Exports.Band5x6m0First.Chk26
import LeanC4PL.Exports.Band5x6m0First.Chk27
import LeanC4PL.Exports.Band5x6m0First.Chk28
import LeanC4PL.Exports.Band5x6m0First.Chk29
import LeanC4PL.Exports.Band5x6m0First.Chk30
import LeanC4PL.Exports.Band5x6m0First.Chk31

namespace LeanC4PL.Exports.Band5x6m0FirstCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.Exports.Band5x6m0First

private theorem chk_root : checkBandTree3 5 6 0 false rootTable rootTable.tree = true :=
  (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node chk_part_0 chk_part_1) (checkBandTree3_node chk_part_2 chk_part_3)) (checkBandTree3_node (checkBandTree3_node chk_part_4 chk_part_5) (checkBandTree3_node chk_part_6 chk_part_7))) (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node chk_part_8 chk_part_9) (checkBandTree3_node chk_part_10 chk_part_11)) (checkBandTree3_node (checkBandTree3_node chk_part_12 chk_part_13) (checkBandTree3_node chk_part_14 chk_part_15)))) (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node chk_part_16 chk_part_17) (checkBandTree3_node chk_part_18 chk_part_19)) (checkBandTree3_node (checkBandTree3_node chk_part_20 chk_part_21) (checkBandTree3_node chk_part_22 chk_part_23))) (checkBandTree3_node (checkBandTree3_node (checkBandTree3_node chk_part_24 chk_part_25) (checkBandTree3_node chk_part_26 chk_part_27)) (checkBandTree3_node (checkBandTree3_node chk_part_28 chk_part_29) (checkBandTree3_node chk_part_30 chk_part_31)))))
private theorem chk_init : checkStateMatch3 rootTable 0 (2 ^ bit (6 + 4) 0 0) 0 0 0 0 0 ((initCols2 5).set 0 (.low 1) (by decide)) = true := by rfl

theorem check_ok : checkBandFirst3 5 6 0 false 0 rootTable = true :=
  checkBandFirst3_intro (by decide) chk_root chk_init

theorem not_secondWins_5_6_2m : ∀ m, 2 ≤ m → ¬SecondWins 5 (6 + 2 * m + 0) :=
  band3_not_secondWins_all (c := 0) (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band5x6m0FirstCert
