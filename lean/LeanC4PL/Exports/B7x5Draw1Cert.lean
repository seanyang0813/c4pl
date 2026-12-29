import LeanC4PL.Exports.B7x5Draw1.Chk0
import LeanC4PL.Exports.B7x5Draw1.Chk1
import LeanC4PL.Exports.B7x5Draw1.Chk2
import LeanC4PL.Exports.B7x5Draw1.Chk3
import LeanC4PL.Exports.B7x5Draw1.Chk4
import LeanC4PL.Exports.B7x5Draw1.Chk5
import LeanC4PL.Exports.B7x5Draw1.Chk6
import LeanC4PL.Exports.B7x5Draw1.Chk7
import LeanC4PL.Exports.B7x5Draw1.Chk8
import LeanC4PL.Exports.B7x5Draw1.Chk9
import LeanC4PL.Exports.B7x5Draw1.Chk10
import LeanC4PL.Exports.B7x5Draw1.Chk11
import LeanC4PL.Exports.B7x5Draw1.Chk12
import LeanC4PL.Exports.B7x5Draw1.Chk13
import LeanC4PL.Exports.B7x5Draw1.Chk14
import LeanC4PL.Exports.B7x5Draw1.Chk15
import LeanC4PL.Exports.B7x5Draw1.Chk16
import LeanC4PL.Exports.B7x5Draw1.Chk17
import LeanC4PL.Exports.B7x5Draw1.Chk18
import LeanC4PL.Exports.B7x5Draw1.Chk19
import LeanC4PL.Exports.B7x5Draw1.Chk20
import LeanC4PL.Exports.B7x5Draw1.Chk21
import LeanC4PL.Exports.B7x5Draw1.Chk22
import LeanC4PL.Exports.B7x5Draw1.Chk23
import LeanC4PL.Exports.B7x5Draw1.Chk24
import LeanC4PL.Exports.B7x5Draw1.Chk25
import LeanC4PL.Exports.B7x5Draw1.Chk26
import LeanC4PL.Exports.B7x5Draw1.Chk27
import LeanC4PL.Exports.B7x5Draw1.Chk28
import LeanC4PL.Exports.B7x5Draw1.Chk29
import LeanC4PL.Exports.B7x5Draw1.Chk30
import LeanC4PL.Exports.B7x5Draw1.Chk31

namespace LeanC4PL.Exports.B7x5Draw1Cert
open Connect4 LeanC4PL LeanC4PL.Exports.B7x5Draw1

private theorem chk_top_0 : checkDagTree 7 5 .nu rootTree top_0 = true :=
  checkDagTree_split chk_part_0 chk_part_1

private theorem chk_top_1 : checkDagTree 7 5 .nu rootTree top_1 = true :=
  checkDagTree_split chk_part_2 chk_part_3

private theorem chk_top_2 : checkDagTree 7 5 .nu rootTree top_2 = true :=
  checkDagTree_split chk_top_0 chk_top_1

private theorem chk_top_3 : checkDagTree 7 5 .nu rootTree top_3 = true :=
  checkDagTree_split chk_part_4 chk_part_5

private theorem chk_top_4 : checkDagTree 7 5 .nu rootTree top_4 = true :=
  checkDagTree_split chk_part_6 chk_part_7

private theorem chk_top_5 : checkDagTree 7 5 .nu rootTree top_5 = true :=
  checkDagTree_split chk_top_3 chk_top_4

private theorem chk_top_6 : checkDagTree 7 5 .nu rootTree top_6 = true :=
  checkDagTree_split chk_top_2 chk_top_5

private theorem chk_top_7 : checkDagTree 7 5 .nu rootTree top_7 = true :=
  checkDagTree_split chk_part_8 chk_part_9

private theorem chk_top_8 : checkDagTree 7 5 .nu rootTree top_8 = true :=
  checkDagTree_split chk_part_10 chk_part_11

private theorem chk_top_9 : checkDagTree 7 5 .nu rootTree top_9 = true :=
  checkDagTree_split chk_top_7 chk_top_8

private theorem chk_top_10 : checkDagTree 7 5 .nu rootTree top_10 = true :=
  checkDagTree_split chk_part_12 chk_part_13

private theorem chk_top_11 : checkDagTree 7 5 .nu rootTree top_11 = true :=
  checkDagTree_split chk_part_14 chk_part_15

private theorem chk_top_12 : checkDagTree 7 5 .nu rootTree top_12 = true :=
  checkDagTree_split chk_top_10 chk_top_11

private theorem chk_top_13 : checkDagTree 7 5 .nu rootTree top_13 = true :=
  checkDagTree_split chk_top_9 chk_top_12

private theorem chk_top_14 : checkDagTree 7 5 .nu rootTree top_14 = true :=
  checkDagTree_split chk_top_6 chk_top_13

private theorem chk_top_15 : checkDagTree 7 5 .nu rootTree top_15 = true :=
  checkDagTree_split chk_part_16 chk_part_17

private theorem chk_top_16 : checkDagTree 7 5 .nu rootTree top_16 = true :=
  checkDagTree_split chk_part_18 chk_part_19

private theorem chk_top_17 : checkDagTree 7 5 .nu rootTree top_17 = true :=
  checkDagTree_split chk_top_15 chk_top_16

private theorem chk_top_18 : checkDagTree 7 5 .nu rootTree top_18 = true :=
  checkDagTree_split chk_part_20 chk_part_21

private theorem chk_top_19 : checkDagTree 7 5 .nu rootTree top_19 = true :=
  checkDagTree_split chk_part_22 chk_part_23

private theorem chk_top_20 : checkDagTree 7 5 .nu rootTree top_20 = true :=
  checkDagTree_split chk_top_18 chk_top_19

private theorem chk_top_21 : checkDagTree 7 5 .nu rootTree top_21 = true :=
  checkDagTree_split chk_top_17 chk_top_20

private theorem chk_top_22 : checkDagTree 7 5 .nu rootTree top_22 = true :=
  checkDagTree_split chk_part_24 chk_part_25

private theorem chk_top_23 : checkDagTree 7 5 .nu rootTree top_23 = true :=
  checkDagTree_split chk_part_26 chk_part_27

private theorem chk_top_24 : checkDagTree 7 5 .nu rootTree top_24 = true :=
  checkDagTree_split chk_top_22 chk_top_23

private theorem chk_top_25 : checkDagTree 7 5 .nu rootTree top_25 = true :=
  checkDagTree_split chk_part_28 chk_part_29

private theorem chk_top_26 : checkDagTree 7 5 .nu rootTree top_26 = true :=
  checkDagTree_split chk_part_30 chk_part_31

private theorem chk_top_27 : checkDagTree 7 5 .nu rootTree top_27 = true :=
  checkDagTree_split chk_top_25 chk_top_26

private theorem chk_top_28 : checkDagTree 7 5 .nu rootTree top_28 = true :=
  checkDagTree_split chk_top_24 chk_top_27

private theorem chk_top_29 : checkDagTree 7 5 .nu rootTree top_29 = true :=
  checkDagTree_split chk_top_21 chk_top_28

private theorem chk_top_30 : checkDagTree 7 5 .nu rootTree top_30 = true :=
  checkDagTree_split chk_top_14 chk_top_29

private theorem root_ok : typecheck (.dag rootTree) (firstGoal 7 5 3 .nu) = true :=
  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, chk_top_30⟩⟩⟩⟩⟩

theorem not_secondWins_7_5 : Valid (firstGoal 7 5 3 .nu) :=
  typecheck_sound root_ok

end LeanC4PL.Exports.B7x5Draw1Cert
