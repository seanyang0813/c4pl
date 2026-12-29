import LeanC4PL.BandV4Sound
import LeanC4PL.Exports.Band5x7m0Second.Chk0
import LeanC4PL.Exports.Band5x7m0Second.Chk1
import LeanC4PL.Exports.Band5x7m0Second.Chk2
import LeanC4PL.Exports.Band5x7m0Second.Chk3
import LeanC4PL.Exports.Band5x7m0Second.Chk4
import LeanC4PL.Exports.Band5x7m0Second.Chk5
import LeanC4PL.Exports.Band5x7m0Second.Chk6
import LeanC4PL.Exports.Band5x7m0Second.Chk7
import LeanC4PL.Exports.Band5x7m0Second.Chk8
import LeanC4PL.Exports.Band5x7m0Second.Chk9
import LeanC4PL.Exports.Band5x7m0Second.Chk10
import LeanC4PL.Exports.Band5x7m0Second.Chk11
import LeanC4PL.Exports.Band5x7m0Second.Chk12
import LeanC4PL.Exports.Band5x7m0Second.Chk13
import LeanC4PL.Exports.Band5x7m0Second.Chk14
import LeanC4PL.Exports.Band5x7m0Second.Chk15
import LeanC4PL.Exports.Band5x7m0Second.Chk16
import LeanC4PL.Exports.Band5x7m0Second.Chk17
import LeanC4PL.Exports.Band5x7m0Second.Chk18
import LeanC4PL.Exports.Band5x7m0Second.Chk19
import LeanC4PL.Exports.Band5x7m0Second.Chk20
import LeanC4PL.Exports.Band5x7m0Second.Chk21
import LeanC4PL.Exports.Band5x7m0Second.Chk22
import LeanC4PL.Exports.Band5x7m0Second.Chk23
import LeanC4PL.Exports.Band5x7m0Second.Chk24
import LeanC4PL.Exports.Band5x7m0Second.Chk25
import LeanC4PL.Exports.Band5x7m0Second.Chk26
import LeanC4PL.Exports.Band5x7m0Second.Chk27
import LeanC4PL.Exports.Band5x7m0Second.Chk28
import LeanC4PL.Exports.Band5x7m0Second.Chk29
import LeanC4PL.Exports.Band5x7m0Second.Chk30
import LeanC4PL.Exports.Band5x7m0Second.Chk31

namespace LeanC4PL.Exports.Band5x7m0SecondCert
open Connect4 LeanC4PL LeanC4PL.Band LeanC4PL.BandV2 LeanC4PL.BandV3 LeanC4PL.BandV4 LeanC4PL.Exports.Band5x7m0Second

private theorem chk_root : checkBandTree4 5 7 0 false rootTable rootTable.tree = true :=
  (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node chk_part_0 chk_part_1) (checkBandTree4_node chk_part_2 chk_part_3)) (checkBandTree4_node (checkBandTree4_node chk_part_4 chk_part_5) (checkBandTree4_node chk_part_6 chk_part_7))) (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node chk_part_8 chk_part_9) (checkBandTree4_node chk_part_10 chk_part_11)) (checkBandTree4_node (checkBandTree4_node chk_part_12 chk_part_13) (checkBandTree4_node chk_part_14 chk_part_15)))) (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node chk_part_16 chk_part_17) (checkBandTree4_node chk_part_18 chk_part_19)) (checkBandTree4_node (checkBandTree4_node chk_part_20 chk_part_21) (checkBandTree4_node chk_part_22 chk_part_23))) (checkBandTree4_node (checkBandTree4_node (checkBandTree4_node chk_part_24 chk_part_25) (checkBandTree4_node chk_part_26 chk_part_27)) (checkBandTree4_node (checkBandTree4_node chk_part_28 chk_part_29) (checkBandTree4_node chk_part_30 chk_part_31)))))
private theorem chk_init : checkStateMatch4 rootTable 0 0 0 0 0 0 0 (initCols2 5) = true := by rfl

theorem check_ok : checkBandSecond4 5 7 0 false rootTable = true :=
  checkBandSecond4_intro chk_root chk_init

theorem not_firstWins_5_7_2m : ∀ m, 2 ≤ m → ¬FirstWins 5 (7 + 2 * m + 0) :=
  band4_not_firstWins_all (tbl := rootTable) (by decide) check_ok

end LeanC4PL.Exports.Band5x7m0SecondCert
