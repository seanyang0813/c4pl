import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p22_ent_0 : DagTree :=
  DagTree.entry 28103180509 211869593602 309783036192 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 577858994397, opp0 := 486747500546, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 1026, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 577858994397, opp0 := 486747500546, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 8254429, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1 : DagTree :=
  DagTree.entry 30083388691 209385956044 309279606816 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 30083421459, opp0 := 209385972428, next0 := 309279655968, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 30083421459, opp0 := 209385972428, next0 := 309279655968, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_2 : DagTree := DagTree.split p22_ent_0 337886216701 p22_ent_1

private noncomputable def p22_ent_3 : DagTree :=
  DagTree.entry 30083392787 209385951948 309279606816 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 30083425555, opp0 := 209385968332, next0 := 309279655968, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 30083425555, opp0 := 209385968332, next0 := 309279655968, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p22_ent_4 : DagTree :=
  DagTree.entry 30150501651 209419506380 309380270112 []

private noncomputable def p22_sub_5 : DagTree := DagTree.split p22_ent_3 339362999603 p22_ent_4

private noncomputable def p22_sub_6 : DagTree := DagTree.split p22_sub_2 339362995507 p22_sub_5

private noncomputable def p22_ent_7 : DagTree :=
  DagTree.entry 68721344922 137445273669 275976880672 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69795086746, opp0 := 137445339205, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69795086746, opp0 := 137445339205, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721410458, opp0 := 138519015493, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 68721410458, opp0 := 138519015493, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_8 : DagTree :=
  DagTree.entry 68721345946 137445274181 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69795087770, opp0 := 137445339717, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69795087770, opp0 := 137445339717, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721411482, opp0 := 138519016005, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 68721411482, opp0 := 138519016005, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p22_sub_9 : DagTree := DagTree.split p22_ent_7 344698225594 p22_ent_8

private noncomputable def p22_ent_10 : DagTree :=
  DagTree.entry 68756463617 137657618432 276224344130 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 1), (4, .toTable 2), (5, .toTable 0), (6, .toTable 1)]

private noncomputable def p22_ent_11 : DagTree :=
  DagTree.entry 68756463621 137657618434 276224344136 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_sub_12 : DagTree := DagTree.split p22_ent_10 344980807747 p22_ent_11

private noncomputable def p22_sub_13 : DagTree := DagTree.split p22_sub_9 344698228154 p22_sub_12

private noncomputable def p22_sub_14 : DagTree := DagTree.split p22_sub_6 339530771763 p22_sub_13

noncomputable def p22_chunk_15 : DagTree := p22_sub_14

private noncomputable def p22_ent_16 : DagTree :=
  DagTree.entry 68756463637 137657618442 276224344160 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_ent_17 : DagTree :=
  DagTree.entry 68756463619 137657683968 276224409668 [(0, .toMirror 6), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_sub_18 : DagTree := DagTree.split p22_ent_16 344980807797 p22_ent_17

private noncomputable def p22_ent_19 : DagTree :=
  DagTree.entry 68756463629 137657683970 276224409680 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_ent_20 : DagTree :=
  DagTree.entry 68756463693 137657683986 276224409760 []

private noncomputable def p22_sub_21 : DagTree := DagTree.split p22_ent_19 344980873309 p22_ent_20

private noncomputable def p22_sub_22 : DagTree := DagTree.split p22_sub_18 344980873287 p22_sub_21

private noncomputable def p22_ent_23 : DagTree :=
  DagTree.entry 68756463701 137657683978 276224409760 []

private noncomputable def p22_ent_24 : DagTree :=
  DagTree.entry 68756463629 137661812738 276228538448 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 2), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p22_sub_25 : DagTree := DagTree.split p22_ent_23 344980873461 p22_ent_24

private noncomputable def p22_ent_26 : DagTree :=
  DagTree.entry 68756463681 137661812736 276228538498 [(1, .toTable 1)]

private noncomputable def p22_ent_27 : DagTree :=
  DagTree.entry 68756463693 137661812754 276228538528 []

private noncomputable def p22_ent_28 : DagTree :=
  DagTree.entry 68756463701 137661812746 276228538528 []

private noncomputable def p22_sub_29 : DagTree := DagTree.split p22_ent_27 344985002221 p22_ent_28

private noncomputable def p22_sub_30 : DagTree := DagTree.split p22_ent_26 344985002179 p22_sub_29

private noncomputable def p22_sub_31 : DagTree := DagTree.split p22_sub_25 344985002077 p22_sub_30

private noncomputable def p22_sub_32 : DagTree := DagTree.split p22_sub_22 344980873453 p22_sub_31

noncomputable def p22_chunk_33 : DagTree := p22_sub_32

noncomputable def p22_node_34 : DagTree := DagTree.split p22_chunk_15 344980807757 p22_chunk_33

private noncomputable def p22_ent_35 : DagTree :=
  DagTree.entry 68756463937 137661812864 276228538882 [(1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_ent_36 : DagTree :=
  DagTree.entry 68756463939 137661813376 276228539396 []

private noncomputable def p22_sub_37 : DagTree := DagTree.split p22_ent_35 344985002819 p22_ent_36

private noncomputable def p22_ent_38 : DagTree :=
  DagTree.entry 68756463623 137661878272 276228603976 [(0, .toTable 0)]

private noncomputable def p22_ent_39 : DagTree :=
  DagTree.entry 68756463639 137661878280 276228604000 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_sub_40 : DagTree := DagTree.split p22_ent_38 344985067599 p22_ent_39

private noncomputable def p22_sub_41 : DagTree := DagTree.split p22_sub_37 344985003335 p22_sub_40

private noncomputable def p22_ent_42 : DagTree :=
  DagTree.entry 68756463645 137661878274 276228604000 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_ent_43 : DagTree :=
  DagTree.entry 68756463939 137661878400 276228604420 []

private noncomputable def p22_sub_44 : DagTree := DagTree.split p22_ent_42 344985067645 p22_ent_43

private noncomputable def p22_ent_45 : DagTree :=
  DagTree.entry 68823547910 137590472897 276224282888 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p22_ent_46 : DagTree :=
  DagTree.entry 68823547926 137590472905 276224282912 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p22_ent_47 : DagTree :=
  DagTree.entry 68823548422 137590473153 276224283656 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_sub_48 : DagTree := DagTree.split p22_ent_46 345047830838 p22_ent_47

private noncomputable def p22_sub_49 : DagTree := DagTree.split p22_ent_45 345047830798 p22_sub_48

private noncomputable def p22_sub_50 : DagTree := DagTree.split p22_sub_44 344985068359 p22_sub_49

private noncomputable def p22_sub_51 : DagTree := DagTree.split p22_sub_41 344985067639 p22_sub_50

noncomputable def p22_chunk_52 : DagTree := p22_sub_51

private noncomputable def p22_ent_53 : DagTree :=
  DagTree.entry 68823548438 137590473161 276224283680 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_ent_54 : DagTree :=
  DagTree.entry 68823547918 137594667201 276228477200 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_sub_55 : DagTree := DagTree.split p22_ent_53 345047832118 p22_ent_54

private noncomputable def p22_ent_56 : DagTree :=
  DagTree.entry 68823548182 137594667209 276228477472 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091983638, opp0 := 137594671305, next0 := 276496917024, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091983638, opp0 := 137594671305, next0 := 276496917024, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 137863102665, next0 := 276496917024, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 137863102665, next0 := 276496917024, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 412472574153, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 412472574153, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_57 : DagTree :=
  DagTree.entry 68823549206 137594667721 276228479008 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091984662, opp0 := 137594671817, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091984662, opp0 := 137594671817, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 137863103177, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 137863103177, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 412472574665, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 412472574665, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_58 : DagTree := DagTree.split p22_ent_56 345052025654 p22_ent_57

private noncomputable def p22_sub_59 : DagTree := DagTree.split p22_sub_55 345052025118 p22_sub_58

private noncomputable def p22_ent_60 : DagTree :=
  DagTree.entry 68823560204 137594716163 276228538448 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_ent_61 : DagTree :=
  DagTree.entry 68823560268 137594716179 276228538528 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091995724, opp0 := 137594781715, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091995724, opp0 := 137594781715, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625804, opp0 := 137863151635, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823625804, opp0 := 137863151635, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625804, opp0 := 412472623123, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625804, opp0 := 412472623123, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_62 : DagTree := DagTree.split p22_ent_60 345052098652 p22_ent_61

private noncomputable def p22_ent_63 : DagTree :=
  DagTree.entry 68823560220 137594781699 276228604000 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091995676, opp0 := 137594781763, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091995676, opp0 := 137594781763, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 137863217155, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 137863217155, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412472688643, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412472688643, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_64 : DagTree :=
  DagTree.entry 68823625752 137594716167 276228604000 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69092061208, opp0 := 137594716231, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69092061208, opp0 := 137594716231, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625816, opp0 := 137863151623, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823625816, opp0 := 137863151623, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625816, opp0 := 412472623111, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625816, opp0 := 412472623111, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_65 : DagTree :=
  DagTree.entry 68855530262 137558491337 276224283680 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p22_sub_66 : DagTree := DagTree.split p22_ent_64 345052229752 p22_ent_65

private noncomputable def p22_sub_67 : DagTree := DagTree.split p22_ent_63 345052164220 p22_sub_66

private noncomputable def p22_sub_68 : DagTree := DagTree.split p22_sub_62 345052098796 p22_sub_67

private noncomputable def p22_sub_69 : DagTree := DagTree.split p22_sub_59 345052028214 p22_sub_68

noncomputable def p22_chunk_70 : DagTree := p22_sub_69

noncomputable def p22_node_71 : DagTree := DagTree.split p22_chunk_52 345047832078 p22_chunk_70

noncomputable def p22_node_72 : DagTree := DagTree.split p22_node_34 344985002229 p22_node_71

private noncomputable def p22_ent_73 : DagTree :=
  DagTree.entry 68855534358 137558492361 276224288800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69123969814, opp0 := 137562686665, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69123969814, opp0 := 137562686665, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 137826927817, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 137826927817, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 138632234185, next0 := 277302224928, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 138632234185, next0 := 277302224928, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 412436399305, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859728662, opp0 := 412436399305, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_74 : DagTree :=
  DagTree.entry 68855529882 137562685509 276228477472 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 137831120965, next0 := 276496917024, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 137831120965, next0 := 276496917024, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 138636427333, next0 := 277302223392, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 138636427333, next0 := 277302223392, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 412440592453, next0 := 551106388512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 412440592453, next0 := 551106388512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_75 : DagTree := DagTree.split p22_ent_73 345079823158 p22_ent_74

private noncomputable def p22_ent_76 : DagTree :=
  DagTree.entry 68855530906 137562686021 276228479008 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 137831121477, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 137831121477, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 138636427845, next0 := 277302224928, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 138636427845, next0 := 277302224928, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 412440592965, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855535002, opp0 := 412440592965, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_77 : DagTree :=
  DagTree.entry 68855531286 137562685641 276228479008 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69123966742, opp0 := 137562689737, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69123966742, opp0 := 137562689737, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 137831121097, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 137831121097, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 138636427465, next0 := 277302224928, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 138636427465, next0 := 277302224928, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 412440592585, next0 := 551106390048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 412440592585, next0 := 551106390048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_78 : DagTree := DagTree.split p22_ent_76 345084009914 p22_ent_77

private noncomputable def p22_sub_79 : DagTree := DagTree.split p22_sub_75 345084007354 p22_sub_78

private noncomputable def p22_ent_80 : DagTree :=
  DagTree.entry 68890664989 137527611458 276228538528 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p22_ent_81 : DagTree :=
  DagTree.entry 68756463623 137926119424 276492845128 [(0, .toTable 0)]

private noncomputable def p22_sub_82 : DagTree := DagTree.split p22_ent_80 345119203517 p22_ent_81

private noncomputable def p22_ent_83 : DagTree :=
  DagTree.entry 68756463639 137926119432 276492845152 [(3, .toTable 1), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760657943, opp0 := 412804026376, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760657943, opp0 := 412804026376, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_84 : DagTree :=
  DagTree.entry 68756463645 137926119426 276492845152 [(3, .toTable 1), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760657949, opp0 := 412804026370, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_85 : DagTree := DagTree.split p22_ent_83 345249308791 p22_ent_84

private noncomputable def p22_sub_86 : DagTree := DagTree.split p22_sub_82 345249308751 p22_sub_85

private noncomputable def p22_sub_87 : DagTree := DagTree.split p22_sub_79 345084010294 p22_sub_86

noncomputable def p22_chunk_88 : DagTree := p22_sub_87

private noncomputable def p22_ent_89 : DagTree :=
  DagTree.entry 68756529153 137926053888 276492845122 [(0, .toTable 0), (3, .toMirror 6), (5, .toMirror 6), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760723457, opp0 := 412803960832, next0 := 551374946370, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760723457, opp0 := 412803960832, next0 := 551374946370, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_90 : DagTree :=
  DagTree.entry 68756529157 137926053890 276492845128 [(0, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760723461, opp0 := 412803960834, next0 := 551374946376, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760723461, opp0 := 412803960834, next0 := 551374946376, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_91 : DagTree := DagTree.split p22_ent_89 345249374275 p22_ent_90

private noncomputable def p22_ent_92 : DagTree :=
  DagTree.entry 68756529173 137926053898 276492845152 [(3, .toTable 1), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760723477, opp0 := 412803960842, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68760723477, opp0 := 412803960842, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_93 : DagTree :=
  DagTree.entry 68756463939 137930248320 276496974340 []

private noncomputable def p22_sub_94 : DagTree := DagTree.split p22_ent_92 345249374325 p22_ent_93

private noncomputable def p22_sub_95 : DagTree := DagTree.split p22_sub_91 345249374285 p22_sub_94

private noncomputable def p22_ent_96 : DagTree :=
  DagTree.entry 68756463703 137930313736 276497039520 []

private noncomputable def p22_ent_97 : DagTree :=
  DagTree.entry 68756463709 137930313730 276497039520 []

private noncomputable def p22_sub_98 : DagTree := DagTree.split p22_ent_96 345253503223 p22_ent_97

private noncomputable def p22_ent_99 : DagTree :=
  DagTree.entry 68756529165 137930248194 276497039440 [(0, .toTable 1), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p22_ent_100 : DagTree :=
  DagTree.entry 68756529229 137930248210 276497039520 []

private noncomputable def p22_ent_101 : DagTree :=
  DagTree.entry 68756529237 137930248202 276497039520 []

private noncomputable def p22_sub_102 : DagTree := DagTree.split p22_ent_100 345253568749 p22_ent_101

private noncomputable def p22_sub_103 : DagTree := DagTree.split p22_ent_99 345253568605 p22_sub_102

private noncomputable def p22_sub_104 : DagTree := DagTree.split p22_sub_98 345253503229 p22_sub_103

private noncomputable def p22_sub_105 : DagTree := DagTree.split p22_sub_95 345253438279 p22_sub_104

noncomputable def p22_chunk_106 : DagTree := p22_sub_105

noncomputable def p22_node_107 : DagTree := DagTree.split p22_chunk_88 345249308797 p22_chunk_106

private noncomputable def p22_ent_108 : DagTree :=
  DagTree.entry 68823547918 137858908353 276492718352 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_ent_109 : DagTree :=
  DagTree.entry 68823548182 137858908361 276492718624 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827742486, opp0 := 137858912457, next0 := 276496917024, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68827742486, opp0 := 137858912457, next0 := 276496917024, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 137863102665, next0 := 276496917024, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 137863102665, next0 := 276496917024, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 412736815305, next0 := 551370629664, footprint := 40, threats := ⟨3222011904, 2097152, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68823552278, opp0 := 412736815305, next0 := 551370629664, footprint := 87, threats := ⟨206208774339, 6158303, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_110 : DagTree := DagTree.split p22_ent_108 345316266270 p22_ent_109

private noncomputable def p22_ent_111 : DagTree :=
  DagTree.entry 68823549206 137858908873 276492720160 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827743510, opp0 := 137858912969, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68827743510, opp0 := 137858912969, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 137863103177, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 137863103177, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 412736815817, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 2097152, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68823553302, opp0 := 412736815817, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 6158303, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_112 : DagTree :=
  DagTree.entry 68823556181 137858961418 276492779680 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 5), (6, .toTable 3)]

private noncomputable def p22_sub_113 : DagTree := DagTree.split p22_ent_111 345316269366 p22_ent_112

private noncomputable def p22_sub_114 : DagTree := DagTree.split p22_sub_110 345316266806 p22_sub_113

private noncomputable def p22_ent_115 : DagTree :=
  DagTree.entry 68823560220 137863151619 276496973920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625756, opp0 := 137863151683, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823625756, opp0 := 137863151683, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 137863217155, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 137863217155, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412741058563, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68823560284, opp0 := 412741058563, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_116 : DagTree :=
  DagTree.entry 68827750485 137858961546 276496974112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705657429, opp0 := 137859027082, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343705657429, opp0 := 137859027082, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827816021, opp0 := 412736868490, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827816021, opp0 := 412736868490, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_117 : DagTree := DagTree.split p22_ent_115 345320534140 p22_ent_116

private noncomputable def p22_ent_118 : DagTree :=
  DagTree.entry 68827750549 137858961482 276496974112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705657493, opp0 := 137859027018, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343705657493, opp0 := 137859027018, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827816085, opp0 := 412736868426, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827816085, opp0 := 412736868426, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_119 : DagTree :=
  DagTree.entry 68827750485 137859026954 276497039520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705657429, opp0 := 137859027082, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343705657429, opp0 := 137859027082, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750613, opp0 := 412736933898, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750613, opp0 := 412736933898, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_120 : DagTree :=
  DagTree.entry 68855531286 137826926793 276492720160 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725590, opp0 := 137826930889, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68859725590, opp0 := 137826930889, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 137831121097, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 137831121097, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 138900668617, next0 := 277566466080, footprint := 72, threats := ⟨206159216640, 794752, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 138900668617, next0 := 277566466080, footprint := 55, threats := ⟨3271569603, 7460703, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 412704833737, next0 := 551370631200, footprint := 40, threats := ⟨3222011904, 1581184, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855535382, opp0 := 412704833737, next0 := 551370631200, footprint := 87, threats := ⟨206208774339, 6674271, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_121 : DagTree := DagTree.split p22_ent_119 345324790005 p22_ent_120

private noncomputable def p22_sub_122 : DagTree := DagTree.split p22_ent_118 345324724661 p22_sub_121

private noncomputable def p22_sub_123 : DagTree := DagTree.split p22_sub_117 345324724597 p22_sub_122

private noncomputable def p22_sub_124 : DagTree := DagTree.split p22_sub_114 345316335861 p22_sub_123

noncomputable def p22_chunk_125 : DagTree := p22_sub_124

private noncomputable def p22_ent_126 : DagTree :=
  DagTree.entry 68855533978 137826934853 276492730912 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728282, opp0 := 137826951237, next0 := 276496941600, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68859728282, opp0 := 137826951237, next0 := 276496941600, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 137831129157, next0 := 276496941600, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 137831129157, next0 := 276496941600, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 138900676677, next0 := 277566489120, footprint := 72, threats := ⟨206159216640, 794624, 524288, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 138900676677, next0 := 277566489120, footprint := 55, threats := ⟨3271569603, 7460831, 274627, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 412704841797, next0 := 551370654240, footprint := 40, threats := ⟨3222011904, 1581056, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855550362, opp0 := 412704841797, next0 := 551370654240, footprint := 87, threats := ⟨206208774339, 6674399, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_127 : DagTree :=
  DagTree.entry 68855535002 137826935365 276492732448 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859729306, opp0 := 137826951749, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68859729306, opp0 := 137826951749, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 137831129669, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 137831129669, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 138900677189, next0 := 277566490656, footprint := 72, threats := ⟨206159216640, 794624, 524288, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 138900677189, next0 := 277566490656, footprint := 55, threats := ⟨3271569603, 7460831, 274627, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 412704842309, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 1581056, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855551386, opp0 := 412704842309, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 6674399, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_128 : DagTree := DagTree.split p22_ent_126 345348264890 p22_ent_127

private noncomputable def p22_ent_129 : DagTree :=
  DagTree.entry 68890730525 137796046914 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 412673953858, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 618646544413, opp0 := 412673953858, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_130 : DagTree :=
  DagTree.entry 69091991565 137594785794 276497039440 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091991629, opp0 := 137594785810, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091991629, opp0 := 137594785810, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091991581, opp0 := 137594785858, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69091991581, opp0 := 137594785858, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091991581, opp0 := 412472692738, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 69091991581, opp0 := 412472692738, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_131 : DagTree := DagTree.split p22_ent_129 345387770045 p22_ent_130

private noncomputable def p22_sub_132 : DagTree := DagTree.split p22_sub_128 345348267450 p22_sub_131

private noncomputable def p22_ent_133 : DagTree :=
  DagTree.entry 69096185877 137590591562 276497039520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343974092821, opp0 := 137590591690, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343974092821, opp0 := 137590591690, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69096186005, opp0 := 412468498506, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69096186005, opp0 := 412468498506, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_134 : DagTree :=
  DagTree.entry 69159100445 137527676994 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 618914914333, opp0 := 412405583938, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 618914914333, opp0 := 412405583938, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_135 : DagTree := DagTree.split p22_ent_133 345593225397 p22_ent_134

private noncomputable def p22_ent_136 : DagTree :=
  DagTree.entry 68805197848 138548346887 277163806816 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 38))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 38))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343683104792, opp0 := 138552541191, next0 := 552045908064, footprint := 6, threats := ⟨12480, 512, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 343683104792, opp0 := 138552541191, next0 := 552045908064, footprint := 121, threats := ⟨209430773763, 8254943, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p22_ent_137 : DagTree :=
  DagTree.entry 68756463619 138731360256 277298085956 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_ent_138 : DagTree :=
  DagTree.entry 68756463627 138731360260 277298085968 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p22_sub_139 : DagTree := DagTree.split p22_ent_137 346054549575 p22_ent_138

private noncomputable def p22_sub_140 : DagTree := DagTree.split p22_ent_136 345969004664 p22_sub_139

private noncomputable def p22_sub_141 : DagTree := DagTree.split p22_sub_135 345656139965 p22_sub_140

private noncomputable def p22_sub_142 : DagTree := DagTree.split p22_sub_132 345589031005 p22_sub_141

noncomputable def p22_chunk_143 : DagTree := p22_sub_142

noncomputable def p22_node_144 : DagTree := DagTree.split p22_chunk_125 345348251446 p22_chunk_143

noncomputable def p22_node_145 : DagTree := DagTree.split p22_node_107 345253568757 p22_node_144

noncomputable def p22_node_146 : DagTree := DagTree.split p22_node_72 345079813942 p22_node_145

private noncomputable def p22_ent_147 : DagTree :=
  DagTree.entry 68756463629 138731360258 277298085968 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p22_ent_148 : DagTree :=
  DagTree.entry 68756463691 138731360276 277298086048 []

private noncomputable def p22_sub_149 : DagTree := DagTree.split p22_ent_147 346054549597 p22_ent_148

private noncomputable def p22_ent_150 : DagTree :=
  DagTree.entry 68756463693 138731360274 277298086048 []

private noncomputable def p22_ent_151 : DagTree :=
  DagTree.entry 68756463701 138731360266 277298086048 []

private noncomputable def p22_sub_152 : DagTree := DagTree.split p22_ent_150 346054549741 p22_ent_151

private noncomputable def p22_sub_153 : DagTree := DagTree.split p22_sub_149 346054549739 p22_sub_152

private noncomputable def p22_ent_154 : DagTree :=
  DagTree.entry 68756463623 138731425792 277298151496 [(0, .toTable 0)]

private noncomputable def p22_ent_155 : DagTree :=
  DagTree.entry 68756463639 138731425800 277298151520 [(3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_sub_156 : DagTree := DagTree.split p22_ent_154 346054615119 p22_ent_155

private noncomputable def p22_ent_157 : DagTree :=
  DagTree.entry 68756463643 138731425796 277298151520 [(3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_ent_158 : DagTree :=
  DagTree.entry 68756463645 138731425794 277298151520 [(3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_sub_159 : DagTree := DagTree.split p22_ent_157 346054615163 p22_ent_158

private noncomputable def p22_sub_160 : DagTree := DagTree.split p22_sub_156 346054615159 p22_sub_159

private noncomputable def p22_sub_161 : DagTree := DagTree.split p22_sub_153 346054549749 p22_sub_160

noncomputable def p22_chunk_162 : DagTree := p22_sub_161

private noncomputable def p22_ent_163 : DagTree :=
  DagTree.entry 68756463623 138735554560 277302280264 [(0, .toTable 1)]

private noncomputable def p22_ent_164 : DagTree :=
  DagTree.entry 68756463687 138735554568 277302280336 []

private noncomputable def p22_sub_165 : DagTree := DagTree.split p22_ent_163 346058743887 p22_ent_164

private noncomputable def p22_ent_166 : DagTree :=
  DagTree.entry 68756463691 138735554564 277302280336 []

private noncomputable def p22_ent_167 : DagTree :=
  DagTree.entry 68756463693 138735554562 277302280336 []

private noncomputable def p22_sub_168 : DagTree := DagTree.split p22_ent_166 346058744027 p22_ent_167

private noncomputable def p22_sub_169 : DagTree := DagTree.split p22_sub_165 346058744023 p22_sub_168

private noncomputable def p22_ent_170 : DagTree :=
  DagTree.entry 68756463939 138735554688 277302280708 []

private noncomputable def p22_ent_171 : DagTree :=
  DagTree.entry 68756463703 138735620104 277302345888 []

private noncomputable def p22_sub_172 : DagTree := DagTree.split p22_ent_170 346058744647 p22_ent_171

private noncomputable def p22_ent_173 : DagTree :=
  DagTree.entry 68756463707 138735620100 277302345888 []

private noncomputable def p22_ent_174 : DagTree :=
  DagTree.entry 68756463709 138735620098 277302345888 []

private noncomputable def p22_ent_175 : DagTree :=
  DagTree.entry 68805201944 138682564615 277298028640 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p22_sub_176 : DagTree := DagTree.split p22_ent_174 346058809597 p22_ent_175

private noncomputable def p22_sub_177 : DagTree := DagTree.split p22_ent_173 346058809595 p22_sub_176

private noncomputable def p22_sub_178 : DagTree := DagTree.split p22_sub_172 346058809591 p22_sub_177

private noncomputable def p22_sub_179 : DagTree := DagTree.split p22_sub_169 346058744029 p22_sub_178

noncomputable def p22_chunk_180 : DagTree := p22_sub_179

noncomputable def p22_node_181 : DagTree := DagTree.split p22_chunk_162 346054615165 p22_chunk_180

private noncomputable def p22_ent_182 : DagTree :=
  DagTree.entry 68890681601 138597142720 277298086402 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_ent_183 : DagTree :=
  DagTree.entry 68890681603 138597143232 277298086916 []

private noncomputable def p22_sub_184 : DagTree := DagTree.split p22_ent_182 346188768003 p22_ent_183

private noncomputable def p22_ent_185 : DagTree :=
  DagTree.entry 68890681603 138597208256 277298151940 []

private noncomputable def p22_ent_186 : DagTree :=
  DagTree.entry 68890681603 138601337024 277302280708 []

private noncomputable def p22_sub_187 : DagTree := DagTree.split p22_ent_185 346188833543 p22_ent_186

private noncomputable def p22_sub_188 : DagTree := DagTree.split p22_sub_184 346188768519 p22_sub_187

private noncomputable def p22_ent_189 : DagTree :=
  DagTree.entry 68756463623 138999795712 277566521416 [(0, .toTable 0)]

private noncomputable def p22_ent_190 : DagTree :=
  DagTree.entry 68756463639 138999795720 277566521440 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_sub_191 : DagTree := DagTree.split p22_ent_189 346322985039 p22_ent_190

private noncomputable def p22_ent_192 : DagTree :=
  DagTree.entry 68756463643 138999795716 277566521440 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p22_ent_193 : DagTree :=
  DagTree.entry 68756463703 138999861256 277566587040 []

private noncomputable def p22_ent_194 : DagTree :=
  DagTree.entry 68756463707 138999861252 277566587040 []

private noncomputable def p22_sub_195 : DagTree := DagTree.split p22_ent_193 346323050743 p22_ent_194

private noncomputable def p22_sub_196 : DagTree := DagTree.split p22_ent_192 346322985083 p22_sub_195

private noncomputable def p22_sub_197 : DagTree := DagTree.split p22_sub_191 346322985079 p22_sub_196

private noncomputable def p22_sub_198 : DagTree := DagTree.split p22_sub_188 346192962311 p22_sub_197

noncomputable def p22_chunk_199 : DagTree := p22_sub_198

private noncomputable def p22_ent_200 : DagTree :=
  DagTree.entry 68756463709 138999861250 277566587040 []

private noncomputable def p22_ent_201 : DagTree :=
  DagTree.entry 68756529165 138999795714 277566586960 [(0, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p22_sub_202 : DagTree := DagTree.split p22_ent_200 346323050749 p22_ent_201

private noncomputable def p22_ent_203 : DagTree :=
  DagTree.entry 68756529229 138999795730 277566587040 []

private noncomputable def p22_ent_204 : DagTree :=
  DagTree.entry 68756529237 138999795722 277566587040 []

private noncomputable def p22_sub_205 : DagTree := DagTree.split p22_ent_203 346323116269 p22_ent_204

private noncomputable def p22_sub_206 : DagTree := DagTree.split p22_sub_202 346323116125 p22_sub_205

private noncomputable def p22_ent_207 : DagTree :=
  DagTree.entry 68756463703 139003990024 277570715808 []

private noncomputable def p22_ent_208 : DagTree :=
  DagTree.entry 68756463707 139003990020 277570715808 []

private noncomputable def p22_sub_209 : DagTree := DagTree.split p22_ent_207 346327179511 p22_ent_208

private noncomputable def p22_ent_210 : DagTree :=
  DagTree.entry 68756529229 139003990018 277570781328 []

private noncomputable def p22_ent_211 : DagTree :=
  DagTree.entry 68771128770 138985083393 277566474244 [(3, .toTable 0), (5, .toTable 3), (6, .toExpr 6 (C4Expr.staticThreat (.steady 37)))]

private noncomputable def p22_ent_212 : DagTree :=
  DagTree.entry 68771128774 138989277697 277570668552 []

private noncomputable def p22_sub_213 : DagTree := DagTree.split p22_ent_211 346337603014 p22_ent_212

private noncomputable def p22_sub_214 : DagTree := DagTree.split p22_ent_210 346327310557 p22_sub_213

private noncomputable def p22_sub_215 : DagTree := DagTree.split p22_sub_209 346327179515 p22_sub_214

private noncomputable def p22_sub_216 : DagTree := DagTree.split p22_sub_206 346323116277 p22_sub_215

noncomputable def p22_chunk_217 : DagTree := p22_sub_216

noncomputable def p22_node_218 : DagTree := DagTree.split p22_chunk_199 346323050747 p22_chunk_217

noncomputable def p22_node_219 : DagTree := DagTree.split p22_node_181 346103230584 p22_node_218

private noncomputable def p22_ent_220 : DagTree :=
  DagTree.entry 68890681603 138865578176 277566521860 []

private noncomputable def p22_ent_221 : DagTree :=
  DagTree.entry 69828616967 137462043864 277100922912 []

private noncomputable def p22_sub_222 : DagTree := DagTree.split p22_ent_220 346457203463 p22_ent_221

private noncomputable def p22_ent_223 : DagTree :=
  DagTree.entry 69897298005 137863155722 277570715808 [(5, .toTable 5)]

private noncomputable def p22_ent_224 : DagTree :=
  DagTree.entry 68771119564 140729913347 279311294992 []

private noncomputable def p22_sub_225 : DagTree := DagTree.split p22_ent_223 347468013813 p22_ent_224

private noncomputable def p22_sub_226 : DagTree := DagTree.split p22_sub_222 346929539879 p22_sub_225

private noncomputable def p22_ent_227 : DagTree :=
  DagTree.entry 68775321804 140729913603 279315497488 [(4, .toTable 1)]

private noncomputable def p22_ent_228 : DagTree :=
  DagTree.entry 68775330012 140729921795 279315513888 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p22_sub_229 : DagTree := DagTree.split p22_ent_227 348090819292 p22_ent_228

private noncomputable def p22_ent_230 : DagTree :=
  DagTree.entry 68775331036 140729922307 279315515424 []

private noncomputable def p22_ent_231 : DagTree :=
  DagTree.entry 68775395548 140729954563 279315612192 [(4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p22_ent_232 : DagTree :=
  DagTree.entry 68805197912 140695830535 279311290528 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p22_sub_233 : DagTree := DagTree.split p22_ent_231 348091007740 p22_ent_232

private noncomputable def p22_sub_234 : DagTree := DagTree.split p22_ent_230 348090846460 p22_sub_233

private noncomputable def p22_sub_235 : DagTree := DagTree.split p22_sub_229 348090843900 p22_sub_234

private noncomputable def p22_sub_236 : DagTree := DagTree.split p22_sub_226 348082414556 p22_sub_235

noncomputable def p22_chunk_237 : DagTree := p22_sub_236

private noncomputable def p22_ent_238 : DagTree :=
  DagTree.entry 68756463623 140878843904 279445569608 [(0, .toTable 1)]

private noncomputable def p22_ent_239 : DagTree :=
  DagTree.entry 68756463687 140878843912 279445569680 []

private noncomputable def p22_sub_240 : DagTree := DagTree.split p22_ent_238 348202033231 p22_ent_239

private noncomputable def p22_ent_241 : DagTree :=
  DagTree.entry 68756463691 140878843908 279445569680 []

private noncomputable def p22_ent_242 : DagTree :=
  DagTree.entry 68756463693 140878843906 279445569680 []

private noncomputable def p22_sub_243 : DagTree := DagTree.split p22_ent_241 348202033371 p22_ent_242

private noncomputable def p22_sub_244 : DagTree := DagTree.split p22_sub_240 348202033367 p22_sub_243

private noncomputable def p22_ent_245 : DagTree :=
  DagTree.entry 68756463703 140878909448 279445635232 []

private noncomputable def p22_ent_246 : DagTree :=
  DagTree.entry 68756463707 140878909444 279445635232 []

private noncomputable def p22_sub_247 : DagTree := DagTree.split p22_ent_245 348202098935 p22_ent_246

private noncomputable def p22_ent_248 : DagTree :=
  DagTree.entry 68756463709 140878909442 279445635232 []

private noncomputable def p22_ent_249 : DagTree :=
  DagTree.entry 68775322316 140864131331 279449715728 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p22_ent_250 : DagTree :=
  DagTree.entry 68775323076 140864131587 279449716744 []

private noncomputable def p22_sub_251 : DagTree := DagTree.split p22_ent_249 348225038044 p22_ent_250

private noncomputable def p22_sub_252 : DagTree := DagTree.split p22_ent_248 348202098941 p22_sub_251

private noncomputable def p22_sub_253 : DagTree := DagTree.split p22_sub_247 348202098939 p22_sub_252

private noncomputable def p22_sub_254 : DagTree := DagTree.split p22_sub_244 348202033373 p22_sub_253

noncomputable def p22_chunk_255 : DagTree := p22_sub_254

noncomputable def p22_node_256 : DagTree := DagTree.split p22_chunk_237 348116488440 p22_chunk_255

private noncomputable def p22_ent_257 : DagTree :=
  DagTree.entry 68775323340 140864131347 279449716768 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343653230284, opp0 := 141132566803, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 343653230284, opp0 := 141132566803, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69043758796, opp0 := 415742038291, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 69043758796, opp0 := 415742038291, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_258 : DagTree :=
  DagTree.entry 68775322332 140864147715 279449732128 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 1)]

private noncomputable def p22_sub_259 : DagTree := DagTree.split p22_ent_257 348225040108 p22_ent_258

private noncomputable def p22_ent_260 : DagTree :=
  DagTree.entry 68775330524 140864139523 279449732128 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 1)]

private noncomputable def p22_ent_261 : DagTree :=
  DagTree.entry 68775387868 140864180483 279449830432 [(1, .toTable 4)]

private noncomputable def p22_sub_262 : DagTree := DagTree.split p22_ent_260 348225062652 p22_ent_261

private noncomputable def p22_sub_263 : DagTree := DagTree.split p22_sub_259 348225054460 p22_sub_262

private noncomputable def p22_ent_264 : DagTree :=
  DagTree.entry 68775396060 140864172291 279449830432 [(1, .toTable 4)]

private noncomputable def p22_ent_265 : DagTree :=
  DagTree.entry 68855530390 140779716681 279445509152 [(1, .toTable 2)]

private noncomputable def p22_sub_266 : DagTree := DagTree.split p22_ent_264 348225226492 p22_ent_265

private noncomputable def p22_ent_267 : DagTree :=
  DagTree.entry 68855534486 140779717705 279445514272 []

private noncomputable def p22_ent_268 : DagTree :=
  DagTree.entry 68855534998 140779717193 279445514272 []

private noncomputable def p22_ent_269 : DagTree :=
  DagTree.entry 68855535374 140779716817 279445514272 []

private noncomputable def p22_sub_270 : DagTree := DagTree.split p22_ent_268 348301049270 p22_ent_269

private noncomputable def p22_sub_271 : DagTree := DagTree.split p22_ent_267 348301048758 p22_sub_270

private noncomputable def p22_sub_272 : DagTree := DagTree.split p22_sub_266 348301039542 p22_sub_271

private noncomputable def p22_sub_273 : DagTree := DagTree.split p22_sub_263 348225218300 p22_sub_272

noncomputable def p22_chunk_274 : DagTree := p22_sub_273

private noncomputable def p22_ent_275 : DagTree :=
  DagTree.entry 68855535386 140779716805 279445514272 []

private noncomputable def p22_ent_276 : DagTree :=
  DagTree.entry 68890681603 140744626368 279445570052 []

private noncomputable def p22_sub_277 : DagTree := DagTree.split p22_ent_275 348301049658 p22_ent_276

private noncomputable def p22_ent_278 : DagTree :=
  DagTree.entry 68909547740 140729922307 279449732128 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 1)]

private noncomputable def p22_ent_279 : DagTree :=
  DagTree.entry 68909613276 140729955075 279449830432 [(1, .toTable 4)]

private noncomputable def p22_sub_280 : DagTree := DagTree.split p22_ent_278 348359279868 p22_ent_279

private noncomputable def p22_sub_281 : DagTree := DagTree.split p22_sub_277 348336251655 p22_sub_280

private noncomputable def p22_ent_282 : DagTree :=
  DagTree.entry 68909614284 140729955075 279449831440 []

private noncomputable def p22_ent_283 : DagTree :=
  DagTree.entry 68756463703 141147279368 279714005152 []

private noncomputable def p22_sub_284 : DagTree := DagTree.split p22_ent_282 348359445724 p22_ent_283

private noncomputable def p22_ent_285 : DagTree :=
  DagTree.entry 68756463707 141147279364 279714005152 []

private noncomputable def p22_ent_286 : DagTree :=
  DagTree.entry 68756529229 141147279362 279714070672 []

private noncomputable def p22_ent_287 : DagTree :=
  DagTree.entry 68771128770 141130469889 279711860740 [(3, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 13))), (6, .toTable 0)]

private noncomputable def p22_sub_288 : DagTree := DagTree.split p22_ent_286 348470599901 p22_ent_287

private noncomputable def p22_sub_289 : DagTree := DagTree.split p22_ent_285 348470468859 p22_sub_288

private noncomputable def p22_sub_290 : DagTree := DagTree.split p22_sub_284 348470468855 p22_sub_289

private noncomputable def p22_sub_291 : DagTree := DagTree.split p22_sub_281 348359443708 p22_sub_290

noncomputable def p22_chunk_292 : DagTree := p22_sub_291

noncomputable def p22_node_293 : DagTree := DagTree.split p22_chunk_274 348301049646 p22_chunk_292

noncomputable def p22_node_294 : DagTree := DagTree.split p22_node_256 348225039820 p22_node_293

noncomputable def p22_node_295 : DagTree := DagTree.split p22_node_219 346341797326 p22_node_294

noncomputable def p22_node_296 : DagTree := DagTree.split p22_node_146 346054549595 p22_node_295

private noncomputable def p22_ent_297 : DagTree :=
  DagTree.entry 68775323074 141132567041 279718152196 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 5))), (6, .toTable 0)]

private noncomputable def p22_ent_298 : DagTree :=
  DagTree.entry 68775323340 141132566787 279718152208 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343653230284, opp0 := 141132566803, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 343653230284, opp0 := 141132566803, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68775323356, opp0 := 416010473731, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68775323356, opp0 := 416010473731, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_299 : DagTree := DagTree.split p22_ent_297 348493475270 p22_ent_298

private noncomputable def p22_ent_300 : DagTree :=
  DagTree.entry 68775323356 141132583171 279718168608 []

private noncomputable def p22_ent_301 : DagTree :=
  DagTree.entry 68775331548 141132574979 279718168608 []

private noncomputable def p22_sub_302 : DagTree := DagTree.split p22_ent_300 348493491964 p22_ent_301

private noncomputable def p22_sub_303 : DagTree := DagTree.split p22_sub_299 348493475548 p22_sub_302

private noncomputable def p22_ent_304 : DagTree :=
  DagTree.entry 68777428418 141130510849 279718201348 [(0, .toTable 2)]

private noncomputable def p22_ent_305 : DagTree :=
  DagTree.entry 68777493954 141130510853 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77367428546, opp0 := 145425478149, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77367428546, opp0 := 145425478149, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_306 : DagTree := DagTree.split p22_ent_304 348495629766 p22_ent_305

private noncomputable def p22_ent_307 : DagTree :=
  DagTree.entry 68909548764 140998357763 279718168608 []

private noncomputable def p22_ent_308 : DagTree :=
  DagTree.entry 69043757772 140864132355 279718152208 [(0, .toTable 2), (2, .toTable 0), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p22_sub_309 : DagTree := DagTree.split p22_ent_307 348627717372 p22_ent_308

private noncomputable def p22_sub_310 : DagTree := DagTree.split p22_sub_306 348495760842 p22_sub_309

private noncomputable def p22_sub_311 : DagTree := DagTree.split p22_sub_303 348493500156 p22_sub_310

noncomputable def p22_chunk_312 : DagTree := p22_sub_311

private noncomputable def p22_ent_313 : DagTree :=
  DagTree.entry 69043757788 140864148739 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 145159116035, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 145159116035, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_314 : DagTree :=
  DagTree.entry 69043765980 140864140547 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633700572, opp0 := 145159107843, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633700572, opp0 := 145159107843, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_315 : DagTree := DagTree.split p22_ent_313 348761926396 p22_ent_314

private noncomputable def p22_ent_316 : DagTree :=
  DagTree.entry 69043774156 140864132371 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633708748, opp0 := 145159099667, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633708748, opp0 := 145159099667, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_317 : DagTree :=
  DagTree.entry 69043823324 140864181507 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633757916, opp0 := 145159148803, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633757916, opp0 := 145159148803, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_318 : DagTree := DagTree.split p22_ent_316 348761942764 p22_ent_317

private noncomputable def p22_sub_319 : DagTree := DagTree.split p22_sub_315 348761934588 p22_sub_318

private noncomputable def p22_ent_320 : DagTree :=
  DagTree.entry 69043831516 140864173315 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633766108, opp0 := 145159140611, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633766108, opp0 := 145159140611, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_321 : DagTree :=
  DagTree.entry 69043839692 140864165139 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633774284, opp0 := 145159132435, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633774284, opp0 := 145159132435, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_322 : DagTree := DagTree.split p22_ent_320 348762098428 p22_ent_321

private noncomputable def p22_ent_323 : DagTree :=
  DagTree.entry 69163296406 140744708425 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77753230998, opp0 := 145039675721, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77753230998, opp0 := 145039675721, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_324 : DagTree :=
  DagTree.entry 69163377153 140744627648 279718266882 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77753311745, opp0 := 145039594944, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77753311745, opp0 := 145039594944, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_ent_325 : DagTree :=
  DagTree.entry 69163377157 140744627650 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77753311749, opp0 := 145039594946, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77753311749, opp0 := 145039594946, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_326 : DagTree := DagTree.split p22_ent_324 348881644035 p22_ent_325

private noncomputable def p22_sub_327 : DagTree := DagTree.split p22_ent_323 348881563318 p22_sub_326

private noncomputable def p22_sub_328 : DagTree := DagTree.split p22_sub_322 348762106604 p22_sub_327

private noncomputable def p22_sub_329 : DagTree := DagTree.split p22_sub_319 348762090236 p22_sub_328

noncomputable def p22_chunk_330 : DagTree := p22_sub_329

noncomputable def p22_node_331 : DagTree := DagTree.split p22_chunk_312 348761909980 p22_chunk_330

private noncomputable def p22_ent_332 : DagTree :=
  DagTree.entry 69163377173 140744627658 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77753311765, opp0 := 145039594954, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77753311765, opp0 := 145039594954, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_333 : DagTree :=
  DagTree.entry 69177983180 140729921811 279718167072 [(1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77767917772, opp0 := 145024889107, next0 := 292603068960, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77767917772, opp0 := 145024889107, next0 := 292603068960, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_334 : DagTree := DagTree.split p22_ent_332 348881644085 p22_ent_333

private noncomputable def p22_ent_335 : DagTree :=
  DagTree.entry 69177983196 140729923331 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77767917788, opp0 := 145024890627, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77767917788, opp0 := 145024890627, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_336 : DagTree :=
  DagTree.entry 69177984204 140729922323 279718168608 []

private noncomputable def p22_sub_337 : DagTree := DagTree.split p22_ent_335 348896151804 p22_ent_336

private noncomputable def p22_sub_338 : DagTree := DagTree.split p22_sub_334 348896150252 p22_sub_337

private noncomputable def p22_ent_339 : DagTree :=
  DagTree.entry 69178048716 140729954579 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77767983308, opp0 := 145024921875, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77767983308, opp0 := 145024921875, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_340 : DagTree :=
  DagTree.entry 69178048732 140729956099 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77767983324, opp0 := 145024923395, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77767983324, opp0 := 145024923395, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_341 : DagTree := DagTree.split p22_ent_339 348896314092 p22_ent_340

private noncomputable def p22_ent_342 : DagTree :=
  DagTree.entry 69180096710 140727908097 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p22_ent_343 : DagTree :=
  DagTree.entry 69180096726 140727908105 279718266912 [(6, .toTable 6)]

private noncomputable def p22_ent_344 : DagTree :=
  DagTree.entry 69828104199 139672952904 279311319184 [(2, .toTable 2)]

private noncomputable def p22_sub_345 : DagTree := DagTree.split p22_ent_343 348898363638 p22_ent_344

private noncomputable def p22_sub_346 : DagTree := DagTree.split p22_ent_342 348898363598 p22_sub_345

private noncomputable def p22_sub_347 : DagTree := DagTree.split p22_sub_341 348896315644 p22_sub_346

private noncomputable def p22_sub_348 : DagTree := DagTree.split p22_sub_338 348896152812 p22_sub_347

noncomputable def p22_chunk_349 : DagTree := p22_sub_348

private noncomputable def p22_ent_350 : DagTree :=
  DagTree.entry 69828169735 139672985672 279311417488 [(0, .toTable 5), (3, .toTable 5), (4, .toTable 3), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p22_ent_351 : DagTree :=
  DagTree.entry 69832364039 139807203400 279449829520 [(0, .toTable 4), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toMirror 6)]

private noncomputable def p22_sub_352 : DagTree := DagTree.split p22_ent_350 349139587223 p22_ent_351

private noncomputable def p22_ent_353 : DagTree :=
  DagTree.entry 69897297945 139738009606 279445569632 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 1), (3, .toTable 5), (4, .toTable 1), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p22_ent_354 : DagTree :=
  DagTree.entry 69897298009 139738075142 279445635232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 139742269446, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 139742269446, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 140006510598, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 140006510598, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144033042438, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144033042438, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 414615982086, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 414615982086, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_355 : DagTree := DagTree.split p22_ent_353 349342867577 p22_ent_354

private noncomputable def p22_sub_356 : DagTree := DagTree.split p22_sub_352 349282193559 p22_sub_355

private noncomputable def p22_ent_357 : DagTree :=
  DagTree.entry 69962305543 139677147200 279449714824 [(0, .toTable 2)]

private noncomputable def p22_ent_358 : DagTree :=
  DagTree.entry 69962321927 139677147208 279449731216 [(2, .toTable 2)]

private noncomputable def p22_sub_359 : DagTree := DagTree.split p22_ent_357 349412020367 p22_ent_358

private noncomputable def p22_ent_360 : DagTree :=
  DagTree.entry 69962321931 139677147204 279449731216 [(2, .toTable 2)]

private noncomputable def p22_ent_361 : DagTree :=
  DagTree.entry 69962387463 139677179976 279449829520 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70230822919, opp0 := 139677179992, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 70230822919, opp0 := 139677179992, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 139945615432, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 139945615432, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 143972147272, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 143972147272, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 414555086920, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 414555086920, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_362 : DagTree :=
  DagTree.entry 69962387467 139677179972 279449829520 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70230822923, opp0 := 139677179988, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 70230822923, opp0 := 139677179988, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 139945615428, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 139945615428, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 143972147268, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2663040, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 143972147268, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592415, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 414555086916, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 2663040, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69962387483, opp0 := 414555086916, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_363 : DagTree := DagTree.split p22_ent_361 349412216983 p22_ent_362

private noncomputable def p22_sub_364 : DagTree := DagTree.split p22_ent_360 349412053147 p22_sub_363

private noncomputable def p22_sub_365 : DagTree := DagTree.split p22_sub_359 349412053143 p22_sub_364

private noncomputable def p22_sub_366 : DagTree := DagTree.split p22_sub_356 349342933241 p22_sub_365

noncomputable def p22_chunk_367 : DagTree := p22_sub_366

noncomputable def p22_node_368 : DagTree := DagTree.split p22_chunk_349 349139423383 p22_chunk_367

noncomputable def p22_node_369 : DagTree := DagTree.split p22_node_331 348881644045 p22_node_368

private noncomputable def p22_ent_370 : DagTree :=
  DagTree.entry 69832364055 140075638856 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298647, opp0 := 144370606152, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78422298647, opp0 := 144370606152, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_371 : DagTree :=
  DagTree.entry 69897298009 140006445062 279714005152 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 140006510598, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 140006510598, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 140010639366, next0 := 284013166752, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 74192265305, opp0 := 140010639366, next0 := 284013166752, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144301412358, next0 := 284013166752, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144301412358, next0 := 284013166752, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69897363545, opp0 := 414884352006, next0 := 554591977632, footprint := 40, threats := ⟨3222011904, 2134016, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69897363545, opp0 := 414884352006, next0 := 554591977632, footprint := 87, threats := ⟨206208774339, 6121439, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_372 : DagTree := DagTree.split p22_ent_370 349550629047 p22_ent_371

private noncomputable def p22_ent_373 : DagTree :=
  DagTree.entry 70100799495 139807203416 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78690734087, opp0 := 144102170712, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78690734087, opp0 := 144102170712, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_374 : DagTree :=
  DagTree.entry 70165733401 139738075142 279714070624 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70169927705, opp0 := 139738075206, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 70169927705, opp0 := 139738075206, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74460700697, opp0 := 139742269446, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 74460700697, opp0 := 139742269446, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70169927705, opp0 := 144033042438, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 70169927705, opp0 := 144033042438, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70165733465, opp0 := 414615982086, next0 := 554591977632, footprint := 40, threats := ⟨3222011904, 2134016, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 70165733465, opp0 := 414615982086, next0 := 554591977632, footprint := 87, threats := ⟨206208774339, 6121439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_375 : DagTree := DagTree.split p22_ent_373 349819064487 p22_ent_374

private noncomputable def p22_sub_376 : DagTree := DagTree.split p22_sub_372 349611303161 p22_sub_375

private noncomputable def p22_ent_377 : DagTree :=
  DagTree.entry 71038148637 138601353282 279449764000 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p22_ent_378 : DagTree :=
  DagTree.entry 71038214173 138869788738 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79628148765, opp0 := 143164756034, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79628148765, opp0 := 143164756034, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_379 : DagTree := DagTree.split p22_ent_377 350487912637 p22_ent_378

private noncomputable def p22_ent_380 : DagTree :=
  DagTree.entry 71042409110 138865595721 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79632343702, opp0 := 143160563017, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79632343702, opp0 := 143160563017, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_381 : DagTree :=
  DagTree.entry 71057048261 138850956546 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79646982853, opp0 := 143145923842, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79646982853, opp0 := 143145923842, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_ent_382 : DagTree :=
  DagTree.entry 71057048277 138850956554 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79646982869, opp0 := 143145923850, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79646982869, opp0 := 143145923850, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_383 : DagTree := DagTree.split p22_ent_381 350775315149 p22_ent_382

private noncomputable def p22_sub_384 : DagTree := DagTree.split p22_ent_380 350760676022 p22_sub_383

private noncomputable def p22_sub_385 : DagTree := DagTree.split p22_sub_379 350756479165 p22_sub_384

private noncomputable def p22_sub_386 : DagTree := DagTree.split p22_sub_376 349879804025 p22_sub_385

noncomputable def p22_chunk_387 : DagTree := p22_sub_386

private noncomputable def p22_ent_388 : DagTree :=
  DagTree.entry 71306584093 138601418818 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79896518685, opp0 := 142896386114, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79896518685, opp0 := 142896386114, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_389 : DagTree :=
  DagTree.entry 71310779030 138597225801 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900713622, opp0 := 142892193097, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900713622, opp0 := 142892193097, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_390 : DagTree := DagTree.split p22_ent_388 351024849085 p22_ent_389

private noncomputable def p22_ent_391 : DagTree :=
  DagTree.entry 71310795265 138597209536 279718266882 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900729857, opp0 := 142892176832, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900729857, opp0 := 142892176832, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_ent_392 : DagTree :=
  DagTree.entry 71310795269 138597209538 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900729861, opp0 := 142892176834, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900729861, opp0 := 142892176834, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_393 : DagTree := DagTree.split p22_ent_391 351029062147 p22_ent_392

private noncomputable def p22_sub_394 : DagTree := DagTree.split p22_sub_390 351029045942 p22_sub_393

private noncomputable def p22_ent_395 : DagTree :=
  DagTree.entry 71310795285 138597209546 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900729877, opp0 := 142892176842, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900729877, opp0 := 142892176842, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_396 : DagTree :=
  DagTree.entry 71310796292 138597208515 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900730884, opp0 := 142892175811, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900730884, opp0 := 142892175811, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_397 : DagTree := DagTree.split p22_ent_395 351029062197 p22_ent_396

private noncomputable def p22_ent_398 : DagTree :=
  DagTree.entry 71310796308 138597208523 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900730900, opp0 := 142892175819, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900730900, opp0 := 142892175819, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_399 : DagTree :=
  DagTree.entry 71310860804 138597144003 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900795396, opp0 := 142892111299, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900795396, opp0 := 142892111299, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_ent_400 : DagTree :=
  DagTree.entry 71310860820 138597144011 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79900795412, opp0 := 142892111307, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 79900795412, opp0 := 142892111307, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_401 : DagTree := DagTree.split p22_ent_399 351029127692 p22_ent_400

private noncomputable def p22_sub_402 : DagTree := DagTree.split p22_ent_398 351029063220 p22_sub_401

private noncomputable def p22_sub_403 : DagTree := DagTree.split p22_sub_397 351029063180 p22_sub_402

private noncomputable def p22_sub_404 : DagTree := DagTree.split p22_sub_394 351029062157 p22_sub_403

noncomputable def p22_chunk_405 : DagTree := p22_sub_404

noncomputable def p22_node_406 : DagTree := DagTree.split p22_chunk_387 350775315189 p22_chunk_405

private noncomputable def p22_ent_407 : DagTree :=
  DagTree.entry 72109805768 137798098951 279718166800 [(2, .toTable 1)]

private noncomputable def p22_ent_408 : DagTree :=
  DagTree.entry 72109806024 137798131719 279718199824 [(1, .toTable 0)]

private noncomputable def p22_sub_409 : DagTree := DagTree.split p22_ent_407 351827972568 p22_ent_408

private noncomputable def p22_ent_410 : DagTree :=
  DagTree.entry 72109806040 137798132231 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109871576, opp0 := 137798133255, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 72109871576, opp0 := 137798133255, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 137798197767, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 137798197767, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 142093099527, next0 := 284013168672, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 142093099527, next0 := 284013168672, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 412676039175, next0 := 554596108320, footprint := 36, threats := ⟨3221237760, 65536, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 72109807064, opp0 := 412676039175, next0 := 554596108320, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_411 : DagTree :=
  DagTree.entry 72248291844 137659712963 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80838226436, opp0 := 141954680259, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 80838226436, opp0 := 141954680259, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_412 : DagTree := DagTree.split p22_ent_410 351828006392 p22_ent_411

private noncomputable def p22_sub_413 : DagTree := DagTree.split p22_sub_409 351828005848 p22_sub_412

private noncomputable def p22_ent_414 : DagTree :=
  DagTree.entry 72248291860 137659712971 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80838226452, opp0 := 141954680267, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 80838226452, opp0 := 141954680267, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_415 : DagTree :=
  DagTree.entry 72248291864 137659712967 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80838226456, opp0 := 141954680263, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 80838226456, opp0 := 141954680263, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_416 : DagTree := DagTree.split p22_ent_414 351966558772 p22_ent_415

private noncomputable def p22_ent_417 : DagTree :=
  DagTree.entry 69901492249 144032976902 283744731232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901557785, opp0 := 144032976966, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69901557785, opp0 := 144032976966, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144033042438, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144033042438, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144301412358, next0 := 284013166752, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 144301412358, next0 := 284013166752, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 418910883846, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69901492313, opp0 := 418910883846, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_418 : DagTree :=
  DagTree.entry 69962387463 143967952968 283740602512 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966581767, opp0 := 143967952984, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69966581767, opp0 := 143967952984, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 143972147272, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 143972147272, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 144236388424, next0 := 284009037984, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 144236388424, next0 := 284009037984, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 418845859912, next0 := 558618509472, footprint := 24, threats := ⟨51118080, 3711104, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 69962387479, opp0 := 418845859912, next0 := 558618509472, footprint := 103, threats := ⟨209379668163, 4544351, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_419 : DagTree :=
  DagTree.entry 69962306246 143972114689 283744683016 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962322630, opp0 := 143972115713, next0 := 283744700424, footprint := 80, threats := ⟨206208761856, 2662400, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69962322630, opp0 := 143972115713, next0 := 283744700424, footprint := 47, threats := ⟨3222024387, 5593055, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962307270, opp0 := 144240550145, next0 := 284013119496, footprint := 68, threats := ⟨206158442496, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 69962307270, opp0 := 144240550145, next0 := 284013119496, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962307270, opp0 := 418850021633, next0 := 558622590984, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69962307270, opp0 := 418850021633, next0 := 558622590984, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_420 : DagTree := DagTree.split p22_ent_418 353702989975 p22_ent_419

private noncomputable def p22_sub_421 : DagTree := DagTree.split p22_ent_417 353646223481 p22_sub_420

private noncomputable def p22_sub_422 : DagTree := DagTree.split p22_sub_416 351966558776 p22_sub_421

private noncomputable def p22_sub_423 : DagTree := DagTree.split p22_sub_413 351966558732 p22_sub_422

noncomputable def p22_chunk_424 : DagTree := p22_sub_423

private noncomputable def p22_ent_425 : DagTree :=
  DagTree.entry 69962306262 143972114697 283744683040 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962322646, opp0 := 143972115721, next0 := 283744700448, footprint := 80, threats := ⟨206208761856, 2662400, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69962322646, opp0 := 143972115721, next0 := 283744700448, footprint := 47, threats := ⟨3222024387, 5593055, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962307286, opp0 := 144240550153, next0 := 284013119520, footprint := 68, threats := ⟨206158442496, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 69962307286, opp0 := 144240550153, next0 := 284013119520, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962307286, opp0 := 418850021641, next0 := 558622591008, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69962307286, opp0 := 418850021641, next0 := 558622591008, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_426 : DagTree :=
  DagTree.entry 69966516424 143967920135 283744698640 [(2, .toTable 2)]

private noncomputable def p22_sub_427 : DagTree := DagTree.split p22_ent_425 353706989302 p22_ent_426

private noncomputable def p22_ent_428 : DagTree :=
  DagTree.entry 69966581960 143967952903 283744796944 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966582216, opp0 := 143967952919, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2662912, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69966582216, opp0 := 143967952919, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 5592543, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 143967953159, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2662912, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 143967953159, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 5592543, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 144236388359, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 144236388359, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 418845859847, next0 := 558622703904, footprint := 18, threats := ⟨50331840, 2663042, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 69966581976, opp0 := 418845859847, next0 := 558622703904, footprint := 109, threats := ⟨209380454403, 5592413, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_429 : DagTree :=
  DagTree.entry 74090108058 139643102021 283543472160 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74224325786, opp0 := 139710210885, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74224325786, opp0 := 139710210885, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_430 : DagTree := DagTree.split p22_ent_428 353711378904 p22_ent_429

private noncomputable def p22_sub_431 : DagTree := DagTree.split p22_sub_427 353711215064 p22_sub_430

private noncomputable def p22_ent_432 : DagTree :=
  DagTree.entry 74123137031 139672985688 283606384800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257354759, opp0 := 139677179992, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74257354759, opp0 := 139677179992, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p22_ent_433 : DagTree :=
  DagTree.entry 74123137031 139677179976 283610579088 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257354759, opp0 := 139677179992, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74257354759, opp0 := 139677179992, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p22_sub_434 : DagTree := DagTree.split p22_ent_432 357729521831 p22_ent_433

private noncomputable def p22_ent_435 : DagTree :=
  DagTree.entry 74192265241 139742203910 283744731232 []

private noncomputable def p22_ent_436 : DagTree :=
  DagTree.entry 74257273032 139672952839 283740487952 [(0, .toTable 2), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1)]

private noncomputable def p22_ent_437 : DagTree :=
  DagTree.entry 74257289416 139672952855 283740504352 [(2, .toTable 2)]

private noncomputable def p22_sub_438 : DagTree := DagTree.split p22_ent_436 357997760984 p22_ent_437

private noncomputable def p22_sub_439 : DagTree := DagTree.split p22_ent_435 357936996473 p22_sub_438

private noncomputable def p22_sub_440 : DagTree := DagTree.split p22_sub_434 357733716119 p22_sub_439

private noncomputable def p22_sub_441 : DagTree := DagTree.split p22_sub_431 357633580218 p22_sub_440

noncomputable def p22_chunk_442 : DagTree := p22_sub_441

noncomputable def p22_node_443 : DagTree := DagTree.split p22_chunk_424 353706989262 p22_chunk_442

noncomputable def p22_node_444 : DagTree := DagTree.split p22_node_406 351029127732 p22_node_443

noncomputable def p22_node_445 : DagTree := DagTree.split p22_node_369 349412216987 p22_node_444

private noncomputable def p22_ent_446 : DagTree :=
  DagTree.entry 74257354952 139672985623 283740602656 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74261549256, opp0 := 139672985879, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2662912, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74261549256, opp0 := 139672985879, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 5592543, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257355208, opp0 := 139677179927, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2662912, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74257355208, opp0 := 139677179927, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 5592543, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257355208, opp0 := 139941421079, next0 := 284009038368, footprint := 72, threats := ⟨206159216640, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 74257355208, opp0 := 139941421079, next0 := 284009038368, footprint := 55, threats := ⟨3271569603, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_447 : DagTree :=
  DagTree.entry 74257273288 139677147143 283744682512 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_sub_448 : DagTree := DagTree.split p22_ent_446 357997957608 p22_ent_447

private noncomputable def p22_ent_449 : DagTree :=
  DagTree.entry 74192265301 140010639370 284013166752 []

private noncomputable def p22_ent_450 : DagTree :=
  DagTree.entry 74257273288 139941388295 284008923664 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_sub_451 : DagTree := DagTree.split p22_ent_449 358205432053 p22_ent_450

private noncomputable def p22_sub_452 : DagTree := DagTree.split p22_sub_448 358001955800 p22_sub_451

private noncomputable def p22_ent_453 : DagTree :=
  DagTree.entry 74529902600 139672952839 284013117520 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74529918984, opp0 := 139672952855, next0 := 284013133920, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 74529918984, opp0 := 139672952855, next0 := 284013133920, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toTable 2)]

private noncomputable def p22_ent_454 : DagTree :=
  DagTree.entry 74529902728 139672952903 284013117712 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74529919112, opp0 := 139672952919, next0 := 284013134112, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 74529919112, opp0 := 139672952919, next0 := 284013134112, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_sub_455 : DagTree := DagTree.split p22_ent_453 358543020120 p22_ent_454

private noncomputable def p22_ent_456 : DagTree :=
  DagTree.entry 75214110851 138582011980 283606384912 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 98))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 98))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p22_ent_457 : DagTree :=
  DagTree.entry 72082624642 150710280257 292603166980 []

private noncomputable def p22_sub_458 : DagTree := DagTree.split p22_ent_456 358820495763 p22_ent_457

private noncomputable def p22_sub_459 : DagTree := DagTree.split p22_sub_455 358543020440 p22_sub_458

private noncomputable def p22_sub_460 : DagTree := DagTree.split p22_sub_452 358266196952 p22_sub_459

noncomputable def p22_chunk_461 : DagTree := p22_sub_460

private noncomputable def p22_ent_462 : DagTree :=
  DagTree.entry 73355026881 149437878786 292603167748 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 90534896065, opp0 := 149437879810, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 90534896065, opp0 := 149437879810, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73355027905, opp0 := 166617747970, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 73355027905, opp0 := 166617747970, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_463 : DagTree :=
  DagTree.entry 74257273288 148262887431 292330422800 [(1, .toTable 2)]

private noncomputable def p22_sub_464 : DagTree := DagTree.split p22_ent_462 365958194629 p22_ent_463

private noncomputable def p22_ent_465 : DagTree :=
  DagTree.entry 74257289672 148262887943 292330439696 [(2, .toTable 2)]

private noncomputable def p22_ent_466 : DagTree :=
  DagTree.entry 74257354759 148262920280 292330537120 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74525790215, opp0 := 148267114584, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74525790215, opp0 := 148267114584, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74261549063, opp0 := 148531355736, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74261549063, opp0 := 148531355736, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74261549063, opp0 := 165442789464, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74261549063, opp0 := 165442789464, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_467 : DagTree := DagTree.split p22_ent_465 366587729368 p22_ent_466

private noncomputable def p22_sub_468 : DagTree := DagTree.split p22_sub_464 366587696088 p22_sub_467

private noncomputable def p22_ent_469 : DagTree :=
  DagTree.entry 74257355208 148262920711 292330538000 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_470 : DagTree :=
  DagTree.entry 74257354759 148267114568 292334731408 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74525790215, opp0 := 148267114584, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74525790215, opp0 := 148267114584, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257354775, opp0 := 148535550024, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74257354775, opp0 := 148535550024, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74257354775, opp0 := 165446983752, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 6856832, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 74257354775, opp0 := 165446983752, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 1398623, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_471 : DagTree := DagTree.split p22_ent_469 366587893208 p22_ent_470

private noncomputable def p22_ent_472 : DagTree :=
  DagTree.entry 74323906564 148468932611 292603101256 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74323972100, opp0 := 148468932675, next0 := 292603166856, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74323972100, opp0 := 148468932675, next0 := 292603166856, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 91503775748, opp0 := 148468998147, next0 := 309783035976, footprint := 66, threats := ⟨206158430400, 1024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 91503775748, opp0 := 148468998147, next0 := 309783035976, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74323972100, opp0 := 165648801795, next0 := 309783035976, footprint := 66, threats := ⟨206158430400, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 74323972100, opp0 := 165648801795, next0 := 309783035976, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_473 : DagTree :=
  DagTree.entry 74323906580 148468932619 292603101280 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74323972116, opp0 := 148468932683, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 74323972116, opp0 := 148468932683, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p22_ent_474 : DagTree :=
  DagTree.entry 74529918984 148262887431 292603068496 [(2, .toTable 2)]

private noncomputable def p22_sub_475 : DagTree := DagTree.split p22_ent_473 366927007860 p22_ent_474

private noncomputable def p22_sub_476 : DagTree := DagTree.split p22_ent_472 366927007820 p22_sub_475

private noncomputable def p22_sub_477 : DagTree := DagTree.split p22_sub_471 366592086167 p22_sub_476

private noncomputable def p22_sub_478 : DagTree := DagTree.split p22_sub_468 366587891879 p22_sub_477

noncomputable def p22_chunk_479 : DagTree := p22_sub_478

noncomputable def p22_node_480 : DagTree := DagTree.split p22_chunk_461 364685791622 p22_chunk_479

private noncomputable def p22_ent_481 : DagTree :=
  DagTree.entry 74529984520 148262920199 292603166800 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74529984536, opp0 := 165442789383, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 74529984536, opp0 := 165442789383, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_482 : DagTree :=
  DagTree.entry 75167449292 147105263875 292082975248 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75184226508, opp0 := 147105263891, next0 := 292099752480, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 75184226508, opp0 := 147105263891, next0 := 292099752480, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 147122041091, next0 := 292099752480, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 147122041091, next0 := 292099752480, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 164285133059, next0 := 309262844448, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 164285133059, next0 := 309262844448, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 421983170819, next0 := 566960882208, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 421983170819, next0 := 566960882208, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_483 : DagTree := DagTree.split p22_ent_481 367133151320 p22_ent_482

private noncomputable def p22_ent_484 : DagTree :=
  DagTree.entry 75167449812 147105263883 292082975776 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75184227028, opp0 := 147105264907, next0 := 292099754016, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 75184227028, opp0 := 147105264907, next0 := 292099754016, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 147122041099, next0 := 292099754016, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 147122041099, next0 := 292099754016, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 164285133067, next0 := 309262845984, footprint := 80, threats := ⟨206208761856, 2129920, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 164285133067, next0 := 309262845984, footprint := 47, threats := ⟨3222024387, 6125535, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 421983170827, next0 := 566960883744, footprint := 48, threats := ⟨3271557120, 2662400, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 421983170827, next0 := 566960883744, footprint := 79, threats := ⟨206159229123, 5593055, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_485 : DagTree :=
  DagTree.entry 75348328579 147171946572 292330537232 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_486 : DagTree := DagTree.split p22_ent_484 367250425588 p22_ent_485

private noncomputable def p22_sub_487 : DagTree := DagTree.split p22_sub_483 367250424540 p22_sub_486

private noncomputable def p22_ent_488 : DagTree :=
  DagTree.entry 75397615623 147391094976 292598972680 [(0, .toTable 0)]

private noncomputable def p22_ent_489 : DagTree :=
  DagTree.entry 75397615639 147391094984 292598972704 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p22_sub_490 : DagTree := DagTree.split p22_ent_488 367996588303 p22_ent_489

private noncomputable def p22_ent_491 : DagTree :=
  DagTree.entry 76371251592 146148958279 292330471952 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 3), (3, .toTable 0), (4, .toTable 3), (5, .toTable 3), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p22_ent_492 : DagTree :=
  DagTree.entry 76371251608 146148958791 292330472480 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p22_ent_493 : DagTree :=
  DagTree.entry 76371252104 146148958295 292330472480 [(1, .toTable 2)]

private noncomputable def p22_sub_494 : DagTree := DagTree.split p22_ent_492 368701724088 p22_ent_493

private noncomputable def p22_sub_495 : DagTree := DagTree.split p22_ent_491 368701723544 p22_sub_494

private noncomputable def p22_sub_496 : DagTree := DagTree.split p22_sub_490 367996588343 p22_sub_495

private noncomputable def p22_sub_497 : DagTree := DagTree.split p22_sub_487 367678865811 p22_sub_496

noncomputable def p22_chunk_498 : DagTree := p22_sub_497

private noncomputable def p22_ent_499 : DagTree :=
  DagTree.entry 76371252632 146149024327 292330539040 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76639688088, opp0 := 146153218631, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76639688088, opp0 := 146153218631, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 146417459783, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 146417459783, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 163328893511, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 163328893511, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 421026931271, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 421026931271, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_500 : DagTree :=
  DagTree.entry 76371317144 146148959815 292330539040 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76639752600, opp0 := 146153154119, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76639752600, opp0 := 146153154119, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 146417395271, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 146417395271, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 163328828999, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 163328828999, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 421026866759, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76375511448, opp0 := 421026866759, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_501 : DagTree := DagTree.split p22_ent_499 368701791672 p22_ent_500

private noncomputable def p22_ent_502 : DagTree :=
  DagTree.entry 76371317640 146148959319 292330539040 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76639753096, opp0 := 146153153623, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76639753096, opp0 := 146153153623, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 146417394775, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 146417394775, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 163328828503, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 163328828503, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 421026866263, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76375511944, opp0 := 421026866263, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_503 : DagTree :=
  DagTree.entry 76371251608 146153152583 292334666272 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76639687064, opp0 := 146153218119, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76639687064, opp0 := 146153218119, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 146421588039, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 146421588039, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 163333021767, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 163333021767, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 421031059527, next0 := 567212638752, footprint := 48, threats := ⟨3271557120, 2629632, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76371317144, opp0 := 421031059527, next0 := 567212638752, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_504 : DagTree := DagTree.split p22_ent_502 368701856680 p22_ent_503

private noncomputable def p22_sub_505 : DagTree := DagTree.split p22_sub_501 368701856184 p22_sub_504

private noncomputable def p22_ent_506 : DagTree :=
  DagTree.entry 76371252632 146153153095 292334667808 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76639688088, opp0 := 146153218631, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76639688088, opp0 := 146153218631, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 146421588551, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 146421588551, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163333022279, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163333022279, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 421031060039, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 421031060039, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_507 : DagTree :=
  DagTree.entry 76375445896 146149023815 292334731792 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643881352, opp0 := 146149023831, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643881352, opp0 := 146149023831, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 146417459271, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 146417459271, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163328892999, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163328892999, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 421026930759, next0 := 567212638752, footprint := 48, threats := ⟨3271557120, 2629632, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 421026930759, next0 := 567212638752, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_508 : DagTree := DagTree.split p22_ent_506 368705920440 p22_ent_507

private noncomputable def p22_ent_509 : DagTree :=
  DagTree.entry 76371252632 146417394247 292598908960 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 146417459783, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 146417459783, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 146421588551, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 146421588551, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163597263431, next0 := 309778843680, footprint := 72, threats := ⟨206159216640, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163597263431, next0 := 309778843680, footprint := 55, threats := ⟨3271569603, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 421295301191, next0 := 567476881440, footprint := 40, threats := ⟨3222011904, 1581056, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 421295301191, next0 := 567476881440, footprint := 87, threats := ⟨206208774339, 6674399, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_510 : DagTree :=
  DagTree.entry 76375445896 146417393735 292603101712 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511432, opp0 := 146417393751, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375511432, opp0 := 146417393751, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 146417459271, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 146417459271, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163597262919, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163597262919, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 421295300679, next0 := 567481008672, footprint := 36, threats := ⟨3221237760, 532480, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 421295300679, next0 := 567481008672, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_511 : DagTree :=
  DagTree.entry 76475548929 146317357760 292603168770 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 93655418113, opp0 := 146317357762, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 93655418113, opp0 := 146317357762, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76475548931, opp0 := 163497226944, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 76475548931, opp0 := 163497226944, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_512 : DagTree := DagTree.split p22_ent_510 368978547608 p22_ent_511

private noncomputable def p22_sub_513 : DagTree := DagTree.split p22_ent_509 368970161592 p22_sub_512

private noncomputable def p22_sub_514 : DagTree := DagTree.split p22_sub_508 368710177688 p22_sub_513

private noncomputable def p22_sub_515 : DagTree := DagTree.split p22_sub_505 368705917880 p22_sub_514

noncomputable def p22_chunk_516 : DagTree := p22_sub_515

noncomputable def p22_node_517 : DagTree := DagTree.split p22_chunk_498 368701724584 p22_chunk_516

noncomputable def p22_node_518 : DagTree := DagTree.split p22_node_480 367132987480 p22_node_517

private noncomputable def p22_ent_519 : DagTree :=
  DagTree.entry 76643848324 146148958531 292603068936 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848332, opp0 := 163328827715, next0 := 309782938128, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 76643848332, opp0 := 163328827715, next0 := 309782938128, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848332, opp0 := 421026865475, next0 := 567480975888, footprint := 33, threats := ⟨3221225475, 532488, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 76643848332, opp0 := 421026865475, next0 := 567480975888, footprint := 94, threats := ⟨206209560768, 7722967, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_520 : DagTree :=
  DagTree.entry 76643848340 146148958539 292603068960 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848852, opp0 := 163328827723, next0 := 309782938656, footprint := 66, threats := ⟨206158430400, 138, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 76643848852, opp0 := 163328827723, next0 := 309782938656, footprint := 61, threats := ⟨3272355843, 8255317, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848852, opp0 := 421026865483, next0 := 567480976416, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 76643848852, opp0 := 421026865483, next0 := 567480976416, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_521 : DagTree := DagTree.split p22_ent_519 369246917260 p22_ent_520

private noncomputable def p22_ent_522 : DagTree :=
  DagTree.entry 76643848332 146148959043 292603069456 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643849356, opp0 := 146148959059, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643849356, opp0 := 146148959059, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 146148960067, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 146148960067, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 163328828227, next0 := 309782938656, footprint := 66, threats := ⟨206158430400, 130, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 163328828227, next0 := 309782938656, footprint := 61, threats := ⟨3272355843, 8255325, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 421026865987, next0 := 567480976416, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 421026865987, next0 := 567480976416, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_523 : DagTree :=
  DagTree.entry 76643848332 146148991299 292603101712 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643913868, opp0 := 146148991315, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643913868, opp0 := 146148991315, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 146149056835, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 146149056835, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 163328860483, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 163328860483, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 421026898243, next0 := 567481008672, footprint := 36, threats := ⟨3221237760, 532480, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 76643848348, opp0 := 421026898243, next0 := 567481008672, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_524 : DagTree := DagTree.split p22_ent_522 369246917788 p22_ent_523

private noncomputable def p22_sub_525 : DagTree := DagTree.split p22_sub_521 369246917300 p22_sub_524

private noncomputable def p22_ent_526 : DagTree :=
  DagTree.entry 76643848852 146148991307 292603102240 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643914388, opp0 := 146148992331, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643914388, opp0 := 146148992331, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 146149056843, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 146149056843, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 163328860491, next0 := 309782972448, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 163328860491, next0 := 309782972448, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 421026898251, next0 := 567481010208, footprint := 36, threats := ⟨3221237760, 532480, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 76643849876, opp0 := 421026898251, next0 := 567481010208, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_527 : DagTree :=
  DagTree.entry 76643881108 146148959051 292603102240 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643946644, opp0 := 146148960075, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643946644, opp0 := 146148960075, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 146149024587, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 146149024587, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 163328828235, next0 := 309782972448, footprint := 68, threats := ⟨206158442496, 8, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 163328828235, next0 := 309782972448, footprint := 59, threats := ⟨3272343747, 8255447, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 421026865995, next0 := 567481010208, footprint := 36, threats := ⟨3221237760, 532488, 4096, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 76643882132, opp0 := 421026865995, next0 := 567481010208, footprint := 91, threats := ⟨206209548483, 7722967, 794819, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_528 : DagTree := DagTree.split p22_ent_526 369246951092 p22_ent_527

private noncomputable def p22_ent_529 : DagTree :=
  DagTree.entry 76677402632 146115436567 292603101280 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 93857271816, opp0 := 146115502103, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 93857271816, opp0 := 146115502103, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76677468168, opp0 := 163295305751, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 76677468168, opp0 := 163295305751, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_530 : DagTree :=
  DagTree.entry 76677402642 146115436749 292603101472 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 93857271826, opp0 := 146115502285, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 93857271826, opp0 := 146115502285, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76677468178, opp0 := 163295305933, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 76677468178, opp0 := 163295305933, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_531 : DagTree :=
  DagTree.entry 77361054156 145024880643 292196196880 []

private noncomputable def p22_sub_532 : DagTree := DagTree.split p22_ent_530 369280504114 p22_ent_531

private noncomputable def p22_sub_533 : DagTree := DagTree.split p22_ent_529 369280503912 p22_sub_532

private noncomputable def p22_sub_534 : DagTree := DagTree.split p22_sub_528 369246983348 p22_sub_533

private noncomputable def p22_sub_535 : DagTree := DagTree.split p22_sub_525 369246950044 p22_sub_534

noncomputable def p22_chunk_536 : DagTree := p22_sub_535

private noncomputable def p22_ent_537 : DagTree :=
  DagTree.entry 77365264604 145024889091 292200415776 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365265116, opp0 := 162204758275, next0 := 309380285472, footprint := 66, threats := ⟨206158430400, 514, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 77365265116, opp0 := 162204758275, next0 := 309380285472, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365265116, opp0 := 419902796035, next0 := 567078323232, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365265116, opp0 := 419902796035, next0 := 567078323232, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_538 : DagTree :=
  DagTree.entry 77365330140 145024921859 292200514080 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365330652, opp0 := 162204791043, next0 := 309380383776, footprint := 66, threats := ⟨206158430400, 514, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 77365330652, opp0 := 162204791043, next0 := 309380383776, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365330652, opp0 := 419902828803, next0 := 567078421536, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365330652, opp0 := 419902828803, next0 := 567078421536, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_539 : DagTree := DagTree.split p22_ent_537 369565680380 p22_ent_538

private noncomputable def p22_ent_540 : DagTree :=
  DagTree.entry 77365256908 145159098627 292334617616 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p22_ent_541 : DagTree :=
  DagTree.entry 77365257932 145159098643 292334618656 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 145427534099, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 145427534099, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 162338967827, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 162338967827, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 420037005587, next0 := 567212541984, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 420037005587, next0 := 567212541984, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_542 : DagTree := DagTree.split p22_ent_540 369699874524 p22_ent_541

private noncomputable def p22_sub_543 : DagTree := DagTree.split p22_sub_539 369565844220 p22_sub_542

private noncomputable def p22_ent_544 : DagTree :=
  DagTree.entry 77445464982 145074683977 292330411040 [(1, .toTable 2)]

private noncomputable def p22_ent_545 : DagTree :=
  DagTree.entry 77445469078 145074685001 292330416160 []

private noncomputable def p22_sub_546 : DagTree := DagTree.split p22_ent_544 369775876022 p22_ent_545

private noncomputable def p22_ent_547 : DagTree :=
  DagTree.entry 77445469590 145074684489 292330416160 []

private noncomputable def p22_ent_548 : DagTree :=
  DagTree.entry 77445469966 145074684113 292330416160 []

private noncomputable def p22_ent_549 : DagTree :=
  DagTree.entry 77445469978 145074684101 292330416160 []

private noncomputable def p22_sub_550 : DagTree := DagTree.split p22_ent_548 369775886126 p22_ent_549

private noncomputable def p22_sub_551 : DagTree := DagTree.split p22_ent_547 369775885750 p22_sub_550

private noncomputable def p22_sub_552 : DagTree := DagTree.split p22_sub_546 369775885238 p22_sub_551

private noncomputable def p22_sub_553 : DagTree := DagTree.split p22_sub_543 369699876588 p22_sub_552

noncomputable def p22_chunk_554 : DagTree := p22_sub_553

noncomputable def p22_node_555 : DagTree := DagTree.split p22_chunk_536 369557251036 p22_chunk_554

private noncomputable def p22_ent_556 : DagTree :=
  DagTree.entry 77479100445 145045368834 292334731360 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77747535901, opp0 := 145045368898, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77747535901, opp0 := 145045368898, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 145313804290, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 145313804290, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 162225238018, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 162225238018, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 419923275778, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 419923275778, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_557 : DagTree :=
  DagTree.entry 77479133195 145045336084 292334731360 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77747568651, opp0 := 145045336148, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77747568651, opp0 := 145045336148, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 145313771540, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 145313771540, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 162225205268, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 162225205268, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 419923243028, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 419923243028, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_558 : DagTree := DagTree.split p22_ent_556 369813831805 p22_ent_557

private noncomputable def p22_ent_559 : DagTree :=
  DagTree.entry 77365257932 145427534083 292603054096 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 145427534099, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77365274316, opp0 := 145427534099, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257948, opp0 := 162607403267, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 77365257948, opp0 := 162607403267, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257948, opp0 := 420305441027, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77365257948, opp0 := 420305441027, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_560 : DagTree :=
  DagTree.entry 77633692364 145159099651 292603054096 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633708748, opp0 := 145159099667, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633708748, opp0 := 145159099667, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 145159116035, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 145159116035, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 162338968835, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 162338968835, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 420037006595, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77633692380, opp0 := 420037006595, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_561 : DagTree := DagTree.split p22_ent_559 369968312028 p22_ent_560

private noncomputable def p22_sub_562 : DagTree := DagTree.split p22_sub_558 369813864555 p22_sub_561

private noncomputable def p22_ent_563 : DagTree :=
  DagTree.entry 78422216711 143967920200 292200398992 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 143967920216, next0 := 292200415392, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 143967920216, next0 := 292200415392, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 161147789384, next0 := 309380284560, footprint := 65, threats := ⟨206158430211, 2, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 161147789384, next0 := 309380284560, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 418845827144, next0 := 567078322320, footprint := 33, threats := ⟨3221225475, 2129922, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 418845827144, next0 := 567078322320, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_564 : DagTree :=
  DagTree.entry 78422233095 143967920328 292200415504 []

private noncomputable def p22_sub_565 : DagTree := DagTree.split p22_ent_563 370622615703 p22_ent_564

private noncomputable def p22_ent_566 : DagTree :=
  DagTree.entry 78552322055 143972147272 292334731408 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78820757511, opp0 := 143972147288, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78820757511, opp0 := 143972147288, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 144240582728, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 144240582728, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 161152016456, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4726912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 161152016456, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3528543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 418850054216, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78552322071, opp0 := 418850054216, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_567 : DagTree :=
  DagTree.entry 79628083229 142896320578 292334665888 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79628148765, opp0 := 160076189762, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 79628148765, opp0 := 160076189762, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_568 : DagTree :=
  DagTree.entry 82713071623 139807203416 292330537120 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82981507079, opp0 := 139811397720, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 82981507079, opp0 := 139811397720, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82717265927, opp0 := 140075638872, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 82717265927, opp0 := 140075638872, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82717265927, opp0 := 156987072600, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 82717265927, opp0 := 156987072600, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_569 : DagTree := DagTree.split p22_ent_567 371962749117 p22_ent_568

private noncomputable def p22_sub_570 : DagTree := DagTree.split p22_ent_566 370887053463 p22_sub_569

private noncomputable def p22_sub_571 : DagTree := DagTree.split p22_sub_565 370622648599 p22_sub_570

private noncomputable def p22_sub_572 : DagTree := DagTree.split p22_sub_562 370236746460 p22_sub_571

noncomputable def p22_chunk_573 : DagTree := p22_sub_572

private noncomputable def p22_ent_574 : DagTree :=
  DagTree.entry 82713071623 139811397704 292334731408 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82981507079, opp0 := 139811397720, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 82981507079, opp0 := 139811397720, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82713071639, opp0 := 140079833160, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 82713071639, opp0 := 140079833160, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 82713071639, opp0 := 156991266888, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4726912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 82713071639, opp0 := 156991266888, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3528543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_575 : DagTree :=
  DagTree.entry 83804045443 138716229708 292330537232 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_576 : DagTree := DagTree.split p22_ent_574 375047803031 p22_ent_575

private noncomputable def p22_ent_577 : DagTree :=
  DagTree.entry 74462265346 165510381569 309782908996 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p22_ent_578 : DagTree :=
  DagTree.entry 74462265354 165510381573 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p22_sub_579 : DagTree := DagTree.split p22_ent_577 384245174342 p22_ent_578

private noncomputable def p22_sub_580 : DagTree := DagTree.split p22_sub_576 376134582675 p22_sub_579

private noncomputable def p22_ent_581 : DagTree :=
  DagTree.entry 74462265418 165510381589 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p22_ent_582 : DagTree :=
  DagTree.entry 74462273538 165510385665 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_583 : DagTree := DagTree.split p22_ent_581 384245174506 p22_ent_582

private noncomputable def p22_ent_584 : DagTree :=
  DagTree.entry 74462273546 165510385669 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_585 : DagTree :=
  DagTree.entry 74462273610 165510385685 309782921376 []

private noncomputable def p22_ent_586 : DagTree :=
  DagTree.entry 75184227523 164285231872 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75184227531, opp0 := 164285231876, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 75184227531, opp0 := 164285231876, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p22_sub_587 : DagTree := DagTree.split p22_ent_585 384245194986 p22_ent_586

private noncomputable def p22_sub_588 : DagTree := DagTree.split p22_ent_584 384245194842 p22_sub_587

private noncomputable def p22_sub_589 : DagTree := DagTree.split p22_sub_583 384245194822 p22_sub_588

private noncomputable def p22_sub_590 : DagTree := DagTree.split p22_sub_580 384245174362 p22_sub_589

noncomputable def p22_chunk_591 : DagTree := p22_sub_590

noncomputable def p22_node_592 : DagTree := DagTree.split p22_chunk_573 375043608743 p22_chunk_591

noncomputable def p22_node_593 : DagTree := DagTree.split p22_node_555 369775886138 p22_node_592

noncomputable def p22_node_594 : DagTree := DagTree.split p22_node_518 369078717699 p22_node_593

noncomputable def p22_node_595 : DagTree := DagTree.split p22_node_445 357997793768 p22_node_594

noncomputable def p22_node_596 : DagTree := DagTree.split p22_node_296 348482989510 p22_node_595

private noncomputable def p22_ent_597 : DagTree :=
  DagTree.entry 76371252632 163328827975 309510342688 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 163328893511, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375446936, opp0 := 163328893511, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163333022279, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163333022279, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163597263431, next0 := 309778843680, footprint := 72, threats := ⟨206159216640, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 163597263431, next0 := 309778843680, footprint := 55, threats := ⟨3271569603, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 438206734919, next0 := 584388315168, footprint := 24, threats := ⟨51118080, 2097152, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 76371318168, opp0 := 438206734919, next0 := 584388315168, footprint := 103, threats := ⟨209379668163, 6158303, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_598 : DagTree :=
  DagTree.entry 76375445896 163328827463 309514535440 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375511432, opp0 := 163328827479, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375511432, opp0 := 163328827479, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163328892999, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163328892999, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163597262919, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 163597262919, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 438206734407, next0 := 584392442400, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 76375445912, opp0 := 438206734407, next0 := 584392442400, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_599 : DagTree := DagTree.split p22_ent_597 385881595320 p22_ent_598

private noncomputable def p22_ent_600 : DagTree :=
  DagTree.entry 76677402632 163295305735 309782970448 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76677468168, opp0 := 163295305751, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 76677468168, opp0 := 163295305751, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 76677402648, opp0 := 163295371271, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 76677402648, opp0 := 163295371271, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_601 : DagTree :=
  DagTree.entry 80699814402 159004524993 309514601476 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699815426, opp0 := 159004524997, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 80699815426, opp0 := 159004524997, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 159004526017, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 159004526017, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 159272960449, next0 := 309783036936, footprint := 66, threats := ⟨206158430400, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 159272960449, next0 := 309783036936, footprint := 61, threats := ⟨3272355843, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 433882431937, next0 := 584392508424, footprint := 18, threats := ⟨50331840, 520, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 80699814406, opp0 := 433882431937, next0 := 584392508424, footprint := 109, threats := ⟨209380454403, 8254935, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_602 : DagTree := DagTree.split p22_ent_600 386460373080 p22_ent_601

private noncomputable def p22_sub_603 : DagTree := DagTree.split p22_sub_599 385889981336 p22_sub_602

private noncomputable def p22_ent_604 : DagTree :=
  DagTree.entry 80670404738 159302303809 309782970628 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_605 : DagTree :=
  DagTree.entry 87081361433 152622911494 309514535008 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081426969, opp0 := 152622911558, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87081426969, opp0 := 152622911558, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 152622977030, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 152622977030, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 152891346950, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 152891346950, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 427500818438, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87081361497, opp0 := 427500818438, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_606 : DagTree := DagTree.split p22_ent_604 390453375366 p22_ent_605

private noncomputable def p22_ent_607 : DagTree :=
  DagTree.entry 87142256647 152557887560 309510406288 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87146450951, opp0 := 152557887576, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87146450951, opp0 := 152557887576, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 152562081864, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 2662528, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 152562081864, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 5592927, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 152826323016, next0 := 309778841760, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 152826323016, next0 := 309778841760, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 427435794504, next0 := 584388313248, footprint := 24, threats := ⟨51118080, 3711104, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 87142256663, opp0 := 427435794504, next0 := 584388313248, footprint := 103, threats := ⟨209379668163, 4544351, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_608 : DagTree :=
  DagTree.entry 87142175430 152562049281 309514486792 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142191814, opp0 := 152562050305, next0 := 309514504200, footprint := 80, threats := ⟨206208761856, 2662400, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87142191814, opp0 := 152562050305, next0 := 309514504200, footprint := 47, threats := ⟨3222024387, 5593055, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142176454, opp0 := 152830484737, next0 := 309782923272, footprint := 68, threats := ⟨206158442496, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 87142176454, opp0 := 152830484737, next0 := 309782923272, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142176454, opp0 := 427439956225, next0 := 584392394760, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87142176454, opp0 := 427439956225, next0 := 584392394760, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_609 : DagTree := DagTree.split p22_ent_607 396652662935 p22_ent_608

private noncomputable def p22_sub_610 : DagTree := DagTree.split p22_sub_606 396595896441 p22_sub_609

private noncomputable def p22_sub_611 : DagTree := DagTree.split p22_sub_603 390214415878 p22_sub_610

noncomputable def p22_chunk_612 : DagTree := p22_sub_611

private noncomputable def p22_ent_613 : DagTree :=
  DagTree.entry 87142175446 152562049289 309514486816 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142191830, opp0 := 152562050313, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 2662400, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 87142191830, opp0 := 152562050313, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 5593055, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142176470, opp0 := 152830484745, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 87142176470, opp0 := 152830484745, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142176470, opp0 := 427439956233, next0 := 584392394784, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87142176470, opp0 := 427439956233, next0 := 584392394784, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_614 : DagTree :=
  DagTree.entry 87146451144 152557887495 309514600720 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87146451160, opp0 := 152826322951, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 87146451160, opp0 := 152826322951, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_615 : DagTree := DagTree.split p22_ent_613 396656662262 p22_ent_614

private noncomputable def p22_ent_616 : DagTree :=
  DagTree.entry 87079261570 152893391425 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 636835075458, opp0 := 427771298369, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 636835075458, opp0 := 427771298369, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_617 : DagTree :=
  DagTree.entry 87079261578 152893391429 309782915088 []

private noncomputable def p22_sub_618 : DagTree := DagTree.split p22_ent_616 396862176646 p22_ent_617

private noncomputable def p22_sub_619 : DagTree := DagTree.split p22_sub_615 396661051864 p22_sub_618

private noncomputable def p22_ent_620 : DagTree :=
  DagTree.entry 87343502216 152622859335 309776623632 []

private noncomputable def p22_ent_621 : DagTree :=
  DagTree.entry 87347692930 152624960065 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 637103506818, opp0 := 427502867009, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 637103506818, opp0 := 427502867009, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_622 : DagTree := DagTree.split p22_ent_620 397120125848 p22_ent_621

private noncomputable def p22_ent_623 : DagTree :=
  DagTree.entry 87347692938 152624960069 309782915088 []

private noncomputable def p22_ent_624 : DagTree :=
  DagTree.entry 87347696520 152624956487 309782915088 []

private noncomputable def p22_ent_625 : DagTree :=
  DagTree.entry 87347697032 152624955975 309782915088 []

private noncomputable def p22_sub_626 : DagTree := DagTree.split p22_ent_624 397130611608 p22_ent_625

private noncomputable def p22_sub_627 : DagTree := DagTree.split p22_ent_623 397130608026 p22_sub_626

private noncomputable def p22_sub_628 : DagTree := DagTree.split p22_sub_622 397130608006 p22_sub_627

private noncomputable def p22_sub_629 : DagTree := DagTree.split p22_sub_619 396862176666 p22_sub_628

noncomputable def p22_chunk_630 : DagTree := p22_sub_629

noncomputable def p22_node_631 : DagTree := DagTree.split p22_chunk_612 396656662222 p22_chunk_630

private noncomputable def p22_ent_632 : DagTree :=
  DagTree.entry 87414804680 152557854727 309782921488 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87414821064, opp0 := 152557854743, next0 := 309782937888, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 87414821064, opp0 := 152557854743, next0 := 309782937888, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87414821064, opp0 := 152557854983, next0 := 309782938128, footprint := 65, threats := ⟨206158430211, 8, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 87414821064, opp0 := 152557854983, next0 := 309782938128, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87414804696, opp0 := 427435761671, next0 := 584660828448, footprint := 6, threats := ⟨12480, 2, 4097, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 87414804696, opp0 := 427435761671, next0 := 584660828448, footprint := 121, threats := ⟨209430773763, 8255453, 794818, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_633 : DagTree :=
  DagTree.entry 89193189763 150779463232 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 638949003651, opp0 := 425657370176, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 638949003651, opp0 := 425657370176, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_634 : DagTree := DagTree.split p22_ent_632 397197726168 p22_ent_633

private noncomputable def p22_ent_635 : DagTree :=
  DagTree.entry 89193189771 150779463236 309782915088 []

private noncomputable def p22_ent_636 : DagTree :=
  DagTree.entry 89461625218 150511027777 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 639217439106, opp0 := 425388934721, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 639217439106, opp0 := 425388934721, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_637 : DagTree := DagTree.split p22_ent_635 398976104859 p22_ent_636

private noncomputable def p22_sub_638 : DagTree := DagTree.split p22_sub_634 398976104839 p22_sub_637

private noncomputable def p22_ent_639 : DagTree :=
  DagTree.entry 89461625226 150511027781 309782915088 []

private noncomputable def p22_ent_640 : DagTree :=
  DagTree.entry 90316742658 149655916545 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_641 : DagTree := DagTree.split p22_ent_639 399244540314 p22_ent_640

private noncomputable def p22_ent_642 : DagTree :=
  DagTree.entry 90316742666 149655916549 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_643 : DagTree :=
  DagTree.entry 90316742730 149655916565 309782921376 []

private noncomputable def p22_ent_644 : DagTree :=
  DagTree.entry 90580983810 149391675393 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_645 : DagTree := DagTree.split p22_ent_643 400099664106 p22_ent_644

private noncomputable def p22_sub_646 : DagTree := DagTree.split p22_ent_642 400099663962 p22_sub_645

private noncomputable def p22_sub_647 : DagTree := DagTree.split p22_sub_641 400099663942 p22_sub_646

private noncomputable def p22_sub_648 : DagTree := DagTree.split p22_sub_638 399244540294 p22_sub_647

noncomputable def p22_chunk_649 : DagTree := p22_sub_648

private noncomputable def p22_ent_650 : DagTree :=
  DagTree.entry 90580983818 149391675397 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_651 : DagTree :=
  DagTree.entry 90580983882 149391675413 309782921376 []

private noncomputable def p22_sub_652 : DagTree := DagTree.split p22_ent_650 400363905114 p22_ent_651

private noncomputable def p22_ent_653 : DagTree :=
  DagTree.entry 90585178120 149387481095 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_654 : DagTree :=
  DagTree.entry 90585178184 149387481111 309782921376 []

private noncomputable def p22_sub_655 : DagTree := DagTree.split p22_ent_653 400368099416 p22_ent_654

private noncomputable def p22_sub_656 : DagTree := DagTree.split p22_sub_652 400363905258 p22_sub_655

private noncomputable def p22_ent_657 : DagTree :=
  DagTree.entry 91437142216 148262887431 309510291728 [(0, .toTable 3), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 3)]

private noncomputable def p22_ent_658 : DagTree :=
  DagTree.entry 91437142472 148267081735 309514486288 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p22_sub_659 : DagTree := DagTree.split p22_ent_657 400947433944 p22_ent_658

private noncomputable def p22_ent_660 : DagTree :=
  DagTree.entry 91441336520 148262887447 309514486048 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 91441352904, opp0 := 148531322903, next0 := 309782937888, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 91441352904, opp0 := 148531322903, next0 := 309782937888, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_661 : DagTree :=
  DagTree.entry 91373699074 148598947841 309782908996 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p22_ent_662 : DagTree :=
  DagTree.entry 91373699082 148598947845 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p22_sub_663 : DagTree := DagTree.split p22_ent_661 401156608070 p22_ent_662

private noncomputable def p22_sub_664 : DagTree := DagTree.split p22_ent_660 400955822568 p22_sub_663

private noncomputable def p22_sub_665 : DagTree := DagTree.split p22_sub_659 400951628760 p22_sub_664

private noncomputable def p22_sub_666 : DagTree := DagTree.split p22_sub_656 400368099560 p22_sub_665

noncomputable def p22_chunk_667 : DagTree := p22_sub_666

noncomputable def p22_node_668 : DagTree := DagTree.split p22_chunk_649 400363905094 p22_chunk_667

noncomputable def p22_node_669 : DagTree := DagTree.split p22_node_631 397130612120 p22_node_668

private noncomputable def p22_ent_670 : DagTree :=
  DagTree.entry 91373699146 148598947861 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p22_ent_671 : DagTree :=
  DagTree.entry 91373707266 148598951937 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_672 : DagTree := DagTree.split p22_ent_670 401156608234 p22_ent_671

private noncomputable def p22_ent_673 : DagTree :=
  DagTree.entry 91373707274 148598951941 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_674 : DagTree :=
  DagTree.entry 91373707338 148598951957 309782921376 []

private noncomputable def p22_sub_675 : DagTree := DagTree.split p22_ent_673 401156628570 p22_ent_674

private noncomputable def p22_sub_676 : DagTree := DagTree.split p22_sub_672 401156628550 p22_sub_675

private noncomputable def p22_ent_677 : DagTree :=
  DagTree.entry 91441336520 148531322887 309782921488 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 91441352904, opp0 := 148531322903, next0 := 309782937888, footprint := 66, threats := ⟨206158430400, 2, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 91441352904, opp0 := 148531322903, next0 := 309782937888, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_678 : DagTree :=
  DagTree.entry 91637948418 148334710785 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_679 : DagTree := DagTree.split p22_ent_677 401224258008 p22_ent_678

private noncomputable def p22_ent_680 : DagTree :=
  DagTree.entry 91637948426 148334710789 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_ent_681 : DagTree :=
  DagTree.entry 91637948490 148334710805 309782921376 []

private noncomputable def p22_ent_682 : DagTree :=
  DagTree.entry 91642134536 148330512391 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p22_sub_683 : DagTree := DagTree.split p22_ent_681 401420869866 p22_ent_682

private noncomputable def p22_sub_684 : DagTree := DagTree.split p22_ent_680 401420869722 p22_sub_683

private noncomputable def p22_sub_685 : DagTree := DagTree.split p22_sub_679 401420869702 p22_sub_684

private noncomputable def p22_sub_686 : DagTree := DagTree.split p22_sub_676 401156628714 p22_sub_685

noncomputable def p22_chunk_687 : DagTree := p22_sub_686

private noncomputable def p22_ent_688 : DagTree :=
  DagTree.entry 91642134600 148330512407 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p22_ent_689 : DagTree :=
  DagTree.entry 91642142728 148330516487 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p22_sub_690 : DagTree := DagTree.split p22_ent_688 401425043688 p22_ent_689

private noncomputable def p22_ent_691 : DagTree :=
  DagTree.entry 91642142792 148330516503 309782921376 []

private noncomputable def p22_ent_692 : DagTree :=
  DagTree.entry 91705577672 148267081735 309782921488 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p22_sub_693 : DagTree := DagTree.split p22_ent_691 401425064168 p22_ent_692

private noncomputable def p22_sub_694 : DagTree := DagTree.split p22_sub_690 401425064024 p22_sub_693

private noncomputable def p22_ent_695 : DagTree :=
  DagTree.entry 91705577928 148267081751 309782921760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 91705594312, opp0 := 148267082263, next0 := 309782938656, footprint := 66, threats := ⟨206158430400, 2, 524290, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 91705594312, opp0 := 148267082263, next0 := 309782938656, footprint := 61, threats := ⟨3272355843, 8255453, 274625, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_696 : DagTree :=
  DagTree.entry 94524671517 144978219458 309313153056 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 94658889245, opp0 := 145045328322, next0 := 309514479648, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 94658889245, opp0 := 145045328322, next0 := 309514479648, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p22_sub_697 : DagTree := DagTree.split p22_ent_695 401488499688 p22_ent_696

private noncomputable def p22_ent_698 : DagTree :=
  DagTree.entry 137439797334 68726886537 275976945952 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137439797590, opp0 := 68743663753, next0 := 275993723424, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137439797590, opp0 := 68743663753, next0 := 275993723424, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137456574550, opp0 := 69800628361, next0 := 277067464992, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 137456574550, opp0 := 69800628361, next0 := 277067464992, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137456574550, opp0 := 343604793481, next0 := 550871630112, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137456574550, opp0 := 343604793481, next0 := 550871630112, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_699 : DagTree :=
  DagTree.entry 137443958870 68722725001 275976945952 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p22_ent_700 : DagTree :=
  DagTree.entry 137443959107 68722726528 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p22_sub_701 : DagTree := DagTree.split p22_ent_699 413420904822 p22_ent_700

private noncomputable def p22_sub_702 : DagTree := DagTree.split p22_ent_698 413416743286 p22_sub_701

private noncomputable def p22_sub_703 : DagTree := DagTree.split p22_sub_697 403837824573 p22_sub_702

private noncomputable def p22_sub_704 : DagTree := DagTree.split p22_sub_694 401488499160 p22_sub_703

noncomputable def p22_chunk_705 : DagTree := p22_sub_704

noncomputable def p22_node_706 : DagTree := DagTree.split p22_chunk_687 401425043544 p22_chunk_705

private noncomputable def p22_ent_707 : DagTree :=
  DagTree.entry 137444024642 68722660993 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p22_ent_708 : DagTree :=
  DagTree.entry 137445064786 68721619085 275976945952 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 4)]

private noncomputable def p22_sub_709 : DagTree := DagTree.split p22_ent_707 413420972358 p22_ent_708

private noncomputable def p22_ent_710 : DagTree :=
  DagTree.entry 137473320259 68743697024 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p22_ent_711 : DagTree :=
  DagTree.entry 137473324354 68743692929 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p22_sub_712 : DagTree := DagTree.split p22_ent_710 413500599623 p22_ent_711

private noncomputable def p22_sub_713 : DagTree := DagTree.split p22_sub_709 413422010738 p22_sub_712

private noncomputable def p22_ent_714 : DagTree :=
  DagTree.entry 137473384771 68743632512 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p22_ent_715 : DagTree :=
  DagTree.entry 137477513539 68739503744 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p22_sub_716 : DagTree := DagTree.split p22_ent_714 413500664135 p22_ent_715

private noncomputable def p22_ent_717 : DagTree :=
  DagTree.entry 137477579074 68739438209 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p22_ent_718 : DagTree :=
  DagTree.entry 137495330882 68788727821 276094320784 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_ent_719 : DagTree :=
  DagTree.entry 137475924059 68942352388 276228538528 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p22_sub_720 : DagTree := DagTree.split p22_ent_718 413589651666 p22_ent_719

private noncomputable def p22_sub_721 : DagTree := DagTree.split p22_ent_717 413504858438 p22_sub_720

private noncomputable def p22_sub_722 : DagTree := DagTree.split p22_sub_716 413504792903 p22_sub_721

private noncomputable def p22_sub_723 : DagTree := DagTree.split p22_sub_713 413500603718 p22_sub_722

noncomputable def p22_chunk_724 : DagTree := p22_sub_723

private noncomputable def p22_ent_725 : DagTree :=
  DagTree.entry 137475924061 68942352386 276228538528 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p22_ent_726 : DagTree :=
  DagTree.entry 137475990171 68942352708 276228604960 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p22_sub_727 : DagTree := DagTree.split p22_ent_725 413704462589 p22_ent_726

private noncomputable def p22_ent_728 : DagTree :=
  DagTree.entry 137614336654 68803941713 276228540448 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772110, opp0 := 68804007249, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772110, opp0 := 68804007249, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69072377169, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69072377169, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69877683537, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69877683537, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 343681848657, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 343681848657, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_729 : DagTree :=
  DagTree.entry 137614336662 68803941705 276228540448 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 68804007241, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 68804007241, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69072377161, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69072377161, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69877683529, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69877683529, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 343681848649, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 343681848649, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_730 : DagTree := DagTree.split p22_ent_728 413842877102 p22_ent_729

private noncomputable def p22_sub_731 : DagTree := DagTree.split p22_sub_727 413704595131 p22_sub_730

private noncomputable def p22_ent_732 : DagTree :=
  DagTree.entry 137614336666 68803941701 276228540448 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772122, opp0 := 68804007237, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772122, opp0 := 68804007237, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69072377157, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69072377157, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69877683525, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69877683525, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 343681848645, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 343681848645, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_733 : DagTree :=
  DagTree.entry 137614336654 68804006225 276228604960 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772110, opp0 := 68804007249, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772110, opp0 := 68804007249, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69072441681, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69072441681, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69877748049, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69877748049, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 343681913169, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 343681913169, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_734 : DagTree := DagTree.split p22_ent_732 413842877114 p22_ent_733

private noncomputable def p22_ent_735 : DagTree :=
  DagTree.entry 137614336662 68804006217 276228604960 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 68804007241, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 68804007241, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 69072441673, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 69072441673, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 69877748041, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 69877748041, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 343681913161, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614337686, opp0 := 343681913161, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_736 : DagTree :=
  DagTree.entry 137614336666 68804006213 276228604960 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772122, opp0 := 68804007237, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137882772122, opp0 := 68804007237, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69072441669, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69072441669, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69877748037, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69877748037, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 343681913157, next0 := 551106512928, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 343681913157, next0 := 551106512928, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_737 : DagTree :=
  DagTree.entry 137475989595 69210787844 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344088694788, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344088694788, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_738 : DagTree := DagTree.split p22_ent_736 413842941626 p22_ent_737

private noncomputable def p22_sub_739 : DagTree := DagTree.split p22_ent_735 413842941622 p22_sub_738

private noncomputable def p22_sub_740 : DagTree := DagTree.split p22_sub_734 413842941614 p22_sub_739

private noncomputable def p22_sub_741 : DagTree := DagTree.split p22_sub_731 413842877110 p22_sub_740

noncomputable def p22_chunk_742 : DagTree := p22_sub_741

noncomputable def p22_node_743 : DagTree := DagTree.split p22_chunk_724 413704462587 p22_chunk_742

noncomputable def p22_node_744 : DagTree := DagTree.split p22_node_706 413420906823 p22_node_743

noncomputable def p22_node_745 : DagTree := DagTree.split p22_node_669 401156608090 p22_node_744

private noncomputable def p22_ent_746 : DagTree :=
  DagTree.entry 137475989597 69210787842 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344088694786, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344088694786, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_747 : DagTree :=
  DagTree.entry 137475991195 69210788164 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344088695108, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344088695108, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_748 : DagTree := DagTree.split p22_ent_746 413973029117 p22_ent_747

private noncomputable def p22_ent_749 : DagTree :=
  DagTree.entry 137610207899 69076571460 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687366021787, opp0 := 343954478404, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687366021787, opp0 := 343954478404, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_750 : DagTree :=
  DagTree.entry 137614336654 69072376145 276496974880 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69072377169, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69072377169, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69072441681, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 69072441681, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 70146117969, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 70146117969, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 343950283089, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 137614337678, opp0 := 343950283089, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_751 : DagTree := DagTree.split p22_ent_749 414107249339 p22_ent_750

private noncomputable def p22_sub_752 : DagTree := DagTree.split p22_sub_748 413973032635 p22_sub_751

private noncomputable def p22_ent_753 : DagTree :=
  DagTree.entry 137614352526 69072360273 276496974880 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614418062, opp0 := 69072361297, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614418062, opp0 := 69072361297, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 69072425809, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 69072425809, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 70146102097, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 70146102097, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 343950267217, next0 := 551374882848, footprint := 36, threats := ⟨3221237760, 0, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 137614353550, opp0 := 343950267217, next0 := 551374882848, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_754 : DagTree :=
  DagTree.entry 137674625158 69007843401 276492730640 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 5), (6, .toTable 0)]

private noncomputable def p22_sub_755 : DagTree := DagTree.split p22_ent_753 414111327406 p22_ent_754

private noncomputable def p22_ent_756 : DagTree :=
  DagTree.entry 137674625174 69007843657 276492730912 [(1, .toTable 1), (2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412552532118, opp0 := 69012037961, next0 := 551374832160, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412552532118, opp0 := 69012037961, next0 := 551374832160, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885750601, next0 := 551374832160, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885750601, next0 := 551374832160, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_757 : DagTree :=
  DagTree.entry 137674625414 69007843417 276492730912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412552532358, opp0 := 69012037721, next0 := 551374832160, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412552532358, opp0 := 69012037721, next0 := 551374832160, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p22_sub_758 : DagTree := DagTree.split p22_ent_756 414167356086 p22_ent_757

private noncomputable def p22_sub_759 : DagTree := DagTree.split p22_sub_755 414167355798 p22_sub_758

private noncomputable def p22_sub_760 : DagTree := DagTree.split p22_sub_752 414111311534 p22_sub_759

noncomputable def p22_chunk_761 : DagTree := p22_sub_760

private noncomputable def p22_ent_762 : DagTree :=
  DagTree.entry 137674626198 69007844169 276492732448 [(2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412552533142, opp0 := 69012038473, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412552533142, opp0 := 69012038473, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678820502, opp0 := 343885751113, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137678820502, opp0 := 343885751113, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_763 : DagTree :=
  DagTree.entry 137674625174 69007859785 276492747040 [(1, .toTable 1), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412552532118, opp0 := 69012054089, next0 := 551374848288, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412552532118, opp0 := 69012054089, next0 := 551374848288, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885766729, next0 := 551374848288, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137678819478, opp0 := 343885766729, next0 := 551374848288, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_764 : DagTree := DagTree.split p22_ent_762 414167358646 p22_ent_763

private noncomputable def p22_ent_765 : DagTree :=
  DagTree.entry 137674625686 69007860041 276492747808 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678819990, opp0 := 69007861065, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137678819990, opp0 := 69007861065, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674626710, opp0 := 69012054345, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137674626710, opp0 := 69012054345, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674626710, opp0 := 343885766985, next0 := 551370655776, footprint := 40, threats := ⟨3222011904, 262144, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 137674626710, opp0 := 343885766985, next0 := 551370655776, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_766 : DagTree :=
  DagTree.entry 137674625926 69007859801 276492747808 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678820230, opp0 := 69007860825, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137678820230, opp0 := 69007860825, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_767 : DagTree := DagTree.split p22_ent_765 414167373494 p22_ent_766

private noncomputable def p22_sub_768 : DagTree := DagTree.split p22_sub_764 414167372214 p22_sub_767

private noncomputable def p22_ent_769 : DagTree :=
  DagTree.entry 137674658966 69007860553 276492781600 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678853270, opp0 := 69007926089, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137678853270, opp0 := 69007926089, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674724502, opp0 := 69012054857, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137674724502, opp0 := 69012054857, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674724502, opp0 := 343885767497, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 262144, 0, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 137674724502, opp0 := 343885767497, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_770 : DagTree :=
  DagTree.entry 137674690710 69007892553 276492845344 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412552597654, opp0 := 69012086857, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412552597654, opp0 := 69012086857, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678885014, opp0 := 343885799497, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137678885014, opp0 := 343885799497, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_771 : DagTree := DagTree.split p22_ent_769 414167440566 p22_ent_770

private noncomputable def p22_ent_772 : DagTree :=
  DagTree.entry 137674691222 69007892809 276492846112 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137678885526, opp0 := 69007893833, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137678885526, opp0 := 69007893833, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674692246, opp0 := 69012087113, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137674692246, opp0 := 69012087113, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137674692246, opp0 := 343885799753, next0 := 551370754080, footprint := 40, threats := ⟨3222011904, 262144, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 137674692246, opp0 := 343885799753, next0 := 551370754080, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_773 : DagTree :=
  DagTree.entry 137677254666 69005263045 276492779792 [(1, .toTable 1)]

private noncomputable def p22_ent_774 : DagTree :=
  DagTree.entry 137677255170 69005263297 276492780548 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_sub_775 : DagTree := DagTree.split p22_ent_773 414170034458 p22_ent_774

private noncomputable def p22_sub_776 : DagTree := DagTree.split p22_ent_772 414167537334 p22_sub_775

private noncomputable def p22_sub_777 : DagTree := DagTree.split p22_sub_771 414167536054 p22_sub_776

private noncomputable def p22_sub_778 : DagTree := DagTree.split p22_sub_768 414167373734 p22_sub_777

noncomputable def p22_chunk_779 : DagTree := p22_sub_778

noncomputable def p22_node_780 : DagTree := DagTree.split p22_chunk_761 414167356326 p22_chunk_779

private noncomputable def p22_ent_781 : DagTree :=
  DagTree.entry 137677255178 69005263301 276492780560 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_782 : DagTree :=
  DagTree.entry 137677254662 69005328577 276492845320 [(0, .toTable 3), (1, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_sub_783 : DagTree := DagTree.split p22_ent_781 414170035738 p22_ent_782

private noncomputable def p22_ent_784 : DagTree :=
  DagTree.entry 137677255174 69005328833 276492846088 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137681449478, opp0 := 69005329857, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137681449478, opp0 := 69005329857, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 69009523137, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 69009523137, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 70079070657, next0 := 277566588936, footprint := 72, threats := ⟨206159216640, 262144, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 70079070657, next0 := 277566588936, footprint := 55, threats := ⟨3271569603, 7993311, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 343883235777, next0 := 551370754056, footprint := 40, threats := ⟨3222011904, 327680, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 137677256198, opp0 := 343883235777, next0 := 551370754056, footprint := 87, threats := ⟨206208774339, 7927775, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_785 : DagTree :=
  DagTree.entry 137677247108 69009416515 276496925704 [(0, .toTable 1), (1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_sub_786 : DagTree := DagTree.split p22_ent_784 414170101262 p22_ent_785

private noncomputable def p22_sub_787 : DagTree := DagTree.split p22_sub_783 414170099982 p22_sub_786

private noncomputable def p22_ent_788 : DagTree :=
  DagTree.entry 137677248132 69009416523 276496926736 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p22_ent_789 : DagTree :=
  DagTree.entry 137677254670 69009522881 276497039632 []

private noncomputable def p22_sub_790 : DagTree := DagTree.split p22_ent_788 414174174868 p22_ent_789

private noncomputable def p22_ent_791 : DagTree :=
  DagTree.entry 137677320194 69009457345 276497039620 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412555227138, opp0 := 69009457349, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412555227138, opp0 := 69009457349, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137677320198, opp0 := 343887364289, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137677320198, opp0 := 343887364289, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_792 : DagTree :=
  DagTree.entry 137681448966 69005328585 276497039632 [(0, .toTable 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p22_ent_793 : DagTree :=
  DagTree.entry 137744359515 68942417924 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500173403, opp0 := 343820324868, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500173403, opp0 := 343820324868, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_794 : DagTree := DagTree.split p22_ent_792 414178488598 p22_ent_793

private noncomputable def p22_sub_795 : DagTree := DagTree.split p22_ent_791 414174359814 p22_sub_794

private noncomputable def p22_sub_796 : DagTree := DagTree.split p22_sub_790 414174294302 p22_sub_795

private noncomputable def p22_sub_797 : DagTree := DagTree.split p22_sub_787 414174172812 p22_sub_796

noncomputable def p22_chunk_798 : DagTree := p22_sub_797

private noncomputable def p22_ent_799 : DagTree :=
  DagTree.entry 137744359517 68942417922 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500173405, opp0 := 343820324866, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500173405, opp0 := 343820324866, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_800 : DagTree :=
  DagTree.entry 137744425627 68942353732 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687500239515, opp0 := 343820260676, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687500239515, opp0 := 343820260676, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_801 : DagTree := DagTree.split p22_ent_799 414241399037 p22_ent_800

private noncomputable def p22_ent_802 : DagTree :=
  DagTree.entry 137825625863 68861153496 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687581439751, opp0 := 343739060440, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687581439751, opp0 := 343739060440, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_803 : DagTree :=
  DagTree.entry 137825690375 68861088984 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687581504263, opp0 := 343738995928, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 687581504263, opp0 := 343738995928, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_804 : DagTree := DagTree.split p22_ent_802 414322667303 p22_ent_803

private noncomputable def p22_sub_805 : DagTree := DagTree.split p22_sub_801 414241467067 p22_sub_804

private noncomputable def p22_ent_806 : DagTree :=
  DagTree.entry 137439785116 69796380995 277046428192 [(1, .toTable 5), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137443979420, opp0 := 69796446531, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 137443979420, opp0 := 69796446531, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137439850652, opp0 := 69800575299, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 137439850652, opp0 := 69800575299, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p22_ent_807 : DagTree :=
  DagTree.entry 137440810126 69795357521 277046429728 [(2, .toTable 3), (3, .toTable 5), (4, .toTable 5), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p22_sub_808 : DagTree := DagTree.split p22_ent_806 414486213308 p22_ent_807

private noncomputable def p22_ent_809 : DagTree :=
  DagTree.entry 137445004430 69795423057 277050689568 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 71942906705, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 71942906705, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p22_ent_810 : DagTree :=
  DagTree.entry 137445004442 69795423045 277050689568 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141739971738, opp0 := 71942906693, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 141739971738, opp0 := 71942906693, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p22_ent_811 : DagTree :=
  DagTree.entry 137475928148 69810569227 277096759456 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 4), (5, .toTable 3), (6, .toTable 2)]

private noncomputable def p22_sub_812 : DagTree := DagTree.split p22_ent_810 414495694010 p22_ent_811

private noncomputable def p22_sub_813 : DagTree := DagTree.split p22_ent_809 414495693998 p22_sub_812

private noncomputable def p22_sub_814 : DagTree := DagTree.split p22_sub_808 414487239854 p22_sub_813

private noncomputable def p22_sub_815 : DagTree := DagTree.split p22_sub_805 414322731815 p22_sub_814

noncomputable def p22_chunk_816 : DagTree := p22_sub_815

noncomputable def p22_node_817 : DagTree := DagTree.split p22_chunk_798 414241399035 p22_chunk_816

noncomputable def p22_node_818 : DagTree := DagTree.split p22_node_780 414170035718 p22_node_817

private noncomputable def p22_ent_819 : DagTree :=
  DagTree.entry 137475928130 69810569345 277096759556 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 3), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p22_ent_820 : DagTree :=
  DagTree.entry 137475928138 69810569349 277096759568 [(1, .toTable 1)]

private noncomputable def p22_sub_821 : DagTree := DagTree.split p22_ent_819 414572687686 p22_ent_820

private noncomputable def p22_ent_822 : DagTree :=
  DagTree.entry 137475928642 69810569601 277096760324 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p22_ent_823 : DagTree :=
  DagTree.entry 137475928650 69810569605 277096760336 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p22_sub_824 : DagTree := DagTree.split p22_ent_822 414572688966 p22_ent_823

private noncomputable def p22_sub_825 : DagTree := DagTree.split p22_sub_821 414572687706 p22_sub_824

private noncomputable def p22_ent_826 : DagTree :=
  DagTree.entry 137475928134 69814763649 277100953864 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412353835078, opp0 := 69814829185, next0 := 551978926344, footprint := 18, threats := ⟨50331840, 1024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 412353835078, opp0 := 69814829185, next0 := 551978926344, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475993670, opp0 := 344692670593, next0 := 551978926344, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137475993670, opp0 := 344692670593, next0 := 551978926344, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_827 : DagTree :=
  DagTree.entry 137475928150 69814763657 277100953888 [(1, .toTable 1), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412353835094, opp0 := 69814829193, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 1024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 412353835094, opp0 := 69814829193, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475993686, opp0 := 344692670601, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137475993686, opp0 := 344692670601, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_828 : DagTree := DagTree.split p22_ent_826 414576881998 p22_ent_827

private noncomputable def p22_ent_829 : DagTree :=
  DagTree.entry 137475928646 69814763905 277100954632 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475994182, opp0 := 69814764929, next0 := 277101021192, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137475994182, opp0 := 69814764929, next0 := 277101021192, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475929670, opp0 := 69814829441, next0 := 277101021192, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137475929670, opp0 := 69814829441, next0 := 277101021192, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475929670, opp0 := 344692670849, next0 := 551978862600, footprint := 20, threats := ⟨50343936, 8320, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 137475929670, opp0 := 344692670849, next0 := 551978862600, footprint := 107, threats := ⟨209380442307, 8247135, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_830 : DagTree :=
  DagTree.entry 137475928662 69814763913 277100954656 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475994198, opp0 := 69814764937, next0 := 277101021216, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137475994198, opp0 := 69814764937, next0 := 277101021216, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475929686, opp0 := 69814829449, next0 := 277101021216, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137475929686, opp0 := 69814829449, next0 := 277101021216, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137475929686, opp0 := 344692670857, next0 := 551978862624, footprint := 20, threats := ⟨50343936, 8320, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 137475929686, opp0 := 344692670857, next0 := 551978862624, footprint := 107, threats := ⟨209380442307, 8247135, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_831 : DagTree :=
  DagTree.entry 137480122452 69810569355 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412358029396, opp0 := 69810634891, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 412358029396, opp0 := 69810634891, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137480187988, opp0 := 344688476299, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137480187988, opp0 := 344688476299, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_832 : DagTree := DagTree.split p22_ent_830 414576883318 p22_ent_831

private noncomputable def p22_sub_833 : DagTree := DagTree.split p22_ent_829 414576883278 p22_sub_832

private noncomputable def p22_sub_834 : DagTree := DagTree.split p22_sub_828 414576882038 p22_sub_833

private noncomputable def p22_sub_835 : DagTree := DagTree.split p22_sub_825 414572688986 p22_sub_834

noncomputable def p22_chunk_836 : DagTree := p22_sub_835

private noncomputable def p22_ent_837 : DagTree :=
  DagTree.entry 137480122452 69810634763 277101019296 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412358029396, opp0 := 69810634891, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 412358029396, opp0 := 69810634891, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137480122580, opp0 := 344688541707, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137480122580, opp0 := 344688541707, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_838 : DagTree :=
  DagTree.entry 137480122434 69810634881 277101019396 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412358029378, opp0 := 69810634885, next0 := 551978926344, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 412358029378, opp0 := 69810634885, next0 := 551978926344, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137480122438, opp0 := 344688541825, next0 := 551978926344, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 137480122438, opp0 := 344688541825, next0 := 551978926344, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_839 : DagTree := DagTree.split p22_ent_837 414581141748 p22_ent_838

private noncomputable def p22_ent_840 : DagTree :=
  DagTree.entry 137543037012 69814763531 277168062624 [(4, .toTable 2)]

private noncomputable def p22_ent_841 : DagTree :=
  DagTree.entry 137475989595 70016094212 277302345888 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344894001156, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231803483, opp0 := 344894001156, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_842 : DagTree := DagTree.split p22_ent_840 414711099636 p22_ent_841

private noncomputable def p22_sub_843 : DagTree := DagTree.split p22_sub_839 414581141830 p22_sub_842

private noncomputable def p22_ent_844 : DagTree :=
  DagTree.entry 137475989597 70016094210 277302345888 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344894001154, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231803485, opp0 := 344894001154, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_845 : DagTree :=
  DagTree.entry 137475991195 70016094532 277302347808 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344894001476, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 687231805083, opp0 := 344894001476, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_846 : DagTree := DagTree.split p22_ent_844 414778335485 p22_ent_845

private noncomputable def p22_ent_847 : DagTree :=
  DagTree.entry 137492734402 69999285761 277302282244 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p22_ent_848 : DagTree :=
  DagTree.entry 137506894556 69985124611 277302281248 [(1, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p22_ent_849 : DagTree :=
  DagTree.entry 137543102548 69948981259 277302345888 [(5, .toTable 5)]

private noncomputable def p22_sub_850 : DagTree := DagTree.split p22_ent_848 414809175804 p22_ent_849

private noncomputable def p22_sub_851 : DagTree := DagTree.split p22_ent_847 414795016646 p22_sub_850

private noncomputable def p22_sub_852 : DagTree := DagTree.split p22_sub_846 414778339003 p22_sub_851

private noncomputable def p22_sub_853 : DagTree := DagTree.split p22_sub_843 414778335483 p22_sub_852

noncomputable def p22_chunk_854 : DagTree := p22_sub_853

noncomputable def p22_node_855 : DagTree := DagTree.split p22_chunk_836 414581076340 p22_chunk_854

private noncomputable def p22_ent_856 : DagTree :=
  DagTree.entry 137480134734 70280318993 277570715808 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687235948622, opp0 := 345158225937, next0 := 1102204436640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 687235948622, opp0 := 345158225937, next0 := 1102204436640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_857 : DagTree :=
  DagTree.entry 137492799938 70267721217 277570783236 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412370706882, opp0 := 72415204865, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 412370706882, opp0 := 72415204865, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139640283586, opp0 := 345145628161, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 139640283586, opp0 := 345145628161, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_858 : DagTree := DagTree.split p22_ent_856 415050850542 p22_ent_857

private noncomputable def p22_ent_859 : DagTree :=
  DagTree.entry 137506960092 70253560067 277570782240 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139654443740, opp0 := 70253561091, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139654443740, opp0 := 70253561091, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137506961116, opp0 := 72401043715, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137506961116, opp0 := 72401043715, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687262773980, opp0 := 345131467011, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 2097152, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 687262773980, opp0 := 345131467011, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 6158303, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_860 : DagTree :=
  DagTree.entry 137610142362 70146068805 277566473248 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614336666, opp0 := 70146069829, next0 := 277570668576, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614336666, opp0 := 70146069829, next0 := 277570668576, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toTable 3), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614336666, opp0 := 345023975749, next0 := 552448574496, footprint := 6, threats := ⟨12480, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 137614336666, opp0 := 345023975749, next0 := 552448574496, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_861 : DagTree := DagTree.split p22_ent_859 415077742332 p22_ent_860

private noncomputable def p22_sub_862 : DagTree := DagTree.split p22_sub_858 415063583174 p22_sub_861

private noncomputable def p22_ent_863 : DagTree :=
  DagTree.entry 137677262856 70078963719 277566488656 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 5), (3, .toTable 6), (6, .toMirror 6)]

private noncomputable def p22_ent_864 : DagTree :=
  DagTree.entry 137677262984 70078963783 277566488848 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_sub_865 : DagTree := DagTree.split p22_ent_863 415243751512 p22_ent_864

private noncomputable def p22_ent_866 : DagTree :=
  DagTree.entry 137677295624 70078963735 277566521440 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_ent_867 : DagTree :=
  DagTree.entry 137677254670 70079070401 277566587152 []

private noncomputable def p22_ent_868 : DagTree :=
  DagTree.entry 137677247132 70083159363 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p22_sub_869 : DagTree := DagTree.split p22_ent_867 415243841822 p22_ent_868

private noncomputable def p22_sub_870 : DagTree := DagTree.split p22_ent_866 415243817064 p22_sub_869

private noncomputable def p22_sub_871 : DagTree := DagTree.split p22_sub_865 415243751832 p22_sub_870

private noncomputable def p22_sub_872 : DagTree := DagTree.split p22_sub_862 415176615610 p22_sub_871

noncomputable def p22_chunk_873 : DagTree := p22_sub_872

private noncomputable def p22_ent_874 : DagTree :=
  DagTree.entry 137677248132 70083158339 277570668552 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p22_ent_875 : DagTree :=
  DagTree.entry 137677248140 70083158355 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p22_sub_876 : DagTree := DagTree.split p22_ent_874 415247916684 p22_ent_875

private noncomputable def p22_ent_877 : DagTree :=
  DagTree.entry 137677248148 70083158347 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p22_ent_878 : DagTree :=
  DagTree.entry 137761128902 69999269385 277570660368 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687516942790, opp0 := 344877176329, next0 := 1102204381200, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 687516942790, opp0 := 344877176329, next0 := 1102204381200, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_879 : DagTree := DagTree.split p22_ent_877 415247916724 p22_ent_878

private noncomputable def p22_sub_880 : DagTree := DagTree.split p22_sub_876 415247916716 p22_sub_879

private noncomputable def p22_ent_881 : DagTree :=
  DagTree.entry 137761169858 69999351297 277570783236 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412639076802, opp0 := 72146834945, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 16, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 412639076802, opp0 := 72146834945, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139908653506, opp0 := 344877258241, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 16, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 139908653506, opp0 := 344877258241, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_882 : DagTree :=
  DagTree.entry 137775330012 69985125635 277570717728 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139922813660, opp0 := 69985191171, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139922813660, opp0 := 69985191171, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137775395548, opp0 := 72132609283, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137775395548, opp0 := 72132609283, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687531143900, opp0 := 344863032579, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 2129920, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 687531143900, opp0 := 344863032579, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 6125535, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_883 : DagTree := DagTree.split p22_ent_881 415331953094 p22_ent_882

private noncomputable def p22_ent_884 : DagTree :=
  DagTree.entry 137775330012 69985190147 277570782240 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139922813660, opp0 := 69985191171, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139922813660, opp0 := 69985191171, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137775331036, opp0 := 72132673795, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137775331036, opp0 := 72132673795, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 687531143900, opp0 := 344863097091, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 2097152, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 687531143900, opp0 := 344863097091, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 6158303, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_885 : DagTree :=
  DagTree.entry 138514063877 68722168258 277046494216 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258181, opp0 := 68722169282, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258181, opp0 := 68722169282, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064901, opp0 := 68726362562, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514064901, opp0 := 68726362562, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841093, opp0 := 343600075202, next0 := 551941178376, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 138530841093, opp0 := 343600075202, next0 := 551941178376, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_886 : DagTree :=
  DagTree.entry 138514063893 68722168266 277046494240 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258197, opp0 := 68722169290, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258197, opp0 := 68722169290, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064917, opp0 := 68726362570, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514064917, opp0 := 68726362570, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841109, opp0 := 343600075210, next0 := 551941178400, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 138530841109, opp0 := 343600075210, next0 := 551941178400, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_887 : DagTree := DagTree.split p22_ent_885 415560558093 p22_ent_886

private noncomputable def p22_sub_888 : DagTree := DagTree.split p22_ent_884 415346112252 p22_sub_887

private noncomputable def p22_sub_889 : DagTree := DagTree.split p22_sub_883 415346047740 p22_sub_888

private noncomputable def p22_sub_890 : DagTree := DagTree.split p22_sub_880 415331789270 p22_sub_889

noncomputable def p22_chunk_891 : DagTree := p22_sub_890

noncomputable def p22_node_892 : DagTree := DagTree.split p22_chunk_873 415247915708 p22_chunk_891

noncomputable def p22_node_893 : DagTree := DagTree.split p22_node_855 414845448436 p22_node_892

noncomputable def p22_node_894 : DagTree := DagTree.split p22_node_818 414572687604 p22_node_893

noncomputable def p22_node_895 : DagTree := DagTree.split p22_node_745 413973029115 p22_node_894

private noncomputable def p22_ent_896 : DagTree :=
  DagTree.entry 138514063875 68722169280 277046495236 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258179, opp0 := 68722169284, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258179, opp0 := 68722169284, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514063879, opp0 := 68726363584, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2622464, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514063879, opp0 := 68726363584, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5632991, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841091, opp0 := 343600076224, next0 := 551941179396, footprint := 9, threats := ⟨786435, 17, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 138530841091, opp0 := 343600076224, next0 := 551941179396, footprint := 118, threats := ⟨209429999808, 8255438, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_897 : DagTree :=
  DagTree.entry 138514063875 68726362560 277050688516 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064899, opp0 := 68726362564, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514064899, opp0 := 68726362564, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514063879, opp0 := 68726363584, next0 := 277050689544, footprint := 80, threats := ⟨206208761856, 2622464, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514063879, opp0 := 68726363584, next0 := 277050689544, footprint := 47, threats := ⟨3222024387, 5632991, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841091, opp0 := 343604269504, next0 := 551945372676, footprint := 3, threats := ⟨195, 16, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 138530841091, opp0 := 343604269504, next0 := 551945372676, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_898 : DagTree := DagTree.split p22_ent_896 415560559111 p22_ent_897

private noncomputable def p22_ent_899 : DagTree :=
  DagTree.entry 138518225413 68722135490 277050622984 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 68722136514, next0 := 277067401224, footprint := 68, threats := ⟨206158442496, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 68722136514, next0 := 277067401224, footprint := 59, threats := ⟨3272343747, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 68722201026, next0 := 277067465736, footprint := 66, threats := ⟨206158430400, 524808, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 68722201026, next0 := 277067465736, footprint := 61, threats := ⟨3272355843, 7730647, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 343600042434, next0 := 551945307144, footprint := 6, threats := ⟨12480, 8842, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 138535002629, opp0 := 343600042434, next0 := 551945307144, footprint := 121, threats := ⟨209430773763, 8246613, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_900 : DagTree :=
  DagTree.entry 138518225421 68722136514 277050624016 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 68722136530, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 68722136530, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 68722202050, next0 := 277067466768, footprint := 65, threats := ⟨206158430211, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 68722202050, next0 := 277067466768, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518225437, opp0 := 68738913730, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138518225437, opp0 := 68738913730, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 343600043458, next0 := 551945308176, footprint := 5, threats := ⟨12291, 8322, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 138535002637, opp0 := 343600043458, next0 := 551945308176, footprint := 122, threats := ⟨209430773952, 8247133, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_901 : DagTree := DagTree.split p22_ent_899 415568848397 p22_ent_900

private noncomputable def p22_sub_902 : DagTree := DagTree.split p22_sub_898 415564752391 p22_sub_901

private noncomputable def p22_ent_903 : DagTree :=
  DagTree.entry 138518257672 68722167815 277050687568 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518257736, opp0 := 68722167831, next0 := 277050687648, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518257736, opp0 := 68722167831, next0 := 277050687648, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518257688, opp0 := 68722167879, next0 := 277050687648, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518257688, opp0 := 68722167879, next0 := 277050687648, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535034888, opp0 := 343600074759, next0 := 551945371728, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 138535034888, opp0 := 343600074759, next0 := 551945371728, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_904 : DagTree :=
  DagTree.entry 138518290965 68722136522 277050689568 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p22_sub_905 : DagTree := DagTree.split p22_ent_903 415568945240 p22_ent_904

private noncomputable def p22_ent_906 : DagTree :=
  DagTree.entry 138514551950 68738458449 277063272480 [(3, .toTable 5), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142809519246, opp0 := 70885942097, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 142809519246, opp0 := 70885942097, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p22_ent_907 : DagTree :=
  DagTree.entry 138514551950 68742587217 277067401248 [(2, .toTable 5), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 142809519246, opp0 := 70890070865, next0 := 283509852192, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 142809519246, opp0 := 70890070865, next0 := 283509852192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p22_sub_908 : DagTree := DagTree.split p22_ent_906 415577824430 p22_ent_907

private noncomputable def p22_sub_909 : DagTree := DagTree.split p22_sub_905 415568980533 p22_sub_908

private noncomputable def p22_sub_910 : DagTree := DagTree.split p22_sub_902 415568849437 p22_sub_909

noncomputable def p22_chunk_911 : DagTree := p22_sub_910

private noncomputable def p22_ent_912 : DagTree :=
  DagTree.entry 138530808327 68722136520 277063206928 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530873863, opp0 := 68722136536, next0 := 277063272480, footprint := 72, threats := ⟨206159216640, 524288, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138530873863, opp0 := 68722136536, next0 := 277063272480, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68722202056, next0 := 277063272480, footprint := 72, threats := ⟨206159216640, 524288, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68722202056, next0 := 277063272480, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726330824, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726330824, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 343600043464, next0 := 551941113888, footprint := 12, threats := ⟨798720, 8320, 64, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 343600043464, next0 := 551941113888, footprint := 115, threats := ⟨209429987523, 8247135, 798851, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_913 : DagTree :=
  DagTree.entry 138530808327 68726329800 277067400208 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530809351, opp0 := 68726329816, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138530809351, opp0 := 68726329816, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726330824, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726330824, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726395336, next0 := 277067465760, footprint := 66, threats := ⟨206158430400, 524808, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 68726395336, next0 := 277067465760, footprint := 61, threats := ⟨3272355843, 7730647, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 343604236744, next0 := 551945307168, footprint := 6, threats := ⟨12480, 8840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 138530808343, opp0 := 343604236744, next0 := 551945307168, footprint := 121, threats := ⟨209430773763, 8246615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_914 : DagTree := DagTree.split p22_ent_912 415594015255 p22_ent_913

private noncomputable def p22_ent_915 : DagTree :=
  DagTree.entry 138531324035 68725813324 277067399440 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p22_ent_916 : DagTree :=
  DagTree.entry 138531324051 68725878860 277067464992 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p22_sub_917 : DagTree := DagTree.split p22_ent_915 415598723475 p22_ent_916

private noncomputable def p22_sub_918 : DagTree := DagTree.split p22_sub_914 415598208535 p22_sub_917

private noncomputable def p22_ent_919 : DagTree :=
  DagTree.entry 138531389571 68725813340 277067464992 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p22_ent_920 : DagTree :=
  DagTree.entry 138564345864 68720005191 277094613136 [(0, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_sub_921 : DagTree := DagTree.split p22_ent_919 415598854563 p22_ent_920

private noncomputable def p22_ent_922 : DagTree :=
  DagTree.entry 138564345992 68720005207 277094613280 [(1, .toTable 4)]

private noncomputable def p22_ent_923 : DagTree :=
  DagTree.entry 138566443016 68787114055 277163819152 [(0, .toTable 3), (3, .toTable 4), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_ent_924 : DagTree :=
  DagTree.entry 138566443016 68791308295 277168013392 [(0, .toTable 1), (1, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p22_sub_925 : DagTree := DagTree.split p22_ent_923 415730262168 p22_ent_924

private noncomputable def p22_sub_926 : DagTree := DagTree.split p22_ent_922 415658959272 p22_sub_925

private noncomputable def p22_sub_927 : DagTree := DagTree.split p22_sub_921 415658959000 p22_sub_926

private noncomputable def p22_sub_928 : DagTree := DagTree.split p22_sub_918 415598789043 p22_sub_927

noncomputable def p22_chunk_929 : DagTree := p22_sub_928

noncomputable def p22_node_930 : DagTree := DagTree.split p22_chunk_911 415581953198 p22_chunk_929

private noncomputable def p22_ent_931 : DagTree :=
  DagTree.entry 138566443080 68791308311 277168013472 [(4, .toTable 1)]

private noncomputable def p22_ent_932 : DagTree :=
  DagTree.entry 138570637320 68787114071 277168013472 [(4, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544264, opp0 := 70934597719, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544264, opp0 := 70934597719, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138704855048, opp0 := 343665021015, next0 := 552180138144, footprint := 20, threats := ⟨50343936, 8322, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 138704855048, opp0 := 343665021015, next0 := 552180138144, footprint := 107, threats := ⟨209380442307, 8247133, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_933 : DagTree := DagTree.split p22_ent_931 415734456552 p22_ent_932

private noncomputable def p22_ent_934 : DagTree :=
  DagTree.entry 138585833622 68771907401 277168003104 [(4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p22_ent_935 : DagTree :=
  DagTree.entry 138597917191 68755690952 277163870224 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597982727, opp0 := 68755690968, next0 := 277163935776, footprint := 72, threats := ⟨206159216640, 524288, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138597982727, opp0 := 68755690968, next0 := 277163935776, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68755756488, next0 := 277163935776, footprint := 72, threats := ⟨206159216640, 524288, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68755756488, next0 := 277163935776, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759885256, next0 := 277168064544, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759885256, next0 := 277168064544, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 343633597896, next0 := 552041777184, footprint := 12, threats := ⟨798720, 8320, 64, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 343633597896, next0 := 552041777184, footprint := 115, threats := ⟨209429987523, 8247135, 798851, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_936 : DagTree := DagTree.split p22_ent_934 415753836726 p22_ent_935

private noncomputable def p22_sub_937 : DagTree := DagTree.split p22_sub_933 415738650792 p22_sub_936

private noncomputable def p22_ent_938 : DagTree :=
  DagTree.entry 138597917191 68759884232 277168063504 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597918215, opp0 := 68759884248, next0 := 277168064544, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138597918215, opp0 := 68759884248, next0 := 277168064544, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759885256, next0 := 277168064544, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759885256, next0 := 277168064544, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759949768, next0 := 277168129056, footprint := 66, threats := ⟨206158430400, 524808, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 68759949768, next0 := 277168129056, footprint := 61, threats := ⟨3272355843, 7730647, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 343637791176, next0 := 552045970464, footprint := 6, threats := ⟨12480, 8840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 138597917207, opp0 := 343637791176, next0 := 552045970464, footprint := 121, threats := ⟨209430773763, 8246615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_939 : DagTree :=
  DagTree.entry 138598432899 68759367756 277168062736 []

private noncomputable def p22_sub_940 : DagTree := DagTree.split p22_ent_938 415765980695 p22_ent_939

private noncomputable def p22_ent_941 : DagTree :=
  DagTree.entry 138598432915 68759433292 277168128288 []

private noncomputable def p22_ent_942 : DagTree :=
  DagTree.entry 138598498435 68759367772 277168128288 []

private noncomputable def p22_ent_943 : DagTree :=
  DagTree.entry 138631454856 68720005463 277161722400 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p22_sub_944 : DagTree := DagTree.split p22_ent_942 415766626723 p22_ent_943

private noncomputable def p22_sub_945 : DagTree := DagTree.split p22_ent_941 415766561203 p22_sub_944

private noncomputable def p22_sub_946 : DagTree := DagTree.split p22_sub_940 415766495635 p22_sub_945

private noncomputable def p22_sub_947 : DagTree := DagTree.split p22_sub_937 415761787415 p22_sub_946

noncomputable def p22_chunk_948 : DagTree := p22_sub_947

private noncomputable def p22_ent_949 : DagTree :=
  DagTree.entry 138631454728 68722102343 277163819152 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_ent_950 : DagTree :=
  DagTree.entry 138549666327 68942303688 277302232096 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p22_sub_951 : DagTree := DagTree.split p22_ent_949 415795273880 p22_ent_950

private noncomputable def p22_ent_952 : DagTree :=
  DagTree.entry 138549748247 68942337480 277302347808 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688305562135, opp0 := 343820244424, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 688305562135, opp0 := 343820244424, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_953 : DagTree :=
  DagTree.entry 138566443032 68921331783 277298036896 [(3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_sub_954 : DagTree := DagTree.split p22_ent_952 415852096055 p22_ent_953

private noncomputable def p22_sub_955 : DagTree := DagTree.split p22_sub_951 415851898423 p22_sub_954

private noncomputable def p22_ent_956 : DagTree :=
  DagTree.entry 138566443160 68925526087 277302231328 [(1, .toTable 4)]

private noncomputable def p22_ent_957 : DagTree :=
  DagTree.entry 138566443208 68925526039 277302231328 [(1, .toTable 4)]

private noncomputable def p22_sub_958 : DagTree := DagTree.split p22_ent_956 415868674488 p22_ent_957

private noncomputable def p22_ent_959 : DagTree :=
  DagTree.entry 138566459400 68925526023 277302247504 [(2, .toTable 4)]

private noncomputable def p22_ent_960 : DagTree :=
  DagTree.entry 138570637448 68921331799 277302231328 [(1, .toTable 2)]

private noncomputable def p22_ent_961 : DagTree :=
  DagTree.entry 138570653832 68921332055 277302247968 []

private noncomputable def p22_sub_962 : DagTree := DagTree.split p22_ent_960 415872868776 p22_ent_961

private noncomputable def p22_sub_963 : DagTree := DagTree.split p22_ent_959 415868706904 p22_sub_962

private noncomputable def p22_sub_964 : DagTree := DagTree.split p22_sub_958 415868674536 p22_sub_963

private noncomputable def p22_sub_965 : DagTree := DagTree.split p22_sub_955 415864479928 p22_sub_964

noncomputable def p22_chunk_966 : DagTree := p22_sub_965

noncomputable def p22_node_967 : DagTree := DagTree.split p22_chunk_948 415793177256 p22_chunk_966

noncomputable def p22_node_968 : DagTree := DagTree.split p22_node_930 415734456408 p22_node_967

private noncomputable def p22_ent_969 : DagTree :=
  DagTree.entry 138597408901 68890415178 277298086160 [(0, .toTable 4), (1, .toTable 5), (2, .toTable 5), (3, .toTable 4), (4, .toTable 5), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p22_ent_970 : DagTree :=
  DagTree.entry 138616778760 68871045127 277298085968 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_sub_971 : DagTree := DagTree.split p22_ent_969 415895495061 p22_ent_970

private noncomputable def p22_ent_972 : DagTree :=
  DagTree.entry 138620973064 68871110663 277302345808 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973128, opp0 := 68871110679, next0 := 277302345888, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138620973128, opp0 := 68871110679, next0 := 277302345888, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 68871110727, next0 := 277302345888, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 68871110727, next0 := 277302345888, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 69139546119, next0 := 277570781280, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 69139546119, next0 := 277570781280, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 343749017607, next0 := 552180252768, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 138620973080, opp0 := 343749017607, next0 := 552180252768, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_973 : DagTree :=
  DagTree.entry 138700660744 68791308359 277302231184 [(0, .toTable 1), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p22_sub_974 : DagTree := DagTree.split p22_ent_972 415923318872 p22_ent_973

private noncomputable def p22_sub_975 : DagTree := DagTree.split p22_sub_971 415914864728 p22_sub_974

private noncomputable def p22_ent_976 : DagTree :=
  DagTree.entry 138700660872 68791308375 277302231328 [(1, .toTable 4)]

private noncomputable def p22_ent_977 : DagTree :=
  DagTree.entry 138549667351 69210739144 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413427574295, opp0 := 71358222792, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413427574295, opp0 := 71358222792, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140697150999, opp0 := 344088646088, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140697150999, opp0 := 344088646088, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_978 : DagTree := DagTree.split p22_ent_976 416002892200 p22_ent_977

private noncomputable def p22_ent_979 : DagTree :=
  DagTree.entry 138570637336 69189767239 277570666656 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 71337250887, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 71337250887, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140718120984, opp0 := 344067674183, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140718120984, opp0 := 344067674183, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_980 : DagTree :=
  DagTree.entry 138585834646 69174559561 277570656288 [(5, .toTable 2), (6, .toTable 6)]

private noncomputable def p22_ent_981 : DagTree :=
  DagTree.entry 138700660760 69059743815 277570666656 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140848144408, opp0 := 343937650759, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140848144408, opp0 := 343937650759, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_982 : DagTree := DagTree.split p22_ent_980 416156490934 p22_ent_981

private noncomputable def p22_sub_983 : DagTree := DagTree.split p22_ent_979 416141303992 p22_sub_982

private noncomputable def p22_sub_984 : DagTree := DagTree.split p22_sub_978 416120335927 p22_sub_983

private noncomputable def p22_sub_985 : DagTree := DagTree.split p22_sub_975 416002891928 p22_sub_984

noncomputable def p22_chunk_986 : DagTree := p22_sub_985

private noncomputable def p22_ent_987 : DagTree :=
  DagTree.entry 138715858070 69044536137 277570656288 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143010825366, opp0 := 71192019785, next0 := 284013107232, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 143010825366, opp0 := 71192019785, next0 := 284013107232, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_988 : DagTree :=
  DagTree.entry 138748366982 69012037705 277570666768 [(5, .toTable 5)]

private noncomputable def p22_sub_989 : DagTree := DagTree.split p22_ent_987 416286514358 p22_ent_988

private noncomputable def p22_ent_990 : DagTree :=
  DagTree.entry 138750988296 69009416199 277570666576 [(0, .toTable 2), (1, .toTable 1), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p22_ent_991 : DagTree :=
  DagTree.entry 138750988424 69009416263 277570666768 [(0, .toTable 2), (1, .toTable 1), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p22_sub_992 : DagTree := DagTree.split p22_ent_990 416321654872 p22_ent_991

private noncomputable def p22_sub_993 : DagTree := DagTree.split p22_sub_989 416319033750 p22_sub_992

private noncomputable def p22_ent_994 : DagTree :=
  DagTree.entry 138750988936 69009416519 277570667536 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toMirror 6)]

private noncomputable def p22_ent_995 : DagTree :=
  DagTree.entry 138750988932 69009417539 277570668552 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p22_sub_996 : DagTree := DagTree.split p22_ent_994 416321656472 p22_ent_995

private noncomputable def p22_ent_997 : DagTree :=
  DagTree.entry 138750988948 69009417547 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p22_ent_998 : DagTree :=
  DagTree.entry 138750988952 69009417543 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p22_ent_999 : DagTree :=
  DagTree.entry 138750989956 69009416539 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p22_sub_1000 : DagTree := DagTree.split p22_ent_998 416321657528 p22_ent_999

private noncomputable def p22_sub_1001 : DagTree := DagTree.split p22_ent_997 416321657524 p22_sub_1000

private noncomputable def p22_sub_1002 : DagTree := DagTree.split p22_sub_996 416321657484 p22_sub_1001

private noncomputable def p22_sub_1003 : DagTree := DagTree.split p22_sub_993 416321655192 p22_sub_1002

noncomputable def p22_chunk_1004 : DagTree := p22_sub_1003

noncomputable def p22_node_1005 : DagTree := DagTree.split p22_chunk_986 416271327416 p22_chunk_1004

private noncomputable def p22_ent_1006 : DagTree :=
  DagTree.entry 138750989960 69009416535 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p22_ent_1007 : DagTree :=
  DagTree.entry 138751004680 69009416215 277570682976 [(2, .toTable 5)]

private noncomputable def p22_sub_1008 : DagTree := DagTree.split p22_ent_1006 416321658536 p22_ent_1007

private noncomputable def p22_ent_1009 : DagTree :=
  DagTree.entry 138751004808 69009416279 277570683168 []

private noncomputable def p22_ent_1010 : DagTree :=
  DagTree.entry 138755190790 69005328601 277570781472 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138755191302, opp0 := 69005328857, next0 := 277570782240, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138755191302, opp0 := 69005328857, next0 := 277570782240, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p22_sub_1011 : DagTree := DagTree.split p22_ent_1009 416321687976 p22_ent_1010

private noncomputable def p22_sub_1012 : DagTree := DagTree.split p22_sub_1008 416321687656 p22_sub_1011

private noncomputable def p22_ent_1013 : DagTree :=
  DagTree.entry 138818101783 68942304712 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413696008727, opp0 := 71089788360, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413696008727, opp0 := 71089788360, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140965585431, opp0 := 343820211656, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140965585431, opp0 := 343820211656, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1014 : DagTree :=
  DagTree.entry 138834894856 68921430023 277566586960 [(0, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_sub_1015 : DagTree := DagTree.split p22_ent_1013 416388770359 p22_ent_1014

private noncomputable def p22_ent_1016 : DagTree :=
  DagTree.entry 138834894920 68921430039 277566587040 []

private noncomputable def p22_ent_1017 : DagTree :=
  DagTree.entry 138834878616 68925526343 277570667040 []

private noncomputable def p22_ent_1018 : DagTree :=
  DagTree.entry 138834878664 68925526295 277570667040 []

private noncomputable def p22_sub_1019 : DagTree := DagTree.split p22_ent_1017 416405545656 p22_ent_1018

private noncomputable def p22_sub_1020 : DagTree := DagTree.split p22_ent_1016 416401481960 p22_sub_1019

private noncomputable def p22_sub_1021 : DagTree := DagTree.split p22_sub_1015 416401481816 p22_sub_1020

private noncomputable def p22_sub_1022 : DagTree := DagTree.split p22_sub_1012 416325972262 p22_sub_1021

noncomputable def p22_chunk_1023 : DagTree := p22_sub_1022

private noncomputable def p22_ent_1024 : DagTree :=
  DagTree.entry 138834894856 68925558791 277570715728 [(0, .toTable 1), (2, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p22_ent_1025 : DagTree :=
  DagTree.entry 138834894920 68925558807 277570715808 []

private noncomputable def p22_sub_1026 : DagTree := DagTree.split p22_ent_1024 416405610584 p22_ent_1025

private noncomputable def p22_ent_1027 : DagTree :=
  DagTree.entry 138834894872 68925624327 277570781280 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140982378520, opp0 := 343803531271, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1028 : DagTree :=
  DagTree.entry 138850075798 68910318409 277570656288 [(5, .toTable 2), (6, .toTable 6)]

private noncomputable def p22_sub_1029 : DagTree := DagTree.split p22_ent_1027 416405676152 p22_ent_1028

private noncomputable def p22_sub_1030 : DagTree := DagTree.split p22_sub_1026 416405610728 p22_sub_1029

private noncomputable def p22_ent_1031 : DagTree :=
  DagTree.entry 138865844357 68890415194 277566521632 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p22_ent_1032 : DagTree :=
  DagTree.entry 138865844357 68894609482 277570715920 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 5), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p22_sub_1033 : DagTree := DagTree.split p22_ent_1031 416432365989 p22_ent_1032

private noncomputable def p22_ent_1034 : DagTree :=
  DagTree.entry 138969096328 68791308631 277570667040 []

private noncomputable def p22_ent_1035 : DagTree :=
  DagTree.entry 137443979420 71943864643 279198106144 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137460756636, opp0 := 71943930179, next0 := 279214948896, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137460756636, opp0 := 71943930179, next0 := 279214948896, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137444044956, opp0 := 346821771587, next0 := 554076078624, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 137444044956, opp0 := 346821771587, next0 := 554076078624, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1036 : DagTree :=
  DagTree.entry 137444044956 71943865155 279198172192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137460822172, opp0 := 71943866179, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137460822172, opp0 := 71943866179, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1037 : DagTree := DagTree.split p22_ent_1035 416642085564 p22_ent_1036

private noncomputable def p22_sub_1038 : DagTree := DagTree.split p22_ent_1034 416539763368 p22_sub_1037

private noncomputable def p22_sub_1039 : DagTree := DagTree.split p22_sub_1033 416436560277 p22_sub_1038

private noncomputable def p22_sub_1040 : DagTree := DagTree.split p22_sub_1030 416420732086 p22_sub_1039

noncomputable def p22_chunk_1041 : DagTree := p22_sub_1040

noncomputable def p22_node_1042 : DagTree := DagTree.split p22_chunk_1023 416405545704 p22_chunk_1041

noncomputable def p22_node_1043 : DagTree := DagTree.split p22_node_1005 416321658532 p22_node_1042

noncomputable def p22_node_1044 : DagTree := DagTree.split p22_node_968 415872901800 p22_node_1043

private noncomputable def p22_ent_1045 : DagTree :=
  DagTree.entry 137442385949 71991595010 279244243040 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p22_ent_1046 : DagTree :=
  DagTree.entry 137475928134 71958052993 279244243208 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p22_sub_1047 : DagTree := DagTree.split p22_ent_1045 416686628989 p22_ent_1046

private noncomputable def p22_ent_1048 : DagTree :=
  DagTree.entry 137475928150 71958053001 279244243232 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p22_ent_1049 : DagTree :=
  DagTree.entry 137475928646 71958053249 279244243976 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_sub_1050 : DagTree := DagTree.split p22_ent_1048 416720171382 p22_ent_1049

private noncomputable def p22_sub_1051 : DagTree := DagTree.split p22_sub_1047 416720171342 p22_sub_1050

private noncomputable def p22_ent_1052 : DagTree :=
  DagTree.entry 137475928662 71958053257 279244244000 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p22_ent_1053 : DagTree :=
  DagTree.entry 137475928142 71958118529 279244308752 []

private noncomputable def p22_sub_1054 : DagTree := DagTree.split p22_ent_1052 416720172662 p22_ent_1053

private noncomputable def p22_ent_1055 : DagTree :=
  DagTree.entry 137475928142 71962247297 279248437520 []

private noncomputable def p22_ent_1056 : DagTree :=
  DagTree.entry 137475993686 71962247305 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141770960982, opp0 := 346840154249, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 141770960982, opp0 := 346840154249, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1057 : DagTree := DagTree.split p22_ent_1055 416724365662 p22_ent_1056

private noncomputable def p22_sub_1058 : DagTree := DagTree.split p22_sub_1054 416720236894 p22_sub_1057

private noncomputable def p22_sub_1059 : DagTree := DagTree.split p22_sub_1051 416720172622 p22_sub_1058

noncomputable def p22_chunk_1060 : DagTree := p22_sub_1059

private noncomputable def p22_ent_1061 : DagTree :=
  DagTree.entry 137480122452 71958052875 279248437408 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p22_ent_1062 : DagTree :=
  DagTree.entry 137480122438 71958118529 279248503048 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141775089734, opp0 := 346836025473, next0 := 558421377288, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 141775089734, opp0 := 346836025473, next0 := 558421377288, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1063 : DagTree := DagTree.split p22_ent_1061 416728559860 p22_ent_1062

private noncomputable def p22_ent_1064 : DagTree :=
  DagTree.entry 137480122454 71958118537 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141775089750, opp0 := 346836025481, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 141775089750, opp0 := 346836025481, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1065 : DagTree :=
  DagTree.entry 137480122580 71958118411 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141775089876, opp0 := 346836025355, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 141775089876, opp0 := 346836025355, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1066 : DagTree := DagTree.split p22_ent_1064 416728625526 p22_ent_1065

private noncomputable def p22_sub_1067 : DagTree := DagTree.split p22_sub_1063 416728625486 p22_sub_1066

private noncomputable def p22_ent_1068 : DagTree :=
  DagTree.entry 137480187988 71958053003 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141775155284, opp0 := 346835959947, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 141775155284, opp0 := 346835959947, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1069 : DagTree :=
  DagTree.entry 137492717594 72008372293 279311351968 [(2, .toTable 1), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (6, .toTable 1)]

private noncomputable def p22_sub_1070 : DagTree := DagTree.split p22_ent_1068 416728691060 p22_ent_1069

private noncomputable def p22_ent_1071 : DagTree :=
  DagTree.entry 137492710850 72008446465 279311419396 [(0, .toTable 4)]

private noncomputable def p22_ent_1072 : DagTree :=
  DagTree.entry 137492717722 72008437829 279311417632 [(1, .toTable 4)]

private noncomputable def p22_ent_1073 : DagTree :=
  DagTree.entry 137492719254 72012632393 279315613728 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082653846, opp0 := 76307599689, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082653846, opp0 := 76307599689, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p22_sub_1074 : DagTree := DagTree.split p22_ent_1072 416804135354 p22_ent_1073

private noncomputable def p22_sub_1075 : DagTree := DagTree.split p22_ent_1071 416804130246 p22_sub_1074

private noncomputable def p22_sub_1076 : DagTree := DagTree.split p22_sub_1070 416804069562 p22_sub_1075

private noncomputable def p22_sub_1077 : DagTree := DagTree.split p22_sub_1067 416728625652 p22_sub_1076

noncomputable def p22_chunk_1078 : DagTree := p22_sub_1077

noncomputable def p22_node_1079 : DagTree := DagTree.split p22_chunk_1060 416724496758 p22_chunk_1078

private noncomputable def p22_ent_1080 : DagTree :=
  DagTree.entry 137492783130 72012566597 279315611808 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717722, opp0 := 76307533893, next0 := 292200513696, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082717722, opp0 := 76307533893, next0 := 292200513696, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1081 : DagTree :=
  DagTree.entry 137492717722 72142590021 279445569824 []

private noncomputable def p22_sub_1082 : DagTree := DagTree.split p22_ent_1080 416808394938 p22_ent_1081

private noncomputable def p22_ent_1083 : DagTree :=
  DagTree.entry 137492750338 72142622721 279445635140 [(0, .toMirror 4), (1, .toTable 0), (3, .toMirror 4), (4, .toMirror 6), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p22_ent_1084 : DagTree :=
  DagTree.entry 137492750342 72142622785 279445635208 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p22_sub_1085 : DagTree := DagTree.split p22_ent_1083 416938385478 p22_ent_1084

private noncomputable def p22_sub_1086 : DagTree := DagTree.split p22_sub_1082 416938287546 p22_sub_1085

private noncomputable def p22_ent_1087 : DagTree :=
  DagTree.entry 137492750470 72142622793 279445635344 []

private noncomputable def p22_ent_1088 : DagTree :=
  DagTree.entry 137492717582 72146751505 279449731168 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761153038, opp0 := 347024658449, next0 := 554596073568, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761153038, opp0 := 347024658449, next0 := 554596073568, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1089 : DagTree := DagTree.split p22_ent_1087 416938385814 p22_ent_1088

private noncomputable def p22_ent_1090 : DagTree :=
  DagTree.entry 137492717590 72146751497 279449731168 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761153046, opp0 := 347024658441, next0 := 554596073568, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761153046, opp0 := 347024658441, next0 := 554596073568, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1091 : DagTree :=
  DagTree.entry 137492717594 72146751493 279449731168 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761153050, opp0 := 347024658437, next0 := 554596073568, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761153050, opp0 := 347024658437, next0 := 554596073568, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1092 : DagTree :=
  DagTree.entry 137492717710 72146751569 279449731360 []

private noncomputable def p22_sub_1093 : DagTree := DagTree.split p22_ent_1091 416942448762 p22_ent_1092

private noncomputable def p22_sub_1094 : DagTree := DagTree.split p22_ent_1090 416942448758 p22_sub_1093

private noncomputable def p22_sub_1095 : DagTree := DagTree.split p22_sub_1089 416942448750 p22_sub_1094

private noncomputable def p22_sub_1096 : DagTree := DagTree.split p22_sub_1086 416938385550 p22_sub_1095

noncomputable def p22_chunk_1097 : DagTree := p22_sub_1096

private noncomputable def p22_ent_1098 : DagTree :=
  DagTree.entry 137492717718 72146751561 279449731360 []

private noncomputable def p22_ent_1099 : DagTree :=
  DagTree.entry 137492717722 72146751557 279449731360 []

private noncomputable def p22_sub_1100 : DagTree := DagTree.split p22_ent_1098 416942449078 p22_ent_1099

private noncomputable def p22_ent_1101 : DagTree :=
  DagTree.entry 137492750470 72146817089 279449829640 []

private noncomputable def p22_ent_1102 : DagTree :=
  DagTree.entry 137492783130 72146784261 279449829472 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761218586, opp0 := 347024691205, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761218586, opp0 := 347024691205, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1103 : DagTree := DagTree.split p22_ent_1101 416942580110 p22_ent_1102

private noncomputable def p22_sub_1104 : DagTree := DagTree.split p22_sub_1100 416942449082 p22_sub_1103

private noncomputable def p22_ent_1105 : DagTree :=
  DagTree.entry 137492783258 72146784325 279449829664 []

private noncomputable def p22_ent_1106 : DagTree :=
  DagTree.entry 137576603677 72058703874 279445569632 []

private noncomputable def p22_sub_1107 : DagTree := DagTree.split p22_ent_1105 416942612922 p22_ent_1106

private noncomputable def p22_ent_1108 : DagTree :=
  DagTree.entry 137626928578 72008446469 279445637128 [(4, .toTable 3)]

private noncomputable def p22_ent_1109 : DagTree :=
  DagTree.entry 137626935450 72008438085 279445635616 [(4, .toTable 3)]

private noncomputable def p22_ent_1110 : DagTree :=
  DagTree.entry 137631130126 72008373713 279449765920 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_sub_1111 : DagTree := DagTree.split p22_ent_1109 417072571066 p22_ent_1110

private noncomputable def p22_sub_1112 : DagTree := DagTree.split p22_ent_1108 417072565706 p22_sub_1111

private noncomputable def p22_sub_1113 : DagTree := DagTree.split p22_sub_1107 417022173309 p22_sub_1112

private noncomputable def p22_sub_1114 : DagTree := DagTree.split p22_sub_1104 416942612602 p22_sub_1113

noncomputable def p22_chunk_1115 : DagTree := p22_sub_1114

noncomputable def p22_node_1116 : DagTree := DagTree.split p22_chunk_1097 416942449070 p22_chunk_1115

noncomputable def p22_node_1117 : DagTree := DagTree.split p22_node_1079 416808332982 p22_node_1116

private noncomputable def p22_ent_1118 : DagTree :=
  DagTree.entry 137631130126 72008438225 279449830432 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_ent_1119 : DagTree :=
  DagTree.entry 137631131142 72008438217 279449831440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_sub_1120 : DagTree := DagTree.split p22_ent_1118 417080960558 p22_ent_1119

private noncomputable def p22_ent_1121 : DagTree :=
  DagTree.entry 137480200270 72427802641 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070134862, opp0 := 76722769937, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146070134862, opp0 := 76722769937, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1122 : DagTree :=
  DagTree.entry 137480200278 72427802633 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070134870, opp0 := 76722769929, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146070134870, opp0 := 76722769929, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1123 : DagTree := DagTree.split p22_ent_1121 417198465262 p22_ent_1122

private noncomputable def p22_sub_1124 : DagTree := DagTree.split p22_sub_1120 417080962582 p22_sub_1123

private noncomputable def p22_ent_1125 : DagTree :=
  DagTree.entry 137480200282 72427802629 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070134874, opp0 := 76722769925, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146070134874, opp0 := 76722769925, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1126 : DagTree :=
  DagTree.entry 137492750350 72411058241 279714070672 [(0, .toTable 1)]

private noncomputable def p22_sub_1127 : DagTree := DagTree.split p22_ent_1125 417198465274 p22_ent_1126

private noncomputable def p22_ent_1128 : DagTree :=
  DagTree.entry 137492750478 72411058257 279714070816 []

private noncomputable def p22_ent_1129 : DagTree :=
  DagTree.entry 137492717646 72415186961 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 76710154257, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 76710154257, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1130 : DagTree :=
  DagTree.entry 137492717654 72415186953 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 76710154249, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 76710154249, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1131 : DagTree := DagTree.split p22_ent_1129 417210884334 p22_ent_1130

private noncomputable def p22_sub_1132 : DagTree := DagTree.split p22_ent_1128 417206821294 p22_sub_1131

private noncomputable def p22_sub_1133 : DagTree := DagTree.split p22_sub_1127 417206821022 p22_sub_1132

private noncomputable def p22_sub_1134 : DagTree := DagTree.split p22_sub_1124 417198465270 p22_sub_1133

noncomputable def p22_chunk_1135 : DagTree := p22_sub_1134

private noncomputable def p22_ent_1136 : DagTree :=
  DagTree.entry 137492717658 72415186949 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 76710154245, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 76710154245, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1137 : DagTree :=
  DagTree.entry 137492783182 72415219729 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717774, opp0 := 76710187025, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082717774, opp0 := 76710187025, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1138 : DagTree := DagTree.split p22_ent_1136 417210884346 p22_ent_1137

private noncomputable def p22_ent_1139 : DagTree :=
  DagTree.entry 137492783190 72415219721 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717782, opp0 := 76710187017, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082717782, opp0 := 76710187017, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1140 : DagTree :=
  DagTree.entry 137492783194 72415219717 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 76710187013, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 76710187013, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1141 : DagTree := DagTree.split p22_ent_1139 417211048182 p22_ent_1140

private noncomputable def p22_sub_1142 : DagTree := DagTree.split p22_sub_1138 417211048174 p22_sub_1141

private noncomputable def p22_ent_1143 : DagTree :=
  DagTree.entry 137496911950 72411090961 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086846542, opp0 := 76706058257, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146086846542, opp0 := 76706058257, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1144 : DagTree :=
  DagTree.entry 137496911958 72411090953 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086846550, opp0 := 76706058249, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146086846550, opp0 := 76706058249, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1145 : DagTree := DagTree.split p22_ent_1143 417215176942 p22_ent_1144

private noncomputable def p22_ent_1146 : DagTree :=
  DagTree.entry 137496911962 72411090949 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086846554, opp0 := 76706058245, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146086846554, opp0 := 76706058245, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_ent_1147 : DagTree :=
  DagTree.entry 137496961756 72411043075 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p22_ent_1148 : DagTree :=
  DagTree.entry 137561974468 72346030339 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p22_sub_1149 : DagTree := DagTree.split p22_ent_1147 417215228668 p22_ent_1148

private noncomputable def p22_sub_1150 : DagTree := DagTree.split p22_ent_1146 417215176954 p22_sub_1149

private noncomputable def p22_sub_1151 : DagTree := DagTree.split p22_sub_1145 417215176950 p22_sub_1150

private noncomputable def p22_sub_1152 : DagTree := DagTree.split p22_sub_1142 417211048186 p22_sub_1151

noncomputable def p22_chunk_1153 : DagTree := p22_sub_1152

noncomputable def p22_node_1154 : DagTree := DagTree.split p22_chunk_1135 417210884342 p22_chunk_1153

private noncomputable def p22_ent_1155 : DagTree :=
  DagTree.entry 137610208923 72297795908 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146200143515, opp0 := 76592763204, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146200143515, opp0 := 76592763204, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_1156 : DagTree :=
  DagTree.entry 137610225302 72297779529 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146200159894, opp0 := 76592746825, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146200159894, opp0 := 76592746825, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_sub_1157 : DagTree := DagTree.split p22_ent_1155 417328475835 p22_ent_1156

private noncomputable def p22_ent_1158 : DagTree :=
  DagTree.entry 137614336666 72293552453 279718151200 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_ent_1159 : DagTree :=
  DagTree.entry 137614354070 72293650761 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_sub_1160 : DagTree := DagTree.split p22_ent_1158 417332487866 p22_ent_1159

private noncomputable def p22_sub_1161 : DagTree := DagTree.split p22_sub_1157 417328492214 p22_sub_1160

private noncomputable def p22_ent_1162 : DagTree :=
  DagTree.entry 137614403214 72293601617 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_ent_1163 : DagTree :=
  DagTree.entry 137614418062 72293585233 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_sub_1164 : DagTree := DagTree.split p22_ent_1162 417332670126 p22_ent_1163

private noncomputable def p22_ent_1165 : DagTree :=
  DagTree.entry 137614418574 72293586257 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_ent_1166 : DagTree :=
  DagTree.entry 137614418582 72293586249 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_ent_1167 : DagTree :=
  DagTree.entry 137614418586 72293586245 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p22_sub_1168 : DagTree := DagTree.split p22_ent_1166 417332685494 p22_ent_1167

private noncomputable def p22_sub_1169 : DagTree := DagTree.split p22_ent_1165 417332685486 p22_sub_1168

private noncomputable def p22_sub_1170 : DagTree := DagTree.split p22_sub_1164 417332683438 p22_sub_1169

private noncomputable def p22_sub_1171 : DagTree := DagTree.split p22_sub_1161 417332620982 p22_sub_1170

noncomputable def p22_chunk_1172 : DagTree := p22_sub_1171

private noncomputable def p22_ent_1173 : DagTree :=
  DagTree.entry 137626910934 72276783369 279713956384 [(1, .toTable 3), (2, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p22_ent_1174 : DagTree :=
  DagTree.entry 137626910938 72276783365 279713956384 [(1, .toTable 3), (2, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p22_sub_1175 : DagTree := DagTree.split p22_ent_1173 417340867318 p22_ent_1174

private noncomputable def p22_ent_1176 : DagTree :=
  DagTree.entry 137626943702 72276799753 279714005536 []

private noncomputable def p22_ent_1177 : DagTree :=
  DagTree.entry 137626943706 72276799749 279714005536 []

private noncomputable def p22_sub_1178 : DagTree := DagTree.split p22_ent_1176 417340949238 p22_ent_1177

private noncomputable def p22_sub_1179 : DagTree := DagTree.split p22_sub_1175 417340867322 p22_sub_1178

private noncomputable def p22_ent_1180 : DagTree :=
  DagTree.entry 137626911446 72280977673 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412504818390, opp0 := 72280978697, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412504818390, opp0 := 72280978697, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137626912470, opp0 := 347158884617, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137626912470, opp0 := 347158884617, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_ent_1181 : DagTree :=
  DagTree.entry 137626911450 72280977669 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412504818394, opp0 := 72280978693, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412504818394, opp0 := 72280978693, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137626912474, opp0 := 347158884613, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 137626912474, opp0 := 347158884613, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p22_sub_1182 : DagTree := DagTree.split p22_ent_1180 417345062646 p22_ent_1181

private noncomputable def p22_ent_1183 : DagTree :=
  DagTree.entry 137626993870 72281010961 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216928462, opp0 := 76575978257, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216928462, opp0 := 76575978257, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_1184 : DagTree :=
  DagTree.entry 137626993882 72281010949 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216928474, opp0 := 76575978245, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216928474, opp0 := 76575978245, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p22_ent_1185 : DagTree :=
  DagTree.entry 137627000846 72281002065 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216935438, opp0 := 76575969361, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216935438, opp0 := 76575969361, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p22_sub_1186 : DagTree := DagTree.split p22_ent_1184 417345260794 p22_ent_1185

private noncomputable def p22_sub_1187 : DagTree := DagTree.split p22_ent_1183 417345260782 p22_sub_1186

private noncomputable def p22_sub_1188 : DagTree := DagTree.split p22_sub_1182 417345062650 p22_sub_1187

private noncomputable def p22_sub_1189 : DagTree := DagTree.split p22_sub_1179 417340949242 p22_sub_1188

noncomputable def p22_chunk_1190 : DagTree := p22_sub_1189

noncomputable def p22_node_1191 : DagTree := DagTree.split p22_chunk_1172 417332685498 p22_chunk_1190

noncomputable def p22_node_1192 : DagTree := DagTree.split p22_node_1154 417280241356 p22_node_1191

noncomputable def p22_node_1193 : DagTree := DagTree.split p22_node_1117 417080896046 p22_node_1192

noncomputable def p22_node_1194 : DagTree := DagTree.split p22_node_1044 416642217148 p22_node_1193

noncomputable def p22_node_1195 : DagTree := DagTree.split p22_node_895 415560558133 p22_node_1194

noncomputable def p22_node_1196 : DagTree := DagTree.split p22_node_596 384463948999 p22_node_1195

noncomputable def part_22 : DagTree := p22_node_1196

end LeanC4PL.Exports.B7x5Draw1
