import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p1_ent_0 : DagTree :=
  DagTree.entry 1839254 23069001 69835170336 [(2, .toTable 2)]

private noncomputable def p1_ent_1 : DagTree :=
  DagTree.entry 1839258 23068997 69835170336 [(2, .toTable 2)]

private noncomputable def p1_sub_2 : DagTree := DagTree.split p1_ent_0 69837009590 p1_ent_1

private noncomputable def p1_ent_3 : DagTree :=
  DagTree.entry 1839306 23068949 69835170336 [(2, .toTable 2)]

private noncomputable def p1_ent_4 : DagTree :=
  DagTree.entry 1839886 23069905 69835171872 []

private noncomputable def p1_sub_5 : DagTree := DagTree.split p1_ent_3 69837009642 p1_ent_4

private noncomputable def p1_sub_6 : DagTree := DagTree.split p1_sub_2 69837009594 p1_sub_5

private noncomputable def p1_ent_7 : DagTree :=
  DagTree.entry 1839894 23069897 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_8 : DagTree :=
  DagTree.entry 1839898 23069893 69835171872 []

private noncomputable def p1_sub_9 : DagTree := DagTree.split p1_ent_7 69837011766 p1_ent_8

private noncomputable def p1_ent_10 : DagTree :=
  DagTree.entry 1839946 23069845 69835171872 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856330, opp0 := 23078037, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1856330, opp0 := 23078037, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_11 : DagTree :=
  DagTree.entry 1840398 23069393 69835171872 []

private noncomputable def p1_sub_12 : DagTree := DagTree.split p1_ent_10 69837011818 p1_ent_11

private noncomputable def p1_sub_13 : DagTree := DagTree.split p1_sub_9 69837011770 p1_sub_12

private noncomputable def p1_sub_14 : DagTree := DagTree.split p1_sub_6 69837011758 p1_sub_13

noncomputable def p1_chunk_15 : DagTree := p1_sub_14

private noncomputable def p1_ent_16 : DagTree :=
  DagTree.entry 1840406 23069385 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949270, opp0 := 56623817, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949270, opp0 := 56623817, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_17 : DagTree :=
  DagTree.entry 1840410 23069381 69835171872 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856794, opp0 := 23077573, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1856794, opp0 := 23077573, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_18 : DagTree := DagTree.split p1_ent_16 69837012278 p1_ent_17

private noncomputable def p1_ent_19 : DagTree :=
  DagTree.entry 1840458 23069333 69835171872 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856842, opp0 := 23077525, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1856842, opp0 := 23077525, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_20 : DagTree :=
  DagTree.entry 1840666 23069125 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949530, opp0 := 56623557, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949530, opp0 := 56623557, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_21 : DagTree := DagTree.split p1_ent_19 69837012330 p1_ent_20

private noncomputable def p1_sub_22 : DagTree := DagTree.split p1_sub_18 69837012282 p1_sub_21

private noncomputable def p1_ent_23 : DagTree :=
  DagTree.entry 1840906 23068885 69835171872 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857290, opp0 := 23077077, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1857290, opp0 := 23077077, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_24 : DagTree :=
  DagTree.entry 1843341 23072850 69835178272 []

private noncomputable def p1_sub_25 : DagTree := DagTree.split p1_ent_23 69837012778 p1_ent_24

private noncomputable def p1_ent_26 : DagTree :=
  DagTree.entry 1851395 23080960 69835194436 [(0, .toTable 2), (1, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851399, opp0 := 1096822784, next0 := 70908936264, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1851399, opp0 := 1096822784, next0 := 70908936264, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 52)))]

private noncomputable def p1_ent_27 : DagTree :=
  DagTree.entry 1855630 23077201 69835194912 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856142, opp0 := 1096819025, next0 := 70908937248, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1856142, opp0 := 1096819025, next0 := 70908937248, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p1_ent_28 : DagTree :=
  DagTree.entry 1855638 23077193 69835194912 [(1, .toTable 2)]

private noncomputable def p1_sub_29 : DagTree := DagTree.split p1_ent_27 69837050542 p1_ent_28

private noncomputable def p1_sub_30 : DagTree := DagTree.split p1_ent_26 69837045831 p1_sub_29

private noncomputable def p1_sub_31 : DagTree := DagTree.split p1_sub_25 69837021613 p1_sub_30

private noncomputable def p1_sub_32 : DagTree := DagTree.split p1_sub_22 69837012538 p1_sub_31

noncomputable def p1_chunk_33 : DagTree := p1_sub_32

noncomputable def p1_node_34 : DagTree := DagTree.split p1_chunk_15 69837012270 p1_chunk_33

private noncomputable def p1_ent_35 : DagTree :=
  DagTree.entry 1855642 23077189 69835194912 [(1, .toTable 1)]

private noncomputable def p1_ent_36 : DagTree :=
  DagTree.entry 1855690 23077141 69835194912 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856202, opp0 := 1096818965, next0 := 70908937248, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1856202, opp0 := 1096818965, next0 := 70908937248, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p1_sub_37 : DagTree := DagTree.split p1_ent_35 69837050554 p1_ent_36

private noncomputable def p1_ent_38 : DagTree :=
  DagTree.entry 1856654 23077713 69835196448 [(2, .toTable 5), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889422, opp0 := 1096819537, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1889422, opp0 := 1096819537, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_ent_39 : DagTree :=
  DagTree.entry 1856666 23077701 69835196448 [(2, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889434, opp0 := 1096819525, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1889434, opp0 := 1096819525, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_sub_40 : DagTree := DagTree.split p1_ent_38 69837053102 p1_ent_39

private noncomputable def p1_sub_41 : DagTree := DagTree.split p1_sub_37 69837050602 p1_sub_40

private noncomputable def p1_ent_42 : DagTree :=
  DagTree.entry 1856714 23077653 69835196448 [(2, .toTable 5), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889482, opp0 := 1096819477, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1889482, opp0 := 1096819477, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_ent_43 : DagTree :=
  DagTree.entry 1851399 23113728 69835227208 [(0, .toTable 0)]

private noncomputable def p1_sub_44 : DagTree := DagTree.split p1_ent_42 69837053162 p1_ent_43

private noncomputable def p1_ent_45 : DagTree :=
  DagTree.entry 1851415 23113736 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23113800, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23113800, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23179272, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23179272, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1096855560, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1096855560, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 68742590472, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 68742590472, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_46 : DagTree :=
  DagTree.entry 1851419 23113732 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593243, opp0 := 23113796, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593243, opp0 := 23113796, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1096855556, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1096855556, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p1_ent_47 : DagTree :=
  DagTree.entry 1851421 23113730 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23113794, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23113794, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23179266, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23179266, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1096855554, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1096855554, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 68742590466, next0 := 139628445792, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 68742590466, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_48 : DagTree := DagTree.split p1_ent_46 69837078651 p1_ent_47

private noncomputable def p1_sub_49 : DagTree := DagTree.split p1_ent_45 69837078647 p1_sub_48

private noncomputable def p1_sub_50 : DagTree := DagTree.split p1_sub_44 69837078607 p1_sub_49

private noncomputable def p1_sub_51 : DagTree := DagTree.split p1_sub_41 69837053114 p1_sub_50

noncomputable def p1_chunk_52 : DagTree := p1_sub_51

private noncomputable def p1_ent_53 : DagTree :=
  DagTree.entry 1856142 23109969 69835228192 [(1, .toTable 2), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857166, opp0 := 1096851793, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1857166, opp0 := 1096851793, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075597966, opp0 := 68742586705, next0 := 139628446752, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075597966, opp0 := 68742586705, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_54 : DagTree :=
  DagTree.entry 1856202 23109909 69835228192 [(1, .toTable 2), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857226, opp0 := 1096851733, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1857226, opp0 := 1096851733, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075598026, opp0 := 68742586645, next0 := 139628446752, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075598026, opp0 := 68742586645, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_55 : DagTree := DagTree.split p1_ent_53 69837084334 p1_ent_54

private noncomputable def p1_ent_56 : DagTree :=
  DagTree.entry 1884163 23080964 69835227208 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 23081028, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 23081028, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 23146500, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 23146500, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884227, opp0 := 1096822788, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884227, opp0 := 1096822788, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 68742557700, next0 := 139628445768, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075625987, opp0 := 68742557700, next0 := 139628445768, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_57 : DagTree :=
  DagTree.entry 1884166 23080961 69835227208 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23081025, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23081025, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23146497, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23146497, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884230, opp0 := 1096822785, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884230, opp0 := 1096822785, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 68742557697, next0 := 139628445768, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 68742557697, next0 := 139628445768, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_58 : DagTree := DagTree.split p1_ent_56 69837111371 p1_ent_57

private noncomputable def p1_sub_59 : DagTree := DagTree.split p1_sub_55 69837084394 p1_sub_58

private noncomputable def p1_ent_60 : DagTree :=
  DagTree.entry 1884179 23080972 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 23081036, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 23081036, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 23146508, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 23146508, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884243, opp0 := 1096822796, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884243, opp0 := 1096822796, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 68742557708, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075626003, opp0 := 68742557708, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_61 : DagTree :=
  DagTree.entry 1884182 23080969 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23081033, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23081033, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23146505, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23146505, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884246, opp0 := 1096822793, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884246, opp0 := 1096822793, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 68742557705, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 68742557705, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_62 : DagTree := DagTree.split p1_ent_60 69837111411 p1_ent_61

private noncomputable def p1_ent_63 : DagTree :=
  DagTree.entry 1884186 23080965 69835227232 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23081029, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23081029, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23146501, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23146501, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884250, opp0 := 1096822789, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884250, opp0 := 1096822789, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 68742557701, next0 := 139628445792, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 68742557701, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_64 : DagTree :=
  DagTree.entry 1888406 23077705 69835228192 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 23078729, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 23078729, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 23143241, next0 := 70909035552, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 23143241, next0 := 70909035552, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1096819529, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1096819529, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 68742554441, next0 := 139628446752, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075630230, opp0 := 68742554441, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_65 : DagTree :=
  DagTree.entry 1857166 23175505 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 56729937, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 56729937, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_66 : DagTree := DagTree.split p1_ent_64 69837116598 p1_ent_65

private noncomputable def p1_sub_67 : DagTree := DagTree.split p1_ent_63 69837111418 p1_sub_66

private noncomputable def p1_sub_68 : DagTree := DagTree.split p1_sub_62 69837111414 p1_sub_67

private noncomputable def p1_sub_69 : DagTree := DagTree.split p1_sub_59 69837111374 p1_sub_68

noncomputable def p1_chunk_70 : DagTree := p1_sub_69

noncomputable def p1_node_71 : DagTree := DagTree.split p1_chunk_52 69837078653 p1_chunk_70

noncomputable def p1_node_72 : DagTree := DagTree.split p1_node_34 69837050550 p1_node_71

private noncomputable def p1_ent_73 : DagTree :=
  DagTree.entry 1857226 23175445 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 56729877, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 56729877, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_74 : DagTree :=
  DagTree.entry 1921678 23110993 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030542, opp0 := 56665425, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69030542, opp0 := 56665425, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_75 : DagTree := DagTree.split p1_ent_73 69837151978 p1_ent_74

private noncomputable def p1_ent_76 : DagTree :=
  DagTree.entry 1921738 23110933 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030602, opp0 := 56665365, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69030602, opp0 := 56665365, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_77 : DagTree :=
  DagTree.entry 1922202 23110469 69835294752 [(4, .toTable 5), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p1_sub_78 : DagTree := DagTree.split p1_ent_76 69837216490 p1_ent_77

private noncomputable def p1_sub_79 : DagTree := DagTree.split p1_sub_75 69837216430 p1_sub_78

private noncomputable def p1_ent_80 : DagTree :=
  DagTree.entry 6029578 18874565 69835166224 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033674, opp0 := 18874581, next0 := 69835170336, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033674, opp0 := 18874581, next0 := 69835170336, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p1_ent_81 : DagTree :=
  DagTree.entry 6037779 18879180 69835179040 [(1, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p1_sub_82 : DagTree := DagTree.split p1_ent_80 69841195802 p1_ent_81

private noncomputable def p1_ent_83 : DagTree :=
  DagTree.entry 17571840 1052673 69828886594 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toMirror 5), (5, .toMirror 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_84 : DagTree :=
  DagTree.entry 17571840 1052736 69828886657 [(0, .toTable 1), (1, .toMirror 4), (2, .toTable 0), (3, .toTable 2), (4, .toMirror 5), (5, .toMirror 4), (6, .toMirror 4)]

private noncomputable def p1_sub_85 : DagTree := DagTree.split p1_ent_83 69846458434 p1_ent_84

private noncomputable def p1_sub_86 : DagTree := DagTree.split p1_sub_82 69841216819 p1_sub_85

private noncomputable def p1_sub_87 : DagTree := DagTree.split p1_sub_79 69837216954 p1_sub_86

noncomputable def p1_chunk_88 : DagTree := p1_sub_87

private noncomputable def p1_ent_89 : DagTree :=
  DagTree.entry 17571968 1052737 69828886786 []

private noncomputable def p1_ent_90 : DagTree :=
  DagTree.entry 17571841 1069120 69828903042 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 5), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_91 : DagTree := DagTree.split p1_ent_89 69846458754 p1_ent_90

private noncomputable def p1_ent_92 : DagTree :=
  DagTree.entry 17571845 1069122 69828903048 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 0), (3, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p1_ent_93 : DagTree :=
  DagTree.entry 17572097 1069248 69828903426 [(0, .toTable 0), (1, .toTable 3), (2, .toTable 4), (3, .toTable 4), (4, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p1_sub_94 : DagTree := DagTree.split p1_ent_92 69846474893 p1_ent_93

private noncomputable def p1_sub_95 : DagTree := DagTree.split p1_sub_91 69846474883 p1_sub_94

private noncomputable def p1_ent_96 : DagTree :=
  DagTree.entry 17572101 1069250 69828903432 [(0, .toTable 3)]

private noncomputable def p1_ent_97 : DagTree :=
  DagTree.entry 17571853 1101890 69828935824 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p1_sub_98 : DagTree := DagTree.split p1_ent_96 69846475533 p1_ent_97

private noncomputable def p1_ent_99 : DagTree :=
  DagTree.entry 17571969 1101888 69828935938 []

private noncomputable def p1_ent_100 : DagTree :=
  DagTree.entry 17571981 1101906 69828935968 []

private noncomputable def p1_ent_101 : DagTree :=
  DagTree.entry 17604613 1069130 69828935824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 17670149, opp0 := 1069146, next0 := 69829001376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 17670149, opp0 := 1069146, next0 := 69829001376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 6), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 17604629, opp0 := 1134666, next0 := 69829001376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 17604629, opp0 := 1134666, next0 := 69829001376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 3), (5, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (6, .toTable 3)]

private noncomputable def p1_sub_102 : DagTree := DagTree.split p1_ent_100 69846507949 p1_ent_101

private noncomputable def p1_sub_103 : DagTree := DagTree.split p1_ent_99 69846507907 p1_sub_102

private noncomputable def p1_sub_104 : DagTree := DagTree.split p1_sub_98 69846507677 p1_sub_103

private noncomputable def p1_sub_105 : DagTree := DagTree.split p1_sub_95 69846475523 p1_sub_104

noncomputable def p1_chunk_106 : DagTree := p1_sub_105

noncomputable def p1_node_107 : DagTree := DagTree.split p1_chunk_88 69846458497 p1_chunk_106

private noncomputable def p1_ent_108 : DagTree :=
  DagTree.entry 17571981 1167426 69829001488 []

private noncomputable def p1_ent_109 : DagTree :=
  DagTree.entry 17571969 3166272 69831000322 []

private noncomputable def p1_sub_110 : DagTree := DagTree.split p1_ent_108 69846573469 p1_ent_109

private noncomputable def p1_ent_111 : DagTree :=
  DagTree.entry 17588224 3149888 69831000193 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p1_ent_112 : DagTree :=
  DagTree.entry 17588352 3149889 69831000322 []

private noncomputable def p1_sub_113 : DagTree := DagTree.split p1_ent_111 69848588417 p1_ent_112

private noncomputable def p1_sub_114 : DagTree := DagTree.split p1_sub_110 69848572291 p1_sub_113

private noncomputable def p1_ent_115 : DagTree :=
  DagTree.entry 17571981 3199042 69831033104 []

private noncomputable def p1_ent_116 : DagTree :=
  DagTree.entry 17604741 3166282 69831033104 [(4, .toTable 4)]

private noncomputable def p1_sub_117 : DagTree := DagTree.split p1_ent_115 69848605085 p1_ent_116

private noncomputable def p1_ent_118 : DagTree :=
  DagTree.entry 17620992 3150016 69831033089 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_119 : DagTree :=
  DagTree.entry 17621184 3215619 69831098884 []

private noncomputable def p1_ent_120 : DagTree :=
  DagTree.entry 18092032 2621441 69830975554 []

private noncomputable def p1_sub_121 : DagTree := DagTree.split p1_ent_119 69848720068 p1_ent_120

private noncomputable def p1_sub_122 : DagTree := DagTree.split p1_ent_118 69848654081 p1_sub_121

private noncomputable def p1_sub_123 : DagTree := DagTree.split p1_sub_117 69848637845 p1_sub_122

private noncomputable def p1_sub_124 : DagTree := DagTree.split p1_sub_114 69848588674 p1_sub_123

noncomputable def p1_chunk_125 : DagTree := p1_sub_124

private noncomputable def p1_ent_126 : DagTree :=
  DagTree.entry 18096128 2625536 69830983745 [(0, .toMirror 5), (1, .toMirror 5), (2, .toTable 2), (3, .toTable 2), (4, .toMirror 6), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p1_ent_127 : DagTree :=
  DagTree.entry 18128896 2641920 69831032897 [(0, .toMirror 5), (1, .toMirror 5), (2, .toMirror 5), (3, .toMirror 5), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p1_sub_128 : DagTree := DagTree.split p1_ent_126 69849079873 p1_ent_127

private noncomputable def p1_ent_129 : DagTree :=
  DagTree.entry 18628739 2142284 69831033104 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p1_ent_130 : DagTree :=
  DagTree.entry 18632842 2138453 69831033376 []

private noncomputable def p1_sub_131 : DagTree := DagTree.split p1_ent_129 69849661843 p1_ent_130

private noncomputable def p1_sub_132 : DagTree := DagTree.split p1_sub_128 69849161793 p1_sub_131

private noncomputable def p1_ent_133 : DagTree :=
  DagTree.entry 18633866 2138965 69831034912 [(5, .toTable 5)]

private noncomputable def p1_ent_134 : DagTree :=
  DagTree.entry 19669253 1069258 69831000592 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093411077, opp0 := 68720545994, next0 := 139624219152, footprint := 9, threats := ⟨786435, 2654729, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 1093411077, opp0 := 68720545994, next0 := 139624219152, footprint := 118, threats := ⟨209429999808, 5600726, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_135 : DagTree := DagTree.split p1_ent_133 69849668778 p1_ent_134

private noncomputable def p1_ent_136 : DagTree :=
  DagTree.entry 19669249 1069760 69831001090 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (2, .toTable 1), (3, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (6, .toTable 5)]

private noncomputable def p1_ent_137 : DagTree :=
  DagTree.entry 19670273 1102528 69831034882 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 1168064, next0 := 70904842242, footprint := 72, threats := ⟨206159216640, 2654728, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 1168064, next0 := 70904842242, footprint := 55, threats := ⟨3271569603, 5600727, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 5296832, next0 := 70908971010, footprint := 68, threats := ⟨206158442496, 0, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 5296832, next0 := 70908971010, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720579264, next0 := 139624253442, footprint := 12, threats := ⟨798720, 2663050, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720579264, next0 := 139624253442, footprint := 115, threats := ⟨209429987523, 5592405, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_138 : DagTree :=
  DagTree.entry 20193280 544769 69831000130 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (4, .toMirror 6), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p1_sub_139 : DagTree := DagTree.split p1_ent_137 69850705155 p1_ent_138

private noncomputable def p1_sub_140 : DagTree := DagTree.split p1_ent_136 69850670339 p1_sub_139

private noncomputable def p1_sub_141 : DagTree := DagTree.split p1_sub_135 69850669845 p1_sub_140

private noncomputable def p1_sub_142 : DagTree := DagTree.split p1_sub_132 69849666218 p1_sub_141

noncomputable def p1_chunk_143 : DagTree := p1_sub_142

noncomputable def p1_node_144 : DagTree := DagTree.split p1_chunk_125 69849067586 p1_chunk_143

noncomputable def p1_node_145 : DagTree := DagTree.split p1_node_107 69846540437 p1_node_144

noncomputable def p1_node_146 : DagTree := DagTree.split p1_node_72 69837151918 p1_node_145

private noncomputable def p1_ent_147 : DagTree :=
  DagTree.entry 20193280 577536 69831032897 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (4, .toMirror 6), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p1_ent_148 : DagTree :=
  DagTree.entry 17620992 7344192 69835227265 [(2, .toTable 4)]

private noncomputable def p1_sub_149 : DagTree := DagTree.split p1_ent_147 69851226177 p1_ent_148

private noncomputable def p1_ent_150 : DagTree :=
  DagTree.entry 17621056 7409792 69835292929 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 17621057, opp0 := 1081151616, next0 := 70909034754, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 17621057, opp0 := 1081151616, next0 := 70909034754, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_151 : DagTree :=
  DagTree.entry 18112512 6819840 69835194433 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (2, .toMirror 5), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p1_sub_152 : DagTree := DagTree.split p1_ent_150 69852913985 p1_ent_151

private noncomputable def p1_sub_153 : DagTree := DagTree.split p1_sub_149 69852848257 p1_sub_152

private noncomputable def p1_ent_154 : DagTree :=
  DagTree.entry 18112576 6819841 69835194498 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18112832, opp0 := 6819969, next0 := 69835194882, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 18112832, opp0 := 6819969, next0 := 69835194882, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p1_ent_155 : DagTree :=
  DagTree.entry 18612365 6295890 69835170336 [(1, .toTable 4), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p1_sub_156 : DagTree := DagTree.split p1_ent_154 69853307074 p1_ent_155

private noncomputable def p1_ent_157 : DagTree :=
  DagTree.entry 18613014 6296777 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85721878, opp0 := 39851209, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85721878, opp0 := 39851209, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_158 : DagTree :=
  DagTree.entry 18613526 6296265 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85722390, opp0 := 39850697, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85722390, opp0 := 39850697, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_159 : DagTree := DagTree.split p1_ent_157 69853784886 p1_ent_158

private noncomputable def p1_sub_160 : DagTree := DagTree.split p1_sub_156 69853782701 p1_sub_159

private noncomputable def p1_sub_161 : DagTree := DagTree.split p1_sub_153 69853306945 p1_sub_160

noncomputable def p1_chunk_162 : DagTree := p1_sub_161

private noncomputable def p1_ent_163 : DagTree :=
  DagTree.entry 18613786 6296005 69835171872 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85722650, opp0 := 39850437, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85722650, opp0 := 39850437, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_164 : DagTree :=
  DagTree.entry 18616598 6293193 69835171872 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_165 : DagTree := DagTree.split p1_ent_163 69853785658 p1_ent_164

private noncomputable def p1_ent_166 : DagTree :=
  DagTree.entry 18616858 6292933 69835171872 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_ent_167 : DagTree :=
  DagTree.entry 18612877 6304082 69835179040 [(2, .toTable 2)]

private noncomputable def p1_sub_168 : DagTree := DagTree.split p1_ent_166 69853788730 p1_ent_167

private noncomputable def p1_sub_169 : DagTree := DagTree.split p1_sub_165 69853788470 p1_sub_168

private noncomputable def p1_ent_170 : DagTree :=
  DagTree.entry 18620691 6296268 69835179040 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p1_ent_171 : DagTree :=
  DagTree.entry 18632842 6299989 69835194912 []

private noncomputable def p1_sub_172 : DagTree := DagTree.split p1_ent_170 69853799731 p1_ent_171

private noncomputable def p1_ent_173 : DagTree :=
  DagTree.entry 18645645 6320466 69835228192 [(1, .toTable 2), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1092387469, opp0 := 68725797202, next0 := 139628446752, footprint := 6, threats := ⟨12480, 33296, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1092387469, opp0 := 68725797202, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8222159, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_174 : DagTree :=
  DagTree.entry 18653459 6312652 69835228192 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1092395283, opp0 := 68725789388, next0 := 139628446752, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1092395283, opp0 := 68725789388, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_175 : DagTree :=
  DagTree.entry 18628683 6402068 69835292832 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85737547, opp0 := 39956500, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85737547, opp0 := 39956500, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_176 : DagTree := DagTree.split p1_ent_174 69853881651 p1_ent_175

private noncomputable def p1_sub_177 : DagTree := DagTree.split p1_ent_173 69853873837 p1_sub_176

private noncomputable def p1_sub_178 : DagTree := DagTree.split p1_sub_172 69853827754 p1_sub_177

private noncomputable def p1_sub_179 : DagTree := DagTree.split p1_sub_169 69853791917 p1_sub_178

noncomputable def p1_chunk_180 : DagTree := p1_sub_179

noncomputable def p1_node_181 : DagTree := DagTree.split p1_chunk_162 69853785398 p1_chunk_180

private noncomputable def p1_ent_182 : DagTree :=
  DagTree.entry 18646669 6386002 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85755533, opp0 := 39940434, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85755533, opp0 := 39940434, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_183 : DagTree :=
  DagTree.entry 18711181 6321490 69835294752 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85820045, opp0 := 39875922, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85820045, opp0 := 39875922, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_184 : DagTree := DagTree.split p1_ent_182 69853941421 p1_ent_183

private noncomputable def p1_ent_185 : DagTree :=
  DagTree.entry 22822978 2142221 69835227280 [(0, .toTable 5), (1, .toTable 6), (2, .toTable 5), (4, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p1_ent_186 : DagTree :=
  DagTree.entry 1368064 50860032 69862490177 [(2, .toTable 1)]

private noncomputable def p1_sub_187 : DagTree := DagTree.split p1_ent_185 69858050258 p1_ent_186

private noncomputable def p1_sub_188 : DagTree := DagTree.split p1_sub_184 69854005933 p1_sub_187

private noncomputable def p1_ent_189 : DagTree :=
  DagTree.entry 1368128 50925568 69862555777 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68476992, opp0 := 50925569, next0 := 69929664642, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 68476992, opp0 := 50925569, next0 := 69929664642, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (3, .toTable 3), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1368129, opp0 := 68770402304, next0 := 138582032514, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1368129, opp0 := 68770402304, next0 := 138582032514, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_190 : DagTree :=
  DagTree.entry 1368128 52957184 69864587393 [(2, .toTable 3)]

private noncomputable def p1_sub_191 : DagTree := DagTree.split p1_ent_189 69863923905 p1_ent_190

private noncomputable def p1_ent_192 : DagTree :=
  DagTree.entry 1835022 52428865 69864525968 [(0, .toTable 4)]

private noncomputable def p1_ent_193 : DagTree :=
  DagTree.entry 1835158 52428873 69864526112 [(1, .toTable 4), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p1_ent_194 : DagTree :=
  DagTree.entry 1835162 52428869 69864526112 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p1_sub_195 : DagTree := DagTree.split p1_ent_193 69866361270 p1_ent_194

private noncomputable def p1_sub_196 : DagTree := DagTree.split p1_ent_192 69866360990 p1_sub_195

private noncomputable def p1_sub_197 : DagTree := DagTree.split p1_sub_191 69865955521 p1_sub_196

private noncomputable def p1_sub_198 : DagTree := DagTree.split p1_sub_188 69863858241 p1_sub_197

noncomputable def p1_chunk_199 : DagTree := p1_sub_198

private noncomputable def p1_ent_200 : DagTree :=
  DagTree.entry 1835782 52428993 69864526856 [(0, .toTable 4), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_201 : DagTree :=
  DagTree.entry 1835802 52428997 69864526880 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_202 : DagTree := DagTree.split p1_ent_200 69866362638 p1_ent_201

private noncomputable def p1_ent_203 : DagTree :=
  DagTree.entry 1835790 52430017 69864527888 [(0, .toTable 2)]

private noncomputable def p1_ent_204 : DagTree :=
  DagTree.entry 1835790 52433089 69864530960 []

private noncomputable def p1_sub_205 : DagTree := DagTree.split p1_ent_203 69866363678 p1_ent_204

private noncomputable def p1_sub_206 : DagTree := DagTree.split p1_sub_202 69866362682 p1_sub_205

private noncomputable def p1_ent_207 : DagTree :=
  DagTree.entry 1839258 52429125 69864530464 [(2, .toTable 2)]

private noncomputable def p1_ent_208 : DagTree :=
  DagTree.entry 1839886 52430033 69864532000 []

private noncomputable def p1_sub_209 : DagTree := DagTree.split p1_ent_207 69866369722 p1_ent_208

private noncomputable def p1_ent_210 : DagTree :=
  DagTree.entry 1839898 52430021 69864532000 []

private noncomputable def p1_ent_211 : DagTree :=
  DagTree.entry 1840398 52429521 69864532000 []

private noncomputable def p1_ent_212 : DagTree :=
  DagTree.entry 1843987 52433100 69864539168 [(2, .toTable 2)]

private noncomputable def p1_sub_213 : DagTree := DagTree.split p1_ent_211 69866372398 p1_ent_212

private noncomputable def p1_sub_214 : DagTree := DagTree.split p1_ent_210 69866371898 p1_sub_213

private noncomputable def p1_sub_215 : DagTree := DagTree.split p1_sub_209 69866371886 p1_sub_214

private noncomputable def p1_sub_216 : DagTree := DagTree.split p1_sub_206 69866366750 p1_sub_215

noncomputable def p1_chunk_217 : DagTree := p1_sub_216

noncomputable def p1_node_218 : DagTree := DagTree.split p1_chunk_199 69866361274 p1_chunk_217

noncomputable def p1_node_219 : DagTree := DagTree.split p1_node_181 69853921515 p1_node_218

private noncomputable def p1_ent_220 : DagTree :=
  DagTree.entry 1851419 52441156 69864554656 [(1, .toTable 1), (2, .toTable 4), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960283, opp0 := 56635460, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960283, opp0 := 56635460, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960283, opp0 := 1126182980, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 798912, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68960283, opp0 := 1126182980, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 7456543, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960283, opp0 := 68771917892, next0 := 138651140256, footprint := 40, threats := ⟨3222011904, 2928832, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68960283, opp0 := 68771917892, next0 := 138651140256, footprint := 87, threats := ⟨206208774339, 5326623, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_221 : DagTree :=
  DagTree.entry 1851675 52441284 69864555040 []

private noncomputable def p1_sub_222 : DagTree := DagTree.split p1_ent_220 69866406075 p1_ent_221

private noncomputable def p1_ent_223 : DagTree :=
  DagTree.entry 1855642 52437317 69864555040 [(1, .toTable 4)]

private noncomputable def p1_ent_224 : DagTree :=
  DagTree.entry 1876755 52449484 69864588320 [(3, .toTable 4)]

private noncomputable def p1_sub_225 : DagTree := DagTree.split p1_ent_223 69866410682 p1_ent_224

private noncomputable def p1_sub_226 : DagTree := DagTree.split p1_sub_222 69866406715 p1_sub_225

private noncomputable def p1_ent_227 : DagTree :=
  DagTree.entry 1884547 52441164 69864587792 []

private noncomputable def p1_ent_228 : DagTree :=
  DagTree.entry 1835414 56623177 69868720672 [(1, .toTable 1), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p1_sub_229 : DagTree := DagTree.split p1_ent_227 69866472339 p1_ent_228

private noncomputable def p1_ent_230 : DagTree :=
  DagTree.entry 1835790 56623297 69868721168 [(0, .toTable 1)]

private noncomputable def p1_ent_231 : DagTree :=
  DagTree.entry 1836315 56623812 69868722208 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p1_ent_232 : DagTree :=
  DagTree.entry 1836317 56623810 69868722208 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p1_sub_233 : DagTree := DagTree.split p1_ent_231 69870558523 p1_ent_232

private noncomputable def p1_sub_234 : DagTree := DagTree.split p1_ent_230 69870556958 p1_sub_233

private noncomputable def p1_sub_235 : DagTree := DagTree.split p1_sub_229 69870556086 p1_sub_234

private noncomputable def p1_sub_236 : DagTree := DagTree.split p1_sub_226 69866465075 p1_sub_235

noncomputable def p1_chunk_237 : DagTree := p1_sub_236

private noncomputable def p1_ent_238 : DagTree :=
  DagTree.entry 1836438 56623689 69868722208 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (6, .toTable 2)]

private noncomputable def p1_ent_239 : DagTree :=
  DagTree.entry 1836814 56623313 69868722208 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313550, opp0 := 1130365137, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313550, opp0 := 1130365137, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_sub_240 : DagTree := DagTree.split p1_ent_238 69870558646 p1_ent_239

private noncomputable def p1_ent_241 : DagTree :=
  DagTree.entry 1836826 56623301 69868722208 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313562, opp0 := 1130365125, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313562, opp0 := 1130365125, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_ent_242 : DagTree :=
  DagTree.entry 1836874 56623253 69868722208 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313610, opp0 := 1130365077, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313610, opp0 := 1130365077, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p1_sub_243 : DagTree := DagTree.split p1_ent_241 69870559034 p1_ent_242

private noncomputable def p1_sub_244 : DagTree := DagTree.split p1_sub_240 69870559022 p1_sub_243

private noncomputable def p1_ent_245 : DagTree :=
  DagTree.entry 1839258 56623173 69868724512 [(2, .toTable 4)]

private noncomputable def p1_ent_246 : DagTree :=
  DagTree.entry 1851483 56668164 69868781728 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960347, opp0 := 56733700, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960347, opp0 := 56733700, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960347, opp0 := 1130409988, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68960347, opp0 := 1130409988, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960347, opp0 := 68776144900, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68960347, opp0 := 68776144900, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_247 : DagTree := DagTree.split p1_ent_245 69870563770 p1_ent_246

private noncomputable def p1_ent_248 : DagTree :=
  DagTree.entry 1851739 56668292 69868782112 []

private noncomputable def p1_ent_249 : DagTree :=
  DagTree.entry 1884174 56635393 69868781648 [(0, .toTable 4)]

private noncomputable def p1_ent_250 : DagTree :=
  DagTree.entry 1884243 56635404 69868781728 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 56700940, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 56700940, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 1130377228, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 1130377228, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 68776112140, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 68776112140, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_251 : DagTree := DagTree.split p1_ent_249 69870665822 p1_ent_250

private noncomputable def p1_sub_252 : DagTree := DagTree.split p1_ent_248 69870633851 p1_sub_251

private noncomputable def p1_sub_253 : DagTree := DagTree.split p1_sub_247 69870633211 p1_sub_252

private noncomputable def p1_sub_254 : DagTree := DagTree.split p1_sub_244 69870559082 p1_sub_253

noncomputable def p1_chunk_255 : DagTree := p1_sub_254

noncomputable def p1_node_256 : DagTree := DagTree.split p1_chunk_237 69870558525 p1_chunk_255

private noncomputable def p1_ent_257 : DagTree :=
  DagTree.entry 1884246 56635401 69868781728 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993110, opp0 := 56700937, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993110, opp0 := 56700937, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993110, opp0 := 1130377225, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993110, opp0 := 1130377225, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993110, opp0 := 68776112137, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993110, opp0 := 68776112137, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_258 : DagTree :=
  DagTree.entry 1884250 56635397 69868781728 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993114, opp0 := 56700933, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993114, opp0 := 56700933, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993114, opp0 := 1130377221, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993114, opp0 := 1130377221, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993114, opp0 := 68776112133, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993114, opp0 := 68776112133, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_259 : DagTree := DagTree.split p1_ent_257 69870665974 p1_ent_258

private noncomputable def p1_ent_260 : DagTree :=
  DagTree.entry 1884499 56635532 69868782112 []

private noncomputable def p1_ent_261 : DagTree :=
  DagTree.entry 1884506 56635525 69868782112 []

private noncomputable def p1_sub_262 : DagTree := DagTree.split p1_ent_260 69870666611 p1_ent_261

private noncomputable def p1_sub_263 : DagTree := DagTree.split p1_sub_259 69870665978 p1_sub_262

private noncomputable def p1_ent_264 : DagTree :=
  DagTree.entry 5562432 53022720 69868847233 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72671296, opp0 := 53022721, next0 := 69935956098, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 72671296, opp0 := 53022721, next0 := 69935956098, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5562433, opp0 := 68772499456, next0 := 138588323970, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 5562433, opp0 := 68772499456, next0 := 138588323970, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_265 : DagTree :=
  DagTree.entry 6029569 52428992 69868720642 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138433, opp0 := 52433088, next0 := 69935833602, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73138433, opp0 := 52433088, next0 := 69935833602, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p1_sub_266 : DagTree := DagTree.split p1_ent_264 69874409665 p1_ent_265

private noncomputable def p1_ent_267 : DagTree :=
  DagTree.entry 6029594 52428997 69868720672 [(1, .toTable 1), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1126170821, next0 := 139661939232, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1126170821, next0 := 139661939232, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p1_ent_268 : DagTree :=
  DagTree.entry 6030618 52429509 69868722208 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725507354, opp0 := 1126171333, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725507354, opp0 := 1126171333, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p1_ent_269 : DagTree :=
  DagTree.entry 6031114 52429013 69868722208 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725507850, opp0 := 1126170837, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725507850, opp0 := 1126170837, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139978, opp0 := 68771905749, next0 := 138655307808, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73139978, opp0 := 68771905749, next0 := 138655307808, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_270 : DagTree := DagTree.split p1_ent_268 69874752826 p1_ent_269

private noncomputable def p1_sub_271 : DagTree := DagTree.split p1_ent_267 69874750266 p1_sub_270

private noncomputable def p1_sub_272 : DagTree := DagTree.split p1_sub_266 69874750211 p1_sub_271

private noncomputable def p1_sub_273 : DagTree := DagTree.split p1_sub_263 69870666618 p1_sub_272

noncomputable def p1_chunk_274 : DagTree := p1_sub_273

private noncomputable def p1_ent_275 : DagTree :=
  DagTree.entry 17620992 36704320 69864587393 [(2, .toTable 4)]

private noncomputable def p1_ent_276 : DagTree :=
  DagTree.entry 18128960 36196352 69864587393 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_277 : DagTree := DagTree.split p1_ent_275 69882208385 p1_ent_276

private noncomputable def p1_ent_278 : DagTree :=
  DagTree.entry 18128961 36196480 69864587522 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 3), (3, .toTable 6), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p1_ent_279 : DagTree :=
  DagTree.entry 18129088 36196353 69864587522 [(0, .toTable 1), (1, .toMirror 6), (2, .toMirror 6), (3, .toTable 5), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_280 : DagTree := DagTree.split p1_ent_278 69882716483 p1_ent_279

private noncomputable def p1_sub_281 : DagTree := DagTree.split p1_sub_277 69882716353 p1_sub_280

private noncomputable def p1_ent_282 : DagTree :=
  DagTree.entry 18129344 36196355 69864587780 [(1, .toTable 3)]

private noncomputable def p1_ent_283 : DagTree :=
  DagTree.entry 18129088 36261888 69864653057 [(0, .toMirror 6), (1, .toTable 5), (3, .toTable 5), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p1_sub_284 : DagTree := DagTree.split p1_ent_282 69882717124 p1_ent_283

private noncomputable def p1_ent_285 : DagTree :=
  DagTree.entry 19670273 34624192 69864556546 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 38818496, next0 := 70942492674, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 38818496, next0 := 70942492674, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 101733056, next0 := 71005407234, footprint := 72, threats := ⟨206159216640, 2654728, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 101733056, next0 := 71005407234, footprint := 55, threats := ⟨3271569603, 5600727, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68754100928, next0 := 139657775106, footprint := 24, threats := ⟨51118080, 2654792, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68754100928, next0 := 139657775106, footprint := 103, threats := ⟨209379668163, 5600663, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_286 : DagTree :=
  DagTree.entry 19701765 34623562 69864587408 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_287 : DagTree :=
  DagTree.entry 19702021 34623690 69864587792 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_288 : DagTree := DagTree.split p1_ent_286 69884289173 p1_ent_287

private noncomputable def p1_sub_289 : DagTree := DagTree.split p1_ent_285 69884226819 p1_sub_288

private noncomputable def p1_sub_290 : DagTree := DagTree.split p1_sub_284 69882782145 p1_sub_289

private noncomputable def p1_sub_291 : DagTree := DagTree.split p1_sub_281 69882716610 p1_sub_290

noncomputable def p1_chunk_292 : DagTree := p1_sub_291

noncomputable def p1_node_293 : DagTree := DagTree.split p1_chunk_274 69874753322 p1_chunk_292

noncomputable def p1_node_294 : DagTree := DagTree.split p1_node_256 69870665971 p1_node_293

noncomputable def p1_node_295 : DagTree := DagTree.split p1_node_219 69866383155 p1_node_294

noncomputable def p1_node_296 : DagTree := DagTree.split p1_node_146 69851193410 p1_node_295

private noncomputable def p1_ent_297 : DagTree :=
  DagTree.entry 19702037 34624202 69864588320 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 1)]

private noncomputable def p1_ent_298 : DagTree :=
  DagTree.entry 18112576 40374272 69868748929 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 5), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p1_sub_299 : DagTree := DagTree.split p1_ent_297 69884290357 p1_ent_298

private noncomputable def p1_ent_300 : DagTree :=
  DagTree.entry 18129088 40390656 69868781825 [(0, .toTable 5), (1, .toTable 4), (2, .toTable 5), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_301 : DagTree :=
  DagTree.entry 18612877 39850322 69868725280 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85721741, opp0 := 39851346, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85721741, opp0 := 39851346, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (6, .toTable 4)]

private noncomputable def p1_sub_302 : DagTree := DagTree.split p1_ent_300 69886910913 p1_ent_301

private noncomputable def p1_sub_303 : DagTree := DagTree.split p1_sub_299 69886861505 p1_sub_302

private noncomputable def p1_ent_304 : DagTree :=
  DagTree.entry 18646669 39874898 69868783648 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85755533, opp0 := 39940434, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85755533, opp0 := 39940434, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (6, .toTable 4)]

private noncomputable def p1_ent_305 : DagTree :=
  DagTree.entry 22323648 36196867 69868782596 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_sub_306 : DagTree := DagTree.split p1_ent_304 69887430317 p1_ent_305

private noncomputable def p1_ent_307 : DagTree :=
  DagTree.entry 22323265 36262016 69868847362 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 89432129, opp0 := 36262272, next0 := 69935956482, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 89432129, opp0 := 36262272, next0 := 69935956482, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22323521, opp0 := 68755738752, next0 := 138588324354, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 22323521, opp0 := 68755738752, next0 := 138588324354, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_308 : DagTree :=
  DagTree.entry 34365504 19959808 69864587393 [(1, .toTable 1)]

private noncomputable def p1_sub_309 : DagTree := DagTree.split p1_ent_307 69891170627 p1_ent_308

private noncomputable def p1_sub_310 : DagTree := DagTree.split p1_sub_306 69891106244 p1_sub_309

private noncomputable def p1_sub_311 : DagTree := DagTree.split p1_sub_303 69887338157 p1_sub_310

noncomputable def p1_chunk_312 : DagTree := p1_sub_311

private noncomputable def p1_ent_313 : DagTree :=
  DagTree.entry 34365760 19959936 69864587777 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (6, .toTable 1)]

private noncomputable def p1_ent_314 : DagTree :=
  DagTree.entry 34365761 19960448 69864588290 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 4), (6, .toTable 2)]

private noncomputable def p1_sub_315 : DagTree := DagTree.split p1_ent_313 69898953537 p1_ent_314

private noncomputable def p1_ent_316 : DagTree :=
  DagTree.entry 34366272 19959937 69864588290 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p1_ent_317 : DagTree :=
  DagTree.entry 34366274 19960961 69864589316 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p1_sub_318 : DagTree := DagTree.split p1_ent_316 69898954562 p1_ent_317

private noncomputable def p1_sub_319 : DagTree := DagTree.split p1_sub_315 69898954051 p1_sub_318

private noncomputable def p1_ent_320 : DagTree :=
  DagTree.entry 34366785 19960450 69864589316 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 2)]

private noncomputable def p1_ent_321 : DagTree :=
  DagTree.entry 34366272 20025472 69864653825 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p1_sub_322 : DagTree := DagTree.split p1_ent_320 69898956101 p1_ent_321

private noncomputable def p1_ent_323 : DagTree :=
  DagTree.entry 34366274 20025473 69864653828 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p1_ent_324 : DagTree :=
  DagTree.entry 34366785 20025984 69864654850 [(0, .toTable 3), (3, .toTable 0), (4, .toTable 4), (6, .toTable 3)]

private noncomputable def p1_ent_325 : DagTree :=
  DagTree.entry 34431297 19961472 69864654850 [(0, .toTable 3), (3, .toTable 0), (4, .toTable 4), (6, .toTable 0)]

private noncomputable def p1_sub_326 : DagTree := DagTree.split p1_ent_324 69899021635 p1_ent_325

private noncomputable def p1_sub_327 : DagTree := DagTree.split p1_ent_323 69899020102 p1_sub_326

private noncomputable def p1_sub_328 : DagTree := DagTree.split p1_sub_322 69899020097 p1_sub_327

private noncomputable def p1_sub_329 : DagTree := DagTree.split p1_sub_319 69898955590 p1_sub_328

noncomputable def p1_chunk_330 : DagTree := p1_sub_329

noncomputable def p1_node_331 : DagTree := DagTree.split p1_chunk_312 69898952897 p1_chunk_330

private noncomputable def p1_ent_332 : DagTree :=
  DagTree.entry 34869249 19406848 69864538178 [(1, .toTable 0)]

private noncomputable def p1_ent_333 : DagTree :=
  DagTree.entry 34869251 19406912 69864538244 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 2), (3, .toTable 5), (4, .toTable 0), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p1_sub_334 : DagTree := DagTree.split p1_ent_332 69899407427 p1_ent_333

private noncomputable def p1_ent_335 : DagTree :=
  DagTree.entry 34902019 19423296 69864587396 [(5, .toTable 3)]

private noncomputable def p1_ent_336 : DagTree :=
  DagTree.entry 36970496 17321984 69864554561 [(0, .toMirror 4), (1, .toTable 2), (2, .toMirror 4), (3, .toMirror 6), (4, .toTable 2), (5, .toMirror 5), (6, .toMirror 4)]

private noncomputable def p1_sub_337 : DagTree := DagTree.split p1_ent_335 69899489415 p1_ent_336

private noncomputable def p1_sub_338 : DagTree := DagTree.split p1_sub_334 69899407495 p1_sub_337

private noncomputable def p1_ent_339 : DagTree :=
  DagTree.entry 37003264 17322048 69864587393 [(5, .toTable 4)]

private noncomputable def p1_ent_340 : DagTree :=
  DagTree.entry 34366272 24154240 69868782593 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p1_sub_341 : DagTree := DagTree.split p1_ent_339 69901590657 p1_ent_340

private noncomputable def p1_ent_342 : DagTree :=
  DagTree.entry 34366274 24154241 69868782596 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p1_ent_343 : DagTree :=
  DagTree.entry 34366787 24220288 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 6)]

private noncomputable def p1_ent_344 : DagTree :=
  DagTree.entry 34398272 24186880 69868847233 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p1_sub_345 : DagTree := DagTree.split p1_ent_343 69903215943 p1_ent_344

private noncomputable def p1_sub_346 : DagTree := DagTree.split p1_ent_342 69903148870 p1_sub_345

private noncomputable def p1_sub_347 : DagTree := DagTree.split p1_sub_341 69903148865 p1_sub_346

private noncomputable def p1_sub_348 : DagTree := DagTree.split p1_sub_338 69901525057 p1_sub_347

noncomputable def p1_chunk_349 : DagTree := p1_sub_348

private noncomputable def p1_ent_350 : DagTree :=
  DagTree.entry 34399040 24187009 69868848130 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101507904, opp0 := 24188033, next0 := 69935958018, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 101507904, opp0 := 24188033, next0 := 69935958018, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p1_ent_351 : DagTree :=
  DagTree.entry 34431297 24154752 69868848130 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (6, .toTable 1)]

private noncomputable def p1_sub_352 : DagTree := DagTree.split p1_ent_350 69903247170 p1_ent_351

private noncomputable def p1_ent_353 : DagTree :=
  DagTree.entry 34431299 24155776 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 6)]

private noncomputable def p1_ent_354 : DagTree :=
  DagTree.entry 34432321 24154754 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p1_sub_355 : DagTree := DagTree.split p1_ent_353 69903280455 p1_ent_354

private noncomputable def p1_sub_356 : DagTree := DagTree.split p1_sub_352 69903279427 p1_sub_355

private noncomputable def p1_ent_357 : DagTree :=
  DagTree.entry 34922560 23662592 69868847233 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1097404416, next0 := 71009697921, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1097404416, next0 := 71009697921, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_358 : DagTree :=
  DagTree.entry 38560064 19960448 69868782593 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 0), (4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 0)]

private noncomputable def p1_sub_359 : DagTree := DagTree.split p1_ent_357 69903769793 p1_ent_358

private noncomputable def p1_ent_360 : DagTree :=
  DagTree.entry 38560065 20025984 69868848130 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (6, .toTable 0)]

private noncomputable def p1_ent_361 : DagTree :=
  DagTree.entry 38560067 20027008 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 6)]

private noncomputable def p1_ent_362 : DagTree :=
  DagTree.entry 38561089 20025986 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p1_sub_363 : DagTree := DagTree.split p1_ent_361 69907409223 p1_ent_362

private noncomputable def p1_sub_364 : DagTree := DagTree.split p1_ent_360 69907408195 p1_sub_363

private noncomputable def p1_sub_365 : DagTree := DagTree.split p1_sub_359 69907342657 p1_sub_364

private noncomputable def p1_sub_366 : DagTree := DagTree.split p1_sub_356 69903281477 p1_sub_365

noncomputable def p1_chunk_367 : DagTree := p1_sub_366

noncomputable def p1_node_368 : DagTree := DagTree.split p1_chunk_349 69903245505 p1_chunk_367

noncomputable def p1_node_369 : DagTree := DagTree.split p1_node_331 69899086147 p1_node_368

private noncomputable def p1_ent_370 : DagTree :=
  DagTree.entry 38625600 19960449 69868848130 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (6, .toTable 1)]

private noncomputable def p1_ent_371 : DagTree :=
  DagTree.entry 38625600 19961472 69868849153 [(0, .toTable 0), (4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 0)]

private noncomputable def p1_sub_372 : DagTree := DagTree.split p1_ent_370 69907473730 p1_ent_371

private noncomputable def p1_ent_373 : DagTree :=
  DagTree.entry 38625601 19961474 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p1_ent_374 : DagTree :=
  DagTree.entry 38625602 19961473 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toTable 6)]

private noncomputable def p1_sub_375 : DagTree := DagTree.split p1_ent_373 69907474757 p1_ent_374

private noncomputable def p1_sub_376 : DagTree := DagTree.split p1_sub_372 69907474753 p1_sub_375

private noncomputable def p1_ent_377 : DagTree :=
  DagTree.entry 38626624 19960451 69868849156 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p1_ent_378 : DagTree :=
  DagTree.entry 39592211 18880204 69868734496 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p1_sub_379 : DagTree := DagTree.split p1_ent_377 69907475780 p1_ent_378

private noncomputable def p1_ent_380 : DagTree :=
  DagTree.entry 51126784 1053120 69862441985 [(2, .toTable 4)]

private noncomputable def p1_ent_381 : DagTree :=
  DagTree.entry 51126529 1102016 69862490626 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 35))), (1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (6, .toTable 0)]

private noncomputable def p1_ent_382 : DagTree :=
  DagTree.entry 51126277 3166274 69864554632 [(1, .toTable 5)]

private noncomputable def p1_sub_383 : DagTree := DagTree.split p1_ent_381 69913617155 p1_ent_382

private noncomputable def p1_sub_384 : DagTree := DagTree.split p1_ent_380 69913568769 p1_sub_383

private noncomputable def p1_sub_385 : DagTree := DagTree.split p1_sub_379 69908326707 p1_sub_384

private noncomputable def p1_sub_386 : DagTree := DagTree.split p1_sub_376 69907474758 p1_sub_385

noncomputable def p1_chunk_387 : DagTree := p1_sub_386

private noncomputable def p1_ent_388 : DagTree :=
  DagTree.entry 51126529 3166400 69864555010 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (6, .toTable 0)]

private noncomputable def p1_ent_389 : DagTree :=
  DagTree.entry 51142656 3182656 69864587393 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_390 : DagTree := DagTree.split p1_ent_388 69915681539 p1_ent_389

private noncomputable def p1_ent_391 : DagTree :=
  DagTree.entry 52183171 2142300 69864587552 [(2, .toTable 4), (3, .toTable 4), (4, .toTable 5), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_392 : DagTree :=
  DagTree.entry 52183171 2207820 69864653072 [(0, .toTable 4), (3, .toTable 4), (4, .toTable 6), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_393 : DagTree := DagTree.split p1_ent_391 69916770723 p1_ent_392

private noncomputable def p1_sub_394 : DagTree := DagTree.split p1_sub_390 69915730049 p1_sub_393

private noncomputable def p1_ent_395 : DagTree :=
  DagTree.entry 51175424 7409728 69868847233 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_396 : DagTree :=
  DagTree.entry 52166797 6296402 69868725280 [(2, .toTable 1)]

private noncomputable def p1_sub_397 : DagTree := DagTree.split p1_ent_395 69920022657 p1_ent_396

private noncomputable def p1_ent_398 : DagTree :=
  DagTree.entry 52167821 6304594 69868734496 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p1_ent_399 : DagTree :=
  DagTree.entry 52175123 6297292 69868734496 [(2, .toTable 2), (4, .toTable 5), (6, .toTable 4)]

private noncomputable def p1_ent_400 : DagTree :=
  DagTree.entry 52207891 6313676 69868783648 []

private noncomputable def p1_sub_401 : DagTree := DagTree.split p1_ent_399 69920909619 p1_ent_400

private noncomputable def p1_sub_402 : DagTree := DagTree.split p1_ent_398 69920902317 p1_sub_401

private noncomputable def p1_sub_403 : DagTree := DagTree.split p1_sub_397 69920892077 p1_sub_402

private noncomputable def p1_sub_404 : DagTree := DagTree.split p1_sub_394 69916836243 p1_sub_403

noncomputable def p1_chunk_405 : DagTree := p1_sub_404

noncomputable def p1_node_406 : DagTree := DagTree.split p1_chunk_387 69915680909 p1_chunk_405

private noncomputable def p1_ent_407 : DagTree :=
  DagTree.entry 34869255 86515776 69931647112 [(0, .toTable 5)]

private noncomputable def p1_ent_408 : DagTree :=
  DagTree.entry 36966528 84410433 69931639042 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41160832, opp0 := 84410689, next0 := 69935833602, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 41160832, opp0 := 84410689, next0 := 69935833602, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966784, opp0 := 88604737, next0 := 69935833602, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966784, opp0 := 88604737, next0 := 69935833602, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966784, opp0 := 68803887169, next0 := 138651116034, footprint := 40, threats := ⟨3222011904, 2392576, 8256, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36966784, opp0 := 68803887169, next0 := 138651116034, footprint := 87, threats := ⟨206208774339, 5862879, 790659, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_409 : DagTree := DagTree.split p1_ent_407 69966516367 p1_ent_408

private noncomputable def p1_ent_410 : DagTree :=
  DagTree.entry 36966530 84418625 69931647236 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 2)]

private noncomputable def p1_ent_411 : DagTree :=
  DagTree.entry 36970624 84414528 69931647233 [(0, .toTable 4), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p1_sub_412 : DagTree := DagTree.split p1_ent_410 69968613766 p1_ent_411

private noncomputable def p1_sub_413 : DagTree := DagTree.split p1_sub_409 69968605570 p1_sub_412

private noncomputable def p1_ent_414 : DagTree :=
  DagTree.entry 36974592 84410371 69931647044 [(0, .toTable 0), (1, .toTable 2), (2, .toMirror 4), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_415 : DagTree :=
  DagTree.entry 36974600 84410375 69931647056 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p1_sub_416 : DagTree := DagTree.split p1_ent_414 69968621636 p1_ent_415

private noncomputable def p1_ent_417 : DagTree :=
  DagTree.entry 36974664 84410391 69931647136 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p1_ent_418 : DagTree :=
  DagTree.entry 36974592 84410560 69931647233 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_ent_419 : DagTree :=
  DagTree.entry 36975104 84410816 69931648001 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_420 : DagTree := DagTree.split p1_ent_418 69968621825 p1_ent_419

private noncomputable def p1_sub_421 : DagTree := DagTree.split p1_ent_417 69968621800 p1_sub_420

private noncomputable def p1_sub_422 : DagTree := DagTree.split p1_sub_416 69968621656 p1_sub_421

private noncomputable def p1_sub_423 : DagTree := DagTree.split p1_sub_413 69968617857 p1_sub_422

noncomputable def p1_chunk_424 : DagTree := p1_sub_423

private noncomputable def p1_ent_425 : DagTree :=
  DagTree.entry 36974616 84426759 69931663456 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168920, opp0 := 84426823, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 41168920, opp0 := 84426823, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 88621063, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 88621063, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 1158168583, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 2392064, 524289, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 1158168583, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 5863391, 274626, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 68803903495, next0 := 138651140256, footprint := 40, threats := ⟨3222011904, 2408448, 1, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 68803903495, next0 := 138651140256, footprint := 87, threats := ⟨206208774339, 5847007, 798914, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_426 : DagTree :=
  DagTree.entry 36982784 84418561 69931663426 [(0, .toTable 2), (1, .toMirror 5), (2, .toTable 0), (3, .toTable 2), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toTable 0)]

private noncomputable def p1_sub_427 : DagTree := DagTree.split p1_ent_425 69968638072 p1_ent_426

private noncomputable def p1_ent_428 : DagTree :=
  DagTree.entry 36982784 84418624 69931663489 [(0, .toMirror 5), (1, .toTable 2), (2, .toTable 0), (3, .toMirror 5), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 0)]

private noncomputable def p1_ent_429 : DagTree :=
  DagTree.entry 36982914 84418629 69931663624 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41177218, opp0 := 84418885, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 41177218, opp0 := 84418885, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983170, opp0 := 88612933, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36983170, opp0 := 88612933, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983170, opp0 := 68803895365, next0 := 138651140616, footprint := 40, threats := ⟨3222011904, 2392584, 8256, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36983170, opp0 := 68803895365, next0 := 138651140616, footprint := 87, threats := ⟨206208774339, 5862871, 790659, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_430 : DagTree := DagTree.split p1_ent_428 69968646273 p1_ent_429

private noncomputable def p1_sub_431 : DagTree := DagTree.split p1_sub_427 69968646210 p1_sub_430

private noncomputable def p1_ent_432 : DagTree :=
  DagTree.entry 36982914 84418881 69931663876 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41177218, opp0 := 84418885, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 41177218, opp0 := 84418885, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 88613185, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 88613185, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 1158160705, next0 := 71005405704, footprint := 72, threats := ⟨206159216640, 2392584, 524352, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 1158160705, next0 := 71005405704, footprint := 55, threats := ⟨3271569603, 5862871, 274563, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 68803895617, next0 := 138651140616, footprint := 40, threats := ⟨3222011904, 2392584, 8256, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 68803895617, next0 := 138651140616, footprint := 87, threats := ⟨206208774339, 5862871, 790659, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_433 : DagTree :=
  DagTree.entry 36986880 84414465 69931663426 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p1_sub_434 : DagTree := DagTree.split p1_ent_432 69968646790 p1_ent_433

private noncomputable def p1_ent_435 : DagTree :=
  DagTree.entry 36987008 84414784 69931663873 [(0, .toTable 2)]

private noncomputable def p1_ent_436 : DagTree :=
  DagTree.entry 36990976 84410435 69931663492 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_437 : DagTree :=
  DagTree.entry 36990976 84410561 69931663618 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_438 : DagTree := DagTree.split p1_ent_436 69968654468 p1_ent_437

private noncomputable def p1_sub_439 : DagTree := DagTree.split p1_ent_435 69968650881 p1_sub_438

private noncomputable def p1_sub_440 : DagTree := DagTree.split p1_sub_434 69968650306 p1_sub_439

private noncomputable def p1_sub_441 : DagTree := DagTree.split p1_sub_431 69968646538 p1_sub_440

noncomputable def p1_chunk_442 : DagTree := p1_sub_441

noncomputable def p1_node_443 : DagTree := DagTree.split p1_chunk_424 69968623105 p1_chunk_442

noncomputable def p1_node_444 : DagTree := DagTree.split p1_node_406 69920991539 p1_node_443

noncomputable def p1_node_445 : DagTree := DagTree.split p1_node_369 69907410245 p1_node_444

private noncomputable def p1_ent_446 : DagTree :=
  DagTree.entry 36974680 84459527 69931696288 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p1_ent_447 : DagTree :=
  DagTree.entry 36982786 84451329 69931696196 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_448 : DagTree := DagTree.split p1_ent_446 69968670968 p1_ent_447

private noncomputable def p1_ent_449 : DagTree :=
  DagTree.entry 36982785 84451392 69931696258 [(1, .toTable 0)]

private noncomputable def p1_ent_450 : DagTree :=
  DagTree.entry 36982787 84451520 69931696388 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_451 : DagTree := DagTree.split p1_ent_449 69968679043 p1_ent_450

private noncomputable def p1_sub_452 : DagTree := DagTree.split p1_sub_448 69968678982 p1_sub_451

private noncomputable def p1_ent_453 : DagTree :=
  DagTree.entry 36983299 84451776 69931697156 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_454 : DagTree :=
  DagTree.entry 36986944 84447233 69931696258 [(4, .toTable 1)]

private noncomputable def p1_sub_455 : DagTree := DagTree.split p1_ent_453 69968680455 p1_ent_454

private noncomputable def p1_ent_456 : DagTree :=
  DagTree.entry 36999298 84435009 69931696388 [(5, .toTable 0)]

private noncomputable def p1_ent_457 : DagTree :=
  DagTree.entry 37003264 84430848 69931696193 [(5, .toMirror 4)]

private noncomputable def p1_sub_458 : DagTree := DagTree.split p1_ent_456 69968695686 p1_ent_457

private noncomputable def p1_sub_459 : DagTree := DagTree.split p1_sub_455 69968683202 p1_sub_458

private noncomputable def p1_sub_460 : DagTree := DagTree.split p1_sub_452 69968679175 p1_sub_459

noncomputable def p1_chunk_461 : DagTree := p1_sub_460

private noncomputable def p1_ent_462 : DagTree :=
  DagTree.entry 37003392 84430912 69931696385 [(5, .toTable 4)]

private noncomputable def p1_ent_463 : DagTree :=
  DagTree.entry 37007360 84426944 69931696385 [(5, .toTable 4)]

private noncomputable def p1_sub_464 : DagTree := DagTree.split p1_ent_462 69968699777 p1_ent_463

private noncomputable def p1_ent_465 : DagTree :=
  DagTree.entry 37015552 84418563 69931696196 [(5, .toTable 4)]

private noncomputable def p1_ent_466 : DagTree :=
  DagTree.entry 37015552 84418752 69931696385 [(5, .toTable 4)]

private noncomputable def p1_sub_467 : DagTree := DagTree.split p1_ent_465 69968711748 p1_ent_466

private noncomputable def p1_sub_468 : DagTree := DagTree.split p1_sub_464 69968703745 p1_sub_467

private noncomputable def p1_ent_469 : DagTree :=
  DagTree.entry 37019648 84414467 69931696196 []

private noncomputable def p1_ent_470 : DagTree :=
  DagTree.entry 37019648 84414529 69931696258 []

private noncomputable def p1_sub_471 : DagTree := DagTree.split p1_ent_469 69968715844 p1_ent_470

private noncomputable def p1_ent_472 : DagTree :=
  DagTree.entry 37019776 84414785 69931696642 []

private noncomputable def p1_ent_473 : DagTree :=
  DagTree.entry 36962305 88604672 69935829058 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_ent_474 : DagTree :=
  DagTree.entry 36962309 88604674 69935829064 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_sub_475 : DagTree := DagTree.split p1_ent_473 69972791363 p1_ent_474

private noncomputable def p1_sub_476 : DagTree := DagTree.split p1_ent_472 69968716418 p1_sub_475

private noncomputable def p1_sub_477 : DagTree := DagTree.split p1_sub_471 69968715906 p1_sub_476

private noncomputable def p1_sub_478 : DagTree := DagTree.split p1_sub_468 69968711937 p1_sub_477

noncomputable def p1_chunk_479 : DagTree := p1_sub_478

noncomputable def p1_node_480 : DagTree := DagTree.split p1_chunk_461 69968699457 p1_chunk_479

private noncomputable def p1_ent_481 : DagTree :=
  DagTree.entry 36962325 88604682 69935829088 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_482 : DagTree :=
  DagTree.entry 36962437 88604738 69935829256 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 88604994, next0 := 69935833608, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 88604994, next0 := 69935833608, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 1162346562, next0 := 71009575176, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 1162346562, next0 := 71009575176, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 68808081474, next0 := 138655310088, footprint := 34, threats := ⟨3221225664, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 68808081474, next0 := 138655310088, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_483 : DagTree := DagTree.split p1_ent_481 69972791413 p1_ent_482

private noncomputable def p1_ent_484 : DagTree :=
  DagTree.entry 36962453 88604746 69935829280 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966549, opp0 := 88605002, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966549, opp0 := 88605002, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966549, opp0 := 1162346570, next0 := 71009575200, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36966549, opp0 := 1162346570, next0 := 71009575200, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966549, opp0 := 68808081482, next0 := 138655310112, footprint := 34, threats := ⟨3221225664, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966549, opp0 := 68808081482, next0 := 138655310112, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_485 : DagTree :=
  DagTree.entry 36962445 88608834 69935833360 [(0, .toTable 2), (1, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_sub_486 : DagTree := DagTree.split p1_ent_484 69972791733 p1_ent_485

private noncomputable def p1_sub_487 : DagTree := DagTree.split p1_sub_483 69972791693 p1_sub_486

private noncomputable def p1_ent_488 : DagTree :=
  DagTree.entry 36962957 88609090 69935834128 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_489 : DagTree :=
  DagTree.entry 36962973 88610114 69935835168 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_sub_490 : DagTree := DagTree.split p1_ent_488 69972797085 p1_ent_489

private noncomputable def p1_ent_491 : DagTree :=
  DagTree.entry 36963981 88609106 69935835168 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_ent_492 : DagTree :=
  DagTree.entry 36966402 88604673 69935833156 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966466, opp0 := 88604677, next0 := 69935833224, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966466, opp0 := 88604677, next0 := 69935833224, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966406, opp0 := 88604737, next0 := 69935833224, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966406, opp0 := 88604737, next0 := 69935833224, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966406, opp0 := 1162346497, next0 := 71009574984, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36966406, opp0 := 1162346497, next0 := 71009574984, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966406, opp0 := 68808081409, next0 := 138655309896, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966406, opp0 := 68808081409, next0 := 138655309896, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_493 : DagTree :=
  DagTree.entry 36966401 88604736 69935833218 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966403, opp0 := 1162346560, next0 := 71009575044, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 36966403, opp0 := 1162346560, next0 := 71009575044, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966403, opp0 := 68808081472, next0 := 138655309956, footprint := 33, threats := ⟨3221225475, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 36966403, opp0 := 68808081472, next0 := 138655309956, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_494 : DagTree := DagTree.split p1_ent_492 69972799558 p1_ent_493

private noncomputable def p1_sub_495 : DagTree := DagTree.split p1_ent_491 69972799149 p1_sub_494

private noncomputable def p1_sub_496 : DagTree := DagTree.split p1_sub_490 69972798141 p1_sub_495

private noncomputable def p1_sub_497 : DagTree := DagTree.split p1_sub_487 69972795805 p1_sub_496

noncomputable def p1_chunk_498 : DagTree := p1_sub_497

private noncomputable def p1_ent_499 : DagTree :=
  DagTree.entry 36966403 88604864 69935833348 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966659, opp0 := 88604868, next0 := 69935833608, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966659, opp0 := 88604868, next0 := 69935833608, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (2, .toTable 5), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966659, opp0 := 68808081600, next0 := 138655310340, footprint := 33, threats := ⟨3221225475, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 36966659, opp0 := 68808081600, next0 := 138655310340, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_500 : DagTree :=
  DagTree.entry 36966529 88604738 69935833348 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966785, opp0 := 88604742, next0 := 69935833608, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966785, opp0 := 88604742, next0 := 69935833608, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 88604994, next0 := 69935833608, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 88604994, next0 := 69935833608, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 1162346562, next0 := 71009575176, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 1162346562, next0 := 71009575176, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966533, opp0 := 68808081474, next0 := 138655310088, footprint := 34, threats := ⟨3221225664, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966533, opp0 := 68808081474, next0 := 138655310088, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_501 : DagTree := DagTree.split p1_ent_499 69972799751 p1_ent_500

private noncomputable def p1_ent_502 : DagTree :=
  DagTree.entry 36966915 88605120 69935834116 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36967939, opp0 := 88605124, next0 := 69935835144, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36967939, opp0 := 88605124, next0 := 69935835144, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966919, opp0 := 88606144, next0 := 69935835144, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966919, opp0 := 88606144, next0 := 69935835144, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966919, opp0 := 1162346944, next0 := 71009575944, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36966919, opp0 := 1162346944, next0 := 71009575944, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966919, opp0 := 68808081856, next0 := 138655310856, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966919, opp0 := 68808081856, next0 := 138655310856, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_503 : DagTree :=
  DagTree.entry 36966406 88612865 69935841352 [(0, .toTable 2), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982790, opp0 := 88612929, next0 := 69935857800, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982790, opp0 := 88612929, next0 := 69935857800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982790, opp0 := 1162354689, next0 := 71009599560, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36982790, opp0 := 1162354689, next0 := 71009599560, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982790, opp0 := 68808089601, next0 := 138655334472, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36982790, opp0 := 68808089601, next0 := 138655334472, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_504 : DagTree := DagTree.split p1_ent_502 69972801031 p1_ent_503

private noncomputable def p1_sub_505 : DagTree := DagTree.split p1_sub_501 69972799877 p1_sub_504

private noncomputable def p1_ent_506 : DagTree :=
  DagTree.entry 36966529 88612928 69935841538 [(2, .toTable 2)]

private noncomputable def p1_ent_507 : DagTree :=
  DagTree.entry 36970497 88608768 69935841346 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_508 : DagTree := DagTree.split p1_ent_506 69972808067 p1_ent_507

private noncomputable def p1_ent_509 : DagTree :=
  DagTree.entry 36970501 88608770 69935841352 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_510 : DagTree :=
  DagTree.entry 36970517 88608778 69935841376 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 5), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_511 : DagTree :=
  DagTree.entry 36970509 88608834 69935841424 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_512 : DagTree := DagTree.split p1_ent_510 69972811893 p1_ent_511

private noncomputable def p1_sub_513 : DagTree := DagTree.split p1_ent_509 69972811853 p1_sub_512

private noncomputable def p1_sub_514 : DagTree := DagTree.split p1_sub_508 69972811843 p1_sub_513

private noncomputable def p1_sub_515 : DagTree := DagTree.split p1_sub_505 69972807758 p1_sub_514

noncomputable def p1_chunk_516 : DagTree := p1_sub_515

noncomputable def p1_node_517 : DagTree := DagTree.split p1_chunk_498 69972799619 p1_chunk_516

noncomputable def p1_node_518 : DagTree := DagTree.split p1_node_480 69972791373 p1_node_517

private noncomputable def p1_ent_519 : DagTree :=
  DagTree.entry 36970625 88608832 69935841538 [(2, .toTable 2)]

private noncomputable def p1_ent_520 : DagTree :=
  DagTree.entry 36970637 88608850 69935841568 []

private noncomputable def p1_sub_521 : DagTree := DagTree.split p1_ent_519 69972812163 p1_ent_520

private noncomputable def p1_ent_522 : DagTree :=
  DagTree.entry 36970645 88608842 69935841568 [(2, .toTable 2)]

private noncomputable def p1_ent_523 : DagTree :=
  DagTree.entry 36974596 88604675 69935841352 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990980, opp0 := 88604739, next0 := 69935857800, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36990980, opp0 := 88604739, next0 := 69935857800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990980, opp0 := 1162346499, next0 := 71009599560, footprint := 66, threats := ⟨206158430400, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36990980, opp0 := 1162346499, next0 := 71009599560, footprint := 61, threats := ⟨3272355843, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990980, opp0 := 68808081411, next0 := 138655334472, footprint := 34, threats := ⟨3221225664, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36990980, opp0 := 68808081411, next0 := 138655334472, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_524 : DagTree := DagTree.split p1_ent_522 69972812213 p1_ent_523

private noncomputable def p1_sub_525 : DagTree := DagTree.split p1_sub_521 69972812205 p1_sub_524

private noncomputable def p1_ent_526 : DagTree :=
  DagTree.entry 36974612 88604683 69935841376 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 88604747, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 88604747, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1162346507, next0 := 71009599584, footprint := 66, threats := ⟨206158430400, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1162346507, next0 := 71009599584, footprint := 61, threats := ⟨3272355843, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 68808081419, next0 := 138655334496, footprint := 34, threats := ⟨3221225664, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 68808081419, next0 := 138655334496, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_527 : DagTree :=
  DagTree.entry 36974616 88604679 69935841376 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991000, opp0 := 88604743, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36991000, opp0 := 88604743, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 88621063, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 88621063, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 1162346503, next0 := 71009583264, footprint := 68, threats := ⟨206158442496, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 1162346503, next0 := 71009583264, footprint := 59, threats := ⟨3272343747, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974680, opp0 := 68808081415, next0 := 138655318176, footprint := 36, threats := ⟨3221237760, 2, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36974680, opp0 := 68808081415, next0 := 138655318176, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_528 : DagTree := DagTree.split p1_ent_526 69972815988 p1_ent_527

private noncomputable def p1_ent_529 : DagTree :=
  DagTree.entry 36974592 88604736 69935841409 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990976, opp0 := 88604737, next0 := 69935857794, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36990976, opp0 := 88604737, next0 := 69935857794, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990976, opp0 := 1162346560, next0 := 71009599617, footprint := 65, threats := ⟨206158430211, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 36990976, opp0 := 1162346560, next0 := 71009599617, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990976, opp0 := 68808081472, next0 := 138655334529, footprint := 33, threats := ⟨3221225475, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 36990976, opp0 := 68808081472, next0 := 138655334529, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_530 : DagTree :=
  DagTree.entry 36970525 88625218 69935857824 [(2, .toTable 6), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p1_ent_531 : DagTree :=
  DagTree.entry 36982790 88612873 69935857744 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982854, opp0 := 88612889, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982854, opp0 := 88612889, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982806, opp0 := 88612937, next0 := 69935857824, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982806, opp0 := 88612937, next0 := 69935857824, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982806, opp0 := 1162354697, next0 := 71009599584, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36982806, opp0 := 1162354697, next0 := 71009599584, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982806, opp0 := 68808089609, next0 := 138655334496, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36982806, opp0 := 68808089609, next0 := 138655334496, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_532 : DagTree := DagTree.split p1_ent_530 69972828349 p1_ent_531

private noncomputable def p1_sub_533 : DagTree := DagTree.split p1_ent_529 69972816001 p1_sub_532

private noncomputable def p1_sub_534 : DagTree := DagTree.split p1_sub_528 69972815992 p1_sub_533

private noncomputable def p1_sub_535 : DagTree := DagTree.split p1_sub_525 69972815948 p1_sub_534

noncomputable def p1_chunk_536 : DagTree := p1_sub_535

private noncomputable def p1_ent_537 : DagTree :=
  DagTree.entry 36982914 88612929 69935857924 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983170, opp0 := 88612933, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36983170, opp0 := 88612933, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 88613185, next0 := 69935858184, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 88613185, next0 := 69935858184, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 1162354753, next0 := 71009599752, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 1162354753, next0 := 71009599752, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982918, opp0 := 68808089665, next0 := 138655334664, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36982918, opp0 := 68808089665, next0 := 138655334664, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_538 : DagTree :=
  DagTree.entry 36990976 88604864 69935857921 [(2, .toTable 1)]

private noncomputable def p1_sub_539 : DagTree := DagTree.split p1_ent_537 69972840838 p1_ent_538

private noncomputable def p1_ent_540 : DagTree :=
  DagTree.entry 36982806 88645641 69935890528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048342, opp0 := 88645705, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37048342, opp0 := 88645705, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982870, opp0 := 88711177, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982870, opp0 := 88711177, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982870, opp0 := 1162387465, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36982870, opp0 := 1162387465, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982870, opp0 := 68808122377, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 0, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36982870, opp0 := 68808122377, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_541 : DagTree :=
  DagTree.entry 36982791 88645824 69935890696 []

private noncomputable def p1_sub_542 : DagTree := DagTree.split p1_ent_540 69972873334 p1_ent_541

private noncomputable def p1_sub_543 : DagTree := DagTree.split p1_sub_539 69972848897 p1_sub_542

private noncomputable def p1_ent_544 : DagTree :=
  DagTree.entry 36982918 88645697 69935890696 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048454, opp0 := 88645953, next0 := 69935956488, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37048454, opp0 := 88645953, next0 := 69935956488, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_545 : DagTree :=
  DagTree.entry 36983303 88646080 69935891464 [(0, .toTable 0)]

private noncomputable def p1_sub_546 : DagTree := DagTree.split p1_ent_544 69972873614 p1_ent_545

private noncomputable def p1_ent_547 : DagTree :=
  DagTree.entry 36983319 88646088 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048855, opp0 := 88647112, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37048855, opp0 := 88647112, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984343, opp0 := 88711624, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36984343, opp0 := 88711624, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984343, opp0 := 1162387912, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36984343, opp0 := 1162387912, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984343, opp0 := 68808122824, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 0, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36984343, opp0 := 68808122824, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_548 : DagTree :=
  DagTree.entry 36991232 88637632 69935890945 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056768, opp0 := 88637633, next0 := 69935956482, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37056768, opp0 := 88637633, next0 := 69935956482, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991233, opp0 := 88703168, next0 := 69935956482, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36991233, opp0 := 88703168, next0 := 69935956482, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991233, opp0 := 1162379456, next0 := 71009632770, footprint := 68, threats := ⟨206158442496, 2, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36991233, opp0 := 1162379456, next0 := 71009632770, footprint := 59, threats := ⟨3272343747, 8255453, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991233, opp0 := 68808114368, next0 := 138655367682, footprint := 36, threats := ⟨3221237760, 2, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36991233, opp0 := 68808114368, next0 := 138655367682, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_549 : DagTree :=
  DagTree.entry 36991233 88638144 69935891458 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056769, opp0 := 88639168, next0 := 69935958018, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37056769, opp0 := 88639168, next0 := 69935958018, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36992257, opp0 := 88703680, next0 := 69935958018, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36992257, opp0 := 88703680, next0 := 69935958018, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36992257, opp0 := 1162379968, next0 := 71009634306, footprint := 68, threats := ⟨206158442496, 2, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36992257, opp0 := 1162379968, next0 := 71009634306, footprint := 59, threats := ⟨3272343747, 8255453, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36992257, opp0 := 68808114880, next0 := 138655369218, footprint := 36, threats := ⟨3221237760, 2, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36992257, opp0 := 68808114880, next0 := 138655369218, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_550 : DagTree := DagTree.split p1_ent_548 69972882177 p1_ent_549

private noncomputable def p1_sub_551 : DagTree := DagTree.split p1_ent_547 69972874807 p1_sub_550

private noncomputable def p1_sub_552 : DagTree := DagTree.split p1_sub_546 69972874767 p1_sub_551

private noncomputable def p1_sub_553 : DagTree := DagTree.split p1_sub_543 69972873487 p1_sub_552

noncomputable def p1_chunk_554 : DagTree := p1_sub_553

noncomputable def p1_node_555 : DagTree := DagTree.split p1_chunk_536 69972840534 p1_chunk_554

private noncomputable def p1_ent_556 : DagTree :=
  DagTree.entry 36999174 88629249 69935890504 [(5, .toTable 4)]

private noncomputable def p1_ent_557 : DagTree :=
  DagTree.entry 36999297 88629312 69935890690 [(5, .toTable 4)]

private noncomputable def p1_sub_558 : DagTree := DagTree.split p1_ent_556 69972889678 p1_ent_557

private noncomputable def p1_ent_559 : DagTree :=
  DagTree.entry 37003269 88625154 69935890504 [(5, .toTable 4)]

private noncomputable def p1_ent_560 : DagTree :=
  DagTree.entry 37003285 88625162 69935890528 [(5, .toTable 4)]

private noncomputable def p1_sub_561 : DagTree := DagTree.split p1_ent_559 69972893773 p1_ent_560

private noncomputable def p1_sub_562 : DagTree := DagTree.split p1_sub_558 69972889987 p1_sub_561

private noncomputable def p1_ent_563 : DagTree :=
  DagTree.entry 37003393 88625216 69935890690 [(5, .toTable 4)]

private noncomputable def p1_ent_564 : DagTree :=
  DagTree.entry 37003413 88625226 69935890720 [(5, .toTable 4)]

private noncomputable def p1_sub_565 : DagTree := DagTree.split p1_ent_563 69972894083 p1_ent_564

private noncomputable def p1_ent_566 : DagTree :=
  DagTree.entry 37007364 88621059 69935890504 [(5, .toTable 4)]

private noncomputable def p1_ent_567 : DagTree :=
  DagTree.entry 37007380 88621067 69935890528 [(5, .toTable 4)]

private noncomputable def p1_ent_568 : DagTree :=
  DagTree.entry 37007360 88621120 69935890561 [(5, .toTable 4)]

private noncomputable def p1_sub_569 : DagTree := DagTree.split p1_ent_567 69972897908 p1_ent_568

private noncomputable def p1_sub_570 : DagTree := DagTree.split p1_ent_566 69972897868 p1_sub_569

private noncomputable def p1_sub_571 : DagTree := DagTree.split p1_sub_565 69972894133 p1_sub_570

private noncomputable def p1_sub_572 : DagTree := DagTree.split p1_sub_562 69972893813 p1_sub_571

noncomputable def p1_chunk_573 : DagTree := p1_sub_572

private noncomputable def p1_ent_574 : DagTree :=
  DagTree.entry 37015552 88612865 69935890498 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p1_ent_575 : DagTree :=
  DagTree.entry 37019648 88608769 69935890498 []

private noncomputable def p1_sub_576 : DagTree := DagTree.split p1_ent_574 69972906050 p1_ent_575

private noncomputable def p1_ent_577 : DagTree :=
  DagTree.entry 68476992 50925696 69929664769 []

private noncomputable def p1_ent_578 : DagTree :=
  DagTree.entry 68444225 52957312 69931663618 []

private noncomputable def p1_sub_579 : DagTree := DagTree.split p1_ent_577 69998141761 p1_ent_578

private noncomputable def p1_sub_580 : DagTree := DagTree.split p1_sub_576 69972910146 p1_sub_579

private noncomputable def p1_ent_581 : DagTree :=
  DagTree.entry 68943874 52428801 69931634756 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_ent_582 : DagTree :=
  DagTree.entry 68943882 52428805 69931634768 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_sub_583 : DagTree := DagTree.split p1_ent_581 70000578630 p1_ent_582

private noncomputable def p1_ent_584 : DagTree :=
  DagTree.entry 68943873 52428864 69931634818 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p1_ent_585 : DagTree :=
  DagTree.entry 68943878 52428865 69931634824 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p1_ent_586 : DagTree :=
  DagTree.entry 68943886 52428881 69931634848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_587 : DagTree := DagTree.split p1_ent_585 70000578702 p1_ent_586

private noncomputable def p1_sub_588 : DagTree := DagTree.split p1_ent_584 70000578691 p1_sub_587

private noncomputable def p1_sub_589 : DagTree := DagTree.split p1_sub_583 70000578650 p1_sub_588

private noncomputable def p1_sub_590 : DagTree := DagTree.split p1_sub_580 70000107843 p1_sub_589

noncomputable def p1_chunk_591 : DagTree := p1_sub_590

noncomputable def p1_node_592 : DagTree := DagTree.split p1_chunk_573 69972897921 p1_chunk_591

noncomputable def p1_node_593 : DagTree := DagTree.split p1_node_555 69972882691 p1_node_592

noncomputable def p1_node_594 : DagTree := DagTree.split p1_node_518 69972811933 p1_node_593

noncomputable def p1_node_595 : DagTree := DagTree.split p1_node_445 69968654594 p1_node_594

noncomputable def p1_node_596 : DagTree := DagTree.split p1_node_296 69884289813 p1_node_595

private noncomputable def p1_ent_597 : DagTree :=
  DagTree.entry 68943894 52428873 69931634848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p1_ent_598 : DagTree :=
  DagTree.entry 68943898 52428869 69931634848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p1_sub_599 : DagTree := DagTree.split p1_ent_597 70000578742 p1_ent_598

private noncomputable def p1_ent_600 : DagTree :=
  DagTree.entry 68943946 52428821 69931634848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_601 : DagTree :=
  DagTree.entry 68943886 52428993 69931634960 [(0, .toTable 1)]

private noncomputable def p1_sub_602 : DagTree := DagTree.split p1_ent_600 70000578794 p1_ent_601

private noncomputable def p1_sub_603 : DagTree := DagTree.split p1_sub_599 70000578746 p1_sub_602

private noncomputable def p1_ent_604 : DagTree :=
  DagTree.entry 68944022 52429129 69931635232 [(1, .toTable 5), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p1_ent_605 : DagTree :=
  DagTree.entry 68944142 52429009 69931635232 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948238, opp0 := 56623313, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948238, opp0 := 56623313, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685966, opp0 := 68771905745, next0 := 139724853792, footprint := 12, threats := ⟨798720, 565953, 65, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685966, opp0 := 68771905745, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_606 : DagTree := DagTree.split p1_ent_604 70000579254 p1_ent_605

private noncomputable def p1_ent_607 : DagTree :=
  DagTree.entry 68944150 52429001 69931635232 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138454, opp0 := 52433097, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73138454, opp0 := 52433097, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948246, opp0 := 56623305, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948246, opp0 := 56623305, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685974, opp0 := 68771905737, next0 := 139724853792, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685974, opp0 := 68771905737, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_608 : DagTree :=
  DagTree.entry 68944154 52428997 69931635232 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948250, opp0 := 56623301, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948250, opp0 := 56623301, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685978, opp0 := 68771905733, next0 := 139724853792, footprint := 12, threats := ⟨798720, 565953, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685978, opp0 := 68771905733, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_609 : DagTree := DagTree.split p1_ent_607 70000579382 p1_ent_608

private noncomputable def p1_sub_610 : DagTree := DagTree.split p1_sub_606 70000579374 p1_sub_609

private noncomputable def p1_sub_611 : DagTree := DagTree.split p1_sub_603 70000578846 p1_sub_610

noncomputable def p1_chunk_612 : DagTree := p1_sub_611

private noncomputable def p1_ent_613 : DagTree :=
  DagTree.entry 68944202 52428949 69931635232 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948298, opp0 := 56623253, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948298, opp0 := 56623253, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686026, opp0 := 68771905685, next0 := 139724853792, footprint := 12, threats := ⟨798720, 565888, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686026, opp0 := 68771905685, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7689567, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_614 : DagTree :=
  DagTree.entry 68944646 52429001 69931635728 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_sub_615 : DagTree := DagTree.split p1_ent_613 70000579434 p1_ent_614

private noncomputable def p1_ent_616 : DagTree :=
  DagTree.entry 68944662 52430025 69931636768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138966, opp0 := 52434121, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73138966, opp0 := 52434121, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68771906761, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565441, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68771906761, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7690014, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_617 : DagTree :=
  DagTree.entry 68945166 52429521 69931636768 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949262, opp0 := 56623825, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949262, opp0 := 56623825, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686990, opp0 := 68771906257, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565953, 65, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686990, opp0 := 68771906257, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_618 : DagTree := DagTree.split p1_ent_616 70000581430 p1_ent_617

private noncomputable def p1_sub_619 : DagTree := DagTree.split p1_sub_615 70000580374 p1_sub_618

private noncomputable def p1_ent_620 : DagTree :=
  DagTree.entry 68945174 52429513 69931636768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139478, opp0 := 52433609, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139478, opp0 := 52433609, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949270, opp0 := 56623817, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949270, opp0 := 56623817, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686998, opp0 := 68771906249, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686998, opp0 := 68771906249, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_621 : DagTree :=
  DagTree.entry 68945178 52429509 69931636768 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949274, opp0 := 56623813, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949274, opp0 := 56623813, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687002, opp0 := 68771906245, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565953, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687002, opp0 := 68771906245, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_622 : DagTree := DagTree.split p1_ent_620 70000581942 p1_ent_621

private noncomputable def p1_ent_623 : DagTree :=
  DagTree.entry 68945226 52429461 69931636768 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949322, opp0 := 56623765, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949322, opp0 := 56623765, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687050, opp0 := 68771906197, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565888, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687050, opp0 := 68771906197, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7689567, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_624 : DagTree :=
  DagTree.entry 68945434 52429253 69931636768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139738, opp0 := 52433349, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139738, opp0 := 52433349, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949530, opp0 := 56623557, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949530, opp0 := 56623557, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687258, opp0 := 68771905989, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565445, 65, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687258, opp0 := 68771905989, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7690010, 798850, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_625 : DagTree :=
  DagTree.entry 68945670 52429017 69931636768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139974, opp0 := 52433113, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139974, opp0 := 52433113, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949766, opp0 := 56623321, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949766, opp0 := 56623321, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687494, opp0 := 68771905753, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565441, 65, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687494, opp0 := 68771905753, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7690014, 798850, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_626 : DagTree := DagTree.split p1_ent_624 70000582202 p1_ent_625

private noncomputable def p1_sub_627 : DagTree := DagTree.split p1_ent_623 70000581994 p1_sub_626

private noncomputable def p1_sub_628 : DagTree := DagTree.split p1_sub_622 70000581946 p1_sub_627

private noncomputable def p1_sub_629 : DagTree := DagTree.split p1_sub_619 70000581934 p1_sub_628

noncomputable def p1_chunk_630 : DagTree := p1_sub_629

noncomputable def p1_node_631 : DagTree := DagTree.split p1_chunk_612 70000579386 p1_chunk_630

private noncomputable def p1_ent_632 : DagTree :=
  DagTree.entry 68964506 52437829 69931664416 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p1_ent_633 : DagTree :=
  DagTree.entry 68965002 52437333 69931664416 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159306, opp0 := 52438357, next0 := 69935859744, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73159306, opp0 := 52438357, next0 := 69935859744, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966026, opp0 := 56631637, next0 := 69935859744, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966026, opp0 := 56631637, next0 := 69935859744, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966026, opp0 := 1126179157, next0 := 71005407264, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68966026, opp0 := 1126179157, next0 := 71005407264, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966026, opp0 := 68771914069, next0 := 138651142176, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966026, opp0 := 68771914069, next0 := 138651142176, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_634 : DagTree := DagTree.split p1_ent_632 70000628922 p1_ent_633

private noncomputable def p1_ent_635 : DagTree :=
  DagTree.entry 68960283 52473924 69931696288 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73154587, opp0 := 52539460, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73154587, opp0 := 52539460, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025819, opp0 := 56668228, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69025819, opp0 := 56668228, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025819, opp0 := 68771950660, next0 := 138651238560, footprint := 40, threats := ⟨3222011904, 2928832, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69025819, opp0 := 68771950660, next0 := 138651238560, footprint := 87, threats := ⟨206208774339, 5326623, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_636 : DagTree :=
  DagTree.entry 68997274 52438853 69931698208 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73191578, opp0 := 52504389, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73191578, opp0 := 52504389, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062810, opp0 := 56633157, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062810, opp0 := 56633157, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062810, opp0 := 1126180677, next0 := 71005505568, footprint := 72, threats := ⟨206159216640, 794624, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 69062810, opp0 := 1126180677, next0 := 71005505568, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062810, opp0 := 68771915589, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062810, opp0 := 68771915589, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_637 : DagTree := DagTree.split p1_ent_635 70000656571 p1_ent_636

private noncomputable def p1_sub_638 : DagTree := DagTree.split p1_sub_634 70000629418 p1_sub_637

private noncomputable def p1_ent_639 : DagTree :=
  DagTree.entry 68998282 52437845 69931698208 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192586, opp0 := 52503381, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73192586, opp0 := 52503381, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063818, opp0 := 56632149, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063818, opp0 := 56632149, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063818, opp0 := 1126179669, next0 := 71005505568, footprint := 72, threats := ⟨206159216640, 794624, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 69063818, opp0 := 1126179669, next0 := 71005505568, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063818, opp0 := 68771914581, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69063818, opp0 := 68771914581, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_640 : DagTree :=
  DagTree.entry 68943878 56623105 69935829064 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_sub_641 : DagTree := DagTree.split p1_ent_639 70000696490 p1_ent_640

private noncomputable def p1_ent_642 : DagTree :=
  DagTree.entry 68943894 56623113 69935829088 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_643 : DagTree :=
  DagTree.entry 68943898 56623109 69935829088 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_644 : DagTree :=
  DagTree.entry 68943886 56623169 69935829136 [(0, .toTable 1)]

private noncomputable def p1_sub_645 : DagTree := DagTree.split p1_ent_643 70004772986 p1_ent_644

private noncomputable def p1_sub_646 : DagTree := DagTree.split p1_ent_642 70004772982 p1_sub_645

private noncomputable def p1_sub_647 : DagTree := DagTree.split p1_sub_641 70004772942 p1_sub_646

private noncomputable def p1_sub_648 : DagTree := DagTree.split p1_sub_638 70000695482 p1_sub_647

noncomputable def p1_chunk_649 : DagTree := p1_sub_648

private noncomputable def p1_ent_650 : DagTree :=
  DagTree.entry 68944014 56623185 69935829280 [(1, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p1_ent_651 : DagTree :=
  DagTree.entry 68944022 56623177 69935829280 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p1_sub_652 : DagTree := DagTree.split p1_ent_650 70004773294 p1_ent_651

private noncomputable def p1_ent_653 : DagTree :=
  DagTree.entry 68944026 56623173 69935829280 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p1_ent_654 : DagTree :=
  DagTree.entry 68944074 56623125 69935829280 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p1_sub_655 : DagTree := DagTree.split p1_ent_653 70004773306 p1_ent_654

private noncomputable def p1_sub_656 : DagTree := DagTree.split p1_sub_652 70004773302 p1_sub_655

private noncomputable def p1_ent_657 : DagTree :=
  DagTree.entry 68944151 56623816 69935830048 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948247, opp0 := 56624840, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948247, opp0 := 56624840, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945175, opp0 := 56627912, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68945175, opp0 := 56627912, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68776100552, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68776100552, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_658 : DagTree :=
  DagTree.entry 68944662 56623305 69935830048 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948758, opp0 := 56624329, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945686, opp0 := 56627401, next0 := 69935835168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68945686, opp0 := 56627401, next0 := 69935835168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68776100041, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68776100041, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_659 : DagTree := DagTree.split p1_ent_657 70004774199 p1_ent_658

private noncomputable def p1_ent_660 : DagTree :=
  DagTree.entry 68948110 56623441 69935833632 [(2, .toTable 1)]

private noncomputable def p1_ent_661 : DagTree :=
  DagTree.entry 68948118 56623433 69935833632 [(2, .toTable 2)]

private noncomputable def p1_ent_662 : DagTree :=
  DagTree.entry 68948122 56623429 69935833632 [(2, .toTable 2)]

private noncomputable def p1_sub_663 : DagTree := DagTree.split p1_ent_661 70004781750 p1_ent_662

private noncomputable def p1_sub_664 : DagTree := DagTree.split p1_ent_660 70004781742 p1_sub_663

private noncomputable def p1_sub_665 : DagTree := DagTree.split p1_sub_659 70004774710 p1_sub_664

private noncomputable def p1_sub_666 : DagTree := DagTree.split p1_sub_656 70004773354 p1_sub_665

noncomputable def p1_chunk_667 : DagTree := p1_sub_666

noncomputable def p1_node_668 : DagTree := DagTree.split p1_chunk_649 70004773022 p1_chunk_667

noncomputable def p1_node_669 : DagTree := DagTree.split p1_node_631 70000582438 p1_node_668

private noncomputable def p1_ent_670 : DagTree :=
  DagTree.entry 68948170 56623381 69935833632 [(2, .toTable 1)]

private noncomputable def p1_ent_671 : DagTree :=
  DagTree.entry 68948122 56631365 69935841568 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p1_sub_672 : DagTree := DagTree.split p1_ent_670 70004781802 p1_ent_671

private noncomputable def p1_ent_673 : DagTree :=
  DagTree.entry 68948622 56631633 69935842336 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 56632657, next0 := 69935859744, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 56632657, next0 := 69935859744, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_674 : DagTree :=
  DagTree.entry 68948682 56631573 69935842336 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 56632597, next0 := 69935859744, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 56632597, next0 := 69935859744, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_675 : DagTree := DagTree.split p1_ent_673 70004790958 p1_ent_674

private noncomputable def p1_sub_676 : DagTree := DagTree.split p1_sub_672 70004789690 p1_sub_675

private noncomputable def p1_ent_677 : DagTree :=
  DagTree.entry 68960259 56635392 69935857732 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960323, opp0 := 56635396, next0 := 69935857800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960323, opp0 := 56635396, next0 := 69935857800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960263, opp0 := 56635456, next0 := 69935857800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960263, opp0 := 56635456, next0 := 69935857800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960263, opp0 := 1130377216, next0 := 71009599560, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 68960263, opp0 := 1130377216, next0 := 71009599560, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960263, opp0 := 68776112128, next0 := 138655334472, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68960263, opp0 := 68776112128, next0 := 138655334472, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_678 : DagTree :=
  DagTree.entry 68964494 56631633 69935858208 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 1130373457, next0 := 71009600544, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 1130373457, next0 := 71009600544, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_679 : DagTree := DagTree.split p1_ent_677 70004817991 p1_ent_678

private noncomputable def p1_ent_680 : DagTree :=
  DagTree.entry 68964502 56631625 69935858208 [(1, .toTable 2)]

private noncomputable def p1_ent_681 : DagTree :=
  DagTree.entry 68964506 56631621 69935858208 [(1, .toTable 1)]

private noncomputable def p1_ent_682 : DagTree :=
  DagTree.entry 68964554 56631573 69935858208 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 1130373397, next0 := 71009600544, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 1130373397, next0 := 71009600544, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_683 : DagTree := DagTree.split p1_ent_681 70004822714 p1_ent_682

private noncomputable def p1_sub_684 : DagTree := DagTree.split p1_ent_680 70004822710 p1_sub_683

private noncomputable def p1_sub_685 : DagTree := DagTree.split p1_sub_679 70004822702 p1_sub_684

private noncomputable def p1_sub_686 : DagTree := DagTree.split p1_sub_676 70004791018 p1_sub_685

noncomputable def p1_chunk_687 : DagTree := p1_sub_686

private noncomputable def p1_ent_688 : DagTree :=
  DagTree.entry 68965518 56632145 69935859744 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998286, opp0 := 1130373969, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998286, opp0 := 1130373969, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998286, opp0 := 68776108881, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998286, opp0 := 68776108881, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_689 : DagTree :=
  DagTree.entry 68965530 56632133 69935859744 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998298, opp0 := 1130373957, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998298, opp0 := 1130373957, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998298, opp0 := 68776108869, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998298, opp0 := 68776108869, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_690 : DagTree := DagTree.split p1_ent_688 70004825262 p1_ent_689

private noncomputable def p1_ent_691 : DagTree :=
  DagTree.entry 68965578 56632085 69935859744 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998346, opp0 := 1130373909, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998346, opp0 := 1130373909, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998346, opp0 := 68776108821, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998346, opp0 := 68776108821, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_692 : DagTree :=
  DagTree.entry 68960263 56668160 69935890504 [(0, .toTable 0)]

private noncomputable def p1_sub_693 : DagTree := DagTree.split p1_ent_691 70004825322 p1_ent_692

private noncomputable def p1_sub_694 : DagTree := DagTree.split p1_sub_690 70004825274 p1_sub_693

private noncomputable def p1_ent_695 : DagTree :=
  DagTree.entry 68960279 56668168 69935890528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025815, opp0 := 56668232, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69025815, opp0 := 56668232, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960343, opp0 := 56733704, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960343, opp0 := 56733704, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960343, opp0 := 1130409992, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68960343, opp0 := 1130409992, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960343, opp0 := 68776144904, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68960343, opp0 := 68776144904, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_696 : DagTree :=
  DagTree.entry 68960285 56668162 69935890528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025821, opp0 := 56668226, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69025821, opp0 := 56668226, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960349, opp0 := 56733698, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68960349, opp0 := 56733698, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960349, opp0 := 1130409986, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68960349, opp0 := 1130409986, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68960349, opp0 := 68776144898, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68960349, opp0 := 68776144898, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_697 : DagTree := DagTree.split p1_ent_695 70004850807 p1_ent_696

private noncomputable def p1_ent_698 : DagTree :=
  DagTree.entry 68965006 56664401 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030542, opp0 := 56665425, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69030542, opp0 := 56665425, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 56729937, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 56729937, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1130406225, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1130406225, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68776141137, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68776141137, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_699 : DagTree :=
  DagTree.entry 68965066 56664341 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030602, opp0 := 56665365, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69030602, opp0 := 56665365, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 56729877, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 56729877, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1130406165, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1130406165, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68776141077, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68776141077, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_700 : DagTree :=
  DagTree.entry 68980890 56647749 69935890720 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69046426, opp0 := 56648005, next0 := 69935956512, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69046426, opp0 := 56648005, next0 := 69935956512, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68981146, opp0 := 56713285, next0 := 69935956512, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68981146, opp0 := 56713285, next0 := 69935956512, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142722714, opp0 := 68776124485, next0 := 139729109280, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142722714, opp0 := 68776124485, next0 := 139729109280, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_701 : DagTree := DagTree.split p1_ent_699 70004856554 p1_ent_700

private noncomputable def p1_sub_702 : DagTree := DagTree.split p1_ent_698 70004856494 p1_sub_701

private noncomputable def p1_sub_703 : DagTree := DagTree.split p1_sub_697 70004850813 p1_sub_702

private noncomputable def p1_sub_704 : DagTree := DagTree.split p1_sub_694 70004850767 p1_sub_703

noncomputable def p1_chunk_705 : DagTree := p1_sub_704

noncomputable def p1_node_706 : DagTree := DagTree.split p1_chunk_687 70004822762 p1_chunk_705

private noncomputable def p1_ent_707 : DagTree :=
  DagTree.entry 68985619 56643788 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69051155, opp0 := 56644812, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69051155, opp0 := 56644812, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68986643, opp0 := 56709324, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68986643, opp0 := 56709324, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142727443, opp0 := 68776120524, next0 := 139729110048, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142727443, opp0 := 68776120524, next0 := 139729110048, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_708 : DagTree :=
  DagTree.entry 68993027 56635396 69935890504 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058563, opp0 := 56635460, next0 := 69935956104, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058563, opp0 := 56635460, next0 := 69935956104, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993091, opp0 := 56700932, next0 := 69935956104, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993091, opp0 := 56700932, next0 := 69935956104, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993091, opp0 := 1130377220, next0 := 71009632392, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993091, opp0 := 1130377220, next0 := 71009632392, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993091, opp0 := 68776112132, next0 := 138655367304, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993091, opp0 := 68776112132, next0 := 138655367304, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_709 : DagTree := DagTree.split p1_ent_707 70004877107 p1_ent_708

private noncomputable def p1_ent_710 : DagTree :=
  DagTree.entry 68993038 56635409 69935890528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058574, opp0 := 56635473, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058574, opp0 := 56635473, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993102, opp0 := 56700945, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993102, opp0 := 56700945, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993102, opp0 := 1130377233, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993102, opp0 := 1130377233, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993102, opp0 := 68776112145, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993102, opp0 := 68776112145, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_711 : DagTree :=
  DagTree.entry 68993091 56635404 69935890576 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058627, opp0 := 56635420, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058627, opp0 := 56635420, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 56700940, next0 := 69935956128, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 56700940, next0 := 69935956128, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 1130377228, next0 := 71009632416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 1130377228, next0 := 71009632416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993107, opp0 := 68776112140, next0 := 138655367328, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993107, opp0 := 68776112140, next0 := 138655367328, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_712 : DagTree := DagTree.split p1_ent_710 70004883566 p1_ent_711

private noncomputable def p1_sub_713 : DagTree := DagTree.split p1_sub_709 70004883531 p1_sub_712

private noncomputable def p1_ent_714 : DagTree :=
  DagTree.entry 68997270 56632137 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062806, opp0 := 56633161, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062806, opp0 := 56633161, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 56697673, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 56697673, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 1130373961, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 1130373961, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68776108873, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68776108873, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_715 : DagTree :=
  DagTree.entry 72671296 53022848 69935956225 []

private noncomputable def p1_sub_716 : DagTree := DagTree.split p1_ent_714 70004888758 p1_ent_715

private noncomputable def p1_ent_717 : DagTree :=
  DagTree.entry 73146643 52433612 69935842336 []

private noncomputable def p1_ent_718 : DagTree :=
  DagTree.entry 84713605 36720714 69931696400 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p1_ent_719 : DagTree :=
  DagTree.entry 84729856 36769856 69931761793 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 88924160, opp0 := 36769857, next0 := 69935956098, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 88924160, opp0 := 36769857, next0 := 69935956098, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (3, .toTable 4), (4, .toMirror 6), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p1_sub_720 : DagTree := DagTree.split p1_ent_718 70016410005 p1_ent_719

private noncomputable def p1_sub_721 : DagTree := DagTree.split p1_ent_717 70008988979 p1_sub_720

private noncomputable def p1_sub_722 : DagTree := DagTree.split p1_sub_716 70008627521 p1_sub_721

private noncomputable def p1_sub_723 : DagTree := DagTree.split p1_sub_713 70004883667 p1_sub_722

noncomputable def p1_chunk_724 : DagTree := p1_sub_723

private noncomputable def p1_ent_725 : DagTree :=
  DagTree.entry 84730112 36769984 69931762177 [(1, .toTable 4)]

private noncomputable def p1_ent_726 : DagTree :=
  DagTree.entry 85737603 35696716 69931696400 []

private noncomputable def p1_sub_727 : DagTree := DagTree.split p1_ent_725 70016492289 p1_ent_726

private noncomputable def p1_ent_728 : DagTree :=
  DagTree.entry 84729920 40964224 69935956225 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1158471744, opp0 := 40964225, next0 := 71009698050, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1158471744, opp0 := 40964225, next0 := 71009698050, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 84729921, opp0 := 1114706048, next0 := 71009698050, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 84729921, opp0 := 1114706048, next0 := 71009698050, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p1_ent_729 : DagTree :=
  DagTree.entry 85221440 40374273 69935857794 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_730 : DagTree := DagTree.split p1_ent_728 70020686145 p1_ent_729

private noncomputable def p1_sub_731 : DagTree := DagTree.split p1_sub_727 70017434003 p1_sub_730

private noncomputable def p1_ent_732 : DagTree :=
  DagTree.entry 85221440 40374400 69935857921 []

private noncomputable def p1_ent_733 : DagTree :=
  DagTree.entry 85237952 40390912 69935890945 [(4, .toTable 5)]

private noncomputable def p1_sub_734 : DagTree := DagTree.split p1_ent_732 70021079361 p1_ent_733

private noncomputable def p1_ent_735 : DagTree :=
  DagTree.entry 85729555 39850700 69935842336 [(2, .toTable 2)]

private noncomputable def p1_ent_736 : DagTree :=
  DagTree.entry 85762323 39867084 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85827859, opp0 := 39868108, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85827859, opp0 := 39868108, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85763347, opp0 := 39932620, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 85763347, opp0 := 39932620, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1159504147, opp0 := 68759343820, next0 := 139729110048, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1159504147, opp0 := 68759343820, next0 := 139729110048, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_737 : DagTree :=
  DagTree.entry 101978120 17301511 69929541712 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (2, .toTable 3), (3, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p1_sub_738 : DagTree := DagTree.split p1_ent_736 70021653811 p1_ent_737

private noncomputable def p1_sub_739 : DagTree := DagTree.split p1_ent_735 70021571891 p1_sub_738

private noncomputable def p1_sub_740 : DagTree := DagTree.split p1_sub_734 70021128897 p1_sub_739

private noncomputable def p1_sub_741 : DagTree := DagTree.split p1_sub_731 70021079234 p1_sub_740

noncomputable def p1_chunk_742 : DagTree := p1_sub_741

noncomputable def p1_node_743 : DagTree := DagTree.split p1_chunk_724 70016491649 p1_chunk_742

noncomputable def p1_node_744 : DagTree := DagTree.split p1_node_706 70004871610 p1_node_743

noncomputable def p1_node_745 : DagTree := DagTree.split p1_node_669 70004781754 p1_node_744

private noncomputable def p1_ent_746 : DagTree :=
  DagTree.entry 101974144 19398720 69931634945 [(0, .toTable 4), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 4), (4, .toTable 1), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p1_ent_747 : DagTree :=
  DagTree.entry 101974656 19398976 69931635713 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_748 : DagTree := DagTree.split p1_ent_746 70033609089 p1_ent_747

private noncomputable def p1_ent_749 : DagTree :=
  DagTree.entry 101978115 19406916 69931647112 [(0, .toTable 4), (1, .toTable 2), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 23601220, next0 := 69935857800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 23601220, next0 := 69935857800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1093148740, next0 := 71005405320, footprint := 72, threats := ⟨206159216640, 262144, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1093148740, next0 := 71005405320, footprint := 55, threats := ⟨3271569603, 7993311, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68738883652, next0 := 138651140232, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68738883652, next0 := 138651140232, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_750 : DagTree :=
  DagTree.entry 101978115 19407040 69931647236 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p1_sub_751 : DagTree := DagTree.split p1_ent_749 70033625227 p1_ent_750

private noncomputable def p1_sub_752 : DagTree := DagTree.split p1_sub_748 70033610369 p1_sub_751

private noncomputable def p1_ent_753 : DagTree :=
  DagTree.entry 101978627 19407296 69931648004 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p1_ent_754 : DagTree :=
  DagTree.entry 101994499 19407044 69931663624 [(1, .toTable 1)]

private noncomputable def p1_sub_755 : DagTree := DagTree.split p1_ent_753 70033626631 p1_ent_754

private noncomputable def p1_ent_756 : DagTree :=
  DagTree.entry 101995011 19407300 69931664392 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189315, opp0 := 19408324, next0 := 69935859720, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106189315, opp0 := 19408324, next0 := 69935859720, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996035, opp0 := 23601604, next0 := 69935859720, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996035, opp0 := 23601604, next0 := 69935859720, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996035, opp0 := 68738884036, next0 := 138651142152, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996035, opp0 := 68738884036, next0 := 138651142152, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_757 : DagTree :=
  DagTree.entry 102010883 19423300 69931696264 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p1_sub_758 : DagTree := DagTree.split p1_ent_756 70033659403 p1_ent_757

private noncomputable def p1_sub_759 : DagTree := DagTree.split p1_sub_755 70033658123 p1_sub_758

private noncomputable def p1_sub_760 : DagTree := DagTree.split p1_sub_752 70033625351 p1_sub_759

noncomputable def p1_chunk_761 : DagTree := p1_sub_760

private noncomputable def p1_ent_762 : DagTree :=
  DagTree.entry 102010883 19423424 69931696388 [(5, .toTable 3)]

private noncomputable def p1_ent_763 : DagTree :=
  DagTree.entry 102011395 19423680 69931697156 []

private noncomputable def p1_sub_764 : DagTree := DagTree.split p1_ent_762 70033707271 p1_ent_763

private noncomputable def p1_ent_765 : DagTree :=
  DagTree.entry 104071680 17301952 69931635713 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toMirror 6), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p1_ent_766 : DagTree :=
  DagTree.entry 104075272 17309703 69931647056 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 4)]

private noncomputable def p1_sub_767 : DagTree := DagTree.split p1_ent_765 70035707393 p1_ent_766

private noncomputable def p1_sub_768 : DagTree := DagTree.split p1_sub_764 70033708551 p1_sub_767

private noncomputable def p1_ent_769 : DagTree :=
  DagTree.entry 104075392 17309763 69931647236 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_770 : DagTree :=
  DagTree.entry 104075400 17309767 69931647248 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_771 : DagTree := DagTree.split p1_ent_769 70035722628 p1_ent_770

private noncomputable def p1_ent_772 : DagTree :=
  DagTree.entry 104075656 17309783 69931647520 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_773 : DagTree :=
  DagTree.entry 104108040 17326087 69931696208 [(5, .toTable 0)]

private noncomputable def p1_ent_774 : DagTree :=
  DagTree.entry 104108160 17326147 69931696388 [(5, .toTable 0)]

private noncomputable def p1_sub_775 : DagTree := DagTree.split p1_ent_773 70035804248 p1_ent_774

private noncomputable def p1_sub_776 : DagTree := DagTree.split p1_ent_772 70035723176 p1_sub_775

private noncomputable def p1_sub_777 : DagTree := DagTree.split p1_sub_771 70035722648 p1_sub_776

private noncomputable def p1_sub_778 : DagTree := DagTree.split p1_sub_768 70035722328 p1_sub_777

noncomputable def p1_chunk_779 : DagTree := p1_sub_778

noncomputable def p1_node_780 : DagTree := DagTree.split p1_chunk_761 70033707147 p1_chunk_779

private noncomputable def p1_ent_781 : DagTree :=
  DagTree.entry 104108168 17326151 69931696400 [(5, .toTable 0)]

private noncomputable def p1_ent_782 : DagTree :=
  DagTree.entry 101975680 23593280 69935831041 [(0, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p1_sub_783 : DagTree := DagTree.split p1_ent_781 70035804568 p1_ent_782

private noncomputable def p1_ent_784 : DagTree :=
  DagTree.entry 101994499 23601344 69935857924 [(1, .toTable 1)]

private noncomputable def p1_ent_785 : DagTree :=
  DagTree.entry 101995011 23601600 69935858692 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996035, opp0 := 23601604, next0 := 69935859720, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996035, opp0 := 23601604, next0 := 69935859720, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 23602624, next0 := 69935859720, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 23602624, next0 := 69935859720, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 1097343424, next0 := 71009600520, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 1097343424, next0 := 71009600520, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68743078336, next0 := 138655335432, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68743078336, next0 := 138655335432, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_786 : DagTree := DagTree.split p1_ent_784 70037852423 p1_ent_785

private noncomputable def p1_sub_787 : DagTree := DagTree.split p1_sub_783 70037806721 p1_sub_786

private noncomputable def p1_ent_788 : DagTree :=
  DagTree.entry 101995015 23634368 69935891464 [(0, .toTable 0)]

private noncomputable def p1_ent_789 : DagTree :=
  DagTree.entry 101995031 23634376 69935891488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060567, opp0 := 23635400, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 102060567, opp0 := 23635400, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996055, opp0 := 23699912, next0 := 69935958048, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996055, opp0 := 23699912, next0 := 69935958048, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996055, opp0 := 1097376200, next0 := 71009634336, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 101996055, opp0 := 1097376200, next0 := 71009634336, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996055, opp0 := 68743111112, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996055, opp0 := 68743111112, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_790 : DagTree := DagTree.split p1_ent_788 70037886479 p1_ent_789

private noncomputable def p1_ent_791 : DagTree :=
  DagTree.entry 104075396 21504067 69935841544 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_792 : DagTree :=
  DagTree.entry 104075412 21504075 69935841568 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_793 : DagTree :=
  DagTree.entry 104075416 21504071 69935841568 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p1_sub_794 : DagTree := DagTree.split p1_ent_792 70039916980 p1_ent_793

private noncomputable def p1_sub_795 : DagTree := DagTree.split p1_ent_791 70039916940 p1_sub_794

private noncomputable def p1_sub_796 : DagTree := DagTree.split p1_sub_790 70037886519 p1_sub_795

private noncomputable def p1_sub_797 : DagTree := DagTree.split p1_sub_787 70037853703 p1_sub_796

noncomputable def p1_chunk_798 : DagTree := p1_sub_797

private noncomputable def p1_ent_799 : DagTree :=
  DagTree.entry 104108164 21520451 69935890696 [(5, .toTable 5)]

private noncomputable def p1_ent_800 : DagTree :=
  DagTree.entry 104108180 21520459 69935890720 [(5, .toTable 5)]

private noncomputable def p1_sub_801 : DagTree := DagTree.split p1_ent_799 70039998860 p1_ent_800

private noncomputable def p1_ent_802 : DagTree :=
  DagTree.entry 104108184 21520455 69935890720 [(5, .toTable 5)]

private noncomputable def p1_ent_803 : DagTree :=
  DagTree.entry 118235648 1069504 69929567233 [(4, .toTable 5)]

private noncomputable def p1_sub_804 : DagTree := DagTree.split p1_ent_802 70039998904 p1_ent_803

private noncomputable def p1_sub_805 : DagTree := DagTree.split p1_sub_801 70039998900 p1_sub_804

private noncomputable def p1_ent_806 : DagTree :=
  DagTree.entry 119292035 2207836 69931761952 []

private noncomputable def p1_ent_807 : DagTree :=
  DagTree.entry 119292035 6336604 69935890720 []

private noncomputable def p1_sub_808 : DagTree := DagTree.split p1_ent_806 70051053987 p1_ent_807

private noncomputable def p1_ent_809 : DagTree :=
  DagTree.entry 119292035 6402124 69935956240 []

private noncomputable def p1_ent_810 : DagTree :=
  DagTree.entry 36438080 219152384 70065852545 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_ent_811 : DagTree :=
  DagTree.entry 36438081 219152512 70065852674 [(2, .toTable 0)]

private noncomputable def p1_sub_812 : DagTree := DagTree.split p1_ent_810 70102290625 p1_ent_811

private noncomputable def p1_sub_813 : DagTree := DagTree.split p1_ent_809 70055248275 p1_sub_812

private noncomputable def p1_sub_814 : DagTree := DagTree.split p1_sub_808 70055182755 p1_sub_813

private noncomputable def p1_sub_815 : DagTree := DagTree.split p1_sub_805 70047802881 p1_sub_814

noncomputable def p1_chunk_816 : DagTree := p1_sub_815

noncomputable def p1_node_817 : DagTree := DagTree.split p1_chunk_798 70039916984 p1_chunk_816

noncomputable def p1_node_818 : DagTree := DagTree.split p1_node_780 70035804548 p1_node_817

private noncomputable def p1_ent_819 : DagTree :=
  DagTree.entry 36438083 219156608 70065856772 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 0), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p1_ent_820 : DagTree :=
  DagTree.entry 36438087 219164800 70065864968 [(0, .toTable 2)]

private noncomputable def p1_sub_821 : DagTree := DagTree.split p1_ent_819 70102294855 p1_ent_820

private noncomputable def p1_ent_822 : DagTree :=
  DagTree.entry 36454471 219164808 70065881360 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p1_ent_823 : DagTree :=
  DagTree.entry 36454487 219197576 70065914144 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_824 : DagTree := DagTree.split p1_ent_822 70102335831 p1_ent_823

private noncomputable def p1_sub_825 : DagTree := DagTree.split p1_sub_821 70102303055 p1_sub_824

private noncomputable def p1_ent_826 : DagTree :=
  DagTree.entry 36454743 219263112 70065979936 [(1, .toTable 1)]

private noncomputable def p1_ent_827 : DagTree :=
  DagTree.entry 36455767 219263624 70065981472 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 304891223, opp0 := 223457928, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 304891223, opp0 := 223457928, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 7206879, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40650071, opp0 := 487699080, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 40650071, opp0 := 487699080, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 7206879, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40650071, opp0 := 1293005448, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 40650071, opp0 := 1293005448, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40650071, opp0 := 68938740360, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 0, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40650071, opp0 := 68938740360, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_828 : DagTree := DagTree.split p1_ent_826 70102434679 p1_ent_827

private noncomputable def p1_ent_829 : DagTree :=
  DagTree.entry 36966402 218628097 70065856580 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_ent_830 : DagTree :=
  DagTree.entry 36966528 218628160 70065856769 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_ent_831 : DagTree :=
  DagTree.entry 36966401 218636288 70065864770 [(1, .toTable 2)]

private noncomputable def p1_sub_832 : DagTree := DagTree.split p1_ent_830 70102823297 p1_ent_831

private noncomputable def p1_sub_833 : DagTree := DagTree.split p1_ent_829 70102822982 p1_sub_832

private noncomputable def p1_sub_834 : DagTree := DagTree.split p1_sub_828 70102437239 p1_sub_833

private noncomputable def p1_sub_835 : DagTree := DagTree.split p1_sub_825 70102368631 p1_sub_834

noncomputable def p1_chunk_836 : DagTree := p1_sub_835

private noncomputable def p1_ent_837 : DagTree :=
  DagTree.entry 36966534 218636353 70065864968 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 2), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p1_ent_838 : DagTree :=
  DagTree.entry 36966542 218636609 70065865232 [(0, .toTable 1)]

private noncomputable def p1_sub_839 : DagTree := DagTree.split p1_ent_837 70102831502 p1_ent_838

private noncomputable def p1_ent_840 : DagTree :=
  DagTree.entry 36967054 218636625 70065865760 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_841 : DagTree :=
  DagTree.entry 36966542 218652737 70065881360 [(0, .toTable 2)]

private noncomputable def p1_sub_842 : DagTree := DagTree.split p1_ent_840 70102832814 p1_ent_841

private noncomputable def p1_sub_843 : DagTree := DagTree.split p1_sub_839 70102831774 p1_sub_842

private noncomputable def p1_ent_844 : DagTree :=
  DagTree.entry 36974680 218644487 70065881248 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305410136, opp0 := 222838791, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305410136, opp0 := 222838791, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168984, opp0 := 487079943, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 41168984, opp0 := 487079943, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168984, opp0 := 68938121223, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 41168984, opp0 := 68938121223, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_845 : DagTree :=
  DagTree.entry 36982786 218636289 70065881156 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_846 : DagTree := DagTree.split p1_ent_844 70102855928 p1_ent_845

private noncomputable def p1_ent_847 : DagTree :=
  DagTree.entry 36982785 218636352 70065881218 [(1, .toTable 0)]

private noncomputable def p1_ent_848 : DagTree :=
  DagTree.entry 36982787 218636480 70065881348 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_849 : DagTree :=
  DagTree.entry 36982912 218636352 70065881345 []

private noncomputable def p1_sub_850 : DagTree := DagTree.split p1_ent_848 70102864135 p1_ent_849

private noncomputable def p1_sub_851 : DagTree := DagTree.split p1_ent_847 70102864003 p1_sub_850

private noncomputable def p1_sub_852 : DagTree := DagTree.split p1_sub_846 70102863942 p1_sub_851

private noncomputable def p1_sub_853 : DagTree := DagTree.split p1_sub_843 70102847902 p1_sub_852

noncomputable def p1_chunk_854 : DagTree := p1_sub_853

noncomputable def p1_node_855 : DagTree := DagTree.split p1_chunk_836 70102831171 p1_chunk_854

private noncomputable def p1_ent_856 : DagTree :=
  DagTree.entry 36982918 218636361 70065881360 []

private noncomputable def p1_ent_857 : DagTree :=
  DagTree.entry 36983299 218636736 70065882116 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_858 : DagTree := DagTree.split p1_ent_856 70102864278 p1_ent_857

private noncomputable def p1_ent_859 : DagTree :=
  DagTree.entry 36986880 218632192 70065881153 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p1_ent_860 : DagTree :=
  DagTree.entry 36987008 218632256 70065881345 []

private noncomputable def p1_sub_861 : DagTree := DagTree.split p1_ent_859 70102868033 p1_ent_860

private noncomputable def p1_sub_862 : DagTree := DagTree.split p1_sub_858 70102865415 p1_sub_861

private noncomputable def p1_ent_863 : DagTree :=
  DagTree.entry 36990976 218628099 70065881156 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_864 : DagTree :=
  DagTree.entry 36990976 218628288 70065881345 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_865 : DagTree := DagTree.split p1_ent_863 70102872132 p1_ent_864

private noncomputable def p1_ent_866 : DagTree :=
  DagTree.entry 36986881 218664960 70065913922 [(0, .toTable 0), (2, .toTable 1), (3, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_867 : DagTree :=
  DagTree.entry 36986885 218664962 70065913928 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_868 : DagTree :=
  DagTree.entry 36986901 218664970 70065913952 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_869 : DagTree := DagTree.split p1_ent_867 70102900813 p1_ent_868

private noncomputable def p1_sub_870 : DagTree := DagTree.split p1_ent_866 70102900803 p1_sub_869

private noncomputable def p1_sub_871 : DagTree := DagTree.split p1_sub_865 70102872321 p1_sub_870

private noncomputable def p1_sub_872 : DagTree := DagTree.split p1_sub_862 70102868353 p1_sub_871

noncomputable def p1_chunk_873 : DagTree := p1_sub_872

private noncomputable def p1_ent_874 : DagTree :=
  DagTree.entry 36987072 218664961 70065914114 [(4, .toTable 1)]

private noncomputable def p1_ent_875 : DagTree :=
  DagTree.entry 36999310 218652753 70065914144 [(5, .toTable 3)]

private noncomputable def p1_sub_876 : DagTree := DagTree.split p1_ent_874 70102901186 p1_ent_875

private noncomputable def p1_ent_877 : DagTree :=
  DagTree.entry 37019648 218632193 70065913922 []

private noncomputable def p1_ent_878 : DagTree :=
  DagTree.entry 36986893 218730498 70065979472 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_879 : DagTree := DagTree.split p1_ent_877 70102933570 p1_ent_878

private noncomputable def p1_sub_880 : DagTree := DagTree.split p1_sub_876 70102913454 p1_sub_879

private noncomputable def p1_ent_881 : DagTree :=
  DagTree.entry 36986945 218730496 70065979522 [(1, .toTable 1)]

private noncomputable def p1_ent_882 : DagTree :=
  DagTree.entry 36986957 218730514 70065979552 []

private noncomputable def p1_sub_883 : DagTree := DagTree.split p1_ent_881 70102966467 p1_ent_882

private noncomputable def p1_ent_884 : DagTree :=
  DagTree.entry 36986965 218730506 70065979552 []

private noncomputable def p1_ent_885 : DagTree :=
  DagTree.entry 36987201 218730624 70065979906 [(1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_886 : DagTree :=
  DagTree.entry 36987203 218731136 70065980420 []

private noncomputable def p1_sub_887 : DagTree := DagTree.split p1_ent_885 70102967107 p1_ent_886

private noncomputable def p1_sub_888 : DagTree := DagTree.split p1_ent_884 70102966517 p1_sub_887

private noncomputable def p1_sub_889 : DagTree := DagTree.split p1_sub_883 70102966509 p1_sub_888

private noncomputable def p1_sub_890 : DagTree := DagTree.split p1_sub_880 70102966365 p1_sub_889

noncomputable def p1_chunk_891 : DagTree := p1_sub_890

noncomputable def p1_node_892 : DagTree := DagTree.split p1_chunk_873 70102900853 p1_chunk_891

noncomputable def p1_node_893 : DagTree := DagTree.split p1_node_855 70102864257 p1_node_892

noncomputable def p1_node_894 : DagTree := DagTree.split p1_node_818 70102290755 p1_node_893

noncomputable def p1_node_895 : DagTree := DagTree.split p1_node_745 70031519832 p1_node_894

private noncomputable def p1_ent_896 : DagTree :=
  DagTree.entry 36454743 223391880 70070108704 [(1, .toTable 1)]

private noncomputable def p1_ent_897 : DagTree :=
  DagTree.entry 36455767 223392392 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 304891223, opp0 := 223457928, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 304891223, opp0 := 223457928, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 7206879, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 491827848, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 5242880, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 491827848, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 3012575, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 1297134216, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 1297134216, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 68942869128, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 68942869128, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_898 : DagTree := DagTree.split p1_ent_896 70106563447 p1_ent_897

private noncomputable def p1_ent_899 : DagTree :=
  DagTree.entry 36962973 222826818 70070051872 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_900 : DagTree :=
  DagTree.entry 36966401 222822400 70070050882 [(1, .toTable 0)]

private noncomputable def p1_sub_901 : DagTree := DagTree.split p1_ent_899 70107014845 p1_ent_900

private noncomputable def p1_sub_902 : DagTree := DagTree.split p1_sub_898 70106566007 p1_sub_901

private noncomputable def p1_ent_903 : DagTree :=
  DagTree.entry 36966405 222822402 70070050888 [(1, .toTable 1)]

private noncomputable def p1_ent_904 : DagTree :=
  DagTree.entry 36966421 222822410 70070050912 [(1, .toTable 1)]

private noncomputable def p1_sub_905 : DagTree := DagTree.split p1_ent_903 70107017293 p1_ent_904

private noncomputable def p1_ent_906 : DagTree :=
  DagTree.entry 36966403 222822464 70070050948 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305401859, opp0 := 222822468, next0 := 70338486408, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305401859, opp0 := 222822468, next0 := 70338486408, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966407, opp0 := 491257920, next0 := 70338486408, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966407, opp0 := 491257920, next0 := 70338486408, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966407, opp0 := 1296564288, next0 := 71143792776, footprint := 80, threats := ⟨206208761856, 532608, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 36966407, opp0 := 1296564288, next0 := 71143792776, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966407, opp0 := 68942299200, next0 := 138789527688, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966407, opp0 := 68942299200, next0 := 138789527688, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_907 : DagTree :=
  DagTree.entry 36966533 222822466 70070051080 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305401989, opp0 := 222822722, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305401989, opp0 := 222822722, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966789, opp0 := 491257922, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966789, opp0 := 491257922, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966789, opp0 := 68942299202, next0 := 138789528072, footprint := 48, threats := ⟨3271557120, 532480, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966789, opp0 := 68942299202, next0 := 138789528072, footprint := 79, threats := ⟨206159229123, 7722975, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_908 : DagTree := DagTree.split p1_ent_906 70107017351 p1_ent_907

private noncomputable def p1_sub_909 : DagTree := DagTree.split p1_sub_905 70107017333 p1_sub_908

private noncomputable def p1_sub_910 : DagTree := DagTree.split p1_sub_902 70107017283 p1_sub_909

noncomputable def p1_chunk_911 : DagTree := p1_sub_910

private noncomputable def p1_ent_912 : DagTree :=
  DagTree.entry 36966549 222822474 70070051104 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305402005, opp0 := 222822730, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305402005, opp0 := 222822730, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966805, opp0 := 491257930, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36966805, opp0 := 491257930, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966805, opp0 := 1296564298, next0 := 71143793184, footprint := 80, threats := ⟨206208761856, 532480, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 36966805, opp0 := 1296564298, next0 := 71143793184, footprint := 47, threats := ⟨3222024387, 7722975, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966805, opp0 := 68942299210, next0 := 138789528096, footprint := 48, threats := ⟨3271557120, 532480, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966805, opp0 := 68942299210, next0 := 138789528096, footprint := 79, threats := ⟨206159229123, 7722975, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_913 : DagTree :=
  DagTree.entry 36966407 222830656 70070059144 [(0, .toTable 2)]

private noncomputable def p1_sub_914 : DagTree := DagTree.split p1_ent_912 70107017653 p1_ent_913

private noncomputable def p1_ent_915 : DagTree :=
  DagTree.entry 36970637 222826562 70070059280 []

private noncomputable def p1_ent_916 : DagTree :=
  DagTree.entry 36971165 222827842 70070061088 []

private noncomputable def p1_sub_917 : DagTree := DagTree.split p1_ent_915 70107029917 p1_ent_916

private noncomputable def p1_sub_918 : DagTree := DagTree.split p1_sub_914 70107025551 p1_sub_917

private noncomputable def p1_ent_919 : DagTree :=
  DagTree.entry 36972173 222826834 70070061088 []

private noncomputable def p1_ent_920 : DagTree :=
  DagTree.entry 36974680 222822407 70070059168 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305410136, opp0 := 222838791, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305410136, opp0 := 222838791, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 491257863, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 491257863, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 1296564231, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 1296564231, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 68942299143, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 68942299143, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_921 : DagTree := DagTree.split p1_ent_919 70107033261 p1_ent_920

private noncomputable def p1_ent_922 : DagTree :=
  DagTree.entry 36982790 222830593 70070075464 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305418246, opp0 := 222830657, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305418246, opp0 := 222830657, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982854, opp0 := 491266049, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36982854, opp0 := 491266049, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982854, opp0 := 68942307329, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36982854, opp0 := 68942307329, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_923 : DagTree :=
  DagTree.entry 36982791 222830664 70070075536 []

private noncomputable def p1_ent_924 : DagTree :=
  DagTree.entry 36982918 222830657 70070075656 []

private noncomputable def p1_sub_925 : DagTree := DagTree.split p1_ent_923 70107058327 p1_ent_924

private noncomputable def p1_sub_926 : DagTree := DagTree.split p1_ent_922 70107058254 p1_sub_925

private noncomputable def p1_sub_927 : DagTree := DagTree.split p1_sub_921 70107033848 p1_sub_926

private noncomputable def p1_sub_928 : DagTree := DagTree.split p1_sub_918 70107032253 p1_sub_927

noncomputable def p1_chunk_929 : DagTree := p1_sub_928

noncomputable def p1_node_930 : DagTree := DagTree.split p1_chunk_911 70107017613 p1_chunk_929

private noncomputable def p1_ent_931 : DagTree :=
  DagTree.entry 36983438 222830929 70070076448 []

private noncomputable def p1_ent_932 : DagTree :=
  DagTree.entry 36986881 222826496 70070075458 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_933 : DagTree := DagTree.split p1_ent_931 70107059886 p1_ent_932

private noncomputable def p1_ent_934 : DagTree :=
  DagTree.entry 36986885 222826498 70070075464 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p1_ent_935 : DagTree :=
  DagTree.entry 36990980 222822403 70070075464 [(2, .toTable 0)]

private noncomputable def p1_sub_936 : DagTree := DagTree.split p1_ent_934 70107062349 p1_ent_935

private noncomputable def p1_sub_937 : DagTree := DagTree.split p1_sub_933 70107062339 p1_sub_936

private noncomputable def p1_ent_938 : DagTree :=
  DagTree.entry 36990996 222822411 70070075488 [(2, .toTable 1)]

private noncomputable def p1_ent_939 : DagTree :=
  DagTree.entry 36990976 222822464 70070075521 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p1_sub_940 : DagTree := DagTree.split p1_ent_938 70107066484 p1_ent_939

private noncomputable def p1_ent_941 : DagTree :=
  DagTree.entry 36982798 222863361 70070108240 [(0, .toTable 1)]

private noncomputable def p1_ent_942 : DagTree :=
  DagTree.entry 36982862 222863377 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305418318, opp0 := 222928913, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305418318, opp0 := 222928913, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048398, opp0 := 491298833, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37048398, opp0 := 491298833, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048398, opp0 := 1296605201, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 532608, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 37048398, opp0 := 1296605201, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048398, opp0 := 68942340113, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37048398, opp0 := 68942340113, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_943 : DagTree :=
  DagTree.entry 36982870 222863369 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305418326, opp0 := 222928905, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305418326, opp0 := 222928905, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048406, opp0 := 491298825, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37048406, opp0 := 491298825, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048406, opp0 := 1296605193, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 532608, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 37048406, opp0 := 1296605193, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048406, opp0 := 68942340105, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37048406, opp0 := 68942340105, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_944 : DagTree := DagTree.split p1_ent_942 70107091182 p1_ent_943

private noncomputable def p1_sub_945 : DagTree := DagTree.split p1_ent_941 70107091038 p1_sub_944

private noncomputable def p1_sub_946 : DagTree := DagTree.split p1_sub_940 70107066497 p1_sub_945

private noncomputable def p1_sub_947 : DagTree := DagTree.split p1_sub_937 70107066444 p1_sub_946

noncomputable def p1_chunk_948 : DagTree := p1_sub_947

private noncomputable def p1_ent_949 : DagTree :=
  DagTree.entry 36984343 222863816 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305419799, opp0 := 222929352, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305419799, opp0 := 222929352, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37049879, opp0 := 491299272, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37049879, opp0 := 491299272, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37049879, opp0 := 1296605640, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 532608, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 37049879, opp0 := 1296605640, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37049879, opp0 := 68942340552, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37049879, opp0 := 68942340552, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_950 : DagTree :=
  DagTree.entry 36986883 222859264 70070108228 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_951 : DagTree := DagTree.split p1_ent_949 70107094583 p1_ent_950

private noncomputable def p1_ent_952 : DagTree :=
  DagTree.entry 36986891 222859268 70070108240 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_ent_953 : DagTree :=
  DagTree.entry 36986893 222859266 70070108240 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p1_sub_954 : DagTree := DagTree.split p1_ent_952 70107095131 p1_ent_953

private noncomputable def p1_sub_955 : DagTree := DagTree.split p1_sub_951 70107095111 p1_sub_954

private noncomputable def p1_ent_956 : DagTree :=
  DagTree.entry 36986955 222859284 70070108320 []

private noncomputable def p1_ent_957 : DagTree :=
  DagTree.entry 36986957 222859282 70070108320 []

private noncomputable def p1_sub_958 : DagTree := DagTree.split p1_ent_956 70107095275 p1_ent_957

private noncomputable def p1_ent_959 : DagTree :=
  DagTree.entry 36986965 222859274 70070108320 []

private noncomputable def p1_ent_960 : DagTree :=
  DagTree.entry 36990988 222855171 70070108240 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p1_ent_961 : DagTree :=
  DagTree.entry 36991052 222855187 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305426508, opp0 := 222920723, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305426508, opp0 := 222920723, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056588, opp0 := 491290643, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37056588, opp0 := 491290643, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056588, opp0 := 1296597011, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 37056588, opp0 := 1296597011, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056588, opp0 := 68942331923, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37056588, opp0 := 68942331923, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_962 : DagTree := DagTree.split p1_ent_960 70107099228 p1_ent_961

private noncomputable def p1_sub_963 : DagTree := DagTree.split p1_ent_959 70107095285 p1_sub_962

private noncomputable def p1_sub_964 : DagTree := DagTree.split p1_sub_958 70107095277 p1_sub_963

private noncomputable def p1_sub_965 : DagTree := DagTree.split p1_sub_955 70107095133 p1_sub_964

noncomputable def p1_chunk_966 : DagTree := p1_sub_965

noncomputable def p1_node_967 : DagTree := DagTree.split p1_chunk_948 70107091190 p1_chunk_966

noncomputable def p1_node_968 : DagTree := DagTree.split p1_node_930 70107058574 p1_node_967

private noncomputable def p1_ent_969 : DagTree :=
  DagTree.entry 36991060 222855179 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305426516, opp0 := 222920715, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305426516, opp0 := 222920715, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056596, opp0 := 491290635, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37056596, opp0 := 491290635, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056596, opp0 := 1296597003, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 37056596, opp0 := 1296597003, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056596, opp0 := 68942331915, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37056596, opp0 := 68942331915, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_970 : DagTree :=
  DagTree.entry 36991235 222855872 70070109188 []

private noncomputable def p1_sub_971 : DagTree := DagTree.split p1_ent_969 70107099380 p1_ent_970

private noncomputable def p1_ent_972 : DagTree :=
  DagTree.entry 37003293 222842946 70070108320 [(5, .toTable 1)]

private noncomputable def p1_ent_973 : DagTree :=
  DagTree.entry 37019653 222826506 70070108240 []

private noncomputable def p1_sub_974 : DagTree := DagTree.split p1_ent_972 70107111613 p1_ent_973

private noncomputable def p1_sub_975 : DagTree := DagTree.split p1_sub_971 70107100423 p1_sub_974

private noncomputable def p1_ent_976 : DagTree :=
  DagTree.entry 36986887 222924800 70070173768 [(0, .toTable 0)]

private noncomputable def p1_ent_977 : DagTree :=
  DagTree.entry 36986903 222924808 70070173792 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_sub_978 : DagTree := DagTree.split p1_ent_976 70107160655 p1_ent_977

private noncomputable def p1_ent_979 : DagTree :=
  DagTree.entry 36986907 222924804 70070173792 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_980 : DagTree :=
  DagTree.entry 36986909 222924802 70070173792 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p1_ent_981 : DagTree :=
  DagTree.entry 36987203 222924928 70070174212 []

private noncomputable def p1_sub_982 : DagTree := DagTree.split p1_ent_980 70107160701 p1_ent_981

private noncomputable def p1_sub_983 : DagTree := DagTree.split p1_ent_979 70107160699 p1_sub_982

private noncomputable def p1_sub_984 : DagTree := DagTree.split p1_sub_978 70107160695 p1_sub_983

private noncomputable def p1_sub_985 : DagTree := DagTree.split p1_sub_975 70107127893 p1_sub_984

noncomputable def p1_chunk_986 : DagTree := p1_sub_985

private noncomputable def p1_ent_987 : DagTree :=
  DagTree.entry 36991004 222920707 70070173792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 305426460, opp0 := 222920771, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 305426460, opp0 := 222920771, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 491356163, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 491356163, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 3995615, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 1296662531, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 1296662531, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 68942397443, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 68942397443, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_988 : DagTree :=
  DagTree.entry 41168904 218628103 70070059088 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p1_sub_989 : DagTree := DagTree.split p1_ent_987 70107164796 p1_ent_988

private noncomputable def p1_ent_990 : DagTree :=
  DagTree.entry 68943878 186646529 70065852488 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_ent_991 : DagTree :=
  DagTree.entry 68943894 186646537 70065852512 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_992 : DagTree := DagTree.split p1_ent_990 70134796366 p1_ent_991

private noncomputable def p1_sub_993 : DagTree := DagTree.split p1_sub_989 70111227992 p1_sub_992

private noncomputable def p1_ent_994 : DagTree :=
  DagTree.entry 68943898 186646533 70065852512 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_995 : DagTree :=
  DagTree.entry 68943875 186646592 70065852548 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_sub_996 : DagTree := DagTree.split p1_ent_994 70134796410 p1_ent_995

private noncomputable def p1_ent_997 : DagTree :=
  DagTree.entry 68943883 186646596 70065852560 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_ent_998 : DagTree :=
  DagTree.entry 68943886 186646593 70065852560 [(0, .toTable 1)]

private noncomputable def p1_ent_999 : DagTree :=
  DagTree.entry 68943879 186646720 70065852680 [(0, .toTable 1)]

private noncomputable def p1_sub_1000 : DagTree := DagTree.split p1_ent_998 70134796446 p1_ent_999

private noncomputable def p1_sub_1001 : DagTree := DagTree.split p1_ent_997 70134796443 p1_sub_1000

private noncomputable def p1_sub_1002 : DagTree := DagTree.split p1_sub_996 70134796423 p1_sub_1001

private noncomputable def p1_sub_1003 : DagTree := DagTree.split p1_sub_993 70134796406 p1_sub_1002

noncomputable def p1_chunk_1004 : DagTree := p1_sub_1003

noncomputable def p1_node_1005 : DagTree := DagTree.split p1_chunk_986 70107161415 p1_chunk_1004

private noncomputable def p1_ent_1006 : DagTree :=
  DagTree.entry 68943899 186646724 70065852704 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1007 : DagTree :=
  DagTree.entry 68944011 186646612 70065852704 [(1, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1008 : DagTree := DagTree.split p1_ent_1006 70134796603 p1_ent_1007

private noncomputable def p1_ent_1009 : DagTree :=
  DagTree.entry 68944014 186646609 70065852704 [(1, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1010 : DagTree :=
  DagTree.entry 68944022 186646601 70065852704 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1011 : DagTree := DagTree.split p1_ent_1009 70134796718 p1_ent_1010

private noncomputable def p1_sub_1012 : DagTree := DagTree.split p1_sub_1008 70134796715 p1_sub_1011

private noncomputable def p1_ent_1013 : DagTree :=
  DagTree.entry 68944026 186646597 70065852704 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1014 : DagTree :=
  DagTree.entry 68944074 186646549 70065852704 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1015 : DagTree := DagTree.split p1_ent_1013 70134796730 p1_ent_1014

private noncomputable def p1_ent_1016 : DagTree :=
  DagTree.entry 68944135 186646728 70065852944 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p1_ent_1017 : DagTree :=
  DagTree.entry 68944151 186647240 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1018 : DagTree :=
  DagTree.entry 68944411 186646980 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1019 : DagTree := DagTree.split p1_ent_1017 70134797623 p1_ent_1018

private noncomputable def p1_sub_1020 : DagTree := DagTree.split p1_ent_1016 70134797079 p1_sub_1019

private noncomputable def p1_sub_1021 : DagTree := DagTree.split p1_sub_1015 70134796778 p1_sub_1020

private noncomputable def p1_sub_1022 : DagTree := DagTree.split p1_sub_1012 70134796726 p1_sub_1021

noncomputable def p1_chunk_1023 : DagTree := p1_sub_1022

private noncomputable def p1_ent_1024 : DagTree :=
  DagTree.entry 68944647 186646744 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1025 : DagTree :=
  DagTree.entry 68944654 186646737 70065853472 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1026 : DagTree := DagTree.split p1_ent_1024 70134798119 p1_ent_1025

private noncomputable def p1_ent_1027 : DagTree :=
  DagTree.entry 68944662 186646729 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1028 : DagTree :=
  DagTree.entry 68944666 186646725 70065853472 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1029 : DagTree := DagTree.split p1_ent_1027 70134798134 p1_ent_1028

private noncomputable def p1_sub_1030 : DagTree := DagTree.split p1_sub_1026 70134798126 p1_sub_1029

private noncomputable def p1_ent_1031 : DagTree :=
  DagTree.entry 68944714 186646677 70065853472 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1032 : DagTree :=
  DagTree.entry 68948107 186646868 70065857056 [(2, .toTable 2)]

private noncomputable def p1_sub_1033 : DagTree := DagTree.split p1_ent_1031 70134798186 p1_ent_1032

private noncomputable def p1_ent_1034 : DagTree :=
  DagTree.entry 68948110 186646865 70065857056 [(2, .toTable 2)]

private noncomputable def p1_ent_1035 : DagTree :=
  DagTree.entry 68948118 186646857 70065857056 [(2, .toTable 2)]

private noncomputable def p1_ent_1036 : DagTree :=
  DagTree.entry 68948122 186646853 70065857056 [(2, .toTable 2)]

private noncomputable def p1_sub_1037 : DagTree := DagTree.split p1_ent_1035 70134805174 p1_ent_1036

private noncomputable def p1_sub_1038 : DagTree := DagTree.split p1_ent_1034 70134805166 p1_sub_1037

private noncomputable def p1_sub_1039 : DagTree := DagTree.split p1_sub_1033 70134805163 p1_sub_1038

private noncomputable def p1_sub_1040 : DagTree := DagTree.split p1_sub_1030 70134798138 p1_sub_1039

noncomputable def p1_chunk_1041 : DagTree := p1_sub_1040

noncomputable def p1_node_1042 : DagTree := DagTree.split p1_chunk_1023 70134797883 p1_chunk_1041

noncomputable def p1_node_1043 : DagTree := DagTree.split p1_node_1005 70134796559 p1_node_1042

noncomputable def p1_node_1044 : DagTree := DagTree.split p1_node_968 70107099372 p1_node_1043

private noncomputable def p1_ent_1045 : DagTree :=
  DagTree.entry 68948170 186646805 70065857056 [(2, .toTable 2)]

private noncomputable def p1_ent_1046 : DagTree :=
  DagTree.entry 68948247 186648264 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337383703, opp0 := 190842568, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337383703, opp0 := 190842568, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73142551, opp0 := 455083720, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73142551, opp0 := 455083720, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_sub_1047 : DagTree := DagTree.split p1_ent_1045 70134805226 p1_ent_1046

private noncomputable def p1_ent_1048 : DagTree :=
  DagTree.entry 68948507 186648004 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337383963, opp0 := 190842308, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337383963, opp0 := 190842308, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73142811, opp0 := 455083460, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73142811, opp0 := 455083460, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_ent_1049 : DagTree :=
  DagTree.entry 68948743 186647768 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337384199, opp0 := 190842072, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337384199, opp0 := 190842072, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143047, opp0 := 455083224, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73143047, opp0 := 455083224, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_sub_1050 : DagTree := DagTree.split p1_ent_1048 70134807099 p1_ent_1049

private noncomputable def p1_sub_1051 : DagTree := DagTree.split p1_sub_1047 70134806839 p1_sub_1050

private noncomputable def p1_ent_1052 : DagTree :=
  DagTree.entry 68948750 186647761 70065858592 []

private noncomputable def p1_ent_1053 : DagTree :=
  DagTree.entry 68948758 186647753 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337384214, opp0 := 190842057, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337384214, opp0 := 190842057, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143062, opp0 := 455083209, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73143062, opp0 := 455083209, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_sub_1054 : DagTree := DagTree.split p1_ent_1052 70134807342 p1_ent_1053

private noncomputable def p1_ent_1055 : DagTree :=
  DagTree.entry 68948762 186647749 70065858592 []

private noncomputable def p1_ent_1056 : DagTree :=
  DagTree.entry 68948810 186647701 70065858592 []

private noncomputable def p1_sub_1057 : DagTree := DagTree.split p1_ent_1055 70134807354 p1_ent_1056

private noncomputable def p1_sub_1058 : DagTree := DagTree.split p1_sub_1054 70134807350 p1_sub_1057

private noncomputable def p1_sub_1059 : DagTree := DagTree.split p1_sub_1051 70134807335 p1_sub_1058

noncomputable def p1_chunk_1060 : DagTree := p1_sub_1059

private noncomputable def p1_ent_1061 : DagTree :=
  DagTree.entry 68949262 186647249 70065858592 []

private noncomputable def p1_ent_1062 : DagTree :=
  DagTree.entry 68949270 186647241 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337384726, opp0 := 190841545, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337384726, opp0 := 190841545, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143574, opp0 := 455082697, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73143574, opp0 := 455082697, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_sub_1063 : DagTree := DagTree.split p1_ent_1061 70134807854 p1_ent_1062

private noncomputable def p1_ent_1064 : DagTree :=
  DagTree.entry 68949274 186647237 70065858592 []

private noncomputable def p1_ent_1065 : DagTree :=
  DagTree.entry 68949322 186647189 70065858592 []

private noncomputable def p1_sub_1066 : DagTree := DagTree.split p1_ent_1064 70134807866 p1_ent_1065

private noncomputable def p1_sub_1067 : DagTree := DagTree.split p1_sub_1063 70134807862 p1_sub_1066

private noncomputable def p1_ent_1068 : DagTree :=
  DagTree.entry 68949530 186646981 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337384986, opp0 := 190841285, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337384986, opp0 := 190841285, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143834, opp0 := 455082437, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73143834, opp0 := 455082437, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_ent_1069 : DagTree :=
  DagTree.entry 68949766 186646745 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337385222, opp0 := 190841049, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337385222, opp0 := 190841049, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73144070, opp0 := 455082201, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73144070, opp0 := 455082201, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p1_sub_1070 : DagTree := DagTree.split p1_ent_1068 70134808122 p1_ent_1069

private noncomputable def p1_ent_1071 : DagTree :=
  DagTree.entry 68964491 186655060 70065881632 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1072 : DagTree :=
  DagTree.entry 68964494 186655057 70065881632 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1073 : DagTree :=
  DagTree.entry 68964502 186655049 70065881632 [(1, .toTable 2)]

private noncomputable def p1_sub_1074 : DagTree := DagTree.split p1_ent_1072 70134846126 p1_ent_1073

private noncomputable def p1_sub_1075 : DagTree := DagTree.split p1_ent_1071 70134846123 p1_sub_1074

private noncomputable def p1_sub_1076 : DagTree := DagTree.split p1_sub_1070 70134808358 p1_sub_1075

private noncomputable def p1_sub_1077 : DagTree := DagTree.split p1_sub_1067 70134807914 p1_sub_1076

noncomputable def p1_chunk_1078 : DagTree := p1_sub_1077

noncomputable def p1_node_1079 : DagTree := DagTree.split p1_chunk_1060 70134807402 p1_chunk_1078

private noncomputable def p1_ent_1080 : DagTree :=
  DagTree.entry 68964506 186655045 70065881632 [(1, .toTable 2)]

private noncomputable def p1_ent_1081 : DagTree :=
  DagTree.entry 68964554 186654997 70065881632 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1082 : DagTree := DagTree.split p1_ent_1080 70134846138 p1_ent_1081

private noncomputable def p1_ent_1083 : DagTree :=
  DagTree.entry 68965003 186687828 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1084 : DagTree :=
  DagTree.entry 68965006 186687825 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1085 : DagTree := DagTree.split p1_ent_1083 70134879915 p1_ent_1084

private noncomputable def p1_sub_1086 : DagTree := DagTree.split p1_sub_1082 70134846186 p1_sub_1085

private noncomputable def p1_ent_1087 : DagTree :=
  DagTree.entry 68965066 186687765 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1088 : DagTree :=
  DagTree.entry 68997259 186655572 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1089 : DagTree := DagTree.split p1_ent_1087 70134879978 p1_ent_1088

private noncomputable def p1_ent_1090 : DagTree :=
  DagTree.entry 68997262 186655569 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1091 : DagTree :=
  DagTree.entry 68997270 186655561 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1092 : DagTree :=
  DagTree.entry 68997274 186655557 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_sub_1093 : DagTree := DagTree.split p1_ent_1091 70134912182 p1_ent_1092

private noncomputable def p1_sub_1094 : DagTree := DagTree.split p1_ent_1090 70134912174 p1_sub_1093

private noncomputable def p1_sub_1095 : DagTree := DagTree.split p1_sub_1089 70134912171 p1_sub_1094

private noncomputable def p1_sub_1096 : DagTree := DagTree.split p1_sub_1086 70134879918 p1_sub_1095

noncomputable def p1_chunk_1097 : DagTree := p1_sub_1096

private noncomputable def p1_ent_1098 : DagTree :=
  DagTree.entry 68997322 186655509 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p1_ent_1099 : DagTree :=
  DagTree.entry 68943886 190840833 70070046800 [(0, .toTable 1)]

private noncomputable def p1_sub_1100 : DagTree := DagTree.split p1_ent_1098 70134912234 p1_ent_1099

private noncomputable def p1_ent_1101 : DagTree :=
  DagTree.entry 68943879 190840896 70070046856 [(0, .toTable 0)]

private noncomputable def p1_ent_1102 : DagTree :=
  DagTree.entry 68943895 190840904 70070046880 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1103 : DagTree := DagTree.split p1_ent_1101 70138990735 p1_ent_1102

private noncomputable def p1_sub_1104 : DagTree := DagTree.split p1_sub_1100 70138990686 p1_sub_1103

private noncomputable def p1_ent_1105 : DagTree :=
  DagTree.entry 68943899 190840900 70070046880 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1106 : DagTree :=
  DagTree.entry 68943950 190840849 70070046880 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_sub_1107 : DagTree := DagTree.split p1_ent_1105 70138990779 p1_ent_1106

private noncomputable def p1_ent_1108 : DagTree :=
  DagTree.entry 68943958 190840841 70070046880 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1109 : DagTree :=
  DagTree.entry 68943962 190840837 70070046880 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p1_ent_1110 : DagTree :=
  DagTree.entry 68944151 190841032 70070047264 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337379607, opp0 := 190845128, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337379607, opp0 := 190845128, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948247, opp0 := 459276488, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948247, opp0 := 459276488, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68910317768, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68910317768, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1111 : DagTree := DagTree.split p1_ent_1109 70138990842 p1_ent_1110

private noncomputable def p1_sub_1112 : DagTree := DagTree.split p1_ent_1108 70138990838 p1_sub_1111

private noncomputable def p1_sub_1113 : DagTree := DagTree.split p1_sub_1107 70138990830 p1_sub_1112

private noncomputable def p1_sub_1114 : DagTree := DagTree.split p1_sub_1104 70138990775 p1_sub_1113

noncomputable def p1_chunk_1115 : DagTree := p1_sub_1114

noncomputable def p1_node_1116 : DagTree := DagTree.split p1_chunk_1097 70134912186 p1_chunk_1115

noncomputable def p1_node_1117 : DagTree := DagTree.split p1_node_1079 70134846134 p1_node_1116

private noncomputable def p1_ent_1118 : DagTree :=
  DagTree.entry 68944155 190841028 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948251, opp0 := 459276484, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948251, opp0 := 459276484, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 68910317764, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 68910317764, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1119 : DagTree :=
  DagTree.entry 68944206 190840977 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948302, opp0 := 459276433, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948302, opp0 := 459276433, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1120 : DagTree := DagTree.split p1_ent_1118 70138991419 p1_ent_1119

private noncomputable def p1_ent_1121 : DagTree :=
  DagTree.entry 68944214 190840969 70070047264 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337379670, opp0 := 190845065, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337379670, opp0 := 190845065, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948310, opp0 := 459276425, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948310, opp0 := 459276425, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1122 : DagTree :=
  DagTree.entry 68944218 190840965 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948314, opp0 := 459276421, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948314, opp0 := 459276421, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1123 : DagTree := DagTree.split p1_ent_1121 70138991478 p1_ent_1122

private noncomputable def p1_sub_1124 : DagTree := DagTree.split p1_sub_1120 70138991470 p1_sub_1123

private noncomputable def p1_ent_1125 : DagTree :=
  DagTree.entry 68944278 190840905 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948374, opp0 := 459276361, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948374, opp0 := 459276361, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686102, opp0 := 68910317641, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686102, opp0 := 68910317641, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1126 : DagTree :=
  DagTree.entry 68944282 190840901 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948378, opp0 := 459276357, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948378, opp0 := 459276357, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686106, opp0 := 68910317637, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686106, opp0 := 68910317637, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1127 : DagTree := DagTree.split p1_ent_1125 70138991542 p1_ent_1126

private noncomputable def p1_ent_1128 : DagTree :=
  DagTree.entry 68944330 190840853 70070047264 [(1, .toTable 1)]

private noncomputable def p1_ent_1129 : DagTree :=
  DagTree.entry 68945175 190841544 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337380631, opp0 := 190845640, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337380631, opp0 := 190845640, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949271, opp0 := 459277000, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949271, opp0 := 459277000, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 68910318280, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33288, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 68910318280, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222167, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1130 : DagTree :=
  DagTree.entry 68945179 190841540 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949275, opp0 := 459276996, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949275, opp0 := 459276996, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 68910318276, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 68910318276, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1131 : DagTree := DagTree.split p1_ent_1129 70138993975 p1_ent_1130

private noncomputable def p1_sub_1132 : DagTree := DagTree.split p1_ent_1128 70138991594 p1_sub_1131

private noncomputable def p1_sub_1133 : DagTree := DagTree.split p1_sub_1127 70138991546 p1_sub_1132

private noncomputable def p1_sub_1134 : DagTree := DagTree.split p1_sub_1124 70138991482 p1_sub_1133

noncomputable def p1_chunk_1135 : DagTree := p1_sub_1134

private noncomputable def p1_ent_1136 : DagTree :=
  DagTree.entry 68945230 190841489 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949326, opp0 := 459276945, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949326, opp0 := 459276945, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 68910318225, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 68910318225, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1137 : DagTree :=
  DagTree.entry 68945238 190841481 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337380694, opp0 := 190845577, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337380694, opp0 := 190845577, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949334, opp0 := 459276937, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949334, opp0 := 459276937, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 68910318217, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33288, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 68910318217, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1138 : DagTree := DagTree.split p1_ent_1136 70138994030 p1_ent_1137

private noncomputable def p1_ent_1139 : DagTree :=
  DagTree.entry 68945242 190841477 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949338, opp0 := 459276933, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949338, opp0 := 459276933, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1140 : DagTree :=
  DagTree.entry 68945302 190841417 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949398, opp0 := 459276873, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949398, opp0 := 459276873, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687126, opp0 := 68910318153, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687126, opp0 := 68910318153, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1141 : DagTree := DagTree.split p1_ent_1139 70138994042 p1_ent_1140

private noncomputable def p1_sub_1142 : DagTree := DagTree.split p1_sub_1138 70138994038 p1_sub_1141

private noncomputable def p1_ent_1143 : DagTree :=
  DagTree.entry 68945306 190841413 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949402, opp0 := 459276869, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949402, opp0 := 459276869, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687130, opp0 := 68910318149, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687130, opp0 := 68910318149, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1144 : DagTree :=
  DagTree.entry 68945354 190841365 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949450, opp0 := 459276821, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949450, opp0 := 459276821, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687178, opp0 := 68910318101, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687178, opp0 := 68910318101, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1145 : DagTree := DagTree.split p1_ent_1143 70138994106 p1_ent_1144

private noncomputable def p1_ent_1146 : DagTree :=
  DagTree.entry 68945435 190841284 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337380891, opp0 := 190845380, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337380891, opp0 := 190845380, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949531, opp0 := 459276740, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949531, opp0 := 459276740, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 68910318020, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 68910318020, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1147 : DagTree :=
  DagTree.entry 68945671 190841048 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337381127, opp0 := 190845144, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337381127, opp0 := 190845144, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949767, opp0 := 459276504, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949767, opp0 := 459276504, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 68910317784, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 68910317784, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1148 : DagTree :=
  DagTree.entry 68945678 190841041 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949774, opp0 := 459276497, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949774, opp0 := 459276497, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687502, opp0 := 68910317777, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687502, opp0 := 68910317777, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1149 : DagTree := DagTree.split p1_ent_1147 70138994471 p1_ent_1148

private noncomputable def p1_sub_1150 : DagTree := DagTree.split p1_ent_1146 70138994235 p1_sub_1149

private noncomputable def p1_sub_1151 : DagTree := DagTree.split p1_sub_1145 70138994154 p1_sub_1150

private noncomputable def p1_sub_1152 : DagTree := DagTree.split p1_sub_1142 70138994102 p1_sub_1151

noncomputable def p1_chunk_1153 : DagTree := p1_sub_1152

noncomputable def p1_node_1154 : DagTree := DagTree.split p1_chunk_1135 70138993979 p1_chunk_1153

private noncomputable def p1_ent_1155 : DagTree :=
  DagTree.entry 68945686 190841033 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337381142, opp0 := 190845129, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337381142, opp0 := 190845129, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949782, opp0 := 459276489, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949782, opp0 := 459276489, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 68910317769, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 68910317769, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1156 : DagTree :=
  DagTree.entry 68945690 190841029 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949786, opp0 := 459276485, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949786, opp0 := 459276485, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687514, opp0 := 68910317765, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687514, opp0 := 68910317765, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1157 : DagTree := DagTree.split p1_ent_1155 70138994486 p1_ent_1156

private noncomputable def p1_ent_1158 : DagTree :=
  DagTree.entry 68945738 190840981 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949834, opp0 := 459276437, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949834, opp0 := 459276437, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1159 : DagTree :=
  DagTree.entry 68948107 190840916 70070051104 [(2, .toTable 2)]

private noncomputable def p1_sub_1160 : DagTree := DagTree.split p1_ent_1158 70138994538 p1_ent_1159

private noncomputable def p1_sub_1161 : DagTree := DagTree.split p1_sub_1157 70138994490 p1_sub_1160

private noncomputable def p1_ent_1162 : DagTree :=
  DagTree.entry 68948110 190840913 70070051104 [(2, .toTable 2)]

private noncomputable def p1_ent_1163 : DagTree :=
  DagTree.entry 68948378 190849093 70070059552 [(2, .toTable 2)]

private noncomputable def p1_sub_1164 : DagTree := DagTree.split p1_ent_1162 70138999214 p1_ent_1163

private noncomputable def p1_ent_1165 : DagTree :=
  DagTree.entry 68964491 190849108 70070075680 [(1, .toTable 2)]

private noncomputable def p1_ent_1166 : DagTree :=
  DagTree.entry 68964494 190849105 70070075680 [(1, .toTable 2)]

private noncomputable def p1_ent_1167 : DagTree :=
  DagTree.entry 68965006 190849361 70070076448 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337400462, opp0 := 190850385, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337400462, opp0 := 190850385, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 459284817, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 459284817, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1264591185, next0 := 71143819296, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1264591185, next0 := 71143819296, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68910326097, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68910326097, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1168 : DagTree := DagTree.split p1_ent_1166 70139040174 p1_ent_1167

private noncomputable def p1_sub_1169 : DagTree := DagTree.split p1_ent_1165 70139040171 p1_sub_1168

private noncomputable def p1_sub_1170 : DagTree := DagTree.split p1_sub_1164 70139007930 p1_sub_1169

private noncomputable def p1_sub_1171 : DagTree := DagTree.split p1_sub_1161 70138999211 p1_sub_1170

noncomputable def p1_chunk_1172 : DagTree := p1_sub_1171

private noncomputable def p1_ent_1173 : DagTree :=
  DagTree.entry 68965066 190849301 70070076448 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337400522, opp0 := 190850325, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337400522, opp0 := 190850325, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 459284757, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 459284757, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1264591125, next0 := 71143819296, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1264591125, next0 := 71143819296, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68910326037, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68910326037, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1174 : DagTree :=
  DagTree.entry 68960343 190885896 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337395799, opp0 := 190951432, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337395799, opp0 := 190951432, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025879, opp0 := 459321352, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69025879, opp0 := 459321352, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025879, opp0 := 1264627720, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69025879, opp0 := 1264627720, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025879, opp0 := 68910362632, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69025879, opp0 := 68910362632, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1175 : DagTree := DagTree.split p1_ent_1173 70139041514 p1_ent_1174

private noncomputable def p1_ent_1176 : DagTree :=
  DagTree.entry 68960349 190885890 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337395805, opp0 := 190951426, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337395805, opp0 := 190951426, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025885, opp0 := 459321346, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69025885, opp0 := 459321346, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025885, opp0 := 1264627714, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69025885, opp0 := 1264627714, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69025885, opp0 := 68910362626, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69025885, opp0 := 68910362626, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1177 : DagTree :=
  DagTree.entry 68966027 190882132 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337401483, opp0 := 190947668, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337401483, opp0 := 190947668, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031563, opp0 := 459317588, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69031563, opp0 := 459317588, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031563, opp0 := 1264623956, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69031563, opp0 := 1264623956, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031563, opp0 := 68910358868, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69031563, opp0 := 68910358868, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1178 : DagTree := DagTree.split p1_ent_1176 70139068669 p1_ent_1177

private noncomputable def p1_sub_1179 : DagTree := DagTree.split p1_sub_1175 70139068663 p1_sub_1178

private noncomputable def p1_ent_1180 : DagTree :=
  DagTree.entry 68966030 190882129 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337401486, opp0 := 190947665, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337401486, opp0 := 190947665, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031566, opp0 := 459317585, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69031566, opp0 := 459317585, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031566, opp0 := 1264623953, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69031566, opp0 := 1264623953, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031566, opp0 := 68910358865, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69031566, opp0 := 68910358865, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1181 : DagTree :=
  DagTree.entry 68966090 190882069 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337401546, opp0 := 190947605, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337401546, opp0 := 190947605, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031626, opp0 := 459317525, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69031626, opp0 := 459317525, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031626, opp0 := 1264623893, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69031626, opp0 := 1264623893, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69031626, opp0 := 68910358805, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69031626, opp0 := 68910358805, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_sub_1182 : DagTree := DagTree.split p1_ent_1180 70139076270 p1_ent_1181

private noncomputable def p1_ent_1183 : DagTree :=
  DagTree.entry 68981146 190865477 70070108704 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337416602, opp0 := 190931013, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337416602, opp0 := 190931013, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69046682, opp0 := 459300933, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69046682, opp0 := 459300933, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142722970, opp0 := 68910342213, next0 := 139863327264, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142722970, opp0 := 68910342213, next0 := 139863327264, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1184 : DagTree :=
  DagTree.entry 68982170 190865989 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337417626, opp0 := 190931525, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337417626, opp0 := 190931525, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69047706, opp0 := 459301445, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69047706, opp0 := 459301445, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142723994, opp0 := 68910342725, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142723994, opp0 := 68910342725, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p1_ent_1185 : DagTree :=
  DagTree.entry 68993035 190853124 70070108240 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p1_sub_1186 : DagTree := DagTree.split p1_ent_1184 70139092410 p1_ent_1185

private noncomputable def p1_sub_1187 : DagTree := DagTree.split p1_ent_1183 70139089850 p1_sub_1186

private noncomputable def p1_sub_1188 : DagTree := DagTree.split p1_sub_1182 70139076330 p1_sub_1187

private noncomputable def p1_sub_1189 : DagTree := DagTree.split p1_sub_1179 70139076267 p1_sub_1188

noncomputable def p1_chunk_1190 : DagTree := p1_sub_1189

noncomputable def p1_node_1191 : DagTree := DagTree.split p1_chunk_1172 70139041454 p1_chunk_1190

noncomputable def p1_node_1192 : DagTree := DagTree.split p1_node_1154 70138994478 p1_node_1191

noncomputable def p1_node_1193 : DagTree := DagTree.split p1_node_1117 70138991415 p1_node_1192

noncomputable def p1_node_1194 : DagTree := DagTree.split p1_node_1044 70134805178 p1_node_1193

noncomputable def p1_node_1195 : DagTree := DagTree.split p1_node_895 70102967623 p1_node_1194

noncomputable def p1_node_1196 : DagTree := DagTree.split p1_node_596 70000578734 p1_node_1195

noncomputable def part_1 : DagTree := p1_node_1196

end LeanC4PL.Exports.B7x5Draw1
