import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p3_ent_0 : DagTree :=
  DagTree.entry 1835287 1075840712 70887938080 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565896, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_1 : DagTree :=
  DagTree.entry 1835291 1075840708 70887938080 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_sub_2 : DagTree := DagTree.split p3_ent_0 70889773367 p3_ent_1

private noncomputable def p3_ent_3 : DagTree :=
  DagTree.entry 1835293 1075840706 70887938080 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565890, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_4 : DagTree :=
  DagTree.entry 1835527 1075840448 70887938056 [(0, .toTable 0)]

private noncomputable def p3_sub_5 : DagTree := DagTree.split p3_ent_3 70889773373 p3_ent_4

private noncomputable def p3_sub_6 : DagTree := DagTree.split p3_sub_2 70889773371 p3_sub_5

private noncomputable def p3_ent_7 : DagTree :=
  DagTree.entry 1835543 1075840456 70887938080 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795317192, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565376, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795317192, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_8 : DagTree :=
  DagTree.entry 1835782 1075840193 70887938056 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795316929, next0 := 139624192008, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795316929, next0 := 139624192008, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_9 : DagTree := DagTree.split p3_ent_7 70889773623 p3_ent_8

private noncomputable def p3_ent_10 : DagTree :=
  DagTree.entry 1835798 1075840201 70887938080 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795316937, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795316937, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_11 : DagTree :=
  DagTree.entry 1835802 1075840197 70887938080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130944, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6124511, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69795316933, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69795316933, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_12 : DagTree := DagTree.split p3_ent_10 70889773878 p3_ent_11

private noncomputable def p3_sub_13 : DagTree := DagTree.split p3_sub_9 70889773838 p3_sub_12

private noncomputable def p3_sub_14 : DagTree := DagTree.split p3_sub_6 70889773583 p3_sub_13

noncomputable def p3_chunk_15 : DagTree := p3_sub_14

private noncomputable def p3_ent_16 : DagTree :=
  DagTree.entry 1836299 1075839700 70887938080 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_ent_17 : DagTree :=
  DagTree.entry 1836302 1075839697 70887938080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313038, opp0 := 1080034001, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313038, opp0 := 1080034001, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613518, opp0 := 69795316433, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565889, 65, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613518, opp0 := 69795316433, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689566, 798850, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_18 : DagTree := DagTree.split p3_ent_16 70889774379 p3_ent_17

private noncomputable def p3_ent_19 : DagTree :=
  DagTree.entry 1836310 1075839689 70887938080 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613526, opp0 := 69795316425, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565897, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613526, opp0 := 69795316425, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689558, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_20 : DagTree :=
  DagTree.entry 1836426 1075839573 70887938080 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_sub_21 : DagTree := DagTree.split p3_ent_19 70889774390 p3_ent_20

private noncomputable def p3_sub_22 : DagTree := DagTree.split p3_sub_18 70889774382 p3_sub_21

private noncomputable def p3_ent_23 : DagTree :=
  DagTree.entry 1836570 1075839429 70887938080 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613786, opp0 := 69795316165, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565381, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613786, opp0 := 69795316165, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690074, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_24 : DagTree :=
  DagTree.entry 1836810 1075839189 70887938080 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313546, opp0 := 1080033493, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313546, opp0 := 1080033493, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18614026, opp0 := 69795315925, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565377, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18614026, opp0 := 69795315925, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_25 : DagTree := DagTree.split p3_ent_23 70889774650 p3_ent_24

private noncomputable def p3_ent_26 : DagTree :=
  DagTree.entry 1835037 1075843266 70887940384 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_27 : DagTree :=
  DagTree.entry 1835275 1075843268 70887940624 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p3_ent_28 : DagTree :=
  DagTree.entry 1835549 1075843522 70887941152 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 52))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612765, opp0 := 69795320258, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612765, opp0 := 69795320258, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_29 : DagTree := DagTree.split p3_ent_27 70889775899 p3_ent_28

private noncomputable def p3_sub_30 : DagTree := DagTree.split p3_ent_26 70889775421 p3_sub_29

private noncomputable def p3_sub_31 : DagTree := DagTree.split p3_sub_25 70889774890 p3_sub_30

private noncomputable def p3_sub_32 : DagTree := DagTree.split p3_sub_22 70889774506 p3_sub_31

noncomputable def p3_chunk_33 : DagTree := p3_sub_32

noncomputable def p3_node_34 : DagTree := DagTree.split p3_chunk_15 70889773882 p3_chunk_33

private noncomputable def p3_ent_35 : DagTree :=
  DagTree.entry 1835795 1075843276 70887941152 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_36 : DagTree :=
  DagTree.entry 1835293 1075851458 70887948832 [(2, .toTable 2)]

private noncomputable def p3_sub_37 : DagTree := DagTree.split p3_ent_35 70889776947 p3_ent_36

private noncomputable def p3_ent_38 : DagTree :=
  DagTree.entry 1835413 1075851338 70887948832 [(2, .toTable 2)]

private noncomputable def p3_ent_39 : DagTree :=
  DagTree.entry 1851403 1075851332 70887964816 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1075851348, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1075851348, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1080045636, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1080045636, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851419, opp0 := 1092628548, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 798912, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1851419, opp0 := 1092628548, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7456543, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628619, opp0 := 69795328068, next0 := 139624218768, footprint := 9, threats := ⟨786435, 532619, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18628619, opp0 := 69795328068, next0 := 139624218768, footprint := 118, threats := ⟨209429999808, 7722836, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_40 : DagTree := DagTree.split p3_ent_38 70889784245 p3_ent_39

private noncomputable def p3_sub_41 : DagTree := DagTree.split p3_sub_37 70889784125 p3_sub_40

private noncomputable def p3_ent_42 : DagTree :=
  DagTree.entry 1856138 1075847509 70887965728 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857162, opp0 := 1092624725, next0 := 70904743968, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1857162, opp0 := 1092624725, next0 := 70904743968, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_43 : DagTree :=
  DagTree.entry 1851395 1075884032 70887997508 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_44 : DagTree := DagTree.split p3_ent_42 70889821866 p3_ent_43

private noncomputable def p3_ent_45 : DagTree :=
  DagTree.entry 1851403 1075884036 70887997520 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_46 : DagTree :=
  DagTree.entry 1851405 1075884034 70887997520 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 50))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_47 : DagTree :=
  DagTree.entry 1851467 1075884052 70887997600 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1075949588, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1075949588, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1080078356, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1080078356, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917003, opp0 := 1092661268, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1917003, opp0 := 1092661268, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 69795360788, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 0, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 69795360788, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798915, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_48 : DagTree := DagTree.split p3_ent_46 70889848925 p3_ent_47

private noncomputable def p3_sub_49 : DagTree := DagTree.split p3_ent_45 70889848923 p3_sub_48

private noncomputable def p3_sub_50 : DagTree := DagTree.split p3_sub_44 70889848903 p3_sub_49

private noncomputable def p3_sub_51 : DagTree := DagTree.split p3_sub_41 70889816219 p3_sub_50

noncomputable def p3_chunk_52 : DagTree := p3_sub_51

private noncomputable def p3_ent_53 : DagTree :=
  DagTree.entry 1851469 1075884050 70887997600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1075949586, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1075949586, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1080078354, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1080078354, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917005, opp0 := 1092661266, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1917005, opp0 := 1092661266, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 69795360786, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 69795360786, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_54 : DagTree :=
  DagTree.entry 1851477 1075884042 70887997600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1075949578, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1075949578, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1080078346, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1080078346, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917013, opp0 := 1092661258, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1917013, opp0 := 1092661258, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 69795360778, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 69795360778, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_55 : DagTree := DagTree.split p3_ent_53 70889849069 p3_ent_54

private noncomputable def p3_ent_56 : DagTree :=
  DagTree.entry 1851723 1075884180 70887997984 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046027, opp0 := 1075949716, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6046027, opp0 := 1075949716, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1080078484, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1080078484, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1092661396, next0 := 70904840736, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1092661396, next0 := 70904840736, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 69795360916, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 69795360916, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_57 : DagTree :=
  DagTree.entry 1851787 1075884116 70887997984 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046091, opp0 := 1075949652, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6046091, opp0 := 1075949652, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1080078420, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1080078420, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1092661332, next0 := 70904840736, footprint := 72, threats := ⟨206159216640, 798784, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1092661332, next0 := 70904840736, footprint := 55, threats := ⟨3271569603, 7456671, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 69795360852, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 69795360852, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_58 : DagTree := DagTree.split p3_ent_56 70889849707 p3_ent_57

private noncomputable def p3_sub_59 : DagTree := DagTree.split p3_sub_55 70889849077 p3_sub_58

private noncomputable def p3_ent_60 : DagTree :=
  DagTree.entry 1851850 1075884053 70887997984 [(1, .toTable 1)]

private noncomputable def p3_ent_61 : DagTree :=
  DagTree.entry 1852747 1075884692 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047051, opp0 := 1075950228, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047051, opp0 := 1075950228, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1080078996, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1080078996, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1092661908, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1092661908, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 69795361428, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 69795361428, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_62 : DagTree := DagTree.split p3_ent_60 70889849834 p3_ent_61

private noncomputable def p3_ent_63 : DagTree :=
  DagTree.entry 1852811 1075884628 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047115, opp0 := 1075950164, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047115, opp0 := 1075950164, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1080078932, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1080078932, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1092661844, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 798784, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1092661844, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7456671, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 69795361364, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 69795361364, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_64 : DagTree :=
  DagTree.entry 1852874 1075884565 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047178, opp0 := 1075950101, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047178, opp0 := 1075950101, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1080078869, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1080078869, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1092661781, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1092661781, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 69795361301, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 69795361301, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_65 : DagTree :=
  DagTree.entry 1868061 1075867842 70887997984 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645277, opp0 := 69795344578, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565890, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645277, opp0 := 69795344578, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_66 : DagTree := DagTree.split p3_ent_64 70889852394 p3_ent_65

private noncomputable def p3_sub_67 : DagTree := DagTree.split p3_ent_63 70889852331 p3_sub_66

private noncomputable def p3_sub_68 : DagTree := DagTree.split p3_sub_62 70889852267 p3_sub_67

private noncomputable def p3_sub_69 : DagTree := DagTree.split p3_sub_59 70889849771 p3_sub_68

noncomputable def p3_chunk_70 : DagTree := p3_sub_69

noncomputable def p3_node_71 : DagTree := DagTree.split p3_chunk_52 70889849067 p3_chunk_70

noncomputable def p3_node_72 : DagTree := DagTree.split p3_node_34 70889776701 p3_node_71

private noncomputable def p3_ent_73 : DagTree :=
  DagTree.entry 1868171 1075867732 70887997984 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p3_ent_74 : DagTree :=
  DagTree.entry 1868173 1075867730 70887997984 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645389, opp0 := 69795344466, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565760, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645389, opp0 := 69795344466, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689695, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_75 : DagTree := DagTree.split p3_ent_73 70889866155 p3_ent_74

private noncomputable def p3_ent_76 : DagTree :=
  DagTree.entry 1868181 1075867722 70887997984 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645397, opp0 := 69795344458, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565768, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645397, opp0 := 69795344458, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689687, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_77 : DagTree :=
  DagTree.entry 1869197 1075868242 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063501, opp0 := 1075933778, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063501, opp0 := 1075933778, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934733, opp0 := 1080062546, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934733, opp0 := 1080062546, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646413, opp0 := 69795344978, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565760, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646413, opp0 := 69795344978, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689695, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_78 : DagTree := DagTree.split p3_ent_76 70889866165 p3_ent_77

private noncomputable def p3_sub_79 : DagTree := DagTree.split p3_sub_75 70889866157 p3_sub_78

private noncomputable def p3_ent_80 : DagTree :=
  DagTree.entry 1869451 1075867988 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063755, opp0 := 1075933524, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063755, opp0 := 1075933524, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934987, opp0 := 1080062292, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934987, opp0 := 1080062292, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646667, opp0 := 69795344724, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565252, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646667, opp0 := 69795344724, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690203, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_81 : DagTree :=
  DagTree.entry 1869453 1075867986 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063757, opp0 := 1075933522, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063757, opp0 := 1075933522, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934989, opp0 := 1080062290, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934989, opp0 := 1080062290, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646669, opp0 := 69795344722, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565248, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646669, opp0 := 69795344722, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690207, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_82 : DagTree := DagTree.split p3_ent_80 70889868971 p3_ent_81

private noncomputable def p3_ent_83 : DagTree :=
  DagTree.entry 1884291 1075851340 70887997712 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_84 : DagTree :=
  DagTree.entry 1884547 1075851356 70887997984 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950083, opp0 := 1080045660, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1950083, opp0 := 1080045660, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_85 : DagTree :=
  DagTree.entry 1884554 1075851349 70887997984 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950090, opp0 := 1080045653, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1950090, opp0 := 1080045653, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_86 : DagTree := DagTree.split p3_ent_84 70889882531 p3_ent_85

private noncomputable def p3_sub_87 : DagTree := DagTree.split p3_ent_83 70889882003 p3_sub_86

private noncomputable def p3_sub_88 : DagTree := DagTree.split p3_sub_82 70889868973 p3_sub_87

private noncomputable def p3_sub_89 : DagTree := DagTree.split p3_sub_79 70889868717 p3_sub_88

noncomputable def p3_chunk_90 : DagTree := p3_sub_89

private noncomputable def p3_ent_91 : DagTree :=
  DagTree.entry 1889418 1075848021 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083722, opp0 := 1075913557, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6083722, opp0 := 1075913557, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954954, opp0 := 1080042325, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1954954, opp0 := 1080042325, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18666634, opp0 := 69795324757, next0 := 139624253472, footprint := 12, threats := ⟨798720, 532997, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18666634, opp0 := 69795324757, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722458, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_92 : DagTree :=
  DagTree.entry 1851399 1075949568 70888063048 [(0, .toTable 0)]

private noncomputable def p3_sub_93 : DagTree := DagTree.split p3_ent_91 70889888938 p3_ent_92

private noncomputable def p3_ent_94 : DagTree :=
  DagTree.entry 1851415 1075949576 70888063072 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1075949640, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1075949640, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1092726792, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1092726792, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533128, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722327, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_95 : DagTree :=
  DagTree.entry 1851419 1075949572 70888063072 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1075949636, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1075949636, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1092726788, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1092726788, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_sub_96 : DagTree := DagTree.split p3_ent_94 70889914487 p3_ent_95

private noncomputable def p3_sub_97 : DagTree := DagTree.split p3_sub_93 70889914447 p3_sub_96

private noncomputable def p3_ent_98 : DagTree :=
  DagTree.entry 1851421 1075949570 70888063072 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1075949634, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1075949634, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1092726786, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1092726786, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533122, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722333, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_99 : DagTree :=
  DagTree.entry 1884307 1075916876 70888063264 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1092694092, next0 := 70904840736, footprint := 72, threats := ⟨206159216640, 798784, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1092694092, next0 := 70904840736, footprint := 55, threats := ⟨3271569603, 7456671, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69795393612, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2895936, 4160, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69795393612, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5359519, 794755, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_100 : DagTree := DagTree.split p3_ent_98 70889914493 p3_ent_99

private noncomputable def p3_ent_101 : DagTree :=
  DagTree.entry 798748 1081081859 70892142688 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_102 : DagTree :=
  DagTree.entry 798876 1081081923 70892142880 [(1, .toTable 1)]

private noncomputable def p3_ent_103 : DagTree :=
  DagTree.entry 799388 1081082179 70892143648 [(2, .toTable 2)]

private noncomputable def p3_sub_104 : DagTree := DagTree.split p3_ent_102 70892941756 p3_ent_103

private noncomputable def p3_sub_105 : DagTree := DagTree.split p3_ent_101 70892941436 p3_sub_104

private noncomputable def p3_sub_106 : DagTree := DagTree.split p3_sub_100 70889947571 p3_sub_105

private noncomputable def p3_sub_107 : DagTree := DagTree.split p3_sub_97 70889914491 p3_sub_106

noncomputable def p3_chunk_108 : DagTree := p3_sub_107

noncomputable def p3_node_109 : DagTree := DagTree.split p3_chunk_90 70889882538 p3_chunk_108

private noncomputable def p3_ent_110 : DagTree :=
  DagTree.entry 811086 1081086081 70892159248 []

private noncomputable def p3_ent_111 : DagTree :=
  DagTree.entry 831516 1081098243 70892191840 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p3_sub_112 : DagTree := DagTree.split p3_ent_110 70892970334 p3_ent_111

private noncomputable def p3_ent_113 : DagTree :=
  DagTree.entry 831644 1081098307 70892192032 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 897180, opp0 := 1081098563, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 897180, opp0 := 1081098563, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_114 : DagTree :=
  DagTree.entry 832156 1081098563 70892192800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 897692, opp0 := 1081099587, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 897692, opp0 := 1081099587, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 833180, opp0 := 1081164099, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 833180, opp0 := 1081164099, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p3_sub_115 : DagTree := DagTree.split p3_ent_113 70893023676 p3_ent_114

private noncomputable def p3_sub_116 : DagTree := DagTree.split p3_sub_112 70893023356 p3_sub_115

private noncomputable def p3_ent_117 : DagTree :=
  DagTree.entry 1835022 1080033345 70892130448 [(0, .toTable 1)]

private noncomputable def p3_ent_118 : DagTree :=
  DagTree.entry 1835015 1080033472 70892130568 [(0, .toTable 1)]

private noncomputable def p3_sub_119 : DagTree := DagTree.split p3_ent_117 70893965470 p3_ent_118

private noncomputable def p3_ent_120 : DagTree :=
  DagTree.entry 1835150 1080033361 70892130592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721311886, opp0 := 1080033617, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721311886, opp0 := 1080033617, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 50))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p3_ent_121 : DagTree :=
  DagTree.entry 1835158 1080033353 70892130592 [(1, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_ent_122 : DagTree :=
  DagTree.entry 1835162 1080033349 70892130592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721311898, opp0 := 1080033605, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721311898, opp0 := 1080033605, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_sub_123 : DagTree := DagTree.split p3_ent_121 70893965750 p3_ent_122

private noncomputable def p3_sub_124 : DagTree := DagTree.split p3_ent_120 70893965742 p3_sub_123

private noncomputable def p3_sub_125 : DagTree := DagTree.split p3_sub_119 70893965583 p3_sub_124

private noncomputable def p3_sub_126 : DagTree := DagTree.split p3_sub_116 70893024956 p3_sub_125

noncomputable def p3_chunk_127 : DagTree := p3_sub_126

private noncomputable def p3_ent_128 : DagTree :=
  DagTree.entry 1835271 1080033480 70892130832 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69799510216, next0 := 139628384784, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69799510216, next0 := 139628384784, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_129 : DagTree :=
  DagTree.entry 1835275 1080033476 70892130832 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (1, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p3_sub_130 : DagTree := DagTree.split p3_ent_128 70893966103 p3_ent_129

private noncomputable def p3_ent_131 : DagTree :=
  DagTree.entry 1835271 1080033984 70892131336 [(0, .toTable 0)]

private noncomputable def p3_ent_132 : DagTree :=
  DagTree.entry 1835287 1080033992 70892131360 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_133 : DagTree := DagTree.split p3_ent_131 70893966607 p3_ent_132

private noncomputable def p3_sub_134 : DagTree := DagTree.split p3_sub_130 70893966107 p3_sub_133

private noncomputable def p3_ent_135 : DagTree :=
  DagTree.entry 1835291 1080033988 70892131360 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_ent_136 : DagTree :=
  DagTree.entry 1835293 1080033986 70892131360 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_137 : DagTree := DagTree.split p3_ent_135 70893966651 p3_ent_136

private noncomputable def p3_ent_138 : DagTree :=
  DagTree.entry 1835527 1080033728 70892131336 [(0, .toTable 0)]

private noncomputable def p3_ent_139 : DagTree :=
  DagTree.entry 1835543 1080033736 70892131360 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69799510472, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69799510472, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_140 : DagTree :=
  DagTree.entry 1835782 1080033473 70892131336 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_141 : DagTree := DagTree.split p3_ent_139 70893966903 p3_ent_140

private noncomputable def p3_sub_142 : DagTree := DagTree.split p3_ent_138 70893966863 p3_sub_141

private noncomputable def p3_sub_143 : DagTree := DagTree.split p3_sub_137 70893966653 p3_sub_142

private noncomputable def p3_sub_144 : DagTree := DagTree.split p3_sub_134 70893966647 p3_sub_143

noncomputable def p3_chunk_145 : DagTree := p3_sub_144

noncomputable def p3_node_146 : DagTree := DagTree.split p3_chunk_127 70893965754 p3_chunk_145

noncomputable def p3_node_147 : DagTree := DagTree.split p3_node_109 70892943036 p3_node_146

noncomputable def p3_node_148 : DagTree := DagTree.split p3_node_72 70889866045 p3_node_147

private noncomputable def p3_ent_149 : DagTree :=
  DagTree.entry 1835795 1080033484 70892131360 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69799510220, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69799510220, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_150 : DagTree :=
  DagTree.entry 1835798 1080033481 70892131360 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_151 : DagTree := DagTree.split p3_ent_149 70893967155 p3_ent_150

private noncomputable def p3_ent_152 : DagTree :=
  DagTree.entry 1835802 1080033477 70892131360 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130944, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6124511, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_153 : DagTree :=
  DagTree.entry 1835790 1080034497 70892132368 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312526, opp0 := 1080034513, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130960, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312526, opp0 := 1080034513, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6124495, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_154 : DagTree := DagTree.split p3_ent_152 70893967162 p3_ent_153

private noncomputable def p3_sub_155 : DagTree := DagTree.split p3_sub_151 70893967158 p3_sub_154

private noncomputable def p3_ent_156 : DagTree :=
  DagTree.entry 1835293 1080037570 70892134944 []

private noncomputable def p3_ent_157 : DagTree :=
  DagTree.entry 1835405 1080037458 70892134944 []

private noncomputable def p3_sub_158 : DagTree := DagTree.split p3_ent_156 70893970237 p3_ent_157

private noncomputable def p3_ent_159 : DagTree :=
  DagTree.entry 1835413 1080037450 70892134944 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802709, opp0 := 3227521098, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296802709, opp0 := 3227521098, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_ent_160 : DagTree :=
  DagTree.entry 1839254 1080033609 70892134944 [(2, .toTable 2)]

private noncomputable def p3_sub_161 : DagTree := DagTree.split p3_ent_159 70893970357 p3_ent_160

private noncomputable def p3_sub_162 : DagTree := DagTree.split p3_sub_158 70893970349 p3_sub_161

private noncomputable def p3_sub_163 : DagTree := DagTree.split p3_sub_155 70893968158 p3_sub_162

noncomputable def p3_chunk_164 : DagTree := p3_sub_163

private noncomputable def p3_ent_165 : DagTree :=
  DagTree.entry 1839894 1080034505 70892136480 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_ent_166 : DagTree :=
  DagTree.entry 1840406 1080033993 70892136480 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807702, opp0 := 3227517641, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807702, opp0 := 3227517641, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_sub_167 : DagTree := DagTree.split p3_ent_165 70893976374 p3_ent_166

private noncomputable def p3_ent_168 : DagTree :=
  DagTree.entry 1840666 1080033733 70892136480 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807962, opp0 := 3227517381, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807962, opp0 := 3227517381, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_ent_169 : DagTree :=
  DagTree.entry 1851395 1080045568 70892159044 [(0, .toTable 2), (1, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851399, opp0 := 1096822784, next0 := 70908936264, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1851399, opp0 := 1096822784, next0 := 70908936264, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.staticThreat (.steady 52)))]

private noncomputable def p3_sub_170 : DagTree := DagTree.split p3_ent_168 70893977146 p3_ent_169

private noncomputable def p3_sub_171 : DagTree := DagTree.split p3_sub_167 70893976886 p3_sub_170

private noncomputable def p3_ent_172 : DagTree :=
  DagTree.entry 1855638 1080041801 70892159520 [(1, .toTable 2)]

private noncomputable def p3_ent_173 : DagTree :=
  DagTree.entry 1860355 1080037580 70892160016 []

private noncomputable def p3_sub_174 : DagTree := DagTree.split p3_ent_172 70894015158 p3_ent_173

private noncomputable def p3_ent_175 : DagTree :=
  DagTree.entry 1851399 1080078336 70892191816 [(0, .toTable 0)]

private noncomputable def p3_ent_176 : DagTree :=
  DagTree.entry 1851415 1080078344 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080078408, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080078408, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1096855560, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 1096855560, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69799555080, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69799555080, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_177 : DagTree :=
  DagTree.entry 1851419 1080078340 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1080078404, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1080078404, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1096855556, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851483, opp0 := 1096855556, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_sub_178 : DagTree := DagTree.split p3_ent_176 70894043255 p3_ent_177

private noncomputable def p3_sub_179 : DagTree := DagTree.split p3_ent_175 70894043215 p3_sub_178

private noncomputable def p3_sub_180 : DagTree := DagTree.split p3_sub_174 70894020371 p3_sub_179

private noncomputable def p3_sub_181 : DagTree := DagTree.split p3_sub_171 70894010439 p3_sub_180

noncomputable def p3_chunk_182 : DagTree := p3_sub_181

noncomputable def p3_node_183 : DagTree := DagTree.split p3_chunk_164 70893974198 p3_chunk_182

private noncomputable def p3_ent_184 : DagTree :=
  DagTree.entry 1851421 1080078338 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080078402, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080078402, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1096855554, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 1096855554, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69799555074, next0 := 139628445792, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69799555074, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_185 : DagTree :=
  DagTree.entry 1884163 1080045572 70892191816 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661379, opp0 := 1080045636, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661379, opp0 := 1080045636, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661379, opp0 := 1080111108, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661379, opp0 := 1080111108, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884227, opp0 := 1096822788, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884227, opp0 := 1096822788, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661379, opp0 := 69799522308, next0 := 139628445768, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18661379, opp0 := 69799522308, next0 := 139628445768, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_186 : DagTree := DagTree.split p3_ent_184 70894043261 p3_ent_185

private noncomputable def p3_ent_187 : DagTree :=
  DagTree.entry 1884166 1080045569 70892191816 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080045633, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080045633, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080111105, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080111105, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884230, opp0 := 1096822785, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884230, opp0 := 1096822785, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 69799522305, next0 := 139628445768, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 69799522305, next0 := 139628445768, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_188 : DagTree :=
  DagTree.entry 1884179 1080045580 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661395, opp0 := 1080045644, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661395, opp0 := 1080045644, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661395, opp0 := 1080111116, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661395, opp0 := 1080111116, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884243, opp0 := 1096822796, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884243, opp0 := 1096822796, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661395, opp0 := 69799522316, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18661395, opp0 := 69799522316, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_189 : DagTree := DagTree.split p3_ent_187 70894075982 p3_ent_188

private noncomputable def p3_sub_190 : DagTree := DagTree.split p3_sub_186 70894075979 p3_sub_189

private noncomputable def p3_ent_191 : DagTree :=
  DagTree.entry 1884182 1080045577 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080045641, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080045641, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080111113, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080111113, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884246, opp0 := 1096822793, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884246, opp0 := 1096822793, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 69799522313, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 69799522313, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_192 : DagTree :=
  DagTree.entry 1884186 1080045573 70892191840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080045637, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080045637, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080111109, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080111109, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884250, opp0 := 1096822789, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884250, opp0 := 1096822789, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 69799522309, next0 := 139628445792, footprint := 6, threats := ⟨12480, 512, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 69799522309, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254943, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_193 : DagTree := DagTree.split p3_ent_191 70894076022 p3_ent_192

private noncomputable def p3_ent_194 : DagTree :=
  DagTree.entry 1884307 1080045644 70892192032 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1096822860, next0 := 70908969504, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1096822860, next0 := 70908969504, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69799522380, next0 := 139611669024, footprint := 20, threats := ⟨50343936, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69799522380, next0 := 139611669024, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_195 : DagTree :=
  DagTree.entry 1888406 1080042313 70892192800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665622, opp0 := 1080043337, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18665622, opp0 := 1080043337, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1080107849, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1080107849, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1096819529, next0 := 70908971040, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1889430, opp0 := 1096819529, next0 := 70908971040, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69799519049, next0 := 139628446752, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69799519049, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_196 : DagTree :=
  DagTree.entry 5009420 1076920387 70892191888 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_197 : DagTree := DagTree.split p3_ent_195 70894081206 p3_ent_196

private noncomputable def p3_sub_198 : DagTree := DagTree.split p3_ent_194 70894076339 p3_sub_197

private noncomputable def p3_sub_199 : DagTree := DagTree.split p3_sub_193 70894076026 p3_sub_198

private noncomputable def p3_sub_200 : DagTree := DagTree.split p3_sub_190 70894076019 p3_sub_199

noncomputable def p3_chunk_201 : DagTree := p3_sub_200

private noncomputable def p3_ent_202 : DagTree :=
  DagTree.entry 5009548 1076920403 70892192032 [(1, .toTable 1)]

private noncomputable def p3_ent_203 : DagTree :=
  DagTree.entry 5010060 1076920659 70892192800 []

private noncomputable def p3_sub_204 : DagTree := DagTree.split p3_ent_202 70897201580 p3_ent_203

private noncomputable def p3_ent_205 : DagTree :=
  DagTree.entry 5025932 1076904259 70892192272 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091468, opp0 := 1076904275, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5091468, opp0 := 1076904275, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5025948, opp0 := 1076969795, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5025948, opp0 := 1076969795, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p3_ent_206 : DagTree :=
  DagTree.entry 5009436 1076985923 70892257440 [(4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_sub_207 : DagTree := DagTree.split p3_ent_205 70897218204 p3_ent_206

private noncomputable def p3_sub_208 : DagTree := DagTree.split p3_sub_204 70897202860 p3_sub_207

private noncomputable def p3_ent_209 : DagTree :=
  DagTree.entry 5091468 1076904771 70892258320 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5092492, opp0 := 1076904787, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5092492, opp0 := 1076904787, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091484, opp0 := 1076905795, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5091484, opp0 := 1076905795, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 1)]

private noncomputable def p3_ent_210 : DagTree :=
  DagTree.entry 6029578 1075839173 70892130832 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725506314, opp0 := 1075839189, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725506314, opp0 := 1075839189, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_211 : DagTree := DagTree.split p3_ent_209 70897349788 p3_ent_210

private noncomputable def p3_ent_212 : DagTree :=
  DagTree.entry 6029594 1075839685 70892131360 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1075840709, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1075840709, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p3_ent_213 : DagTree :=
  DagTree.entry 6030098 1075839181 70892131360 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807314, opp0 := 69795315917, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 22807314, opp0 := 69795315917, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_214 : DagTree :=
  DagTree.entry 6034194 1075840205 70892136480 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153517842, opp0 := 1092617421, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2153517842, opp0 := 1092617421, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22811410, opp0 := 3223323853, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22811410, opp0 := 3223323853, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_sub_215 : DagTree := DagTree.split p3_ent_213 70898161458 p3_ent_214

private noncomputable def p3_sub_216 : DagTree := DagTree.split p3_ent_212 70898160954 p3_sub_215

private noncomputable def p3_sub_217 : DagTree := DagTree.split p3_sub_211 70898160410 p3_sub_216

private noncomputable def p3_sub_218 : DagTree := DagTree.split p3_sub_208 70897266876 p3_sub_217

noncomputable def p3_chunk_219 : DagTree := p3_sub_218

noncomputable def p3_node_220 : DagTree := DagTree.split p3_chunk_201 70897201308 p3_chunk_219

noncomputable def p3_node_221 : DagTree := DagTree.split p3_node_183 70894043259 p3_node_220

private noncomputable def p3_ent_222 : DagTree :=
  DagTree.entry 6035202 1075839197 70892136480 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6051586, opp0 := 1075847389, next0 := 70892161056, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6051586, opp0 := 1075847389, next0 := 70892161056, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153518850, opp0 := 1092616413, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2153518850, opp0 := 1092616413, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22812418, opp0 := 3223322845, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22812418, opp0 := 3223322845, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_ent_223 : DagTree :=
  DagTree.entry 6045706 1075851269 70892159056 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22822922, opp0 := 1075851333, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 22822922, opp0 := 1075851333, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p3_sub_224 : DagTree := DagTree.split p3_ent_222 70898171682 p3_ent_223

private noncomputable def p3_ent_225 : DagTree :=
  DagTree.entry 6046034 1075851405 70892159520 []

private noncomputable def p3_ent_226 : DagTree :=
  DagTree.entry 6078530 1075851277 70892191888 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075851293, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075851293, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075916813, next0 := 70909034640, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075916813, next0 := 70909034640, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078546, opp0 := 1092628493, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6078546, opp0 := 1092628493, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22855746, opp0 := 69795328013, next0 := 139628445840, footprint := 5, threats := ⟨12291, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 22855746, opp0 := 69795328013, next0 := 139628445840, footprint := 122, threats := ⟨209430773952, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_227 : DagTree := DagTree.split p3_ent_225 70898205554 p3_ent_226

private noncomputable def p3_sub_228 : DagTree := DagTree.split p3_sub_224 70898204762 p3_sub_227

private noncomputable def p3_ent_229 : DagTree :=
  DagTree.entry 815108 1091567619 70902644808 [(2, .toTable 4)]

private noncomputable def p3_ent_230 : DagTree :=
  DagTree.entry 815124 1091567627 70902644832 [(2, .toTable 4)]

private noncomputable def p3_sub_231 : DagTree := DagTree.split p3_ent_229 70903459916 p3_ent_230

private noncomputable def p3_ent_232 : DagTree :=
  DagTree.entry 843776 1091571712 70902677569 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_ent_233 : DagTree :=
  DagTree.entry 798924 1093664787 70904725792 []

private noncomputable def p3_ent_234 : DagTree :=
  DagTree.entry 811086 1093668993 70904742160 []

private noncomputable def p3_sub_235 : DagTree := DagTree.split p3_ent_233 70905524716 p3_ent_234

private noncomputable def p3_sub_236 : DagTree := DagTree.split p3_ent_232 70903521345 p3_sub_235

private noncomputable def p3_sub_237 : DagTree := DagTree.split p3_sub_231 70903459956 p3_sub_236

private noncomputable def p3_sub_238 : DagTree := DagTree.split p3_sub_228 70898270418 p3_sub_237

noncomputable def p3_chunk_239 : DagTree := p3_sub_238

private noncomputable def p3_ent_240 : DagTree :=
  DagTree.entry 811350 1093669001 70904742432 [(1, .toTable 2)]

private noncomputable def p3_ent_241 : DagTree :=
  DagTree.entry 815106 1093664769 70904741956 [(2, .toTable 4)]

private noncomputable def p3_sub_242 : DagTree := DagTree.split p3_ent_240 70905553782 p3_ent_241

private noncomputable def p3_ent_243 : DagTree :=
  DagTree.entry 815116 1093664771 70904741968 [(2, .toTable 4)]

private noncomputable def p3_ent_244 : DagTree :=
  DagTree.entry 844098 1093668993 70904775172 []

private noncomputable def p3_sub_245 : DagTree := DagTree.split p3_ent_243 70905557084 p3_ent_244

private noncomputable def p3_sub_246 : DagTree := DagTree.split p3_sub_242 70905557062 p3_sub_245

private noncomputable def p3_ent_247 : DagTree :=
  DagTree.entry 844118 1093669513 70904775712 []

private noncomputable def p3_ent_248 : DagTree :=
  DagTree.entry 844366 1093669265 70904775712 [(2, .toTable 5)]

private noncomputable def p3_sub_249 : DagTree := DagTree.split p3_ent_247 70905619830 p3_ent_248

private noncomputable def p3_ent_250 : DagTree :=
  DagTree.entry 1368128 1093144576 70904774785 [(2, .toTable 4)]

private noncomputable def p3_ent_251 : DagTree :=
  DagTree.entry 798812 1097859075 70908919968 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_252 : DagTree :=
  DagTree.entry 798940 1097875459 70908936480 []

private noncomputable def p3_sub_253 : DagTree := DagTree.split p3_ent_251 70909718780 p3_ent_252

private noncomputable def p3_sub_254 : DagTree := DagTree.split p3_ent_250 70906142913 p3_sub_253

private noncomputable def p3_sub_255 : DagTree := DagTree.split p3_sub_249 70905620078 p3_sub_254

private noncomputable def p3_sub_256 : DagTree := DagTree.split p3_sub_246 70905619270 p3_sub_255

noncomputable def p3_chunk_257 : DagTree := p3_sub_256

noncomputable def p3_node_258 : DagTree := DagTree.split p3_chunk_239 70905553246 p3_chunk_257

private noncomputable def p3_ent_259 : DagTree :=
  DagTree.entry 6038803 1092621004 70908921888 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p3_ent_260 : DagTree :=
  DagTree.entry 17571969 1074810944 70902644994 []

private noncomputable def p3_sub_261 : DagTree := DagTree.split p3_ent_259 70914960691 p3_ent_260

private noncomputable def p3_ent_262 : DagTree :=
  DagTree.entry 18088000 1074266113 70902616194 [(2, .toTable 4)]

private noncomputable def p3_ent_263 : DagTree :=
  DagTree.entry 18112512 1074302976 70902677569 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 24))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 24))), (3, .toMirror 5), (4, .toTable 4), (5, .toTable 4), (6, .toExpr 5 (C4Expr.staticThreat (.steady 24)))]

private noncomputable def p3_sub_264 : DagTree := DagTree.split p3_ent_262 70920704194 p3_ent_263

private noncomputable def p3_sub_265 : DagTree := DagTree.split p3_sub_261 70920216963 p3_sub_264

private noncomputable def p3_ent_266 : DagTree :=
  DagTree.entry 18088000 1076363264 70904713345 [(2, .toTable 2)]

private noncomputable def p3_ent_267 : DagTree :=
  DagTree.entry 18096192 1076367360 70904725633 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p3_sub_268 : DagTree := DagTree.split p3_ent_266 70922801345 p3_ent_267

private noncomputable def p3_ent_269 : DagTree :=
  DagTree.entry 18112576 1076367361 70904742018 [(0, .toTable 4), (1, .toMirror 5), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137457066048, opp0 := 69795844097, next0 := 277063172226, footprint := 72, threats := ⟨206159216640, 524288, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 137457066048, opp0 := 69795844097, next0 := 277063172226, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_270 : DagTree :=
  DagTree.entry 18112576 1076367488 70904742145 [(0, .toMirror 5), (1, .toTable 2), (2, .toTable 1), (3, .toMirror 5), (4, .toTable 4), (5, .toTable 4), (6, .toMirror 5)]

private noncomputable def p3_ent_271 : DagTree :=
  DagTree.entry 18112832 1076400256 70904775169 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (1, .toTable 5), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p3_sub_272 : DagTree := DagTree.split p3_ent_270 70922854721 p3_ent_271

private noncomputable def p3_sub_273 : DagTree := DagTree.split p3_ent_269 70922854594 p3_sub_272

private noncomputable def p3_sub_274 : DagTree := DagTree.split p3_sub_268 70922821825 p3_sub_273

private noncomputable def p3_sub_275 : DagTree := DagTree.split p3_sub_265 70920790081 p3_sub_274

noncomputable def p3_chunk_276 : DagTree := p3_sub_275

private noncomputable def p3_ent_277 : DagTree :=
  DagTree.entry 18128960 1076383744 70904774785 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_278 : DagTree :=
  DagTree.entry 18128961 1076383872 70904774914 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 5), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p3_sub_279 : DagTree := DagTree.split p3_ent_277 70922903745 p3_ent_278

private noncomputable def p3_ent_280 : DagTree :=
  DagTree.entry 18129088 1076383745 70904774914 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p3_ent_281 : DagTree :=
  DagTree.entry 18129344 1076383747 70904775172 [(1, .toTable 4)]

private noncomputable def p3_sub_282 : DagTree := DagTree.split p3_ent_280 70922904002 p3_ent_281

private noncomputable def p3_sub_283 : DagTree := DagTree.split p3_sub_279 70922903875 p3_sub_282

private noncomputable def p3_ent_284 : DagTree :=
  DagTree.entry 18145344 1076367744 70904775169 [(2, .toTable 4)]

private noncomputable def p3_ent_285 : DagTree :=
  DagTree.entry 18129088 1076449280 70904840449 [(0, .toTable 1), (1, .toTable 4), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18129344, opp0 := 1080643584, next0 := 70909035009, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 18129344, opp0 := 1080643584, next0 := 70909035009, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_286 : DagTree := DagTree.split p3_ent_284 70922920513 p3_ent_285

private noncomputable def p3_ent_287 : DagTree :=
  DagTree.entry 18129344 1076449281 70904840706 [(1, .toTable 3)]

private noncomputable def p3_ent_288 : DagTree :=
  DagTree.entry 18616320 1075838979 70904717380 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 54)))]

private noncomputable def p3_ent_289 : DagTree :=
  DagTree.entry 19669249 1074811072 70904742402 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19702017, opp0 := 1079005376, next0 := 70908969474, footprint := 68, threats := ⟨206158442496, 0, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 19702017, opp0 := 1079005376, next0 := 70908969474, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19702017, opp0 := 69794287808, next0 := 139624251906, footprint := 12, threats := ⟨798720, 2663050, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 19702017, opp0 := 69794287808, next0 := 139624251906, footprint := 115, threats := ⟨209429987523, 5592405, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_290 : DagTree := DagTree.split p3_ent_288 70923333700 p3_ent_289

private noncomputable def p3_sub_291 : DagTree := DagTree.split p3_ent_287 70922970050 p3_sub_290

private noncomputable def p3_sub_292 : DagTree := DagTree.split p3_sub_286 70922969537 p3_sub_291

private noncomputable def p3_sub_293 : DagTree := DagTree.split p3_sub_283 70922904516 p3_sub_292

noncomputable def p3_chunk_294 : DagTree := p3_sub_293

noncomputable def p3_node_295 : DagTree := DagTree.split p3_chunk_276 70922888001 p3_chunk_294

noncomputable def p3_node_296 : DagTree := DagTree.split p3_node_258 70909735420 p3_node_295

noncomputable def p3_node_297 : DagTree := DagTree.split p3_node_221 70898170674 p3_node_296

noncomputable def p3_node_298 : DagTree := DagTree.split p3_node_148 70893967118 p3_node_297

private noncomputable def p3_ent_299 : DagTree :=
  DagTree.entry 20193280 1074286592 70904741953 [(0, .toMirror 5), (1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toMirror 5), (3, .toMirror 4), (4, .toMirror 4), (5, .toMirror 4), (6, .toMirror 5)]

private noncomputable def p3_ent_300 : DagTree :=
  DagTree.entry 17608732 1081163779 70909034592 [(1, .toTable 1)]

private noncomputable def p3_sub_301 : DagTree := DagTree.split p3_ent_299 70924935233 p3_ent_300

private noncomputable def p3_ent_302 : DagTree :=
  DagTree.entry 17608860 1081163843 70909034784 []

private noncomputable def p3_ent_303 : DagTree :=
  DagTree.entry 17674252 1081098259 70909034592 [(1, .toTable 1)]

private noncomputable def p3_sub_304 : DagTree := DagTree.split p3_ent_302 70926643644 p3_ent_303

private noncomputable def p3_sub_305 : DagTree := DagTree.split p3_sub_301 70926643324 p3_sub_304

private noncomputable def p3_ent_306 : DagTree :=
  DagTree.entry 17674380 1081098323 70909034784 []

private noncomputable def p3_ent_307 : DagTree :=
  DagTree.entry 18112576 1080561664 70908936321 [(0, .toTable 2), (1, .toMirror 5), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p3_sub_308 : DagTree := DagTree.split p3_ent_306 70926709164 p3_ent_307

private noncomputable def p3_ent_309 : DagTree :=
  DagTree.entry 18129088 1080578048 70908969217 [(0, .toTable 1), (1, .toTable 4), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18129344, opp0 := 1080643584, next0 := 70909035009, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 18129344, opp0 := 1080643584, next0 := 70909035009, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_310 : DagTree :=
  DagTree.entry 18129344 1080578049 70908969474 [(1, .toTable 4)]

private noncomputable def p3_sub_311 : DagTree := DagTree.split p3_ent_309 70927098305 p3_ent_310

private noncomputable def p3_sub_312 : DagTree := DagTree.split p3_sub_308 70927048897 p3_sub_311

private noncomputable def p3_sub_313 : DagTree := DagTree.split p3_sub_305 70926708844 p3_sub_312

noncomputable def p3_chunk_314 : DagTree := p3_sub_313

private noncomputable def p3_ent_315 : DagTree :=
  DagTree.entry 18145344 1080561665 70908969090 [(2, .toTable 4)]

private noncomputable def p3_ent_316 : DagTree :=
  DagTree.entry 18621715 1080038092 70908921888 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p3_sub_317 : DagTree := DagTree.split p3_ent_315 70927114434 p3_ent_316

private noncomputable def p3_ent_318 : DagTree :=
  DagTree.entry 22323648 1076449793 70909035522 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22324672, opp0 := 1076449795, next0 := 70909036548, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22324672, opp0 := 1076449795, next0 := 70909036548, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_319 : DagTree :=
  DagTree.entry 1368129 1124667392 70936297602 [(0, .toTable 0), (1, .toTable 4), (3, .toTable 3), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148851777, opp0 := 69844144128, next0 := 141803257986, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2148851777, opp0 := 69844144128, next0 := 141803257986, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_320 : DagTree := DagTree.split p3_ent_318 70931359170 p3_ent_319

private noncomputable def p3_sub_321 : DagTree := DagTree.split p3_sub_317 70927543603 p3_sub_320

private noncomputable def p3_ent_322 : DagTree :=
  DagTree.entry 1368133 1124667394 70936297608 [(0, .toTable 1), (3, .toTable 3), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148851781, opp0 := 69844144130, next0 := 141803257992, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2148851781, opp0 := 69844144130, next0 := 141803257992, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_323 : DagTree :=
  DagTree.entry 1368261 1124667402 70936297744 []

private noncomputable def p3_sub_324 : DagTree := DagTree.split p3_ent_322 70937665741 p3_ent_323

private noncomputable def p3_ent_325 : DagTree :=
  DagTree.entry 1835790 1126170817 70938268688 [(0, .toTable 1)]

private noncomputable def p3_ent_326 : DagTree :=
  DagTree.entry 1836814 1126170833 70938269728 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313550, opp0 := 1130365137, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313550, opp0 := 1130365137, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945678, opp0 := 69845647569, next0 := 139724855328, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68945678, opp0 := 69845647569, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_327 : DagTree :=
  DagTree.entry 1836826 1126170821 70938269728 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313562, opp0 := 1130365125, next0 := 139661940768, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313562, opp0 := 1130365125, next0 := 139661940768, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945690, opp0 := 69845647557, next0 := 139724855328, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68945690, opp0 := 69845647557, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_328 : DagTree := DagTree.split p3_ent_326 70940106542 p3_ent_327

private noncomputable def p3_sub_329 : DagTree := DagTree.split p3_ent_325 70940104478 p3_sub_328

private noncomputable def p3_sub_330 : DagTree := DagTree.split p3_sub_324 70937666005 p3_sub_329

private noncomputable def p3_sub_331 : DagTree := DagTree.split p3_sub_321 70937665731 p3_sub_330

noncomputable def p3_chunk_332 : DagTree := p3_sub_331

noncomputable def p3_node_333 : DagTree := DagTree.split p3_chunk_314 70927098818 p3_chunk_332

private noncomputable def p3_ent_334 : DagTree :=
  DagTree.entry 798940 1131413507 70942474528 [(1, .toTable 4)]

private noncomputable def p3_ent_335 : DagTree :=
  DagTree.entry 5562433 1126764544 70942589058 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153046081, opp0 := 69846241280, next0 := 141809549442, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153046081, opp0 := 69846241280, next0 := 141809549442, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_336 : DagTree := DagTree.split p3_ent_334 70943273468 p3_ent_335

private noncomputable def p3_ent_337 : DagTree :=
  DagTree.entry 5562437 1126764546 70942589064 [(0, .toTable 4), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153046085, opp0 := 69846241282, next0 := 141809549448, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153046085, opp0 := 69846241282, next0 := 141809549448, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_338 : DagTree :=
  DagTree.entry 5562689 1126764672 70942589442 []

private noncomputable def p3_sub_339 : DagTree := DagTree.split p3_ent_337 70948151501 p3_ent_338

private noncomputable def p3_sub_340 : DagTree := DagTree.split p3_sub_336 70948151491 p3_sub_339

private noncomputable def p3_ent_341 : DagTree :=
  DagTree.entry 18112576 1109921792 70938296449 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 4), (3, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p3_ent_342 : DagTree :=
  DagTree.entry 18129088 1109938176 70938329345 [(0, .toTable 1), (1, .toTable 5), (2, .toTable 4), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_343 : DagTree := DagTree.split p3_ent_341 70956409025 p3_ent_342

private noncomputable def p3_ent_344 : DagTree :=
  DagTree.entry 18129344 1109938177 70938329602 [(1, .toTable 3)]

private noncomputable def p3_ent_345 : DagTree :=
  DagTree.entry 18145344 1109921793 70938329218 [(2, .toTable 4)]

private noncomputable def p3_ent_346 : DagTree :=
  DagTree.entry 18129344 1114132480 70942523905 [(1, .toTable 5)]

private noncomputable def p3_sub_347 : DagTree := DagTree.split p3_ent_345 70956474562 p3_ent_346

private noncomputable def p3_sub_348 : DagTree := DagTree.split p3_ent_344 70956458946 p3_sub_347

private noncomputable def p3_sub_349 : DagTree := DagTree.split p3_sub_343 70956458433 p3_sub_348

private noncomputable def p3_sub_350 : DagTree := DagTree.split p3_sub_340 70948152131 p3_sub_349

noncomputable def p3_chunk_351 : DagTree := p3_sub_350

private noncomputable def p3_ent_352 : DagTree :=
  DagTree.entry 18145344 1114116096 70942523521 [(2, .toTable 0)]

private noncomputable def p3_ent_353 : DagTree :=
  DagTree.entry 18145345 1114181632 70942589058 [(0, .toTable 0), (1, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_354 : DagTree := DagTree.split p3_ent_352 70960668865 p3_ent_353

private noncomputable def p3_ent_355 : DagTree :=
  DagTree.entry 18145349 1114181634 70942589064 [(0, .toTable 0), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_ent_356 : DagTree :=
  DagTree.entry 18145365 1114181642 70942589088 [(5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_357 : DagTree := DagTree.split p3_ent_355 70960734413 p3_ent_356

private noncomputable def p3_sub_358 : DagTree := DagTree.split p3_sub_354 70960734403 p3_sub_357

private noncomputable def p3_ent_359 : DagTree :=
  DagTree.entry 22323265 1109938304 70942523650 [(0, .toTable 4), (1, .toTable 5), (2, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p3_ent_360 : DagTree :=
  DagTree.entry 22323648 1109938689 70942524418 [(0, .toTable 2)]

private noncomputable def p3_sub_361 : DagTree := DagTree.split p3_ent_359 70964846915 p3_ent_360

private noncomputable def p3_ent_362 : DagTree :=
  DagTree.entry 22323521 1110003840 70942589442 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 89432385, opp0 := 1110003842, next0 := 71009698308, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 89432385, opp0 := 1110003842, next0 := 71009698308, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_363 : DagTree :=
  DagTree.entry 22389184 1109938691 70942589956 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 89498048, opp0 := 1109939715, next0 := 71009699844, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 89498048, opp0 := 1109939715, next0 := 71009699844, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p3_ent_364 : DagTree :=
  DagTree.entry 34345024 1091575808 70936182913 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_365 : DagTree := DagTree.split p3_ent_363 70964979140 p3_ent_364

private noncomputable def p3_sub_366 : DagTree := DagTree.split p3_ent_362 70964912963 p3_sub_365

private noncomputable def p3_sub_367 : DagTree := DagTree.split p3_sub_361 70964848066 p3_sub_366

private noncomputable def p3_sub_368 : DagTree := DagTree.split p3_sub_358 70960734453 p3_sub_367

noncomputable def p3_chunk_369 : DagTree := p3_sub_368

noncomputable def p3_node_370 : DagTree := DagTree.split p3_chunk_351 70960653249 p3_chunk_369

noncomputable def p3_node_371 : DagTree := DagTree.split p3_node_333 70940106554 p3_node_370

private noncomputable def p3_ent_372 : DagTree :=
  DagTree.entry 34353152 1091567617 70936182850 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p3_ent_373 : DagTree :=
  DagTree.entry 34353152 1091567680 70936182913 []

private noncomputable def p3_sub_374 : DagTree := DagTree.split p3_ent_372 70970536002 p3_ent_373

private noncomputable def p3_ent_375 : DagTree :=
  DagTree.entry 34353154 1091584001 70936199236 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p3_ent_376 : DagTree :=
  DagTree.entry 34353220 1091584003 70936199304 []

private noncomputable def p3_sub_377 : DagTree := DagTree.split p3_ent_375 70970552390 p3_ent_376

private noncomputable def p3_sub_378 : DagTree := DagTree.split p3_sub_374 70970536065 p3_sub_377

private noncomputable def p3_ent_379 : DagTree :=
  DagTree.entry 34353236 1091584011 70936199328 []

private noncomputable def p3_ent_380 : DagTree :=
  DagTree.entry 34365504 1091604480 70936232065 []

private noncomputable def p3_sub_381 : DagTree := DagTree.split p3_ent_379 70970552564 p3_ent_380

private noncomputable def p3_ent_382 : DagTree :=
  DagTree.entry 34369540 1091600387 70936232008 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p3_ent_383 : DagTree :=
  DagTree.entry 34369556 1091600395 70936232032 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p3_ent_384 : DagTree :=
  DagTree.entry 34865216 1091043328 70936170625 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p3_sub_385 : DagTree := DagTree.split p3_ent_383 70970601588 p3_ent_384

private noncomputable def p3_sub_386 : DagTree := DagTree.split p3_ent_382 70970601548 p3_sub_385

private noncomputable def p3_sub_387 : DagTree := DagTree.split p3_sub_381 70970597569 p3_sub_386

private noncomputable def p3_sub_388 : DagTree := DagTree.split p3_sub_378 70970552524 p3_sub_387

noncomputable def p3_chunk_389 : DagTree := p3_sub_388

private noncomputable def p3_ent_390 : DagTree :=
  DagTree.entry 34353236 1093664779 70938280096 []

private noncomputable def p3_ent_391 : DagTree :=
  DagTree.entry 34369538 1093697537 70938329156 [(5, .toTable 4)]

private noncomputable def p3_sub_392 : DagTree := DagTree.split p3_ent_390 70972633332 p3_ent_391

private noncomputable def p3_ent_393 : DagTree :=
  DagTree.entry 34369548 1093697539 70938329168 [(5, .toTable 1)]

private noncomputable def p3_ent_394 : DagTree :=
  DagTree.entry 34385932 1093681155 70938329168 [(5, .toTable 4)]

private noncomputable def p3_sub_395 : DagTree := DagTree.split p3_ent_393 70972698716 p3_ent_394

private noncomputable def p3_sub_396 : DagTree := DagTree.split p3_sub_392 70972698694 p3_sub_395

private noncomputable def p3_ent_397 : DagTree :=
  DagTree.entry 34385948 1093746691 70938394720 [(5, .toTable 4)]

private noncomputable def p3_ent_398 : DagTree :=
  DagTree.entry 34451468 1093681171 70938394720 [(5, .toTable 4)]

private noncomputable def p3_sub_399 : DagTree := DagTree.split p3_ent_397 70972780668 p3_ent_398

private noncomputable def p3_ent_400 : DagTree :=
  DagTree.entry 34869312 1093140480 70938271873 [(0, .toTable 4)]

private noncomputable def p3_ent_401 : DagTree :=
  DagTree.entry 34885635 1093148736 70938296452 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1093148740, next0 := 71005405320, footprint := 72, threats := ⟨206159216640, 262144, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1093148740, next0 := 71005405320, footprint := 55, threats := ⟨3271569603, 7993311, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1097343040, next0 := 71009599620, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 1097343040, next0 := 71009599620, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 69812625472, next0 := 139724882052, footprint := 9, threats := ⟨786435, 262146, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 69812625472, next0 := 139724882052, footprint := 118, threats := ⟨209429999808, 7993309, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_402 : DagTree :=
  DagTree.entry 34889793 1093144704 70938296578 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_403 : DagTree := DagTree.split p3_ent_401 70973182087 p3_ent_402

private noncomputable def p3_sub_404 : DagTree := DagTree.split p3_ent_400 70973141185 p3_sub_403

private noncomputable def p3_sub_405 : DagTree := DagTree.split p3_sub_399 70972846188 p3_sub_404

private noncomputable def p3_sub_406 : DagTree := DagTree.split p3_sub_396 70972715100 p3_sub_405

noncomputable def p3_chunk_407 : DagTree := p3_sub_406

noncomputable def p3_node_408 : DagTree := DagTree.split p3_chunk_389 70971035841 p3_chunk_407

private noncomputable def p3_ent_409 : DagTree :=
  DagTree.entry 34890049 1093144706 70938296836 []

private noncomputable def p3_ent_410 : DagTree :=
  DagTree.entry 34922560 1093210112 70938394753 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1093210113, next0 := 71005503618, footprint := 72, threats := ⟨206159216640, 266240, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1093210113, next0 := 71005503618, footprint := 55, threats := ⟨3271569603, 7989215, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1097404416, next0 := 71009697921, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 102031424, opp0 := 1097404416, next0 := 71009697921, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102031424, opp0 := 69812686848, next0 := 139724980353, footprint := 9, threats := ⟨786435, 266240, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 102031424, opp0 := 69812686848, next0 := 139724980353, footprint := 118, threats := ⟨209429999808, 7989215, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_411 : DagTree := DagTree.split p3_ent_409 70973186885 p3_ent_410

private noncomputable def p3_ent_412 : DagTree :=
  DagTree.entry 34385948 1097875459 70942523488 [(5, .toTable 4)]

private noncomputable def p3_ent_413 : DagTree :=
  DagTree.entry 38563852 1093697603 70942523536 []

private noncomputable def p3_sub_414 : DagTree := DagTree.split p3_ent_412 70976909436 p3_ent_413

private noncomputable def p3_sub_415 : DagTree := DagTree.split p3_sub_411 70973317313 p3_sub_414

private noncomputable def p3_ent_416 : DagTree :=
  DagTree.entry 38563868 1093763139 70942589088 []

private noncomputable def p3_ent_417 : DagTree :=
  DagTree.entry 39096323 1093165120 70942523524 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106205187, opp0 := 69812641856, next0 := 139729109124, footprint := 5, threats := ⟨12291, 32770, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 106205187, opp0 := 69812641856, next0 := 139729109124, footprint := 122, threats := ⟨209430773952, 8222685, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_418 : DagTree := DagTree.split p3_ent_416 70981152956 p3_ent_417

private noncomputable def p3_ent_419 : DagTree :=
  DagTree.entry 51126277 1074810946 70936199304 []

private noncomputable def p3_ent_420 : DagTree :=
  DagTree.entry 51126285 1074843714 70936232080 []

private noncomputable def p3_ent_421 : DagTree :=
  DagTree.entry 51642432 1074270209 70936174722 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_422 : DagTree := DagTree.split p3_ent_420 70987358365 p3_ent_421

private noncomputable def p3_sub_423 : DagTree := DagTree.split p3_ent_419 70987325581 p3_sub_422

private noncomputable def p3_sub_424 : DagTree := DagTree.split p3_sub_418 70981619847 p3_sub_423

private noncomputable def p3_sub_425 : DagTree := DagTree.split p3_sub_415 70981087388 p3_sub_424

noncomputable def p3_chunk_426 : DagTree := p3_sub_425

private noncomputable def p3_ent_427 : DagTree :=
  DagTree.entry 51142656 1076891712 70938296449 []

private noncomputable def p3_ent_428 : DagTree :=
  DagTree.entry 51667008 1076367363 70938296452 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080561667, next0 := 71009599620, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080561667, next0 := 71009599620, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69795844099, next0 := 139724882052, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 3) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69795844099, next0 := 139724882052, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_429 : DagTree := DagTree.split p3_ent_427 70989439105 p3_ent_428

private noncomputable def p3_ent_430 : DagTree :=
  DagTree.entry 51667016 1076367367 70938296464 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775880, opp0 := 1076367383, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 118775880, opp0 := 1076367383, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775880, opp0 := 1080561671, next0 := 71009599632, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 118775880, opp0 := 1080561671, next0 := 71009599632, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775880, opp0 := 69795844103, next0 := 139724882064, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 118775880, opp0 := 69795844103, next0 := 139724882064, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_431 : DagTree :=
  DagTree.entry 51667264 1076367491 70938296836 []

private noncomputable def p3_sub_432 : DagTree := DagTree.split p3_ent_430 70989963480 p3_ent_431

private noncomputable def p3_sub_433 : DagTree := DagTree.split p3_sub_429 70989963460 p3_sub_432

private noncomputable def p3_ent_434 : DagTree :=
  DagTree.entry 51667008 1076400129 70938329218 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1076465665, next0 := 71005503618, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1076465665, next0 := 71005503618, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080594433, next0 := 71009632386, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080594433, next0 := 71009632386, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69795876865, next0 := 139724914818, footprint := 12, threats := ⟨798720, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69795876865, next0 := 139724914818, footprint := 115, threats := ⟨209429987523, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_435 : DagTree :=
  DagTree.entry 51683393 1076383874 70938329348 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p3_sub_436 : DagTree := DagTree.split p3_ent_434 70989996226 p3_ent_435

private noncomputable def p3_ent_437 : DagTree :=
  DagTree.entry 51683393 1076384128 70938329602 [(0, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795860864, next0 := 139724915202, footprint := 12, threats := ⟨798720, 33290, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795860864, next0 := 139724915202, footprint := 115, threats := ⟨209429987523, 8222165, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_438 : DagTree :=
  DagTree.entry 51683520 1076384001 70938329602 [(0, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 12, threats := ⟨798720, 33288, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 115, threats := ⟨209429987523, 8222167, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_439 : DagTree :=
  DagTree.entry 51683776 1076384259 70938330116 [(1, .toTable 4)]

private noncomputable def p3_sub_440 : DagTree := DagTree.split p3_ent_438 70990013122 p3_ent_439

private noncomputable def p3_sub_441 : DagTree := DagTree.split p3_ent_437 70990012995 p3_sub_440

private noncomputable def p3_sub_442 : DagTree := DagTree.split p3_sub_436 70990012741 p3_sub_441

private noncomputable def p3_sub_443 : DagTree := DagTree.split p3_sub_433 70989964100 p3_sub_442

noncomputable def p3_chunk_444 : DagTree := p3_sub_443

noncomputable def p3_node_445 : DagTree := DagTree.split p3_chunk_426 70987817154 p3_chunk_444

noncomputable def p3_node_446 : DagTree := DagTree.split p3_node_408 70973186371 p3_node_445

noncomputable def p3_node_447 : DagTree := DagTree.split p3_node_371 70970527937 p3_node_446

private noncomputable def p3_ent_448 : DagTree :=
  DagTree.entry 51683520 1076449536 70938395137 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (3, .toTable 4), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926272, next0 := 139724980737, footprint := 9, threats := ⟨786435, 4, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926272, next0 := 139724980737, footprint := 118, threats := ⟨209429999808, 8255451, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_449 : DagTree :=
  DagTree.entry 51699776 1076433280 70938395137 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1076433281, next0 := 71005504002, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1076433281, next0 := 71005504002, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627584, next0 := 71009698305, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627584, next0 := 71009698305, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 69795910016, next0 := 139724980737, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 69795910016, next0 := 139724980737, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_450 : DagTree := DagTree.split p3_ent_448 70990078657 p3_ent_449

private noncomputable def p3_ent_451 : DagTree :=
  DagTree.entry 51667008 1080594432 70942523521 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080594433, next0 := 71009632386, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080594433, next0 := 71009632386, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080659968, next0 := 71009697921, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 1080659968, next0 := 71009697921, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69800071168, next0 := 139729109121, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 118775872, opp0 := 69800071168, next0 := 139729109121, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_452 : DagTree :=
  DagTree.entry 51683393 1080578176 70942523650 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69800054912, next0 := 139729109250, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69800054912, next0 := 139729109250, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_453 : DagTree := DagTree.split p3_ent_451 70994190529 p3_ent_452

private noncomputable def p3_sub_454 : DagTree := DagTree.split p3_sub_450 70990094913 p3_sub_453

private noncomputable def p3_ent_455 : DagTree :=
  DagTree.entry 51683520 1080578304 70942523905 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (2, .toTable 4), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800055040, next0 := 139729109505, footprint := 5, threats := ⟨12291, 33288, 2, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800055040, next0 := 139729109505, footprint := 122, threats := ⟨209430773952, 8222167, 798913, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_456 : DagTree :=
  DagTree.entry 51683776 1080578561 70942524418 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p3_sub_457 : DagTree := DagTree.split p3_ent_455 70994207425 p3_ent_456

private noncomputable def p3_ent_458 : DagTree :=
  DagTree.entry 51699776 1080627201 70942589058 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627203, next0 := 71009697924, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627203, next0 := 71009697924, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627329, next0 := 71009698050, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 1080627329, next0 := 71009698050, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p3_ent_459 : DagTree :=
  DagTree.entry 34869312 1158152192 71003283585 [(0, .toTable 2)]

private noncomputable def p3_sub_460 : DagTree := DagTree.split p3_ent_458 70994288834 p3_ent_459

private noncomputable def p3_sub_461 : DagTree := DagTree.split p3_sub_457 70994208194 p3_sub_460

private noncomputable def p3_sub_462 : DagTree := DagTree.split p3_sub_454 70994207043 p3_sub_461

noncomputable def p3_chunk_463 : DagTree := p3_sub_462

private noncomputable def p3_ent_464 : DagTree :=
  DagTree.entry 34877504 1158152193 71003291778 [(4, .toTable 2)]

private noncomputable def p3_ent_465 : DagTree :=
  DagTree.entry 34885639 1160257600 71005405320 [(0, .toTable 5)]

private noncomputable def p3_sub_466 : DagTree := DagTree.split p3_ent_464 71038169282 p3_ent_465

private noncomputable def p3_ent_467 : DagTree :=
  DagTree.entry 36970880 1158156352 71005389313 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_468 : DagTree :=
  DagTree.entry 36971392 1158156353 71005389826 [(1, .toTable 2)]

private noncomputable def p3_sub_469 : DagTree := DagTree.split p3_ent_467 71042360193 p3_ent_468

private noncomputable def p3_sub_470 : DagTree := DagTree.split p3_sub_466 71040290959 p3_sub_469

private noncomputable def p3_ent_471 : DagTree :=
  DagTree.entry 36974596 1158152195 71005388872 [(0, .toTable 0), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990980, opp0 := 1162346499, next0 := 71009599560, footprint := 66, threats := ⟨206158430400, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36990980, opp0 := 1162346499, next0 := 71009599560, footprint := 61, threats := ⟨3272355843, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 0), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990980, opp0 := 69877628931, next0 := 139724881992, footprint := 10, threats := ⟨786624, 2392584, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 36990980, opp0 := 69877628931, next0 := 139724881992, footprint := 117, threats := ⟨209429999619, 5862871, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_472 : DagTree :=
  DagTree.entry 36974612 1158152203 71005388896 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1158152267, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 2392064, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1158152267, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 5863391, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1162346507, next0 := 71009599584, footprint := 66, threats := ⟨206158430400, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 1162346507, next0 := 71009599584, footprint := 61, threats := ⟨3272355843, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 1), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36990996, opp0 := 69877628939, next0 := 139724882016, footprint := 10, threats := ⟨786624, 2392584, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 36990996, opp0 := 69877628939, next0 := 139724882016, footprint := 117, threats := ⟨209429999619, 5862871, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_473 : DagTree := DagTree.split p3_ent_471 71042363468 p3_ent_472

private noncomputable def p3_ent_474 : DagTree :=
  DagTree.entry 36971392 1158172736 71005406209 [(1, .toTable 2)]

private noncomputable def p3_ent_475 : DagTree :=
  DagTree.entry 36986882 1158156289 71005405252 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_476 : DagTree :=
  DagTree.entry 36986890 1158156293 71005405264 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_477 : DagTree := DagTree.split p3_ent_475 71042392134 p3_ent_476

private noncomputable def p3_sub_478 : DagTree := DagTree.split p3_ent_474 71042377601 p3_sub_477

private noncomputable def p3_sub_479 : DagTree := DagTree.split p3_sub_473 71042363508 p3_sub_478

private noncomputable def p3_sub_480 : DagTree := DagTree.split p3_sub_470 71042361218 p3_sub_479

noncomputable def p3_chunk_481 : DagTree := p3_sub_480

noncomputable def p3_node_482 : DagTree := DagTree.split p3_chunk_463 71038152897 p3_chunk_481

private noncomputable def p3_ent_483 : DagTree :=
  DagTree.entry 36986906 1158156357 71005405344 [(2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_484 : DagTree :=
  DagTree.entry 36986954 1158156309 71005405344 [(4, .toTable 1)]

private noncomputable def p3_sub_485 : DagTree := DagTree.split p3_ent_483 71042392250 p3_ent_484

private noncomputable def p3_ent_486 : DagTree :=
  DagTree.entry 36987264 1158156864 71005406209 [(0, .toTable 2)]

private noncomputable def p3_ent_487 : DagTree :=
  DagTree.entry 36987776 1158157377 71005407234 [(2, .toTable 0), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_sub_488 : DagTree := DagTree.split p3_ent_486 71042393473 p3_ent_487

private noncomputable def p3_sub_489 : DagTree := DagTree.split p3_sub_485 71042392298 p3_sub_488

private noncomputable def p3_ent_490 : DagTree :=
  DagTree.entry 36990976 1158152384 71005405441 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_491 : DagTree :=
  DagTree.entry 36986886 1158189057 71005438024 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_492 : DagTree := DagTree.split p3_ent_490 71042396417 p3_ent_491

private noncomputable def p3_ent_493 : DagTree :=
  DagTree.entry 36986902 1158189065 71005438048 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_494 : DagTree :=
  DagTree.entry 36986906 1158189061 71005438048 [(1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_495 : DagTree :=
  DagTree.entry 36986894 1158189121 71005438096 [(0, .toTable 4)]

private noncomputable def p3_sub_496 : DagTree := DagTree.split p3_ent_494 71042424954 p3_ent_495

private noncomputable def p3_sub_497 : DagTree := DagTree.split p3_ent_493 71042424950 p3_sub_496

private noncomputable def p3_sub_498 : DagTree := DagTree.split p3_sub_492 71042424910 p3_sub_497

private noncomputable def p3_sub_499 : DagTree := DagTree.split p3_sub_489 71042395010 p3_sub_498

noncomputable def p3_chunk_500 : DagTree := p3_sub_499

private noncomputable def p3_ent_501 : DagTree :=
  DagTree.entry 36987030 1158189129 71005438240 [(1, .toTable 1)]

private noncomputable def p3_ent_502 : DagTree :=
  DagTree.entry 36987542 1158189385 71005439008 [(1, .toTable 4), (2, .toTable 3), (3, .toTable 2), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p3_sub_503 : DagTree := DagTree.split p3_ent_501 71042425270 p3_ent_502

private noncomputable def p3_ent_504 : DagTree :=
  DagTree.entry 36987778 1158190145 71005440004 []

private noncomputable def p3_ent_505 : DagTree :=
  DagTree.entry 36999302 1158176833 71005438216 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 0), (3, .toTable 4), (4, .toTable 0), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p3_sub_506 : DagTree := DagTree.split p3_ent_504 71042427782 p3_ent_505

private noncomputable def p3_sub_507 : DagTree := DagTree.split p3_sub_503 71042426550 p3_sub_506

private noncomputable def p3_ent_508 : DagTree :=
  DagTree.entry 36999318 1158176841 71005438240 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 3), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p3_ent_509 : DagTree :=
  DagTree.entry 37004160 1158173760 71005440001 [(4, .toTable 3)]

private noncomputable def p3_sub_510 : DagTree := DagTree.split p3_ent_508 71042437558 p3_ent_509

private noncomputable def p3_ent_511 : DagTree :=
  DagTree.entry 37019650 1158156353 71005438084 [(2, .toTable 3)]

private noncomputable def p3_ent_512 : DagTree :=
  DagTree.entry 37020032 1158156865 71005438978 []

private noncomputable def p3_ent_513 : DagTree :=
  DagTree.entry 36986894 1158254593 71005503568 [(0, .toTable 1)]

private noncomputable def p3_sub_514 : DagTree := DagTree.split p3_ent_512 71042459010 p3_ent_513

private noncomputable def p3_sub_515 : DagTree := DagTree.split p3_ent_511 71042457734 p3_sub_514

private noncomputable def p3_sub_516 : DagTree := DagTree.split p3_sub_510 71042444161 p3_sub_515

private noncomputable def p3_sub_517 : DagTree := DagTree.split p3_sub_507 71042437518 p3_sub_516

noncomputable def p3_chunk_518 : DagTree := p3_sub_517

noncomputable def p3_node_519 : DagTree := DagTree.split p3_chunk_500 71042424990 p3_chunk_518

noncomputable def p3_node_520 : DagTree := DagTree.split p3_node_482 71042392154 p3_node_519

private noncomputable def p3_ent_521 : DagTree :=
  DagTree.entry 36986958 1158254609 71005503648 [(4, .toTable 4)]

private noncomputable def p3_ent_522 : DagTree :=
  DagTree.entry 36986966 1158254601 71005503648 [(4, .toTable 1)]

private noncomputable def p3_sub_523 : DagTree := DagTree.split p3_ent_521 71042490606 p3_ent_522

private noncomputable def p3_ent_524 : DagTree :=
  DagTree.entry 36986970 1158254597 71005503648 [(4, .toTable 4)]

private noncomputable def p3_ent_525 : DagTree :=
  DagTree.entry 36999310 1158242369 71005503760 [(0, .toTable 3)]

private noncomputable def p3_sub_526 : DagTree := DagTree.split p3_ent_524 71042490618 p3_ent_525

private noncomputable def p3_sub_527 : DagTree := DagTree.split p3_sub_523 71042490614 p3_sub_526

private noncomputable def p3_ent_528 : DagTree :=
  DagTree.entry 36962973 1162350914 71009575968 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_529 : DagTree :=
  DagTree.entry 36970499 1162350592 71009583172 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_530 : DagTree := DagTree.split p3_ent_528 71046538941 p3_ent_529

private noncomputable def p3_ent_531 : DagTree :=
  DagTree.entry 36970507 1162350596 71009583184 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_532 : DagTree :=
  DagTree.entry 36970509 1162350594 71009583184 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_533 : DagTree :=
  DagTree.entry 36970503 1162350656 71009583240 [(0, .toTable 2)]

private noncomputable def p3_sub_534 : DagTree := DagTree.split p3_ent_532 71046553693 p3_ent_533

private noncomputable def p3_sub_535 : DagTree := DagTree.split p3_ent_531 71046553691 p3_sub_534

private noncomputable def p3_sub_536 : DagTree := DagTree.split p3_sub_530 71046553671 p3_sub_535

private noncomputable def p3_sub_537 : DagTree := DagTree.split p3_sub_527 71042503070 p3_sub_536

noncomputable def p3_chunk_538 : DagTree := p3_sub_537

private noncomputable def p3_ent_539 : DagTree :=
  DagTree.entry 36970571 1162350612 71009583264 [(4, .toTable 2)]

private noncomputable def p3_ent_540 : DagTree :=
  DagTree.entry 36970573 1162350610 71009583264 [(4, .toTable 2)]

private noncomputable def p3_sub_541 : DagTree := DagTree.split p3_ent_539 71046553835 p3_ent_540

private noncomputable def p3_ent_542 : DagTree :=
  DagTree.entry 36970581 1162350602 71009583264 [(4, .toTable 2)]

private noncomputable def p3_ent_543 : DagTree :=
  DagTree.entry 36970635 1162350660 71009583376 []

private noncomputable def p3_sub_544 : DagTree := DagTree.split p3_ent_542 71046553845 p3_ent_543

private noncomputable def p3_sub_545 : DagTree := DagTree.split p3_sub_541 71046553837 p3_sub_544

private noncomputable def p3_ent_546 : DagTree :=
  DagTree.entry 36970637 1162350658 71009583376 []

private noncomputable def p3_ent_547 : DagTree :=
  DagTree.entry 36970881 1162350656 71009583618 [(2, .toTable 1)]

private noncomputable def p3_sub_548 : DagTree := DagTree.split p3_ent_546 71046554013 p3_ent_547

private noncomputable def p3_ent_549 : DagTree :=
  DagTree.entry 36971165 1162351938 71009585184 []

private noncomputable def p3_ent_550 : DagTree :=
  DagTree.entry 36972173 1162350930 71009585184 []

private noncomputable def p3_ent_551 : DagTree :=
  DagTree.entry 36970571 1162366980 71009599632 [(4, .toTable 2)]

private noncomputable def p3_sub_552 : DagTree := DagTree.split p3_ent_550 71046557357 p3_ent_551

private noncomputable def p3_sub_553 : DagTree := DagTree.split p3_ent_549 71046556349 p3_sub_552

private noncomputable def p3_sub_554 : DagTree := DagTree.split p3_sub_548 71046554499 p3_sub_553

private noncomputable def p3_sub_555 : DagTree := DagTree.split p3_sub_545 71046554011 p3_sub_554

noncomputable def p3_chunk_556 : DagTree := p3_sub_555

noncomputable def p3_node_557 : DagTree := DagTree.split p3_chunk_538 71046553743 p3_chunk_556

private noncomputable def p3_ent_558 : DagTree :=
  DagTree.entry 36971393 1162367040 71009600514 [(1, .toTable 4)]

private noncomputable def p3_ent_559 : DagTree :=
  DagTree.entry 36986886 1162350593 71009599560 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_560 : DagTree := DagTree.split p3_ent_558 71046571907 p3_ent_559

private noncomputable def p3_ent_561 : DagTree :=
  DagTree.entry 36986902 1162350601 71009599584 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_562 : DagTree :=
  DagTree.entry 36986906 1162350597 71009599584 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_563 : DagTree := DagTree.split p3_ent_561 71046586486 p3_ent_562

private noncomputable def p3_sub_564 : DagTree := DagTree.split p3_sub_560 71046586446 p3_sub_563

private noncomputable def p3_ent_565 : DagTree :=
  DagTree.entry 36986887 1162350664 71009599632 []

private noncomputable def p3_ent_566 : DagTree :=
  DagTree.entry 36986894 1162350657 71009599632 [(0, .toTable 1)]

private noncomputable def p3_sub_567 : DagTree := DagTree.split p3_ent_565 71046586519 p3_ent_566

private noncomputable def p3_ent_568 : DagTree :=
  DagTree.entry 36987022 1162350673 71009599776 [(1, .toTable 2)]

private noncomputable def p3_ent_569 : DagTree :=
  DagTree.entry 36987030 1162350665 71009599776 [(1, .toTable 1)]

private noncomputable def p3_ent_570 : DagTree :=
  DagTree.entry 36987034 1162350661 71009599776 [(1, .toTable 2)]

private noncomputable def p3_sub_571 : DagTree := DagTree.split p3_ent_569 71046586806 p3_ent_570

private noncomputable def p3_sub_572 : DagTree := DagTree.split p3_ent_568 71046586798 p3_sub_571

private noncomputable def p3_sub_573 : DagTree := DagTree.split p3_sub_567 71046586526 p3_sub_572

private noncomputable def p3_sub_574 : DagTree := DagTree.split p3_sub_564 71046586490 p3_sub_573

noncomputable def p3_chunk_575 : DagTree := p3_sub_574

private noncomputable def p3_ent_576 : DagTree :=
  DagTree.entry 36987542 1162350921 71009600544 [(1, .toTable 2), (2, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_577 : DagTree :=
  DagTree.entry 36986894 1162383361 71009632336 [(0, .toTable 1)]

private noncomputable def p3_sub_578 : DagTree := DagTree.split p3_ent_576 71046588086 p3_ent_577

private noncomputable def p3_ent_579 : DagTree :=
  DagTree.entry 36986958 1162383377 71009632416 [(4, .toTable 1)]

private noncomputable def p3_ent_580 : DagTree :=
  DagTree.entry 36986966 1162383369 71009632416 [(4, .toTable 1)]

private noncomputable def p3_sub_581 : DagTree := DagTree.split p3_ent_579 71046619374 p3_ent_580

private noncomputable def p3_sub_582 : DagTree := DagTree.split p3_sub_578 71046619230 p3_sub_581

private noncomputable def p3_ent_583 : DagTree :=
  DagTree.entry 36986970 1162383365 71009632416 [(4, .toTable 1)]

private noncomputable def p3_ent_584 : DagTree :=
  DagTree.entry 37003293 1162367042 71009632416 [(2, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p3_sub_585 : DagTree := DagTree.split p3_ent_583 71046619386 p3_ent_584

private noncomputable def p3_ent_586 : DagTree :=
  DagTree.entry 37019790 1162350929 71009632800 []

private noncomputable def p3_ent_587 : DagTree :=
  DagTree.entry 37019802 1162350917 71009632800 []

private noncomputable def p3_ent_588 : DagTree :=
  DagTree.entry 37020310 1162351945 71009634336 []

private noncomputable def p3_sub_589 : DagTree := DagTree.split p3_ent_587 71046652602 p3_ent_588

private noncomputable def p3_sub_590 : DagTree := DagTree.split p3_ent_586 71046652590 p3_sub_589

private noncomputable def p3_sub_591 : DagTree := DagTree.split p3_sub_585 71046635709 p3_sub_590

private noncomputable def p3_sub_592 : DagTree := DagTree.split p3_sub_582 71046619382 p3_sub_591

noncomputable def p3_chunk_593 : DagTree := p3_sub_592

noncomputable def p3_node_594 : DagTree := DagTree.split p3_chunk_575 71046586810 p3_chunk_593

noncomputable def p3_node_595 : DagTree := DagTree.split p3_node_557 71046570203 p3_node_594

noncomputable def p3_node_596 : DagTree := DagTree.split p3_node_520 71042490462 p3_node_595

noncomputable def p3_node_597 : DagTree := DagTree.split p3_node_447 70990013892 p3_node_596

noncomputable def p3_node_598 : DagTree := DagTree.split p3_node_298 70924411651 p3_node_597

private noncomputable def p3_ent_599 : DagTree :=
  DagTree.entry 37020544 1162351681 71009634306 []

private noncomputable def p3_ent_600 : DagTree :=
  DagTree.entry 37053078 1162383689 71009698848 [(1, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_601 : DagTree := DagTree.split p3_ent_599 71046654850 p3_ent_600

private noncomputable def p3_ent_602 : DagTree :=
  DagTree.entry 41181210 1158189125 71009632416 [(2, .toTable 5), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_603 : DagTree :=
  DagTree.entry 41181846 1158254921 71009698848 [(1, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_sub_604 : DagTree := DagTree.split p3_ent_602 71050813626 p3_ent_603

private noncomputable def p3_sub_605 : DagTree := DagTree.split p3_sub_601 71046751926 p3_sub_604

private noncomputable def p3_ent_606 : DagTree :=
  DagTree.entry 41193614 1158242385 71009698080 []

private noncomputable def p3_ent_607 : DagTree :=
  DagTree.entry 41193622 1158242377 71009698080 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41194134, opp0 := 1158242633, next0 := 71009698848, footprint := 66, threats := ⟨206158430400, 0, 524288, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 41194134, opp0 := 1158242633, next0 := 71009698848, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_608 : DagTree := DagTree.split p3_ent_606 71050891694 p3_ent_607

private noncomputable def p3_ent_609 : DagTree :=
  DagTree.entry 41213954 1158221889 71009697924 [(0, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_610 : DagTree :=
  DagTree.entry 41213962 1158221893 71009697936 [(0, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_611 : DagTree := DagTree.split p3_ent_609 71050911878 p3_ent_610

private noncomputable def p3_sub_612 : DagTree := DagTree.split p3_sub_608 71050891702 p3_sub_611

private noncomputable def p3_sub_613 : DagTree := DagTree.split p3_sub_605 71050880694 p3_sub_612

noncomputable def p3_chunk_614 : DagTree := p3_sub_613

private noncomputable def p3_ent_615 : DagTree :=
  DagTree.entry 41214090 1158221909 71009698080 []

private noncomputable def p3_ent_616 : DagTree :=
  DagTree.entry 51642560 1141379073 71003283714 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p3_sub_617 : DagTree := DagTree.split p3_ent_615 71050912170 p3_ent_616

private noncomputable def p3_ent_618 : DagTree :=
  DagTree.entry 51642564 1141379075 71003283720 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_619 : DagTree :=
  DagTree.entry 51642580 1141379083 71003283744 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_620 : DagTree := DagTree.split p3_ent_618 71054926284 p3_ent_619

private noncomputable def p3_sub_621 : DagTree := DagTree.split p3_sub_617 71054926274 p3_sub_620

private noncomputable def p3_ent_622 : DagTree :=
  DagTree.entry 51642816 1141387265 71003292162 [(1, .toTable 1)]

private noncomputable def p3_ent_623 : DagTree :=
  DagTree.entry 51642820 1141387267 71003292168 []

private noncomputable def p3_sub_624 : DagTree := DagTree.split p3_ent_622 71054934978 p3_ent_623

private noncomputable def p3_ent_625 : DagTree :=
  DagTree.entry 51642836 1141387275 71003292192 []

private noncomputable def p3_ent_626 : DagTree :=
  DagTree.entry 51643840 1141387777 71003293698 [(0, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_627 : DagTree :=
  DagTree.entry 51660224 1141387779 71003310084 []

private noncomputable def p3_sub_628 : DagTree := DagTree.split p3_ent_626 71054937538 p3_ent_627

private noncomputable def p3_sub_629 : DagTree := DagTree.split p3_ent_625 71054935028 p3_sub_628

private noncomputable def p3_sub_630 : DagTree := DagTree.split p3_sub_624 71054934988 p3_sub_629

private noncomputable def p3_sub_631 : DagTree := DagTree.split p3_sub_621 71054926324 p3_sub_630

noncomputable def p3_chunk_632 : DagTree := p3_sub_631

noncomputable def p3_node_633 : DagTree := DagTree.split p3_chunk_614 71050911898 p3_chunk_632

private noncomputable def p3_ent_634 : DagTree :=
  DagTree.entry 51642816 1143476225 71005381122 [(1, .toTable 2)]

private noncomputable def p3_ent_635 : DagTree :=
  DagTree.entry 51642820 1143476227 71005381128 [(1, .toTable 2)]

private noncomputable def p3_sub_636 : DagTree := DagTree.split p3_ent_634 71057023938 p3_ent_635

private noncomputable def p3_ent_637 : DagTree :=
  DagTree.entry 51642836 1143476235 71005381152 [(1, .toTable 2)]

private noncomputable def p3_ent_638 : DagTree :=
  DagTree.entry 51651008 1143476737 71005389826 [(4, .toTable 1)]

private noncomputable def p3_sub_639 : DagTree := DagTree.split p3_ent_637 71057023988 p3_ent_638

private noncomputable def p3_sub_640 : DagTree := DagTree.split p3_sub_636 71057023948 p3_sub_639

private noncomputable def p3_ent_641 : DagTree :=
  DagTree.entry 51651012 1143476739 71005389832 []

private noncomputable def p3_ent_642 : DagTree :=
  DagTree.entry 51651028 1143476747 71005389856 []

private noncomputable def p3_sub_643 : DagTree := DagTree.split p3_ent_641 71057040844 p3_ent_642

private noncomputable def p3_ent_644 : DagTree :=
  DagTree.entry 53743744 1141383233 71005389058 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57938048, opp0 := 1141383489, next0 := 71009583618, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 57938048, opp0 := 1141383489, next0 := 71009583618, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744000, opp0 := 1141399617, next0 := 71005405698, footprint := 72, threats := ⟨206159216640, 2130440, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 53744000, opp0 := 1141399617, next0 := 71005405698, footprint := 55, threats := ⟨3271569603, 6125015, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744000, opp0 := 1145577537, next0 := 71009583618, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 53744000, opp0 := 1145577537, next0 := 71009583618, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 35))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744000, opp0 := 69860859969, next0 := 139724866050, footprint := 12, threats := ⟨798720, 2130441, 4160, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 53744000, opp0 := 69860859969, next0 := 139724866050, footprint := 115, threats := ⟨209429987523, 6125014, 794755, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_645 : DagTree :=
  DagTree.entry 53743748 1141383235 71005389064 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57938052, opp0 := 1141383491, next0 := 71009583624, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 57938052, opp0 := 1141383491, next0 := 71009583624, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744004, opp0 := 1141399619, next0 := 71005405704, footprint := 72, threats := ⟨206159216640, 2130440, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 53744004, opp0 := 1141399619, next0 := 71005405704, footprint := 55, threats := ⟨3271569603, 6125015, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744004, opp0 := 1145577539, next0 := 71009583624, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 53744004, opp0 := 1145577539, next0 := 71009583624, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 35))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744004, opp0 := 69860859971, next0 := 139724866056, footprint := 12, threats := ⟨798720, 2130441, 4160, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 53744004, opp0 := 69860859971, next0 := 139724866056, footprint := 115, threats := ⟨209429987523, 6125014, 794755, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_646 : DagTree :=
  DagTree.entry 53743764 1141383243 71005389088 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57938068, opp0 := 1141383499, next0 := 71009583648, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 57938068, opp0 := 1141383499, next0 := 71009583648, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744020, opp0 := 1141399627, next0 := 71005405728, footprint := 72, threats := ⟨206159216640, 2130440, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 53744020, opp0 := 1141399627, next0 := 71005405728, footprint := 55, threats := ⟨3271569603, 6125015, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744020, opp0 := 1145577547, next0 := 71009583648, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 53744020, opp0 := 1145577547, next0 := 71009583648, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53744020, opp0 := 69860859979, next0 := 139724866080, footprint := 12, threats := ⟨798720, 2130441, 4160, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 53744020, opp0 := 69860859979, next0 := 139724866080, footprint := 115, threats := ⟨209429987523, 6125014, 794755, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_647 : DagTree := DagTree.split p3_ent_645 71059132812 p3_ent_646

private noncomputable def p3_sub_648 : DagTree := DagTree.split p3_ent_644 71059132802 p3_sub_647

private noncomputable def p3_sub_649 : DagTree := DagTree.split p3_sub_643 71057040884 p3_sub_648

private noncomputable def p3_sub_650 : DagTree := DagTree.split p3_sub_640 71057040834 p3_sub_649

noncomputable def p3_chunk_651 : DagTree := p3_sub_650

private noncomputable def p3_ent_652 : DagTree :=
  DagTree.entry 68476993 1124667520 71003406594 []

private noncomputable def p3_ent_653 : DagTree :=
  DagTree.entry 67907804 1131413763 71009583648 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_654 : DagTree := DagTree.split p3_ent_652 71071883587 p3_ent_653

private noncomputable def p3_ent_655 : DagTree :=
  DagTree.entry 67940572 1131430147 71009632800 [(1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202158300, opp0 := 1131495683, next0 := 71143916064, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 202158300, opp0 := 1131495683, next0 := 71143916064, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68006108, opp0 := 3278913795, next0 := 73157181984, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 68006108, opp0 := 3278913795, next0 := 73157181984, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202158300, opp0 := 69850906883, next0 := 139863327264, footprint := 20, threats := ⟨50343936, 2130688, 2, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 202158300, opp0 := 69850906883, next0 := 139863327264, footprint := 107, threats := ⟨209380442307, 6124767, 798913, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_656 : DagTree :=
  DagTree.entry 72671301 1126764554 71009697936 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_sub_657 : DagTree := DagTree.split p3_ent_655 71077573372 p3_ent_656

private noncomputable def p3_sub_658 : DagTree := DagTree.split p3_sub_654 71077491452 p3_sub_657

private noncomputable def p3_ent_659 : DagTree :=
  DagTree.entry 73147667 1126175436 71009585184 []

private noncomputable def p3_ent_660 : DagTree :=
  DagTree.entry 85221376 1107857408 71003340865 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (3, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p3_sub_661 : DagTree := DagTree.split p3_ent_659 71082732851 p3_ent_660

private noncomputable def p3_ent_662 : DagTree :=
  DagTree.entry 85221440 1109921920 71005405441 []

private noncomputable def p3_ent_663 : DagTree :=
  DagTree.entry 85221440 1109954560 71005438081 [(4, .toTable 3)]

private noncomputable def p3_ent_664 : DagTree :=
  DagTree.entry 85237952 1110003712 71005503745 [(4, .toTable 1)]

private noncomputable def p3_sub_665 : DagTree := DagTree.split p3_ent_663 71090659521 p3_ent_664

private noncomputable def p3_sub_666 : DagTree := DagTree.split p3_ent_662 71090626881 p3_sub_665

private noncomputable def p3_sub_667 : DagTree := DagTree.split p3_sub_661 71088562241 p3_sub_666

private noncomputable def p3_sub_668 : DagTree := DagTree.split p3_sub_658 71082369237 p3_sub_667

noncomputable def p3_chunk_669 : DagTree := p3_sub_668

noncomputable def p3_node_670 : DagTree := DagTree.split p3_chunk_651 71059132852 p3_chunk_669

noncomputable def p3_node_671 : DagTree := DagTree.split p3_node_633 71054970308 p3_node_670

private noncomputable def p3_ent_672 : DagTree :=
  DagTree.entry 85254208 1109987329 71005503618 [(4, .toTable 3)]

private noncomputable def p3_ent_673 : DagTree :=
  DagTree.entry 85254209 1114181760 71009698050 []

private noncomputable def p3_sub_674 : DagTree := DagTree.split p3_ent_672 71090757826 p3_ent_673

private noncomputable def p3_ent_675 : DagTree :=
  DagTree.entry 85730579 1113592524 71009585184 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p3_ent_676 : DagTree :=
  DagTree.entry 87302208 1112035328 71009599617 [(4, .toMirror 5)]

private noncomputable def p3_sub_677 : DagTree := DagTree.split p3_ent_675 71095315763 p3_ent_676

private noncomputable def p3_sub_678 : DagTree := DagTree.split p3_sub_674 71094952259 p3_sub_677

private noncomputable def p3_ent_679 : DagTree :=
  DagTree.entry 89432129 1109938306 71009632516 [(4, .toTable 4)]

private noncomputable def p3_ent_680 : DagTree :=
  DagTree.entry 101974080 1091043329 71003279490 [(0, .toTable 4), (1, .toTable 4), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 0), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p3_sub_681 : DagTree := DagTree.split p3_ent_679 71099064645 p3_ent_680

private noncomputable def p3_ent_682 : DagTree :=
  DagTree.entry 101974080 1091043456 71003279617 [(0, .toTable 4), (1, .toTable 0), (2, .toTable 4), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p3_ent_683 : DagTree :=
  DagTree.entry 101974081 1091043712 71003279874 [(2, .toTable 4)]

private noncomputable def p3_ent_684 : DagTree :=
  DagTree.entry 101974080 1091047424 71003283585 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (1, .toTable 4), (2, .toTable 4), (3, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p3_sub_685 : DagTree := DagTree.split p3_ent_683 71105253955 p3_ent_684

private noncomputable def p3_sub_686 : DagTree := DagTree.split p3_ent_682 71105253697 p3_sub_685

private noncomputable def p3_sub_687 : DagTree := DagTree.split p3_sub_681 71105253570 p3_sub_686

private noncomputable def p3_sub_688 : DagTree := DagTree.split p3_sub_678 71096901825 p3_sub_687

noncomputable def p3_chunk_689 : DagTree := p3_sub_688

private noncomputable def p3_ent_690 : DagTree :=
  DagTree.entry 101986312 1091043335 71003291728 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102002696, opp0 := 1091043351, next0 := 71003308128, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 102002696, opp0 := 1091043351, next0 := 71003308128, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102002696, opp0 := 1091043399, next0 := 71003308176, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 102002696, opp0 := 1091043399, next0 := 71003308176, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 4), (4, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102002696, opp0 := 69810520071, next0 := 139722784848, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 102002696, opp0 := 69810520071, next0 := 139722784848, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_691 : DagTree :=
  DagTree.entry 101974081 1093140608 71005376770 [(2, .toExpr 0 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p3_sub_692 : DagTree := DagTree.split p3_ent_690 71105278040 p3_ent_691

private noncomputable def p3_ent_693 : DagTree :=
  DagTree.entry 101978176 1093140481 71005380738 [(0, .toTable 4), (1, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (2, .toTable 2), (3, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (5, .toTable 4), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_694 : DagTree :=
  DagTree.entry 101982272 1093144576 71005388929 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_695 : DagTree := DagTree.split p3_ent_693 71107358914 p3_ent_694

private noncomputable def p3_sub_696 : DagTree := DagTree.split p3_sub_692 71107350851 p3_sub_695

private noncomputable def p3_ent_697 : DagTree :=
  DagTree.entry 101994560 1093148673 71005405314 [(0, .toTable 1), (2, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 1097342977, next0 := 71009599620, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 1097342977, next0 := 71009599620, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69812625409, next0 := 139724882052, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69812625409, next0 := 139724882052, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_698 : DagTree :=
  DagTree.entry 101994688 1093148675 71005405444 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_699 : DagTree := DagTree.split p3_ent_697 71107399874 p3_ent_698

private noncomputable def p3_ent_700 : DagTree :=
  DagTree.entry 101998657 1093144960 71005405698 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_701 : DagTree :=
  DagTree.entry 101998657 1093177472 71005438210 []

private noncomputable def p3_ent_702 : DagTree :=
  DagTree.entry 102031424 1093210240 71005503745 []

private noncomputable def p3_sub_703 : DagTree := DagTree.split p3_ent_701 71107436867 p3_ent_702

private noncomputable def p3_sub_704 : DagTree := DagTree.split p3_ent_700 71107404355 p3_sub_703

private noncomputable def p3_sub_705 : DagTree := DagTree.split p3_sub_699 71107400132 p3_sub_704

private noncomputable def p3_sub_706 : DagTree := DagTree.split p3_sub_696 71107371201 p3_sub_705

noncomputable def p3_chunk_707 : DagTree := p3_sub_706

noncomputable def p3_node_708 : DagTree := DagTree.split p3_chunk_689 71105257665 p3_chunk_707

private noncomputable def p3_ent_709 : DagTree :=
  DagTree.entry 104075288 1091051527 71005388896 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 2), (4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_ent_710 : DagTree :=
  DagTree.entry 104075396 1091051587 71005389064 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091780, opp0 := 69810528323, next0 := 139724882184, footprint := 10, threats := ⟨786624, 262666, 66, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091780, opp0 := 69810528323, next0 := 139724882184, footprint := 117, threats := ⟨209429999619, 7992789, 798849, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_711 : DagTree := DagTree.split p3_ent_709 71109464184 p3_ent_710

private noncomputable def p3_ent_712 : DagTree :=
  DagTree.entry 104075412 1091051595 71005389088 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091796, opp0 := 69810528331, next0 := 139724882208, footprint := 10, threats := ⟨786624, 262666, 66, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091796, opp0 := 69810528331, next0 := 139724882208, footprint := 117, threats := ⟨209429999619, 7992789, 798849, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_713 : DagTree :=
  DagTree.entry 104075416 1091051591 71005389088 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091800, opp0 := 69810528327, next0 := 139724882208, footprint := 10, threats := ⟨786624, 262658, 66, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091800, opp0 := 69810528327, next0 := 139724882208, footprint := 117, threats := ⟨209429999619, 7992797, 798849, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_714 : DagTree := DagTree.split p3_ent_712 71109464500 p3_ent_713

private noncomputable def p3_sub_715 : DagTree := DagTree.split p3_sub_711 71109464460 p3_sub_714

private noncomputable def p3_ent_716 : DagTree :=
  DagTree.entry 104075908 1091051843 71005389832 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270212, opp0 := 1091052867, next0 := 71009585160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 108270212, opp0 := 1091052867, next0 := 71009585160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270212, opp0 := 69810528579, next0 := 139729060872, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 108270212, opp0 := 69810528579, next0 := 139729060872, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_717 : DagTree :=
  DagTree.entry 104075924 1091051851 71005389856 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270228, opp0 := 1091052875, next0 := 71009585184, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 108270228, opp0 := 1091052875, next0 := 71009585184, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270228, opp0 := 69810528587, next0 := 139729060896, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 108270228, opp0 := 69810528587, next0 := 139729060896, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_718 : DagTree := DagTree.split p3_ent_716 71109465740 p3_ent_717

private noncomputable def p3_ent_719 : DagTree :=
  DagTree.entry 104075928 1091051847 71005389856 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270232, opp0 := 1091052871, next0 := 71009585184, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 108270232, opp0 := 1091052871, next0 := 71009585184, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270232, opp0 := 69810528583, next0 := 139729060896, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 108270232, opp0 := 69810528583, next0 := 139729060896, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_720 : DagTree :=
  DagTree.entry 104083464 1091059719 71005405264 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083528, opp0 := 1091059735, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 2392064, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104083528, opp0 := 1091059735, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 5863391, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083480, opp0 := 1091059783, next0 := 71005405344, footprint := 72, threats := ⟨206159216640, 2392064, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104083480, opp0 := 1091059783, next0 := 71005405344, footprint := 55, threats := ⟨3271569603, 5863391, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083480, opp0 := 1095254023, next0 := 71009599584, footprint := 66, threats := ⟨206158430400, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104083480, opp0 := 1095254023, next0 := 71009599584, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toTable 4), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083480, opp0 := 69810536455, next0 := 139724882016, footprint := 10, threats := ⟨786624, 295428, 3, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104083480, opp0 := 69810536455, next0 := 139724882016, footprint := 117, threats := ⟨209429999619, 7960027, 798912, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_721 : DagTree :=
  DagTree.entry 104108056 1091067911 71005438048 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 5), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p3_sub_722 : DagTree := DagTree.split p3_ent_720 71109488728 p3_ent_721

private noncomputable def p3_sub_723 : DagTree := DagTree.split p3_ent_719 71109465784 p3_sub_722

private noncomputable def p3_sub_724 : DagTree := DagTree.split p3_sub_718 71109465780 p3_sub_723

private noncomputable def p3_sub_725 : DagTree := DagTree.split p3_sub_715 71109464504 p3_sub_724

noncomputable def p3_chunk_726 : DagTree := p3_sub_725

private noncomputable def p3_ent_727 : DagTree :=
  DagTree.entry 104108164 1091067971 71005438216 [(0, .toTable 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 0), (3, .toTable 5), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p3_ent_728 : DagTree :=
  DagTree.entry 104108180 1091067979 71005438240 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 3), (3, .toTable 5), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p3_sub_729 : DagTree := DagTree.split p3_ent_727 71109546380 p3_ent_728

private noncomputable def p3_ent_730 : DagTree :=
  DagTree.entry 104108184 1091067975 71005438240 [(2, .toTable 3), (3, .toTable 5), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p3_ent_731 : DagTree :=
  DagTree.entry 104112128 1091063872 71005438081 [(0, .toMirror 5), (1, .toMirror 5), (2, .toTable 0), (3, .toMirror 5), (4, .toMirror 5), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_732 : DagTree := DagTree.split p3_ent_730 71109546424 p3_ent_731

private noncomputable def p3_sub_733 : DagTree := DagTree.split p3_sub_729 71109546420 p3_sub_732

private noncomputable def p3_ent_734 : DagTree :=
  DagTree.entry 104108172 1091133507 71005503760 [(0, .toTable 3), (3, .toTable 4), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_ent_735 : DagTree :=
  DagTree.entry 104112129 1091129408 71005503618 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 6), (5, .toTable 0), (6, .toTable 4)]

private noncomputable def p3_sub_736 : DagTree := DagTree.split p3_ent_734 71109611932 p3_ent_735

private noncomputable def p3_ent_737 : DagTree :=
  DagTree.entry 104112133 1091129410 71005503624 [(0, .toTable 0), (1, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112141, opp0 := 1095323714, next0 := 71009697936, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 104112141, opp0 := 1095323714, next0 := 71009697936, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69810606146, next0 := 139724980368, footprint := 9, threats := ⟨786435, 266305, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69810606146, next0 := 139724980368, footprint := 118, threats := ⟨209429999808, 7989150, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_738 : DagTree :=
  DagTree.entry 104112149 1091129418 71005503648 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p3_ent_739 : DagTree :=
  DagTree.entry 104112131 1091129536 71005503748 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p3_sub_740 : DagTree := DagTree.split p3_ent_738 71109615797 p3_ent_739

private noncomputable def p3_sub_741 : DagTree := DagTree.split p3_ent_737 71109615757 p3_sub_740

private noncomputable def p3_sub_742 : DagTree := DagTree.split p3_sub_736 71109615747 p3_sub_741

private noncomputable def p3_sub_743 : DagTree := DagTree.split p3_sub_733 71109550209 p3_sub_742

noncomputable def p3_chunk_744 : DagTree := p3_sub_743

noncomputable def p3_node_745 : DagTree := DagTree.split p3_chunk_726 71109546104 p3_chunk_744

noncomputable def p3_node_746 : DagTree := DagTree.split p3_node_708 71107535169 p3_node_745

noncomputable def p3_node_747 : DagTree := DagTree.split p3_node_671 71090741697 p3_node_746

private noncomputable def p3_ent_748 : DagTree :=
  DagTree.entry 104112139 1091129540 71005503760 []

private noncomputable def p3_ent_749 : DagTree :=
  DagTree.entry 104112141 1091129538 71005503760 []

private noncomputable def p3_sub_750 : DagTree := DagTree.split p3_ent_748 71109615899 p3_ent_749

private noncomputable def p3_ent_751 : DagTree :=
  DagTree.entry 101998657 1097339008 71009599746 []

private noncomputable def p3_ent_752 : DagTree :=
  DagTree.entry 104075404 1095245891 71009583376 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p3_sub_753 : DagTree := DagTree.split p3_ent_751 71111598403 p3_ent_752

private noncomputable def p3_sub_754 : DagTree := DagTree.split p3_sub_750 71109615901 p3_sub_753

private noncomputable def p3_ent_755 : DagTree :=
  DagTree.entry 104075660 1095245907 71009583648 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076172, opp0 := 1095262291, next0 := 71009600544, footprint := 66, threats := ⟨206158430400, 2, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104076172, opp0 := 1095262291, next0 := 71009600544, footprint := 61, threats := ⟨3272355843, 8255453, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_756 : DagTree :=
  DagTree.entry 104075668 1095245899 71009583648 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076180, opp0 := 1095262283, next0 := 71009600544, footprint := 66, threats := ⟨206158430400, 2, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104076180, opp0 := 1095262283, next0 := 71009600544, footprint := 61, threats := ⟨3272355843, 8255453, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_757 : DagTree := DagTree.split p3_ent_755 71113659308 p3_ent_756

private noncomputable def p3_ent_758 : DagTree :=
  DagTree.entry 104075916 1095246147 71009584144 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p3_ent_759 : DagTree :=
  DagTree.entry 104075932 1095247171 71009585184 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 4)]

private noncomputable def p3_sub_760 : DagTree := DagTree.split p3_ent_758 71113660060 p3_ent_759

private noncomputable def p3_sub_761 : DagTree := DagTree.split p3_sub_757 71113659316 p3_sub_760

private noncomputable def p3_sub_762 : DagTree := DagTree.split p3_sub_754 71113658780 p3_sub_761

noncomputable def p3_chunk_763 : DagTree := p3_sub_762

private noncomputable def p3_ent_764 : DagTree :=
  DagTree.entry 104076940 1095246163 71009585184 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 4)]

private noncomputable def p3_ent_765 : DagTree :=
  DagTree.entry 104076948 1095246155 71009585184 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 4)]

private noncomputable def p3_sub_766 : DagTree := DagTree.split p3_ent_764 71113662124 p3_ent_765

private noncomputable def p3_ent_767 : DagTree :=
  DagTree.entry 104076952 1095246151 71009585184 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 4)]

private noncomputable def p3_ent_768 : DagTree :=
  DagTree.entry 104091672 1095245831 71009599584 [(1, .toTable 1), (2, .toTable 5), (4, .toTable 5), (6, .toTable 2)]

private noncomputable def p3_sub_769 : DagTree := DagTree.split p3_ent_767 71113662136 p3_ent_768

private noncomputable def p3_sub_770 : DagTree := DagTree.split p3_sub_766 71113662132 p3_sub_769

private noncomputable def p3_ent_771 : DagTree :=
  DagTree.entry 104091800 1095245895 71009599776 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104124568, opp0 := 1095246151, next0 := 71009632800, footprint := 68, threats := ⟨206158442496, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 104124568, opp0 := 1095246151, next0 := 71009632800, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_772 : DagTree :=
  DagTree.entry 104112131 1095323712 71009697924 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112139, opp0 := 1095323716, next0 := 71009697936, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 104112139, opp0 := 1095323716, next0 := 71009697936, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toTable 6), (5, .toTable 0), (6, .toTable 4)]

private noncomputable def p3_sub_773 : DagTree := DagTree.split p3_ent_771 71113691576 p3_ent_772

private noncomputable def p3_ent_774 : DagTree :=
  DagTree.entry 104112135 1095323840 71009698056 [(0, .toTable 0)]

private noncomputable def p3_ent_775 : DagTree :=
  DagTree.entry 104112151 1095323848 71009698080 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112663, opp0 := 1095324104, next0 := 71009698848, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104112663, opp0 := 1095324104, next0 := 71009698848, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_ent_776 : DagTree :=
  DagTree.entry 104112277 1095323722 71009698080 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112789, opp0 := 1095323978, next0 := 71009698848, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104112789, opp0 := 1095323978, next0 := 71009698848, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_sub_777 : DagTree := DagTree.split p3_ent_775 71113810231 p3_ent_776

private noncomputable def p3_sub_778 : DagTree := DagTree.split p3_ent_774 71113810191 p3_sub_777

private noncomputable def p3_sub_779 : DagTree := DagTree.split p3_sub_773 71113810055 p3_sub_778

private noncomputable def p3_sub_780 : DagTree := DagTree.split p3_sub_770 71113691256 p3_sub_779

noncomputable def p3_chunk_781 : DagTree := p3_sub_780

noncomputable def p3_node_782 : DagTree := DagTree.split p3_chunk_763 71113661116 p3_chunk_781

private noncomputable def p3_ent_783 : DagTree :=
  DagTree.entry 106168448 1093140544 71009571073 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106168704, opp0 := 69812617280, next0 := 139729048065, footprint := 5, threats := ⟨12291, 33288, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 106168704, opp0 := 69812617280, next0 := 139729048065, footprint := 122, threats := ⟨209430773952, 8222167, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_784 : DagTree :=
  DagTree.entry 106205187 1093165248 71009632516 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p3_sub_785 : DagTree := DagTree.split p3_ent_783 71115739521 p3_ent_784

private noncomputable def p3_ent_786 : DagTree :=
  DagTree.entry 108302360 1091133447 71009697888 [(1, .toTable 1), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_ent_787 : DagTree :=
  DagTree.entry 108302476 1091133523 71009698080 [(4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_sub_788 : DagTree := DagTree.split p3_ent_786 71118000248 p3_ent_787

private noncomputable def p3_sub_789 : DagTree := DagTree.split p3_sub_785 71115837703 p3_sub_788

private noncomputable def p3_ent_790 : DagTree :=
  DagTree.entry 108302484 1091133515 71009698080 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108302996, opp0 := 1091133771, next0 := 71009698848, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 108302996, opp0 := 1091133771, next0 := 71009698848, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_ent_791 : DagTree :=
  DagTree.entry 108302488 1091133511 71009698080 [(4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_sub_792 : DagTree := DagTree.split p3_ent_790 71118000564 p3_ent_791

private noncomputable def p3_ent_793 : DagTree :=
  DagTree.entry 108306453 1091129546 71009698080 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306965, opp0 := 1091129802, next0 := 71009698848, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 108306965, opp0 := 1091129802, next0 := 71009698848, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 4)]

private noncomputable def p3_ent_794 : DagTree :=
  DagTree.entry 118751296 1074270211 71003283588 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p3_ent_795 : DagTree :=
  DagTree.entry 118751296 1074270337 71003283714 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p3_sub_796 : DagTree := DagTree.split p3_ent_794 71122034884 p3_ent_795

private noncomputable def p3_sub_797 : DagTree := DagTree.split p3_ent_793 71118004533 p3_sub_796

private noncomputable def p3_sub_798 : DagTree := DagTree.split p3_sub_792 71118000568 p3_sub_797

private noncomputable def p3_sub_799 : DagTree := DagTree.split p3_sub_789 71118000556 p3_sub_798

noncomputable def p3_chunk_800 : DagTree := p3_sub_799

private noncomputable def p3_ent_801 : DagTree :=
  DagTree.entry 118751296 1074278401 71003291778 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 9)))]

private noncomputable def p3_ent_802 : DagTree :=
  DagTree.entry 118751296 1076367361 71005380738 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p3_sub_803 : DagTree := DagTree.split p3_ent_801 71122043074 p3_ent_802

private noncomputable def p3_ent_804 : DagTree :=
  DagTree.entry 118775872 1076400257 71005438210 []

private noncomputable def p3_ent_805 : DagTree :=
  DagTree.entry 118792257 1076384130 71005438468 [(4, .toTable 4)]

private noncomputable def p3_sub_806 : DagTree := DagTree.split p3_ent_804 71124214082 p3_ent_805

private noncomputable def p3_sub_807 : DagTree := DagTree.split p3_sub_803 71124132034 p3_sub_806

private noncomputable def p3_ent_808 : DagTree :=
  DagTree.entry 118792384 1076384003 71005438468 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p3_ent_809 : DagTree :=
  DagTree.entry 118792640 1076385283 71005440004 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p3_sub_810 : DagTree := DagTree.split p3_ent_808 71124230852 p3_ent_809

private noncomputable def p3_ent_811 : DagTree :=
  DagTree.entry 118792257 1076449410 71005503748 [(4, .toTable 4)]

private noncomputable def p3_ent_812 : DagTree :=
  DagTree.entry 118775872 1080594560 71009632513 []

private noncomputable def p3_ent_813 : DagTree :=
  DagTree.entry 118792257 1080578178 71009632516 [(4, .toTable 4)]

private noncomputable def p3_sub_814 : DagTree := DagTree.split p3_ent_812 71128408385 p3_ent_813

private noncomputable def p3_sub_815 : DagTree := DagTree.split p3_ent_811 71124296005 p3_sub_814

private noncomputable def p3_sub_816 : DagTree := DagTree.split p3_sub_810 71124232644 p3_sub_815

private noncomputable def p3_sub_817 : DagTree := DagTree.split p3_sub_807 71124230725 p3_sub_816

noncomputable def p3_chunk_818 : DagTree := p3_sub_817

noncomputable def p3_node_819 : DagTree := DagTree.split p3_chunk_800 71122035010 p3_chunk_818

noncomputable def p3_node_820 : DagTree := DagTree.split p3_node_782 71113810357 p3_node_819

private noncomputable def p3_ent_821 : DagTree :=
  DagTree.entry 118792384 1080643840 71009698305 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p3_ent_822 : DagTree :=
  DagTree.entry 34893888 1292369921 71137525890 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_823 : DagTree := DagTree.split p3_ent_821 71128490689 p3_ent_822

private noncomputable def p3_ent_824 : DagTree :=
  DagTree.entry 36986944 1292374016 71139623041 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_825 : DagTree :=
  DagTree.entry 36986946 1292374017 71139623044 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_826 : DagTree := DagTree.split p3_ent_824 71176609985 p3_ent_825

private noncomputable def p3_sub_827 : DagTree := DagTree.split p3_sub_823 71172419778 p3_sub_826

private noncomputable def p3_ent_828 : DagTree :=
  DagTree.entry 36986954 1292374021 71139623056 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_829 : DagTree :=
  DagTree.entry 36986950 1292374145 71139623176 [(1, .toTable 0)]

private noncomputable def p3_sub_830 : DagTree := DagTree.split p3_ent_828 71176610010 p3_ent_829

private noncomputable def p3_ent_831 : DagTree :=
  DagTree.entry 36987034 1292374085 71139623200 []

private noncomputable def p3_ent_832 : DagTree :=
  DagTree.entry 36987082 1292374037 71139623200 []

private noncomputable def p3_ent_833 : DagTree :=
  DagTree.entry 36986958 1292374401 71139623440 [(0, .toTable 2)]

private noncomputable def p3_sub_834 : DagTree := DagTree.split p3_ent_832 71176610282 p3_ent_833

private noncomputable def p3_sub_835 : DagTree := DagTree.split p3_ent_831 71176610234 p3_sub_834

private noncomputable def p3_sub_836 : DagTree := DagTree.split p3_sub_830 71176610126 p3_sub_835

private noncomputable def p3_sub_837 : DagTree := DagTree.split p3_sub_827 71176609990 p3_sub_836

noncomputable def p3_chunk_838 : DagTree := p3_sub_837

private noncomputable def p3_ent_839 : DagTree :=
  DagTree.entry 36987264 1292374080 71139623425 []

private noncomputable def p3_ent_840 : DagTree :=
  DagTree.entry 36990980 1292369923 71139622984 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_841 : DagTree := DagTree.split p3_ent_839 71176610689 p3_ent_840

private noncomputable def p3_ent_842 : DagTree :=
  DagTree.entry 36990996 1292369931 71139623008 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_843 : DagTree :=
  DagTree.entry 36986893 1292406786 71139655760 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_844 : DagTree := DagTree.split p3_ent_842 71176614004 p3_ent_843

private noncomputable def p3_sub_845 : DagTree := DagTree.split p3_sub_841 71176613964 p3_sub_844

private noncomputable def p3_ent_846 : DagTree :=
  DagTree.entry 36986894 1292406785 71139655760 [(0, .toTable 4)]

private noncomputable def p3_ent_847 : DagTree :=
  DagTree.entry 36986945 1292406784 71139655810 [(1, .toTable 1)]

private noncomputable def p3_sub_848 : DagTree := DagTree.split p3_ent_846 71176642654 p3_ent_847

private noncomputable def p3_ent_849 : DagTree :=
  DagTree.entry 36986950 1292406785 71139655816 [(0, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_850 : DagTree :=
  DagTree.entry 36986957 1292406802 71139655840 []

private noncomputable def p3_ent_851 : DagTree :=
  DagTree.entry 36986965 1292406794 71139655840 []

private noncomputable def p3_sub_852 : DagTree := DagTree.split p3_ent_850 71176642797 p3_ent_851

private noncomputable def p3_sub_853 : DagTree := DagTree.split p3_ent_849 71176642766 p3_sub_852

private noncomputable def p3_sub_854 : DagTree := DagTree.split p3_sub_848 71176642755 p3_sub_853

private noncomputable def p3_sub_855 : DagTree := DagTree.split p3_sub_845 71176642653 p3_sub_854

noncomputable def p3_chunk_856 : DagTree := p3_sub_855

noncomputable def p3_node_857 : DagTree := DagTree.split p3_chunk_838 71176610398 p3_chunk_856

private noncomputable def p3_ent_858 : DagTree :=
  DagTree.entry 36986966 1292406793 71139655840 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_859 : DagTree :=
  DagTree.entry 36987082 1292406789 71139655952 []

private noncomputable def p3_sub_860 : DagTree := DagTree.split p3_ent_858 71176642806 p3_ent_859

private noncomputable def p3_ent_861 : DagTree :=
  DagTree.entry 36987201 1292406912 71139656194 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_862 : DagTree :=
  DagTree.entry 36987203 1292407424 71139656708 []

private noncomputable def p3_sub_863 : DagTree := DagTree.split p3_ent_861 71176643395 p3_ent_862

private noncomputable def p3_sub_864 : DagTree := DagTree.split p3_sub_860 71176643034 p3_sub_863

private noncomputable def p3_ent_865 : DagTree :=
  DagTree.entry 36999310 1292394561 71139655952 [(0, .toTable 3)]

private noncomputable def p3_ent_866 : DagTree :=
  DagTree.entry 37019650 1292374017 71139655748 [(2, .toTable 4)]

private noncomputable def p3_sub_867 : DagTree := DagTree.split p3_ent_865 71176655262 p3_ent_866

private noncomputable def p3_ent_868 : DagTree :=
  DagTree.entry 37019658 1292374021 71139655760 [(2, .toTable 4)]

private noncomputable def p3_ent_869 : DagTree :=
  DagTree.entry 37019712 1292374144 71139655937 [(2, .toTable 1)]

private noncomputable def p3_ent_870 : DagTree :=
  DagTree.entry 37019726 1292374417 71139656224 []

private noncomputable def p3_sub_871 : DagTree := DagTree.split p3_ent_869 71176675649 p3_ent_870

private noncomputable def p3_sub_872 : DagTree := DagTree.split p3_ent_868 71176675418 p3_sub_871

private noncomputable def p3_sub_873 : DagTree := DagTree.split p3_sub_867 71176675398 p3_sub_872

private noncomputable def p3_sub_874 : DagTree := DagTree.split p3_sub_864 71176643911 p3_sub_873

noncomputable def p3_chunk_875 : DagTree := p3_sub_874

private noncomputable def p3_ent_876 : DagTree :=
  DagTree.entry 36986909 1292472322 71139721312 [(3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_877 : DagTree :=
  DagTree.entry 36987078 1292472321 71139721480 []

private noncomputable def p3_sub_878 : DagTree := DagTree.split p3_ent_876 71176708221 p3_ent_877

private noncomputable def p3_ent_879 : DagTree :=
  DagTree.entry 36987094 1292472329 71139721504 []

private noncomputable def p3_ent_880 : DagTree :=
  DagTree.entry 36987203 1292472448 71139721732 []

private noncomputable def p3_sub_881 : DagTree := DagTree.split p3_ent_879 71176708598 p3_ent_880

private noncomputable def p3_sub_882 : DagTree := DagTree.split p3_sub_878 71176708558 p3_sub_881

private noncomputable def p3_ent_883 : DagTree :=
  DagTree.entry 37019968 1292439680 71139721729 [(0, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p3_ent_884 : DagTree :=
  DagTree.entry 37019970 1292439681 71139721732 []

private noncomputable def p3_sub_885 : DagTree := DagTree.split p3_ent_883 71176741697 p3_ent_884

private noncomputable def p3_ent_886 : DagTree :=
  DagTree.entry 36963997 1296568642 71143794720 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_887 : DagTree :=
  DagTree.entry 36986883 1296568320 71143817284 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_888 : DagTree :=
  DagTree.entry 36986891 1296568324 71143817296 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_889 : DagTree := DagTree.split p3_ent_887 71180804167 p3_ent_888

private noncomputable def p3_sub_890 : DagTree := DagTree.split p3_ent_886 71180758717 p3_sub_889

private noncomputable def p3_sub_891 : DagTree := DagTree.split p3_sub_885 71176741702 p3_sub_890

private noncomputable def p3_sub_892 : DagTree := DagTree.split p3_sub_882 71176708935 p3_sub_891

noncomputable def p3_chunk_893 : DagTree := p3_sub_892

noncomputable def p3_node_894 : DagTree := DagTree.split p3_chunk_875 71176675950 p3_chunk_893

noncomputable def p3_node_895 : DagTree := DagTree.split p3_node_857 71176642805 p3_node_894

noncomputable def p3_node_896 : DagTree := DagTree.split p3_node_820 71128424773 p3_node_895

noncomputable def p3_node_897 : DagTree := DagTree.split p3_node_747 71109615879 p3_node_896

private noncomputable def p3_ent_898 : DagTree :=
  DagTree.entry 36986893 1296568322 71143817296 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_899 : DagTree :=
  DagTree.entry 36986950 1296568321 71143817352 [(0, .toTable 1), (2, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_900 : DagTree := DagTree.split p3_ent_898 71180804189 p3_ent_899

private noncomputable def p3_ent_901 : DagTree :=
  DagTree.entry 36986955 1296568340 71143817376 []

private noncomputable def p3_ent_902 : DagTree :=
  DagTree.entry 36986957 1296568338 71143817376 []

private noncomputable def p3_sub_903 : DagTree := DagTree.split p3_ent_901 71180804331 p3_ent_902

private noncomputable def p3_sub_904 : DagTree := DagTree.split p3_sub_900 71180804302 p3_sub_903

private noncomputable def p3_ent_905 : DagTree :=
  DagTree.entry 36986965 1296568330 71143817376 []

private noncomputable def p3_ent_906 : DagTree :=
  DagTree.entry 36987072 1296568320 71143817473 []

private noncomputable def p3_sub_907 : DagTree := DagTree.split p3_ent_905 71180804341 p3_ent_906

private noncomputable def p3_ent_908 : DagTree :=
  DagTree.entry 36987078 1296568329 71143817488 []

private noncomputable def p3_ent_909 : DagTree :=
  DagTree.entry 36987082 1296568325 71143817488 []

private noncomputable def p3_sub_910 : DagTree := DagTree.split p3_ent_908 71180804566 p3_ent_909

private noncomputable def p3_sub_911 : DagTree := DagTree.split p3_sub_907 71180804545 p3_sub_910

private noncomputable def p3_sub_912 : DagTree := DagTree.split p3_sub_904 71180804333 p3_sub_911

noncomputable def p3_chunk_913 : DagTree := p3_sub_912

private noncomputable def p3_ent_914 : DagTree :=
  DagTree.entry 36986887 1296601088 71143850056 [(0, .toTable 0)]

private noncomputable def p3_ent_915 : DagTree :=
  DagTree.entry 36986903 1296601096 71143850080 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_916 : DagTree := DagTree.split p3_ent_914 71180836943 p3_ent_915

private noncomputable def p3_ent_917 : DagTree :=
  DagTree.entry 36986907 1296601092 71143850080 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_918 : DagTree :=
  DagTree.entry 36986909 1296601090 71143850080 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_919 : DagTree := DagTree.split p3_ent_917 71180836987 p3_ent_918

private noncomputable def p3_sub_920 : DagTree := DagTree.split p3_sub_916 71180836983 p3_sub_919

private noncomputable def p3_ent_921 : DagTree :=
  DagTree.entry 36987078 1296601089 71143850248 []

private noncomputable def p3_ent_922 : DagTree :=
  DagTree.entry 36987086 1296601105 71143850272 []

private noncomputable def p3_sub_923 : DagTree := DagTree.split p3_ent_921 71180837326 p3_ent_922

private noncomputable def p3_ent_924 : DagTree :=
  DagTree.entry 36987094 1296601097 71143850272 []

private noncomputable def p3_ent_925 : DagTree :=
  DagTree.entry 36987098 1296601093 71143850272 []

private noncomputable def p3_ent_926 : DagTree :=
  DagTree.entry 36987203 1296601216 71143850500 []

private noncomputable def p3_sub_927 : DagTree := DagTree.split p3_ent_925 71180837370 p3_ent_926

private noncomputable def p3_sub_928 : DagTree := DagTree.split p3_ent_924 71180837366 p3_sub_927

private noncomputable def p3_sub_929 : DagTree := DagTree.split p3_sub_923 71180837358 p3_sub_928

private noncomputable def p3_sub_930 : DagTree := DagTree.split p3_sub_920 71180836989 p3_sub_929

noncomputable def p3_chunk_931 : DagTree := p3_sub_930

noncomputable def p3_node_932 : DagTree := DagTree.split p3_chunk_913 71180804570 p3_chunk_931

private noncomputable def p3_ent_933 : DagTree :=
  DagTree.entry 37003339 1296584708 71143850128 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_934 : DagTree :=
  DagTree.entry 37003421 1296584770 71143850272 []

private noncomputable def p3_sub_935 : DagTree := DagTree.split p3_ent_933 71180853467 p3_ent_934

private noncomputable def p3_ent_936 : DagTree :=
  DagTree.entry 37003467 1296584724 71143850272 []

private noncomputable def p3_ent_937 : DagTree :=
  DagTree.entry 37019654 1296568321 71143850056 [(2, .toTable 4)]

private noncomputable def p3_sub_938 : DagTree := DagTree.split p3_ent_936 71180853739 p3_ent_937

private noncomputable def p3_sub_939 : DagTree := DagTree.split p3_sub_935 71180853693 p3_sub_938

private noncomputable def p3_ent_940 : DagTree :=
  DagTree.entry 37019670 1296568329 71143850080 [(2, .toTable 4)]

private noncomputable def p3_ent_941 : DagTree :=
  DagTree.entry 37019674 1296568325 71143850080 [(2, .toTable 4)]

private noncomputable def p3_sub_942 : DagTree := DagTree.split p3_ent_940 71180869750 p3_ent_941

private noncomputable def p3_ent_943 : DagTree :=
  DagTree.entry 36986967 1296666632 71143915680 []

private noncomputable def p3_ent_944 : DagTree :=
  DagTree.entry 36986971 1296666628 71143915680 []

private noncomputable def p3_ent_945 : DagTree :=
  DagTree.entry 36986973 1296666626 71143915680 []

private noncomputable def p3_sub_946 : DagTree := DagTree.split p3_ent_944 71180902651 p3_ent_945

private noncomputable def p3_sub_947 : DagTree := DagTree.split p3_ent_943 71180902647 p3_sub_946

private noncomputable def p3_sub_948 : DagTree := DagTree.split p3_sub_942 71180869754 p3_sub_947

private noncomputable def p3_sub_949 : DagTree := DagTree.split p3_sub_939 71180869710 p3_sub_948

noncomputable def p3_chunk_950 : DagTree := p3_sub_949

private noncomputable def p3_ent_951 : DagTree :=
  DagTree.entry 37003355 1296650244 71143915680 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_952 : DagTree :=
  DagTree.entry 37019969 1296633984 71143916034 [(4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_953 : DagTree := DagTree.split p3_ent_951 71180919035 p3_ent_952

private noncomputable def p3_ent_954 : DagTree :=
  DagTree.entry 41181338 1292406853 71143850272 []

private noncomputable def p3_ent_955 : DagTree :=
  DagTree.entry 41193614 1292394577 71143850272 []

private noncomputable def p3_sub_956 : DagTree := DagTree.split p3_ent_954 71185031610 p3_ent_955

private noncomputable def p3_sub_957 : DagTree := DagTree.split p3_sub_953 71180936003 p3_sub_956

private noncomputable def p3_ent_958 : DagTree :=
  DagTree.entry 41193622 1292394569 71143850272 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_ent_959 : DagTree :=
  DagTree.entry 41198464 1292391488 71143852033 [(2, .toTable 4), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_960 : DagTree := DagTree.split p3_ent_958 71185043894 p3_ent_959

private noncomputable def p3_ent_961 : DagTree :=
  DagTree.entry 41214082 1292439617 71143915780 []

private noncomputable def p3_ent_962 : DagTree :=
  DagTree.entry 41214090 1292439621 71143915792 []

private noncomputable def p3_ent_963 : DagTree :=
  DagTree.entry 51642816 1275596801 71137501698 [(1, .toTable 1)]

private noncomputable def p3_sub_964 : DagTree := DagTree.split p3_ent_962 71185129882 p3_ent_963

private noncomputable def p3_sub_965 : DagTree := DagTree.split p3_ent_961 71185129862 p3_sub_964

private noncomputable def p3_sub_966 : DagTree := DagTree.split p3_sub_960 71185050497 p3_sub_965

private noncomputable def p3_sub_967 : DagTree := DagTree.split p3_sub_957 71185043886 p3_sub_966

noncomputable def p3_chunk_968 : DagTree := p3_sub_967

noncomputable def p3_node_969 : DagTree := DagTree.split p3_chunk_950 71180902653 p3_chunk_968

noncomputable def p3_node_970 : DagTree := DagTree.split p3_node_932 71180837703 p3_node_969

private noncomputable def p3_ent_971 : DagTree :=
  DagTree.entry 51642820 1275596803 71137501704 [(1, .toTable 2)]

private noncomputable def p3_ent_972 : DagTree :=
  DagTree.entry 51642836 1275596811 71137501728 [(1, .toTable 1)]

private noncomputable def p3_sub_973 : DagTree := DagTree.split p3_ent_971 71189144524 p3_ent_972

private noncomputable def p3_ent_974 : DagTree :=
  DagTree.entry 51643840 1275597313 71137503234 [(0, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toMirror 6), (6, .toTable 3)]

private noncomputable def p3_ent_975 : DagTree :=
  DagTree.entry 51643860 1275597323 71137503264 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_sub_976 : DagTree := DagTree.split p3_ent_974 71189147074 p3_ent_975

private noncomputable def p3_sub_977 : DagTree := DagTree.split p3_sub_973 71189144564 p3_sub_976

private noncomputable def p3_ent_978 : DagTree :=
  DagTree.entry 51651012 1275597315 71137510408 []

private noncomputable def p3_ent_979 : DagTree :=
  DagTree.entry 51652032 1275597315 71137511428 [(3, .toTable 0), (4, .toTable 0), (5, .toMirror 6), (6, .toTable 0)]

private noncomputable def p3_sub_980 : DagTree := DagTree.split p3_ent_978 71189161420 p3_ent_979

private noncomputable def p3_ent_981 : DagTree :=
  DagTree.entry 51652032 1277694465 71139608578 [(0, .toTable 0), (3, .toTable 5), (4, .toMirror 6), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p3_ent_982 : DagTree :=
  DagTree.entry 51652036 1277694467 71139608584 []

private noncomputable def p3_ent_983 : DagTree :=
  DagTree.entry 51652052 1277694475 71139608608 []

private noncomputable def p3_sub_984 : DagTree := DagTree.split p3_ent_982 71191260620 p3_ent_983

private noncomputable def p3_sub_985 : DagTree := DagTree.split p3_ent_981 71191260610 p3_sub_984

private noncomputable def p3_sub_986 : DagTree := DagTree.split p3_sub_980 71189163460 p3_sub_985

private noncomputable def p3_sub_987 : DagTree := DagTree.split p3_sub_977 71189147124 p3_sub_986

noncomputable def p3_chunk_988 : DagTree := p3_sub_987

private noncomputable def p3_ent_989 : DagTree :=
  DagTree.entry 53740992 1275605505 71139608578 [(0, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_990 : DagTree :=
  DagTree.entry 53757376 1275605507 71139624964 []

private noncomputable def p3_sub_991 : DagTree := DagTree.split p3_ent_989 71193349570 p3_ent_990

private noncomputable def p3_ent_992 : DagTree :=
  DagTree.entry 53757376 1279799809 71143819266 []

private noncomputable def p3_ent_993 : DagTree :=
  DagTree.entry 67908316 1265631491 71143801888 [(2, .toTable 2)]

private noncomputable def p3_sub_994 : DagTree := DagTree.split p3_ent_992 71197576642 p3_ent_993

private noncomputable def p3_sub_995 : DagTree := DagTree.split p3_sub_991 71193382340 p3_sub_994

private noncomputable def p3_ent_996 : DagTree :=
  DagTree.entry 67941084 1265647875 71143851040 [(1, .toTable 4), (2, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p3_ent_997 : DagTree :=
  DagTree.entry 85238208 1244221440 71139721729 [(1, .toTable 3)]

private noncomputable def p3_sub_998 : DagTree := DagTree.split p3_ent_996 71211792124 p3_ent_997

private noncomputable def p3_ent_999 : DagTree :=
  DagTree.entry 89415744 1244172288 71143850113 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_ent_1000 : DagTree :=
  DagTree.entry 89432512 1244221952 71143916545 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357867968, opp0 := 1244222976, next0 := 71412353025, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 357867968, opp0 := 1244222976, next0 := 71412353025, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 89433536, opp0 := 1512657408, next0 := 71412353025, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 89433536, opp0 := 1512657408, next0 := 71412353025, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_ent_1001 : DagTree :=
  DagTree.entry 89448512 1244205057 71143915650 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236932160, opp0 := 1512640513, next0 := 73559834754, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2236932160, opp0 := 1512640513, next0 := 73559834754, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_sub_1002 : DagTree := DagTree.split p3_ent_1000 71233349057 p3_ent_1001

private noncomputable def p3_sub_1003 : DagTree := DagTree.split p3_ent_999 71233265857 p3_sub_1002

private noncomputable def p3_sub_1004 : DagTree := DagTree.split p3_sub_998 71224959937 p3_sub_1003

private noncomputable def p3_sub_1005 : DagTree := DagTree.split p3_sub_995 71211710204 p3_sub_1004

noncomputable def p3_chunk_1006 : DagTree := p3_sub_1005

noncomputable def p3_node_1007 : DagTree := DagTree.split p3_chunk_988 71191260660 p3_chunk_1006

private noncomputable def p3_ent_1008 : DagTree :=
  DagTree.entry 101974082 1225261057 71137497220 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69944737793, next0 := 139856978052, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69944737793, next0 := 139856978052, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_1009 : DagTree :=
  DagTree.entry 101974090 1225261061 71137497232 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978186, opp0 := 69944737797, next0 := 139856978064, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 101978186, opp0 := 69944737797, next0 := 139856978064, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_sub_1010 : DagTree := DagTree.split p3_ent_1008 71239471302 p3_ent_1009

private noncomputable def p3_ent_1011 : DagTree :=
  DagTree.entry 104091780 1225269315 71139623176 []

private noncomputable def p3_ent_1012 : DagTree :=
  DagTree.entry 104091796 1225269323 71139623200 []

private noncomputable def p3_sub_1013 : DagTree := DagTree.split p3_ent_1011 71243714956 p3_ent_1012

private noncomputable def p3_sub_1014 : DagTree := DagTree.split p3_sub_1010 71239471322 p3_sub_1013

private noncomputable def p3_ent_1015 : DagTree :=
  DagTree.entry 104091800 1225269319 71139623200 []

private noncomputable def p3_ent_1016 : DagTree :=
  DagTree.entry 101987968 1231552832 71143802881 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p3_sub_1017 : DagTree := DagTree.split p3_ent_1015 71243715000 p3_ent_1016

private noncomputable def p3_ent_1018 : DagTree :=
  DagTree.entry 104075932 1229463875 71143801888 [(1, .toTable 4), (4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p3_ent_1019 : DagTree :=
  DagTree.entry 104079373 1229475842 71143817296 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079437, opp0 := 1229475858, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104079437, opp0 := 1229475858, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1229475906, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1229475906, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1497911298, next0 := 71412252768, footprint := 66, threats := ⟨206158430400, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1497911298, next0 := 71412252768, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 18, threats := ⟨50331840, 524288, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 109, threats := ⟨209380454403, 7731167, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p3_ent_1020 : DagTree :=
  DagTree.entry 104091788 1229463619 71143817488 []

private noncomputable def p3_sub_1021 : DagTree := DagTree.split p3_ent_1019 71247896669 p3_ent_1020

private noncomputable def p3_sub_1022 : DagTree := DagTree.split p3_ent_1018 71247877820 p3_sub_1021

private noncomputable def p3_sub_1023 : DagTree := DagTree.split p3_sub_1017 71245790849 p3_sub_1022

private noncomputable def p3_sub_1024 : DagTree := DagTree.split p3_sub_1014 71243714996 p3_sub_1023

noncomputable def p3_chunk_1025 : DagTree := p3_sub_1024

private noncomputable def p3_ent_1026 : DagTree :=
  DagTree.entry 108306435 1225347264 71143915780 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p3_ent_1027 : DagTree :=
  DagTree.entry 118751296 1210580993 71139594370 [(2, .toExpr 0 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p3_sub_1028 : DagTree := DagTree.split p3_ent_1026 71252222215 p3_ent_1027

private noncomputable def p3_ent_1029 : DagTree :=
  DagTree.entry 136053142 1193279561 71139594784 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1197473865, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1197473865, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1461715017, next0 := 140127506976, footprint := 12, threats := ⟨798720, 536649, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1461715017, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7718806, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p3_ent_1030 : DagTree :=
  DagTree.entry 136053518 1193279681 71139595280 [(0, .toTable 1)]

private noncomputable def p3_sub_1031 : DagTree := DagTree.split p3_ent_1029 71275647926 p3_ent_1030

private noncomputable def p3_sub_1032 : DagTree := DagTree.split p3_sub_1028 71258345666 p3_sub_1031

private noncomputable def p3_ent_1033 : DagTree :=
  DagTree.entry 136054166 1193280073 71139596320 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1197474377, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1197474377, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1461715529, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536649, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1461715529, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718806, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p3_ent_1034 : DagTree :=
  DagTree.entry 136054542 1193279697 71139596320 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1197474001, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1197474001, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1461715153, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536769, 4225, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1461715153, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718686, 794690, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p3_sub_1035 : DagTree := DagTree.split p3_ent_1033 71275650486 p3_ent_1034

private noncomputable def p3_ent_1036 : DagTree :=
  DagTree.entry 136054554 1193279685 71139596320 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1197473989, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1197473989, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1461715141, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536769, 4225, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1461715141, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718686, 794690, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p3_ent_1037 : DagTree :=
  DagTree.entry 136102102 1197486089 71143850272 []

private noncomputable def p3_ent_1038 : DagTree :=
  DagTree.entry 169087040 1160249344 71139598465 []

private noncomputable def p3_sub_1039 : DagTree := DagTree.split p3_ent_1037 71279952374 p3_ent_1038

private noncomputable def p3_sub_1040 : DagTree := DagTree.split p3_ent_1036 71275650874 p3_sub_1039

private noncomputable def p3_sub_1041 : DagTree := DagTree.split p3_sub_1035 71275650862 p3_sub_1040

private noncomputable def p3_sub_1042 : DagTree := DagTree.split p3_sub_1032 71275648798 p3_sub_1041

noncomputable def p3_chunk_1043 : DagTree := p3_sub_1042

noncomputable def p3_node_1044 : DagTree := DagTree.split p3_chunk_1025 71247909276 p3_chunk_1043

noncomputable def p3_node_1045 : DagTree := DagTree.split p3_node_1007 71233364162 p3_node_1044

noncomputable def p3_node_1046 : DagTree := DagTree.split p3_node_970 71189144514 p3_node_1045

private noncomputable def p3_ent_1047 : DagTree :=
  DagTree.entry 171188354 1158156353 71139606788 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_1048 : DagTree :=
  DagTree.entry 171188362 1158156357 71139606800 [(1, .toTable 0)]

private noncomputable def p3_sub_1049 : DagTree := DagTree.split p3_ent_1047 71310795142 p3_ent_1048

private noncomputable def p3_ent_1050 : DagTree :=
  DagTree.entry 171188358 1158156609 71139607048 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_ent_1051 : DagTree :=
  DagTree.entry 171188374 1158156617 71139607072 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_1052 : DagTree := DagTree.split p3_ent_1050 71310795406 p3_ent_1051

private noncomputable def p3_sub_1053 : DagTree := DagTree.split p3_sub_1049 71310795162 p3_sub_1052

private noncomputable def p3_ent_1054 : DagTree :=
  DagTree.entry 171188378 1158156613 71139607072 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_ent_1055 : DagTree :=
  DagTree.entry 171188612 1158156355 71139607048 []

private noncomputable def p3_sub_1056 : DagTree := DagTree.split p3_ent_1054 71310795450 p3_ent_1055

private noncomputable def p3_ent_1057 : DagTree :=
  DagTree.entry 171188870 1158172993 71139623944 [(2, .toTable 0)]

private noncomputable def p3_ent_1058 : DagTree :=
  DagTree.entry 171188886 1158173001 71139623968 [(2, .toTable 3)]

private noncomputable def p3_sub_1059 : DagTree := DagTree.split p3_ent_1057 71310812814 p3_ent_1058

private noncomputable def p3_sub_1060 : DagTree := DagTree.split p3_sub_1056 71310795660 p3_sub_1059

private noncomputable def p3_sub_1061 : DagTree := DagTree.split p3_sub_1053 71310795446 p3_sub_1060

noncomputable def p3_chunk_1062 : DagTree := p3_sub_1061

private noncomputable def p3_ent_1063 : DagTree :=
  DagTree.entry 171188890 1158172997 71139623968 [(2, .toTable 1)]

private noncomputable def p3_ent_1064 : DagTree :=
  DagTree.entry 171192324 1158168579 71139622984 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p3_sub_1065 : DagTree := DagTree.split p3_ent_1063 71310812858 p3_ent_1064

private noncomputable def p3_ent_1066 : DagTree :=
  DagTree.entry 171192340 1158168587 71139623008 [(1, .toTable 2)]

private noncomputable def p3_ent_1067 : DagTree :=
  DagTree.entry 171204742 1158157121 71139623944 [(4, .toTable 2)]

private noncomputable def p3_sub_1068 : DagTree := DagTree.split p3_ent_1066 71310815348 p3_ent_1067

private noncomputable def p3_sub_1069 : DagTree := DagTree.split p3_sub_1065 71310815308 p3_sub_1068

private noncomputable def p3_ent_1070 : DagTree :=
  DagTree.entry 171204758 1158157129 71139623968 [(4, .toTable 2)]

private noncomputable def p3_ent_1071 : DagTree :=
  DagTree.entry 171204762 1158157125 71139623968 [(4, .toTable 2)]

private noncomputable def p3_sub_1072 : DagTree := DagTree.split p3_ent_1070 71310828726 p3_ent_1071

private noncomputable def p3_ent_1073 : DagTree :=
  DagTree.entry 171205248 1158156609 71139623938 []

private noncomputable def p3_ent_1074 : DagTree :=
  DagTree.entry 171205252 1158156611 71139623944 []

private noncomputable def p3_ent_1075 : DagTree :=
  DagTree.entry 171188878 1158205761 71139656720 [(0, .toTable 2)]

private noncomputable def p3_sub_1076 : DagTree := DagTree.split p3_ent_1074 71310829196 p3_ent_1075

private noncomputable def p3_sub_1077 : DagTree := DagTree.split p3_ent_1073 71310829186 p3_sub_1076

private noncomputable def p3_sub_1078 : DagTree := DagTree.split p3_sub_1072 71310828730 p3_sub_1077

private noncomputable def p3_sub_1079 : DagTree := DagTree.split p3_sub_1069 71310828686 p3_sub_1078

noncomputable def p3_chunk_1080 : DagTree := p3_sub_1079

noncomputable def p3_node_1081 : DagTree := DagTree.split p3_chunk_1062 71310812854 p3_chunk_1080

private noncomputable def p3_ent_1082 : DagTree :=
  DagTree.entry 171189914 1158205765 71139657760 [(2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p3_ent_1083 : DagTree :=
  DagTree.entry 171204622 1158189137 71139655840 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_1084 : DagTree := DagTree.split p3_ent_1082 71310847674 p3_ent_1083

private noncomputable def p3_ent_1085 : DagTree :=
  DagTree.entry 171204736 1158189120 71139655937 []

private noncomputable def p3_ent_1086 : DagTree :=
  DagTree.entry 171205270 1158190409 71139657760 [(4, .toTable 3)]

private noncomputable def p3_sub_1087 : DagTree := DagTree.split p3_ent_1085 71310860673 p3_ent_1086

private noncomputable def p3_sub_1088 : DagTree := DagTree.split p3_sub_1084 71310860462 p3_sub_1087

private noncomputable def p3_ent_1089 : DagTree :=
  DagTree.entry 171221120 1158172736 71139655937 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1090 : DagTree :=
  DagTree.entry 171221122 1158172737 71139655940 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1091 : DagTree := DagTree.split p3_ent_1089 71310877057 p3_ent_1090

private noncomputable def p3_ent_1092 : DagTree :=
  DagTree.entry 171225108 1158168651 71139655840 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p3_ent_1093 : DagTree :=
  DagTree.entry 171225088 1158168768 71139655937 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1094 : DagTree :=
  DagTree.entry 171233280 1158160387 71139655748 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1095 : DagTree := DagTree.split p3_ent_1093 71310881025 p3_ent_1094

private noncomputable def p3_sub_1096 : DagTree := DagTree.split p3_ent_1092 71310880948 p3_sub_1095

private noncomputable def p3_sub_1097 : DagTree := DagTree.split p3_sub_1091 71310877062 p3_sub_1096

private noncomputable def p3_sub_1098 : DagTree := DagTree.split p3_sub_1088 71310863030 p3_sub_1097

noncomputable def p3_chunk_1099 : DagTree := p3_sub_1098

private noncomputable def p3_ent_1100 : DagTree :=
  DagTree.entry 171233288 1158160391 71139655760 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1101 : DagTree :=
  DagTree.entry 171233280 1158160576 71139655937 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p3_sub_1102 : DagTree := DagTree.split p3_ent_1100 71310889048 p3_ent_1101

private noncomputable def p3_ent_1103 : DagTree :=
  DagTree.entry 171204750 1158254673 71139721504 []

private noncomputable def p3_ent_1104 : DagTree :=
  DagTree.entry 171225236 1158234187 71139721504 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1105 : DagTree := DagTree.split p3_ent_1103 71310926254 p3_ent_1104

private noncomputable def p3_sub_1106 : DagTree := DagTree.split p3_sub_1102 71310889217 p3_sub_1105

private noncomputable def p3_ent_1107 : DagTree :=
  DagTree.entry 171254414 1158205777 71139722272 [(1, .toTable 4), (3, .toTable 4), (4, .toTable 1), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p3_ent_1108 : DagTree :=
  DagTree.entry 171188358 1162350657 71143801096 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p3_sub_1109 : DagTree := DagTree.split p3_ent_1107 71310976686 p3_ent_1108

private noncomputable def p3_ent_1110 : DagTree :=
  DagTree.entry 171188366 1162350913 71143801360 [(0, .toTable 1)]

private noncomputable def p3_ent_1111 : DagTree :=
  DagTree.entry 171188878 1162350929 71143801888 [(1, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_1112 : DagTree :=
  DagTree.entry 171188886 1162350921 71143801888 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_sub_1113 : DagTree := DagTree.split p3_ent_1111 71314990766 p3_ent_1112

private noncomputable def p3_sub_1114 : DagTree := DagTree.split p3_ent_1110 71314989726 p3_sub_1113

private noncomputable def p3_sub_1115 : DagTree := DagTree.split p3_sub_1109 71314989454 p3_sub_1114

private noncomputable def p3_sub_1116 : DagTree := DagTree.split p3_sub_1106 71310946740 p3_sub_1115

noncomputable def p3_chunk_1117 : DagTree := p3_sub_1116

noncomputable def p3_node_1118 : DagTree := DagTree.split p3_chunk_1099 71310889028 p3_chunk_1117

noncomputable def p3_node_1119 : DagTree := DagTree.split p3_node_1081 71310845598 p3_node_1118

private noncomputable def p3_ent_1120 : DagTree :=
  DagTree.entry 171188890 1162350917 71143801888 [(1, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p3_ent_1121 : DagTree :=
  DagTree.entry 171188227 1162366976 71143817284 [(1, .toTable 0)]

private noncomputable def p3_sub_1122 : DagTree := DagTree.split p3_ent_1120 71314990778 p3_ent_1121

private noncomputable def p3_ent_1123 : DagTree :=
  DagTree.entry 171188237 1162366978 71143817296 [(1, .toTable 2)]

private noncomputable def p3_ent_1124 : DagTree :=
  DagTree.entry 171188231 1162367040 71143817352 [(0, .toTable 2)]

private noncomputable def p3_sub_1125 : DagTree := DagTree.split p3_ent_1123 71315005533 p3_ent_1124

private noncomputable def p3_sub_1126 : DagTree := DagTree.split p3_sub_1122 71315005511 p3_sub_1125

private noncomputable def p3_ent_1127 : DagTree :=
  DagTree.entry 171188366 1162367041 71143817488 []

private noncomputable def p3_ent_1128 : DagTree :=
  DagTree.entry 171189121 1162368064 71143819266 [(2, .toTable 0)]

private noncomputable def p3_sub_1129 : DagTree := DagTree.split p3_ent_1127 71315005854 p3_ent_1128

private noncomputable def p3_ent_1130 : DagTree :=
  DagTree.entry 171204736 1162350656 71143817473 []

private noncomputable def p3_ent_1131 : DagTree :=
  DagTree.entry 171204742 1162350665 71143817488 []

private noncomputable def p3_ent_1132 : DagTree :=
  DagTree.entry 171205262 1162351953 71143819296 []

private noncomputable def p3_sub_1133 : DagTree := DagTree.split p3_ent_1131 71315022230 p3_ent_1132

private noncomputable def p3_sub_1134 : DagTree := DagTree.split p3_ent_1130 71315022209 p3_sub_1133

private noncomputable def p3_sub_1135 : DagTree := DagTree.split p3_sub_1129 71315008387 p3_sub_1134

private noncomputable def p3_sub_1136 : DagTree := DagTree.split p3_sub_1126 71315005583 p3_sub_1135

noncomputable def p3_chunk_1137 : DagTree := p3_sub_1136

private noncomputable def p3_ent_1138 : DagTree :=
  DagTree.entry 171205270 1162351945 71143819296 []

private noncomputable def p3_ent_1139 : DagTree :=
  DagTree.entry 171205274 1162351941 71143819296 []

private noncomputable def p3_sub_1140 : DagTree := DagTree.split p3_ent_1138 71315024566 p3_ent_1139

private noncomputable def p3_ent_1141 : DagTree :=
  DagTree.entry 171189123 1162400832 71143852036 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p3_ent_1142 : DagTree :=
  DagTree.entry 171204750 1162383441 71143850272 []

private noncomputable def p3_sub_1143 : DagTree := DagTree.split p3_ent_1141 71315041159 p3_ent_1142

private noncomputable def p3_sub_1144 : DagTree := DagTree.split p3_sub_1140 71315024570 p3_sub_1143

private noncomputable def p3_ent_1145 : DagTree :=
  DagTree.entry 171216902 1162371073 71143850056 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1146 : DagTree :=
  DagTree.entry 171217025 1162371136 71143850242 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1147 : DagTree := DagTree.split p3_ent_1145 71315066958 p3_ent_1146

private noncomputable def p3_ent_1148 : DagTree :=
  DagTree.entry 171217030 1162371137 71143850248 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1149 : DagTree :=
  DagTree.entry 171217046 1162371145 71143850272 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1150 : DagTree :=
  DagTree.entry 171220997 1162366978 71143850056 [(1, .toTable 0)]

private noncomputable def p3_sub_1151 : DagTree := DagTree.split p3_ent_1149 71315067318 p3_ent_1150

private noncomputable def p3_sub_1152 : DagTree := DagTree.split p3_ent_1148 71315067278 p3_sub_1151

private noncomputable def p3_sub_1153 : DagTree := DagTree.split p3_sub_1147 71315067267 p3_sub_1152

private noncomputable def p3_sub_1154 : DagTree := DagTree.split p3_sub_1144 71315055022 p3_sub_1153

noncomputable def p3_chunk_1155 : DagTree := p3_sub_1154

noncomputable def p3_node_1156 : DagTree := DagTree.split p3_chunk_1137 71315024558 p3_chunk_1155

private noncomputable def p3_ent_1157 : DagTree :=
  DagTree.entry 171221013 1162366986 71143850080 [(1, .toTable 1)]

private noncomputable def p3_ent_1158 : DagTree :=
  DagTree.entry 171220999 1162367048 71143850128 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p3_sub_1159 : DagTree := DagTree.split p3_ent_1157 71315071093 p3_ent_1158

private noncomputable def p3_ent_1160 : DagTree :=
  DagTree.entry 171221005 1162367042 71143850128 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p3_ent_1161 : DagTree :=
  DagTree.entry 171221121 1162367040 71143850242 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1162 : DagTree := DagTree.split p3_ent_1160 71315071133 p3_ent_1161

private noncomputable def p3_sub_1163 : DagTree := DagTree.split p3_sub_1159 71315071127 p3_sub_1162

private noncomputable def p3_ent_1164 : DagTree :=
  DagTree.entry 171221127 1162367064 71143850272 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1165 : DagTree :=
  DagTree.entry 171221133 1162367058 71143850272 []

private noncomputable def p3_sub_1166 : DagTree := DagTree.split p3_ent_1164 71315071399 p3_ent_1165

private noncomputable def p3_ent_1167 : DagTree :=
  DagTree.entry 171221141 1162367050 71143850272 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1168 : DagTree :=
  DagTree.entry 171225092 1162362883 71143850056 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p3_ent_1169 : DagTree :=
  DagTree.entry 171225108 1162362891 71143850080 [(1, .toTable 1)]

private noncomputable def p3_sub_1170 : DagTree := DagTree.split p3_ent_1168 71315075148 p3_ent_1169

private noncomputable def p3_sub_1171 : DagTree := DagTree.split p3_ent_1167 71315071413 p3_sub_1170

private noncomputable def p3_sub_1172 : DagTree := DagTree.split p3_sub_1166 71315071405 p3_sub_1171

private noncomputable def p3_sub_1173 : DagTree := DagTree.split p3_sub_1163 71315071363 p3_sub_1172

noncomputable def p3_chunk_1174 : DagTree := p3_sub_1173

private noncomputable def p3_ent_1175 : DagTree :=
  DagTree.entry 171225088 1162362944 71143850113 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (4, .toMirror 5), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p3_ent_1176 : DagTree :=
  DagTree.entry 171225216 1162362945 71143850242 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1177 : DagTree := DagTree.split p3_ent_1175 71315075201 p3_ent_1176

private noncomputable def p3_ent_1178 : DagTree :=
  DagTree.entry 171225236 1162362955 71143850272 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1179 : DagTree :=
  DagTree.entry 171233536 1162354880 71143850497 []

private noncomputable def p3_sub_1180 : DagTree := DagTree.split p3_ent_1178 71315075508 p3_ent_1179

private noncomputable def p3_sub_1181 : DagTree := DagTree.split p3_sub_1177 71315075458 p3_sub_1180

private noncomputable def p3_ent_1182 : DagTree :=
  DagTree.entry 171221021 1162432578 71143915680 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p3_ent_1183 : DagTree :=
  DagTree.entry 171221127 1162432584 71143915792 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_sub_1184 : DagTree := DagTree.split p3_ent_1182 71315136701 p3_ent_1183

private noncomputable def p3_ent_1185 : DagTree :=
  DagTree.entry 171225216 1162428480 71143915777 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p3_ent_1186 : DagTree :=
  DagTree.entry 171270806 1162384713 71143917600 [(4, .toTable 5)]

private noncomputable def p3_ent_1187 : DagTree :=
  DagTree.entry 175383190 1158205769 71143851040 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p3_sub_1188 : DagTree := DagTree.split p3_ent_1186 71315188406 p3_ent_1187

private noncomputable def p3_sub_1189 : DagTree := DagTree.split p3_ent_1185 71315140993 p3_sub_1188

private noncomputable def p3_sub_1190 : DagTree := DagTree.split p3_sub_1184 71315136919 p3_sub_1189

private noncomputable def p3_sub_1191 : DagTree := DagTree.split p3_sub_1181 71315084033 p3_sub_1190

noncomputable def p3_chunk_1192 : DagTree := p3_sub_1191

noncomputable def p3_node_1193 : DagTree := DagTree.split p3_chunk_1174 71315075188 p3_chunk_1192

noncomputable def p3_node_1194 : DagTree := DagTree.split p3_node_1156 71315071053 p3_node_1193

noncomputable def p3_node_1195 : DagTree := DagTree.split p3_node_1119 71314990774 p3_node_1194

noncomputable def p3_node_1196 : DagTree := DagTree.split p3_node_1046 71308685505 p3_node_1195

noncomputable def p3_node_1197 : DagTree := DagTree.split p3_node_897 71180804187 p3_node_1196

noncomputable def p3_node_1198 : DagTree := DagTree.split p3_node_598 71046654646 p3_node_1197

noncomputable def part_3 : DagTree := p3_node_1198

end LeanC4PL.Exports.B7x5Draw1
