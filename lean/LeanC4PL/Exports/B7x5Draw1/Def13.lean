import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p13_ent_0 : DagTree :=
  DagTree.entry 798804 69794267147 139605328032 [(4, .toTable 4)]

private noncomputable def p13_ent_1 : DagTree :=
  DagTree.entry 798748 69794283523 139605344352 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_2 : DagTree := DagTree.split p13_ent_0 139606126836 p13_ent_1

private noncomputable def p13_ent_3 : DagTree :=
  DagTree.entry 798876 69794283587 139605344544 [(1, .toTable 2)]

private noncomputable def p13_ent_4 : DagTree :=
  DagTree.entry 798812 69794316291 139605377184 [(4, .toTable 4)]

private noncomputable def p13_sub_5 : DagTree := DagTree.split p13_ent_3 139606143420 p13_ent_4

private noncomputable def p13_sub_6 : DagTree := DagTree.split p13_sub_2 139606143100 p13_sub_5

private noncomputable def p13_ent_7 : DagTree :=
  DagTree.entry 815244 69794299971 139605377296 [(1, .toTable 1)]

private noncomputable def p13_ent_8 : DagTree :=
  DagTree.entry 815756 69794300227 139605378064 []

private noncomputable def p13_sub_9 : DagTree := DagTree.split p13_ent_7 139606192540 p13_ent_8

private noncomputable def p13_ent_10 : DagTree :=
  DagTree.entry 831644 69794283843 139605377568 [(1, .toTable 3), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2928796, opp0 := 69794349379, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2883840, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2928796, opp0 := 69794349379, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 897180, opp0 := 71941767491, next0 := 141752926752, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 897180, opp0 := 71941767491, next0 := 141752926752, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 897180, opp0 := 207233237315, next0 := 277044396576, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 897180, opp0 := 207233237315, next0 := 277044396576, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_11 : DagTree :=
  DagTree.entry 1314880 69793742848 139605319809 []

private noncomputable def p13_sub_12 : DagTree := DagTree.split p13_ent_10 139606209212 p13_ent_11

private noncomputable def p13_sub_13 : DagTree := DagTree.split p13_sub_9 139606193820 p13_sub_12

private noncomputable def p13_sub_14 : DagTree := DagTree.split p13_sub_6 139606175996 p13_sub_13

noncomputable def p13_chunk_15 : DagTree := p13_sub_14

private noncomputable def p13_ent_16 : DagTree :=
  DagTree.entry 1339392 69793742912 139605344385 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p13_ent_17 : DagTree :=
  DagTree.entry 1368064 69793746944 139605377089 [(2, .toMirror 6)]

private noncomputable def p13_sub_18 : DagTree := DagTree.split p13_ent_16 139606683777 p13_ent_17

private noncomputable def p13_ent_19 : DagTree :=
  DagTree.entry 1839104 69793218624 139605319809 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 54)))]

private noncomputable def p13_ent_20 : DagTree :=
  DagTree.entry 798748 69796364291 139607425120 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_21 : DagTree := DagTree.split p13_ent_19 139607158913 p13_ent_20

private noncomputable def p13_sub_22 : DagTree := DagTree.split p13_sub_18 139606745153 p13_sub_21

private noncomputable def p13_ent_23 : DagTree :=
  DagTree.entry 798876 69796364355 139607425312 [(1, .toTable 2)]

private noncomputable def p13_ent_24 : DagTree :=
  DagTree.entry 811086 69796368513 139607441680 []

private noncomputable def p13_sub_25 : DagTree := DagTree.split p13_ent_23 139608224188 p13_ent_24

private noncomputable def p13_ent_26 : DagTree :=
  DagTree.entry 815260 69796364611 139607441952 []

private noncomputable def p13_ent_27 : DagTree :=
  DagTree.entry 831516 69796380675 139607474272 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (4, .toTable 4), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p13_ent_28 : DagTree :=
  DagTree.entry 831644 69796380739 139607474464 [(1, .toTable 6)]

private noncomputable def p13_sub_29 : DagTree := DagTree.split p13_ent_27 139608305788 p13_ent_28

private noncomputable def p13_sub_30 : DagTree := DagTree.split p13_ent_26 139608257212 p13_sub_29

private noncomputable def p13_sub_31 : DagTree := DagTree.split p13_sub_25 139608252766 p13_sub_30

private noncomputable def p13_sub_32 : DagTree := DagTree.split p13_sub_22 139608223868 p13_sub_31

noncomputable def p13_chunk_33 : DagTree := p13_sub_32

noncomputable def p13_node_34 : DagTree := DagTree.split p13_chunk_15 139606634689 p13_chunk_33

private noncomputable def p13_ent_35 : DagTree :=
  DagTree.entry 1835022 69795315777 139607412880 [(0, .toTable 1)]

private noncomputable def p13_ent_36 : DagTree :=
  DagTree.entry 1835015 69795315904 139607413000 [(0, .toTable 1)]

private noncomputable def p13_sub_37 : DagTree := DagTree.split p13_ent_35 139609247902 p13_ent_36

private noncomputable def p13_ent_38 : DagTree :=
  DagTree.entry 1835150 69795315793 139607413024 [(1, .toTable 2), (3, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1835406, opp0 := 69812093009, next0 := 139624190496, footprint := 12, threats := ⟨798720, 832065, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1835406, opp0 := 69812093009, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7423390, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_39 : DagTree :=
  DagTree.entry 1835158 69795315785 139607413024 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1835414, opp0 := 69812093001, next0 := 139624190496, footprint := 12, threats := ⟨798720, 832073, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1835414, opp0 := 69812093001, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7423382, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_40 : DagTree := DagTree.split p13_ent_38 139609248174 p13_ent_39

private noncomputable def p13_sub_41 : DagTree := DagTree.split p13_sub_37 139609248015 p13_sub_40

private noncomputable def p13_ent_42 : DagTree :=
  DagTree.entry 1835162 69795315781 139607413024 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_43 : DagTree :=
  DagTree.entry 1835271 69795315912 139607413264 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795315928, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565896, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795315928, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795320008, next0 := 139624194576, footprint := 9, threats := ⟨786435, 532611, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795320008, next0 := 139624194576, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69799510216, next0 := 139628384784, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69799510216, next0 := 139628384784, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1835287, opp0 := 69812093128, next0 := 139624190496, footprint := 12, threats := ⟨798720, 832200, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1835287, opp0 := 69812093128, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7423255, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p13_sub_44 : DagTree := DagTree.split p13_ent_42 139609248186 p13_ent_43

private noncomputable def p13_ent_45 : DagTree :=
  DagTree.entry 1835275 69795315908 139607413264 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (1, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p13_ent_46 : DagTree :=
  DagTree.entry 1835271 69795316416 139607413768 [(0, .toTable 0)]

private noncomputable def p13_ent_47 : DagTree :=
  DagTree.entry 1835287 69795316424 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565896, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795320520, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795320520, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836311, opp0 := 69812093640, next0 := 139624192032, footprint := 12, threats := ⟨798720, 832200, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836311, opp0 := 69812093640, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423255, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_48 : DagTree := DagTree.split p13_ent_46 139609249039 p13_ent_47

private noncomputable def p13_sub_49 : DagTree := DagTree.split p13_ent_45 139609248539 p13_sub_48

private noncomputable def p13_sub_50 : DagTree := DagTree.split p13_sub_44 139609248535 p13_sub_49

private noncomputable def p13_sub_51 : DagTree := DagTree.split p13_sub_41 139609248182 p13_sub_50

noncomputable def p13_chunk_52 : DagTree := p13_sub_51

private noncomputable def p13_ent_53 : DagTree :=
  DagTree.entry 1835291 69795316420 139607413792 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_54 : DagTree :=
  DagTree.entry 1835293 69795316418 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565890, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836317, opp0 := 69812093634, next0 := 139624192032, footprint := 12, threats := ⟨798720, 832194, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836317, opp0 := 69812093634, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423261, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_55 : DagTree := DagTree.split p13_ent_53 139609249083 p13_ent_54

private noncomputable def p13_ent_56 : DagTree :=
  DagTree.entry 1835527 69795316160 139607413768 [(0, .toTable 0)]

private noncomputable def p13_ent_57 : DagTree :=
  DagTree.entry 1835543 69795316168 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795317192, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565376, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795317192, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795320264, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795320264, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69799510472, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69799510472, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836567, opp0 := 69812093384, next0 := 139624192032, footprint := 12, threats := ⟨798720, 831680, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836567, opp0 := 69812093384, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423775, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_58 : DagTree := DagTree.split p13_ent_56 139609249295 p13_ent_57

private noncomputable def p13_sub_59 : DagTree := DagTree.split p13_sub_55 139609249085 p13_sub_58

private noncomputable def p13_ent_60 : DagTree :=
  DagTree.entry 1835782 69795315905 139607413768 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795316929, next0 := 139624192008, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795316929, next0 := 139624192008, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795320001, next0 := 139624195080, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795320001, next0 := 139624195080, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836806, opp0 := 69812093121, next0 := 139624192008, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836806, opp0 := 69812093121, next0 := 139624192008, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_61 : DagTree :=
  DagTree.entry 1835795 69795315916 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795316940, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565376, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795316940, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69799510220, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69799510220, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836819, opp0 := 69812093132, next0 := 139624192032, footprint := 12, threats := ⟨798720, 831680, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836819, opp0 := 69812093132, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423775, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_62 : DagTree := DagTree.split p13_ent_60 139609249550 p13_ent_61

private noncomputable def p13_ent_63 : DagTree :=
  DagTree.entry 1835798 69795315913 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795316937, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795316937, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795320009, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795320009, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836822, opp0 := 69812093129, next0 := 139624192032, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836822, opp0 := 69812093129, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p13_ent_64 : DagTree :=
  DagTree.entry 1835802 69795315909 139607413792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69795316933, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69795316933, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1836826, opp0 := 69812093125, next0 := 139624192032, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1836826, opp0 := 69812093125, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_65 : DagTree :=
  DagTree.entry 1835293 69795320002 139607417376 []

private noncomputable def p13_sub_66 : DagTree := DagTree.split p13_ent_64 139609249594 p13_ent_65

private noncomputable def p13_sub_67 : DagTree := DagTree.split p13_ent_63 139609249590 p13_sub_66

private noncomputable def p13_sub_68 : DagTree := DagTree.split p13_sub_62 139609249587 p13_sub_67

private noncomputable def p13_sub_69 : DagTree := DagTree.split p13_sub_59 139609249335 p13_sub_68

noncomputable def p13_chunk_70 : DagTree := p13_sub_69

noncomputable def p13_node_71 : DagTree := DagTree.split p13_chunk_52 139609249079 p13_chunk_70

noncomputable def p13_node_72 : DagTree := DagTree.split p13_node_34 139608306108 p13_node_71

private noncomputable def p13_ent_73 : DagTree :=
  DagTree.entry 1835405 69795319890 139607417376 []

private noncomputable def p13_ent_74 : DagTree :=
  DagTree.entry 1835413 69795319882 139607417376 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612629, opp0 := 69795320394, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532610, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612629, opp0 := 69795320394, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1835925, opp0 := 69812097098, next0 := 139624195104, footprint := 10, threats := ⟨786624, 798914, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 1835925, opp0 := 69812097098, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7456541, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_75 : DagTree := DagTree.split p13_ent_73 139609252781 p13_ent_74

private noncomputable def p13_ent_76 : DagTree :=
  DagTree.entry 1839246 69795316049 139607417376 [(2, .toTable 2)]

private noncomputable def p13_ent_77 : DagTree :=
  DagTree.entry 1839254 69795316041 139607417376 [(2, .toTable 2)]

private noncomputable def p13_sub_78 : DagTree := DagTree.split p13_ent_76 139609256622 p13_ent_77

private noncomputable def p13_sub_79 : DagTree := DagTree.split p13_sub_75 139609252789 p13_sub_78

private noncomputable def p13_ent_80 : DagTree :=
  DagTree.entry 1839258 69795316037 139607417376 [(2, .toTable 2)]

private noncomputable def p13_ent_81 : DagTree :=
  DagTree.entry 1852291 69795328076 139607442448 []

private noncomputable def p13_sub_82 : DagTree := DagTree.split p13_ent_80 139609256634 p13_ent_81

private noncomputable def p13_ent_83 : DagTree :=
  DagTree.entry 1855630 69795324241 139607441952 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1856142, opp0 := 69812101457, next0 := 139624219680, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 1856142, opp0 := 69812101457, next0 := 139624219680, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296822926, opp0 := 71942807889, next0 := 146049892896, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296822926, opp0 := 71942807889, next0 := 146049892896, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_84 : DagTree :=
  DagTree.entry 1855638 69795324233 139607441952 [(1, .toTable 2)]

private noncomputable def p13_ent_85 : DagTree :=
  DagTree.entry 1855642 69795324229 139607441952 [(1, .toTable 1)]

private noncomputable def p13_sub_86 : DagTree := DagTree.split p13_ent_84 139609297590 p13_ent_85

private noncomputable def p13_sub_87 : DagTree := DagTree.split p13_ent_83 139609297582 p13_sub_86

private noncomputable def p13_sub_88 : DagTree := DagTree.split p13_sub_82 139609294739 p13_sub_87

private noncomputable def p13_sub_89 : DagTree := DagTree.split p13_sub_79 139609256630 p13_sub_88

noncomputable def p13_chunk_90 : DagTree := p13_sub_89

private noncomputable def p13_ent_91 : DagTree :=
  DagTree.entry 1856654 69795324753 139607443488 [(2, .toTable 6), (3, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889422, opp0 := 69812101969, next0 := 139624253472, footprint := 12, threats := ⟨798720, 799297, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1889422, opp0 := 69812101969, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7456158, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296823950, opp0 := 71942808401, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296823950, opp0 := 71942808401, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p13_ent_92 : DagTree :=
  DagTree.entry 1856666 69795324741 139607443488 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889434, opp0 := 69812101957, next0 := 139624253472, footprint := 12, threats := ⟨798720, 799301, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1889434, opp0 := 69812101957, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7456154, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 71942808389, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 71942808389, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p13_sub_93 : DagTree := DagTree.split p13_ent_91 139609300142 p13_ent_92

private noncomputable def p13_ent_94 : DagTree :=
  DagTree.entry 1860355 69795320012 139607442448 []

private noncomputable def p13_ent_95 : DagTree :=
  DagTree.entry 1851399 69795360768 139607474248 [(0, .toTable 0)]

private noncomputable def p13_sub_96 : DagTree := DagTree.split p13_ent_94 139609302803 p13_ent_95

private noncomputable def p13_sub_97 : DagTree := DagTree.split p13_sub_93 139609300154 p13_sub_96

private noncomputable def p13_ent_98 : DagTree :=
  DagTree.entry 1851415 69795360776 139607474272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795360840, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795360840, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533128, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722327, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69799555080, next0 := 139628445792, footprint := 6, threats := ⟨12480, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69799555080, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 69812137992, next0 := 139624251552, footprint := 12, threats := ⟨798720, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 69812137992, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_99 : DagTree :=
  DagTree.entry 1851419 69795360772 139607474272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 69795360836, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 69795360836, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851483, opp0 := 69812137988, next0 := 139624251552, footprint := 12, threats := ⟨798720, 798848, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1851483, opp0 := 69812137988, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7456607, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_100 : DagTree := DagTree.split p13_ent_98 139609325687 p13_ent_99

private noncomputable def p13_ent_101 : DagTree :=
  DagTree.entry 1851421 69795360770 139607474272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795360834, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795360834, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533122, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722333, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69799555074, next0 := 139628445792, footprint := 6, threats := ⟨12480, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69799555074, next0 := 139628445792, footprint := 121, threats := ⟨209430773763, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 69812137986, next0 := 139624251552, footprint := 12, threats := ⟨798720, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 69812137986, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p13_ent_102 : DagTree :=
  DagTree.entry 1856142 69795357009 139607475232 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857166, opp0 := 69812134225, next0 := 139624253472, footprint := 12, threats := ⟨798720, 798785, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1857166, opp0 := 69812134225, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7456670, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_103 : DagTree :=
  DagTree.entry 1884307 69795328076 139607474464 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69795393612, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2895936, 4160, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69795393612, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5359519, 794755, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69799522380, next0 := 139611669024, footprint := 20, threats := ⟨50343936, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69799522380, next0 := 139611669024, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69812105292, next0 := 139624251936, footprint := 12, threats := ⟨798720, 798792, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 69812105292, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7456663, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_104 : DagTree := DagTree.split p13_ent_102 139609331374 p13_ent_103

private noncomputable def p13_sub_105 : DagTree := DagTree.split p13_ent_101 139609325693 p13_sub_104

private noncomputable def p13_sub_106 : DagTree := DagTree.split p13_sub_100 139609325691 p13_sub_105

private noncomputable def p13_sub_107 : DagTree := DagTree.split p13_sub_97 139609325647 p13_sub_106

noncomputable def p13_chunk_108 : DagTree := p13_sub_107

noncomputable def p13_node_109 : DagTree := DagTree.split p13_chunk_90 139609297594 p13_chunk_108

private noncomputable def p13_ent_110 : DagTree :=
  DagTree.entry 1888406 69795324745 139607475232 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69795325769, next0 := 139624253472, footprint := 12, threats := ⟨798720, 533001, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69795325769, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722454, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69795390281, next0 := 139624317984, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69795390281, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69799519049, next0 := 139628446752, footprint := 6, threats := ⟨12480, 520, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18665622, opp0 := 69799519049, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1889430, opp0 := 69812101961, next0 := 139624253472, footprint := 12, threats := ⟨798720, 799305, 64, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1889430, opp0 := 69812101961, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7456150, 798851, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_111 : DagTree :=
  DagTree.entry 2908160 69794271232 139607441473 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toMirror 5), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2908161, opp0 := 69798465536, next0 := 139611635778, footprint := 18, threats := ⟨50331840, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 2908161, opp0 := 69798465536, next0 := 139611635778, footprint := 109, threats := ⟨209380454403, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p13_sub_112 : DagTree := DagTree.split p13_ent_110 139609363638 p13_ent_111

private noncomputable def p13_ent_113 : DagTree :=
  DagTree.entry 2928796 69794284355 139607475232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2994332, opp0 := 69794285379, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2883840, 0, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2994332, opp0 := 69794285379, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2929820, opp0 := 69794349891, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2883840, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2929820, opp0 := 69794349891, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5371615, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2929820, opp0 := 69798478659, next0 := 139611670560, footprint := 20, threats := ⟨50343936, 256, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2929820, opp0 := 69798478659, next0 := 139611670560, footprint := 107, threats := ⟨209380442307, 8255199, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p13_ent_114 : DagTree :=
  DagTree.entry 798812 69800558595 139611619488 [(4, .toTable 1)]

private noncomputable def p13_sub_115 : DagTree := DagTree.split p13_ent_113 139610404028 p13_ent_114

private noncomputable def p13_sub_116 : DagTree := DagTree.split p13_sub_112 139610349633 p13_sub_115

private noncomputable def p13_ent_117 : DagTree :=
  DagTree.entry 833180 69800575299 139611670560 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137439786652, opp0 := 69800640835, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 137439786652, opp0 := 69800640835, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 898716, opp0 := 207239528771, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 898716, opp0 := 207239528771, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_118 : DagTree :=
  DagTree.entry 897052 69800574979 139611734112 [(1, .toTable 1), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_119 : DagTree := DagTree.split p13_ent_117 139612503740 p13_ent_118

private noncomputable def p13_ent_120 : DagTree :=
  DagTree.entry 897180 69800575043 139611734304 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137439850652, opp0 := 69800575299, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 137439850652, opp0 := 69800575299, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_121 : DagTree :=
  DagTree.entry 1839246 69799510097 139611611424 [(2, .toTable 2)]

private noncomputable def p13_ent_122 : DagTree :=
  DagTree.entry 1839371 69799510212 139611611664 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855755, opp0 := 69799518404, next0 := 139611636240, footprint := 17, threats := ⟨50331651, 2130440, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1855755, opp0 := 69799518404, next0 := 139611636240, footprint := 110, threats := ⟨209380454592, 6125015, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_123 : DagTree := DagTree.split p13_ent_121 139613450670 p13_ent_122

private noncomputable def p13_sub_124 : DagTree := DagTree.split p13_ent_120 139612631484 p13_sub_123

private noncomputable def p13_sub_125 : DagTree := DagTree.split p13_sub_119 139612631164 p13_sub_124

private noncomputable def p13_sub_126 : DagTree := DagTree.split p13_sub_116 139612418300 p13_sub_125

noncomputable def p13_chunk_127 : DagTree := p13_sub_126

private noncomputable def p13_ent_128 : DagTree :=
  DagTree.entry 1839891 69799510220 139611612192 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_129 : DagTree :=
  DagTree.entry 1855630 69799518289 139611636000 [(1, .toTable 4)]

private noncomputable def p13_sub_130 : DagTree := DagTree.split p13_ent_128 139613452083 p13_ent_129

private noncomputable def p13_ent_131 : DagTree :=
  DagTree.entry 1889422 69799519057 139611670560 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296856718, opp0 := 71947002705, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296856718, opp0 := 71947002705, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954958, opp0 := 207238472529, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1954958, opp0 := 207238472529, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_132 : DagTree :=
  DagTree.entry 1889434 69799519045 139611670560 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296856730, opp0 := 71947002693, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296856730, opp0 := 71947002693, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954970, opp0 := 207238472517, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1954970, opp0 := 207238472517, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_133 : DagTree := DagTree.split p13_ent_131 139613559982 p13_ent_132

private noncomputable def p13_sub_134 : DagTree := DagTree.split p13_sub_130 139613491630 p13_sub_133

private noncomputable def p13_ent_135 : DagTree :=
  DagTree.entry 5009436 69796397123 139611668640 [(2, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p13_ent_136 : DagTree :=
  DagTree.entry 5025820 69796446211 139611734112 [(1, .toTable 1), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_137 : DagTree := DagTree.split p13_ent_135 139616678076 p13_ent_136

private noncomputable def p13_ent_138 : DagTree :=
  DagTree.entry 5025948 69796446275 139611734304 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152509596, opp0 := 69796446531, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152509596, opp0 := 69796446531, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_139 : DagTree :=
  DagTree.entry 5091340 69796380691 139611734112 [(1, .toTable 1), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_ent_140 : DagTree :=
  DagTree.entry 5091468 69796380755 139611734304 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152575116, opp0 := 69796381011, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152575116, opp0 := 69796381011, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_141 : DagTree := DagTree.split p13_ent_139 139616825452 p13_ent_140

private noncomputable def p13_sub_142 : DagTree := DagTree.split p13_ent_138 139616760252 p13_sub_141

private noncomputable def p13_sub_143 : DagTree := DagTree.split p13_sub_137 139616759932 p13_sub_142

private noncomputable def p13_sub_144 : DagTree := DagTree.split p13_sub_134 139613559994 p13_sub_143

noncomputable def p13_chunk_145 : DagTree := p13_sub_144

noncomputable def p13_node_146 : DagTree := DagTree.split p13_chunk_127 139613451035 p13_chunk_145

noncomputable def p13_node_147 : DagTree := DagTree.split p13_node_109 139609358771 p13_node_146

noncomputable def p13_node_148 : DagTree := DagTree.split p13_node_72 139609252669 p13_node_147

private noncomputable def p13_ent_149 : DagTree :=
  DagTree.entry 5092492 69796381507 139611736080 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152576140, opp0 := 69796381523, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152576140, opp0 := 69796381523, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_150 : DagTree :=
  DagTree.entry 6029594 69795315909 139611607584 [(1, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030106, opp0 := 69812093125, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6030106, opp0 := 69812093125, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_151 : DagTree := DagTree.split p13_ent_149 139616828572 p13_ent_150

private noncomputable def p13_ent_152 : DagTree :=
  DagTree.entry 6030618 69795316421 139611609120 [(4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_153 : DagTree :=
  DagTree.entry 6029965 69795320146 139611612192 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p13_sub_154 : DagTree := DagTree.split p13_ent_152 139617639738 p13_ent_153

private noncomputable def p13_sub_155 : DagTree := DagTree.split p13_sub_151 139617637178 p13_sub_154

private noncomputable def p13_ent_156 : DagTree :=
  DagTree.entry 6038669 69795320658 139611621408 [(2, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p13_ent_157 : DagTree :=
  DagTree.entry 6046347 69795328340 139611636768 [(4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_158 : DagTree := DagTree.split p13_ent_156 139617660077 p13_ent_157

private noncomputable def p13_ent_159 : DagTree :=
  DagTree.entry 6046349 69795328338 139611636768 [(4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_160 : DagTree :=
  DagTree.entry 6046410 69795328277 139611636768 [(4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_161 : DagTree := DagTree.split p13_ent_159 139617683117 p13_ent_160

private noncomputable def p13_sub_162 : DagTree := DagTree.split p13_sub_158 139617683115 p13_sub_161

private noncomputable def p13_sub_163 : DagTree := DagTree.split p13_sub_155 139617642157 p13_sub_162

noncomputable def p13_chunk_164 : DagTree := p13_sub_163

private noncomputable def p13_ent_165 : DagTree :=
  DagTree.entry 6050970 69795357509 139611670560 [(2, .toTable 6)]

private noncomputable def p13_ent_166 : DagTree :=
  DagTree.entry 6071437 69795337042 139611670560 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136973, opp0 := 71942820690, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6136973, opp0 := 71942820690, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136973, opp0 := 207234290514, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6136973, opp0 := 207234290514, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_167 : DagTree := DagTree.split p13_ent_165 139617721530 p13_ent_166

private noncomputable def p13_ent_168 : DagTree :=
  DagTree.entry 798876 69811044419 139622105376 []

private noncomputable def p13_ent_169 : DagTree :=
  DagTree.entry 798924 69811044371 139622105376 []

private noncomputable def p13_sub_170 : DagTree := DagTree.split p13_ent_168 139622904252 p13_ent_169

private noncomputable def p13_sub_171 : DagTree := DagTree.split p13_sub_167 139617741997 p13_sub_170

private noncomputable def p13_ent_172 : DagTree :=
  DagTree.entry 815106 69811044353 139622121540 [(2, .toTable 4)]

private noncomputable def p13_ent_173 : DagTree :=
  DagTree.entry 815116 69811044355 139622121552 [(2, .toTable 4)]

private noncomputable def p13_sub_174 : DagTree := DagTree.split p13_ent_172 139622936646 p13_ent_173

private noncomputable def p13_ent_175 : DagTree :=
  DagTree.entry 831516 69811060739 139622154336 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2928668, opp0 := 69811060803, next0 := 139624251552, footprint := 12, threats := ⟨798720, 2928835, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 2928668, opp0 := 69811060803, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 5326620, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2928668, opp0 := 69811126275, next0 := 139624317024, footprint := 10, threats := ⟨786624, 2883584, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 2928668, opp0 := 69811126275, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 5371871, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 3 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p13_ent_176 : DagTree :=
  DagTree.entry 815132 69813141507 139624218720 [(2, .toTable 4)]

private noncomputable def p13_ent_177 : DagTree :=
  DagTree.entry 798940 69817335811 139628396832 []

private noncomputable def p13_sub_178 : DagTree := DagTree.split p13_ent_176 139625033852 p13_ent_177

private noncomputable def p13_sub_179 : DagTree := DagTree.split p13_ent_175 139622985852 p13_sub_178

private noncomputable def p13_sub_180 : DagTree := DagTree.split p13_sub_174 139622936668 p13_sub_179

private noncomputable def p13_sub_181 : DagTree := DagTree.split p13_sub_171 139622904300 p13_sub_180

noncomputable def p13_chunk_182 : DagTree := p13_sub_181

noncomputable def p13_node_183 : DagTree := DagTree.split p13_chunk_164 139617683178 p13_chunk_182

private noncomputable def p13_ent_184 : DagTree :=
  DagTree.entry 17592322 69794267329 139622121732 [(2, .toTable 4)]

private noncomputable def p13_ent_185 : DagTree :=
  DagTree.entry 18112576 69795844096 139624218753 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137457066048, opp0 := 69795844097, next0 := 277063172226, footprint := 72, threats := ⟨206159216640, 524288, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 137457066048, opp0 := 69795844097, next0 := 277063172226, footprint := 55, threats := ⟨3271569603, 7731167, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toMirror 5), (2, .toExpr 6 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 18))), (4, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.steady 18))), (6, .toTable 2)]

private noncomputable def p13_sub_186 : DagTree := DagTree.split p13_ent_184 139639714054 p13_ent_185

private noncomputable def p13_ent_187 : DagTree :=
  DagTree.entry 18129088 69795860480 139624251649 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 17))), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_188 : DagTree :=
  DagTree.entry 18129344 69795926016 139624317441 [(1, .toTable 4)]

private noncomputable def p13_sub_189 : DagTree := DagTree.split p13_ent_187 139642380737 p13_ent_188

private noncomputable def p13_sub_190 : DagTree := DagTree.split p13_sub_186 139642331329 p13_sub_189

private noncomputable def p13_ent_191 : DagTree :=
  DagTree.entry 20197376 69793759296 139624218753 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53751808, opp0 := 69793759297, next0 := 139657773186, footprint := 24, threats := ⟨51118080, 2916872, 129, 2130432⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 53751808, opp0 := 69793759297, next0 := 139657773186, footprint := 103, threats := ⟨209379668163, 5338583, 798786, 4260888⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53751808, opp0 := 69797953600, next0 := 139661967489, footprint := 17, threats := ⟨50331651, 524288, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 53751808, opp0 := 69797953600, next0 := 139661967489, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 5), (5, .toExpr 6 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_192 : DagTree :=
  DagTree.entry 20197632 69793759424 139624219137 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53752064, opp0 := 69793759425, next0 := 139657773570, footprint := 24, threats := ⟨51118080, 2916872, 129, 2130432⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 53752064, opp0 := 69793759425, next0 := 139657773570, footprint := 103, threats := ⟨209379668163, 5338583, 798786, 4260888⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 53752064, opp0 := 69797953728, next0 := 139661967873, footprint := 17, threats := ⟨50331651, 524288, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 53752064, opp0 := 69797953728, next0 := 139661967873, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (5, .toExpr 6 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p13_sub_193 : DagTree := DagTree.split p13_ent_191 139644416129 p13_ent_192

private noncomputable def p13_ent_194 : DagTree :=
  DagTree.entry 18129344 69800054784 139628446209 [(1, .toTable 4)]

private noncomputable def p13_ent_195 : DagTree :=
  DagTree.entry 18617619 69799510732 139628390432 [(2, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p13_ent_196 : DagTree :=
  DagTree.entry 18632846 69799518545 139628413472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18665614, opp0 := 69799519057, next0 := 139628446752, footprint := 6, threats := ⟨12480, 528, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18665614, opp0 := 69799519057, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8254927, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_197 : DagTree := DagTree.split p13_ent_195 139647008051 p13_ent_196

private noncomputable def p13_sub_198 : DagTree := DagTree.split p13_ent_194 139646575553 p13_sub_197

private noncomputable def p13_sub_199 : DagTree := DagTree.split p13_sub_193 139644416769 p13_sub_198

private noncomputable def p13_sub_200 : DagTree := DagTree.split p13_sub_190 139642446785 p13_sub_199

noncomputable def p13_chunk_201 : DagTree := p13_sub_200

private noncomputable def p13_ent_202 : DagTree :=
  DagTree.entry 2928668 69844615171 139657805920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2994204, opp0 := 69844615235, next0 := 139657871520, footprint := 24, threats := ⟨51118080, 2883584, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 4) ({ w := 7, h := 5, mine0 := 2994204, opp0 := 69844615235, next0 := 139657871520, footprint := 103, threats := ⟨209379668163, 5371871, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2928732, opp0 := 69844680707, next0 := 139657871520, footprint := 24, threats := ⟨51118080, 2883584, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 4) ({ w := 7, h := 5, mine0 := 2928732, opp0 := 69844680707, next0 := 139657871520, footprint := 103, threats := ⟨209379668163, 5371871, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2928732, opp0 := 69848809475, next0 := 139662000288, footprint := 20, threats := ⟨50343936, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 2928732, opp0 := 69848809475, next0 := 139662000288, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_203 : DagTree :=
  DagTree.entry 18129344 69829414912 139657806337 [(1, .toTable 5)]

private noncomputable def p13_sub_204 : DagTree := DagTree.split p13_ent_202 139660734588 p13_ent_203

private noncomputable def p13_ent_205 : DagTree :=
  DagTree.entry 18145344 69829398528 139657805953 [(2, .toTable 4)]

private noncomputable def p13_ent_206 : DagTree :=
  DagTree.entry 22389188 69829415427 139662066696 [(0, .toTable 0)]

private noncomputable def p13_sub_207 : DagTree := DagTree.split p13_ent_205 139675951297 p13_ent_206

private noncomputable def p13_sub_208 : DagTree := DagTree.split p13_sub_204 139675935681 p13_sub_207

private noncomputable def p13_ent_209 : DagTree :=
  DagTree.entry 22389204 69829415435 139662066720 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872852, opp0 := 69829416459, next0 := 141809551392, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872852, opp0 := 69829416459, next0 := 141809551392, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_210 : DagTree :=
  DagTree.entry 34353236 69811044363 139655659680 []

private noncomputable def p13_sub_211 : DagTree := DagTree.split p13_ent_209 139684455924 p13_ent_210

private noncomputable def p13_ent_212 : DagTree :=
  DagTree.entry 34353244 69811093507 139655708832 []

private noncomputable def p13_ent_213 : DagTree :=
  DagTree.entry 34369538 69811077121 139655708740 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p13_ent_214 : DagTree :=
  DagTree.entry 34369548 69811077123 139655708752 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p13_sub_215 : DagTree := DagTree.split p13_ent_213 139690078278 p13_ent_214

private noncomputable def p13_sub_216 : DagTree := DagTree.split p13_ent_212 139690062076 p13_sub_215

private noncomputable def p13_sub_217 : DagTree := DagTree.split p13_sub_211 139690012916 p13_sub_216

private noncomputable def p13_sub_218 : DagTree := DagTree.split p13_sub_208 139684455884 p13_sub_217

noncomputable def p13_chunk_219 : DagTree := p13_sub_218

noncomputable def p13_node_220 : DagTree := DagTree.split p13_chunk_201 139647046318 p13_chunk_219

noncomputable def p13_node_221 : DagTree := DagTree.split p13_node_183 139629195772 p13_node_220

private noncomputable def p13_ent_222 : DagTree :=
  DagTree.entry 34865217 69810520064 139655647362 [(2, .toTable 4)]

private noncomputable def p13_ent_223 : DagTree :=
  DagTree.entry 34877508 69810520067 139655659656 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p13_sub_224 : DagTree := DagTree.split p13_ent_222 139690512579 p13_ent_223

private noncomputable def p13_ent_225 : DagTree :=
  DagTree.entry 34877524 69810520075 139655659680 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_226 : DagTree :=
  DagTree.entry 34877506 69810520193 139655659780 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p13_sub_227 : DagTree := DagTree.split p13_ent_225 139690537204 p13_ent_226

private noncomputable def p13_sub_228 : DagTree := DagTree.split p13_sub_224 139690537164 p13_sub_227

private noncomputable def p13_ent_229 : DagTree :=
  DagTree.entry 34877514 69810520197 139655659792 [(1, .toTable 2)]

private noncomputable def p13_ent_230 : DagTree :=
  DagTree.entry 34877764 69810520195 139655660040 []

private noncomputable def p13_sub_231 : DagTree := DagTree.split p13_ent_229 139690537306 p13_ent_230

private noncomputable def p13_ent_232 : DagTree :=
  DagTree.entry 34893908 69810520203 139655676192 []

private noncomputable def p13_ent_233 : DagTree :=
  DagTree.entry 34893890 69810520449 139655676420 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_234 : DagTree :=
  DagTree.entry 34893898 69810520453 139655676432 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_235 : DagTree := DagTree.split p13_ent_233 139690570310 p13_ent_234

private noncomputable def p13_sub_236 : DagTree := DagTree.split p13_ent_232 139690570100 p13_sub_235

private noncomputable def p13_sub_237 : DagTree := DagTree.split p13_sub_231 139690537804 p13_sub_236

private noncomputable def p13_sub_238 : DagTree := DagTree.split p13_sub_228 139690537286 p13_sub_237

noncomputable def p13_chunk_239 : DagTree := p13_sub_238

private noncomputable def p13_ent_240 : DagTree :=
  DagTree.entry 34369564 69813174275 139657805920 [(5, .toTable 4)]

private noncomputable def p13_ent_241 : DagTree :=
  DagTree.entry 34385948 69813157891 139657805920 [(5, .toTable 4)]

private noncomputable def p13_sub_242 : DagTree := DagTree.split p13_ent_240 139692175484 p13_ent_241

private noncomputable def p13_ent_243 : DagTree :=
  DagTree.entry 34893892 69812617219 139657773192 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102002756, opp0 := 69812649987, next0 := 139724914824, footprint := 12, threats := ⟨798720, 266242, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 102002756, opp0 := 69812649987, next0 := 139724914824, footprint := 115, threats := ⟨209429987523, 7989213, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_244 : DagTree :=
  DagTree.entry 34893908 69812617227 139657773216 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102002772, opp0 := 69812649995, next0 := 139724914848, footprint := 12, threats := ⟨798720, 266242, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 102002772, opp0 := 69812649995, next0 := 139724914848, footprint := 115, threats := ⟨209429987523, 7989213, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_245 : DagTree := DagTree.split p13_ent_243 139692667084 p13_ent_244

private noncomputable def p13_sub_246 : DagTree := DagTree.split p13_sub_242 139692191868 p13_sub_245

private noncomputable def p13_ent_247 : DagTree :=
  DagTree.entry 34893890 69812617345 139657773316 [(2, .toTable 1)]

private noncomputable def p13_ent_248 : DagTree :=
  DagTree.entry 34894146 69812650113 139657806340 []

private noncomputable def p13_sub_249 : DagTree := DagTree.split p13_ent_247 139692667206 p13_ent_248

private noncomputable def p13_ent_250 : DagTree :=
  DagTree.entry 36974660 69810536451 139657773192 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168964, opp0 := 69810536579, next0 := 139661967624, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 41168964, opp0 := 69810536579, next0 := 139661967624, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974668, opp0 := 69814730755, next0 := 139661967504, footprint := 17, threats := ⟨50331651, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 36974668, opp0 := 69814730755, next0 := 139661967504, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_251 : DagTree :=
  DagTree.entry 36974676 69810536459 139657773216 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168980, opp0 := 69810536587, next0 := 139661967648, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 41168980, opp0 := 69810536587, next0 := 139661967648, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (3, .toTable 2), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p13_ent_252 : DagTree :=
  DagTree.entry 36974658 69810536577 139657773316 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168962, opp0 := 69810536581, next0 := 139661967624, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 41168962, opp0 := 69810536581, next0 := 139661967624, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 6), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36974662, opp0 := 69814730881, next0 := 139661967624, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 36974662, opp0 := 69814730881, next0 := 139661967624, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p13_sub_253 : DagTree := DagTree.split p13_ent_251 139694747892 p13_ent_252

private noncomputable def p13_sub_254 : DagTree := DagTree.split p13_ent_250 139694747852 p13_sub_253

private noncomputable def p13_sub_255 : DagTree := DagTree.split p13_sub_249 139692700486 p13_sub_254

private noncomputable def p13_sub_256 : DagTree := DagTree.split p13_sub_246 139692667124 p13_sub_255

noncomputable def p13_chunk_257 : DagTree := p13_sub_256

noncomputable def p13_node_258 : DagTree := DagTree.split p13_chunk_239 139690570330 p13_chunk_257

private noncomputable def p13_ent_259 : DagTree :=
  DagTree.entry 34451484 69817352195 139662065760 [(5, .toTable 4)]

private noncomputable def p13_ent_260 : DagTree :=
  DagTree.entry 37007444 69814730763 139662000288 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37072980, opp0 := 69814730891, next0 := 139662065952, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 37072980, opp0 := 69814730891, next0 := 139662065952, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37007572, opp0 := 69814796299, next0 := 139662065952, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 37007572, opp0 := 69814796299, next0 := 139662065952, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p13_sub_261 : DagTree := DagTree.split p13_ent_259 139696517244 p13_ent_260

private noncomputable def p13_ent_262 : DagTree :=
  DagTree.entry 38563868 69813174339 139662000288 []

private noncomputable def p13_ent_263 : DagTree :=
  DagTree.entry 38580252 69813223427 139662065760 [(5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_264 : DagTree := DagTree.split p13_ent_262 139700564156 p13_ent_263

private noncomputable def p13_sub_265 : DagTree := DagTree.split p13_sub_261 139699007732 p13_sub_264

private noncomputable def p13_ent_266 : DagTree :=
  DagTree.entry 38645772 69813157907 139662065760 [(5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_267 : DagTree :=
  DagTree.entry 39593235 69812097740 139661953056 [(5, .toTable 4)]

private noncomputable def p13_sub_268 : DagTree := DagTree.split p13_ent_266 139700711532 p13_ent_267

private noncomputable def p13_ent_269 : DagTree :=
  DagTree.entry 51146752 69794300096 139655708929 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p13_ent_270 : DagTree :=
  DagTree.entry 51146754 69794300097 139655708932 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p13_ent_271 : DagTree :=
  DagTree.entry 51683392 69795860480 139657805953 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 4), (3, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_272 : DagTree := DagTree.split p13_ent_270 139706855686 p13_ent_271

private noncomputable def p13_sub_273 : DagTree := DagTree.split p13_ent_269 139706855681 p13_sub_272

private noncomputable def p13_sub_274 : DagTree := DagTree.split p13_sub_268 139701546291 p13_sub_273

private noncomputable def p13_sub_275 : DagTree := DagTree.split p13_sub_265 139700646012 p13_sub_274

noncomputable def p13_chunk_276 : DagTree := p13_sub_275

private noncomputable def p13_ent_277 : DagTree :=
  DagTree.entry 51683393 69795860608 139657806082 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795860864, next0 := 139724915202, footprint := 12, threats := ⟨798720, 33290, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795860864, next0 := 139724915202, footprint := 115, threats := ⟨209429987523, 8222165, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795926144, next0 := 139724980482, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69795926144, next0 := 139724980482, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69800054912, next0 := 139729109250, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792257, opp0 := 69800054912, next0 := 139729109250, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p13_ent_278 : DagTree :=
  DagTree.entry 51683520 69795860481 139657806082 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 12, threats := ⟨798720, 33288, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 115, threats := ⟨209429987523, 8222167, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926017, next0 := 139724980482, footprint := 10, threats := ⟨786624, 1, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926017, next0 := 139724980482, footprint := 117, threats := ⟨209429999619, 8255454, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800054785, next0 := 139729109250, footprint := 6, threats := ⟨12480, 33290, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800054785, next0 := 139729109250, footprint := 121, threats := ⟨209430773763, 8222165, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p13_sub_279 : DagTree := DagTree.split p13_ent_277 139709489475 p13_ent_278

private noncomputable def p13_ent_280 : DagTree :=
  DagTree.entry 51683524 69795860483 139657806088 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69795860739, next0 := 139724915208, footprint := 12, threats := ⟨798720, 33288, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69795860739, next0 := 139724915208, footprint := 115, threats := ⟨209429987523, 8222167, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69795926019, next0 := 139724980488, footprint := 10, threats := ⟨786624, 1, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69795926019, next0 := 139724980488, footprint := 117, threats := ⟨209429999619, 8255454, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69800054787, next0 := 139729109256, footprint := 6, threats := ⟨12480, 33290, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792388, opp0 := 69800054787, next0 := 139729109256, footprint := 121, threats := ⟨209430773763, 8222165, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p13_ent_281 : DagTree :=
  DagTree.entry 51683540 69795860491 139657806112 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69795860747, next0 := 139724915232, footprint := 12, threats := ⟨798720, 33288, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69795860747, next0 := 139724915232, footprint := 115, threats := ⟨209429987523, 8222167, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69795926027, next0 := 139724980512, footprint := 10, threats := ⟨786624, 1, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69795926027, next0 := 139724980512, footprint := 117, threats := ⟨209429999619, 8255454, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69800054795, next0 := 139729109280, footprint := 6, threats := ⟨12480, 33290, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792404, opp0 := 69800054795, next0 := 139729109280, footprint := 121, threats := ⟨209430773763, 8222165, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_sub_282 : DagTree := DagTree.split p13_ent_280 139709489612 p13_ent_281

private noncomputable def p13_sub_283 : DagTree := DagTree.split p13_sub_279 139709489602 p13_sub_282

private noncomputable def p13_ent_284 : DagTree :=
  DagTree.entry 51683520 69795860736 139657806337 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 12, threats := ⟨798720, 33288, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795860737, next0 := 139724915202, footprint := 115, threats := ⟨209429987523, 8222167, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926272, next0 := 139724980737, footprint := 9, threats := ⟨786435, 4, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69795926272, next0 := 139724980737, footprint := 118, threats := ⟨209429999808, 8255451, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800055040, next0 := 139729109505, footprint := 5, threats := ⟨12291, 33288, 2, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 118792384, opp0 := 69800055040, next0 := 139729109505, footprint := 122, threats := ⟨209430773952, 8222167, 798913, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p13_ent_285 : DagTree :=
  DagTree.entry 51683776 69795926528 139657872385 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69795927552, next0 := 139724982273, footprint := 9, threats := ⟨786435, 16, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69795927552, next0 := 139724982273, footprint := 118, threats := ⟨209429999808, 8255439, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_286 : DagTree := DagTree.split p13_ent_284 139709489857 p13_ent_285

private noncomputable def p13_ent_287 : DagTree :=
  DagTree.entry 51683776 69800055296 139662001153 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69800056320, next0 := 139729111041, footprint := 5, threats := ⟨12291, 33304, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69800056320, next0 := 139729111041, footprint := 122, threats := ⟨209430773952, 8222151, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_288 : DagTree :=
  DagTree.entry 52172051 69799518924 139661953056 [(4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_ent_289 : DagTree :=
  DagTree.entry 52176147 69799514828 139661953056 [(5, .toTable 4)]

private noncomputable def p13_sub_290 : DagTree := DagTree.split p13_ent_288 139714125107 p13_ent_289

private noncomputable def p13_sub_291 : DagTree := DagTree.split p13_ent_287 139713684929 p13_sub_290

private noncomputable def p13_sub_292 : DagTree := DagTree.split p13_sub_286 139709556161 p13_sub_291

private noncomputable def p13_sub_293 : DagTree := DagTree.split p13_sub_283 139709489652 p13_sub_292

noncomputable def p13_chunk_294 : DagTree := p13_sub_293

noncomputable def p13_node_295 : DagTree := DagTree.split p13_chunk_276 139709489345 p13_chunk_294

noncomputable def p13_node_296 : DagTree := DagTree.split p13_node_258 139694747974 p13_node_295

noncomputable def p13_node_297 : DagTree := DagTree.split p13_node_221 139690078300 p13_node_296

noncomputable def p13_node_298 : DagTree := DagTree.split p13_node_148 139616825772 p13_node_297

private noncomputable def p13_ent_299 : DagTree :=
  DagTree.entry 56369427 69795321548 139661953056 [(5, .toTable 4)]

private noncomputable def p13_ent_300 : DagTree :=
  DagTree.entry 34886338 69877637377 139722785796 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983490, opp0 := 69877637381, next0 := 139724882952, footprint := 10, threats := ⟨786624, 2392584, 64, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 36983490, opp0 := 69877637381, next0 := 139724882952, footprint := 117, threats := ⟨209429999619, 5862871, 798851, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983490, opp0 := 69877638401, next0 := 139724883972, footprint := 9, threats := ⟨786435, 2392064, 2, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 36983490, opp0 := 69877638401, next0 := 139724883972, footprint := 118, threats := ⟨209429999808, 5863391, 798913, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (5, .toTable 3), (6, .toExpr 3 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p13_sub_301 : DagTree := DagTree.split p13_ent_299 139718322483 p13_ent_300

private noncomputable def p13_ent_302 : DagTree :=
  DagTree.entry 36970881 69877633088 139724866050 [(2, .toTable 1)]

private noncomputable def p13_ent_303 : DagTree :=
  DagTree.entry 36971393 69877649472 139724882946 [(1, .toTable 2)]

private noncomputable def p13_sub_304 : DagTree := DagTree.split p13_ent_302 139761836931 p13_ent_303

private noncomputable def p13_sub_305 : DagTree := DagTree.split p13_sub_301 139757672134 p13_sub_304

private noncomputable def p13_ent_306 : DagTree :=
  DagTree.entry 36986881 69877633024 139724881986 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41181185, opp0 := 72025116672, next0 := 141876559938, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41181185, opp0 := 72025116672, next0 := 141876559938, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_307 : DagTree :=
  DagTree.entry 36986886 69877633025 139724881992 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_308 : DagTree := DagTree.split p13_ent_306 139761868867 p13_ent_307

private noncomputable def p13_ent_309 : DagTree :=
  DagTree.entry 36986902 69877633033 139724882016 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_310 : DagTree :=
  DagTree.entry 36986906 69877633029 139724882016 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_311 : DagTree := DagTree.split p13_ent_309 139761868918 p13_ent_310

private noncomputable def p13_sub_312 : DagTree := DagTree.split p13_sub_308 139761868878 p13_sub_311

private noncomputable def p13_sub_313 : DagTree := DagTree.split p13_sub_305 139761854339 p13_sub_312

noncomputable def p13_chunk_314 : DagTree := p13_sub_313

private noncomputable def p13_ent_315 : DagTree :=
  DagTree.entry 36986894 69877633089 139724882064 [(0, .toTable 1)]

private noncomputable def p13_ent_316 : DagTree :=
  DagTree.entry 36986945 69877633026 139724882052 []

private noncomputable def p13_sub_317 : DagTree := DagTree.split p13_ent_315 139761868958 p13_ent_316

private noncomputable def p13_ent_318 : DagTree :=
  DagTree.entry 36987022 69877633105 139724882208 [(1, .toTable 2)]

private noncomputable def p13_ent_319 : DagTree :=
  DagTree.entry 36987030 69877633097 139724882208 [(1, .toTable 1)]

private noncomputable def p13_sub_320 : DagTree := DagTree.split p13_ent_318 139761869230 p13_ent_319

private noncomputable def p13_sub_321 : DagTree := DagTree.split p13_sub_317 139761868997 p13_sub_320

private noncomputable def p13_ent_322 : DagTree :=
  DagTree.entry 36987034 69877633093 139724882208 [(1, .toTable 2)]

private noncomputable def p13_ent_323 : DagTree :=
  DagTree.entry 36987542 69877633353 139724882976 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_324 : DagTree := DagTree.split p13_ent_322 139761869242 p13_ent_323

private noncomputable def p13_ent_325 : DagTree :=
  DagTree.entry 36983490 69877670145 139724915716 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984514, opp0 := 69877670149, next0 := 139724916744, footprint := 12, threats := ⟨798720, 2396420, 4096, 2162696⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 36984514, opp0 := 69877670149, next0 := 139724916744, footprint := 115, threats := ⟨209429987523, 5859035, 794819, 4228624⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69877671169, next0 := 139724916744, footprint := 12, threats := ⟨798720, 2396416, 4096, 2162696⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69877671169, next0 := 139724916744, footprint := 115, threats := ⟨209429987523, 5859039, 794819, 4228624⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69877735681, next0 := 139724981256, footprint := 10, threats := ⟨786624, 2392584, 64, 2162696⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69877735681, next0 := 139724981256, footprint := 117, threats := ⟨209429999619, 5862871, 798851, 4228624⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69881864449, next0 := 139729110024, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69881864449, next0 := 139729110024, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p13_ent_326 : DagTree :=
  DagTree.entry 36986894 69877665793 139724914768 [(0, .toTable 1)]

private noncomputable def p13_ent_327 : DagTree :=
  DagTree.entry 36986945 69877665792 139724914818 []

private noncomputable def p13_sub_328 : DagTree := DagTree.split p13_ent_326 139761901662 p13_ent_327

private noncomputable def p13_sub_329 : DagTree := DagTree.split p13_ent_325 139761899206 p13_sub_328

private noncomputable def p13_sub_330 : DagTree := DagTree.split p13_sub_324 139761870518 p13_sub_329

private noncomputable def p13_sub_331 : DagTree := DagTree.split p13_sub_321 139761869238 p13_sub_330

noncomputable def p13_chunk_332 : DagTree := p13_sub_331

noncomputable def p13_node_333 : DagTree := DagTree.split p13_chunk_314 139761868922 p13_chunk_332

private noncomputable def p13_ent_334 : DagTree :=
  DagTree.entry 36986958 69877665809 139724914848 [(4, .toTable 1)]

private noncomputable def p13_ent_335 : DagTree :=
  DagTree.entry 36986966 69877665801 139724914848 [(4, .toTable 1)]

private noncomputable def p13_sub_336 : DagTree := DagTree.split p13_ent_334 139761901806 p13_ent_335

private noncomputable def p13_ent_337 : DagTree :=
  DagTree.entry 36986970 69877665797 139724914848 [(4, .toTable 1)]

private noncomputable def p13_ent_338 : DagTree :=
  DagTree.entry 36999310 69877653569 139724914960 [(0, .toTable 2)]

private noncomputable def p13_sub_339 : DagTree := DagTree.split p13_ent_337 139761901818 p13_ent_338

private noncomputable def p13_sub_340 : DagTree := DagTree.split p13_sub_336 139761901814 p13_sub_339

private noncomputable def p13_ent_341 : DagTree :=
  DagTree.entry 37004161 69877650496 139724916738 [(4, .toTable 3)]

private noncomputable def p13_ent_342 : DagTree :=
  DagTree.entry 37019790 69877633361 139724915232 []

private noncomputable def p13_sub_343 : DagTree := DagTree.split p13_ent_341 139761920899 p13_ent_342

private noncomputable def p13_ent_344 : DagTree :=
  DagTree.entry 37019802 69877633349 139724915232 []

private noncomputable def p13_ent_345 : DagTree :=
  DagTree.entry 37020310 69877634377 139724916768 []

private noncomputable def p13_ent_346 : DagTree :=
  DagTree.entry 37020544 69877634113 139724916738 []

private noncomputable def p13_sub_347 : DagTree := DagTree.split p13_ent_345 139761937078 p13_ent_346

private noncomputable def p13_sub_348 : DagTree := DagTree.split p13_ent_344 139761935034 p13_sub_347

private noncomputable def p13_sub_349 : DagTree := DagTree.split p13_sub_343 139761935022 p13_sub_348

private noncomputable def p13_sub_350 : DagTree := DagTree.split p13_sub_340 139761914270 p13_sub_349

noncomputable def p13_chunk_351 : DagTree := p13_sub_350

private noncomputable def p13_ent_352 : DagTree :=
  DagTree.entry 37064846 69877653585 139724980512 [(3, .toTable 4), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 3)]

private noncomputable def p13_ent_353 : DagTree :=
  DagTree.entry 37064854 69877653577 139724980512 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37065366, opp0 := 69877653833, next0 := 139724981280, footprint := 10, threats := ⟨786624, 2359552, 65, 2097672⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 37065366, opp0 := 69877653833, next0 := 139724981280, footprint := 117, threats := ⟨209429999619, 5895903, 798850, 4293648⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 3)]

private noncomputable def p13_sub_354 : DagTree := DagTree.split p13_ent_352 139762045358 p13_ent_353

private noncomputable def p13_ent_355 : DagTree :=
  DagTree.entry 36963997 69881827650 139729053728 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_356 : DagTree :=
  DagTree.entry 36970503 69881827328 139729059912 [(0, .toTable 0)]

private noncomputable def p13_sub_357 : DagTree := DagTree.split p13_ent_355 139766017725 p13_ent_356

private noncomputable def p13_sub_358 : DagTree := DagTree.split p13_sub_354 139762045366 p13_sub_357

private noncomputable def p13_ent_359 : DagTree :=
  DagTree.entry 36970519 69881827336 139729059936 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_360 : DagTree :=
  DagTree.entry 36970523 69881827332 139729059936 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_361 : DagTree := DagTree.split p13_ent_359 139766030455 p13_ent_360

private noncomputable def p13_ent_362 : DagTree :=
  DagTree.entry 36970525 69881827330 139729059936 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_363 : DagTree :=
  DagTree.entry 36970651 69881827396 139729060128 []

private noncomputable def p13_ent_364 : DagTree :=
  DagTree.entry 36970653 69881827394 139729060128 []

private noncomputable def p13_sub_365 : DagTree := DagTree.split p13_ent_363 139766030779 p13_ent_364

private noncomputable def p13_sub_366 : DagTree := DagTree.split p13_ent_362 139766030461 p13_sub_365

private noncomputable def p13_sub_367 : DagTree := DagTree.split p13_sub_361 139766030459 p13_sub_366

private noncomputable def p13_sub_368 : DagTree := DagTree.split p13_sub_358 139766030415 p13_sub_367

noncomputable def p13_chunk_369 : DagTree := p13_sub_368

noncomputable def p13_node_370 : DagTree := DagTree.split p13_chunk_351 139761937282 p13_chunk_369

noncomputable def p13_node_371 : DagTree := DagTree.split p13_node_333 139761901763 p13_node_370

private noncomputable def p13_ent_372 : DagTree :=
  DagTree.entry 36970587 69881843716 139729076384 [(4, .toTable 2)]

private noncomputable def p13_ent_373 : DagTree :=
  DagTree.entry 36970589 69881843714 139729076384 [(4, .toTable 2)]

private noncomputable def p13_sub_374 : DagTree := DagTree.split p13_ent_372 139766046971 p13_ent_373

private noncomputable def p13_ent_375 : DagTree :=
  DagTree.entry 36986894 69881827329 139729076304 [(0, .toTable 1)]

private noncomputable def p13_ent_376 : DagTree :=
  DagTree.entry 36986903 69881827400 139729076384 []

private noncomputable def p13_sub_377 : DagTree := DagTree.split p13_ent_375 139766063198 p13_ent_376

private noncomputable def p13_sub_378 : DagTree := DagTree.split p13_sub_374 139766046973 p13_sub_377

private noncomputable def p13_ent_379 : DagTree :=
  DagTree.entry 36986945 69881827328 139729076354 []

private noncomputable def p13_ent_380 : DagTree :=
  DagTree.entry 36986958 69881827345 139729076384 [(4, .toTable 1)]

private noncomputable def p13_sub_381 : DagTree := DagTree.split p13_ent_379 139766063299 p13_ent_380

private noncomputable def p13_ent_382 : DagTree :=
  DagTree.entry 36986966 69881827337 139729076384 [(4, .toTable 1)]

private noncomputable def p13_ent_383 : DagTree :=
  DagTree.entry 36986970 69881827333 139729076384 [(4, .toTable 1)]

private noncomputable def p13_ent_384 : DagTree :=
  DagTree.entry 37003421 69881843778 139729109280 []

private noncomputable def p13_sub_385 : DagTree := DagTree.split p13_ent_383 139766063354 p13_ent_384

private noncomputable def p13_sub_386 : DagTree := DagTree.split p13_ent_382 139766063350 p13_sub_385

private noncomputable def p13_sub_387 : DagTree := DagTree.split p13_sub_381 139766063342 p13_sub_386

private noncomputable def p13_sub_388 : DagTree := DagTree.split p13_sub_378 139766063287 p13_sub_387

noncomputable def p13_chunk_389 : DagTree := p13_sub_388

private noncomputable def p13_ent_390 : DagTree :=
  DagTree.entry 37020310 69881827657 139729110048 []

private noncomputable def p13_ent_391 : DagTree :=
  DagTree.entry 41181338 69877665861 139729109280 [(1, .toTable 4)]

private noncomputable def p13_sub_392 : DagTree := DagTree.split p13_ent_390 139766130358 p13_ent_391

private noncomputable def p13_ent_393 : DagTree :=
  DagTree.entry 41181846 69877666121 139729110048 [(1, .toTable 4), (2, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_394 : DagTree :=
  DagTree.entry 41213958 69877698625 139729174664 [(0, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_395 : DagTree := DagTree.split p13_ent_393 139770291894 p13_ent_394

private noncomputable def p13_sub_396 : DagTree := DagTree.split p13_sub_392 139770290618 p13_sub_395

private noncomputable def p13_ent_397 : DagTree :=
  DagTree.entry 41213974 69877698633 139729174688 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_398 : DagTree :=
  DagTree.entry 41213978 69877698629 139729174688 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41214106, opp0 := 72025182277, next0 := 141876658464, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41214106, opp0 := 72025182277, next0 := 141876658464, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_sub_399 : DagTree := DagTree.split p13_ent_397 139770388662 p13_ent_398

private noncomputable def p13_ent_400 : DagTree :=
  DagTree.entry 51642572 69860855811 139722760464 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 5), (4, .toTable 1), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p13_ent_401 : DagTree :=
  DagTree.entry 51642816 69860855809 139722760706 [(1, .toTable 3)]

private noncomputable def p13_ent_402 : DagTree :=
  DagTree.entry 51642828 69860855827 139722760736 []

private noncomputable def p13_sub_403 : DagTree := DagTree.split p13_ent_401 139774403522 p13_ent_402

private noncomputable def p13_sub_404 : DagTree := DagTree.split p13_ent_400 139774403036 p13_sub_403

private noncomputable def p13_sub_405 : DagTree := DagTree.split p13_sub_399 139770388666 p13_sub_404

private noncomputable def p13_sub_406 : DagTree := DagTree.split p13_sub_396 139770388622 p13_sub_405

noncomputable def p13_chunk_407 : DagTree := p13_sub_406

noncomputable def p13_node_408 : DagTree := DagTree.split p13_chunk_389 139766112701 p13_chunk_407

private noncomputable def p13_ent_409 : DagTree :=
  DagTree.entry 51642836 69860855819 139722760736 [(1, .toTable 2)]

private noncomputable def p13_ent_410 : DagTree :=
  DagTree.entry 51642828 69860864003 139722768912 []

private noncomputable def p13_sub_411 : DagTree := DagTree.split p13_ent_409 139774403572 p13_ent_410

private noncomputable def p13_ent_412 : DagTree :=
  DagTree.entry 51651028 69860856331 139722769440 []

private noncomputable def p13_ent_413 : DagTree :=
  DagTree.entry 51660224 69860864513 139722786818 [(2, .toTable 3)]

private noncomputable def p13_sub_414 : DagTree := DagTree.split p13_ent_412 139774420468 p13_ent_413

private noncomputable def p13_sub_415 : DagTree := DagTree.split p13_sub_411 139774411740 p13_sub_414

private noncomputable def p13_ent_416 : DagTree :=
  DagTree.entry 53739968 69860856321 139724858370 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_417 : DagTree :=
  DagTree.entry 53739972 69860856323 139724858376 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_418 : DagTree := DagTree.split p13_ent_416 139778598338 p13_ent_417

private noncomputable def p13_ent_419 : DagTree :=
  DagTree.entry 53739970 69860857345 139724859396 [(0, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_420 : DagTree :=
  DagTree.entry 53748164 69860856331 139724866576 []

private noncomputable def p13_ent_421 : DagTree :=
  DagTree.entry 53748162 69860857349 139724867592 []

private noncomputable def p13_sub_422 : DagTree := DagTree.split p13_ent_420 139778614740 p13_ent_421

private noncomputable def p13_sub_423 : DagTree := DagTree.split p13_ent_419 139778599366 p13_sub_422

private noncomputable def p13_sub_424 : DagTree := DagTree.split p13_sub_418 139778598348 p13_sub_423

private noncomputable def p13_sub_425 : DagTree := DagTree.split p13_sub_415 139774447042 p13_sub_424

noncomputable def p13_chunk_426 : DagTree := p13_sub_425

private noncomputable def p13_ent_427 : DagTree :=
  DagTree.entry 53748164 69860857347 139724867592 []

private noncomputable def p13_ent_428 : DagTree :=
  DagTree.entry 53756352 69860864513 139724882946 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_429 : DagTree := DagTree.split p13_ent_427 139778615756 p13_ent_428

private noncomputable def p13_ent_430 : DagTree :=
  DagTree.entry 53756354 69860865537 139724883972 [(0, .toTable 3)]

private noncomputable def p13_ent_431 : DagTree :=
  DagTree.entry 53756354 69860897281 139724915716 [(0, .toTable 4)]

private noncomputable def p13_sub_432 : DagTree := DagTree.split p13_ent_430 139778640326 p13_ent_431

private noncomputable def p13_sub_433 : DagTree := DagTree.split p13_sub_429 139778639298 p13_sub_432

private noncomputable def p13_ent_434 : DagTree :=
  DagTree.entry 53757376 69860897281 139724916738 [(2, .toMirror 6), (3, .toTable 2), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p13_ent_435 : DagTree :=
  DagTree.entry 53739970 69865050625 139729052676 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_436 : DagTree := DagTree.split p13_ent_434 139778674114 p13_ent_435

private noncomputable def p13_ent_437 : DagTree :=
  DagTree.entry 53739974 69865051649 139729053704 [(0, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_438 : DagTree :=
  DagTree.entry 53748162 69865050629 139729060872 []

private noncomputable def p13_ent_439 : DagTree :=
  DagTree.entry 53748164 69865050627 139729060872 []

private noncomputable def p13_sub_440 : DagTree := DagTree.split p13_ent_438 139782809034 p13_ent_439

private noncomputable def p13_sub_441 : DagTree := DagTree.split p13_ent_437 139782793678 p13_sub_440

private noncomputable def p13_sub_442 : DagTree := DagTree.split p13_sub_436 139782792646 p13_sub_441

private noncomputable def p13_sub_443 : DagTree := DagTree.split p13_sub_433 139778672070 p13_sub_442

noncomputable def p13_chunk_444 : DagTree := p13_sub_443

noncomputable def p13_node_445 : DagTree := DagTree.split p13_chunk_426 139778615754 p13_chunk_444

noncomputable def p13_node_446 : DagTree := DagTree.split p13_node_408 139774403564 p13_node_445

noncomputable def p13_node_447 : DagTree := DagTree.split p13_node_371 139766030781 p13_node_446

private noncomputable def p13_ent_448 : DagTree :=
  DagTree.entry 53748166 69865051657 139729061904 []

private noncomputable def p13_ent_449 : DagTree :=
  DagTree.entry 53756354 69865058817 139729077252 [(0, .toTable 2)]

private noncomputable def p13_sub_450 : DagTree := DagTree.split p13_ent_448 139782810070 p13_ent_449

private noncomputable def p13_ent_451 : DagTree :=
  DagTree.entry 53789122 69865058821 139729110024 [(1, .toTable 2)]

private noncomputable def p13_ent_452 : DagTree :=
  DagTree.entry 53822912 69865091585 139729176578 [(5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_453 : DagTree := DagTree.split p13_ent_451 139782899146 p13_ent_452

private noncomputable def p13_sub_454 : DagTree := DagTree.split p13_sub_450 139782833606 p13_sub_453

private noncomputable def p13_ent_455 : DagTree :=
  DagTree.entry 53854658 69865059845 139729176584 [(0, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_ent_456 : DagTree :=
  DagTree.entry 57950658 69860865541 139729078280 [(2, .toTable 4)]

private noncomputable def p13_sub_457 : DagTree := DagTree.split p13_ent_455 139783031242 p13_ent_456

private noncomputable def p13_ent_458 : DagTree :=
  DagTree.entry 68943958 69845647369 139724853408 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944214, opp0 := 69845647497, next0 := 139724853792, footprint := 12, threats := ⟨798720, 832136, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944214, opp0 := 69845647497, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7423319, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948054, opp0 := 69979865097, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948054, opp0 := 69979865097, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4363911254, opp0 := 71993131017, next0 := 146167304352, footprint := 12, threats := ⟨798720, 832136, 1, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4363911254, opp0 := 71993131017, next0 := 146167304352, footprint := 115, threats := ⟨209429987523, 7423319, 798914, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p13_ent_459 : DagTree :=
  DagTree.entry 67908316 69850890499 139729060896 [(2, .toTable 2)]

private noncomputable def p13_sub_460 : DagTree := DagTree.split p13_ent_458 139793797366 p13_ent_459

private noncomputable def p13_sub_461 : DagTree := DagTree.split p13_sub_457 139787028938 p13_sub_460

private noncomputable def p13_sub_462 : DagTree := DagTree.split p13_sub_454 139782999490 p13_sub_461

noncomputable def p13_chunk_463 : DagTree := p13_sub_462

private noncomputable def p13_ent_464 : DagTree :=
  DagTree.entry 67941084 69850906883 139729110048 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202158812, opp0 := 69850907907, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 2131200, 2, 2196480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 202158812, opp0 := 69850907907, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 6124255, 798913, 4194840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202158812, opp0 := 69850972419, next0 := 139863393312, footprint := 18, threats := ⟨50331840, 2098432, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 202158812, opp0 := 69850972419, next0 := 139863393312, footprint := 109, threats := ⟨209380454403, 6157023, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p13_ent_465 : DagTree :=
  DagTree.entry 85254208 69829464064 139724980353 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_466 : DagTree := DagTree.split p13_ent_464 139797051132 p13_ent_465

private noncomputable def p13_ent_467 : DagTree :=
  DagTree.entry 87302208 69827317760 139724882049 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_468 : DagTree :=
  DagTree.entry 85254209 69833658368 139729174658 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137524207681, opp0 := 69967876096, next0 := 277302345858, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137524207681, opp0 := 69967876096, next0 := 277302345858, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_469 : DagTree := DagTree.split p13_ent_467 139812184257 p13_ent_468

private noncomputable def p13_sub_470 : DagTree := DagTree.split p13_sub_466 139810234561 p13_sub_469

private noncomputable def p13_ent_471 : DagTree :=
  DagTree.entry 85254213 69833658370 139729174664 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137524207685, opp0 := 69967876098, next0 := 277302345864, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137524207685, opp0 := 69967876098, next0 := 277302345864, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_472 : DagTree :=
  DagTree.entry 85254229 69833658378 139729174688 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137524207701, opp0 := 69967876106, next0 := 277302345888, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137524207701, opp0 := 69967876106, next0 := 277302345888, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_473 : DagTree := DagTree.split p13_ent_471 139814428877 p13_ent_472

private noncomputable def p13_ent_474 : DagTree :=
  DagTree.entry 89432256 69829480448 139729174785 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p13_ent_475 : DagTree :=
  DagTree.entry 101974081 69810524160 139722760322 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (2, .toTable 4), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101974083, opp0 := 69812621312, next0 := 139724857476, footprint := 9, threats := ⟨786435, 266242, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101974083, opp0 := 69812621312, next0 := 139724857476, footprint := 118, threats := ⟨209429999808, 7989213, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101974083, opp0 := 69944741888, next0 := 139856978052, footprint := 17, threats := ⟨50331651, 532610, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 101974083, opp0 := 69944741888, next0 := 139856978052, footprint := 110, threats := ⟨209380454592, 7722845, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p13_ent_476 : DagTree :=
  DagTree.entry 101978176 69810520065 139722760322 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (2, .toTable 2), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69944737793, next0 := 139856978052, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69944737793, next0 := 139856978052, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p13_sub_477 : DagTree := DagTree.split p13_ent_475 139824734403 p13_ent_476

private noncomputable def p13_sub_478 : DagTree := DagTree.split p13_ent_474 139818607041 p13_sub_477

private noncomputable def p13_sub_479 : DagTree := DagTree.split p13_sub_473 139814428917 p13_sub_478

private noncomputable def p13_sub_480 : DagTree := DagTree.split p13_sub_470 139814428867 p13_sub_479

noncomputable def p13_chunk_481 : DagTree := p13_sub_480

noncomputable def p13_node_482 : DagTree := DagTree.split p13_chunk_463 139796969212 p13_chunk_481

private noncomputable def p13_ent_483 : DagTree :=
  DagTree.entry 101994560 69810528257 139722784898 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69810561025, next0 := 139722817668, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69810561025, next0 := 139722817668, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69812625409, next0 := 139724882052, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69812625409, next0 := 139724882052, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69944745985, next0 := 139857002628, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69944745985, next0 := 139857002628, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 207249481729, next0 := 277161738372, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 207249481729, next0 := 277161738372, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_484 : DagTree :=
  DagTree.entry 101994712 69810528519 139722785312 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027480, opp0 := 69810529031, next0 := 139722818592, footprint := 6, threats := ⟨12480, 514, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 102027480, opp0 := 69810529031, next0 := 139722818592, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69810561287, next0 := 139722818592, footprint := 6, threats := ⟨12480, 514, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69810561287, next0 := 139722818592, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027480, opp0 := 69812625671, next0 := 139724915232, footprint := 12, threats := ⟨798720, 266756, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 102027480, opp0 := 69812625671, next0 := 139724915232, footprint := 115, threats := ⟨209429987523, 7988699, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69944746247, next0 := 139857003552, footprint := 18, threats := ⟨50331840, 533122, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69944746247, next0 := 139857003552, footprint := 109, threats := ⟨209380454403, 7722333, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 207249481991, next0 := 277161739296, footprint := 66, threats := ⟨206158430400, 514, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 207249481991, next0 := 277161739296, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_485 : DagTree := DagTree.split p13_ent_483 139824779458 p13_ent_484

private noncomputable def p13_ent_486 : DagTree :=
  DagTree.entry 101998657 69812621440 139724882178 []

private noncomputable def p13_ent_487 : DagTree :=
  DagTree.entry 102027328 69812625409 139724914818 [(0, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027330, opp0 := 69812690945, next0 := 139724980356, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 102027330, opp0 := 69812690945, next0 := 139724980356, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027330, opp0 := 69816819713, next0 := 139729109124, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 102027330, opp0 := 69816819713, next0 := 139729109124, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_488 : DagTree := DagTree.split p13_ent_486 139826880835 p13_ent_487

private noncomputable def p13_sub_489 : DagTree := DagTree.split p13_sub_485 139824780024 p13_sub_488

private noncomputable def p13_ent_490 : DagTree :=
  DagTree.entry 102027456 69812625411 139724914948 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027460, opp0 := 69812625667, next0 := 139724915208, footprint := 12, threats := ⟨798720, 266760, 2, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 102027460, opp0 := 69812625667, next0 := 139724915208, footprint := 115, threats := ⟨209429987523, 7988695, 798913, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_491 : DagTree :=
  DagTree.entry 104099840 69810520257 139724882178 []

private noncomputable def p13_sub_492 : DagTree := DagTree.split p13_ent_490 139826942404 p13_ent_491

private noncomputable def p13_ent_493 : DagTree :=
  DagTree.entry 104108172 69810544707 139724914960 [(0, .toTable 2), (2, .toTable 4), (3, .toTable 0), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p13_ent_494 : DagTree :=
  DagTree.entry 104112129 69810540608 139724914818 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (3, .toTable 0), (4, .toTable 5), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_495 : DagTree :=
  DagTree.entry 104112133 69810540610 139724914824 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69810606146, next0 := 139724980368, footprint := 9, threats := ⟨786435, 266305, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69810606146, next0 := 139724980368, footprint := 118, threats := ⟨209429999808, 7989150, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69814734914, next0 := 139729109136, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 104112141, opp0 := 69814734914, next0 := 139729109136, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_496 : DagTree := DagTree.split p13_ent_494 139829026947 p13_ent_495

private noncomputable def p13_sub_497 : DagTree := DagTree.split p13_ent_493 139829023132 p13_sub_496

private noncomputable def p13_sub_498 : DagTree := DagTree.split p13_sub_492 139828982018 p13_sub_497

private noncomputable def p13_sub_499 : DagTree := DagTree.split p13_sub_489 139826942146 p13_sub_498

noncomputable def p13_chunk_500 : DagTree := p13_sub_499

private noncomputable def p13_ent_501 : DagTree :=
  DagTree.entry 104112149 69810540618 139724914848 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 1), (4, .toTable 2), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p13_ent_502 : DagTree :=
  DagTree.entry 104112131 69810540736 139724914948 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p13_sub_503 : DagTree := DagTree.split p13_ent_501 139829026997 p13_ent_502

private noncomputable def p13_ent_504 : DagTree :=
  DagTree.entry 104112139 69810540740 139724914960 []

private noncomputable def p13_ent_505 : DagTree :=
  DagTree.entry 104112141 69810540738 139724914960 []

private noncomputable def p13_sub_506 : DagTree := DagTree.split p13_ent_504 139829027099 p13_ent_505

private noncomputable def p13_sub_507 : DagTree := DagTree.split p13_sub_503 139829027079 p13_sub_506

private noncomputable def p13_ent_508 : DagTree :=
  DagTree.entry 104112135 69810606272 139724980488 [(0, .toTable 0)]

private noncomputable def p13_ent_509 : DagTree :=
  DagTree.entry 104112151 69810606280 139724980512 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112663, opp0 := 69810606536, next0 := 139724981280, footprint := 10, threats := ⟨786624, 266304, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104112663, opp0 := 69810606536, next0 := 139724981280, footprint := 117, threats := ⟨209429999619, 7989151, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 3)]

private noncomputable def p13_sub_510 : DagTree := DagTree.split p13_ent_508 139829092623 p13_ent_509

private noncomputable def p13_ent_511 : DagTree :=
  DagTree.entry 104173592 69810544647 139724980320 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_512 : DagTree :=
  DagTree.entry 104173708 69810544723 139724980512 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_513 : DagTree :=
  DagTree.entry 104173716 69810544715 139724980512 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_514 : DagTree := DagTree.split p13_ent_512 139829154220 p13_ent_513

private noncomputable def p13_sub_515 : DagTree := DagTree.split p13_ent_511 139829153912 p13_sub_514

private noncomputable def p13_sub_516 : DagTree := DagTree.split p13_sub_510 139829092663 p13_sub_515

private noncomputable def p13_sub_517 : DagTree := DagTree.split p13_sub_507 139829027101 p13_sub_516

noncomputable def p13_chunk_518 : DagTree := p13_sub_517

noncomputable def p13_node_519 : DagTree := DagTree.split p13_chunk_500 139829026957 p13_chunk_518

noncomputable def p13_node_520 : DagTree := DagTree.split p13_node_482 139824738498 p13_node_519

private noncomputable def p13_ent_521 : DagTree :=
  DagTree.entry 104173720 69810544711 139724980512 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_522 : DagTree :=
  DagTree.entry 104177685 69810540746 139724980512 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_523 : DagTree := DagTree.split p13_ent_521 139829154232 p13_ent_522

private noncomputable def p13_ent_524 : DagTree :=
  DagTree.entry 104075420 69814722627 139729060128 [(1, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p13_ent_525 : DagTree :=
  DagTree.entry 104108188 69814739011 139729109280 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p13_sub_526 : DagTree := DagTree.split p13_ent_524 139833135548 p13_ent_525

private noncomputable def p13_sub_527 : DagTree := DagTree.split p13_sub_523 139829158197 p13_sub_526

private noncomputable def p13_ent_528 : DagTree :=
  DagTree.entry 104112131 69814734912 139729109124 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112139, opp0 := 69814734916, next0 := 139729109136, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 104112139, opp0 := 69814734916, next0 := 139729109136, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_529 : DagTree :=
  DagTree.entry 104112135 69814735040 139729109256 [(0, .toTable 0)]

private noncomputable def p13_sub_530 : DagTree := DagTree.split p13_ent_528 139833221255 p13_ent_529

private noncomputable def p13_ent_531 : DagTree :=
  DagTree.entry 104112151 69814735048 139729109280 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112663, opp0 := 69814735304, next0 := 139729110048, footprint := 6, threats := ⟨12480, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 104112663, opp0 := 69814735304, next0 := 139729110048, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p13_ent_532 : DagTree :=
  DagTree.entry 104112277 69814734922 139729109280 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104112789, opp0 := 69814735178, next0 := 139729110048, footprint := 6, threats := ⟨12480, 2, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 104112789, opp0 := 69814735178, next0 := 139729110048, footprint := 121, threats := ⟨209430773763, 8255453, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 2)]

private noncomputable def p13_ent_533 : DagTree :=
  DagTree.entry 104124440 69814722567 139729109088 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104124568, opp0 := 69814722631, next0 := 139729109280, footprint := 6, threats := ⟨12480, 2, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 104124568, opp0 := 69814722631, next0 := 139729109280, footprint := 121, threats := ⟨209430773763, 8255453, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 5), (6, .toTable 5)]

private noncomputable def p13_sub_534 : DagTree := DagTree.split p13_ent_532 139833221557 p13_ent_533

private noncomputable def p13_sub_535 : DagTree := DagTree.split p13_ent_531 139833221431 p13_sub_534

private noncomputable def p13_sub_536 : DagTree := DagTree.split p13_sub_530 139833221391 p13_sub_535

private noncomputable def p13_sub_537 : DagTree := DagTree.split p13_sub_527 139833217468 p13_sub_536

noncomputable def p13_chunk_538 : DagTree := p13_sub_537

private noncomputable def p13_ent_539 : DagTree :=
  DagTree.entry 118751296 69793746945 139722760322 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118751298, opp0 := 69927964673, next0 := 139856978052, footprint := 17, threats := ⟨50331651, 532610, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 118751298, opp0 := 69927964673, next0 := 139856978052, footprint := 110, threats := ⟨209380454592, 7722845, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_540 : DagTree :=
  DagTree.entry 118792257 69795860610 139724914948 [(4, .toTable 4)]

private noncomputable def p13_sub_541 : DagTree := DagTree.split p13_ent_539 139841511618 p13_ent_540

private noncomputable def p13_ent_542 : DagTree :=
  DagTree.entry 118792256 69795926016 139724980353 [(4, .toTable 1)]

private noncomputable def p13_ent_543 : DagTree :=
  DagTree.entry 119292035 69795360844 139724914960 []

private noncomputable def p13_sub_544 : DagTree := DagTree.split p13_ent_542 139843772609 p13_ent_543

private noncomputable def p13_sub_545 : DagTree := DagTree.split p13_sub_541 139843707205 p13_sub_544

private noncomputable def p13_ent_546 : DagTree :=
  DagTree.entry 118792256 69800054784 139729109121 [(4, .toTable 1)]

private noncomputable def p13_ent_547 : DagTree :=
  DagTree.entry 36986950 70011850753 139859099784 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_548 : DagTree := DagTree.split p13_ent_546 139847901377 p13_ent_547

private noncomputable def p13_ent_549 : DagTree :=
  DagTree.entry 36987072 70011850752 139859099905 []

private noncomputable def p13_ent_550 : DagTree :=
  DagTree.entry 36987078 70011850761 139859099920 []

private noncomputable def p13_ent_551 : DagTree :=
  DagTree.entry 36987082 70011850757 139859099920 []

private noncomputable def p13_sub_552 : DagTree := DagTree.split p13_ent_550 139896086998 p13_ent_551

private noncomputable def p13_sub_553 : DagTree := DagTree.split p13_ent_549 139896086977 p13_sub_552

private noncomputable def p13_sub_554 : DagTree := DagTree.split p13_sub_548 139896086734 p13_sub_553

private noncomputable def p13_sub_555 : DagTree := DagTree.split p13_sub_545 139844206995 p13_sub_554

noncomputable def p13_chunk_556 : DagTree := p13_sub_555

noncomputable def p13_node_557 : DagTree := DagTree.split p13_chunk_538 139833233528 p13_chunk_556

private noncomputable def p13_ent_558 : DagTree :=
  DagTree.entry 36986909 70011883522 139859132512 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_559 : DagTree :=
  DagTree.entry 36987078 70011883521 139859132680 []

private noncomputable def p13_sub_560 : DagTree := DagTree.split p13_ent_558 139896119421 p13_ent_559

private noncomputable def p13_ent_561 : DagTree :=
  DagTree.entry 36987086 70011883537 139859132704 []

private noncomputable def p13_ent_562 : DagTree :=
  DagTree.entry 36987094 70011883529 139859132704 []

private noncomputable def p13_sub_563 : DagTree := DagTree.split p13_ent_561 139896119790 p13_ent_562

private noncomputable def p13_sub_564 : DagTree := DagTree.split p13_sub_560 139896119758 p13_sub_563

private noncomputable def p13_ent_565 : DagTree :=
  DagTree.entry 36987098 70011883525 139859132704 []

private noncomputable def p13_ent_566 : DagTree :=
  DagTree.entry 36987203 70011883648 139859132932 []

private noncomputable def p13_sub_567 : DagTree := DagTree.split p13_ent_565 139896119802 p13_ent_566

private noncomputable def p13_ent_568 : DagTree :=
  DagTree.entry 37019649 70011850752 139859132482 [(2, .toTable 1)]

private noncomputable def p13_ent_569 : DagTree :=
  DagTree.entry 37019654 70011850753 139859132488 [(2, .toTable 0)]

private noncomputable def p13_ent_570 : DagTree :=
  DagTree.entry 37019670 70011850761 139859132512 [(2, .toTable 4)]

private noncomputable def p13_sub_571 : DagTree := DagTree.split p13_ent_569 139896152142 p13_ent_570

private noncomputable def p13_sub_572 : DagTree := DagTree.split p13_ent_568 139896152131 p13_sub_571

private noncomputable def p13_sub_573 : DagTree := DagTree.split p13_sub_567 139896120135 p13_sub_572

private noncomputable def p13_sub_574 : DagTree := DagTree.split p13_sub_564 139896119798 p13_sub_573

noncomputable def p13_chunk_575 : DagTree := p13_sub_574

private noncomputable def p13_ent_576 : DagTree :=
  DagTree.entry 37019674 70011850757 139859132512 [(2, .toTable 4)]

private noncomputable def p13_ent_577 : DagTree :=
  DagTree.entry 36986973 70011949058 139859198112 []

private noncomputable def p13_sub_578 : DagTree := DagTree.split p13_ent_576 139896152186 p13_ent_577

private noncomputable def p13_ent_579 : DagTree :=
  DagTree.entry 37019662 70011916289 139859198032 [(0, .toTable 4)]

private noncomputable def p13_ent_580 : DagTree :=
  DagTree.entry 37019713 70011916288 139859198082 [(1, .toTable 1)]

private noncomputable def p13_sub_581 : DagTree := DagTree.split p13_ent_579 139896217694 p13_ent_580

private noncomputable def p13_sub_582 : DagTree := DagTree.split p13_sub_578 139896185085 p13_sub_581

private noncomputable def p13_ent_583 : DagTree :=
  DagTree.entry 37019969 70011916416 139859198466 [(3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_584 : DagTree :=
  DagTree.entry 36972189 70016045378 139863279648 []

private noncomputable def p13_sub_585 : DagTree := DagTree.split p13_ent_583 139896218435 p13_ent_584

private noncomputable def p13_ent_586 : DagTree :=
  DagTree.entry 36986887 70016045056 139863294024 [(0, .toTable 0)]

private noncomputable def p13_ent_587 : DagTree :=
  DagTree.entry 36986903 70016045064 139863294048 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_588 : DagTree :=
  DagTree.entry 36986907 70016045060 139863294048 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_589 : DagTree := DagTree.split p13_ent_587 139900280951 p13_ent_588

private noncomputable def p13_sub_590 : DagTree := DagTree.split p13_ent_586 139900280911 p13_sub_589

private noncomputable def p13_sub_591 : DagTree := DagTree.split p13_sub_585 139900251837 p13_sub_590

private noncomputable def p13_sub_592 : DagTree := DagTree.split p13_sub_582 139896217795 p13_sub_591

noncomputable def p13_chunk_593 : DagTree := p13_sub_592

noncomputable def p13_node_594 : DagTree := DagTree.split p13_chunk_575 139896152182 p13_chunk_593

noncomputable def p13_node_595 : DagTree := DagTree.split p13_node_557 139896087002 p13_node_594

noncomputable def p13_node_596 : DagTree := DagTree.split p13_node_520 139829154228 p13_node_595

noncomputable def p13_node_597 : DagTree := DagTree.split p13_node_447 139782809036 p13_node_596

noncomputable def p13_node_598 : DagTree := DagTree.split p13_node_298 139714129203 p13_node_597

private noncomputable def p13_ent_599 : DagTree :=
  DagTree.entry 36986909 70016045058 139863294048 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_600 : DagTree :=
  DagTree.entry 36987078 70016045057 139863294216 []

private noncomputable def p13_sub_601 : DagTree := DagTree.split p13_ent_599 139900280957 p13_ent_600

private noncomputable def p13_ent_602 : DagTree :=
  DagTree.entry 36987086 70016045073 139863294240 []

private noncomputable def p13_ent_603 : DagTree :=
  DagTree.entry 36987094 70016045065 139863294240 []

private noncomputable def p13_sub_604 : DagTree := DagTree.split p13_ent_602 139900281326 p13_ent_603

private noncomputable def p13_sub_605 : DagTree := DagTree.split p13_sub_601 139900281294 p13_sub_604

private noncomputable def p13_ent_606 : DagTree :=
  DagTree.entry 36987098 70016045061 139863294240 []

private noncomputable def p13_ent_607 : DagTree :=
  DagTree.entry 36986967 70016077832 139863326880 []

private noncomputable def p13_sub_608 : DagTree := DagTree.split p13_ent_606 139900281338 p13_ent_607

private noncomputable def p13_ent_609 : DagTree :=
  DagTree.entry 36986971 70016077828 139863326880 []

private noncomputable def p13_ent_610 : DagTree :=
  DagTree.entry 36986973 70016077826 139863326880 []

private noncomputable def p13_sub_611 : DagTree := DagTree.split p13_ent_609 139900313851 p13_ent_610

private noncomputable def p13_sub_612 : DagTree := DagTree.split p13_sub_608 139900313847 p13_sub_611

private noncomputable def p13_sub_613 : DagTree := DagTree.split p13_sub_605 139900281334 p13_sub_612

noncomputable def p13_chunk_614 : DagTree := p13_sub_613

private noncomputable def p13_ent_615 : DagTree :=
  DagTree.entry 37003355 70016061444 139863326880 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_616 : DagTree :=
  DagTree.entry 37003357 70016061442 139863326880 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_sub_617 : DagTree := DagTree.split p13_ent_615 139900330235 p13_ent_616

private noncomputable def p13_ent_618 : DagTree :=
  DagTree.entry 37003483 70016126980 139863392544 []

private noncomputable def p13_ent_619 : DagTree :=
  DagTree.entry 37003485 70016126978 139863392544 []

private noncomputable def p13_sub_620 : DagTree := DagTree.split p13_ent_618 139900396027 p13_ent_619

private noncomputable def p13_sub_621 : DagTree := DagTree.split p13_sub_617 139900330237 p13_sub_620

private noncomputable def p13_ent_622 : DagTree :=
  DagTree.entry 37019971 70016110720 139863392772 []

private noncomputable def p13_ent_623 : DagTree :=
  DagTree.entry 41198465 70011868224 139863328770 [(0, .toTable 2)]

private noncomputable def p13_sub_624 : DagTree := DagTree.split p13_ent_622 139900412743 p13_ent_623

private noncomputable def p13_ent_625 : DagTree :=
  DagTree.entry 41214086 70011916353 139863392520 []

private noncomputable def p13_ent_626 : DagTree :=
  DagTree.entry 41214102 70011916361 139863392544 []

private noncomputable def p13_ent_627 : DagTree :=
  DagTree.entry 41214106 70011916357 139863392544 []

private noncomputable def p13_sub_628 : DagTree := DagTree.split p13_ent_626 139904606646 p13_ent_627

private noncomputable def p13_sub_629 : DagTree := DagTree.split p13_ent_625 139904606606 p13_sub_628

private noncomputable def p13_sub_630 : DagTree := DagTree.split p13_sub_624 139904527235 p13_sub_629

private noncomputable def p13_sub_631 : DagTree := DagTree.split p13_sub_621 139900396029 p13_sub_630

noncomputable def p13_chunk_632 : DagTree := p13_sub_631

noncomputable def p13_node_633 : DagTree := DagTree.split p13_chunk_614 139900313853 p13_chunk_632

private noncomputable def p13_ent_634 : DagTree :=
  DagTree.entry 41259150 70011871313 139863392544 []

private noncomputable def p13_ent_635 : DagTree :=
  DagTree.entry 41259158 70011871305 139863392544 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41259670, opp0 := 70011871561, next0 := 139863393312, footprint := 18, threats := ⟨50331840, 532608, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 41259670, opp0 := 70011871561, next0 := 139863393312, footprint := 109, threats := ⟨209380454403, 7722847, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_636 : DagTree := DagTree.split p13_ent_634 139904651694 p13_ent_635

private noncomputable def p13_ent_637 : DagTree :=
  DagTree.entry 41264001 70011868226 139863394308 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188747649, opp0 := 70280303682, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2188747649, opp0 := 70280303682, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309699457, opp0 := 72159351874, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 309699457, opp0 := 72159351874, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p13_ent_638 : DagTree :=
  DagTree.entry 51642828 69995073539 139856978448 []

private noncomputable def p13_sub_639 : DagTree := DagTree.split p13_ent_637 139904658309 p13_ent_638

private noncomputable def p13_sub_640 : DagTree := DagTree.split p13_sub_636 139904651702 p13_sub_639

private noncomputable def p13_ent_641 : DagTree :=
  DagTree.entry 51652036 69995074051 139856988168 []

private noncomputable def p13_ent_642 : DagTree :=
  DagTree.entry 51652052 69995074059 139856988192 []

private noncomputable def p13_sub_643 : DagTree := DagTree.split p13_ent_641 139908640204 p13_ent_642

private noncomputable def p13_ent_644 : DagTree :=
  DagTree.entry 53740992 69995074049 139859077122 [(0, .toTable 4), (2, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p13_ent_645 : DagTree :=
  DagTree.entry 53748164 69995074051 139859084296 []

private noncomputable def p13_ent_646 : DagTree :=
  DagTree.entry 53757376 69995082241 139859101698 []

private noncomputable def p13_sub_647 : DagTree := DagTree.split p13_ent_645 139912832460 p13_ent_646

private noncomputable def p13_sub_648 : DagTree := DagTree.split p13_ent_644 139912818114 p13_sub_647

private noncomputable def p13_sub_649 : DagTree := DagTree.split p13_sub_643 139908640244 p13_sub_648

private noncomputable def p13_sub_650 : DagTree := DagTree.split p13_sub_640 139908621276 p13_sub_649

noncomputable def p13_chunk_651 : DagTree := p13_sub_650

private noncomputable def p13_ent_652 : DagTree :=
  DagTree.entry 53748162 69999268353 139863278596 [(1, .toTable 0), (2, .toTable 2), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_653 : DagTree :=
  DagTree.entry 53748166 69999269377 139863279624 []

private noncomputable def p13_sub_654 : DagTree := DagTree.split p13_ent_652 139917026758 p13_ent_653

private noncomputable def p13_ent_655 : DagTree :=
  DagTree.entry 53780930 69999284737 139863327748 [(1, .toTable 6)]

private noncomputable def p13_ent_656 : DagTree :=
  DagTree.entry 104079373 69944758274 139859099728 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079437, opp0 := 69944758290, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 823296, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104079437, opp0 := 69944758290, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69944758338, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 823360, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69944758338, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 7432095, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 18, threats := ⟨50331840, 524288, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 109, threats := ⟨209380454403, 7731167, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 70213193730, next0 := 140127535200, footprint := 10, threats := ⟨786624, 299584, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 70213193730, next0 := 140127535200, footprint := 117, threats := ⟨209429999619, 7955871, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_657 : DagTree := DagTree.split p13_ent_655 139917108678 p13_ent_656

private noncomputable def p13_sub_658 : DagTree := DagTree.split p13_sub_654 139917027790 p13_sub_657

private noncomputable def p13_ent_659 : DagTree :=
  DagTree.entry 104099840 69944737984 139859099905 []

private noncomputable def p13_ent_660 : DagTree :=
  DagTree.entry 104173708 69944762435 139859198224 [(5, .toTable 5)]

private noncomputable def p13_sub_661 : DagTree := DagTree.split p13_ent_659 139963199745 p13_ent_660

private noncomputable def p13_ent_662 : DagTree :=
  DagTree.entry 104177669 69944758282 139859198032 [(5, .toTable 5)]

private noncomputable def p13_ent_663 : DagTree :=
  DagTree.entry 104177685 69944758346 139859198112 [(5, .toTable 5)]

private noncomputable def p13_ent_664 : DagTree :=
  DagTree.entry 104091804 69948940355 139863294240 []

private noncomputable def p13_sub_665 : DagTree := DagTree.split p13_ent_663 139963375797 p13_ent_664

private noncomputable def p13_sub_666 : DagTree := DagTree.split p13_ent_662 139963375701 p13_sub_665

private noncomputable def p13_sub_667 : DagTree := DagTree.split p13_sub_661 139963371932 p13_sub_666

private noncomputable def p13_sub_668 : DagTree := DagTree.split p13_sub_658 139963179101 p13_sub_667

noncomputable def p13_chunk_669 : DagTree := p13_sub_668

noncomputable def p13_node_670 : DagTree := DagTree.split p13_chunk_651 139912859074 p13_chunk_669

noncomputable def p13_node_671 : DagTree := DagTree.split p13_node_633 139904606650 p13_node_670

private noncomputable def p13_ent_672 : DagTree :=
  DagTree.entry 104173724 69948956739 139863392544 [(5, .toTable 5)]

private noncomputable def p13_ent_673 : DagTree :=
  DagTree.entry 104177667 69948952640 139863392388 [(5, .toTable 5)]

private noncomputable def p13_sub_674 : DagTree := DagTree.split p13_ent_672 139967566268 p13_ent_673

private noncomputable def p13_ent_675 : DagTree :=
  DagTree.entry 104177687 69948952776 139863392544 [(5, .toTable 5)]

private noncomputable def p13_ent_676 : DagTree :=
  DagTree.entry 104177813 69948952650 139863392544 [(5, .toTable 5)]

private noncomputable def p13_sub_677 : DagTree := DagTree.split p13_ent_675 139967570231 p13_ent_676

private noncomputable def p13_sub_678 : DagTree := DagTree.split p13_sub_674 139967570055 p13_sub_677

private noncomputable def p13_ent_679 : DagTree :=
  DagTree.entry 106205378 69946859521 139863326980 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p13_ent_680 : DagTree :=
  DagTree.entry 108306435 69944758464 139863326980 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p13_sub_681 : DagTree := DagTree.split p13_ent_679 139969532358 p13_ent_680

private noncomputable def p13_ent_682 : DagTree :=
  DagTree.entry 108306455 69944824008 139863392544 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306967, opp0 := 69944824264, next0 := 139863393312, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 108306967, opp0 := 69944824264, next0 := 139863393312, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_683 : DagTree :=
  DagTree.entry 118751296 69927960577 139856973954 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118751298, opp0 := 69927964673, next0 := 139856978052, footprint := 17, threats := ⟨50331651, 532610, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 118751298, opp0 := 69927964673, next0 := 139856978052, footprint := 110, threats := ⟨209380454592, 7722845, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_684 : DagTree :=
  DagTree.entry 118792384 69930143744 139859198209 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69930143745, next0 := 139859198466, footprint := 24, threats := ⟨51118080, 790528, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69930143745, next0 := 139859198466, footprint := 103, threats := ⟨209379668163, 7464927, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69930144000, next0 := 139859198466, footprint := 24, threats := ⟨51118080, 790784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69930144000, next0 := 139859198466, footprint := 103, threats := ⟨209379668163, 7464671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934338048, next0 := 139863392514, footprint := 18, threats := ⟨50331840, 525312, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934338048, next0 := 139863392514, footprint := 109, threats := ⟨209380454403, 7730143, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 70198579200, next0 := 140127633666, footprint := 10, threats := ⟨786624, 1024, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 70198579200, next0 := 140127633666, footprint := 117, threats := ⟨209429999619, 8254431, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_685 : DagTree := DagTree.split p13_ent_683 139975725250 p13_ent_684

private noncomputable def p13_sub_686 : DagTree := DagTree.split p13_ent_682 139971698999 p13_sub_685

private noncomputable def p13_sub_687 : DagTree := DagTree.split p13_sub_681 139971633415 p13_sub_686

private noncomputable def p13_sub_688 : DagTree := DagTree.split p13_sub_678 139967570357 p13_sub_687

noncomputable def p13_chunk_689 : DagTree := p13_sub_688

private noncomputable def p13_ent_690 : DagTree :=
  DagTree.entry 118792384 69934272512 139863326977 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69934272513, next0 := 139863327234, footprint := 20, threats := ⟨50343936, 565768, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 118792640, opp0 := 69934272513, next0 := 139863327234, footprint := 107, threats := ⟨209380442307, 7689687, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934272768, next0 := 139863327234, footprint := 20, threats := ⟨50343936, 565768, 4098, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934272768, next0 := 139863327234, footprint := 107, threats := ⟨209380442307, 7689687, 794817, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934338048, next0 := 139863392514, footprint := 18, threats := ⟨50331840, 525312, 4224, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 69934338048, next0 := 139863392514, footprint := 109, threats := ⟨209380454403, 7730143, 794691, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118792385, opp0 := 70202707968, next0 := 140131762434, footprint := 6, threats := ⟨12480, 34314, 130, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 118792385, opp0 := 70202707968, next0 := 140131762434, footprint := 121, threats := ⟨209430773763, 8221141, 798785, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_691 : DagTree :=
  DagTree.entry 137146396 69911724035 139859132512 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137211932, opp0 := 69911724099, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 2883584, 129, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 137211932, opp0 := 69911724099, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 5371871, 798786, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137146460, opp0 := 69911789571, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 2883584, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 137146460, opp0 := 69911789571, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 5371871, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137146460, opp0 := 69915918339, next0 := 139863326880, footprint := 20, threats := ⟨50343936, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 137146460, opp0 := 69915918339, next0 := 139863326880, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137146460, opp0 := 70180159491, next0 := 140127568032, footprint := 12, threats := ⟨798720, 798850, 4225, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 137146460, opp0 := 70180159491, next0 := 140127568032, footprint := 115, threats := ⟨209429987523, 7456605, 794690, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_692 : DagTree := DagTree.split p13_ent_690 139982119361 p13_ent_691

private noncomputable def p13_ent_693 : DagTree :=
  DagTree.entry 171188358 69877633089 139859083528 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_694 : DagTree :=
  DagTree.entry 171188366 69877633345 139859083792 [(0, .toTable 1)]

private noncomputable def p13_sub_695 : DagTree := DagTree.split p13_ent_693 140030271886 p13_ent_694

private noncomputable def p13_sub_696 : DagTree := DagTree.split p13_sub_692 139996278908 p13_sub_695

private noncomputable def p13_ent_697 : DagTree :=
  DagTree.entry 171188878 69877633361 139859084320 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_698 : DagTree :=
  DagTree.entry 171188886 69877633353 139859084320 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_699 : DagTree := DagTree.split p13_ent_697 140030273198 p13_ent_698

private noncomputable def p13_ent_700 : DagTree :=
  DagTree.entry 171188890 69877633349 139859084320 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 6), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_701 : DagTree :=
  DagTree.entry 171188366 69877649473 139859099920 []

private noncomputable def p13_ent_702 : DagTree :=
  DagTree.entry 171204736 69877633088 139859099905 []

private noncomputable def p13_sub_703 : DagTree := DagTree.split p13_ent_701 140030288286 p13_ent_702

private noncomputable def p13_sub_704 : DagTree := DagTree.split p13_ent_700 140030273210 p13_sub_703

private noncomputable def p13_sub_705 : DagTree := DagTree.split p13_sub_699 140030273206 p13_sub_704

private noncomputable def p13_sub_706 : DagTree := DagTree.split p13_sub_696 140030272158 p13_sub_705

noncomputable def p13_chunk_707 : DagTree := p13_sub_706

noncomputable def p13_node_708 : DagTree := DagTree.split p13_chunk_689 139977990593 p13_chunk_707

private noncomputable def p13_ent_709 : DagTree :=
  DagTree.entry 171204742 69877633097 139859099920 []

private noncomputable def p13_ent_710 : DagTree :=
  DagTree.entry 171205262 69877634385 139859101728 []

private noncomputable def p13_sub_711 : DagTree := DagTree.split p13_ent_709 140030304662 p13_ent_710

private noncomputable def p13_ent_712 : DagTree :=
  DagTree.entry 171205270 69877634377 139859101728 []

private noncomputable def p13_ent_713 : DagTree :=
  DagTree.entry 171205274 69877634373 139859101728 []

private noncomputable def p13_sub_714 : DagTree := DagTree.split p13_ent_712 140030306998 p13_ent_713

private noncomputable def p13_sub_715 : DagTree := DagTree.split p13_sub_711 140030306990 p13_sub_714

private noncomputable def p13_ent_716 : DagTree :=
  DagTree.entry 171204750 69877665873 139859132704 []

private noncomputable def p13_ent_717 : DagTree :=
  DagTree.entry 171217025 69877653568 139859132674 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_718 : DagTree := DagTree.split p13_ent_716 140030337454 p13_ent_717

private noncomputable def p13_ent_719 : DagTree :=
  DagTree.entry 171221121 69877649472 139859132674 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_720 : DagTree :=
  DagTree.entry 171225092 69877645315 139859132488 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p13_ent_721 : DagTree :=
  DagTree.entry 171225108 69877645323 139859132512 [(1, .toTable 1)]

private noncomputable def p13_sub_722 : DagTree := DagTree.split p13_ent_720 140030357580 p13_ent_721

private noncomputable def p13_sub_723 : DagTree := DagTree.split p13_ent_719 140030353795 p13_sub_722

private noncomputable def p13_sub_724 : DagTree := DagTree.split p13_sub_718 140030349699 p13_sub_723

private noncomputable def p13_sub_725 : DagTree := DagTree.split p13_sub_715 140030307002 p13_sub_724

noncomputable def p13_chunk_726 : DagTree := p13_sub_725

private noncomputable def p13_ent_727 : DagTree :=
  DagTree.entry 171225236 69877645387 139859132704 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_728 : DagTree :=
  DagTree.entry 171233536 69877637312 139859132929 []

private noncomputable def p13_sub_729 : DagTree := DagTree.split p13_ent_727 140030357940 p13_ent_728

private noncomputable def p13_ent_730 : DagTree :=
  DagTree.entry 171188366 69881827393 139863277840 []

private noncomputable def p13_ent_731 : DagTree :=
  DagTree.entry 171188247 69881843720 139863294048 [(1, .toTable 2)]

private noncomputable def p13_sub_732 : DagTree := DagTree.split p13_ent_730 140034466206 p13_ent_731

private noncomputable def p13_sub_733 : DagTree := DagTree.split p13_sub_729 140030366465 p13_sub_732

private noncomputable def p13_ent_734 : DagTree :=
  DagTree.entry 171205262 69881827665 139863295008 []

private noncomputable def p13_ent_735 : DagTree :=
  DagTree.entry 171205270 69881827657 139863295008 []

private noncomputable def p13_sub_736 : DagTree := DagTree.split p13_ent_734 140034500270 p13_ent_735

private noncomputable def p13_ent_737 : DagTree :=
  DagTree.entry 171205274 69881827653 139863295008 []

private noncomputable def p13_ent_738 : DagTree :=
  DagTree.entry 171220995 69881843712 139863326788 [(1, .toTable 0)]

private noncomputable def p13_ent_739 : DagTree :=
  DagTree.entry 171220999 69881843776 139863326856 [(0, .toTable 0)]

private noncomputable def p13_sub_740 : DagTree := DagTree.split p13_ent_738 140034547783 p13_ent_739

private noncomputable def p13_sub_741 : DagTree := DagTree.split p13_ent_737 140034500282 p13_sub_740

private noncomputable def p13_sub_742 : DagTree := DagTree.split p13_sub_736 140034500278 p13_sub_741

private noncomputable def p13_sub_743 : DagTree := DagTree.split p13_sub_733 140034482295 p13_sub_742

noncomputable def p13_chunk_744 : DagTree := p13_sub_743

noncomputable def p13_node_745 : DagTree := DagTree.split p13_chunk_726 140030357620 p13_chunk_744

noncomputable def p13_node_746 : DagTree := DagTree.split p13_node_708 140030304641 p13_node_745

noncomputable def p13_node_747 : DagTree := DagTree.split p13_node_671 139967386044 p13_node_746

private noncomputable def p13_ent_748 : DagTree :=
  DagTree.entry 171221015 69881843784 139863326880 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p13_ent_749 : DagTree :=
  DagTree.entry 171221021 69881843778 139863326880 [(2, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p13_sub_750 : DagTree := DagTree.split p13_ent_748 140034547895 p13_ent_749

private noncomputable def p13_ent_751 : DagTree :=
  DagTree.entry 171225216 69881839680 139863326977 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_752 : DagTree :=
  DagTree.entry 171221143 69881909320 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_753 : DagTree := DagTree.split p13_ent_751 140034552193 p13_ent_752

private noncomputable def p13_sub_754 : DagTree := DagTree.split p13_sub_750 140034547901 p13_sub_753

private noncomputable def p13_ent_755 : DagTree :=
  DagTree.entry 171221149 69881909314 139863392544 []

private noncomputable def p13_ent_756 : DagTree :=
  DagTree.entry 171254427 69881876804 139863393312 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_757 : DagTree := DagTree.split p13_ent_755 140034613693 p13_ent_756

private noncomputable def p13_ent_758 : DagTree :=
  DagTree.entry 171270806 69881860425 139863393312 [(4, .toTable 1)]

private noncomputable def p13_ent_759 : DagTree :=
  DagTree.entry 171282574 69881847889 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_760 : DagTree := DagTree.split p13_ent_758 140034664118 p13_ent_759

private noncomputable def p13_sub_761 : DagTree := DagTree.split p13_sub_757 140034647739 p13_sub_760

private noncomputable def p13_sub_762 : DagTree := DagTree.split p13_sub_754 140034613687 p13_sub_761

noncomputable def p13_chunk_763 : DagTree := p13_sub_762

private noncomputable def p13_ent_764 : DagTree :=
  DagTree.entry 171282582 69881847881 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_765 : DagTree :=
  DagTree.entry 175384218 69877682501 139863328800 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69877748037, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614337690, opp0 := 69877748037, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_766 : DagTree := DagTree.split p13_ent_764 140034675126 p13_ent_765

private noncomputable def p13_ent_767 : DagTree :=
  DagTree.entry 175399066 69877666117 139863327264 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 70146101573, next0 := 277570716192, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 70146101573, next0 := 277570716192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_768 : DagTree :=
  DagTree.entry 175399574 69877667145 139863328800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146102601, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146102601, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_769 : DagTree := DagTree.split p13_ent_767 140038726330 p13_ent_768

private noncomputable def p13_sub_770 : DagTree := DagTree.split p13_sub_766 140038713018 p13_sub_769

private noncomputable def p13_ent_771 : DagTree :=
  DagTree.entry 175399574 69877731657 139863393312 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146167113, next0 := 277570782240, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146167113, next0 := 277570782240, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_772 : DagTree :=
  DagTree.entry 175448718 69877682513 139863393312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69877683537, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 69877683537, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 70146117969, next0 := 277570782240, footprint := 66, threats := ⟨206158430400, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 137614402190, opp0 := 70146117969, next0 := 277570782240, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_773 : DagTree := DagTree.split p13_ent_771 140038792886 p13_ent_772

private noncomputable def p13_ent_774 : DagTree :=
  DagTree.entry 185860300 69860856067 139856978448 [(2, .toTable 3)]

private noncomputable def p13_ent_775 : DagTree :=
  DagTree.entry 187957442 69860864257 139859083780 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_776 : DagTree :=
  DagTree.entry 187957450 69860864261 139859083792 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_777 : DagTree := DagTree.split p13_ent_775 140047041222 p13_ent_776

private noncomputable def p13_sub_778 : DagTree := DagTree.split p13_ent_774 140042838748 p13_sub_777

private noncomputable def p13_sub_779 : DagTree := DagTree.split p13_sub_773 140038842030 p13_sub_778

private noncomputable def p13_sub_780 : DagTree := DagTree.split p13_sub_770 140038728374 p13_sub_779

noncomputable def p13_chunk_781 : DagTree := p13_sub_780

noncomputable def p13_node_782 : DagTree := DagTree.split p13_chunk_763 140034675118 p13_chunk_781

private noncomputable def p13_ent_783 : DagTree :=
  DagTree.entry 187957452 69860864259 139859083792 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_784 : DagTree :=
  DagTree.entry 187957962 69860864277 139859084320 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_785 : DagTree := DagTree.split p13_ent_783 140047041244 p13_ent_784

private noncomputable def p13_ent_786 : DagTree :=
  DagTree.entry 187957964 69860864275 139859084320 [(1, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_787 : DagTree :=
  DagTree.entry 187957972 69860864267 139859084320 [(1, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_788 : DagTree := DagTree.split p13_ent_786 140047042284 p13_ent_787

private noncomputable def p13_sub_789 : DagTree := DagTree.split p13_sub_785 140047042282 p13_sub_788

private noncomputable def p13_ent_790 : DagTree :=
  DagTree.entry 187973826 69860864769 139859100676 [(4, .toTable 1)]

private noncomputable def p13_ent_791 : DagTree :=
  DagTree.entry 187973834 69860864773 139859100688 [(4, .toTable 1)]

private noncomputable def p13_sub_792 : DagTree := DagTree.split p13_ent_790 140047074502 p13_ent_791

private noncomputable def p13_ent_793 : DagTree :=
  DagTree.entry 187973836 69860864771 139859100688 [(4, .toTable 2)]

private noncomputable def p13_ent_794 : DagTree :=
  DagTree.entry 187974346 69860865301 139859101728 []

private noncomputable def p13_ent_795 : DagTree :=
  DagTree.entry 187974348 69860865299 139859101728 []

private noncomputable def p13_sub_796 : DagTree := DagTree.split p13_ent_794 140047076074 p13_ent_795

private noncomputable def p13_sub_797 : DagTree := DagTree.split p13_ent_793 140047074524 p13_sub_796

private noncomputable def p13_sub_798 : DagTree := DagTree.split p13_sub_792 140047074522 p13_sub_797

private noncomputable def p13_sub_799 : DagTree := DagTree.split p13_sub_789 140047042292 p13_sub_798

noncomputable def p13_chunk_800 : DagTree := p13_sub_799

private noncomputable def p13_ent_801 : DagTree :=
  DagTree.entry 187974356 69860865291 139859101728 []

private noncomputable def p13_ent_802 : DagTree :=
  DagTree.entry 187974082 69860897285 139859133448 [(4, .toTable 3)]

private noncomputable def p13_sub_803 : DagTree := DagTree.split p13_ent_801 140047076084 p13_ent_802

private noncomputable def p13_ent_804 : DagTree :=
  DagTree.entry 187990210 69860880641 139859132932 []

private noncomputable def p13_ent_805 : DagTree :=
  DagTree.entry 187990218 69860880645 139859132944 []

private noncomputable def p13_sub_806 : DagTree := DagTree.split p13_ent_804 140047123142 p13_ent_805

private noncomputable def p13_sub_807 : DagTree := DagTree.split p13_sub_803 140047107530 p13_sub_806

private noncomputable def p13_ent_808 : DagTree :=
  DagTree.entry 187990220 69860880643 139859132944 []

private noncomputable def p13_ent_809 : DagTree :=
  DagTree.entry 187957446 69865058561 139863278088 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_810 : DagTree := DagTree.split p13_ent_808 140047123164 p13_ent_809

private noncomputable def p13_ent_811 : DagTree :=
  DagTree.entry 187957462 69865058569 139863278112 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_812 : DagTree :=
  DagTree.entry 187957466 69865058565 139863278112 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_813 : DagTree :=
  DagTree.entry 187973830 69865059073 139863294984 [(4, .toTable 1)]

private noncomputable def p13_sub_814 : DagTree := DagTree.split p13_ent_812 140051235578 p13_ent_813

private noncomputable def p13_sub_815 : DagTree := DagTree.split p13_ent_811 140051235574 p13_sub_814

private noncomputable def p13_sub_816 : DagTree := DagTree.split p13_sub_810 140051235534 p13_sub_815

private noncomputable def p13_sub_817 : DagTree := DagTree.split p13_sub_807 140047123162 p13_sub_816

noncomputable def p13_chunk_818 : DagTree := p13_sub_817

noncomputable def p13_node_819 : DagTree := DagTree.split p13_chunk_800 140047076076 p13_chunk_818

noncomputable def p13_node_820 : DagTree := DagTree.split p13_node_782 140047041242 p13_node_819

private noncomputable def p13_ent_821 : DagTree :=
  DagTree.entry 187973846 69865059081 139863295008 [(4, .toTable 2)]

private noncomputable def p13_ent_822 : DagTree :=
  DagTree.entry 187973850 69865059077 139863295008 [(4, .toTable 1)]

private noncomputable def p13_sub_823 : DagTree := DagTree.split p13_ent_821 140051268854 p13_ent_822

private noncomputable def p13_ent_824 : DagTree :=
  DagTree.entry 187974346 69865058581 139863295008 []

private noncomputable def p13_ent_825 : DagTree :=
  DagTree.entry 187990214 69865074945 139863327240 []

private noncomputable def p13_sub_826 : DagTree := DagTree.split p13_ent_824 140051269354 p13_ent_825

private noncomputable def p13_sub_827 : DagTree := DagTree.split p13_sub_823 140051268858 p13_sub_826

private noncomputable def p13_ent_828 : DagTree :=
  DagTree.entry 187990230 69865074953 139863327264 []

private noncomputable def p13_ent_829 : DagTree :=
  DagTree.entry 187990234 69865074949 139863327264 []

private noncomputable def p13_sub_830 : DagTree := DagTree.split p13_ent_828 140051317494 p13_ent_829

private noncomputable def p13_ent_831 : DagTree :=
  DagTree.entry 188072386 69865059853 139863394320 [(4, .toTable 5)]

private noncomputable def p13_ent_832 : DagTree :=
  DagTree.entry 192168386 69860898309 139863328776 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129333765, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129333765, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_833 : DagTree :=
  DagTree.entry 236191809 69810532352 139856986242 [(4, .toTable 2)]

private noncomputable def p13_sub_834 : DagTree := DagTree.split p13_ent_832 140055497162 p13_ent_833

private noncomputable def p13_sub_835 : DagTree := DagTree.split p13_ent_831 140051466706 p13_sub_834

private noncomputable def p13_sub_836 : DagTree := DagTree.split p13_sub_830 140051317498 p13_sub_835

private noncomputable def p13_sub_837 : DagTree := DagTree.split p13_sub_827 140051317454 p13_sub_836

noncomputable def p13_chunk_838 : DagTree := p13_sub_837

private noncomputable def p13_ent_839 : DagTree :=
  DagTree.entry 238293504 69810520512 139859076097 [(4, .toTable 2)]

private noncomputable def p13_ent_840 : DagTree :=
  DagTree.entry 238293016 69810528263 139859083360 [(4, .toTable 2)]

private noncomputable def p13_sub_841 : DagTree := DagTree.split p13_ent_839 140097369601 p13_ent_840

private noncomputable def p13_ent_842 : DagTree :=
  DagTree.entry 238325900 69810610243 139859198224 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_843 : DagTree :=
  DagTree.entry 238329857 69810606144 139859198082 [(4, .toTable 1)]

private noncomputable def p13_sub_844 : DagTree := DagTree.split p13_ent_842 140097524124 p13_ent_843

private noncomputable def p13_sub_845 : DagTree := DagTree.split p13_sub_841 140097376376 p13_sub_844

private noncomputable def p13_ent_846 : DagTree :=
  DagTree.entry 238329877 69810606154 139859198112 [(4, .toTable 5)]

private noncomputable def p13_ent_847 : DagTree :=
  DagTree.entry 238293148 69814722883 139863278112 [(4, .toTable 1)]

private noncomputable def p13_sub_848 : DagTree := DagTree.split p13_ent_846 140097527989 p13_ent_847

private noncomputable def p13_ent_849 : DagTree :=
  DagTree.entry 238293644 69814722883 139863278608 [(4, .toTable 0)]

private noncomputable def p13_ent_850 : DagTree :=
  DagTree.entry 238293660 69814723907 139863279648 [(4, .toTable 6)]

private noncomputable def p13_ent_851 : DagTree :=
  DagTree.entry 238294668 69814722899 139863279648 [(4, .toTable 6)]

private noncomputable def p13_sub_852 : DagTree := DagTree.split p13_ent_850 140101573308 p13_ent_851

private noncomputable def p13_sub_853 : DagTree := DagTree.split p13_ent_849 140101572252 p13_sub_852

private noncomputable def p13_sub_854 : DagTree := DagTree.split p13_sub_848 140101571260 p13_sub_853

private noncomputable def p13_sub_855 : DagTree := DagTree.split p13_sub_845 140097527939 p13_sub_854

noncomputable def p13_chunk_856 : DagTree := p13_sub_855

noncomputable def p13_node_857 : DagTree := DagTree.split p13_chunk_838 140093178051 p13_chunk_856

private noncomputable def p13_ent_858 : DagTree :=
  DagTree.entry 238294676 69814722891 139863279648 [(4, .toTable 6)]

private noncomputable def p13_ent_859 : DagTree :=
  DagTree.entry 238294680 69814722887 139863279648 [(4, .toTable 5)]

private noncomputable def p13_sub_860 : DagTree := DagTree.split p13_ent_858 140101574324 p13_ent_859

private noncomputable def p13_ent_861 : DagTree :=
  DagTree.entry 238293148 69814739011 139863294240 [(4, .toTable 2)]

private noncomputable def p13_ent_862 : DagTree :=
  DagTree.entry 238325916 69814804547 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_863 : DagTree := DagTree.split p13_ent_861 140101587388 p13_ent_862

private noncomputable def p13_sub_864 : DagTree := DagTree.split p13_sub_860 140101574328 p13_sub_863

private noncomputable def p13_ent_865 : DagTree :=
  DagTree.entry 238329859 69814800448 139863392388 [(4, .toTable 1)]

private noncomputable def p13_ent_866 : DagTree :=
  DagTree.entry 238329879 69814800584 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_867 : DagTree := DagTree.split p13_ent_865 140101722247 p13_ent_866

private noncomputable def p13_ent_868 : DagTree :=
  DagTree.entry 238330005 69814800458 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_869 : DagTree :=
  DagTree.entry 238342168 69814788103 139863392352 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_870 : DagTree :=
  DagTree.entry 242520088 69810610183 139863392352 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_871 : DagTree := DagTree.split p13_ent_869 140101734520 p13_ent_870

private noncomputable def p13_sub_872 : DagTree := DagTree.split p13_ent_868 140101722549 p13_sub_871

private noncomputable def p13_sub_873 : DagTree := DagTree.split p13_sub_867 140101722423 p13_sub_872

private noncomputable def p13_sub_874 : DagTree := DagTree.split p13_sub_864 140101718460 p13_sub_873

noncomputable def p13_chunk_875 : DagTree := p13_sub_874

private noncomputable def p13_ent_876 : DagTree :=
  DagTree.entry 242520204 69810610259 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_877 : DagTree :=
  DagTree.entry 242520212 69810610251 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_878 : DagTree := DagTree.split p13_ent_876 140105912748 p13_ent_877

private noncomputable def p13_ent_879 : DagTree :=
  DagTree.entry 242520216 69810610247 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_ent_880 : DagTree :=
  DagTree.entry 242524181 69810606282 139863392544 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p13_sub_881 : DagTree := DagTree.split p13_ent_879 140105912760 p13_ent_880

private noncomputable def p13_sub_882 : DagTree := DagTree.split p13_sub_878 140105912756 p13_sub_881

private noncomputable def p13_ent_883 : DagTree :=
  DagTree.entry 36986958 70280286209 140127535248 [(0, .toTable 1)]

private noncomputable def p13_ent_884 : DagTree :=
  DagTree.entry 36987086 70280286225 140127535392 [(1, .toTable 2)]

private noncomputable def p13_sub_885 : DagTree := DagTree.split p13_ent_883 140164522206 p13_ent_884

private noncomputable def p13_ent_886 : DagTree :=
  DagTree.entry 36987098 70280286213 140127535392 [(1, .toTable 2)]

private noncomputable def p13_ent_887 : DagTree :=
  DagTree.entry 36986973 70280318978 140127568032 []

private noncomputable def p13_ent_888 : DagTree :=
  DagTree.entry 37019854 70280286481 140127568416 []

private noncomputable def p13_sub_889 : DagTree := DagTree.split p13_ent_887 140164555005 p13_ent_888

private noncomputable def p13_sub_890 : DagTree := DagTree.split p13_ent_886 140164522490 p13_sub_889

private noncomputable def p13_sub_891 : DagTree := DagTree.split p13_sub_885 140164522478 p13_sub_890

private noncomputable def p13_sub_892 : DagTree := DagTree.split p13_sub_882 140105916725 p13_sub_891

noncomputable def p13_chunk_893 : DagTree := p13_sub_892

noncomputable def p13_node_894 : DagTree := DagTree.split p13_chunk_875 140105912440 p13_chunk_893

noncomputable def p13_node_895 : DagTree := DagTree.split p13_node_857 140101574316 p13_node_894

noncomputable def p13_node_896 : DagTree := DagTree.split p13_node_820 140051268814 p13_node_895

noncomputable def p13_node_897 : DagTree := DagTree.split p13_node_747 140034547855 p13_node_896

private noncomputable def p13_ent_898 : DagTree :=
  DagTree.entry 37019866 70280286469 140127568416 []

private noncomputable def p13_ent_899 : DagTree :=
  DagTree.entry 37019971 70280351872 140127633924 []

private noncomputable def p13_sub_900 : DagTree := DagTree.split p13_ent_898 140164588282 p13_ent_899

private noncomputable def p13_ent_901 : DagTree :=
  DagTree.entry 36986967 70284480520 140131729568 []

private noncomputable def p13_ent_902 : DagTree :=
  DagTree.entry 36986971 70284480516 140131729568 []

private noncomputable def p13_sub_903 : DagTree := DagTree.split p13_ent_901 140168716535 p13_ent_902

private noncomputable def p13_sub_904 : DagTree := DagTree.split p13_sub_900 140164653895 p13_sub_903

private noncomputable def p13_ent_905 : DagTree :=
  DagTree.entry 36986973 70284480514 140131729568 []

private noncomputable def p13_ent_906 : DagTree :=
  DagTree.entry 37003483 70284496900 140131762464 []

private noncomputable def p13_sub_907 : DagTree := DagTree.split p13_ent_905 140168716541 p13_ent_906

private noncomputable def p13_ent_908 : DagTree :=
  DagTree.entry 37003485 70284496898 140131762464 []

private noncomputable def p13_ent_909 : DagTree :=
  DagTree.entry 41181262 70280318977 140131762320 [(0, .toTable 6)]

private noncomputable def p13_sub_910 : DagTree := DagTree.split p13_ent_908 140168765949 p13_ent_909

private noncomputable def p13_sub_911 : DagTree := DagTree.split p13_sub_907 140168765947 p13_sub_910

private noncomputable def p13_sub_912 : DagTree := DagTree.split p13_sub_904 140168716539 p13_sub_911

noncomputable def p13_chunk_913 : DagTree := p13_sub_912

private noncomputable def p13_ent_914 : DagTree :=
  DagTree.entry 41214042 70280351749 140131827872 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41214170, opp0 := 72427835397, next0 := 142279311648, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41214170, opp0 := 72427835397, next0 := 142279311648, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_915 : DagTree :=
  DagTree.entry 41214146 70280351745 140131827972 [(1, .toTable 1)]

private noncomputable def p13_sub_916 : DagTree := DagTree.split p13_ent_914 140173041914 p13_ent_915

private noncomputable def p13_ent_917 : DagTree :=
  DagTree.entry 41214658 70280352001 140131828740 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188698306, opp0 := 70280353025, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2188698306, opp0 := 70280353025, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_918 : DagTree :=
  DagTree.entry 41246806 70280318985 140131827872 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_919 : DagTree := DagTree.split p13_ent_917 140173043398 p13_ent_918

private noncomputable def p13_sub_920 : DagTree := DagTree.split p13_sub_916 140173042118 p13_sub_919

private noncomputable def p13_ent_921 : DagTree :=
  DagTree.entry 41246810 70280318981 140131827872 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_922 : DagTree :=
  DagTree.entry 53749184 70263509505 140127520770 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57943488, opp0 := 72410993153, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57943488, opp0 := 72410993153, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p13_sub_923 : DagTree := DagTree.split p13_ent_921 140173074682 p13_ent_922

private noncomputable def p13_ent_924 : DagTree :=
  DagTree.entry 53749188 70263509507 140127520776 []

private noncomputable def p13_ent_925 : DagTree :=
  DagTree.entry 53749186 70267703809 140131715076 [(5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_ent_926 : DagTree :=
  DagTree.entry 104177685 70213193738 140127633504 [(5, .toTable 5)]

private noncomputable def p13_sub_927 : DagTree := DagTree.split p13_ent_925 140185464262 p13_ent_926

private noncomputable def p13_sub_928 : DagTree := DagTree.split p13_ent_924 140181269964 p13_sub_927

private noncomputable def p13_sub_929 : DagTree := DagTree.split p13_sub_923 140181269954 p13_sub_928

private noncomputable def p13_sub_930 : DagTree := DagTree.split p13_sub_920 140173074678 p13_sub_929

noncomputable def p13_chunk_931 : DagTree := p13_sub_930

noncomputable def p13_node_932 : DagTree := DagTree.split p13_chunk_913 140172943582 p13_chunk_931

private noncomputable def p13_ent_933 : DagTree :=
  DagTree.entry 171188366 70146068545 140127518992 []

private noncomputable def p13_ent_934 : DagTree :=
  DagTree.entry 171188614 70146068545 140127519240 []

private noncomputable def p13_sub_935 : DagTree := DagTree.split p13_ent_933 140298707358 p13_ent_934

private noncomputable def p13_ent_936 : DagTree :=
  DagTree.entry 171189910 70146068809 140127520800 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2318673558, opp0 := 70150263113, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2318673558, opp0 := 70150263113, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384214, opp0 := 72293552457, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384214, opp0 := 72293552457, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p13_ent_937 : DagTree :=
  DagTree.entry 171237526 70146068809 140127568416 []

private noncomputable def p13_sub_938 : DagTree := DagTree.split p13_ent_936 140298710710 p13_ent_937

private noncomputable def p13_sub_939 : DagTree := DagTree.split p13_sub_935 140298707854 p13_sub_938

private noncomputable def p13_ent_940 : DagTree :=
  DagTree.entry 171237530 70146068805 140127568416 []

private noncomputable def p13_ent_941 : DagTree :=
  DagTree.entry 171221143 70150279240 140131762464 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_942 : DagTree := DagTree.split p13_ent_940 140298805946 p13_ent_941

private noncomputable def p13_ent_943 : DagTree :=
  DagTree.entry 171221149 70150279234 140131762464 []

private noncomputable def p13_ent_944 : DagTree :=
  DagTree.entry 171255451 70150312260 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_945 : DagTree :=
  DagTree.entry 171271830 70150295881 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_946 : DagTree := DagTree.split p13_ent_944 140303085243 p13_ent_945

private noncomputable def p13_sub_947 : DagTree := DagTree.split p13_ent_943 140302983613 p13_sub_946

private noncomputable def p13_sub_948 : DagTree := DagTree.split p13_sub_942 140302983607 p13_sub_947

private noncomputable def p13_sub_949 : DagTree := DagTree.split p13_sub_939 140298805942 p13_sub_948

noncomputable def p13_chunk_950 : DagTree := p13_sub_949

private noncomputable def p13_ent_951 : DagTree :=
  DagTree.entry 175383182 70146068817 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2322866830, opp0 := 70146069841, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2322866830, opp0 := 70146069841, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384206, opp0 := 72293552465, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384206, opp0 := 72293552465, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_952 : DagTree :=
  DagTree.entry 175449742 70146117969 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_953 : DagTree := DagTree.split p13_ent_951 140307097262 p13_ent_952

private noncomputable def p13_ent_954 : DagTree :=
  DagTree.entry 175464462 70146101329 140131827872 [(5, .toTable 1), (6, .toTable 5)]

private noncomputable def p13_ent_955 : DagTree :=
  DagTree.entry 187957962 70129299717 140127519760 [(0, .toTable 3), (1, .toTable 0), (3, .toTable 0), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p13_sub_956 : DagTree := DagTree.split p13_ent_954 140307292334 p13_ent_955

private noncomputable def p13_sub_957 : DagTree := DagTree.split p13_sub_953 140307279534 p13_sub_956

private noncomputable def p13_ent_958 : DagTree :=
  DagTree.entry 187957978 70129300741 140127520800 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335441626, opp0 := 70133495045, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335441626, opp0 := 70133495045, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152282, opp0 := 72276784389, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152282, opp0 := 72276784389, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p13_ent_959 : DagTree :=
  DagTree.entry 187974850 70129300225 140127537156 [(2, .toTable 3)]

private noncomputable def p13_sub_960 : DagTree := DagTree.split p13_ent_958 140315478778 p13_ent_959

private noncomputable def p13_ent_961 : DagTree :=
  DagTree.entry 187974858 70129300229 140127537168 [(2, .toTable 0)]

private noncomputable def p13_ent_962 : DagTree :=
  DagTree.entry 187974874 70129332997 140127569952 [(2, .toTable 3), (3, .toTable 2), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p13_ent_963 : DagTree :=
  DagTree.entry 188006604 70129300227 140127568912 [(1, .toTable 3)]

private noncomputable def p13_sub_964 : DagTree := DagTree.split p13_ent_962 140315544826 p13_ent_963

private noncomputable def p13_sub_965 : DagTree := DagTree.split p13_ent_961 140315512026 p13_sub_964

private noncomputable def p13_sub_966 : DagTree := DagTree.split p13_sub_960 140315512006 p13_sub_965

private noncomputable def p13_sub_967 : DagTree := DagTree.split p13_sub_957 140315477722 p13_sub_966

noncomputable def p13_chunk_968 : DagTree := p13_sub_967

noncomputable def p13_node_969 : DagTree := DagTree.split p13_chunk_950 140303101622 p13_chunk_968

noncomputable def p13_node_970 : DagTree := DagTree.split p13_node_932 140231811189 p13_node_969

private noncomputable def p13_ent_971 : DagTree :=
  DagTree.entry 187957454 70133494017 140131713552 [(0, .toTable 1)]

private noncomputable def p13_ent_972 : DagTree :=
  DagTree.entry 187957966 70133494033 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335441614, opp0 := 70133495057, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66576, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335441614, opp0 := 70133495057, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188879, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_sub_973 : DagTree := DagTree.split p13_ent_971 140319671006 p13_ent_972

private noncomputable def p13_ent_974 : DagTree :=
  DagTree.entry 187957974 70133494025 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335441622, opp0 := 70133495049, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335441622, opp0 := 70133495049, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_975 : DagTree :=
  DagTree.entry 187957978 70133494021 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335441626, opp0 := 70133495045, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335441626, opp0 := 70133495045, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p13_sub_976 : DagTree := DagTree.split p13_ent_974 140319672054 p13_ent_975

private noncomputable def p13_sub_977 : DagTree := DagTree.split p13_sub_973 140319672046 p13_sub_976

private noncomputable def p13_ent_978 : DagTree :=
  DagTree.entry 187974854 70133494529 140131731464 [(2, .toTable 0)]

private noncomputable def p13_ent_979 : DagTree :=
  DagTree.entry 187974874 70133494533 140131731488 [(2, .toTable 2)]

private noncomputable def p13_sub_980 : DagTree := DagTree.split p13_ent_978 140319706318 p13_ent_979

private noncomputable def p13_ent_981 : DagTree :=
  DagTree.entry 187974862 70133527297 140131764240 [(0, .toTable 2)]

private noncomputable def p13_ent_982 : DagTree :=
  DagTree.entry 188006614 70133494537 140131763232 [(1, .toTable 2)]

private noncomputable def p13_ent_983 : DagTree :=
  DagTree.entry 188040398 70133527313 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_984 : DagTree := DagTree.split p13_ent_982 140319769846 p13_ent_983

private noncomputable def p13_sub_985 : DagTree := DagTree.split p13_ent_981 140319739102 p13_sub_984

private noncomputable def p13_sub_986 : DagTree := DagTree.split p13_sub_980 140319706362 p13_sub_985

private noncomputable def p13_sub_987 : DagTree := DagTree.split p13_sub_977 140319672058 p13_sub_986

noncomputable def p13_chunk_988 : DagTree := p13_sub_987

private noncomputable def p13_ent_989 : DagTree :=
  DagTree.entry 188040410 70133527301 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_990 : DagTree :=
  DagTree.entry 188072150 70133495561 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_991 : DagTree := DagTree.split p13_ent_989 140319870202 p13_ent_990

private noncomputable def p13_ent_992 : DagTree :=
  DagTree.entry 192151746 70129299713 140131713540 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105218, opp0 := 70129299717, next0 := 277570667016, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 137631105218, opp0 := 70129299717, next0 := 277570667016, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (2, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_993 : DagTree :=
  DagTree.entry 192151756 70129299715 140131713552 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_994 : DagTree := DagTree.split p13_ent_992 140323865286 p13_ent_993

private noncomputable def p13_sub_995 : DagTree := DagTree.split p13_sub_991 140319901942 p13_sub_994

private noncomputable def p13_ent_996 : DagTree :=
  DagTree.entry 192151772 70129300227 140131714080 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105244, opp0 := 70129301251, next0 := 277570668576, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 137631105244, opp0 := 70129301251, next0 := 277570668576, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152796, opp0 := 72276783875, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152796, opp0 := 72276783875, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_997 : DagTree :=
  DagTree.entry 192152266 70129299733 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339635914, opp0 := 70129300757, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339635914, opp0 := 70129300757, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_sub_998 : DagTree := DagTree.split p13_ent_996 140323865852 p13_ent_997

private noncomputable def p13_ent_999 : DagTree :=
  DagTree.entry 192152268 70129299731 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339635916, opp0 := 70129300755, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339635916, opp0 := 70129300755, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153292, opp0 := 72276783379, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153292, opp0 := 72276783379, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_1000 : DagTree :=
  DagTree.entry 192152276 70129299723 140131714080 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339635924, opp0 := 70129300747, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339635924, opp0 := 70129300747, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153300, opp0 := 72276783371, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153300, opp0 := 72276783371, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_1001 : DagTree :=
  DagTree.entry 192152770 70129300225 140131715076 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339636418, opp0 := 70129300229, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339636418, opp0 := 70129300229, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152774, opp0 := 72276783873, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152774, opp0 := 72276783873, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p13_sub_1002 : DagTree := DagTree.split p13_ent_1000 140323866356 p13_ent_1001

private noncomputable def p13_sub_1003 : DagTree := DagTree.split p13_ent_999 140323866348 p13_sub_1002

private noncomputable def p13_sub_1004 : DagTree := DagTree.split p13_sub_998 140323866346 p13_sub_1003

private noncomputable def p13_sub_1005 : DagTree := DagTree.split p13_sub_995 140323865308 p13_sub_1004

noncomputable def p13_chunk_1006 : DagTree := p13_sub_1005

noncomputable def p13_node_1007 : DagTree := DagTree.split p13_chunk_988 140319870190 p13_chunk_1006

private noncomputable def p13_ent_1008 : DagTree :=
  DagTree.entry 192168386 70129332741 140131763208 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129333765, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129333765, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129398277, next0 := 277570782216, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 137631121858, opp0 := 70129398277, next0 := 277570782216, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 1)]

private noncomputable def p13_ent_1009 : DagTree :=
  DagTree.entry 192169154 70129332993 140131764228 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631122626, opp0 := 70129332997, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631122626, opp0 := 70129332997, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631122626, opp0 := 70129398529, next0 := 277570783236, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 137631122626, opp0 := 70129398529, next0 := 277570783236, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 2)]

private noncomputable def p13_sub_1010 : DagTree := DagTree.split p13_ent_1008 140323931594 p13_ent_1009

private noncomputable def p13_ent_1011 : DagTree :=
  DagTree.entry 192184514 70129316097 140131762692 []

private noncomputable def p13_ent_1012 : DagTree :=
  DagTree.entry 192184524 70129316099 140131762704 []

private noncomputable def p13_sub_1013 : DagTree := DagTree.split p13_ent_1011 140323947206 p13_ent_1012

private noncomputable def p13_sub_1014 : DagTree := DagTree.split p13_sub_1010 140323933382 p13_sub_1013

private noncomputable def p13_ent_1015 : DagTree :=
  DagTree.entry 192184540 70129316611 140131763232 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631138012, opp0 := 70129317635, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631138012, opp0 := 70129317635, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_1016 : DagTree :=
  DagTree.entry 192200908 70129301251 140131764240 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631154380, opp0 := 70129301267, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631154380, opp0 := 70129301267, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631154380, opp0 := 70129366787, next0 := 277570783248, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 137631154380, opp0 := 70129366787, next0 := 277570783248, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_1017 : DagTree := DagTree.split p13_ent_1015 140323947772 p13_ent_1016

private noncomputable def p13_ent_1018 : DagTree :=
  DagTree.entry 192169178 70129398533 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_1019 : DagTree :=
  DagTree.entry 236208193 70078967808 140125438082 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208321, opp0 := 70078967810, next0 := 140125438212, footprint := 3, threats := ⟨195, 10, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 1) ({ w := 7, h := 5, mine0 := 236208321, opp0 := 70078967810, next0 := 140125438212, footprint := 124, threats := ⟨209430786048, 8255445, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208195, opp0 := 70079000576, next0 := 140125470852, footprint := 5, threats := ⟨12291, 2, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 236208195, opp0 := 70079000576, next0 := 140125470852, footprint := 122, threats := ⟨209430773952, 8255453, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208195, opp0 := 70081064960, next0 := 140127535236, footprint := 9, threats := ⟨786435, 266242, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 236208195, opp0 := 70081064960, next0 := 140127535236, footprint := 118, threats := ⟨209429999808, 7989213, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208195, opp0 := 207517921280, next0 := 277564391556, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 236208195, opp0 := 207517921280, next0 := 277564391556, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_1020 : DagTree :=
  DagTree.entry 235687943 70081617984 140127568008 [(0, .toTable 0)]

private noncomputable def p13_sub_1021 : DagTree := DagTree.split p13_ent_1019 140361646275 p13_ent_1020

private noncomputable def p13_sub_1022 : DagTree := DagTree.split p13_ent_1018 140323998970 p13_sub_1021

private noncomputable def p13_sub_1023 : DagTree := DagTree.split p13_sub_1017 140323965148 p13_sub_1022

private noncomputable def p13_sub_1024 : DagTree := DagTree.split p13_sub_1014 140323947228 p13_sub_1023

noncomputable def p13_chunk_1025 : DagTree := p13_sub_1024

private noncomputable def p13_ent_1026 : DagTree :=
  DagTree.entry 235687959 70081617992 140127568032 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (3, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p13_ent_1027 : DagTree :=
  DagTree.entry 235688087 70081683528 140127633696 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_1028 : DagTree := DagTree.split p13_ent_1026 140363255991 p13_ent_1027

private noncomputable def p13_ent_1029 : DagTree :=
  DagTree.entry 238288962 70078955649 140127506692 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238289218, opp0 := 70078955653, next0 := 140127506952, footprint := 12, threats := ⟨798720, 266248, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 238289218, opp0 := 70078955653, next0 := 140127506952, footprint := 115, threats := ⟨209429987523, 7989207, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238288966, opp0 := 70078955905, next0 := 140127506952, footprint := 12, threats := ⟨798720, 266248, 129, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 238288966, opp0 := 70078955905, next0 := 140127506952, footprint := 115, threats := ⟨209429987523, 7989207, 798786, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238288966, opp0 := 70083149953, next0 := 140131701000, footprint := 6, threats := ⟨12480, 1024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 238288966, opp0 := 70083149953, next0 := 140131701000, footprint := 121, threats := ⟨209430773763, 8254431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p13_ent_1030 : DagTree :=
  DagTree.entry 238301696 70078955968 140127519745 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242496000, opp0 := 70078956992, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 242496000, opp0 := 70078956992, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238302720, opp0 := 70083150272, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 238302720, opp0 := 70083150272, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p13_sub_1031 : DagTree := DagTree.split p13_ent_1029 140365795654 p13_ent_1030

private noncomputable def p13_sub_1032 : DagTree := DagTree.split p13_sub_1028 140363321783 p13_sub_1031

private noncomputable def p13_ent_1033 : DagTree :=
  DagTree.entry 238309400 70078963719 140127535200 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238309528, opp0 := 70078963783, next0 := 140127535392, footprint := 10, threats := ⟨786624, 262146, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 238309528, opp0 := 70078963783, next0 := 140127535392, footprint := 117, threats := ⟨209429999619, 7993309, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (3, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_1034 : DagTree :=
  DagTree.entry 238329985 70079041600 140127633666 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_1035 : DagTree := DagTree.split p13_ent_1033 140365844600 p13_ent_1034

private noncomputable def p13_ent_1036 : DagTree :=
  DagTree.entry 235688087 70085812296 140131762464 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_1037 : DagTree :=
  DagTree.entry 238293660 70083158339 140131714080 [(1, .toTable 6), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p13_ent_1038 : DagTree :=
  DagTree.entry 238325916 70083174467 140131762464 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_1039 : DagTree := DagTree.split p13_ent_1037 140370007740 p13_ent_1038

private noncomputable def p13_sub_1040 : DagTree := DagTree.split p13_ent_1036 140367450551 p13_sub_1039

private noncomputable def p13_sub_1041 : DagTree := DagTree.split p13_sub_1035 140365963651 p13_sub_1040

private noncomputable def p13_sub_1042 : DagTree := DagTree.split p13_sub_1032 140365821441 p13_sub_1041

noncomputable def p13_chunk_1043 : DagTree := p13_sub_1042

noncomputable def p13_node_1044 : DagTree := DagTree.split p13_chunk_1025 140363255951 p13_chunk_1043

noncomputable def p13_node_1045 : DagTree := DagTree.split p13_node_1007 140323867846 p13_node_1044

noncomputable def p13_node_1046 : DagTree := DagTree.split p13_node_970 140315575516 p13_node_1045

private noncomputable def p13_ent_1047 : DagTree :=
  DagTree.entry 238342168 70083158023 140131762272 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238342296, opp0 := 70083158087, next0 := 140131762464, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 238342296, opp0 := 70083158087, next0 := 140131762464, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_1048 : DagTree :=
  DagTree.entry 238329987 70083235904 140131827972 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_sub_1049 : DagTree := DagTree.split p13_ent_1047 140370104440 p13_ent_1048

private noncomputable def p13_ent_1050 : DagTree :=
  DagTree.entry 305422414 70011883537 140127568032 []

private noncomputable def p13_ent_1051 : DagTree :=
  DagTree.entry 305422426 70011883525 140127568032 []

private noncomputable def p13_sub_1052 : DagTree := DagTree.split p13_ent_1050 140432990446 p13_ent_1051

private noncomputable def p13_sub_1053 : DagTree := DagTree.split p13_sub_1049 140370157959 p13_sub_1052

private noncomputable def p13_ent_1054 : DagTree :=
  DagTree.entry 305455110 70011916289 140127633480 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649414, opp0 := 72159399937, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649414, opp0 := 72159399937, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p13_ent_1055 : DagTree :=
  DagTree.entry 305455118 70011916305 140127633504 [(3, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649422, opp0 := 72159399953, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649422, opp0 := 72159399953, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_sub_1056 : DagTree := DagTree.split p13_ent_1054 140433088590 p13_ent_1055

private noncomputable def p13_ent_1057 : DagTree :=
  DagTree.entry 305455126 70011916297 140127633504 [(3, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649430, opp0 := 72159399945, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649430, opp0 := 72159399945, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_ent_1058 : DagTree :=
  DagTree.entry 305455130 70011916293 140127633504 [(3, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649434, opp0 := 72159399941, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649434, opp0 := 72159399941, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p13_sub_1059 : DagTree := DagTree.split p13_ent_1057 140433088630 p13_ent_1058

private noncomputable def p13_sub_1060 : DagTree := DagTree.split p13_sub_1056 140433088622 p13_sub_1059

private noncomputable def p13_sub_1061 : DagTree := DagTree.split p13_sub_1053 140432990458 p13_sub_1060

noncomputable def p13_chunk_1062 : DagTree := p13_sub_1061

private noncomputable def p13_ent_1063 : DagTree :=
  DagTree.entry 305455118 70016110593 140131827792 [(0, .toTable 1)]

private noncomputable def p13_ent_1064 : DagTree :=
  DagTree.entry 305455182 70016110609 140131827872 []

private noncomputable def p13_sub_1065 : DagTree := DagTree.split p13_ent_1063 140437282910 p13_ent_1064

private noncomputable def p13_ent_1066 : DagTree :=
  DagTree.entry 305455190 70016110601 140131827872 []

private noncomputable def p13_ent_1067 : DagTree :=
  DagTree.entry 305455194 70016110597 140131827872 []

private noncomputable def p13_sub_1068 : DagTree := DagTree.split p13_ent_1066 140437283062 p13_ent_1067

private noncomputable def p13_sub_1069 : DagTree := DagTree.split p13_sub_1065 140437283054 p13_sub_1068

private noncomputable def p13_ent_1070 : DagTree :=
  DagTree.entry 322175426 69995075073 140127512580 [(0, .toTable 2), (3, .toTable 0), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_1071 : DagTree :=
  DagTree.entry 322176448 69995074051 140127512580 [(0, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_1072 : DagTree := DagTree.split p13_ent_1070 140449688006 p13_ent_1071

private noncomputable def p13_ent_1073 : DagTree :=
  DagTree.entry 322176456 69995074055 140127512592 []

private noncomputable def p13_ent_1074 : DagTree :=
  DagTree.entry 322183618 69995075077 140127520776 []

private noncomputable def p13_ent_1075 : DagTree :=
  DagTree.entry 322175430 69999269377 140131706888 [(0, .toTable 6), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p13_sub_1076 : DagTree := DagTree.split p13_ent_1074 140449704394 p13_ent_1075

private noncomputable def p13_sub_1077 : DagTree := DagTree.split p13_ent_1073 140449689048 p13_sub_1076

private noncomputable def p13_sub_1078 : DagTree := DagTree.split p13_sub_1072 140449689028 p13_sub_1077

private noncomputable def p13_sub_1079 : DagTree := DagTree.split p13_sub_1069 140437283066 p13_sub_1078

noncomputable def p13_chunk_1080 : DagTree := p13_sub_1079

noncomputable def p13_node_1081 : DagTree := DagTree.split p13_chunk_1062 140433088634 p13_chunk_1080

private noncomputable def p13_ent_1082 : DagTree :=
  DagTree.entry 322176448 69999268353 140131706882 [(0, .toTable 0), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_1083 : DagTree :=
  DagTree.entry 322176452 69999268355 140131706888 [(0, .toTable 0), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_sub_1084 : DagTree := DagTree.split p13_ent_1082 140453883330 p13_ent_1083

private noncomputable def p13_ent_1085 : DagTree :=
  DagTree.entry 322176468 69999268363 140131706912 [(5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_1086 : DagTree :=
  DagTree.entry 340584006 69980983681 140131829768 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137779537478, opp0 := 72128467329, next0 := 279718266888, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137779537478, opp0 := 72128467329, next0 := 279718266888, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2488067654, opp0 := 207419937153, next0 := 279718266888, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2488067654, opp0 := 207419937153, next0 := 279718266888, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1087 : DagTree := DagTree.split p13_ent_1085 140453883380 p13_ent_1086

private noncomputable def p13_sub_1088 : DagTree := DagTree.split p13_sub_1084 140453883340 p13_sub_1087

private noncomputable def p13_ent_1089 : DagTree :=
  DagTree.entry 370423424 69951029568 140131715073 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275248330368, opp0 := 207389983040, next0 := 552448575489, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 275248330368, opp0 := 207389983040, next0 := 552448575489, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_1090 : DagTree :=
  DagTree.entry 372511388 69948940611 140131714080 []

private noncomputable def p13_sub_1091 : DagTree := DagTree.split p13_ent_1089 140502138497 p13_ent_1090

private noncomputable def p13_ent_1092 : DagTree :=
  DagTree.entry 387227713 69930078338 140127568132 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227969, opp0 := 69930078342, next0 := 140127568392, footprint := 12, threats := ⟨798720, 33290, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 387227969, opp0 := 69930078342, next0 := 140127568392, footprint := 115, threats := ⟨209429987523, 8222165, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930078594, next0 := 140127568392, footprint := 12, threats := ⟨798720, 33290, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930078594, next0 := 140127568392, footprint := 115, threats := ⟨209429987523, 8222165, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930143874, next0 := 140127633672, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930143874, next0 := 140127633672, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69934272642, next0 := 140131762440, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69934272642, next0 := 140131762440, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p13_ent_1093 : DagTree :=
  DagTree.entry 439624579 69881877568 140131764228 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2587108227, opp0 := 69881943104, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2587108227, opp0 := 69881943104, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 439690115, opp0 := 72029361216, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 439690115, opp0 := 72029361216, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p13_ent_1094 : DagTree :=
  DagTree.entry 439689883 69881877828 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_1095 : DagTree := DagTree.split p13_ent_1093 140571388807 p13_ent_1094

private noncomputable def p13_sub_1096 : DagTree := DagTree.split p13_ent_1092 140514795845 p13_sub_1095

private noncomputable def p13_sub_1097 : DagTree := DagTree.split p13_sub_1091 140504225468 p13_sub_1096

private noncomputable def p13_sub_1098 : DagTree := DagTree.split p13_sub_1088 140472413774 p13_sub_1097

noncomputable def p13_chunk_1099 : DagTree := p13_sub_1098

private noncomputable def p13_ent_1100 : DagTree :=
  DagTree.entry 439690906 69881876805 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_1101 : DagTree :=
  DagTree.entry 443819674 69877748037 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_1102 : DagTree := DagTree.split p13_ent_1100 140571520698 p13_ent_1101

private noncomputable def p13_ent_1103 : DagTree :=
  DagTree.entry 443884174 69877683537 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_ent_1104 : DagTree :=
  DagTree.entry 456392908 69865058563 140131713552 [(2, .toTable 2)]

private noncomputable def p13_sub_1105 : DagTree := DagTree.split p13_ent_1103 140575713966 p13_ent_1104

private noncomputable def p13_sub_1106 : DagTree := DagTree.split p13_sub_1102 140575649466 p13_sub_1105

private noncomputable def p13_ent_1107 : DagTree :=
  DagTree.entry 456393420 69865058579 140131714080 []

private noncomputable def p13_ent_1108 : DagTree :=
  DagTree.entry 456393428 69865058571 140131714080 []

private noncomputable def p13_sub_1109 : DagTree := DagTree.split p13_ent_1107 140588107500 p13_ent_1108

private noncomputable def p13_ent_1110 : DagTree :=
  DagTree.entry 456425676 69865074947 140131762704 []

private noncomputable def p13_ent_1111 : DagTree :=
  DagTree.entry 1075110400 68720005568 139605378049 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p13_ent_1112 : DagTree :=
  DagTree.entry 1075110401 68722102720 139607475202 [(2, .toMirror 6)]

private noncomputable def p13_sub_1113 : DagTree := DagTree.split p13_ent_1111 140680488449 p13_ent_1112

private noncomputable def p13_sub_1114 : DagTree := DagTree.split p13_ent_1110 140588188380 p13_sub_1113

private noncomputable def p13_sub_1115 : DagTree := DagTree.split p13_sub_1109 140588107508 p13_sub_1114

private noncomputable def p13_sub_1116 : DagTree := DagTree.split p13_sub_1106 140588106460 p13_sub_1115

noncomputable def p13_chunk_1117 : DagTree := p13_sub_1116

noncomputable def p13_node_1118 : DagTree := DagTree.split p13_chunk_1099 140571519675 p13_chunk_1117

noncomputable def p13_node_1119 : DagTree := DagTree.split p13_node_1081 140453882318 p13_node_1118

private noncomputable def p13_ent_1120 : DagTree :=
  DagTree.entry 1075110405 68722102722 139607475208 [(2, .toTable 6)]

private noncomputable def p13_ent_1121 : DagTree :=
  DagTree.entry 1075110421 68722102730 139607475232 [(2, .toTable 6)]

private noncomputable def p13_sub_1122 : DagTree := DagTree.split p13_ent_1120 140682585613 p13_ent_1121

private noncomputable def p13_ent_1123 : DagTree :=
  DagTree.entry 1075110403 68722103744 139607476228 [(2, .toTable 6)]

private noncomputable def p13_ent_1124 : DagTree :=
  DagTree.entry 1075110413 68722103746 139607476240 [(2, .toTable 3)]

private noncomputable def p13_sub_1125 : DagTree := DagTree.split p13_ent_1123 140682586631 p13_ent_1124

private noncomputable def p13_sub_1126 : DagTree := DagTree.split p13_sub_1122 140682585653 p13_sub_1125

private noncomputable def p13_ent_1127 : DagTree :=
  DagTree.entry 1075110403 68726297024 139611669508 [(2, .toTable 6)]

private noncomputable def p13_ent_1128 : DagTree :=
  DagTree.entry 1079304717 68722169282 139611736080 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226788365, opp0 := 68722169298, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 3226788365, opp0 := 68722169298, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p13_sub_1129 : DagTree := DagTree.split p13_ent_1127 140686779911 p13_ent_1128

private noncomputable def p13_ent_1130 : DagTree :=
  DagTree.entry 1079337493 68722135498 139611735072 [(1, .toTable 6)]

private noncomputable def p13_ent_1131 : DagTree :=
  DagTree.entry 1079779469 68721579858 139611621408 [(2, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p13_ent_1132 : DagTree :=
  DagTree.entry 1079812237 68721596242 139611670560 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079877773, opp0 := 70869079890, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1079877773, opp0 := 70869079890, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079877773, opp0 := 206160549714, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079877773, opp0 := 206160549714, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1133 : DagTree := DagTree.split p13_ent_1131 140691400877 p13_ent_1132

private noncomputable def p13_sub_1134 : DagTree := DagTree.split p13_ent_1130 140691072565 p13_sub_1133

private noncomputable def p13_sub_1135 : DagTree := DagTree.split p13_sub_1129 140691040797 p13_sub_1134

private noncomputable def p13_sub_1136 : DagTree := DagTree.split p13_sub_1126 140682586653 p13_sub_1135

noncomputable def p13_chunk_1137 : DagTree := p13_sub_1136

private noncomputable def p13_ent_1138 : DagTree :=
  DagTree.entry 1075598478 68738392913 139624253472 [(2, .toTable 6), (3, .toTable 6), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370565774, opp0 := 70885876561, next0 := 146066704416, footprint := 12, threats := ⟨798720, 532545, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 5370565774, opp0 := 70885876561, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7722910, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p13_ent_1139 : DagTree :=
  DagTree.entry 1075598538 68738392853 139624253472 [(2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370565834, opp0 := 70885876501, next0 := 146066704416, footprint := 12, threats := ⟨798720, 532484, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 5370565834, opp0 := 70885876501, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7722971, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p13_sub_1140 : DagTree := DagTree.split p13_ent_1138 140699851950 p13_ent_1139

private noncomputable def p13_ent_1141 : DagTree :=
  DagTree.entry 1075664026 68742587205 139628513312 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p13_ent_1142 : DagTree :=
  DagTree.entry 1091854855 68722136512 139624253448 [(0, .toTable 6)]

private noncomputable def p13_sub_1143 : DagTree := DagTree.split p13_ent_1141 140704177338 p13_ent_1142

private noncomputable def p13_sub_1144 : DagTree := DagTree.split p13_sub_1140 140699852010 p13_sub_1143

private noncomputable def p13_ent_1145 : DagTree :=
  DagTree.entry 1093410824 68720529415 139624202320 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410888, opp0 := 68720529431, next0 := 139624202400, footprint := 12, threats := ⟨798720, 2662530, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1093410888, opp0 := 68720529431, next0 := 139624202400, footprint := 115, threats := ⟨209429987523, 5592925, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68720529479, next0 := 139624202400, footprint := 12, threats := ⟨798720, 2662531, 65, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68720529479, next0 := 139624202400, footprint := 115, threats := ⟨209429987523, 5592924, 798850, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68720545799, next0 := 139624218720, footprint := 10, threats := ⟨786624, 2654725, 3, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68720545799, next0 := 139624218720, footprint := 117, threats := ⟨209429999619, 5600730, 798912, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68724723719, next0 := 139628396640, footprint := 6, threats := ⟨12480, 4, 66, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1093410840, opp0 := 68724723719, next0 := 139628396640, footprint := 121, threats := ⟨209430773763, 8255451, 798849, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p13_ent_1146 : DagTree :=
  DagTree.entry 1093411073 68720546496 139624219650 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720546498, next0 := 139624220676, footprint := 9, threats := ⟨786435, 2654729, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720546498, next0 := 139624220676, footprint := 118, threats := ⟨209429999808, 5600726, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093443841, opp0 := 68720547520, next0 := 139624253442, footprint := 12, threats := ⟨798720, 2663050, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1093443841, opp0 := 68720547520, next0 := 139624253442, footprint := 115, threats := ⟨209429987523, 5592405, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720579264, next0 := 139624253442, footprint := 12, threats := ⟨798720, 2663050, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68720579264, next0 := 139624253442, footprint := 115, threats := ⟨209429987523, 5592405, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68754100928, next0 := 139657775106, footprint := 24, threats := ⟨51118080, 2654792, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 68754100928, next0 := 139657775106, footprint := 103, threats := ⟨209379668163, 5600663, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 70868030144, next0 := 141771704322, footprint := 40, threats := ⟨3222011904, 2654728, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 70868030144, next0 := 141771704322, footprint := 87, threats := ⟨206208774339, 5600727, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 206159499968, next0 := 277063174146, footprint := 72, threats := ⟨206159216640, 2654728, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1093412097, opp0 := 206159499968, next0 := 277063174146, footprint := 55, threats := ⟨3271569603, 5600727, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1147 : DagTree := DagTree.split p13_ent_1145 140717613144 p13_ent_1146

private noncomputable def p13_ent_1148 : DagTree :=
  DagTree.entry 1091854855 68726329792 139628446728 [(0, .toTable 6)]

private noncomputable def p13_ent_1149 : DagTree :=
  DagTree.entry 1079271872 68772466689 139662000642 []

private noncomputable def p13_ent_1150 : DagTree :=
  DagTree.entry 1108619328 68736794627 139655676036 [(2, .toTable 3)]

private noncomputable def p13_sub_1151 : DagTree := DagTree.split p13_ent_1149 140741272514 p13_ent_1150

private noncomputable def p13_sub_1152 : DagTree := DagTree.split p13_ent_1148 140720301583 p13_sub_1151

private noncomputable def p13_sub_1153 : DagTree := DagTree.split p13_sub_1147 140717630723 p13_sub_1152

private noncomputable def p13_sub_1154 : DagTree := DagTree.split p13_sub_1144 140716108303 p13_sub_1153

noncomputable def p13_chunk_1155 : DagTree := p13_sub_1154

noncomputable def p13_node_1156 : DagTree := DagTree.split p13_chunk_1137 140691482797 p13_chunk_1155

private noncomputable def p13_ent_1157 : DagTree :=
  DagTree.entry 1110716480 68736827395 139657805956 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 3), (2, .toTable 3), (3, .toMirror 4), (5, .toMirror 4), (6, .toTable 0)]

private noncomputable def p13_ent_1158 : DagTree :=
  DagTree.entry 1108627459 68743077952 139661967492 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175736323, opp0 := 68743110720, next0 := 139729109124, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1175736323, opp0 := 68743110720, next0 := 139729109124, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1159 : DagTree := DagTree.split p13_ent_1157 140768522436 p13_ent_1158

private noncomputable def p13_ent_1160 : DagTree :=
  DagTree.entry 1112830464 68738876864 139661969409 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738909632, next0 := 139729111041, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738909632, next0 := 139729111041, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_1161 : DagTree :=
  DagTree.entry 1113407570 68738396301 139662065952 [(4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p13_sub_1162 : DagTree := DagTree.split p13_ent_1160 140774799873 p13_ent_1161

private noncomputable def p13_sub_1163 : DagTree := DagTree.split p13_sub_1159 140770594951 p13_sub_1162

private noncomputable def p13_ent_1164 : DagTree :=
  DagTree.entry 1114910784 68736827523 139662000388 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114910788, opp0 := 68736893059, next0 := 139662065928, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1114910788, opp0 := 68736893059, next0 := 139662065928, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 4), (6, .toTable 0)]

private noncomputable def p13_ent_1165 : DagTree :=
  DagTree.entry 1114910792 68736827527 139662000400 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p13_sub_1166 : DagTree := DagTree.split p13_ent_1164 140776911172 p13_ent_1165

private noncomputable def p13_ent_1167 : DagTree :=
  DagTree.entry 1114910784 68736892931 139662065796 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114910792, opp0 := 68736892935, next0 := 139662065808, footprint := 17, threats := ⟨50331651, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1114910792, opp0 := 68736892935, next0 := 139662065808, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114910788, opp0 := 68736893059, next0 := 139662065928, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1114910788, opp0 := 68736893059, next0 := 139662065928, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 4), (6, .toMirror 4)]

private noncomputable def p13_ent_1168 : DagTree :=
  DagTree.entry 1125392392 68720005127 139655659600 [(0, .toTable 2), (1, .toTable 6), (3, .toTable 1), (4, .toTable 3), (5, .toTable 6), (6, .toTable 2)]

private noncomputable def p13_ent_1169 : DagTree :=
  DagTree.entry 1125408776 68720005143 139655676000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1192517640, opp0 := 68720037911, next0 := 139722817632, footprint := 6, threats := ⟨12480, 514, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1192517640, opp0 := 68720037911, next0 := 139722817632, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1170 : DagTree := DagTree.split p13_ent_1168 140781051992 p13_ent_1169

private noncomputable def p13_sub_1171 : DagTree := DagTree.split p13_ent_1167 140776976580 p13_sub_1170

private noncomputable def p13_sub_1172 : DagTree := DagTree.split p13_sub_1166 140776911192 p13_sub_1171

private noncomputable def p13_sub_1173 : DagTree := DagTree.split p13_sub_1163 140775473522 p13_sub_1172

noncomputable def p13_chunk_1174 : DagTree := p13_sub_1173

private noncomputable def p13_ent_1175 : DagTree :=
  DagTree.entry 1125392456 68722102279 139657756816 [(0, .toTable 3), (3, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p13_ent_1176 : DagTree :=
  DagTree.entry 1125408840 68726296583 139661967504 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1192517704, opp0 := 68726329351, next0 := 139729109136, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1192517704, opp0 := 68726329351, next0 := 139729109136, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1177 : DagTree := DagTree.split p13_ent_1175 140783149272 p13_ent_1176

private noncomputable def p13_ent_1178 : DagTree :=
  DagTree.entry 1129586760 68722102295 139661951136 [(5, .toTable 4), (6, .toTable 2)]

private noncomputable def p13_ent_1179 : DagTree :=
  DagTree.entry 1130119234 68721618973 139662000288 [(1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1197228098, opp0 := 206160572445, next0 := 277168062624, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1197228098, opp0 := 206160572445, next0 := 277168062624, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_sub_1180 : DagTree := DagTree.split p13_ent_1178 140791537896 p13_ent_1179

private noncomputable def p13_sub_1181 : DagTree := DagTree.split p13_sub_1177 140787376344 p13_sub_1180

private noncomputable def p13_ent_1182 : DagTree :=
  DagTree.entry 1130119234 68721684493 139662065808 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (1, .toTable 4), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1197228098, opp0 := 206160637965, next0 := 277168128144, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 1197228098, opp0 := 206160637965, next0 := 277168128144, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p13_ent_1183 : DagTree :=
  DagTree.entry 1108627522 68803895425 139722785028 [(2, .toTable 3)]

private noncomputable def p13_sub_1184 : DagTree := DagTree.split p13_ent_1182 140792185042 p13_ent_1183

private noncomputable def p13_ent_1185 : DagTree :=
  DagTree.entry 1110724674 68803928193 139724914948 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724930, opp0 := 68803928197, next0 := 139724915208, footprint := 12, threats := ⟨798720, 2130440, 4097, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1110724930, opp0 := 68803928197, next0 := 139724915208, footprint := 115, threats := ⟨209429987523, 6125015, 794818, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68803928449, next0 := 139724915208, footprint := 12, threats := ⟨798720, 2130696, 4097, 2163208⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68803928449, next0 := 139724915208, footprint := 115, threats := ⟨209429987523, 6124759, 794818, 4228112⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68803993729, next0 := 139724980488, footprint := 10, threats := ⟨786624, 2130440, 64, 2162696⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68803993729, next0 := 139724980488, footprint := 117, threats := ⟨209429999619, 6125015, 798851, 4228624⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68808122497, next0 := 139729109256, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1110724678, opp0 := 68808122497, next0 := 139729109256, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p13_ent_1186 : DagTree :=
  DagTree.entry 1110712343 68808085704 139729060128 [(1, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p13_ent_1187 : DagTree :=
  DagTree.entry 1110712855 68808085960 139729060896 [(1, .toTable 2), (4, .toTable 6), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p13_sub_1188 : DagTree := DagTree.split p13_ent_1186 140839772471 p13_ent_1187

private noncomputable def p13_sub_1189 : DagTree := DagTree.split p13_ent_1185 140835639622 p13_sub_1188

private noncomputable def p13_sub_1190 : DagTree := DagTree.split p13_sub_1184 140831412550 p13_sub_1189

private noncomputable def p13_sub_1191 : DagTree := DagTree.split p13_sub_1181 140792119522 p13_sub_1190

noncomputable def p13_chunk_1192 : DagTree := p13_sub_1191

noncomputable def p13_node_1193 : DagTree := DagTree.split p13_chunk_1174 140781084776 p13_chunk_1192

noncomputable def p13_node_1194 : DagTree := DagTree.split p13_node_1156 140764295364 p13_node_1193

noncomputable def p13_node_1195 : DagTree := DagTree.split p13_node_1119 140682585603 p13_node_1194

noncomputable def p13_node_1196 : DagTree := DagTree.split p13_node_1046 140370088380 p13_node_1195

noncomputable def p13_node_1197 : DagTree := DagTree.split p13_node_897 140164588270 p13_node_1196

noncomputable def p13_node_1198 : DagTree := DagTree.split p13_node_598 139900280955 p13_node_1197

noncomputable def part_13 : DagTree := p13_node_1198

end LeanC4PL.Exports.B7x5Draw1
