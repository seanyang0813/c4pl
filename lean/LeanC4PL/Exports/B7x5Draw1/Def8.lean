import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p8_ent_0 : DagTree :=
  DagTree.entry 6464750784 1076409089 77351421954 [(0, .toTable 2), (2, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_1 : DagTree :=
  DagTree.entry 6464750784 1076474624 77351487489 [(0, .toTable 5), (5, .toMirror 5), (6, .toTable 5)]

private noncomputable def p8_sub_2 : DagTree := DagTree.split p8_ent_0 83816172738 p8_ent_1

private noncomputable def p8_ent_3 : DagTree :=
  DagTree.entry 6464758849 1076466562 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464758857, opp0 := 1076466566, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464758857, opp0 := 1076466566, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p8_ent_4 : DagTree :=
  DagTree.entry 6464816320 1076409091 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464816328, opp0 := 1076409095, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464816328, opp0 := 1076409095, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toTable 5)]

private noncomputable def p8_sub_5 : DagTree := DagTree.split p8_ent_3 83816246341 p8_ent_4

private noncomputable def p8_sub_6 : DagTree := DagTree.split p8_sub_2 83816238273 p8_sub_5

private noncomputable def p8_ent_7 : DagTree :=
  DagTree.entry 6444373146 1130406725 77385041952 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6578590874, opp0 := 1197515589, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6578590874, opp0 := 1197515589, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_8 : DagTree :=
  DagTree.entry 6460579905 1110003840 77380845826 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 1110004096, next0 := 77447954946, footprint := 72, threats := ⟨206159216640, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 1110004096, next0 := 77447954946, footprint := 55, threats := ⟨3271569603, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 1114198144, next0 := 77452148994, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 1114198144, next0 := 77452148994, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 69829480576, next0 := 146167431426, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6527688769, opp0 := 69829480576, next0 := 146167431426, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_9 : DagTree := DagTree.split p8_ent_7 83829415098 p8_ent_8

private noncomputable def p8_ent_10 : DagTree :=
  DagTree.entry 6461084810 1109435221 77380782112 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p8_ent_11 : DagTree :=
  DagTree.entry 6460580288 1114134016 77384976385 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 1114134017, next0 := 77452085250, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 1114134017, next0 := 77452085250, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 1114199552, next0 := 77452150785, footprint := 65, threats := ⟨206158430211, 2097168, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 1114199552, next0 := 77452150785, footprint := 62, threats := ⟨3272356032, 6158287, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 69833610752, next0 := 146171561985, footprint := 5, threats := ⟨12291, 33304, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6527689152, opp0 := 69833610752, next0 := 146171561985, footprint := 122, threats := ⟨209430773952, 8222151, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_12 : DagTree := DagTree.split p8_ent_10 83841866922 p8_ent_11

private noncomputable def p8_sub_13 : DagTree := DagTree.split p8_sub_9 83841425731 p8_sub_12

private noncomputable def p8_sub_14 : DagTree := DagTree.split p8_sub_6 83816303812 p8_sub_13

noncomputable def p8_chunk_15 : DagTree := p8_sub_14

private noncomputable def p8_ent_16 : DagTree :=
  DagTree.entry 6527688769 1110003842 77447954692 [(4, .toTable 4)]

private noncomputable def p8_ent_17 : DagTree :=
  DagTree.entry 6528180499 1113593548 77452036128 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528213267, opp0 := 1113609932, next0 := 77452085280, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6528213267, opp0 := 1113609932, next0 := 77452085280, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_18 : DagTree := DagTree.split p8_ent_16 83975643461 p8_ent_17

private noncomputable def p8_ent_19 : DagTree :=
  DagTree.entry 6527689152 1248350721 77586301954 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754688, opp0 := 1248351745, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6527754688, opp0 := 1248351745, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1248416257, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1248416257, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1516786177, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1516786177, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 69967827457, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 33288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 69967827457, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 8222167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_20 : DagTree :=
  DagTree.entry 6527689152 1248416256 77586367489 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1248416257, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1248416257, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124608, opp0 := 1248417280, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 2097168, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6796124608, opp0 := 1248417280, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 6158287, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1516851712, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6527690176, opp0 := 1516851712, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967892992, next0 := 146305844226, footprint := 18, threats := ⟨50331840, 1024, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 6527689153, opp0 := 69967892992, next0 := 146305844226, footprint := 109, threats := ⟨209380454403, 8254431, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_21 : DagTree := DagTree.split p8_ent_19 84113991106 p8_ent_20

private noncomputable def p8_sub_22 : DagTree := DagTree.split p8_sub_18 83980216627 p8_sub_21

private noncomputable def p8_ent_23 : DagTree :=
  DagTree.entry 6528172307 1247806156 77586240544 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528176403, opp0 := 1247807180, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6528176403, opp0 := 1247807180, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1247810252, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1247810252, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1516241612, next0 := 77854677024, footprint := 68, threats := ⟨206158442496, 2130440, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1516241612, next0 := 77854677024, footprint := 59, threats := ⟨3272343747, 6125015, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 69967282892, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 33288, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 69967282892, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 8222167, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_24 : DagTree :=
  DagTree.entry 6678138883 1362206912 77850607876 [(5, .toTable 6)]

private noncomputable def p8_sub_25 : DagTree := DagTree.split p8_ent_23 84114412851 p8_ent_24

private noncomputable def p8_ent_26 : DagTree :=
  DagTree.entry 6796124225 1244221570 77850607876 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124481, opp0 := 1244221574, next0 := 77850608136, footprint := 72, threats := ⟨206159216640, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6796124481, opp0 := 1244221574, next0 := 77850608136, footprint := 55, threats := ⟨3271569603, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 1244221826, next0 := 77850608136, footprint := 72, threats := ⟨206159216640, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 1244221826, next0 := 77850608136, footprint := 55, threats := ⟨3271569603, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 1248415874, next0 := 77854802184, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 1248415874, next0 := 77854802184, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 69963698306, next0 := 146570084616, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6796124229, opp0 := 69963698306, next0 := 146570084616, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_27 : DagTree :=
  DagTree.entry 7518049422 56730449 77385041952 []

private noncomputable def p8_ent_28 : DagTree :=
  DagTree.entry 7518049482 56730389 77385041952 []

private noncomputable def p8_sub_29 : DagTree := DagTree.split p8_ent_27 84903091374 p8_ent_28

private noncomputable def p8_sub_30 : DagTree := DagTree.split p8_ent_26 84646732101 p8_sub_29

private noncomputable def p8_sub_31 : DagTree := DagTree.split p8_sub_25 84528746759 p8_sub_30

private noncomputable def p8_sub_32 : DagTree := DagTree.split p8_sub_22 84114056641 p8_sub_31

noncomputable def p8_chunk_33 : DagTree := p8_sub_32

noncomputable def p8_node_34 : DagTree := DagTree.split p8_chunk_15 83845556673 p8_chunk_33

private noncomputable def p8_ent_35 : DagTree :=
  DagTree.entry 7551087106 23626181 77384975368 []

private noncomputable def p8_ent_36 : DagTree :=
  DagTree.entry 7551087106 23627201 77384976388 []

private noncomputable def p8_sub_37 : DagTree := DagTree.split p8_ent_35 84936062474 p8_ent_36

private noncomputable def p8_ent_38 : DagTree :=
  DagTree.entry 7551087106 23691713 77385040900 []

private noncomputable def p8_ent_39 : DagTree :=
  DagTree.entry 7551087104 86541760 77447890945 [(5, .toTable 4)]

private noncomputable def p8_sub_40 : DagTree := DagTree.split p8_ent_38 84936128006 p8_ent_39

private noncomputable def p8_sub_41 : DagTree := DagTree.split p8_sub_37 84936063494 p8_sub_40

private noncomputable def p8_ent_42 : DagTree :=
  DagTree.entry 7551070720 90702272 77452035073 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 84)))]

private noncomputable def p8_ent_43 : DagTree :=
  DagTree.entry 7551062023 220733528 77582057632 [(5, .toTable 3)]

private noncomputable def p8_sub_44 : DagTree := DagTree.split p8_ent_42 85003105793 p8_ent_43

private noncomputable def p8_ent_45 : DagTree :=
  DagTree.entry 7551062023 224927816 77586251920 [(5, .toTable 4)]

private noncomputable def p8_ent_46 : DagTree :=
  DagTree.entry 7555265025 220726722 77586253828 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_47 : DagTree :=
  DagTree.entry 7685280256 86507969 77582050306 [(5, .toTable 0)]

private noncomputable def p8_sub_48 : DagTree := DagTree.split p8_ent_46 85141518853 p8_ent_47

private noncomputable def p8_sub_49 : DagTree := DagTree.split p8_ent_45 85137313943 p8_sub_48

private noncomputable def p8_sub_50 : DagTree := DagTree.split p8_sub_44 85133119655 p8_sub_49

private noncomputable def p8_sub_51 : DagTree := DagTree.split p8_sub_41 84998978049 p8_sub_50

noncomputable def p8_chunk_52 : DagTree := p8_sub_51

private noncomputable def p8_ent_53 : DagTree :=
  DagTree.entry 7685280256 86508992 77582051329 [(5, .toTable 2)]

private noncomputable def p8_ent_54 : DagTree :=
  DagTree.entry 7685296640 86548928 77582107649 [(5, .toTable 3)]

private noncomputable def p8_sub_55 : DagTree := DagTree.split p8_ent_53 85267331585 p8_ent_54

private noncomputable def p8_ent_56 : DagTree :=
  DagTree.entry 7685280256 90702272 77586244609 [(5, .toTable 2)]

private noncomputable def p8_ent_57 : DagTree :=
  DagTree.entry 7551062151 489169224 77850493456 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_58 : DagTree := DagTree.split p8_ent_56 85271524865 p8_ent_57

private noncomputable def p8_sub_59 : DagTree := DagTree.split p8_sub_55 85267404289 p8_sub_58

private noncomputable def p8_ent_60 : DagTree :=
  DagTree.entry 7685280256 354943424 77850485761 [(5, .toTable 3)]

private noncomputable def p8_ent_61 : DagTree :=
  DagTree.entry 2150891712 13959172096 85920325889 [(0, .toTable 3), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 3)]

private noncomputable def p8_sub_62 : DagTree := DagTree.split p8_ent_60 85535766017 p8_ent_61

private noncomputable def p8_ent_63 : DagTree :=
  DagTree.entry 2150908096 13959180288 85920350465 [(0, .toTable 3)]

private noncomputable def p8_ent_64 : DagTree :=
  DagTree.entry 2153046336 13961334912 85924643329 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 13978112128, next0 := 85941420546, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 13978112128, next0 := 85941420546, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 31141204096, next0 := 103104512514, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 31141204096, next0 := 103104512514, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 82680811648, next0 := 154644120066, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2153046337, opp0 := 82680811648, next0 := 154644120066, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_65 : DagTree :=
  DagTree.entry 2155086016 13959172097 85924520194 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171863232, opp0 := 13959172353, next0 := 85941297666, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171863232, opp0 := 13959172353, next0 := 85941297666, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 31139041281, next0 := 103104389634, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 31139041281, next0 := 103104389634, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 82678648833, next0 := 154643997186, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086272, opp0 := 82678648833, next0 := 154643997186, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_66 : DagTree := DagTree.split p8_ent_64 88077689665 p8_ent_65

private noncomputable def p8_sub_67 : DagTree := DagTree.split p8_ent_63 88071258561 p8_sub_66

private noncomputable def p8_sub_68 : DagTree := DagTree.split p8_sub_62 88071217601 p8_sub_67

private noncomputable def p8_sub_69 : DagTree := DagTree.split p8_sub_59 85401555607 p8_sub_68

noncomputable def p8_chunk_70 : DagTree := p8_sub_69

noncomputable def p8_node_71 : DagTree := DagTree.split p8_chunk_52 85267330562 p8_chunk_70

noncomputable def p8_node_72 : DagTree := DagTree.split p8_node_34 84903091434 p8_node_71

private noncomputable def p8_ent_73 : DagTree :=
  DagTree.entry 2155102400 13959180289 85924544770 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 13959180545, next0 := 85941322242, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 13959180545, next0 := 85941322242, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102656, opp0 := 31139049473, next0 := 103104414210, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155102656, opp0 := 31139049473, next0 := 103104414210, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102656, opp0 := 82678657025, next0 := 154644021762, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155102656, opp0 := 82678657025, next0 := 154644021762, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_74 : DagTree :=
  DagTree.entry 2155177024 13959205760 85924644865 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171954240, opp0 := 13959205761, next0 := 85941422082, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171954240, opp0 := 13959205761, next0 := 85941422082, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 13975982976, next0 := 85941422082, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 13975982976, next0 := 85941422082, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 31139074944, next0 := 103104514050, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 31139074944, next0 := 103104514050, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 82678682496, next0 := 154644121602, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155177025, opp0 := 82678682496, next0 := 154644121602, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_75 : DagTree := DagTree.split p8_ent_73 88079647170 p8_ent_74

private noncomputable def p8_ent_76 : DagTree :=
  DagTree.entry 2155159630 13975998593 85941420304 []

private noncomputable def p8_ent_77 : DagTree :=
  DagTree.entry 2166105363 13960745676 85937113120 [(4, .toTable 5)]

private noncomputable def p8_sub_78 : DagTree := DagTree.split p8_ent_76 88096579934 p8_ent_77

private noncomputable def p8_sub_79 : DagTree := DagTree.split p8_sub_75 88079821889 p8_sub_78

private noncomputable def p8_ent_80 : DagTree :=
  DagTree.entry 2167701696 13959196672 85937160449 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toTable 2)]

private noncomputable def p8_ent_81 : DagTree :=
  DagTree.entry 2169807169 13961351296 85941420546 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19349676353, opp0 := 13961351298, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 19349676353, opp0 := 13961351298, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_82 : DagTree := DagTree.split p8_ent_80 88104862145 p8_ent_81

private noncomputable def p8_ent_83 : DagTree :=
  DagTree.entry 2203845907 13960753868 85974861856 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p8_ent_84 : DagTree :=
  DagTree.entry 2203848979 13960750796 85974861856 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p8_sub_85 : DagTree := DagTree.split p8_ent_83 88178707763 p8_ent_84

private noncomputable def p8_sub_86 : DagTree := DagTree.split p8_sub_82 88111227715 p8_sub_85

private noncomputable def p8_sub_87 : DagTree := DagTree.split p8_sub_79 88103218483 p8_sub_86

noncomputable def p8_chunk_88 : DagTree := p8_sub_87

private noncomputable def p8_ent_89 : DagTree :=
  DagTree.entry 2186563719 14045159496 86041985296 [(1, .toTable 4)]

private noncomputable def p8_ent_90 : DagTree :=
  DagTree.entry 2234810560 13992751104 86037823745 []

private noncomputable def p8_sub_91 : DagTree := DagTree.split p8_ent_89 88228549015 p8_ent_90

private noncomputable def p8_ent_92 : DagTree :=
  DagTree.entry 2236907713 13994848256 86042018050 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p8_ent_93 : DagTree :=
  DagTree.entry 2236982341 13994840962 86042085384 []

private noncomputable def p8_sub_94 : DagTree := DagTree.split p8_ent_92 88278925763 p8_ent_93

private noncomputable def p8_sub_95 : DagTree := DagTree.split p8_sub_91 88272634305 p8_sub_94

private noncomputable def p8_ent_96 : DagTree :=
  DagTree.entry 2237403411 13994297036 86041962528 [(4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 31174166220, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 31174166220, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 82713773772, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 82713773772, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_97 : DagTree :=
  DagTree.entry 2255782080 13976039424 86042083585 [(6, .toTable 4)]

private noncomputable def p8_sub_98 : DagTree := DagTree.split p8_ent_96 88279365939 p8_ent_97

private noncomputable def p8_ent_99 : DagTree :=
  DagTree.entry 2266267841 13961359360 86037889282 [(4, .toTable 1)]

private noncomputable def p8_ent_100 : DagTree :=
  DagTree.entry 2266267845 13961359362 86037889288 [(4, .toTable 1)]

private noncomputable def p8_ent_101 : DagTree :=
  DagTree.entry 2266267861 13961359370 86037889312 [(4, .toTable 1)]

private noncomputable def p8_sub_102 : DagTree := DagTree.split p8_ent_100 88304157133 p8_ent_101

private noncomputable def p8_sub_103 : DagTree := DagTree.split p8_ent_99 88304157123 p8_sub_102

private noncomputable def p8_sub_104 : DagTree := DagTree.split p8_sub_98 88297865665 p8_sub_103

private noncomputable def p8_sub_105 : DagTree := DagTree.split p8_sub_95 88279067725 p8_sub_104

noncomputable def p8_chunk_106 : DagTree := p8_sub_105

noncomputable def p8_node_107 : DagTree := DagTree.split p8_chunk_88 88178710835 p8_chunk_106

private noncomputable def p8_ent_108 : DagTree :=
  DagTree.entry 2270462400 13961295360 86042019841 [(4, .toTable 4)]

private noncomputable def p8_ent_109 : DagTree :=
  DagTree.entry 2236907969 14129065984 86176236034 []

private noncomputable def p8_sub_110 : DagTree := DagTree.split p8_ent_108 88312482241 p8_ent_109

private noncomputable def p8_ent_111 : DagTree :=
  DagTree.entry 2237408531 14128517836 86176188448 []

private noncomputable def p8_ent_112 : DagTree :=
  DagTree.entry 2237411603 14128514764 86176188448 []

private noncomputable def p8_sub_113 : DagTree := DagTree.split p8_ent_111 88413596979 p8_ent_112

private noncomputable def p8_sub_114 : DagTree := DagTree.split p8_sub_110 88413144003 p8_sub_113

private noncomputable def p8_ent_115 : DagTree :=
  DagTree.entry 2266268097 14095577088 86172107266 []

private noncomputable def p8_ent_116 : DagTree :=
  DagTree.entry 2266268101 14095577090 86172107272 []

private noncomputable def p8_sub_117 : DagTree := DagTree.split p8_ent_115 88438375363 p8_ent_116

private noncomputable def p8_ent_118 : DagTree :=
  DagTree.entry 2266268117 14095577098 86172107296 []

private noncomputable def p8_ent_119 : DagTree :=
  DagTree.entry 2268365249 14093481472 86172108802 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2272559553, opp0 := 82812958208, next0 := 154895779842, footprint := 48, threats := ⟨3271557120, 532480, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2272559553, opp0 := 82812958208, next0 := 154895779842, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_120 : DagTree :=
  DagTree.entry 2320781447 14045159752 86176203280 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_121 : DagTree := DagTree.split p8_ent_119 88440474051 p8_ent_120

private noncomputable def p8_sub_122 : DagTree := DagTree.split p8_ent_118 88438375413 p8_sub_121

private noncomputable def p8_sub_123 : DagTree := DagTree.split p8_sub_117 88438375373 p8_sub_122

private noncomputable def p8_sub_124 : DagTree := DagTree.split p8_sub_114 88413600051 p8_sub_123

noncomputable def p8_chunk_125 : DagTree := p8_sub_124

private noncomputable def p8_ent_126 : DagTree :=
  DagTree.entry 2320781959 14045159768 86176203808 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2589217415, opp0 := 14045160792, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2589217415, opp0 := 14045160792, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 14313595224, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 14313595224, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 31225028952, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 31225028952, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 82764636504, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2320782983, opp0 := 82764636504, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_127 : DagTree :=
  DagTree.entry 2320781959 14045192520 86176236560 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_128 : DagTree := DagTree.split p8_ent_126 88496985767 p8_ent_127

private noncomputable def p8_ent_129 : DagTree :=
  DagTree.entry 2320814215 14045160264 86176236560 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_130 : DagTree :=
  DagTree.entry 2367422739 13994296012 86171980832 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_131 : DagTree := DagTree.split p8_ent_129 88497050775 p8_ent_130

private noncomputable def p8_sub_132 : DagTree := DagTree.split p8_sub_128 88497018519 p8_sub_131

private noncomputable def p8_ent_133 : DagTree :=
  DagTree.entry 2367423763 13994300108 86171985952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2635859219, opp0 := 13998494412, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2635859219, opp0 := 13998494412, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 14262735564, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 14262735564, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 31174169292, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 31174169292, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 82713776844, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 82713776844, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_134 : DagTree :=
  DagTree.entry 2367426835 13994297036 86171985952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2635862291, opp0 := 13998491340, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2635862291, opp0 := 13998491340, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 14262732492, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 14262732492, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 31174166220, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 31174166220, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 82713773772, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2371621139, opp0 := 82713773772, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_135 : DagTree := DagTree.split p8_ent_133 88539409715 p8_ent_134

private noncomputable def p8_ent_136 : DagTree :=
  DagTree.entry 2367426835 13998490316 86176179232 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2635862291, opp0 := 13998491340, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2635862291, opp0 := 13998491340, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 14266925772, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 14266925772, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31178359500, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31178359500, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 82717967052, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 82717967052, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_137 : DagTree :=
  DagTree.entry 2371125441 13994848258 86176235780 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 1))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p8_ent_138 : DagTree :=
  DagTree.entry 2320781463 14313595208 86444638752 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 31493464392, next0 := 103624508448, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 31493464392, next0 := 103624508448, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 83033071944, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 8, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 83033071944, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 8255447, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_139 : DagTree := DagTree.split p8_ent_137 88547361221 p8_ent_138

private noncomputable def p8_sub_140 : DagTree := DagTree.split p8_ent_136 88543606067 p8_sub_139

private noncomputable def p8_sub_141 : DagTree := DagTree.split p8_sub_135 88539412787 p8_sub_140

private noncomputable def p8_sub_142 : DagTree := DagTree.split p8_sub_132 88539403571 p8_sub_141

noncomputable def p8_chunk_143 : DagTree := p8_sub_142

noncomputable def p8_node_144 : DagTree := DagTree.split p8_chunk_125 88496984727 p8_chunk_143

noncomputable def p8_node_145 : DagTree := DagTree.split p8_node_107 88304157173 p8_node_144

noncomputable def p8_node_146 : DagTree := DagTree.split p8_node_72 88079606210 p8_node_145

private noncomputable def p8_ent_147 : DagTree :=
  DagTree.entry 2320781975 14313627976 86444672032 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320847511, opp0 := 14313629000, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2320847511, opp0 := 14313629000, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 14313693512, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 14313693512, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31493497160, next0 := 103624542240, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31493497160, next0 := 103624542240, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 83033104712, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 0, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 83033104712, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_148 : DagTree :=
  DagTree.entry 2320814231 14313595720 86444672032 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320879767, opp0 := 14313596744, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2320879767, opp0 := 14313596744, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_149 : DagTree := DagTree.split p8_ent_147 88765454007 p8_ent_148

private noncomputable def p8_ent_150 : DagTree :=
  DagTree.entry 2367423763 14262731468 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 14262735564, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 14262735564, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 14266925772, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 14266925772, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31442600652, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194432, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31442600652, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061023, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 82982208204, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 532608, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 82982208204, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7722847, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_151 : DagTree :=
  DagTree.entry 2538897856 14095513088 86444673025 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19718767040, opp0 := 14095578624, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 19718767040, opp0 := 14095578624, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2538963392, opp0 := 31275382272, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2538963392, opp0 := 31275382272, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p8_sub_152 : DagTree := DagTree.split p8_ent_150 88807841075 p8_ent_151

private noncomputable def p8_sub_153 : DagTree := DagTree.split p8_sub_149 88765486263 p8_sub_152

private noncomputable def p8_ent_154 : DagTree :=
  DagTree.entry 3222537088 12902203457 85935002626 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_155 : DagTree :=
  DagTree.entry 3222537088 12904300608 85937099777 [(1, .toTable 2)]

private noncomputable def p8_sub_156 : DagTree := DagTree.split p8_ent_154 89157539714 p8_ent_155

private noncomputable def p8_ent_157 : DagTree :=
  DagTree.entry 3222541184 12904301632 85937104897 [(0, .toTable 2), (2, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_158 : DagTree :=
  DagTree.entry 3222549376 12904301633 85937113090 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30084170817, next0 := 103116998658, footprint := 72, threats := ⟨206159216640, 0, 262144, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30084170817, next0 := 103116998658, footprint := 55, threats := ⟨3271569603, 8255455, 536771, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81623778369, next0 := 154656606210, footprint := 40, threats := ⟨3222011904, 786432, 262144, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81623778369, next0 := 154656606210, footprint := 87, threats := ⟨206208774339, 7469023, 536771, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_159 : DagTree := DagTree.split p8_ent_157 89159646081 p8_ent_158

private noncomputable def p8_sub_160 : DagTree := DagTree.split p8_sub_156 89159636865 p8_sub_159

private noncomputable def p8_sub_161 : DagTree := DagTree.split p8_sub_153 88983570881 p8_sub_160

noncomputable def p8_chunk_162 : DagTree := p8_sub_161

private noncomputable def p8_ent_163 : DagTree :=
  DagTree.entry 3222582144 12904318017 85937162242 [(4, .toTable 3)]

private noncomputable def p8_ent_164 : DagTree :=
  DagTree.entry 3224633732 12902203459 85937099272 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3228828036, opp0 := 81621680195, next0 := 154660770312, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3228828036, opp0 := 81621680195, next0 := 154660770312, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_165 : DagTree := DagTree.split p8_ent_163 89159744386 p8_ent_164

private noncomputable def p8_ent_166 : DagTree :=
  DagTree.entry 3222549376 12908495936 85941307393 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30088365120, next0 := 103121192961, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30088365120, next0 := 103121192961, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 33, threats := ⟨3221225475, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 81627972672, next0 := 154660800513, footprint := 94, threats := ⟨206209560768, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_167 : DagTree :=
  DagTree.entry 3222582144 12908512320 85941356545 [(4, .toMirror 5)]

private noncomputable def p8_sub_168 : DagTree := DagTree.split p8_ent_166 89163856769 p8_ent_167

private noncomputable def p8_sub_169 : DagTree := DagTree.split p8_sub_165 89161733004 p8_sub_168

private noncomputable def p8_ent_170 : DagTree :=
  DagTree.entry 3226734976 12904300609 85941297666 [(0, .toTable 1), (1, .toMirror 5), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 12904308801, next0 := 85941322242, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 12904308801, next0 := 85941322242, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p8_ent_171 : DagTree :=
  DagTree.entry 3226734976 12904301120 85941298177 [(0, .toMirror 5), (1, .toMirror 5), (2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 1), (6, .toMirror 5)]

private noncomputable def p8_sub_172 : DagTree := DagTree.split p8_ent_170 89168032642 p8_ent_171

private noncomputable def p8_ent_173 : DagTree :=
  DagTree.entry 3226735488 12904300611 85941298180 [(1, .toTable 0)]

private noncomputable def p8_ent_174 : DagTree :=
  DagTree.entry 3226735492 12904301635 85941299208 [(0, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_175 : DagTree :=
  DagTree.entry 3226739072 12904304704 85941305857 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 12904304705, next0 := 85941322242, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 12904304705, next0 := 85941322242, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 30084173888, next0 := 103121191425, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 30084173888, next0 := 103121191425, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 81623781440, next0 := 154660798977, footprint := 33, threats := ⟨3221225475, 524296, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3226755456, opp0 := 81623781440, next0 := 154660798977, footprint := 94, threats := ⟨206209560768, 7731159, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_176 : DagTree := DagTree.split p8_ent_174 89168034700 p8_ent_175

private noncomputable def p8_sub_177 : DagTree := DagTree.split p8_ent_173 89168033668 p8_sub_176

private noncomputable def p8_sub_178 : DagTree := DagTree.split p8_sub_172 89168033153 p8_sub_177

private noncomputable def p8_sub_179 : DagTree := DagTree.split p8_sub_169 89163938689 p8_sub_178

noncomputable def p8_chunk_180 : DagTree := p8_sub_179

noncomputable def p8_node_181 : DagTree := DagTree.split p8_chunk_162 89159662466 p8_chunk_180

private noncomputable def p8_ent_182 : DagTree :=
  DagTree.entry 3226739584 12904321088 85941322753 [(1, .toTable 2)]

private noncomputable def p8_ent_183 : DagTree :=
  DagTree.entry 3226772352 12904322112 85941356545 [(4, .toTable 4)]

private noncomputable def p8_sub_184 : DagTree := DagTree.split p8_ent_182 89168062337 p8_ent_183

private noncomputable def p8_ent_185 : DagTree :=
  DagTree.entry 3226776448 12904318019 85941356548 [(4, .toMirror 5)]

private noncomputable def p8_ent_186 : DagTree :=
  DagTree.entry 3222549376 12937856064 85970667521 [(0, .toTable 2), (2, .toMirror 5), (3, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 81)))]

private noncomputable def p8_sub_187 : DagTree := DagTree.split p8_ent_185 89168132996 p8_ent_186

private noncomputable def p8_sub_188 : DagTree := DagTree.split p8_sub_184 89168128897 p8_sub_187

private noncomputable def p8_ent_189 : DagTree :=
  DagTree.entry 3222565760 12937856065 85970683906 []

private noncomputable def p8_ent_190 : DagTree :=
  DagTree.entry 3222565760 12942050368 85974878209 []

private noncomputable def p8_sub_191 : DagTree := DagTree.split p8_ent_189 89193249666 p8_ent_190

private noncomputable def p8_ent_192 : DagTree :=
  DagTree.entry 3226735488 12937855041 85974852610 [(1, .toMirror 5)]

private noncomputable def p8_ent_193 : DagTree :=
  DagTree.entry 3226743684 12937856067 85974861832 []

private noncomputable def p8_ent_194 : DagTree :=
  DagTree.entry 3226776448 12937872449 85974910978 [(0, .toMirror 5)]

private noncomputable def p8_sub_195 : DagTree := DagTree.split p8_ent_193 89201605516 p8_ent_194

private noncomputable def p8_sub_196 : DagTree := DagTree.split p8_ent_192 89201588098 p8_sub_195

private noncomputable def p8_sub_197 : DagTree := DagTree.split p8_sub_191 89197443969 p8_sub_196

private noncomputable def p8_sub_198 : DagTree := DagTree.split p8_sub_188 89193216897 p8_sub_197

noncomputable def p8_chunk_199 : DagTree := p8_sub_198

private noncomputable def p8_ent_200 : DagTree :=
  DagTree.entry 3260289924 12904301643 85974853648 [(0, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_ent_201 : DagTree :=
  DagTree.entry 3260298116 12904301659 85974861856 []

private noncomputable def p8_sub_202 : DagTree := DagTree.split p8_ent_200 89235143572 p8_ent_201

private noncomputable def p8_ent_203 : DagTree :=
  DagTree.entry 3260289940 12971410507 86041962528 [(4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 30151279691, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 30151279691, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 81690887243, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 81690887243, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_204 : DagTree :=
  DagTree.entry 3289645442 12935757889 86035665412 [(0, .toTable 3), (1, .toTable 3), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 3), (4, .toTable 3), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p8_sub_205 : DagTree := DagTree.split p8_ent_203 89302252468 p8_ent_204

private noncomputable def p8_sub_206 : DagTree := DagTree.split p8_sub_202 89235159972 p8_sub_205

private noncomputable def p8_ent_207 : DagTree :=
  DagTree.entry 3289645468 12935758403 86035665952 [(1, .toTable 2), (3, .toTable 3), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_208 : DagTree :=
  DagTree.entry 3289645972 12935757899 86035665952 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_209 : DagTree := DagTree.split p8_ent_207 89325311420 p8_ent_208

private noncomputable def p8_ent_210 : DagTree :=
  DagTree.entry 3289649564 12935759427 86035671072 []

private noncomputable def p8_ent_211 : DagTree :=
  DagTree.entry 3289650572 12935758419 86035671072 []

private noncomputable def p8_ent_212 : DagTree :=
  DagTree.entry 3289650580 12935758411 86035671072 [(3, .toTable 4), (4, .toTable 3), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868308, opp0 := 81655235147, next0 := 154889365536, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868308, opp0 := 81655235147, next0 := 154889365536, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_213 : DagTree := DagTree.split p8_ent_211 89325321644 p8_ent_212

private noncomputable def p8_sub_214 : DagTree := DagTree.split p8_ent_210 89325320636 p8_sub_213

private noncomputable def p8_sub_215 : DagTree := DagTree.split p8_sub_209 89325311924 p8_sub_214

private noncomputable def p8_sub_216 : DagTree := DagTree.split p8_sub_206 89325310854 p8_sub_215

noncomputable def p8_chunk_217 : DagTree := p8_sub_216

noncomputable def p8_node_218 : DagTree := DagTree.split p8_chunk_199 89201687426 p8_chunk_217

noncomputable def p8_node_219 : DagTree := DagTree.split p8_node_181 89168044929 p8_node_218

private noncomputable def p8_ent_220 : DagTree :=
  DagTree.entry 3291742594 12935757893 86037762568 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 81655234629, next0 := 154761433608, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 81655234629, next0 := 154761433608, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_221 : DagTree :=
  DagTree.entry 3291742596 12935757891 86037762568 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936900, opp0 := 81655234627, next0 := 154761433608, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3295936900, opp0 := 81655234627, next0 := 154761433608, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_222 : DagTree := DagTree.split p8_ent_220 89329505162 p8_ent_221

private noncomputable def p8_ent_223 : DagTree :=
  DagTree.entry 3291742594 12935758401 86037763076 [(6, .toTable 3)]

private noncomputable def p8_ent_224 : DagTree :=
  DagTree.entry 3293839746 12937855041 86041956868 [(0, .toTable 4), (1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p8_sub_225 : DagTree := DagTree.split p8_ent_223 89329505670 p8_ent_224

private noncomputable def p8_sub_226 : DagTree := DagTree.split p8_sub_222 89329505164 p8_sub_225

private noncomputable def p8_ent_227 : DagTree :=
  DagTree.entry 3293839756 12937855043 86041956880 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_ent_228 : DagTree :=
  DagTree.entry 3293839772 12937855555 86041957408 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_229 : DagTree := DagTree.split p8_ent_227 89335796636 p8_ent_228

private noncomputable def p8_ent_230 : DagTree :=
  DagTree.entry 3293840268 12937855059 86041957408 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_231 : DagTree :=
  DagTree.entry 3293840276 12937855051 86041957408 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_232 : DagTree :=
  DagTree.entry 3293843840 12937855552 86041961473 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toMirror 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p8_sub_233 : DagTree := DagTree.split p8_ent_231 89335797684 p8_ent_232

private noncomputable def p8_sub_234 : DagTree := DagTree.split p8_ent_230 89335797676 p8_sub_233

private noncomputable def p8_sub_235 : DagTree := DagTree.split p8_sub_229 89335797180 p8_sub_234

private noncomputable def p8_sub_236 : DagTree := DagTree.split p8_sub_226 89335796614 p8_sub_235

noncomputable def p8_chunk_237 : DagTree := p8_sub_236

private noncomputable def p8_ent_238 : DagTree :=
  DagTree.entry 3293843868 12937856579 86041962528 []

private noncomputable def p8_ent_239 : DagTree :=
  DagTree.entry 3293844876 12937855571 86041962528 []

private noncomputable def p8_sub_240 : DagTree := DagTree.split p8_ent_238 89335806396 p8_ent_239

private noncomputable def p8_ent_241 : DagTree :=
  DagTree.entry 3293847936 12937859136 86041969153 [(2, .toTable 1)]

private noncomputable def p8_ent_242 : DagTree :=
  DagTree.entry 3293848448 12937875520 86041986049 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_sub_243 : DagTree := DagTree.split p8_ent_241 89335817089 p8_ent_242

private noncomputable def p8_sub_244 : DagTree := DagTree.split p8_sub_240 89335807404 p8_sub_243

private noncomputable def p8_ent_245 : DagTree :=
  DagTree.entry 3293881216 12937876544 86042019841 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3293946752, opp0 := 30117745728, next0 := 103221954561, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3293946752, opp0 := 30117745728, next0 := 103221954561, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_246 : DagTree :=
  DagTree.entry 3260298132 13105628235 86176188448 []

private noncomputable def p8_sub_247 : DagTree := DagTree.split p8_ent_245 89335901057 p8_ent_246

private noncomputable def p8_ent_248 : DagTree :=
  DagTree.entry 3289645468 13069975619 86169883168 [(1, .toTable 1), (3, .toTable 3), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_249 : DagTree :=
  DagTree.entry 3289646492 13069976131 86169884704 [(3, .toTable 3), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_250 : DagTree :=
  DagTree.entry 3291742594 13069975617 86171980292 [(6, .toTable 3)]

private noncomputable def p8_sub_251 : DagTree := DagTree.split p8_ent_249 89459531196 p8_ent_250

private noncomputable def p8_sub_252 : DagTree := DagTree.split p8_ent_248 89459528636 p8_sub_251

private noncomputable def p8_sub_253 : DagTree := DagTree.split p8_sub_247 89436486580 p8_sub_252

private noncomputable def p8_sub_254 : DagTree := DagTree.split p8_sub_244 89335834497 p8_sub_253

noncomputable def p8_chunk_255 : DagTree := p8_sub_254

noncomputable def p8_node_256 : DagTree := DagTree.split p8_chunk_237 89335805313 p8_chunk_255

private noncomputable def p8_ent_257 : DagTree :=
  DagTree.entry 3291747732 13069976139 86171985952 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295942036, opp0 := 81789452875, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3295942036, opp0 := 81789452875, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_258 : DagTree :=
  DagTree.entry 3293839772 13072072771 86176174624 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_259 : DagTree := DagTree.split p8_ent_257 89463733684 p8_ent_258

private noncomputable def p8_ent_260 : DagTree :=
  DagTree.entry 3293840258 13072072769 86176175108 [(1, .toTable 2)]

private noncomputable def p8_ent_261 : DagTree :=
  DagTree.entry 3293840796 13072073283 86176176160 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_sub_262 : DagTree := DagTree.split p8_ent_260 89470015366 p8_ent_261

private noncomputable def p8_sub_263 : DagTree := DagTree.split p8_sub_259 89470014396 p8_sub_262

private noncomputable def p8_ent_264 : DagTree :=
  DagTree.entry 3293844354 13072073793 86176180228 [(0, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_ent_265 : DagTree :=
  DagTree.entry 3293852546 13072073797 86176188424 []

private noncomputable def p8_sub_266 : DagTree := DagTree.split p8_ent_264 89470024582 p8_ent_265

private noncomputable def p8_ent_267 : DagTree :=
  DagTree.entry 3293946752 13072094272 86176303105 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20473815936, opp0 := 13340529728, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 20473815936, opp0 := 13340529728, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3562382208, opp0 := 30251963456, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3562382208, opp0 := 30251963456, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p8_ent_268 : DagTree :=
  DagTree.entry 3356758663 13004972352 86171993096 [(0, .toTable 0)]

private noncomputable def p8_ent_269 : DagTree :=
  DagTree.entry 3356758679 13004972360 86171993120 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_270 : DagTree := DagTree.split p8_ent_268 89528751759 p8_ent_269

private noncomputable def p8_sub_271 : DagTree := DagTree.split p8_ent_267 89470249857 p8_sub_270

private noncomputable def p8_sub_272 : DagTree := DagTree.split p8_sub_266 89470040970 p8_sub_271

private noncomputable def p8_sub_273 : DagTree := DagTree.split p8_sub_263 89470016956 p8_sub_272

noncomputable def p8_chunk_274 : DagTree := p8_sub_273

private noncomputable def p8_ent_275 : DagTree :=
  DagTree.entry 3356758683 13004972356 86171993120 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_276 : DagTree :=
  DagTree.entry 3356766849 13004964160 86171993090 [(5, .toTable 3)]

private noncomputable def p8_sub_277 : DagTree := DagTree.split p8_ent_275 89528751803 p8_ent_276

private noncomputable def p8_ent_278 : DagTree :=
  DagTree.entry 3356767104 13004964928 86171994113 [(5, .toTable 0)]

private noncomputable def p8_ent_279 : DagTree :=
  DagTree.entry 3356775063 13004973384 86172010528 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210519, opp0 := 13009167688, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210519, opp0 := 13009167688, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 13273408840, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 13273408840, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 30184842568, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 30184842568, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 81724450120, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969367, opp0 := 81724450120, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_280 : DagTree := DagTree.split p8_ent_278 89528761217 p8_ent_279

private noncomputable def p8_sub_281 : DagTree := DagTree.split p8_sub_277 89528759939 p8_sub_280

private noncomputable def p8_ent_282 : DagTree :=
  DagTree.entry 3356775067 13004973380 86172010528 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210523, opp0 := 13009167684, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210523, opp0 := 13009167684, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 13273408836, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 13273408836, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 30184842564, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 30184842564, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 81724450116, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969371, opp0 := 81724450116, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_283 : DagTree :=
  DagTree.entry 3356776075 13004972372 86172010528 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211531, opp0 := 13009166676, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211531, opp0 := 13009166676, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 13273407828, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 13273407828, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 30184841556, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 30184841556, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 81724449108, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360970379, opp0 := 81724449108, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_284 : DagTree := DagTree.split p8_ent_282 89528785595 p8_ent_283

private noncomputable def p8_ent_285 : DagTree :=
  DagTree.entry 3356776078 13004972369 86172010528 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211534, opp0 := 13009166673, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211534, opp0 := 13009166673, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 13273407825, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 13273407825, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 30184841553, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 30184841553, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 81724449105, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360970382, opp0 := 81724449105, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_286 : DagTree :=
  DagTree.entry 3356776086 13004972361 86172010528 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211542, opp0 := 13009166665, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211542, opp0 := 13009166665, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 13273407817, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 13273407817, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 30184841545, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 30184841545, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 81724449097, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360970390, opp0 := 81724449097, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_287 : DagTree :=
  DagTree.entry 3356774811 13005005380 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_288 : DagTree := DagTree.split p8_ent_286 89528786614 p8_ent_287

private noncomputable def p8_sub_289 : DagTree := DagTree.split p8_ent_285 89528786606 p8_sub_288

private noncomputable def p8_sub_290 : DagTree := DagTree.split p8_sub_284 89528786603 p8_sub_289

private noncomputable def p8_sub_291 : DagTree := DagTree.split p8_sub_281 89528785591 p8_sub_290

noncomputable def p8_chunk_292 : DagTree := p8_sub_291

noncomputable def p8_node_293 : DagTree := DagTree.split p8_chunk_274 89528751799 p8_chunk_292

noncomputable def p8_node_294 : DagTree := DagTree.split p8_node_256 89463722886 p8_node_293

noncomputable def p8_node_295 : DagTree := DagTree.split p8_node_219 89325321652 p8_node_294

noncomputable def p8_node_296 : DagTree := DagTree.split p8_node_146 88765420215 p8_node_295

private noncomputable def p8_ent_297 : DagTree :=
  DagTree.entry 3356775299 13005005888 86172043268 [(0, .toTable 0)]

private noncomputable def p8_ent_298 : DagTree :=
  DagTree.entry 3356775307 13005005892 86172043280 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_299 : DagTree := DagTree.split p8_ent_297 89528818567 p8_ent_298

private noncomputable def p8_ent_300 : DagTree :=
  DagTree.entry 3356775323 13005071428 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210779, opp0 := 13009265732, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210779, opp0 := 13009265732, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 13273506884, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 13273506884, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 30184940612, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 30184940612, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 81724548164, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 81724548164, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_301 : DagTree :=
  DagTree.entry 3356775835 13005070916 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211291, opp0 := 13009265220, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211291, opp0 := 13009265220, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 13273506372, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 13273506372, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 30184940100, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 30184940100, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 81724547652, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 81724547652, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_302 : DagTree := DagTree.split p8_ent_300 89528884155 p8_ent_301

private noncomputable def p8_sub_303 : DagTree := DagTree.split p8_sub_299 89528818587 p8_sub_302

private noncomputable def p8_ent_304 : DagTree :=
  DagTree.entry 3356840347 13005006404 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625275803, opp0 := 13009200708, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625275803, opp0 := 13009200708, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 13273441860, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 13273441860, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 30184875588, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 30184875588, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 81724483140, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034651, opp0 := 81724483140, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_305 : DagTree :=
  DagTree.entry 3356840599 13005006152 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276055, opp0 := 13009200456, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276055, opp0 := 13009200456, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 13273441608, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 13273441608, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 30184875336, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 30184875336, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 81724482888, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034903, opp0 := 81724482888, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_306 : DagTree := DagTree.split p8_ent_304 89528949179 p8_ent_305

private noncomputable def p8_ent_307 : DagTree :=
  DagTree.entry 3356840603 13005006148 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276059, opp0 := 13009200452, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276059, opp0 := 13009200452, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 13273441604, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 13273441604, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 30184875332, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 30184875332, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 81724482884, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034907, opp0 := 81724482884, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_308 : DagTree :=
  DagTree.entry 3356840843 13005005908 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276299, opp0 := 13009200212, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276299, opp0 := 13009200212, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 13273441364, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 13273441364, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 30184875092, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 30184875092, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 81724482644, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035147, opp0 := 81724482644, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_309 : DagTree := DagTree.split p8_ent_307 89528949435 p8_ent_308

private noncomputable def p8_sub_310 : DagTree := DagTree.split p8_sub_306 89528949431 p8_sub_309

private noncomputable def p8_sub_311 : DagTree := DagTree.split p8_sub_303 89528884667 p8_sub_310

noncomputable def p8_chunk_312 : DagTree := p8_sub_311

private noncomputable def p8_ent_313 : DagTree :=
  DagTree.entry 3356840858 13005005893 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276314, opp0 := 13009200197, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276314, opp0 := 13009200197, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 13273441349, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 13273441349, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 30184875077, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 30184875077, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 81724482629, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035162, opp0 := 81724482629, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_314 : DagTree :=
  DagTree.entry 3356841355 13005005396 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276811, opp0 := 13009199700, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276811, opp0 := 13009199700, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 13273440852, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 13273440852, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 30184874580, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 30184874580, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 81724482132, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035659, opp0 := 81724482132, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_315 : DagTree := DagTree.split p8_ent_313 89528949690 p8_ent_314

private noncomputable def p8_ent_316 : DagTree :=
  DagTree.entry 3356841611 13005005140 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625277067, opp0 := 13009199444, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625277067, opp0 := 13009199444, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 13273440596, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 13273440596, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 30184874324, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 30184874324, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 81724481876, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035915, opp0 := 81724481876, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_317 : DagTree :=
  DagTree.entry 3356841614 13005005137 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625277070, opp0 := 13009199441, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625277070, opp0 := 13009199441, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 13273440593, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 13273440593, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 30184874321, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 30184874321, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 81724481873, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035918, opp0 := 81724481873, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_318 : DagTree := DagTree.split p8_ent_316 89528950443 p8_ent_317

private noncomputable def p8_sub_319 : DagTree := DagTree.split p8_sub_315 89528950187 p8_sub_318

private noncomputable def p8_ent_320 : DagTree :=
  DagTree.entry 3356841622 13005005129 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625277078, opp0 := 13009199433, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625277078, opp0 := 13009199433, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_321 : DagTree :=
  DagTree.entry 3356759703 13009166664 86176188448 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625195159, opp0 := 13009183048, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625195159, opp0 := 13009183048, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 13277602120, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 13277602120, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30189035848, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30189035848, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 81728643400, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 81728643400, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_322 : DagTree := DagTree.split p8_ent_320 89528950454 p8_ent_321

private noncomputable def p8_ent_323 : DagTree :=
  DagTree.entry 3356759707 13009166660 86176188448 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625195163, opp0 := 13009183044, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625195163, opp0 := 13009183044, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 13277602116, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 13277602116, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30189035844, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30189035844, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 81728643396, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 81728643396, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_324 : DagTree :=
  DagTree.entry 3356775323 13009200196 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210779, opp0 := 13009265732, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210779, opp0 := 13009265732, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 13277635652, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 13277635652, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30189069380, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30189069380, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 81728676932, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 81728676932, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_325 : DagTree :=
  DagTree.entry 3356775835 13009199684 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211291, opp0 := 13009265220, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211291, opp0 := 13009265220, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 13277635140, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 13277635140, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30189068868, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30189068868, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 81728676420, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 81728676420, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_326 : DagTree := DagTree.split p8_ent_324 89533012923 p8_ent_325

private noncomputable def p8_sub_327 : DagTree := DagTree.split p8_ent_323 89532948155 p8_sub_326

private noncomputable def p8_sub_328 : DagTree := DagTree.split p8_sub_322 89532948151 p8_sub_327

private noncomputable def p8_sub_329 : DagTree := DagTree.split p8_sub_319 89528950446 p8_sub_328

noncomputable def p8_chunk_330 : DagTree := p8_sub_329

noncomputable def p8_node_331 : DagTree := DagTree.split p8_chunk_312 89528949675 p8_chunk_330

private noncomputable def p8_ent_332 : DagTree :=
  DagTree.entry 3390328838 12971450369 86172041288 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_333 : DagTree :=
  DagTree.entry 3390328854 12971450377 86172041312 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_334 : DagTree := DagTree.split p8_ent_332 89562370126 p8_ent_333

private noncomputable def p8_ent_335 : DagTree :=
  DagTree.entry 3390328858 12971450373 86172041312 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_336 : DagTree :=
  DagTree.entry 3390328846 12971450433 86172041360 [(0, .toTable 1)]

private noncomputable def p8_sub_337 : DagTree := DagTree.split p8_ent_335 89562370170 p8_ent_336

private noncomputable def p8_sub_338 : DagTree := DagTree.split p8_sub_334 89562370166 p8_sub_337

private noncomputable def p8_ent_339 : DagTree :=
  DagTree.entry 3390328974 12971450449 86172041504 [(1, .toTable 1)]

private noncomputable def p8_ent_340 : DagTree :=
  DagTree.entry 3390328982 12971450441 86172041504 [(1, .toTable 1)]

private noncomputable def p8_sub_341 : DagTree := DagTree.split p8_ent_339 89562370478 p8_ent_340

private noncomputable def p8_ent_342 : DagTree :=
  DagTree.entry 3390328986 12971450437 86172041504 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_343 : DagTree :=
  DagTree.entry 3390329034 12971450389 86172041504 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_344 : DagTree :=
  DagTree.entry 3390329216 12971450432 86172041729 [(0, .toTable 0), (1, .toTable 3), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_345 : DagTree := DagTree.split p8_ent_343 89562370538 p8_ent_344

private noncomputable def p8_sub_346 : DagTree := DagTree.split p8_ent_342 89562370490 p8_sub_345

private noncomputable def p8_sub_347 : DagTree := DagTree.split p8_sub_341 89562370486 p8_sub_346

private noncomputable def p8_sub_348 : DagTree := DagTree.split p8_sub_338 89562370206 p8_sub_347

noncomputable def p8_chunk_349 : DagTree := p8_sub_348

private noncomputable def p8_ent_350 : DagTree :=
  DagTree.entry 3390329218 12971450433 86172041732 [(0, .toTable 1)]

private noncomputable def p8_ent_351 : DagTree :=
  DagTree.entry 3390329242 12971450949 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_352 : DagTree := DagTree.split p8_ent_350 89562370950 p8_ent_351

private noncomputable def p8_ent_353 : DagTree :=
  DagTree.entry 3390329486 12971450705 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_354 : DagTree :=
  DagTree.entry 3390329494 12971450697 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_355 : DagTree := DagTree.split p8_ent_353 89562371758 p8_ent_354

private noncomputable def p8_sub_356 : DagTree := DagTree.split p8_sub_352 89562371514 p8_sub_355

private noncomputable def p8_ent_357 : DagTree :=
  DagTree.entry 3390329498 12971450693 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_358 : DagTree :=
  DagTree.entry 3390329546 12971450645 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_359 : DagTree := DagTree.split p8_ent_357 89562371770 p8_ent_358

private noncomputable def p8_ent_360 : DagTree :=
  DagTree.entry 3390329674 12971450517 86172042272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_361 : DagTree :=
  DagTree.entry 3390329730 12971450437 86172042248 [(1, .toTable 0)]

private noncomputable def p8_ent_362 : DagTree :=
  DagTree.entry 3390329738 12971451461 86172043280 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_363 : DagTree := DagTree.split p8_ent_361 89562371978 p8_ent_362

private noncomputable def p8_sub_364 : DagTree := DagTree.split p8_ent_360 89562371946 p8_sub_363

private noncomputable def p8_sub_365 : DagTree := DagTree.split p8_sub_359 89562371818 p8_sub_364

private noncomputable def p8_sub_366 : DagTree := DagTree.split p8_sub_356 89562371766 p8_sub_365

noncomputable def p8_chunk_367 : DagTree := p8_sub_366

noncomputable def p8_node_368 : DagTree := DagTree.split p8_chunk_349 89562370945 p8_chunk_367

noncomputable def p8_node_369 : DagTree := DagTree.split p8_node_331 89533013435 p8_node_368

private noncomputable def p8_ent_370 : DagTree :=
  DagTree.entry 3390328846 12971515905 86172106832 [(0, .toTable 1)]

private noncomputable def p8_ent_371 : DagTree :=
  DagTree.entry 3390328910 12971515921 86172106912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764366, opp0 := 12975710225, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764366, opp0 := 12975710225, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 13239951377, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 13239951377, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 30151385105, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 30151385105, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 81690992657, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 81690992657, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_372 : DagTree := DagTree.split p8_ent_370 89562435678 p8_ent_371

private noncomputable def p8_ent_373 : DagTree :=
  DagTree.entry 3390328918 12971515913 86172106912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764374, opp0 := 12975710217, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764374, opp0 := 12975710217, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 13239951369, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 13239951369, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 30151385097, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 30151385097, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 81690992649, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 81690992649, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_374 : DagTree :=
  DagTree.entry 3390328922 12971515909 86172106912 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764378, opp0 := 12975710213, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764378, opp0 := 12975710213, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 13239951365, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 13239951365, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 30151385093, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 30151385093, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 81690992645, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2663040, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 81690992645, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_375 : DagTree := DagTree.split p8_ent_373 89562435830 p8_ent_374

private noncomputable def p8_sub_376 : DagTree := DagTree.split p8_sub_372 89562435822 p8_sub_375

private noncomputable def p8_ent_377 : DagTree :=
  DagTree.entry 3390329178 12971516037 86172107296 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764634, opp0 := 12975710341, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764634, opp0 := 12975710341, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 13239951493, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 13239951493, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 30151385221, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 30151385221, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 81690992773, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2663040, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 81690992773, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_378 : DagTree :=
  DagTree.entry 3390329217 12971515968 86172107266 [(1, .toTable 0), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764673, opp0 := 12975710272, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764673, opp0 := 12975710272, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 13239951424, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 13239951424, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 30151385152, next0 := 103356170754, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 30151385152, next0 := 103356170754, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 81690992704, next0 := 154895778306, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 81690992704, next0 := 154895778306, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_379 : DagTree := DagTree.split p8_ent_377 89562436474 p8_ent_378

private noncomputable def p8_ent_380 : DagTree :=
  DagTree.entry 3390329242 12971515973 86172107296 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764698, opp0 := 12975710277, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764698, opp0 := 12975710277, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 13239951429, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 13239951429, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 30151385157, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 30151385157, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 81690992709, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 81690992709, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_381 : DagTree :=
  DagTree.entry 3390329290 12971515925 86172107296 [(1, .toTable 1)]

private noncomputable def p8_ent_382 : DagTree :=
  DagTree.entry 3390329219 12971516480 86172107780 [(0, .toTable 0)]

private noncomputable def p8_sub_383 : DagTree := DagTree.split p8_ent_381 89562436586 p8_ent_382

private noncomputable def p8_sub_384 : DagTree := DagTree.split p8_ent_380 89562436538 p8_sub_383

private noncomputable def p8_sub_385 : DagTree := DagTree.split p8_sub_379 89562436483 p8_sub_384

private noncomputable def p8_sub_386 : DagTree := DagTree.split p8_sub_376 89562435834 p8_sub_385

noncomputable def p8_chunk_387 : DagTree := p8_sub_386

private noncomputable def p8_ent_388 : DagTree :=
  DagTree.entry 3390329227 12971516484 86172107792 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_389 : DagTree :=
  DagTree.entry 3390329243 12971517508 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 12975711812, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 12975711812, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 13239952964, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 13239952964, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 81690994244, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 81690994244, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_390 : DagTree := DagTree.split p8_ent_388 89562437019 p8_ent_389

private noncomputable def p8_ent_391 : DagTree :=
  DagTree.entry 3390329754 12971516997 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765210, opp0 := 12975711301, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765210, opp0 := 12975711301, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 13239952453, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 13239952453, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 30151386181, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 30151386181, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 81690993733, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 81690993733, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_392 : DagTree :=
  DagTree.entry 3390330202 12971516549 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765658, opp0 := 12975710853, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765658, opp0 := 12975710853, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 13239952005, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 13239952005, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 30151385733, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 30151385733, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 81690993285, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2663040, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 81690993285, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_393 : DagTree := DagTree.split p8_ent_391 89562438586 p8_ent_392

private noncomputable def p8_sub_394 : DagTree := DagTree.split p8_sub_390 89562438075 p8_sub_393

private noncomputable def p8_ent_395 : DagTree :=
  DagTree.entry 3390330251 12971516500 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30151385684, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30151385684, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 81690993236, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 81690993236, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_396 : DagTree :=
  DagTree.entry 3390330266 12971516485 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765722, opp0 := 12975710789, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765722, opp0 := 12975710789, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 13239951941, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 13239951941, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 30151385669, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 30151385669, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 81690993221, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 81690993221, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_397 : DagTree := DagTree.split p8_ent_395 89562439083 p8_ent_396

private noncomputable def p8_ent_398 : DagTree :=
  DagTree.entry 3390330314 12971516437 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765770, opp0 := 12975710741, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765770, opp0 := 12975710741, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 13239951893, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 13239951893, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 30151385621, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 30151385621, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 81690993173, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 81690993173, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_399 : DagTree :=
  DagTree.entry 3390330510 12971516241 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765966, opp0 := 12975710545, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765966, opp0 := 12975710545, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 13239951697, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 13239951697, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 30151385425, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 30151385425, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 81690992977, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 81690992977, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_400 : DagTree :=
  DagTree.entry 3390330518 12971516233 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765974, opp0 := 12975710537, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765974, opp0 := 12975710537, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 13239951689, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 13239951689, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 30151385417, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 30151385417, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 81690992969, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 81690992969, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_401 : DagTree := DagTree.split p8_ent_399 89562439342 p8_ent_400

private noncomputable def p8_sub_402 : DagTree := DagTree.split p8_ent_398 89562439146 p8_sub_401

private noncomputable def p8_sub_403 : DagTree := DagTree.split p8_sub_397 89562439098 p8_sub_402

private noncomputable def p8_sub_404 : DagTree := DagTree.split p8_sub_394 89562439034 p8_sub_403

noncomputable def p8_chunk_405 : DagTree := p8_sub_404

noncomputable def p8_node_406 : DagTree := DagTree.split p8_chunk_387 89562436999 p8_chunk_405

private noncomputable def p8_ent_407 : DagTree :=
  DagTree.entry 3390330522 12971516229 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765978, opp0 := 12975710533, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765978, opp0 := 12975710533, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 13239951685, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 13239951685, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 30151385413, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 30151385413, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 81690992965, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 81690992965, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_408 : DagTree :=
  DagTree.entry 3390330570 12971516181 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658766026, opp0 := 12975710485, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658766026, opp0 := 12975710485, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 13239951637, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 13239951637, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 30151385365, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 30151385365, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 81690992917, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 81690992917, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_409 : DagTree := DagTree.split p8_ent_407 89562439354 p8_ent_408

private noncomputable def p8_ent_410 : DagTree :=
  DagTree.entry 3390330698 12971516053 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658766154, opp0 := 12975710357, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658766154, opp0 := 12975710357, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 13239951509, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 13239951509, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 30151385237, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 30151385237, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 81690992789, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 81690992789, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_411 : DagTree :=
  DagTree.entry 3390394778 12971451973 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830234, opp0 := 12975646277, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830234, opp0 := 12975646277, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 13239887429, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 13239887429, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 30151321157, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 30151321157, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 81690928709, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589082, opp0 := 81690928709, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_412 : DagTree := DagTree.split p8_ent_410 89562439530 p8_ent_411

private noncomputable def p8_sub_413 : DagTree := DagTree.split p8_sub_409 89562439402 p8_sub_412

private noncomputable def p8_ent_414 : DagTree :=
  DagTree.entry 3390395022 12971451729 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830478, opp0 := 12975646033, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830478, opp0 := 12975646033, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 13239887185, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 13239887185, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 30151320913, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 30151320913, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 81690928465, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589326, opp0 := 81690928465, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_415 : DagTree :=
  DagTree.entry 3390395030 12971451721 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830486, opp0 := 12975646025, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830486, opp0 := 12975646025, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 13239887177, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 13239887177, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 30151320905, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 30151320905, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 81690928457, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589334, opp0 := 81690928457, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_416 : DagTree := DagTree.split p8_ent_414 89562503854 p8_ent_415

private noncomputable def p8_ent_417 : DagTree :=
  DagTree.entry 3390395034 12971451717 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830490, opp0 := 12975646021, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830490, opp0 := 12975646021, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 13239887173, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 13239887173, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 30151320901, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 30151320901, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 81690928453, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589338, opp0 := 81690928453, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_418 : DagTree :=
  DagTree.entry 3390395082 12971451669 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830538, opp0 := 12975645973, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830538, opp0 := 12975645973, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 13239887125, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 13239887125, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 30151320853, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 30151320853, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 81690928405, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589386, opp0 := 81690928405, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_419 : DagTree :=
  DagTree.entry 3390395210 12971451541 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830666, opp0 := 12975645845, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830666, opp0 := 12975645845, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 13239886997, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 13239886997, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 30151320725, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 30151320725, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 81690928277, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589514, opp0 := 81690928277, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_420 : DagTree := DagTree.split p8_ent_418 89562503914 p8_ent_419

private noncomputable def p8_sub_421 : DagTree := DagTree.split p8_ent_417 89562503866 p8_sub_420

private noncomputable def p8_sub_422 : DagTree := DagTree.split p8_sub_416 89562503862 p8_sub_421

private noncomputable def p8_sub_423 : DagTree := DagTree.split p8_sub_413 89562503610 p8_sub_422

noncomputable def p8_chunk_424 : DagTree := p8_sub_423

private noncomputable def p8_ent_425 : DagTree :=
  DagTree.entry 3390395274 12971451477 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658830730, opp0 := 12975645781, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658830730, opp0 := 12975645781, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 13239886933, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 13239886933, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 30151320661, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 30151320661, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 81690928213, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394589578, opp0 := 81690928213, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_426 : DagTree :=
  DagTree.entry 3390395722 12971451029 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658831178, opp0 := 12975645333, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658831178, opp0 := 12975645333, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 13239886485, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 13239886485, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 30151320213, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 30151320213, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 81690927765, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2663040, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394590026, opp0 := 81690927765, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_427 : DagTree := DagTree.split p8_ent_425 89562504106 p8_ent_426

private noncomputable def p8_ent_428 : DagTree :=
  DagTree.entry 3390395786 12971450965 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658831242, opp0 := 12975645269, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658831242, opp0 := 12975645269, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 13239886421, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 13239886421, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 30151320149, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 30151320149, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 81690927701, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3394590090, opp0 := 81690927701, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_429 : DagTree :=
  DagTree.entry 3390328902 12975644673 86176235656 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764358, opp0 := 12975710209, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764358, opp0 := 12975710209, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 13244080129, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 13244080129, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 30155513857, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 30155513857, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 81695121409, next0 := 154895777928, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 81695121409, next0 := 154895777928, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_430 : DagTree := DagTree.split p8_ent_428 89562504618 p8_ent_429

private noncomputable def p8_sub_431 : DagTree := DagTree.split p8_sub_427 89562504554 p8_sub_430

private noncomputable def p8_ent_432 : DagTree :=
  DagTree.entry 3390328918 12975644681 86176235680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764374, opp0 := 12975710217, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764374, opp0 := 12975710217, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 13244080137, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 13244080137, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30155513865, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30155513865, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 81695121417, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 81695121417, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_433 : DagTree :=
  DagTree.entry 3390328922 12975644677 86176235680 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764378, opp0 := 12975710213, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764378, opp0 := 12975710213, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 13244080133, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 13244080133, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30155513861, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30155513861, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 81695121413, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 81695121413, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_434 : DagTree := DagTree.split p8_ent_432 89566564598 p8_ent_433

private noncomputable def p8_ent_435 : DagTree :=
  DagTree.entry 3390329178 12975644805 86176236064 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764634, opp0 := 12975710341, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764634, opp0 := 12975710341, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 13244080261, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 13244080261, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30155513989, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30155513989, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 81695121541, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 81695121541, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_436 : DagTree :=
  DagTree.entry 3390329217 12975644736 86176236034 [(1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764673, opp0 := 12975710272, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764673, opp0 := 12975710272, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 13244080192, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 13244080192, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30155513920, next0 := 103356170754, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30155513920, next0 := 103356170754, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 81695121472, next0 := 154895778306, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 81695121472, next0 := 154895778306, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_437 : DagTree :=
  DagTree.entry 3390329242 12975644741 86176236064 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764698, opp0 := 12975710277, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764698, opp0 := 12975710277, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 13244080197, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 13244080197, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30155513925, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30155513925, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 81695121477, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 81695121477, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_438 : DagTree := DagTree.split p8_ent_436 89566565251 p8_ent_437

private noncomputable def p8_sub_439 : DagTree := DagTree.split p8_ent_435 89566565242 p8_sub_438

private noncomputable def p8_sub_440 : DagTree := DagTree.split p8_sub_434 89566564602 p8_sub_439

private noncomputable def p8_sub_441 : DagTree := DagTree.split p8_sub_431 89566564558 p8_sub_440

noncomputable def p8_chunk_442 : DagTree := p8_sub_441

noncomputable def p8_node_443 : DagTree := DagTree.split p8_chunk_424 89562504042 p8_chunk_442

noncomputable def p8_node_444 : DagTree := DagTree.split p8_node_406 89562439350 p8_node_443

noncomputable def p8_node_445 : DagTree := DagTree.split p8_node_369 89562373018 p8_node_444

private noncomputable def p8_ent_446 : DagTree :=
  DagTree.entry 3390329290 12975644693 86176236064 [(1, .toTable 1)]

private noncomputable def p8_ent_447 : DagTree :=
  DagTree.entry 3390329219 12975645248 86176236548 [(0, .toTable 0)]

private noncomputable def p8_sub_448 : DagTree := DagTree.split p8_ent_446 89566565354 p8_ent_447

private noncomputable def p8_ent_449 : DagTree :=
  DagTree.entry 3390329227 12975645252 86176236560 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_450 : DagTree :=
  DagTree.entry 3390329243 12975646276 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 12975711812, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 12975711812, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 13244081732, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 13244081732, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 81695123012, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 81695123012, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_451 : DagTree := DagTree.split p8_ent_449 89566565787 p8_ent_450

private noncomputable def p8_sub_452 : DagTree := DagTree.split p8_sub_448 89566565767 p8_sub_451

private noncomputable def p8_ent_453 : DagTree :=
  DagTree.entry 3390329754 12975645765 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765210, opp0 := 12975711301, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765210, opp0 := 12975711301, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 13244081221, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 13244081221, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30155514949, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30155514949, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 81695122501, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 81695122501, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_454 : DagTree :=
  DagTree.entry 3390330202 12975645317 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765658, opp0 := 12975710853, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765658, opp0 := 12975710853, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 13244080773, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 13244080773, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30155514501, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30155514501, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 81695122053, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 81695122053, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_455 : DagTree := DagTree.split p8_ent_453 89566567354 p8_ent_454

private noncomputable def p8_ent_456 : DagTree :=
  DagTree.entry 3390330251 12975645268 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30155514452, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30155514452, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 81695122004, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 81695122004, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_457 : DagTree :=
  DagTree.entry 3390330266 12975645253 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765722, opp0 := 12975710789, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765722, opp0 := 12975710789, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 13244080709, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 13244080709, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30155514437, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30155514437, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 81695121989, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 81695121989, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_458 : DagTree := DagTree.split p8_ent_456 89566567851 p8_ent_457

private noncomputable def p8_sub_459 : DagTree := DagTree.split p8_sub_455 89566567802 p8_sub_458

private noncomputable def p8_sub_460 : DagTree := DagTree.split p8_sub_452 89566566843 p8_sub_459

noncomputable def p8_chunk_461 : DagTree := p8_sub_460

private noncomputable def p8_ent_462 : DagTree :=
  DagTree.entry 3390330314 12975645205 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765770, opp0 := 12975710741, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765770, opp0 := 12975710741, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 13244080661, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 13244080661, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30155514389, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30155514389, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 81695121941, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 81695121941, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_463 : DagTree :=
  DagTree.entry 3390330510 12975645009 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765966, opp0 := 12975710545, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765966, opp0 := 12975710545, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 13244080465, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 13244080465, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30155514193, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30155514193, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 81695121745, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 81695121745, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_464 : DagTree := DagTree.split p8_ent_462 89566567914 p8_ent_463

private noncomputable def p8_ent_465 : DagTree :=
  DagTree.entry 3390330518 12975645001 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765974, opp0 := 12975710537, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765974, opp0 := 12975710537, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 13244080457, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 13244080457, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30155514185, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30155514185, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 81695121737, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 81695121737, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_466 : DagTree :=
  DagTree.entry 3390330522 12975644997 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765978, opp0 := 12975710533, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765978, opp0 := 12975710533, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 13244080453, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 13244080453, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30155514181, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30155514181, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 81695121733, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 81695121733, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_467 : DagTree := DagTree.split p8_ent_465 89566568118 p8_ent_466

private noncomputable def p8_sub_468 : DagTree := DagTree.split p8_sub_464 89566568110 p8_sub_467

private noncomputable def p8_ent_469 : DagTree :=
  DagTree.entry 3390330570 12975644949 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658766026, opp0 := 12975710485, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658766026, opp0 := 12975710485, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 13244080405, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 13244080405, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30155514133, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30155514133, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 81695121685, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 81695121685, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_470 : DagTree :=
  DagTree.entry 3390330698 12975644821 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658766154, opp0 := 12975710357, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658766154, opp0 := 12975710357, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 13244080277, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 13244080277, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30155514005, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30155514005, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 81695121557, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 81695121557, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_471 : DagTree := DagTree.split p8_ent_469 89566568170 p8_ent_470

private noncomputable def p8_ent_472 : DagTree :=
  DagTree.entry 3390330251 12975710788 86176303120 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 12975710804, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 30155579972, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3658765707, opp0 := 30155579972, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81695187524, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2728448, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81695187524, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5527007, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_473 : DagTree :=
  DagTree.entry 3394507392 12971417920 86176187393 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_474 : DagTree :=
  DagTree.entry 3394523143 12971450456 86176235680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3662958599, opp0 := 12971515992, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3662958599, opp0 := 12971515992, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394588679, opp0 := 13239885912, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394588679, opp0 := 13239885912, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394588679, opp0 := 30151319640, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394588679, opp0 := 30151319640, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_475 : DagTree := DagTree.split p8_ent_473 89570694785 p8_ent_474

private noncomputable def p8_sub_476 : DagTree := DagTree.split p8_ent_472 89566633371 p8_sub_475

private noncomputable def p8_sub_477 : DagTree := DagTree.split p8_sub_471 89566568298 p8_sub_476

private noncomputable def p8_sub_478 : DagTree := DagTree.split p8_sub_468 89566568122 p8_sub_477

noncomputable def p8_chunk_479 : DagTree := p8_sub_478

noncomputable def p8_node_480 : DagTree := DagTree.split p8_chunk_461 89566567866 p8_chunk_479

private noncomputable def p8_ent_481 : DagTree :=
  DagTree.entry 3394523520 12971450944 86176236545 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_482 : DagTree :=
  DagTree.entry 3394531840 12971442624 86176236545 [(5, .toExpr 6 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_483 : DagTree := DagTree.split p8_ent_481 89570760065 p8_ent_482

private noncomputable def p8_ent_484 : DagTree :=
  DagTree.entry 3423863168 12937855040 86171980289 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_485 : DagTree :=
  DagTree.entry 3423863170 12937855041 86171980292 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_486 : DagTree := DagTree.split p8_ent_484 89595843457 p8_ent_485

private noncomputable def p8_sub_487 : DagTree := DagTree.split p8_sub_483 89570768385 p8_sub_486

private noncomputable def p8_ent_488 : DagTree :=
  DagTree.entry 3423863178 12937855045 86171980304 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_489 : DagTree :=
  DagTree.entry 3423863169 12937855552 86171980802 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_490 : DagTree := DagTree.split p8_ent_488 89595843482 p8_ent_489

private noncomputable def p8_ent_491 : DagTree :=
  DagTree.entry 3423863173 12937855554 86171980808 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_492 : DagTree :=
  DagTree.entry 3423863174 12937855553 86171980808 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_493 : DagTree :=
  DagTree.entry 3423863189 12937855562 86171980832 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_494 : DagTree := DagTree.split p8_ent_492 89595843982 p8_ent_493

private noncomputable def p8_sub_495 : DagTree := DagTree.split p8_ent_491 89595843981 p8_sub_494

private noncomputable def p8_sub_496 : DagTree := DagTree.split p8_sub_490 89595843971 p8_sub_495

private noncomputable def p8_sub_497 : DagTree := DagTree.split p8_sub_487 89595843462 p8_sub_496

noncomputable def p8_chunk_498 : DagTree := p8_sub_497

private noncomputable def p8_ent_499 : DagTree :=
  DagTree.entry 3423863190 12937855561 86171980832 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_500 : DagTree :=
  DagTree.entry 3423863194 12937855557 86171980832 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_501 : DagTree := DagTree.split p8_ent_499 89595844022 p8_ent_500

private noncomputable def p8_ent_502 : DagTree :=
  DagTree.entry 3423863690 12937855061 86171980832 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_503 : DagTree :=
  DagTree.entry 3423863171 12937856576 86171981828 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_504 : DagTree := DagTree.split p8_ent_502 89595844522 p8_ent_503

private noncomputable def p8_sub_505 : DagTree := DagTree.split p8_sub_501 89595844026 p8_sub_504

private noncomputable def p8_ent_506 : DagTree :=
  DagTree.entry 3423863179 12937856580 86171981840 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_507 : DagTree :=
  DagTree.entry 3423863181 12937856578 86171981840 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_508 : DagTree := DagTree.split p8_ent_506 89595845019 p8_ent_507

private noncomputable def p8_ent_509 : DagTree :=
  DagTree.entry 3423863182 12937856577 86171981840 [(0, .toTable 2)]

private noncomputable def p8_ent_510 : DagTree :=
  DagTree.entry 3423867275 12937856596 86171985952 []

private noncomputable def p8_ent_511 : DagTree :=
  DagTree.entry 3423867277 12937856594 86171985952 []

private noncomputable def p8_sub_512 : DagTree := DagTree.split p8_ent_510 89595853227 p8_ent_511

private noncomputable def p8_sub_513 : DagTree := DagTree.split p8_ent_509 89595845022 p8_sub_512

private noncomputable def p8_sub_514 : DagTree := DagTree.split p8_sub_508 89595845021 p8_sub_513

private noncomputable def p8_sub_515 : DagTree := DagTree.split p8_sub_505 89595844999 p8_sub_514

noncomputable def p8_chunk_516 : DagTree := p8_sub_515

noncomputable def p8_node_517 : DagTree := DagTree.split p8_chunk_498 89595844021 p8_chunk_516

noncomputable def p8_node_518 : DagTree := DagTree.split p8_node_480 89570758823 p8_node_517

private noncomputable def p8_ent_519 : DagTree :=
  DagTree.entry 3423867278 12937856593 86171985952 []

private noncomputable def p8_ent_520 : DagTree :=
  DagTree.entry 3423867285 12937856586 86171985952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692302741, opp0 := 12942050890, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692302741, opp0 := 12942050890, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 13206292042, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 13206292042, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 30117725770, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 30117725770, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 81657333322, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428061589, opp0 := 81657333322, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_521 : DagTree := DagTree.split p8_ent_519 89595853230 p8_ent_520

private noncomputable def p8_ent_522 : DagTree :=
  DagTree.entry 3423867286 12937856585 86171985952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692302742, opp0 := 12942050889, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692302742, opp0 := 12942050889, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 13206292041, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 13206292041, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 30117725769, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 30117725769, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 81657333321, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428061590, opp0 := 81657333321, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_523 : DagTree :=
  DagTree.entry 3423867290 12937856581 86171985952 []

private noncomputable def p8_sub_524 : DagTree := DagTree.split p8_ent_522 89595853238 p8_ent_523

private noncomputable def p8_sub_525 : DagTree := DagTree.split p8_sub_521 89595853237 p8_sub_524

private noncomputable def p8_ent_526 : DagTree :=
  DagTree.entry 3423868308 12937855563 86171985952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692303764, opp0 := 12942049867, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692303764, opp0 := 12942049867, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 13206291019, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 13206291019, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 30117724747, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 30117724747, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 81657332299, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 81657332299, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_527 : DagTree :=
  DagTree.entry 3423863169 12942049344 86176174594 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298625, opp0 := 12942053440, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298625, opp0 := 12942053440, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 13210484800, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 13210484800, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30121918528, next0 := 103356047874, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30121918528, next0 := 103356047874, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 81661526080, next0 := 154895655426, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 81661526080, next0 := 154895655426, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_528 : DagTree := DagTree.split p8_ent_526 89595854260 p8_ent_527

private noncomputable def p8_ent_529 : DagTree :=
  DagTree.entry 3423863173 12942049346 86176174600 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298629, opp0 := 12942053442, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298629, opp0 := 12942053442, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 13210484802, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 13210484802, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30121918530, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30121918530, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 81661526082, next0 := 154895655432, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 81661526082, next0 := 154895655432, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_530 : DagTree :=
  DagTree.entry 3423863174 12942049345 86176174600 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298630, opp0 := 12942053441, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298630, opp0 := 12942053441, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 13210484801, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 13210484801, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30121918529, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30121918529, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 81661526081, next0 := 154895655432, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 81661526081, next0 := 154895655432, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_531 : DagTree :=
  DagTree.entry 3423863189 12942049354 86176174624 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298645, opp0 := 12942053450, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298645, opp0 := 12942053450, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 13210484810, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 13210484810, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30121918538, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30121918538, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 81661526090, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 81661526090, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_532 : DagTree := DagTree.split p8_ent_530 89600037774 p8_ent_531

private noncomputable def p8_sub_533 : DagTree := DagTree.split p8_ent_529 89600037773 p8_sub_532

private noncomputable def p8_sub_534 : DagTree := DagTree.split p8_sub_528 89600037763 p8_sub_533

private noncomputable def p8_sub_535 : DagTree := DagTree.split p8_sub_525 89595853242 p8_sub_534

noncomputable def p8_chunk_536 : DagTree := p8_sub_535

private noncomputable def p8_ent_537 : DagTree :=
  DagTree.entry 3423863190 12942049353 86176174624 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298646, opp0 := 12942053449, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298646, opp0 := 12942053449, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 13210484809, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 13210484809, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30121918537, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30121918537, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 81661526089, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 81661526089, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_538 : DagTree :=
  DagTree.entry 3423863194 12942049349 86176174624 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 13210484805, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 13210484805, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30121918533, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30121918533, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 81661526085, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 81661526085, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_539 : DagTree := DagTree.split p8_ent_537 89600037814 p8_ent_538

private noncomputable def p8_ent_540 : DagTree :=
  DagTree.entry 3423863171 12942049856 86176175108 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_541 : DagTree :=
  DagTree.entry 3423863179 12942049860 86176175120 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_542 : DagTree := DagTree.split p8_ent_540 89600038279 p8_ent_541

private noncomputable def p8_sub_543 : DagTree := DagTree.split p8_sub_539 89600037818 p8_sub_542

private noncomputable def p8_ent_544 : DagTree :=
  DagTree.entry 3423863181 12942049858 86176175120 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_545 : DagTree :=
  DagTree.entry 3423863182 12942049857 86176175120 [(0, .toTable 1)]

private noncomputable def p8_sub_546 : DagTree := DagTree.split p8_ent_544 89600038301 p8_ent_545

private noncomputable def p8_ent_547 : DagTree :=
  DagTree.entry 3423863175 12942050880 86176176136 [(0, .toTable 0)]

private noncomputable def p8_ent_548 : DagTree :=
  DagTree.entry 3423863191 12942050888 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692298647, opp0 := 12942054984, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692298647, opp0 := 12942054984, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 81661527624, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 81661527624, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_549 : DagTree :=
  DagTree.entry 3423863195 12942050884 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 81661527620, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 81661527620, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_550 : DagTree := DagTree.split p8_ent_548 89600039351 p8_ent_549

private noncomputable def p8_sub_551 : DagTree := DagTree.split p8_ent_547 89600039311 p8_sub_550

private noncomputable def p8_sub_552 : DagTree := DagTree.split p8_sub_546 89600038302 p8_sub_551

private noncomputable def p8_sub_553 : DagTree := DagTree.split p8_sub_543 89600038299 p8_sub_552

noncomputable def p8_chunk_554 : DagTree := p8_sub_553

noncomputable def p8_node_555 : DagTree := DagTree.split p8_chunk_536 89600037813 p8_chunk_554

private noncomputable def p8_ent_556 : DagTree :=
  DagTree.entry 3423863197 12942050882 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 81661527618, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 81661527618, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_557 : DagTree :=
  DagTree.entry 3423864203 12942049876 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 13210485332, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 13210485332, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30121919060, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30121919060, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 81661526612, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 81661526612, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_558 : DagTree := DagTree.split p8_ent_556 89600039357 p8_ent_557

private noncomputable def p8_ent_559 : DagTree :=
  DagTree.entry 3423864205 12942049874 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 13210485330, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 13210485330, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30121919058, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30121919058, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 81661526610, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 81661526610, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_560 : DagTree :=
  DagTree.entry 3423864206 12942049873 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 13210485329, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 13210485329, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30121919057, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30121919057, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 81661526609, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 81661526609, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_561 : DagTree := DagTree.split p8_ent_559 89600040365 p8_ent_560

private noncomputable def p8_sub_562 : DagTree := DagTree.split p8_sub_558 89600040363 p8_sub_561

private noncomputable def p8_ent_563 : DagTree :=
  DagTree.entry 3423864213 12942049866 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692299669, opp0 := 12942053962, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692299669, opp0 := 12942053962, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 13210485322, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 13210485322, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30121919050, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30121919050, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 81661526602, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 81661526602, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_564 : DagTree :=
  DagTree.entry 3423864214 12942049865 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3692299670, opp0 := 12942053961, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3692299670, opp0 := 12942053961, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 13210485321, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 13210485321, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30121919049, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30121919049, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 81661526601, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 81661526601, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_565 : DagTree := DagTree.split p8_ent_563 89600040373 p8_ent_564

private noncomputable def p8_ent_566 : DagTree :=
  DagTree.entry 3423864218 12942049861 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 13210485317, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 13210485317, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30121919045, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30121919045, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 81661526597, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 81661526597, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_567 : DagTree :=
  DagTree.entry 3428057474 12937855045 86176174600 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_568 : DagTree :=
  DagTree.entry 3428057474 12937855553 86176175108 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p8_sub_569 : DagTree := DagTree.split p8_ent_567 89604232074 p8_ent_568

private noncomputable def p8_sub_570 : DagTree := DagTree.split p8_ent_566 89600040378 p8_sub_569

private noncomputable def p8_sub_571 : DagTree := DagTree.split p8_sub_565 89600040374 p8_sub_570

private noncomputable def p8_sub_572 : DagTree := DagTree.split p8_sub_562 89600040366 p8_sub_571

noncomputable def p8_chunk_573 : DagTree := p8_sub_572

private noncomputable def p8_ent_574 : DagTree :=
  DagTree.entry 3428058516 12937855563 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3696493972, opp0 := 12937859659, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3696493972, opp0 := 12937859659, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 13206291019, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 13206291019, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 30117724747, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 30117724747, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 81657332299, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3428062612, opp0 := 81657332299, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_575 : DagTree :=
  DagTree.entry 3289645980 13338411075 86438319136 [(1, .toTable 2)]

private noncomputable def p8_sub_576 : DagTree := DagTree.split p8_ent_574 89604234676 p8_ent_575

private noncomputable def p8_ent_577 : DagTree :=
  DagTree.entry 3289650076 13338412099 86438324256 []

private noncomputable def p8_ent_578 : DagTree :=
  DagTree.entry 3289650588 13338411587 86438324256 []

private noncomputable def p8_sub_579 : DagTree := DagTree.split p8_ent_577 89727974332 p8_ent_578

private noncomputable def p8_sub_580 : DagTree := DagTree.split p8_sub_576 89727965116 p8_sub_579

private noncomputable def p8_ent_581 : DagTree :=
  DagTree.entry 3293840284 13340508227 86444610592 [(1, .toTable 2)]

private noncomputable def p8_ent_582 : DagTree :=
  DagTree.entry 3293844358 13340509249 86444615688 [(0, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_sub_583 : DagTree := DagTree.split p8_ent_581 89738450876 p8_ent_582

private noncomputable def p8_ent_584 : DagTree :=
  DagTree.entry 3293844374 13340509257 86444615712 [(5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_585 : DagTree :=
  DagTree.entry 3293844380 13340509251 86444615712 []

private noncomputable def p8_ent_586 : DagTree :=
  DagTree.entry 3293844892 13340508739 86444615712 []

private noncomputable def p8_sub_587 : DagTree := DagTree.split p8_ent_585 89738460092 p8_ent_586

private noncomputable def p8_sub_588 : DagTree := DagTree.split p8_ent_584 89738460086 p8_sub_587

private noncomputable def p8_sub_589 : DagTree := DagTree.split p8_sub_583 89738460046 p8_sub_588

private noncomputable def p8_sub_590 : DagTree := DagTree.split p8_sub_580 89727974844 p8_sub_589

noncomputable def p8_chunk_591 : DagTree := p8_sub_590

noncomputable def p8_node_592 : DagTree := DagTree.split p8_chunk_573 89604232582 p8_chunk_591

noncomputable def p8_node_593 : DagTree := DagTree.split p8_node_555 89600039355 p8_node_592

noncomputable def p8_node_594 : DagTree := DagTree.split p8_node_518 89595853229 p8_node_593

noncomputable def p8_node_595 : DagTree := DagTree.split p8_node_445 89566565306 p8_node_594

noncomputable def p8_node_596 : DagTree := DagTree.split p8_node_296 89528817083 p8_node_595

private noncomputable def p8_ent_597 : DagTree :=
  DagTree.entry 3356759703 13273407816 86440429600 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954007, opp0 := 13273424200, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360954007, opp0 := 13273424200, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 13277602120, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 13277602120, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30453277000, next0 := 103620315168, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30453277000, next0 := 103620315168, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 81992884552, next0 := 155159922720, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 81992884552, next0 := 155159922720, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_598 : DagTree :=
  DagTree.entry 3356759707 13273407812 86440429600 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954011, opp0 := 13273424196, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360954011, opp0 := 13273424196, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 13277602116, next0 := 86444640288, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 13277602116, next0 := 86444640288, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30453276996, next0 := 103620315168, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30453276996, next0 := 103620315168, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 81992884548, next0 := 155159922720, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 81992884548, next0 := 155159922720, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_599 : DagTree := DagTree.split p8_ent_597 89797189303 p8_ent_598

private noncomputable def p8_ent_600 : DagTree :=
  DagTree.entry 3356775323 13273441348 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 13273506884, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 13273506884, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 13277635652, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 13277635652, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30453310532, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30453310532, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 81992918084, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 81992918084, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_601 : DagTree :=
  DagTree.entry 3356775835 13273440836 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 13273506372, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 13273506372, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 13277635140, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 13277635140, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30453310020, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30453310020, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 81992917572, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 81992917572, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_602 : DagTree := DagTree.split p8_ent_600 89797254075 p8_ent_601

private noncomputable def p8_sub_603 : DagTree := DagTree.split p8_sub_599 89797189307 p8_sub_602

private noncomputable def p8_ent_604 : DagTree :=
  DagTree.entry 3390328902 13239885825 86440476808 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523206, opp0 := 13239951361, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523206, opp0 := 13239951361, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 13244080129, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 13244080129, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 30419755009, next0 := 103620411528, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 30419755009, next0 := 103620411528, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 81959362561, next0 := 155160019080, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394438, opp0 := 81959362561, next0 := 155160019080, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_605 : DagTree :=
  DagTree.entry 3390328918 13239885833 86440476832 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 13239951369, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 13239951369, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 13244080137, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 13244080137, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30419755017, next0 := 103620411552, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30419755017, next0 := 103620411552, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 81959362569, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 81959362569, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_606 : DagTree := DagTree.split p8_ent_604 89830805710 p8_ent_605

private noncomputable def p8_ent_607 : DagTree :=
  DagTree.entry 3390328922 13239885829 86440476832 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 13239951365, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 13239951365, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 13244080133, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 13244080133, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30419755013, next0 := 103620411552, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30419755013, next0 := 103620411552, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 81959362565, next0 := 155160019104, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 81959362565, next0 := 155160019104, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_608 : DagTree :=
  DagTree.entry 3390329178 13239885957 86440477216 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 13239951493, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 13239951493, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 13244080261, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 13244080261, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30419755141, next0 := 103620411936, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30419755141, next0 := 103620411936, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 81959362693, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 81959362693, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_609 : DagTree := DagTree.split p8_ent_607 89830805754 p8_ent_608

private noncomputable def p8_sub_610 : DagTree := DagTree.split p8_sub_606 89830805750 p8_sub_609

private noncomputable def p8_sub_611 : DagTree := DagTree.split p8_sub_603 89797254587 p8_sub_610

noncomputable def p8_chunk_612 : DagTree := p8_sub_611

private noncomputable def p8_ent_613 : DagTree :=
  DagTree.entry 3390329217 13239885888 86440477186 [(1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 13239951424, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 13239951424, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 13244080192, next0 := 86444737026, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 13244080192, next0 := 86444737026, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30419755072, next0 := 103620411906, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30419755072, next0 := 103620411906, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 81959362624, next0 := 155160019458, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 81959362624, next0 := 155160019458, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_614 : DagTree :=
  DagTree.entry 3390329242 13239885893 86440477216 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 13239951429, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 13239951429, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 13244080197, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 13244080197, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30419755077, next0 := 103620411936, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30419755077, next0 := 103620411936, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 81959362629, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 81959362629, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_615 : DagTree := DagTree.split p8_ent_613 89830806403 p8_ent_614

private noncomputable def p8_ent_616 : DagTree :=
  DagTree.entry 3390329290 13239885845 86440477216 [(1, .toTable 1)]

private noncomputable def p8_ent_617 : DagTree :=
  DagTree.entry 3390329219 13239886400 86440477700 [(0, .toTable 0)]

private noncomputable def p8_sub_618 : DagTree := DagTree.split p8_ent_616 89830806506 p8_ent_617

private noncomputable def p8_sub_619 : DagTree := DagTree.split p8_sub_615 89830806458 p8_sub_618

private noncomputable def p8_ent_620 : DagTree :=
  DagTree.entry 3390329227 13239886404 86440477712 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_621 : DagTree :=
  DagTree.entry 3390329422 13239886209 86440477712 [(0, .toTable 1)]

private noncomputable def p8_sub_622 : DagTree := DagTree.split p8_ent_620 89830806939 p8_ent_621

private noncomputable def p8_ent_623 : DagTree :=
  DagTree.entry 3390329243 13239887428 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 13239952964, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 13239952964, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 13244081732, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 13244081732, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 81959364164, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 81959364164, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_624 : DagTree :=
  DagTree.entry 3390329754 13239886917 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 13239952453, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 13239952453, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 13244081221, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 13244081221, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30419756101, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30419756101, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 81959363653, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 81959363653, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_625 : DagTree :=
  DagTree.entry 3390330202 13239886469 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 13239952005, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 13239952005, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 13244080773, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 13244080773, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30419755653, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30419755653, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 81959363205, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 81959363205, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_626 : DagTree := DagTree.split p8_ent_624 89830808506 p8_ent_625

private noncomputable def p8_sub_627 : DagTree := DagTree.split p8_ent_623 89830807995 p8_sub_626

private noncomputable def p8_sub_628 : DagTree := DagTree.split p8_sub_622 89830807134 p8_sub_627

private noncomputable def p8_sub_629 : DagTree := DagTree.split p8_sub_619 89830806919 p8_sub_628

noncomputable def p8_chunk_630 : DagTree := p8_sub_629

noncomputable def p8_node_631 : DagTree := DagTree.split p8_chunk_612 89830806394 p8_chunk_630

private noncomputable def p8_ent_632 : DagTree :=
  DagTree.entry 3390330251 13239886420 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30419755604, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30419755604, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 81959363156, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 81959363156, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_633 : DagTree :=
  DagTree.entry 3390330266 13239886405 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 13239951941, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 13239951941, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 13244080709, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 13244080709, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30419755589, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30419755589, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 81959363141, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 81959363141, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_634 : DagTree := DagTree.split p8_ent_632 89830809003 p8_ent_633

private noncomputable def p8_ent_635 : DagTree :=
  DagTree.entry 3390330314 13239886357 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 13239951893, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 13239951893, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 13244080661, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 13244080661, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30419755541, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30419755541, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 81959363093, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 81959363093, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_636 : DagTree :=
  DagTree.entry 3390330446 13239886225 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524750, opp0 := 13239951761, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524750, opp0 := 13239951761, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 13244080529, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 13244080529, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 30419755409, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 30419755409, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 81959362961, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395982, opp0 := 81959362961, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_637 : DagTree := DagTree.split p8_ent_635 89830809066 p8_ent_636

private noncomputable def p8_sub_638 : DagTree := DagTree.split p8_sub_634 89830809018 p8_sub_637

private noncomputable def p8_ent_639 : DagTree :=
  DagTree.entry 3390330454 13239886217 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524758, opp0 := 13239951753, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524758, opp0 := 13239951753, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 13244080521, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 13244080521, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 30419755401, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 30419755401, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 81959362953, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390395990, opp0 := 81959362953, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_640 : DagTree :=
  DagTree.entry 3390330510 13239886161 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 13239951697, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 13239951697, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 13244080465, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 13244080465, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30419755345, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30419755345, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 81959362897, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 81959362897, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_641 : DagTree := DagTree.split p8_ent_639 89830809206 p8_ent_640

private noncomputable def p8_ent_642 : DagTree :=
  DagTree.entry 3390330518 13239886153 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 13239951689, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 13239951689, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 13244080457, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 13244080457, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30419755337, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30419755337, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 81959362889, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 81959362889, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_643 : DagTree :=
  DagTree.entry 3390330522 13239886149 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 13239951685, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 13239951685, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 13244080453, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 13244080453, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30419755333, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30419755333, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 81959362885, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 81959362885, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_644 : DagTree :=
  DagTree.entry 3390330570 13239886101 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 13239951637, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 13239951637, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 13244080405, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 13244080405, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30419755285, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30419755285, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 81959362837, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 81959362837, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_645 : DagTree := DagTree.split p8_ent_643 89830809274 p8_ent_644

private noncomputable def p8_sub_646 : DagTree := DagTree.split p8_ent_642 89830809270 p8_sub_645

private noncomputable def p8_sub_647 : DagTree := DagTree.split p8_sub_641 89830809262 p8_sub_646

private noncomputable def p8_sub_648 : DagTree := DagTree.split p8_sub_638 89830809198 p8_sub_647

noncomputable def p8_chunk_649 : DagTree := p8_sub_648

private noncomputable def p8_ent_650 : DagTree :=
  DagTree.entry 3390330698 13239885973 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 13239951509, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 13239951509, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 13244080277, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 13244080277, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30419755157, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30419755157, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 81959362709, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 81959362709, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_651 : DagTree :=
  DagTree.entry 3390330251 13239951940 86440544272 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 13239951956, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30419821124, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30419821124, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81959428676, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 327680, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81959428676, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7927775, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_652 : DagTree := DagTree.split p8_ent_650 89830809450 p8_ent_651

private noncomputable def p8_ent_653 : DagTree :=
  DagTree.entry 3390330251 13244080708 86444673040 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 13244080724, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 20570199435, opp0 := 13244146244, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30423949892, next0 := 103624607760, footprint := 65, threats := ⟨206158430211, 4194312, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30423949892, next0 := 103624607760, footprint := 62, threats := ⟨3272356032, 4061143, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81963557444, next0 := 155164149792, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 81963557444, next0 := 155164149792, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_654 : DagTree :=
  DagTree.entry 3390330562 13244080385 86444673028 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396098, opp0 := 13244080389, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390396098, opp0 := 13244080389, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20570199746, opp0 := 13244145921, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 20570199746, opp0 := 13244145921, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396098, opp0 := 30423949569, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 4194304, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3390396098, opp0 := 30423949569, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 4061151, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330566, opp0 := 81963557121, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390330566, opp0 := 81963557121, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_655 : DagTree := DagTree.split p8_ent_653 89835003291 p8_ent_654

private noncomputable def p8_sub_656 : DagTree := DagTree.split p8_sub_652 89830874523 p8_sub_655

private noncomputable def p8_ent_657 : DagTree :=
  DagTree.entry 3423863169 13206290496 86440415746 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 13206294592, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 13206294592, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 13210484800, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 13210484800, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30386159680, next0 := 103620289026, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30386159680, next0 := 103620289026, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 81925767232, next0 := 155159896578, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 81925767232, next0 := 155159896578, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_658 : DagTree :=
  DagTree.entry 3423863173 13206290498 86440415752 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057477, opp0 := 13206294594, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057477, opp0 := 13206294594, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 13210484802, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 13210484802, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30386159682, next0 := 103620289032, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30386159682, next0 := 103620289032, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 81925767234, next0 := 155159896584, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 81925767234, next0 := 155159896584, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_659 : DagTree := DagTree.split p8_ent_657 89864278915 p8_ent_658

private noncomputable def p8_ent_660 : DagTree :=
  DagTree.entry 3423863174 13206290497 86440415752 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 13206294593, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 13206294593, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 13210484801, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 13210484801, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30386159681, next0 := 103620289032, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30386159681, next0 := 103620289032, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 81925767233, next0 := 155159896584, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 81925767233, next0 := 155159896584, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_661 : DagTree :=
  DagTree.entry 3423863189 13206290506 86440415776 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057493, opp0 := 13206294602, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057493, opp0 := 13206294602, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 13210484810, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 13210484810, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30386159690, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30386159690, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 81925767242, next0 := 155159896608, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 81925767242, next0 := 155159896608, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_662 : DagTree :=
  DagTree.entry 3423863190 13206290505 86440415776 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057494, opp0 := 13206294601, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057494, opp0 := 13206294601, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 13210484809, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 13210484809, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30386159689, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30386159689, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 81925767241, next0 := 155159896608, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 81925767241, next0 := 155159896608, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_663 : DagTree := DagTree.split p8_ent_661 89864278965 p8_ent_662

private noncomputable def p8_sub_664 : DagTree := DagTree.split p8_ent_660 89864278926 p8_sub_663

private noncomputable def p8_sub_665 : DagTree := DagTree.split p8_sub_659 89864278925 p8_sub_664

private noncomputable def p8_sub_666 : DagTree := DagTree.split p8_sub_656 89835003590 p8_sub_665

noncomputable def p8_chunk_667 : DagTree := p8_sub_666

noncomputable def p8_node_668 : DagTree := DagTree.split p8_chunk_649 89830809322 p8_chunk_667

noncomputable def p8_node_669 : DagTree := DagTree.split p8_node_631 89830808954 p8_node_668

private noncomputable def p8_ent_670 : DagTree :=
  DagTree.entry 3423863194 13206290501 86440415776 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 13210484805, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 13210484805, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30386159685, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30386159685, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 81925767237, next0 := 155159896608, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 81925767237, next0 := 155159896608, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_671 : DagTree :=
  DagTree.entry 3423863171 13206291008 86440416260 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_672 : DagTree := DagTree.split p8_ent_670 89864278970 p8_ent_671

private noncomputable def p8_ent_673 : DagTree :=
  DagTree.entry 3423863179 13206291012 86440416272 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_674 : DagTree :=
  DagTree.entry 3423863181 13206291010 86440416272 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_675 : DagTree := DagTree.split p8_ent_673 89864279451 p8_ent_674

private noncomputable def p8_sub_676 : DagTree := DagTree.split p8_sub_672 89864279431 p8_sub_675

private noncomputable def p8_ent_677 : DagTree :=
  DagTree.entry 3423863182 13206291009 86440416272 [(0, .toTable 1)]

private noncomputable def p8_ent_678 : DagTree :=
  DagTree.entry 3423863175 13206292032 86440417288 [(0, .toTable 0)]

private noncomputable def p8_sub_679 : DagTree := DagTree.split p8_ent_677 89864279454 p8_ent_678

private noncomputable def p8_ent_680 : DagTree :=
  DagTree.entry 3423863191 13206292040 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057495, opp0 := 13206296136, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428057495, opp0 := 13206296136, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 81925768776, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 81925768776, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_681 : DagTree :=
  DagTree.entry 3423863195 13206292036 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 81925768772, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 81925768772, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_682 : DagTree :=
  DagTree.entry 3423863197 13206292034 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 81925768770, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 81925768770, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_683 : DagTree := DagTree.split p8_ent_681 89864280507 p8_ent_682

private noncomputable def p8_sub_684 : DagTree := DagTree.split p8_ent_680 89864280503 p8_sub_683

private noncomputable def p8_sub_685 : DagTree := DagTree.split p8_sub_679 89864280463 p8_sub_684

private noncomputable def p8_sub_686 : DagTree := DagTree.split p8_sub_676 89864279453 p8_sub_685

noncomputable def p8_chunk_687 : DagTree := p8_sub_686

private noncomputable def p8_ent_688 : DagTree :=
  DagTree.entry 3423864203 13206291028 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 13210485332, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 13210485332, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30386160212, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30386160212, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 81925767764, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 81925767764, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_689 : DagTree :=
  DagTree.entry 3423864205 13206291026 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 13210485330, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 13210485330, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30386160210, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30386160210, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 81925767762, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 81925767762, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_690 : DagTree := DagTree.split p8_ent_688 89864281515 p8_ent_689

private noncomputable def p8_ent_691 : DagTree :=
  DagTree.entry 3423864206 13206291025 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 13210485329, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 13210485329, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30386160209, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30386160209, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 81925767761, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 81925767761, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_692 : DagTree :=
  DagTree.entry 3423864213 13206291018 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058517, opp0 := 13206295114, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428058517, opp0 := 13206295114, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 13210485322, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 13210485322, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30386160202, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30386160202, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 81925767754, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 81925767754, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_693 : DagTree := DagTree.split p8_ent_691 89864281518 p8_ent_692

private noncomputable def p8_sub_694 : DagTree := DagTree.split p8_sub_690 89864281517 p8_sub_693

private noncomputable def p8_ent_695 : DagTree :=
  DagTree.entry 3423864214 13206291017 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058518, opp0 := 13206295113, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3428058518, opp0 := 13206295113, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 13210485321, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 13210485321, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30386160201, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30386160201, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 81925767753, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 81925767753, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_696 : DagTree :=
  DagTree.entry 3423864218 13206291013 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 13210485317, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 13210485317, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30386160197, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30386160197, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 81925767749, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 81925767749, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_697 : DagTree := DagTree.split p8_ent_695 89864281526 p8_ent_696

private noncomputable def p8_ent_698 : DagTree :=
  DagTree.entry 3423863175 13210485312 86444610568 [(0, .toTable 0)]

private noncomputable def p8_ent_699 : DagTree :=
  DagTree.entry 3423863191 13210485320 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 13210486344, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 13210489416, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 13210489416, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 81929962056, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 598024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 81929962056, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 7657431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_700 : DagTree :=
  DagTree.entry 3423863195 13210485316 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 13210486340, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 81929962052, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 598016, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 81929962052, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 7657439, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_701 : DagTree := DagTree.split p8_ent_699 89868473783 p8_ent_700

private noncomputable def p8_sub_702 : DagTree := DagTree.split p8_ent_698 89868473743 p8_sub_701

private noncomputable def p8_sub_703 : DagTree := DagTree.split p8_sub_697 89864281530 p8_sub_702

private noncomputable def p8_sub_704 : DagTree := DagTree.split p8_sub_694 89864281525 p8_sub_703

noncomputable def p8_chunk_705 : DagTree := p8_sub_704

noncomputable def p8_node_706 : DagTree := DagTree.split p8_chunk_687 89864280509 p8_chunk_705

private noncomputable def p8_ent_707 : DagTree :=
  DagTree.entry 3423863197 13210485314 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 13210486338, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 81929962050, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 598016, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 81929962050, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 7657439, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_708 : DagTree :=
  DagTree.entry 3457437702 13176971265 86444671048 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457503238, opp0 := 13176971329, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457503238, opp0 := 13176971329, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20637306886, opp0 := 13177036801, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 1032, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 20637306886, opp0 := 13177036801, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8254423, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457503238, opp0 := 30356840449, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3457503238, opp0 := 30356840449, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437766, opp0 := 81896448001, next0 := 155164147848, footprint := 36, threats := ⟨3221237760, 65536, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3457437766, opp0 := 81896448001, next0 := 155164147848, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_709 : DagTree := DagTree.split p8_ent_707 89868473789 p8_ent_708

private noncomputable def p8_ent_710 : DagTree :=
  DagTree.entry 3457437718 13176971273 86444671072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457503254, opp0 := 13176971337, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457503254, opp0 := 13176971337, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20637306902, opp0 := 13177036809, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1032, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 20637306902, opp0 := 13177036809, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254423, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457503254, opp0 := 30356840457, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3457503254, opp0 := 30356840457, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437782, opp0 := 81896448009, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 65536, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3457437782, opp0 := 81896448009, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_711 : DagTree :=
  DagTree.entry 3658749568 12975612224 86444623873 [(0, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72378226304, opp0 := 30155481408, next0 := 172343969793, footprint := 5, threats := ⟨12291, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 72378226304, opp0 := 30155481408, next0 := 172343969793, footprint := 122, threats := ⟨209430773952, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20838618752, opp0 := 81695088960, next0 := 172343969793, footprint := 5, threats := ⟨12291, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 20838618752, opp0 := 81695088960, next0 := 172343969793, footprint := 122, threats := ⟨209430773952, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_712 : DagTree := DagTree.split p8_ent_710 89902108790 p8_ent_711

private noncomputable def p8_sub_713 : DagTree := DagTree.split p8_sub_709 89902108750 p8_sub_712

private noncomputable def p8_ent_714 : DagTree :=
  DagTree.entry 3658765952 12975612225 86444640258 [(2, .toTable 0)]

private noncomputable def p8_ent_715 : DagTree :=
  DagTree.entry 3658765954 12975644993 86444673028 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658831490, opp0 := 12975644997, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658831490, opp0 := 12975644997, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 12975710529, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 12975710529, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 30155514177, next0 := 103624542216, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 30155514177, next0 := 103624542216, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 81695121729, next0 := 155164149768, footprint := 36, threats := ⟨3221237760, 0, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3658765958, opp0 := 81695121729, next0 := 155164149768, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_716 : DagTree := DagTree.split p8_ent_714 90103406210 p8_ent_715

private noncomputable def p8_ent_717 : DagTree :=
  DagTree.entry 4295799964 11812225859 85918287904 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21475669148, opp0 := 11812291395, next0 := 103098222624, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 21475669148, opp0 := 11812291395, next0 := 103098222624, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295865500, opp0 := 28992095043, next0 := 103098222624, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295865500, opp0 := 28992095043, next0 := 103098222624, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p8_ent_718 : DagTree :=
  DagTree.entry 4296802446 11813257297 85920321824 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_719 : DagTree :=
  DagTree.entry 4296802567 11813257416 85920322064 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_sub_720 : DagTree := DagTree.split p8_ent_718 90217124270 p8_ent_719

private noncomputable def p8_sub_721 : DagTree := DagTree.split p8_ent_717 90214087868 p8_sub_720

private noncomputable def p8_sub_722 : DagTree := DagTree.split p8_sub_716 90103438982 p8_sub_721

private noncomputable def p8_sub_723 : DagTree := DagTree.split p8_sub_713 90103373441 p8_sub_722

noncomputable def p8_chunk_724 : DagTree := p8_sub_723

private noncomputable def p8_ent_725 : DagTree :=
  DagTree.entry 4296802571 11813257412 85920322064 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_ent_726 : DagTree :=
  DagTree.entry 4296802583 11813257928 85920322592 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_727 : DagTree := DagTree.split p8_ent_725 90217124635 p8_ent_726

private noncomputable def p8_ent_728 : DagTree :=
  DagTree.entry 4296802587 11813257924 85920322592 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_729 : DagTree :=
  DagTree.entry 4296802839 11813257672 85920322592 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_730 : DagTree := DagTree.split p8_ent_728 90217125179 p8_ent_729

private noncomputable def p8_sub_731 : DagTree := DagTree.split p8_sub_727 90217125175 p8_sub_730

private noncomputable def p8_ent_732 : DagTree :=
  DagTree.entry 4296802843 11813257668 85920322592 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_733 : DagTree :=
  DagTree.entry 4296802958 11813257553 85920322592 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_734 : DagTree := DagTree.split p8_ent_732 90217125435 p8_ent_733

private noncomputable def p8_ent_735 : DagTree :=
  DagTree.entry 4296803086 11813257425 85920322592 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_736 : DagTree :=
  DagTree.entry 4296803091 11813257420 85920322592 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_737 : DagTree :=
  DagTree.entry 4296803094 11813257417 85920322592 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_738 : DagTree := DagTree.split p8_ent_736 90217125683 p8_ent_737

private noncomputable def p8_sub_739 : DagTree := DagTree.split p8_ent_735 90217125678 p8_sub_738

private noncomputable def p8_sub_740 : DagTree := DagTree.split p8_sub_734 90217125550 p8_sub_739

private noncomputable def p8_sub_741 : DagTree := DagTree.split p8_sub_731 90217125431 p8_sub_740

noncomputable def p8_chunk_742 : DagTree := p8_sub_741

noncomputable def p8_node_743 : DagTree := DagTree.split p8_chunk_724 90217124631 p8_chunk_742

noncomputable def p8_node_744 : DagTree := DagTree.split p8_node_706 89868473787 p8_node_743

noncomputable def p8_node_745 : DagTree := DagTree.split p8_node_669 89864278966 p8_node_744

private noncomputable def p8_ent_746 : DagTree :=
  DagTree.entry 4296807054 11813258577 85920327712 [(2, .toTable 2)]

private noncomputable def p8_ent_747 : DagTree :=
  DagTree.entry 4296807182 11813258449 85920327712 []

private noncomputable def p8_sub_748 : DagTree := DagTree.split p8_ent_746 90217134766 p8_ent_747

private noncomputable def p8_ent_749 : DagTree :=
  DagTree.entry 4296807190 11813258441 85920327712 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301001494, opp0 := 28993127625, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301001494, opp0 := 28993127625, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313584406, opp0 := 80532735177, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313584406, opp0 := 80532735177, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_750 : DagTree :=
  DagTree.entry 4296807694 11813257937 85920327712 []

private noncomputable def p8_sub_751 : DagTree := DagTree.split p8_ent_749 90217134902 p8_ent_750

private noncomputable def p8_sub_752 : DagTree := DagTree.split p8_sub_748 90217134894 p8_sub_751

private noncomputable def p8_ent_753 : DagTree :=
  DagTree.entry 4296808198 11813257433 85920327712 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301002502, opp0 := 28993126617, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301002502, opp0 := 28993126617, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313585414, opp0 := 80532734169, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313585414, opp0 := 80532734169, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_754 : DagTree :=
  DagTree.entry 4296823438 11813266769 85920352288 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301017742, opp0 := 11830043985, next0 := 85941323808, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4301017742, opp0 := 11830043985, next0 := 85941323808, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_755 : DagTree := DagTree.split p8_ent_753 90217135910 p8_ent_754

private noncomputable def p8_ent_756 : DagTree :=
  DagTree.entry 4296818711 11813302280 85920383072 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_757 : DagTree :=
  DagTree.entry 4296843803 11813278148 85920384032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_758 : DagTree := DagTree.split p8_ent_756 90217201783 p8_ent_757

private noncomputable def p8_sub_759 : DagTree := DagTree.split p8_sub_755 90217175726 p8_sub_758

private noncomputable def p8_sub_760 : DagTree := DagTree.split p8_sub_752 90217135406 p8_sub_759

noncomputable def p8_chunk_761 : DagTree := p8_sub_760

private noncomputable def p8_ent_762 : DagTree :=
  DagTree.entry 4296818781 11813367810 85920448672 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313595997, opp0 := 11817562114, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313595997, opp0 := 11817562114, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 11830145026, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 11830145026, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 28993236994, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 28993236994, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 80532844546, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4301013085, opp0 := 80532844546, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_763 : DagTree :=
  DagTree.entry 4296820171 11813368340 85920450592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 11817562644, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 11817562644, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 11830145556, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 11830145556, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 28993237524, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 28993237524, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 80532845076, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4301014475, opp0 := 80532845076, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_764 : DagTree := DagTree.split p8_ent_762 90217267453 p8_ent_763

private noncomputable def p8_ent_765 : DagTree :=
  DagTree.entry 4296901517 11813286994 85920450592 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301095821, opp0 := 28993156178, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301095821, opp0 := 28993156178, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313678733, opp0 := 80532763730, next0 := 154656704544, footprint := 40, threats := ⟨3222011904, 532480, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 4313678733, opp0 := 80532763730, next0 := 154656704544, footprint := 87, threats := ⟨206208774339, 7722975, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_766 : DagTree :=
  DagTree.entry 4296802702 11817451601 85924516384 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 28997320785, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 28997320785, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 80536928337, next0 := 154660770336, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_767 : DagTree := DagTree.split p8_ent_765 90217352109 p8_ent_766

private noncomputable def p8_sub_768 : DagTree := DagTree.split p8_sub_764 90217270763 p8_sub_767

private noncomputable def p8_ent_769 : DagTree :=
  DagTree.entry 4296803726 11817452113 85924517920 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 28997321297, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 28997321297, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 80536928849, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 80536928849, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_770 : DagTree :=
  DagTree.entry 4296803982 11817451857 85924517920 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 80536928593, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 80536928593, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_771 : DagTree := DagTree.split p8_ent_769 90221321646 p8_ent_770

private noncomputable def p8_ent_772 : DagTree :=
  DagTree.entry 4296804110 11817451729 85924517920 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 28997320913, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 28997320913, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 80536928465, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 80536928465, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_773 : DagTree :=
  DagTree.entry 4296804118 11817451721 85924517920 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 28997320905, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 28997320905, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 80536928457, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_774 : DagTree :=
  DagTree.entry 4296820171 11817497108 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 11817562644, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 11817562644, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 11834274324, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 11834274324, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 28997366292, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 28997366292, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80536973844, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 80536973844, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_775 : DagTree := DagTree.split p8_ent_773 90221322038 p8_ent_774

private noncomputable def p8_sub_776 : DagTree := DagTree.split p8_ent_772 90221322030 p8_sub_775

private noncomputable def p8_sub_777 : DagTree := DagTree.split p8_sub_771 90221321902 p8_sub_776

private noncomputable def p8_sub_778 : DagTree := DagTree.split p8_sub_768 90221319086 p8_sub_777

noncomputable def p8_chunk_779 : DagTree := p8_sub_778

noncomputable def p8_node_780 : DagTree := DagTree.split p8_chunk_761 90217227835 p8_chunk_779

private noncomputable def p8_ent_781 : DagTree :=
  DagTree.entry 4296844827 11817472452 85924579360 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296910363, opp0 := 28997341636, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 6291456, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296910363, opp0 := 28997341636, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 1963999, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80536949188, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 4313622043, opp0 := 80536949188, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_782 : DagTree :=
  DagTree.entry 4296851531 11817463828 85924577440 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313628747, opp0 := 11817529364, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313628747, opp0 := 11817529364, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 11834241044, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 11834241044, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 28997333012, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 28997333012, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 80536940564, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296917067, opp0 := 80536940564, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_783 : DagTree := DagTree.split p8_ent_781 90221424187 p8_ent_782

private noncomputable def p8_ent_784 : DagTree :=
  DagTree.entry 4296851534 11817463825 85924577440 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313628750, opp0 := 11817529361, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313628750, opp0 := 11817529361, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 11834241041, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 11834241041, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 28997333009, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 28997333009, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 80536940561, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296917070, opp0 := 80536940561, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_785 : DagTree :=
  DagTree.entry 4296851787 11817463956 85924577824 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313629003, opp0 := 11817529492, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313629003, opp0 := 11817529492, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 11834241172, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 11834241172, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 28997333140, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 28997333140, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 80536940692, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296917323, opp0 := 80536940692, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_786 : DagTree := DagTree.split p8_ent_784 90221428974 p8_ent_785

private noncomputable def p8_sub_787 : DagTree := DagTree.split p8_sub_783 90221428971 p8_sub_786

private noncomputable def p8_ent_788 : DagTree :=
  DagTree.entry 4296852811 11817464468 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313630027, opp0 := 11817530004, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313630027, opp0 := 11817530004, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296918347, opp0 := 28997333652, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296918347, opp0 := 28997333652, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296918347, opp0 := 80536941204, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296918347, opp0 := 80536941204, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_789 : DagTree :=
  DagTree.entry 4296851483 11817529348 85924642912 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313628699, opp0 := 11817529412, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4313628699, opp0 := 11817529412, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 11834306564, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 11834306564, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 28997398532, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 6356992, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 28997398532, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 1898463, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80537006084, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4296851547, opp0 := 80537006084, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_790 : DagTree := DagTree.split p8_ent_788 90221432171 p8_ent_789

private noncomputable def p8_ent_791 : DagTree :=
  DagTree.entry 4299994268 11814323011 85924579360 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21479863452, opp0 := 11814388547, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 21479863452, opp0 := 11814388547, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_792 : DagTree :=
  DagTree.entry 4298432513 11828531200 85937225794 [(0, .toTable 0), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21478301697, opp0 := 11832725504, next0 := 103121289282, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 21478301697, opp0 := 11832725504, next0 := 103121289282, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4302626817, opp0 := 29008400384, next0 := 103121289282, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4302626817, opp0 := 29008400384, next0 := 103121289282, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_793 : DagTree :=
  DagTree.entry 4298432517 11828531202 85937225800 [(0, .toTable 0), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21478301701, opp0 := 11832725506, next0 := 103121289288, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 21478301701, opp0 := 11832725506, next0 := 103121289288, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4302626821, opp0 := 29008400386, next0 := 103121289288, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4302626821, opp0 := 29008400386, next0 := 103121289288, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_794 : DagTree := DagTree.split p8_ent_792 90235658307 p8_ent_793

private noncomputable def p8_sub_795 : DagTree := DagTree.split p8_ent_791 90224573628 p8_sub_794

private noncomputable def p8_sub_796 : DagTree := DagTree.split p8_sub_790 90221494395 p8_sub_795

private noncomputable def p8_sub_797 : DagTree := DagTree.split p8_sub_787 90221429611 p8_sub_796

noncomputable def p8_chunk_798 : DagTree := p8_sub_797

private noncomputable def p8_ent_799 : DagTree :=
  DagTree.entry 4298432533 11828531210 85937225824 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21478301717, opp0 := 11832725514, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 21478301717, opp0 := 11832725514, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4302626837, opp0 := 29008400394, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4302626837, opp0 := 29008400394, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_800 : DagTree :=
  DagTree.entry 4347143443 11817456332 85974861856 [(4, .toTable 6), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 4)]

private noncomputable def p8_sub_801 : DagTree := DagTree.split p8_ent_799 90235658357 p8_ent_800

private noncomputable def p8_ent_802 : DagTree :=
  DagTree.entry 4413759686 11952214273 86176236040 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195142, opp0 := 11952279809, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4682195142, opp0 := 11952279809, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 12220649729, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 12220649729, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 29132083457, next0 := 103356170760, footprint := 80, threats := ⟨206208761856, 6815744, 528384, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 29132083457, next0 := 103356170760, footprint := 47, threats := ⟨3222024387, 1439711, 270531, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 80671691009, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 524288, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4413825222, opp0 := 80671691009, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_803 : DagTree :=
  DagTree.entry 4413759702 11952214281 86176236064 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195158, opp0 := 11952279817, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4682195158, opp0 := 11952279817, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 12220649737, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 12220649737, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 29132083465, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6815744, 528384, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 29132083465, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1439711, 270531, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 80671691017, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 524288, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 4413825238, opp0 := 80671691017, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_804 : DagTree := DagTree.split p8_ent_802 90589995726 p8_ent_803

private noncomputable def p8_sub_805 : DagTree := DagTree.split p8_sub_801 90322005299 p8_sub_804

private noncomputable def p8_ent_806 : DagTree :=
  DagTree.entry 4530655239 12099559488 86440476808 [(0, .toTable 0)]

private noncomputable def p8_ent_807 : DagTree :=
  DagTree.entry 4530655255 12099559496 86440476832 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_808 : DagTree := DagTree.split p8_ent_806 90971132047 p8_ent_807

private noncomputable def p8_ent_809 : DagTree :=
  DagTree.entry 4530655383 12099625032 86440542496 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toTable 3)]

private noncomputable def p8_ent_810 : DagTree :=
  DagTree.entry 4530655383 12103753800 86444671264 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p8_ent_811 : DagTree :=
  DagTree.entry 5608575233 11025778368 86444615682 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22788444417, opp0 := 11025778370, next0 := 103624484868, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22788444417, opp0 := 11025778370, next0 := 103624484868, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608575235, opp0 := 28205647552, next0 := 103624484868, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608575235, opp0 := 28205647552, next0 := 103624484868, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_812 : DagTree := DagTree.split p8_ent_810 90975326647 p8_ent_811

private noncomputable def p8_sub_813 : DagTree := DagTree.split p8_ent_809 90971197879 p8_sub_812

private noncomputable def p8_sub_814 : DagTree := DagTree.split p8_sub_808 90971132087 p8_sub_813

private noncomputable def p8_sub_815 : DagTree := DagTree.split p8_sub_805 90589995766 p8_sub_814

noncomputable def p8_chunk_816 : DagTree := p8_sub_815

noncomputable def p8_node_817 : DagTree := DagTree.split p8_chunk_798 90235658317 p8_chunk_816

noncomputable def p8_node_818 : DagTree := DagTree.split p8_node_780 90221399531 p8_node_817

private noncomputable def p8_ent_819 : DagTree :=
  DagTree.entry 5608576256 11025777345 86444615682 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22788445440, opp0 := 11025777347, next0 := 103624484868, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22788445440, opp0 := 11025777347, next0 := 103624484868, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608576258, opp0 := 28205646529, next0 := 103624484868, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608576258, opp0 := 28205646529, next0 := 103624484868, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_820 : DagTree :=
  DagTree.entry 5608591617 11025786560 86444640258 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toMirror 6), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608591619, opp0 := 28205655744, next0 := 103624509444, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608591619, opp0 := 28205655744, next0 := 103624509444, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_821 : DagTree := DagTree.split p8_ent_819 92053191938 p8_ent_820

private noncomputable def p8_ent_822 : DagTree :=
  DagTree.entry 5608592640 11025785537 86444640258 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608592642, opp0 := 28205654721, next0 := 103624509444, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608592642, opp0 := 28205654721, next0 := 103624509444, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_823 : DagTree :=
  DagTree.entry 5608658176 11025818305 86444738562 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22788527360, opp0 := 11025818307, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22788527360, opp0 := 11025818307, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608658178, opp0 := 28205687489, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608658178, opp0 := 28205687489, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_824 : DagTree := DagTree.split p8_ent_822 92053232898 p8_ent_823

private noncomputable def p8_sub_825 : DagTree := DagTree.split p8_sub_821 92053231875 p8_sub_824

private noncomputable def p8_ent_826 : DagTree :=
  DagTree.entry 6448047170 9666335617 85924644868 [(0, .toTable 0), (4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p8_ent_827 : DagTree :=
  DagTree.entry 6448047178 9666335621 85924644880 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 9666335637, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 9666335637, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_828 : DagTree := DagTree.split p8_ent_826 92372692038 p8_ent_827

private noncomputable def p8_ent_829 : DagTree :=
  DagTree.entry 6461071635 9669972684 85941306400 [(4, .toTable 4)]

private noncomputable def p8_ent_830 : DagTree :=
  DagTree.entry 6464734400 9666302721 85941299202 [(0, .toMirror 5), (2, .toTable 2), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 9699857153, next0 := 86041962498, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 9699857153, next0 := 86041962498, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_831 : DagTree :=
  DagTree.entry 6464750784 9666310913 85941323778 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 26846180097, next0 := 103121225730, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 26846180097, next0 := 103121225730, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 78385787649, next0 := 154660833282, footprint := 36, threats := ⟨3221237760, 532488, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 78385787649, next0 := 154660833282, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_832 : DagTree := DagTree.split p8_ent_830 92406033602 p8_ent_831

private noncomputable def p8_sub_833 : DagTree := DagTree.split p8_ent_829 92402378035 p8_sub_832

private noncomputable def p8_sub_834 : DagTree := DagTree.split p8_sub_828 92372692058 p8_sub_833

private noncomputable def p8_sub_835 : DagTree := DagTree.split p8_sub_825 92053396738 p8_sub_834

noncomputable def p8_chunk_836 : DagTree := p8_sub_835

private noncomputable def p8_ent_837 : DagTree :=
  DagTree.entry 6464750784 9666343680 85941356545 [(0, .toTable 2), (2, .toMirror 5), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p8_ent_838 : DagTree :=
  DagTree.entry 6464816320 9666343681 85941422082 [(0, .toMirror 5), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p8_sub_839 : DagTree := DagTree.split p8_ent_837 92406107329 p8_ent_838

private noncomputable def p8_ent_840 : DagTree :=
  DagTree.entry 6527689152 9704068608 86042019841 [(4, .toTable 0)]

private noncomputable def p8_ent_841 : DagTree :=
  DagTree.entry 6528180499 9703527116 86041969696 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_842 : DagTree := DagTree.split p8_ent_840 92569708993 p8_ent_841

private noncomputable def p8_sub_843 : DagTree := DagTree.split p8_sub_839 92406238402 p8_sub_842

private noncomputable def p8_ent_844 : DagTree :=
  DagTree.entry 6527689153 9838286336 86176237570 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124609, opp0 := 9838351872, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6796124609, opp0 := 9838351872, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 10106721792, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 6815744, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 10106721792, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 1439711, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 27018155520, next0 := 103356172290, footprint := 80, threats := ⟨206208761856, 6291456, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 27018155520, next0 := 103356172290, footprint := 47, threats := ⟨3222024387, 1963999, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 78557763072, next0 := 154895779842, footprint := 48, threats := ⟨3271557120, 524288, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6527754689, opp0 := 78557763072, next0 := 154895779842, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_845 : DagTree :=
  DagTree.entry 6527689157 9838286338 86176237576 [(0, .toTable 0)]

private noncomputable def p8_sub_846 : DagTree := DagTree.split p8_ent_844 92703926723 p8_ent_845

private noncomputable def p8_ent_847 : DagTree :=
  DagTree.entry 6527689173 9838286346 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796124629, opp0 := 9838351882, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6796124629, opp0 := 9838351882, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 10106721802, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 6815744, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 10106721802, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 1439711, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 27018155530, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6291456, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 27018155530, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1963999, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 78557763082, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 524288, 4096, 6291968⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6527754709, opp0 := 78557763082, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 99352⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_848 : DagTree :=
  DagTree.entry 6527690176 9838350848 86176303105 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796125632, opp0 := 9838350849, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6796125632, opp0 := 9838350849, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23707559360, opp0 := 10106786304, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23707559360, opp0 := 10106786304, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796125632, opp0 := 27018220032, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6796125632, opp0 := 27018220032, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527690177, opp0 := 78557827584, next0 := 154895779842, footprint := 48, threats := ⟨3271557120, 589824, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6527690177, opp0 := 78557827584, next0 := 154895779842, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_849 : DagTree :=
  DagTree.entry 6528173331 9837740748 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6796608787, opp0 := 9837744844, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6796608787, opp0 := 9837744844, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 10106176204, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 10106176204, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 27017609932, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 27017609932, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 78557217484, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6528177427, opp0 := 78557217484, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_850 : DagTree := DagTree.split p8_ent_848 92703993281 p8_ent_849

private noncomputable def p8_sub_851 : DagTree := DagTree.split p8_ent_847 92703926773 p8_sub_850

private noncomputable def p8_sub_852 : DagTree := DagTree.split p8_sub_846 92703926733 p8_sub_851

private noncomputable def p8_sub_853 : DagTree := DagTree.split p8_sub_843 92570150195 p8_sub_852

noncomputable def p8_chunk_854 : DagTree := p8_sub_853

noncomputable def p8_node_855 : DagTree := DagTree.split p8_chunk_836 92406074562 p8_chunk_854

private noncomputable def p8_ent_856 : DagTree :=
  DagTree.entry 7517504128 8609333568 85937099777 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toTable 4), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_857 : DagTree :=
  DagTree.entry 7517508224 8609333569 85937103874 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p8_sub_858 : DagTree := DagTree.split p8_ent_856 93454603905 p8_ent_857

private noncomputable def p8_ent_859 : DagTree :=
  DagTree.entry 7551058560 8613527872 85974848513 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p8_ent_860 : DagTree :=
  DagTree.entry 7551062656 8680636736 86041961473 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p8_sub_861 : DagTree := DagTree.split p8_ent_859 93525907073 p8_ent_860

private noncomputable def p8_sub_862 : DagTree := DagTree.split p8_sub_858 93454612098 p8_sub_861

private noncomputable def p8_ent_863 : DagTree :=
  DagTree.entry 7584612992 8642888000 86037763073 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p8_ent_864 : DagTree :=
  DagTree.entry 7555256327 8810668120 86176186528 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p8_sub_865 : DagTree := DagTree.split p8_ent_863 93622376065 p8_ent_864

private noncomputable def p8_ent_866 : DagTree :=
  DagTree.entry 7555256583 8810668248 86176186912 []

private noncomputable def p8_ent_867 : DagTree :=
  DagTree.entry 7685279746 8676442305 86171984132 [(0, .toTable 3), (1, .toTable 1), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_ent_868 : DagTree :=
  DagTree.entry 7685280258 8676442561 86171984900 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p8_sub_869 : DagTree := DagTree.split p8_ent_867 93857263878 p8_ent_868

private noncomputable def p8_sub_870 : DagTree := DagTree.split p8_ent_866 93731443495 p8_sub_869

private noncomputable def p8_sub_871 : DagTree := DagTree.split p8_sub_865 93731442855 p8_sub_870

private noncomputable def p8_sub_872 : DagTree := DagTree.split p8_sub_862 93593024129 p8_sub_871

noncomputable def p8_chunk_873 : DagTree := p8_sub_872

private noncomputable def p8_ent_874 : DagTree :=
  DagTree.entry 7685288448 8676443584 86171994113 [(5, .toTable 3)]

private noncomputable def p8_ent_875 : DagTree :=
  DagTree.entry 7685296130 8676450497 86172008708 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_sub_876 : DagTree := DagTree.split p8_ent_874 93857282561 p8_ent_875

private noncomputable def p8_ent_877 : DagTree :=
  DagTree.entry 7685296642 8676450753 86172009476 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_878 : DagTree :=
  DagTree.entry 7685304832 8676476352 86172043265 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_sub_879 : DagTree := DagTree.split p8_ent_877 93857306118 p8_ent_878

private noncomputable def p8_sub_880 : DagTree := DagTree.split p8_sub_876 93857304838 p8_sub_879

private noncomputable def p8_ent_881 : DagTree :=
  DagTree.entry 7685288448 8680636864 86176187393 [(5, .toTable 4)]

private noncomputable def p8_ent_882 : DagTree :=
  DagTree.entry 7685296130 8680677377 86176235588 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_sub_883 : DagTree := DagTree.split p8_ent_881 93861475841 p8_ent_882

private noncomputable def p8_ent_884 : DagTree :=
  DagTree.entry 7685296138 8680677381 86176235600 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p8_ent_885 : DagTree :=
  DagTree.entry 7685296202 8680677397 86176235680 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731658, opp0 := 8680742933, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953731658, opp0 := 8680742933, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 8949112853, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 8949112853, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 25860546581, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 25860546581, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 77400154133, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685361738, opp0 := 77400154133, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_886 : DagTree :=
  DagTree.entry 7685296458 8680677525 86176236064 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731914, opp0 := 8680743061, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953731914, opp0 := 8680743061, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 8949112981, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 8949112981, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 25860546709, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 25860546709, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 77400154261, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685361994, opp0 := 77400154261, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_887 : DagTree := DagTree.split p8_ent_885 93861531882 p8_ent_886

private noncomputable def p8_sub_888 : DagTree := DagTree.split p8_ent_884 93861531738 p8_sub_887

private noncomputable def p8_sub_889 : DagTree := DagTree.split p8_sub_883 93861531718 p8_sub_888

private noncomputable def p8_sub_890 : DagTree := DagTree.split p8_sub_880 93857348097 p8_sub_889

noncomputable def p8_chunk_891 : DagTree := p8_sub_890

noncomputable def p8_node_892 : DagTree := DagTree.split p8_chunk_873 93857265158 p8_chunk_891

noncomputable def p8_node_893 : DagTree := DagTree.split p8_node_855 92704349491 p8_node_892

noncomputable def p8_node_894 : DagTree := DagTree.split p8_node_818 92053190915 p8_node_893

noncomputable def p8_node_895 : DagTree := DagTree.split p8_node_745 90217125686 p8_node_894

private noncomputable def p8_ent_896 : DagTree :=
  DagTree.entry 7685297482 8680678037 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953732938, opp0 := 8680743573, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953732938, opp0 := 8680743573, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 8949113493, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 8949113493, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 25860547221, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 25860547221, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 77400154773, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2663040, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685363018, opp0 := 77400154773, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_897 : DagTree :=
  DagTree.entry 7685296134 8680742913 86176301128 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 8680742977, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 8680742977, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165318, opp0 := 8949178369, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 1032, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165318, opp0 := 8949178369, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8254423, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 25860612097, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 25860612097, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 77400219649, next0 := 154895777928, footprint := 48, threats := ⟨3271557120, 2728064, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 77400219649, next0 := 154895777928, footprint := 79, threats := ⟨206159229123, 5527391, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_898 : DagTree := DagTree.split p8_ent_896 93861535082 p8_ent_897

private noncomputable def p8_ent_899 : DagTree :=
  DagTree.entry 7685296150 8680742921 86176301152 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 8680742985, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 8680742985, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165334, opp0 := 8949178377, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1032, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165334, opp0 := 8949178377, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254423, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 25860612105, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 25860612105, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 77400219657, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2728064, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 77400219657, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5527391, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_900 : DagTree :=
  DagTree.entry 7685296154 8680742917 86176301152 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 8680742981, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 8680742981, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165338, opp0 := 8949178373, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165338, opp0 := 8949178373, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 25860612101, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 25860612101, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 77400219653, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2728576, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 77400219653, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5526879, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_901 : DagTree := DagTree.split p8_ent_899 93861597302 p8_ent_900

private noncomputable def p8_sub_902 : DagTree := DagTree.split p8_sub_898 93861597262 p8_sub_901

private noncomputable def p8_ent_903 : DagTree :=
  DagTree.entry 7689474050 8676442309 86176178440 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p8_ent_904 : DagTree :=
  DagTree.entry 7689474066 8676442317 86176178464 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869343250, opp0 := 8944877773, next0 := 103624483104, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 24869343250, opp0 := 8944877773, next0 := 103624483104, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7957909522, opp0 := 25856311501, next0 := 103624483104, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 7957909522, opp0 := 25856311501, next0 := 103624483104, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_905 : DagTree := DagTree.split p8_ent_903 93865652490 p8_ent_904

private noncomputable def p8_ent_906 : DagTree :=
  DagTree.entry 7689490434 8676450501 86176203016 [(2, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p8_ent_907 : DagTree :=
  DagTree.entry 7689490450 8676450509 86176203040 [(2, .toTable 6)]

private noncomputable def p8_sub_908 : DagTree := DagTree.split p8_ent_906 93865693450 p8_ent_907

private noncomputable def p8_sub_909 : DagTree := DagTree.split p8_sub_905 93865652530 p8_sub_908

private noncomputable def p8_sub_910 : DagTree := DagTree.split p8_sub_902 93861597306 p8_sub_909

noncomputable def p8_chunk_911 : DagTree := p8_sub_910

private noncomputable def p8_ent_912 : DagTree :=
  DagTree.entry 7689490440 8676483079 86176235600 [(0, .toTable 6), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 4), (4, .toTable 5), (5, .toTable 6)]

private noncomputable def p8_ent_913 : DagTree :=
  DagTree.entry 7689490944 8676483520 86176236545 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p8_sub_914 : DagTree := DagTree.split p8_ent_912 93865726040 p8_ent_913

private noncomputable def p8_ent_915 : DagTree :=
  DagTree.entry 7689556480 8676484544 86176303105 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869425664, opp0 := 8944920000, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 24869425664, opp0 := 8944920000, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7957991936, opp0 := 25856353728, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7957991936, opp0 := 25856353728, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_916 : DagTree :=
  DagTree.entry 7555256455 9079103576 86444622112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_917 : DagTree := DagTree.split p8_ent_915 93865859585 p8_ent_916

private noncomputable def p8_sub_918 : DagTree := DagTree.split p8_sub_914 93865727489 p8_sub_917

private noncomputable def p8_ent_919 : DagTree :=
  DagTree.entry 7653839240 8976343111 86440444432 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7658033544, opp0 := 8976343127, next0 := 86444638752, footprint := 96, threats := ⟨209379655680, 532480, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7658033544, opp0 := 8976343127, next0 := 86444638752, footprint := 31, threats := ⟨51130563, 7722975, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 8980537415, next0 := 86444638752, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 8980537415, next0 := 86444638752, footprint := 31, threats := ⟨51130563, 3528671, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 26156212295, next0 := 103620313632, footprint := 72, threats := ⟨206159216640, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 26156212295, next0 := 103620313632, footprint := 55, threats := ⟨3271569603, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 77695819847, next0 := 155159921184, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7653839256, opp0 := 77695819847, next0 := 155159921184, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_920 : DagTree :=
  DagTree.entry 7653839256 8976375879 86440477216 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7658033560, opp0 := 8976441415, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 532480, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7658033560, opp0 := 8976441415, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 7722975, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 8980570183, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 8980570183, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 3528671, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 26156245063, next0 := 103620411936, footprint := 72, threats := ⟨206159216640, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 26156245063, next0 := 103620411936, footprint := 55, threats := ⟨3271569603, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 77695852615, next0 := 155160019488, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7653904792, opp0 := 77695852615, next0 := 155160019488, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_921 : DagTree := DagTree.split p8_ent_919 94094283672 p8_ent_920

private noncomputable def p8_ent_922 : DagTree :=
  DagTree.entry 7653840280 8976376391 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7658034584, opp0 := 8976441927, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 532480, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7658034584, opp0 := 8976441927, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7722975, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 8980570695, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 8980570695, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3528671, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 26156245575, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 26156245575, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 77695853127, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 7653905816, opp0 := 77695853127, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_923 : DagTree :=
  DagTree.entry 7685296134 8949112833 86444671048 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 8949112897, next0 := 86444736648, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 8949112897, next0 := 86444736648, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165318, opp0 := 8949178369, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 1032, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165318, opp0 := 8949178369, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8254423, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 26128982017, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 4194312, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 26128982017, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 4061143, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 77668589569, next0 := 155164147848, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 77668589569, next0 := 155164147848, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_924 : DagTree :=
  DagTree.entry 7685296150 8949112841 86444671072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 8949112905, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 8949112905, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165334, opp0 := 8949178377, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1032, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165334, opp0 := 8949178377, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254423, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 26128982025, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 4194312, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 26128982025, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 4061143, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 77668589577, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 77668589577, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_925 : DagTree := DagTree.split p8_ent_923 94129967182 p8_ent_924

private noncomputable def p8_sub_926 : DagTree := DagTree.split p8_ent_922 94094319032 p8_sub_925

private noncomputable def p8_sub_927 : DagTree := DagTree.split p8_sub_921 94094316472 p8_sub_926

private noncomputable def p8_sub_928 : DagTree := DagTree.split p8_sub_918 93999878567 p8_sub_927

noncomputable def p8_chunk_929 : DagTree := p8_sub_928

noncomputable def p8_node_930 : DagTree := DagTree.split p8_chunk_911 93865693490 p8_chunk_929

private noncomputable def p8_ent_931 : DagTree :=
  DagTree.entry 7685296154 8949112837 86444671072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 8949112901, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 8949112901, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24865165338, opp0 := 8949178373, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 24865165338, opp0 := 8949178373, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 26128982021, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 26128982021, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 77668589573, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 77668589573, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_932 : DagTree :=
  DagTree.entry 7689474560 8944878016 86444614657 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869343744, opp0 := 8944879040, next0 := 103624484865, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 24869343744, opp0 := 8944879040, next0 := 103624484865, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689475584, opp0 := 26124747200, next0 := 103624484865, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7689475584, opp0 := 26124747200, next0 := 103624484865, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_933 : DagTree := DagTree.split p8_ent_931 94129967226 p8_ent_932

private noncomputable def p8_ent_934 : DagTree :=
  DagTree.entry 7689490944 8944886208 86444639233 [(2, .toTable 2)]

private noncomputable def p8_ent_935 : DagTree :=
  DagTree.entry 7689556480 8944918976 86444737537 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869425664, opp0 := 8944920000, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 24869425664, opp0 := 8944920000, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689557504, opp0 := 26124788160, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7689557504, opp0 := 26124788160, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_936 : DagTree := DagTree.split p8_ent_934 94134130177 p8_ent_935

private noncomputable def p8_sub_937 : DagTree := DagTree.split p8_sub_933 94134089217 p8_sub_936

private noncomputable def p8_ent_938 : DagTree :=
  DagTree.entry 7819497479 8814862408 86444621968 [(0, .toTable 5), (1, .toTable 0), (5, .toTable 0), (6, .toTable 5)]

private noncomputable def p8_ent_939 : DagTree :=
  DagTree.entry 7819497495 8814862536 86444622112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p8_sub_940 : DagTree := DagTree.split p8_ent_938 94264119447 p8_ent_939

private noncomputable def p8_ent_941 : DagTree :=
  DagTree.entry 7957925896 8676548615 86444736592 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25137795080, opp0 := 8676548631, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25137795080, opp0 := 8676548631, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7957925912, opp0 := 25856417799, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 7957925912, opp0 := 25856417799, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_942 : DagTree :=
  DagTree.entry 7957926400 8676549056 86444737537 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25137795584, opp0 := 8676550080, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25137795584, opp0 := 8676550080, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7957927424, opp0 := 25856418240, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7957927424, opp0 := 25856418240, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_943 : DagTree :=
  DagTree.entry 8590733314 7517241345 85918236740 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_944 : DagTree := DagTree.split p8_ent_942 94402663937 p8_ent_943

private noncomputable def p8_sub_945 : DagTree := DagTree.split p8_ent_941 94402662488 p8_sub_944

private noncomputable def p8_sub_946 : DagTree := DagTree.split p8_sub_940 94264119607 p8_sub_945

private noncomputable def p8_sub_947 : DagTree := DagTree.split p8_sub_937 94134294017 p8_sub_946

noncomputable def p8_chunk_948 : DagTree := p8_sub_947

private noncomputable def p8_ent_949 : DagTree :=
  DagTree.entry 8590733324 7517241347 85918236752 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_ent_950 : DagTree :=
  DagTree.entry 8590733340 7517241411 85918236832 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_951 : DagTree := DagTree.split p8_ent_949 94508970076 p8_ent_950

private noncomputable def p8_ent_952 : DagTree :=
  DagTree.entry 8590733378 7517241349 85918236808 []

private noncomputable def p8_ent_953 : DagTree :=
  DagTree.entry 8590733388 7517241363 85918236832 [(4, .toTable 1)]

private noncomputable def p8_sub_954 : DagTree := DagTree.split p8_ent_952 94508970186 p8_ent_953

private noncomputable def p8_sub_955 : DagTree := DagTree.split p8_sub_951 94508970172 p8_sub_954

private noncomputable def p8_ent_956 : DagTree :=
  DagTree.entry 8590733378 7517257729 85918253188 []

private noncomputable def p8_ent_957 : DagTree :=
  DagTree.entry 8590733388 7517257731 85918253200 [(4, .toTable 1)]

private noncomputable def p8_sub_958 : DagTree := DagTree.split p8_ent_956 94508986566 p8_ent_957

private noncomputable def p8_ent_959 : DagTree :=
  DagTree.entry 8590733468 7517257795 85918253344 [(1, .toTable 2)]

private noncomputable def p8_ent_960 : DagTree :=
  DagTree.entry 8590766236 7517258051 85918286368 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8607543452, opp0 := 7517323587, next0 := 85935129120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8607543452, opp0 := 7517323587, next0 := 85935129120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590831772, opp0 := 24697127235, next0 := 103098221088, footprint := 80, threats := ⟨206208761856, 1065216, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8590831772, opp0 := 24697127235, next0 := 103098221088, footprint := 47, threats := ⟨3222024387, 7190239, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590831772, opp0 := 76236734787, next0 := 154637828640, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8590831772, opp0 := 76236734787, next0 := 154637828640, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_961 : DagTree :=
  DagTree.entry 8590733340 7519338499 85920333920 [(1, .toTable 1), (2, .toTable 4), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_962 : DagTree := DagTree.split p8_ent_960 94509052604 p8_ent_961

private noncomputable def p8_sub_963 : DagTree := DagTree.split p8_ent_959 94508986812 p8_sub_962

private noncomputable def p8_sub_964 : DagTree := DagTree.split p8_sub_958 94508986588 p8_sub_963

private noncomputable def p8_sub_965 : DagTree := DagTree.split p8_sub_955 94508970220 p8_sub_964

noncomputable def p8_chunk_966 : DagTree := p8_sub_965

noncomputable def p8_node_967 : DagTree := DagTree.split p8_chunk_948 94508970054 p8_chunk_966

noncomputable def p8_node_968 : DagTree := DagTree.split p8_node_930 94129967222 p8_node_967

private noncomputable def p8_ent_969 : DagTree :=
  DagTree.entry 8590733378 7519338497 85920333956 []

private noncomputable def p8_ent_970 : DagTree :=
  DagTree.entry 8590733468 7519338563 85920334112 [(1, .toTable 2)]

private noncomputable def p8_sub_971 : DagTree := DagTree.split p8_ent_969 94511067334 p8_ent_970

private noncomputable def p8_ent_972 : DagTree :=
  DagTree.entry 8590749852 7519338819 85920350752 []

private noncomputable def p8_ent_973 : DagTree :=
  DagTree.entry 8590831772 7519355203 85920449056 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8607608988, opp0 := 7523549507, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8607608988, opp0 := 7523549507, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 24699224387, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 1065216, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 24699224387, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 7190239, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 76238831939, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 76238831939, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_974 : DagTree := DagTree.split p8_ent_972 94511100604 p8_ent_973

private noncomputable def p8_sub_975 : DagTree := DagTree.split p8_sub_971 94511067580 p8_sub_974

private noncomputable def p8_ent_976 : DagTree :=
  DagTree.entry 8591769603 7518289984 85920321668 [(0, .toTable 0), (1, .toTable 3), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_ent_977 : DagTree :=
  DagTree.entry 8591769611 7518289988 85920321680 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 0), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p8_sub_978 : DagTree := DagTree.split p8_ent_976 94512091271 p8_ent_977

private noncomputable def p8_ent_979 : DagTree :=
  DagTree.entry 8591769750 7518289993 85920321824 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_980 : DagTree :=
  DagTree.entry 8591769754 7518289989 85920321824 [(1, .toTable 2), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p8_ent_981 : DagTree :=
  DagTree.entry 8591769859 7518290112 85920322052 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_sub_982 : DagTree := DagTree.split p8_ent_980 94512091578 p8_ent_981

private noncomputable def p8_sub_983 : DagTree := DagTree.split p8_ent_979 94512091574 p8_sub_982

private noncomputable def p8_sub_984 : DagTree := DagTree.split p8_sub_978 94512091291 p8_sub_983

private noncomputable def p8_sub_985 : DagTree := DagTree.split p8_sub_975 94511280828 p8_sub_984

noncomputable def p8_chunk_986 : DagTree := p8_sub_985

private noncomputable def p8_ent_987 : DagTree :=
  DagTree.entry 8591769863 7518290624 85920322568 [(0, .toTable 3)]

private noncomputable def p8_ent_988 : DagTree :=
  DagTree.entry 8591770374 7518290113 85920322568 [(0, .toTable 3), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_sub_989 : DagTree := DagTree.split p8_ent_987 94512092431 p8_ent_988

private noncomputable def p8_ent_990 : DagTree :=
  DagTree.entry 8591770387 7518290124 85920322592 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p8_ent_991 : DagTree :=
  DagTree.entry 8591770390 7518290121 85920322592 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p8_sub_992 : DagTree := DagTree.split p8_ent_990 94512092979 p8_ent_991

private noncomputable def p8_sub_993 : DagTree := DagTree.split p8_sub_989 94512092942 p8_sub_992

private noncomputable def p8_ent_994 : DagTree :=
  DagTree.entry 8591770394 7518290117 85920322592 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_995 : DagTree :=
  DagTree.entry 8591770382 7518291137 85920323600 [(0, .toTable 2)]

private noncomputable def p8_sub_996 : DagTree := DagTree.split p8_ent_994 94512092986 p8_ent_995

private noncomputable def p8_ent_997 : DagTree :=
  DagTree.entry 8591769607 7518294080 85920325768 [(0, .toTable 0)]

private noncomputable def p8_ent_998 : DagTree :=
  DagTree.entry 8591769623 7518294088 85920325792 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 7535071304, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 7535071304, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 24698163272, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 24698163272, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 76237770824, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 76237770824, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_999 : DagTree :=
  DagTree.entry 8591769627 7518294084 85920325792 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963931, opp0 := 7535071300, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595963931, opp0 := 7535071300, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_1000 : DagTree := DagTree.split p8_ent_998 94512095415 p8_ent_999

private noncomputable def p8_sub_1001 : DagTree := DagTree.split p8_ent_997 94512095375 p8_sub_1000

private noncomputable def p8_sub_1002 : DagTree := DagTree.split p8_sub_996 94512093982 p8_sub_1001

private noncomputable def p8_sub_1003 : DagTree := DagTree.split p8_sub_993 94512092982 p8_sub_1002

noncomputable def p8_chunk_1004 : DagTree := p8_sub_1003

noncomputable def p8_node_1005 : DagTree := DagTree.split p8_chunk_986 94512091911 p8_chunk_1004

private noncomputable def p8_ent_1006 : DagTree :=
  DagTree.entry 8591769863 7518294208 85920326152 [(0, .toTable 3)]

private noncomputable def p8_ent_1007 : DagTree :=
  DagTree.entry 8591770382 7518294209 85920326672 []

private noncomputable def p8_sub_1008 : DagTree := DagTree.split p8_ent_1006 94512096015 p8_ent_1007

private noncomputable def p8_ent_1009 : DagTree :=
  DagTree.entry 8591771165 7518294466 85920327712 [(3, .toTable 5), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 7535071682, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 7535071682, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 24698163650, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 24698163650, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 76237771202, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965469, opp0 := 76237771202, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1010 : DagTree :=
  DagTree.entry 8591773846 7518290249 85920326176 [(2, .toTable 2)]

private noncomputable def p8_sub_1011 : DagTree := DagTree.split p8_ent_1009 94512098877 p8_ent_1010

private noncomputable def p8_sub_1012 : DagTree := DagTree.split p8_sub_1008 94512097054 p8_sub_1011

private noncomputable def p8_ent_1013 : DagTree :=
  DagTree.entry 8591773850 7518290245 85920326176 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1014 : DagTree :=
  DagTree.entry 8591773955 7518290116 85920326152 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p8_sub_1015 : DagTree := DagTree.split p8_ent_1013 94512100026 p8_ent_1014

private noncomputable def p8_ent_1016 : DagTree :=
  DagTree.entry 8591773963 7518290628 85920326672 [(2, .toTable 0)]

private noncomputable def p8_ent_1017 : DagTree :=
  DagTree.entry 8591774467 7518290124 85920326672 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p8_ent_1018 : DagTree :=
  DagTree.entry 8591774478 7518291153 85920327712 []

private noncomputable def p8_sub_1019 : DagTree := DagTree.split p8_ent_1017 94512101139 p8_ent_1018

private noncomputable def p8_sub_1020 : DagTree := DagTree.split p8_ent_1016 94512100635 p8_sub_1019

private noncomputable def p8_sub_1021 : DagTree := DagTree.split p8_sub_1015 94512100107 p8_sub_1020

private noncomputable def p8_sub_1022 : DagTree := DagTree.split p8_sub_1012 94512100022 p8_sub_1021

noncomputable def p8_chunk_1023 : DagTree := p8_sub_1022

private noncomputable def p8_ent_1024 : DagTree :=
  DagTree.entry 8591774490 7518291141 85920327712 []

private noncomputable def p8_ent_1025 : DagTree :=
  DagTree.entry 8591774998 7518290633 85920327712 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608552214, opp0 := 7522484937, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608552214, opp0 := 7522484937, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 7535067849, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 7535067849, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 24698159817, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 24698159817, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 76237767369, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595969302, opp0 := 76237767369, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1026 : DagTree := DagTree.split p8_ent_1024 94512102202 p8_ent_1025

private noncomputable def p8_ent_1027 : DagTree :=
  DagTree.entry 8591775258 7518290373 85920327712 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608552474, opp0 := 7522484677, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608552474, opp0 := 7522484677, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 7535067589, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 7535067589, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 24698159557, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 24698159557, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 76237767109, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595969562, opp0 := 76237767109, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1028 : DagTree :=
  DagTree.entry 8591773963 7518298308 85920334352 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_sub_1029 : DagTree := DagTree.split p8_ent_1027 94512102970 p8_ent_1028

private noncomputable def p8_sub_1030 : DagTree := DagTree.split p8_sub_1026 94512102710 p8_sub_1029

private noncomputable def p8_ent_1031 : DagTree :=
  DagTree.entry 8591773979 7518298820 85920334880 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1032 : DagTree :=
  DagTree.entry 8591777819 7518294212 85920334112 [(1, .toTable 1)]

private noncomputable def p8_sub_1033 : DagTree := DagTree.split p8_ent_1031 94512108859 p8_ent_1032

private noncomputable def p8_ent_1034 : DagTree :=
  DagTree.entry 8591778331 7518294468 85920334880 [(2, .toTable 3)]

private noncomputable def p8_ent_1035 : DagTree :=
  DagTree.entry 8591786007 7518302280 85920350368 [(2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 7535079496, next0 := 85941321888, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 7535079496, next0 := 85941321888, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 24698171464, next0 := 103104413856, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 24698171464, next0 := 103104413856, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 76237779016, next0 := 154644021408, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 76237779016, next0 := 154644021408, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1036 : DagTree :=
  DagTree.entry 8591786011 7518302276 85920350368 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980315, opp0 := 7535079492, next0 := 85941321888, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595980315, opp0 := 7535079492, next0 := 85941321888, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_1037 : DagTree := DagTree.split p8_ent_1035 94512136375 p8_ent_1036

private noncomputable def p8_sub_1038 : DagTree := DagTree.split p8_ent_1034 94512113211 p8_sub_1037

private noncomputable def p8_sub_1039 : DagTree := DagTree.split p8_sub_1033 94512111931 p8_sub_1038

private noncomputable def p8_sub_1040 : DagTree := DagTree.split p8_sub_1030 94512108315 p8_sub_1039

noncomputable def p8_chunk_1041 : DagTree := p8_sub_1040

noncomputable def p8_node_1042 : DagTree := DagTree.split p8_chunk_1023 94512102190 p8_chunk_1041

noncomputable def p8_node_1043 : DagTree := DagTree.split p8_node_1005 94512095419 p8_node_1042

noncomputable def p8_node_1044 : DagTree := DagTree.split p8_node_968 94511067260 p8_node_1043

private noncomputable def p8_ent_1045 : DagTree :=
  DagTree.entry 8591786267 7518302404 85920350752 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1046 : DagTree :=
  DagTree.entry 8591790230 7518298441 85920350752 [(1, .toTable 2)]

private noncomputable def p8_sub_1047 : DagTree := DagTree.split p8_ent_1045 94512137019 p8_ent_1046

private noncomputable def p8_ent_1048 : DagTree :=
  DagTree.entry 8591790851 7518298316 85920351248 []

private noncomputable def p8_ent_1049 : DagTree :=
  DagTree.entry 8591786011 7518334980 85920383072 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p8_sub_1050 : DagTree := DagTree.split p8_ent_1048 94512142099 p8_ent_1049

private noncomputable def p8_sub_1051 : DagTree := DagTree.split p8_sub_1047 94512140982 p8_sub_1050

private noncomputable def p8_ent_1052 : DagTree :=
  DagTree.entry 8591786013 7518334978 85920383072 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p8_ent_1053 : DagTree :=
  DagTree.entry 8591786135 7518335048 85920383264 []

private noncomputable def p8_sub_1054 : DagTree := DagTree.split p8_ent_1052 94512169085 p8_ent_1053

private noncomputable def p8_ent_1055 : DagTree :=
  DagTree.entry 8591786141 7518335042 85920383264 []

private noncomputable def p8_ent_1056 : DagTree :=
  DagTree.entry 8591786187 7518334996 85920383264 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_1057 : DagTree := DagTree.split p8_ent_1055 94512169405 p8_ent_1056

private noncomputable def p8_sub_1058 : DagTree := DagTree.split p8_sub_1054 94512169399 p8_sub_1057

private noncomputable def p8_sub_1059 : DagTree := DagTree.split p8_sub_1051 94512169083 p8_sub_1058

noncomputable def p8_chunk_1060 : DagTree := p8_sub_1059

private noncomputable def p8_ent_1061 : DagTree :=
  DagTree.entry 8591786699 7518335252 85920384032 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1062 : DagTree :=
  DagTree.entry 8591803165 7518318786 85920384032 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p8_sub_1063 : DagTree := DagTree.split p8_ent_1061 94512170731 p8_ent_1062

private noncomputable def p8_ent_1064 : DagTree :=
  DagTree.entry 8591807126 7518314825 85920384032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1065 : DagTree :=
  DagTree.entry 8591818899 7518302284 85920383264 [(2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_sub_1066 : DagTree := DagTree.split p8_ent_1064 94512191158 p8_ent_1065

private noncomputable def p8_sub_1067 : DagTree := DagTree.split p8_sub_1063 94512187197 p8_sub_1066

private noncomputable def p8_ent_1068 : DagTree :=
  DagTree.entry 8591822998 7518298953 85920384032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1069 : DagTree :=
  DagTree.entry 8591786443 7518400532 85920449056 [(1, .toTable 1)]

private noncomputable def p8_sub_1070 : DagTree := DagTree.split p8_ent_1068 94512207030 p8_ent_1069

private noncomputable def p8_ent_1071 : DagTree :=
  DagTree.entry 8591787467 7518401044 85920450592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608564683, opp0 := 7522595348, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608564683, opp0 := 7522595348, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 7535178260, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 7535178260, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 24698270228, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 24698270228, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 76237877780, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 76237877780, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1072 : DagTree :=
  DagTree.entry 8591819155 7518367820 85920449056 []

private noncomputable def p8_ent_1073 : DagTree :=
  DagTree.entry 8591851597 7518334994 85920448672 [(3, .toTable 5), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 7535112210, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 7535112210, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 24698204178, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 24698204178, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 76237811730, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596045901, opp0 := 76237811730, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1074 : DagTree := DagTree.split p8_ent_1072 94512268211 p8_ent_1073

private noncomputable def p8_sub_1075 : DagTree := DagTree.split p8_ent_1071 94512238059 p8_sub_1074

private noncomputable def p8_sub_1076 : DagTree := DagTree.split p8_sub_1070 94512235499 p8_sub_1075

private noncomputable def p8_sub_1077 : DagTree := DagTree.split p8_sub_1067 94512202163 p8_sub_1076

noncomputable def p8_chunk_1078 : DagTree := p8_sub_1077

noncomputable def p8_node_1079 : DagTree := DagTree.split p8_chunk_1060 94512169451 p8_chunk_1078

private noncomputable def p8_ent_1080 : DagTree :=
  DagTree.entry 8591869325 7518319186 85920450592 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771738509, opp0 := 7522513490, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25771738509, opp0 := 7522513490, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063629, opp0 := 24698188370, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596063629, opp0 := 24698188370, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063629, opp0 := 76237795922, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596063629, opp0 := 76237795922, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1081 : DagTree :=
  DagTree.entry 8591869579 7518318932 85920450592 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771738763, opp0 := 7522513236, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25771738763, opp0 := 7522513236, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063883, opp0 := 24698188116, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596063883, opp0 := 24698188116, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063883, opp0 := 76237795668, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596063883, opp0 := 76237795668, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1082 : DagTree := DagTree.split p8_ent_1080 94512319917 p8_ent_1081

private noncomputable def p8_ent_1083 : DagTree :=
  DagTree.entry 8591869581 7518318930 85920450592 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771738765, opp0 := 7522513234, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25771738765, opp0 := 7522513234, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063885, opp0 := 24698188114, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596063885, opp0 := 24698188114, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063885, opp0 := 76237795666, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596063885, opp0 := 76237795666, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1084 : DagTree :=
  DagTree.entry 8591889546 7518298965 85920450592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608666762, opp0 := 7522493269, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608666762, opp0 := 7522493269, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596083850, opp0 := 24698168149, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596083850, opp0 := 24698168149, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596083850, opp0 := 76237775701, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596083850, opp0 := 76237775701, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1085 : DagTree := DagTree.split p8_ent_1083 94512320173 p8_ent_1084

private noncomputable def p8_sub_1086 : DagTree := DagTree.split p8_sub_1082 94512320171 p8_sub_1085

private noncomputable def p8_ent_1087 : DagTree :=
  DagTree.entry 8593367041 7516753920 85920383042 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_ent_1088 : DagTree :=
  DagTree.entry 8593367045 7516753922 85920383048 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_sub_1089 : DagTree := DagTree.split p8_ent_1087 94513750083 p8_ent_1088

private noncomputable def p8_ent_1090 : DagTree :=
  DagTree.entry 8593367061 7516753930 85920383072 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_ent_1091 : DagTree :=
  DagTree.entry 8593367053 7516819458 85920448592 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_ent_1092 : DagTree :=
  DagTree.entry 8593367361 7516819584 85920449026 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p8_sub_1093 : DagTree := DagTree.split p8_ent_1091 94513815645 p8_ent_1092

private noncomputable def p8_sub_1094 : DagTree := DagTree.split p8_ent_1090 94513750133 p8_sub_1093

private noncomputable def p8_sub_1095 : DagTree := DagTree.split p8_sub_1089 94513750093 p8_sub_1094

private noncomputable def p8_sub_1096 : DagTree := DagTree.split p8_sub_1086 94512340138 p8_sub_1095

noncomputable def p8_chunk_1097 : DagTree := p8_sub_1096

private noncomputable def p8_ent_1098 : DagTree :=
  DagTree.entry 8590733404 7523532803 85924528288 [(4, .toTable 1)]

private noncomputable def p8_ent_1099 : DagTree :=
  DagTree.entry 8590832284 7523549507 85924643872 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8607609500, opp0 := 7523550531, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8607609500, opp0 := 7523550531, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 24703418691, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 5259520, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 24703418691, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 2995935, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 76243026243, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 76243026243, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1100 : DagTree := DagTree.split p8_ent_1098 94515261692 p8_ent_1099

private noncomputable def p8_ent_1101 : DagTree :=
  DagTree.entry 8591769607 7522484288 85924515976 [(0, .toTable 2)]

private noncomputable def p8_ent_1102 : DagTree :=
  DagTree.entry 8591769863 7522484416 85924516360 [(0, .toTable 2)]

private noncomputable def p8_sub_1103 : DagTree := DagTree.split p8_ent_1101 94516285583 p8_ent_1102

private noncomputable def p8_sub_1104 : DagTree := DagTree.split p8_sub_1100 94515476156 p8_sub_1103

private noncomputable def p8_ent_1105 : DagTree :=
  DagTree.entry 8591770006 7522484297 85924516384 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 7539261513, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 7539261513, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24702353481, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24702353481, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76241961033, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 76241961033, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1106 : DagTree :=
  DagTree.entry 8591770382 7522484417 85924516880 [(0, .toTable 1)]

private noncomputable def p8_sub_1107 : DagTree := DagTree.split p8_ent_1105 94516286390 p8_ent_1106

private noncomputable def p8_ent_1108 : DagTree :=
  DagTree.entry 8591770909 7522484930 85924517920 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 7539262146, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 7539262146, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 24702354114, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 24702354114, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76241961666, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775005, opp0 := 76241961666, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1109 : DagTree :=
  DagTree.entry 8591771030 7522484809 85924517920 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 7539262025, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 7539262025, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24702353993, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24702353993, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76241961545, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 76241961545, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1110 : DagTree :=
  DagTree.entry 8591771406 7522484433 85924517920 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 7539261649, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 7539261649, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24702353617, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24702353617, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76241961169, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76241961169, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1111 : DagTree := DagTree.split p8_ent_1109 94516288950 p8_ent_1110

private noncomputable def p8_sub_1112 : DagTree := DagTree.split p8_ent_1108 94516288829 p8_sub_1111

private noncomputable def p8_sub_1113 : DagTree := DagTree.split p8_sub_1107 94516287262 p8_sub_1112

private noncomputable def p8_sub_1114 : DagTree := DagTree.split p8_sub_1104 94516286223 p8_sub_1113

noncomputable def p8_chunk_1115 : DagTree := p8_sub_1114

noncomputable def p8_node_1116 : DagTree := DagTree.split p8_chunk_1097 94513816387 p8_chunk_1115

noncomputable def p8_node_1117 : DagTree := DagTree.split p8_node_1079 94512300269 p8_node_1116

private noncomputable def p8_ent_1118 : DagTree :=
  DagTree.entry 8591771418 7522484421 85924517920 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 7539261637, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 7539261637, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24702353605, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24702353605, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76241961157, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76241961157, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1119 : DagTree :=
  DagTree.entry 8591769751 7522488392 85924520224 [(2, .toTable 2)]

private noncomputable def p8_sub_1120 : DagTree := DagTree.split p8_ent_1118 94516289338 p8_ent_1119

private noncomputable def p8_ent_1121 : DagTree :=
  DagTree.entry 8591769755 7522488388 85924520224 [(2, .toTable 2)]

private noncomputable def p8_ent_1122 : DagTree :=
  DagTree.entry 8591773703 7522484296 85924520080 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608550919, opp0 := 7522484312, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608550919, opp0 := 7522484312, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 7539261512, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 7539261512, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 24702353480, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 24702353480, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 76241961032, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591773719, opp0 := 76241961032, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1123 : DagTree := DagTree.split p8_ent_1121 94516289979 p8_ent_1122

private noncomputable def p8_sub_1124 : DagTree := DagTree.split p8_sub_1120 94516289975 p8_sub_1123

private noncomputable def p8_ent_1125 : DagTree :=
  DagTree.entry 8591773707 7522484292 85924520080 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608550923, opp0 := 7522484308, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608550923, opp0 := 7522484308, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 7539261508, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 7539261508, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 24702353476, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 24702353476, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 76241961028, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591773723, opp0 := 76241961028, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1126 : DagTree :=
  DagTree.entry 8591773850 7522484293 85924520224 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_1127 : DagTree := DagTree.split p8_ent_1125 94516293787 p8_ent_1126

private noncomputable def p8_ent_1128 : DagTree :=
  DagTree.entry 8591773959 7522484424 85924520464 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608551175, opp0 := 7522484440, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608551175, opp0 := 7522484440, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 7539261640, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 7539261640, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 24702353608, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 24702353608, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 76241961160, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591773975, opp0 := 76241961160, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1129 : DagTree :=
  DagTree.entry 8591773963 7522484420 85924520464 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_ent_1130 : DagTree :=
  DagTree.entry 8591774483 7522484428 85924520992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608551699, opp0 := 7522485452, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608551699, opp0 := 7522485452, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 7539261644, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 7539261644, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 24702353612, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 24702353612, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 76241961164, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 76241961164, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1131 : DagTree := DagTree.split p8_ent_1129 94516294427 p8_ent_1130

private noncomputable def p8_sub_1132 : DagTree := DagTree.split p8_ent_1128 94516294423 p8_sub_1131

private noncomputable def p8_sub_1133 : DagTree := DagTree.split p8_sub_1127 94516294074 p8_sub_1132

private noncomputable def p8_sub_1134 : DagTree := DagTree.split p8_sub_1124 94516293783 p8_sub_1133

noncomputable def p8_chunk_1135 : DagTree := p8_sub_1134

private noncomputable def p8_ent_1136 : DagTree :=
  DagTree.entry 8591774486 7522484425 85924520992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608551702, opp0 := 7522485449, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608551702, opp0 := 7522485449, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 7539261641, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 7539261641, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 24702353609, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 24702353609, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76241961161, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775510, opp0 := 76241961161, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1137 : DagTree :=
  DagTree.entry 8591786135 7522496584 85924544800 []

private noncomputable def p8_sub_1138 : DagTree := DagTree.split p8_ent_1136 94516295478 p8_ent_1137

private noncomputable def p8_ent_1139 : DagTree :=
  DagTree.entry 8591786139 7522496580 85924544800 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 7539273796, next0 := 85941322272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 7539273796, next0 := 85941322272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24702365764, next0 := 103104414240, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24702365764, next0 := 103104414240, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76241973316, next0 := 154644021792, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 76241973316, next0 := 154644021792, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1140 : DagTree :=
  DagTree.entry 8591786075 7522529284 85924577440 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p8_sub_1141 : DagTree := DagTree.split p8_ent_1139 94516330939 p8_ent_1140

private noncomputable def p8_sub_1142 : DagTree := DagTree.split p8_sub_1138 94516330935 p8_sub_1141

private noncomputable def p8_ent_1143 : DagTree :=
  DagTree.entry 8591786331 7522529412 85924577824 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1144 : DagTree :=
  DagTree.entry 8591786395 7522529348 85924577824 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_1145 : DagTree := DagTree.split p8_ent_1143 94516364155 p8_ent_1144

private noncomputable def p8_ent_1146 : DagTree :=
  DagTree.entry 8591786443 7522529300 85924577824 [(1, .toTable 1)]

private noncomputable def p8_ent_1147 : DagTree :=
  DagTree.entry 8591787467 7522529812 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608564683, opp0 := 7522595348, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608564683, opp0 := 7522595348, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 7539307028, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 7539307028, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24702398996, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24702398996, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76242006548, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 76242006548, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1148 : DagTree :=
  DagTree.entry 8591804189 7522513090 85924579360 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771673373, opp0 := 7522578626, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25771673373, opp0 := 7522578626, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591869725, opp0 := 24702382274, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8591869725, opp0 := 24702382274, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p8_sub_1149 : DagTree := DagTree.split p8_ent_1147 94516366827 p8_ent_1148

private noncomputable def p8_sub_1150 : DagTree := DagTree.split p8_ent_1146 94516364267 p8_sub_1149

private noncomputable def p8_sub_1151 : DagTree := DagTree.split p8_sub_1145 94516364219 p8_sub_1150

private noncomputable def p8_sub_1152 : DagTree := DagTree.split p8_sub_1142 94516363515 p8_sub_1151

noncomputable def p8_chunk_1153 : DagTree := p8_sub_1152

noncomputable def p8_node_1154 : DagTree := DagTree.split p8_chunk_1135 94516295475 p8_chunk_1153

private noncomputable def p8_ent_1155 : DagTree :=
  DagTree.entry 8591818763 7522496516 85924577360 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p8_ent_1156 : DagTree :=
  DagTree.entry 8591818835 7522496524 85924577440 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p8_sub_1157 : DagTree := DagTree.split p8_ent_1155 94516396123 p8_ent_1156

private noncomputable def p8_ent_1158 : DagTree :=
  DagTree.entry 8591818838 7522496521 85924577440 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p8_ent_1159 : DagTree :=
  DagTree.entry 8591818842 7522496517 85924577440 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p8_sub_1160 : DagTree := DagTree.split p8_ent_1158 94516396278 p8_ent_1159

private noncomputable def p8_sub_1161 : DagTree := DagTree.split p8_sub_1157 94516396275 p8_sub_1160

private noncomputable def p8_ent_1162 : DagTree :=
  DagTree.entry 8591819091 7522496652 85924577824 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1163 : DagTree :=
  DagTree.entry 8591819098 7522496645 85924577824 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_sub_1164 : DagTree := DagTree.split p8_ent_1162 94516396915 p8_ent_1163

private noncomputable def p8_ent_1165 : DagTree :=
  DagTree.entry 8591819155 7522496588 85924577824 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p8_ent_1166 : DagTree :=
  DagTree.entry 8591824022 7522493257 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608601238, opp0 := 7522558793, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608601238, opp0 := 7522558793, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 24702362441, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 24702362441, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 76241969993, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591889558, opp0 := 76241969993, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1167 : DagTree :=
  DagTree.entry 8591786203 7522594820 85924643104 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 7539372036, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 7539372036, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 24702464004, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4260352, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 24702464004, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995103, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 76242071556, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591786459, opp0 := 76242071556, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1168 : DagTree := DagTree.split p8_ent_1166 94516403382 p8_ent_1167

private noncomputable def p8_sub_1169 : DagTree := DagTree.split p8_ent_1165 94516396979 p8_sub_1168

private noncomputable def p8_sub_1170 : DagTree := DagTree.split p8_sub_1164 94516396922 p8_sub_1169

private noncomputable def p8_sub_1171 : DagTree := DagTree.split p8_sub_1161 94516396282 p8_sub_1170

noncomputable def p8_chunk_1172 : DagTree := p8_sub_1171

private noncomputable def p8_ent_1173 : DagTree :=
  DagTree.entry 8591818827 7522562052 85924642960 [(0, .toTable 4), (1, .toTable 1), (4, .toTable 0), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p8_ent_1174 : DagTree :=
  DagTree.entry 8591818963 7522562060 85924643104 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 7539339276, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 7539339276, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24702431244, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24702431244, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 76242038796, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 76242038796, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1175 : DagTree := DagTree.split p8_ent_1173 94516461787 p8_ent_1174

private noncomputable def p8_ent_1176 : DagTree :=
  DagTree.entry 8591818966 7522562057 85924643104 []

private noncomputable def p8_ent_1177 : DagTree :=
  DagTree.entry 8591818970 7522562053 85924643104 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 7539339269, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 7539339269, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24702431237, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24702431237, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 76242038789, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 76242038789, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1178 : DagTree := DagTree.split p8_ent_1176 94516462070 p8_ent_1177

private noncomputable def p8_sub_1179 : DagTree := DagTree.split p8_sub_1175 94516462067 p8_sub_1178

private noncomputable def p8_ent_1180 : DagTree :=
  DagTree.entry 8591819083 7522562180 85924643344 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 7522562196, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 7522562196, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 7539339396, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 7539339396, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 76242038916, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 76242038916, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_ent_1181 : DagTree :=
  DagTree.entry 8591819099 7522562692 85924643872 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596315, opp0 := 7522563716, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608596315, opp0 := 7522563716, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 7539339908, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 7539339908, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24702431876, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24702431876, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 76242039428, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 76242039428, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p8_sub_1182 : DagTree := DagTree.split p8_ent_1180 94516462427 p8_ent_1181

private noncomputable def p8_ent_1183 : DagTree :=
  DagTree.entry 8591851549 7522529282 85924642912 [(1, .toTable 5), (4, .toTable 4), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p8_ent_1184 : DagTree :=
  DagTree.entry 8591884299 7522496532 85924642912 [(1, .toTable 5), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608661515, opp0 := 24702365716, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8608661515, opp0 := 24702365716, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p8_ent_1185 : DagTree :=
  DagTree.entry 8593367053 7520948226 85924577360 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p8_sub_1186 : DagTree := DagTree.split p8_ent_1184 94516527211 p8_ent_1185

private noncomputable def p8_sub_1187 : DagTree := DagTree.split p8_ent_1183 94516494461 p8_sub_1186

private noncomputable def p8_sub_1188 : DagTree := DagTree.split p8_sub_1182 94516462971 p8_sub_1187

private noncomputable def p8_sub_1189 : DagTree := DagTree.split p8_sub_1179 94516462074 p8_sub_1188

noncomputable def p8_chunk_1190 : DagTree := p8_sub_1189

noncomputable def p8_node_1191 : DagTree := DagTree.split p8_chunk_1172 94516429307 p8_chunk_1190

noncomputable def p8_node_1192 : DagTree := DagTree.split p8_node_1154 94516383549 p8_node_1191

noncomputable def p8_node_1193 : DagTree := DagTree.split p8_node_1117 94516289326 p8_node_1192

noncomputable def p8_node_1194 : DagTree := DagTree.split p8_node_1044 94512136379 p8_node_1193

noncomputable def p8_node_1195 : DagTree := DagTree.split p8_node_895 93861532522 p8_node_1194

noncomputable def p8_node_1196 : DagTree := DagTree.split p8_node_596 89738460604 p8_node_1195

noncomputable def part_8 : DagTree := p8_node_1196

end LeanC4PL.Exports.B7x5Draw1
