import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p17_ent_0 : DagTree :=
  DagTree.entry 13003728576 89261658368 172075649025 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 89261658369, next0 := 172075649028, footprint := 17, threats := ⟨50331651, 524288, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 13003728578, opp0 := 89261658369, next0 := 172075649028, footprint := 110, threats := ⟨209380454592, 7731167, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 150442682048, opp0 := 89530093824, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 4194304, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 150442682048, opp0 := 89530093824, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 4061151, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_1 : DagTree :=
  DagTree.entry 14076878852 88184197123 172071338056 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_sub_2 : DagTree := DagTree.split p17_ent_0 185079377601 p17_ent_1

private noncomputable def p17_ent_3 : DagTree :=
  DagTree.entry 14076878868 88184197131 172071338080 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toTable 2), (4, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_ent_4 : DagTree :=
  DagTree.entry 14076878860 88188391427 172075532368 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88188391443, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 512, 2, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88188391443, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8254943, 798913, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_sub_5 : DagTree := DagTree.split p17_ent_3 186148216948 p17_ent_4

private noncomputable def p17_sub_6 : DagTree := DagTree.split p17_sub_2 186148216908 p17_sub_5

private noncomputable def p17_ent_7 : DagTree :=
  DagTree.entry 14076895252 88188391435 172075548768 [(2, .toTable 2), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_8 : DagTree :=
  DagTree.entry 14076960788 88188424203 172075647072 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_9 : DagTree := DagTree.split p17_ent_7 186152444020 p17_ent_8

private noncomputable def p17_ent_10 : DagTree :=
  DagTree.entry 14081073160 88184197127 172075532368 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88184197143, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 512, 0, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88184197143, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88452632583, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 14081089544, opp0 := 88452632583, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p17_ent_11 : DagTree :=
  DagTree.entry 14076878860 88452632579 172339773520 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88452632595, next0 := 172339789920, footprint := 10, threats := ⟨786624, 513, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88452632595, next0 := 172339789920, footprint := 117, threats := ⟨209429999619, 8254942, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 70))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 14076895244, opp0 := 88456826883, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_sub_12 : DagTree := DagTree.split p17_ent_10 186156605528 p17_ent_11

private noncomputable def p17_sub_13 : DagTree := DagTree.split p17_sub_9 186152607860 p17_sub_12

private noncomputable def p17_sub_14 : DagTree := DagTree.split p17_sub_6 186152411228 p17_sub_13

noncomputable def p17_chunk_15 : DagTree := p17_sub_14

private noncomputable def p17_ent_16 : DagTree :=
  DagTree.entry 14076895252 88452632587 172339789920 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_17 : DagTree :=
  DagTree.entry 14076895316 88452665355 172339822752 [(1, .toTable 3)]

private noncomputable def p17_sub_18 : DagTree := DagTree.split p17_ent_16 186416685172 p17_ent_17

private noncomputable def p17_ent_19 : DagTree :=
  DagTree.entry 14081089620 88452665483 172344017184 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_20 : DagTree :=
  DagTree.entry 15037973697 86992532224 171840768002 [(0, .toTable 4), (6, .toTable 4)]

private noncomputable def p17_sub_21 : DagTree := DagTree.split p17_ent_19 186425106804 p17_ent_20

private noncomputable def p17_sub_22 : DagTree := DagTree.split p17_sub_18 186416718068 p17_sub_21

private noncomputable def p17_ent_23 : DagTree :=
  DagTree.entry 15050499137 86973649794 171834411012 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050499145, opp0 := 86973649798, next0 := 171834411024, footprint := 5, threats := ⟨12291, 138, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 15050499145, opp0 := 86973649798, next0 := 171834411024, footprint := 122, threats := ⟨209430773952, 8255317, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (3, .toTable 3), (6, .toTable 2)]

private noncomputable def p17_ent_24 : DagTree :=
  DagTree.entry 15050499137 86973715328 171834476546 [(0, .toTable 4), (3, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_sub_25 : DagTree := DagTree.split p17_ent_23 186884910149 p17_ent_24

private noncomputable def p17_ent_26 : DagTree :=
  DagTree.entry 15050499139 86975812480 171836573700 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 86975812484, next0 := 171836573712, footprint := 9, threats := ⟨786435, 8, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 86975812484, next0 := 171836573712, footprint := 118, threats := ⟨209429999808, 8255447, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (6, .toTable 3)]

private noncomputable def p17_ent_27 : DagTree :=
  DagTree.entry 15050564674 86975746945 171836573700 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050564682, opp0 := 86975746949, next0 := 171836573712, footprint := 9, threats := ⟨786435, 8, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 15050564682, opp0 := 86975746949, next0 := 171836573712, footprint := 118, threats := ⟨209429999808, 8255447, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (6, .toTable 3)]

private noncomputable def p17_ent_28 : DagTree :=
  DagTree.entry 15050499139 86979941248 171840702468 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 86979941252, next0 := 171840702480, footprint := 5, threats := ⟨12291, 138, 3, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 86979941252, next0 := 171840702480, footprint := 122, threats := ⟨209430773952, 8255317, 798912, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (6, .toTable 2)]

private noncomputable def p17_sub_29 : DagTree := DagTree.split p17_ent_27 186887138374 p17_ent_28

private noncomputable def p17_sub_30 : DagTree := DagTree.split p17_ent_26 186887072839 p17_sub_29

private noncomputable def p17_sub_31 : DagTree := DagTree.split p17_sub_25 186884975683 p17_sub_30

private noncomputable def p17_sub_32 : DagTree := DagTree.split p17_sub_22 186878741699 p17_sub_31

noncomputable def p17_chunk_33 : DagTree := p17_sub_32

noncomputable def p17_node_34 : DagTree := DagTree.split p17_chunk_15 186416652380 p17_chunk_33

private noncomputable def p17_ent_35 : DagTree :=
  DagTree.entry 15054668992 86975714049 171840645122 [(0, .toTable 4), (2, .toTable 4), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054677184, opp0 := 87009268481, next0 := 171874207746, footprint := 20, threats := ⟨50343936, 520, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 15054677184, opp0 := 87009268481, next0 := 171874207746, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_ent_36 : DagTree :=
  DagTree.entry 15054668992 86975722240 171840653313 [(0, .toTable 4), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054701760, opp0 := 86975738624, next0 := 171840702465, footprint := 5, threats := ⟨12291, 520, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 15054701760, opp0 := 86975738624, next0 := 171840702465, footprint := 122, threats := ⟨209430773952, 8254935, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (6, .toTable 2)]

private noncomputable def p17_sub_37 : DagTree := DagTree.split p17_ent_35 186895314114 p17_ent_36

private noncomputable def p17_ent_38 : DagTree :=
  DagTree.entry 15054693441 86975746946 171840702468 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054693449, opp0 := 86975746950, next0 := 171840702480, footprint := 5, threats := ⟨12291, 138, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 15054693449, opp0 := 86975746950, next0 := 171840702480, footprint := 122, threats := ⟨209430773952, 8255317, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (6, .toTable 2)]

private noncomputable def p17_ent_39 : DagTree :=
  DagTree.entry 15054693441 86975812480 171840768002 [(0, .toTable 4), (6, .toTable 0)]

private noncomputable def p17_sub_40 : DagTree := DagTree.split p17_ent_38 186895395909 p17_ent_39

private noncomputable def p17_sub_41 : DagTree := DagTree.split p17_sub_37 186895322305 p17_sub_40

private noncomputable def p17_ent_42 : DagTree :=
  DagTree.entry 15071528129 86992532226 171874322436 [(4, .toTable 4)]

private noncomputable def p17_ent_43 : DagTree :=
  DagTree.entry 15084053569 86973715330 171868030980 []

private noncomputable def p17_sub_44 : DagTree := DagTree.split p17_ent_42 186945850565 p17_ent_43

private noncomputable def p17_ent_45 : DagTree :=
  DagTree.entry 15084053571 86980006784 171874322436 []

private noncomputable def p17_ent_46 : DagTree :=
  DagTree.entry 15084119106 86979941249 171874322436 []

private noncomputable def p17_ent_47 : DagTree :=
  DagTree.entry 15088223424 86975714051 171874199556 [(0, .toTable 0), (2, .toTable 2), (4, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15155332288, opp0 := 224414667523, next0 := 309380261892, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15155332288, opp0 := 224414667523, next0 := 309380261892, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_48 : DagTree := DagTree.split p17_ent_46 186958441542 p17_ent_47

private noncomputable def p17_sub_49 : DagTree := DagTree.split p17_ent_45 186958376007 p17_sub_48

private noncomputable def p17_sub_50 : DagTree := DagTree.split p17_sub_44 186952084549 p17_sub_49

private noncomputable def p17_sub_51 : DagTree := DagTree.split p17_sub_41 186895461443 p17_sub_50

noncomputable def p17_chunk_52 : DagTree := p17_sub_51

private noncomputable def p17_ent_53 : DagTree :=
  DagTree.entry 15088223432 86975714055 171874199568 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 86975722247, next0 := 171874207776, footprint := 20, threats := ⟨50343936, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 86975722247, next0 := 171874207776, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15222441160, opp0 := 87042822919, next0 := 172075526160, footprint := 17, threats := ⟨50331651, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 15222441160, opp0 := 87042822919, next0 := 172075526160, footprint := 110, threats := ⟨209380454592, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 224414667527, next0 := 309313153056, footprint := 80, threats := ⟨206208761856, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 224414667527, next0 := 309313153056, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_54 : DagTree :=
  DagTree.entry 15088223424 86975722241 171874207746 [(0, .toTable 2), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_55 : DagTree := DagTree.split p17_ent_53 186962423000 p17_ent_54

private noncomputable def p17_ent_56 : DagTree :=
  DagTree.entry 15088239808 86975722243 171874224132 []

private noncomputable def p17_ent_57 : DagTree :=
  DagTree.entry 15088239808 86975820544 171874322433 [(4, .toTable 4)]

private noncomputable def p17_sub_58 : DagTree := DagTree.split p17_ent_56 186962463940 p17_ent_57

private noncomputable def p17_sub_59 : DagTree := DagTree.split p17_sub_55 186962431170 p17_sub_58

private noncomputable def p17_ent_60 : DagTree :=
  DagTree.entry 15088247873 86975812482 171874322436 []

private noncomputable def p17_ent_61 : DagTree :=
  DagTree.entry 15088305344 86975755011 171874322436 [(4, .toTable 4)]

private noncomputable def p17_sub_62 : DagTree := DagTree.split p17_ent_60 186962570309 p17_ent_61

private noncomputable def p17_ent_63 : DagTree :=
  DagTree.entry 15084029122 87042822913 171937114116 [(0, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (6, .toTable 2)]

private noncomputable def p17_ent_64 : DagTree :=
  DagTree.entry 15084029132 87042822915 171937114128 [(0, .toTable 4), (2, .toTable 0), (3, .toTable 2), (4, .toTable 0), (6, .toTable 2)]

private noncomputable def p17_ent_65 : DagTree :=
  DagTree.entry 15084029121 87042831104 171937122306 [(0, .toTable 0), (3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 69))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_66 : DagTree := DagTree.split p17_ent_64 187021143260 p17_ent_65

private noncomputable def p17_sub_67 : DagTree := DagTree.split p17_ent_63 187021143238 p17_sub_66

private noncomputable def p17_sub_68 : DagTree := DagTree.split p17_sub_62 186962627780 p17_sub_67

private noncomputable def p17_sub_69 : DagTree := DagTree.split p17_sub_59 186962562241 p17_sub_68

noncomputable def p17_chunk_70 : DagTree := p17_sub_69

noncomputable def p17_node_71 : DagTree := DagTree.split p17_chunk_52 186962422980 p17_chunk_70

noncomputable def p17_node_72 : DagTree := DagTree.split p17_node_34 186891201607 p17_node_71

private noncomputable def p17_ent_73 : DagTree :=
  DagTree.entry 15084029125 87042831106 171937122312 [(0, .toTable 0), (3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 69))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_74 : DagTree :=
  DagTree.entry 15084029141 87042831114 171937122336 [(3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_75 : DagTree := DagTree.split p17_ent_73 187021151437 p17_ent_74

private noncomputable def p17_ent_76 : DagTree :=
  DagTree.entry 15084029148 87042831107 171937122336 [(3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_77 : DagTree :=
  DagTree.entry 15084037314 87042822917 171937122312 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 69)))]

private noncomputable def p17_sub_78 : DagTree := DagTree.split p17_ent_76 187021151484 p17_ent_77

private noncomputable def p17_sub_79 : DagTree := DagTree.split p17_sub_75 187021151477 p17_sub_78

private noncomputable def p17_ent_80 : DagTree :=
  DagTree.entry 15084037332 87042822923 171937122336 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p17_ent_81 : DagTree :=
  DagTree.entry 15084037314 87047017217 171941316612 [(4, .toTable 0)]

private noncomputable def p17_sub_82 : DagTree := DagTree.split p17_ent_80 187021159668 p17_ent_81

private noncomputable def p17_ent_83 : DagTree :=
  DagTree.entry 15084037324 87047017219 171941316624 [(4, .toTable 0)]

private noncomputable def p17_ent_84 : DagTree :=
  DagTree.entry 15088223426 87042831105 171941316612 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (4, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_85 : DagTree := DagTree.split p17_ent_83 187025353948 p17_ent_84

private noncomputable def p17_sub_86 : DagTree := DagTree.split p17_sub_82 187025353926 p17_sub_85

private noncomputable def p17_sub_87 : DagTree := DagTree.split p17_sub_79 187021159626 p17_sub_86

noncomputable def p17_chunk_88 : DagTree := p17_sub_87

private noncomputable def p17_ent_89 : DagTree :=
  DagTree.entry 15084029148 87177040643 172071331872 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 2), (4, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p17_ent_90 : DagTree :=
  DagTree.entry 15084037314 87177040641 172071340036 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 69))), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 69)))]

private noncomputable def p17_sub_91 : DagTree := DagTree.split p17_ent_89 187155361020 p17_ent_90

private noncomputable def p17_ent_92 : DagTree :=
  DagTree.entry 15084037318 87181234945 172075534344 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_93 : DagTree :=
  DagTree.entry 15084037334 87181234953 172075534368 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_94 : DagTree := DagTree.split p17_ent_92 187159571662 p17_ent_93

private noncomputable def p17_sub_95 : DagTree := DagTree.split p17_sub_91 187155377350 p17_sub_94

private noncomputable def p17_ent_96 : DagTree :=
  DagTree.entry 15084037340 87181234947 172075534368 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_97 : DagTree :=
  DagTree.entry 15088223430 87177048833 172075534344 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_98 : DagTree := DagTree.split p17_ent_96 187159571708 p17_ent_97

private noncomputable def p17_ent_99 : DagTree :=
  DagTree.entry 15088223446 87177048841 172075534368 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_100 : DagTree :=
  DagTree.entry 15205745857 87059641090 172075649028 []

private noncomputable def p17_ent_101 : DagTree :=
  DagTree.entry 15218246860 87042822931 172071331872 [(2, .toTable 2)]

private noncomputable def p17_sub_102 : DagTree := DagTree.split p17_ent_100 187281394885 p17_ent_101

private noncomputable def p17_sub_103 : DagTree := DagTree.split p17_ent_99 187163757814 p17_sub_102

private noncomputable def p17_sub_104 : DagTree := DagTree.split p17_sub_98 187163757774 p17_sub_103

private noncomputable def p17_sub_105 : DagTree := DagTree.split p17_sub_95 187159571702 p17_sub_104

noncomputable def p17_chunk_106 : DagTree := p17_sub_105

noncomputable def p17_node_107 : DagTree := DagTree.split p17_chunk_88 187029540038 p17_chunk_106

private noncomputable def p17_ent_108 : DagTree :=
  DagTree.entry 15218263244 87042831123 172071356448 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15222457548, opp0 := 87042863891, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 512, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 15222457548, opp0 := 87042863891, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_109 : DagTree :=
  DagTree.entry 15218246849 87047025408 172075534338 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_110 : DagTree := DagTree.split p17_ent_108 187289619692 p17_ent_109

private noncomputable def p17_ent_111 : DagTree :=
  DagTree.entry 15218246853 87047025410 172075534344 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_112 : DagTree :=
  DagTree.entry 15218246869 87047025418 172075534368 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_113 : DagTree := DagTree.split p17_ent_111 187293781197 p17_ent_112

private noncomputable def p17_sub_114 : DagTree := DagTree.split p17_sub_110 187293781187 p17_sub_113

private noncomputable def p17_ent_115 : DagTree :=
  DagTree.entry 15222441152 87042822915 172075526148 []

private noncomputable def p17_ent_116 : DagTree :=
  DagTree.entry 15222457536 87042929408 172075649025 [(6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15490892992, opp0 := 224481882880, next0 := 309783037953, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15490892992, opp0 := 224481882880, next0 := 309783037953, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_117 : DagTree := DagTree.split p17_ent_115 187297967300 p17_ent_116

private noncomputable def p17_ent_118 : DagTree :=
  DagTree.entry 15222523072 87042863875 172075649028 []

private noncomputable def p17_ent_119 : DagTree :=
  DagTree.entry 15084037318 87445476097 172339775496 [(0, .toTable 0), (3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_120 : DagTree :=
  DagTree.entry 15084037334 87445476105 172339775520 [(3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_121 : DagTree := DagTree.split p17_ent_119 187423812814 p17_ent_120

private noncomputable def p17_sub_122 : DagTree := DagTree.split p17_ent_118 187298172100 p17_sub_121

private noncomputable def p17_sub_123 : DagTree := DagTree.split p17_sub_117 187298106561 p17_sub_122

private noncomputable def p17_sub_124 : DagTree := DagTree.split p17_sub_114 187293781237 p17_sub_123

noncomputable def p17_chunk_125 : DagTree := p17_sub_124

private noncomputable def p17_ent_126 : DagTree :=
  DagTree.entry 15084037340 87445476099 172339775520 [(3, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_127 : DagTree :=
  DagTree.entry 15352472768 87181234944 172343969793 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_128 : DagTree := DagTree.split p17_ent_126 187423812860 p17_ent_127

private noncomputable def p17_ent_129 : DagTree :=
  DagTree.entry 18273296396 83786469379 171870027856 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83786469395, next0 := 171874222176, footprint := 18, threats := ⟨50331840, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83786469395, next0 := 171874222176, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83786469443, next0 := 171874222224, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83786469443, next0 := 171874222224, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83853578243, next0 := 171941331024, footprint := 3, threats := ⟨195, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 18277490700, opp0 := 83853578243, next0 := 171941331024, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_ent_130 : DagTree :=
  DagTree.entry 18273329164 83790663683 171874254928 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18273329180, opp0 := 83790729219, next0 := 171874320480, footprint := 18, threats := ⟨50331840, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 18273329180, opp0 := 83790729219, next0 := 171874320480, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_131 : DagTree := DagTree.split p17_ent_129 190143324252 p17_ent_130

private noncomputable def p17_sub_132 : DagTree := DagTree.split p17_sub_128 187696442561 p17_sub_131

private noncomputable def p17_ent_133 : DagTree :=
  DagTree.entry 18340388892 83786485763 171937136736 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 83786518531, next0 := 171941363808, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 83786518531, next0 := 171941363808, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790680067, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 16640, 2, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790680067, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8238815, 798913, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 83920703491, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 16640, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 83920703491, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8238815, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_ent_134 : DagTree :=
  DagTree.entry 18340388892 83790663683 171941314656 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790663747, next0 := 172075532448, footprint := 20, threats := ⟨50343936, 16384, 64, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790663747, next0 := 172075532448, footprint := 107, threats := ⟨209380442307, 8239071, 798851, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790680067, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 16640, 2, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 18474606620, opp0 := 83790680067, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8238815, 798913, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p17_sub_135 : DagTree := DagTree.split p17_ent_133 190277525628 p17_ent_134

private noncomputable def p17_ent_136 : DagTree :=
  DagTree.entry 19332916295 82680812424 171823990800 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 156771869767, opp0 := 82680812440, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 156771869767, opp0 := 82680812440, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19332916311, opp0 := 220119765896, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 19332916311, opp0 := 220119765896, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_137 : DagTree :=
  DagTree.entry 19569868994 82963951617 172344082692 []

private noncomputable def p17_ent_138 : DagTree :=
  DagTree.entry 19704086722 82829733889 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19704087234, opp0 := 82829734145, next0 := 172344083460, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 19704087234, opp0 := 82829734145, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_139 : DagTree := DagTree.split p17_ent_137 191913951686 p17_ent_138

private noncomputable def p17_sub_140 : DagTree := DagTree.split p17_ent_136 191156907095 p17_sub_139

private noncomputable def p17_sub_141 : DagTree := DagTree.split p17_sub_135 190281703548 p17_sub_140

private noncomputable def p17_sub_142 : DagTree := DagTree.split p17_sub_132 190147584092 p17_sub_141

noncomputable def p17_chunk_143 : DagTree := p17_sub_142

noncomputable def p17_node_144 : DagTree := DagTree.split p17_chunk_125 187423812854 p17_chunk_143

noncomputable def p17_node_145 : DagTree := DagTree.split p17_node_107 187289578732 p17_node_144

noncomputable def p17_node_146 : DagTree := DagTree.split p17_node_72 187021151427 p17_node_145

private noncomputable def p17_ent_147 : DagTree :=
  DagTree.entry 20440159616 81623777859 171874199556 [(0, .toTable 0), (2, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p17_ent_148 : DagTree :=
  DagTree.entry 20440159624 81623777863 171874199568 [(2, .toTable 2)]

private noncomputable def p17_sub_149 : DagTree := DagTree.split p17_ent_147 192314359172 p17_ent_148

private noncomputable def p17_ent_150 : DagTree :=
  DagTree.entry 20440176000 81623786051 171874224132 []

private noncomputable def p17_ent_151 : DagTree :=
  DagTree.entry 20440176008 81623786055 171874224144 []

private noncomputable def p17_sub_152 : DagTree := DagTree.split p17_ent_150 192314400132 p17_ent_151

private noncomputable def p17_sub_153 : DagTree := DagTree.split p17_sub_149 192314359192 p17_sub_152

private noncomputable def p17_ent_154 : DagTree :=
  DagTree.entry 20475850882 82057969729 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20475851394, opp0 := 82057969985, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 20475851394, opp0 := 82057969985, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_155 : DagTree :=
  DagTree.entry 20742148482 81791550017 172343960580 [(0, .toTable 0), (1, .toMirror 6), (6, .toTable 1)]

private noncomputable def p17_sub_156 : DagTree := DagTree.split p17_ent_154 192819933574 p17_ent_155

private noncomputable def p17_ent_157 : DagTree :=
  DagTree.entry 20742148490 81791550021 172343960592 []

private noncomputable def p17_ent_158 : DagTree :=
  DagTree.entry 20744286210 81789534401 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20744286722, opp0 := 81789534657, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 20744286722, opp0 := 81789534657, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_159 : DagTree := DagTree.split p17_ent_157 193086109082 p17_ent_158

private noncomputable def p17_sub_160 : DagTree := DagTree.split p17_sub_156 193086109062 p17_sub_159

private noncomputable def p17_sub_161 : DagTree := DagTree.split p17_sub_153 192314400152 p17_sub_160

noncomputable def p17_chunk_162 : DagTree := p17_sub_161

private noncomputable def p17_ent_163 : DagTree :=
  DagTree.entry 21815419329 80718402050 172344083460 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 159254372801, opp0 := 80718403074, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 159254372801, opp0 := 80718403074, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21815420353, opp0 := 218157355522, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 21815420353, opp0 := 218157355522, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_164 : DagTree :=
  DagTree.entry 22671007752 79594262535 172075532368 [(0, .toTable 1), (2, .toTable 2), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p17_sub_165 : DagTree := DagTree.split p17_ent_163 194159502789 p17_ent_164

private noncomputable def p17_ent_166 : DagTree :=
  DagTree.entry 22671007816 79594262551 172075532448 []

private noncomputable def p17_ent_167 : DagTree :=
  DagTree.entry 22671040520 79594278919 172075581520 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p17_sub_168 : DagTree := DagTree.split p17_ent_166 194746540264 p17_ent_167

private noncomputable def p17_sub_169 : DagTree := DagTree.split p17_sub_165 194746540120 p17_sub_168

private noncomputable def p17_ent_170 : DagTree :=
  DagTree.entry 23623656515 78385812352 171819730948 [(0, .toTable 0), (2, .toTable 3), (3, .toTable 4), (4, .toTable 2), (6, .toTable 4)]

private noncomputable def p17_ent_171 : DagTree :=
  DagTree.entry 23623656523 78385812356 171819730960 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 78385812372, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 78385812372, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78385877892, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78385877892, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78390006660, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 2130560, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78390006660, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 6124895, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78402589572, next0 := 171836508192, footprint := 12, threats := ⟨798720, 266372, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78402589572, next0 := 171836508192, footprint := 115, threats := ⟨209429987523, 7989083, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_172 : DagTree := DagTree.split p17_ent_170 195443387463 p17_ent_171

private noncomputable def p17_ent_173 : DagTree :=
  DagTree.entry 23627850819 78385877888 171823990788 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 78385877892, next0 := 171823990800, footprint := 17, threats := ⟨50331651, 2130440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 78385877892, next0 := 171823990800, footprint := 110, threats := ⟨209380454592, 6125015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p17_ent_174 : DagTree :=
  DagTree.entry 23627916353 78385812354 171823990788 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 78385812358, next0 := 171823990800, footprint := 17, threats := ⟨50331651, 2130440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 78385812358, next0 := 171823990800, footprint := 110, threats := ⟨209380454592, 6125015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (6, .toTable 4)]

private noncomputable def p17_ent_175 : DagTree :=
  DagTree.entry 23623722051 78402589568 171836573700 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 78402589572, next0 := 171836573712, footprint := 9, threats := ⟨786435, 266248, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 78402589572, next0 := 171836573712, footprint := 118, threats := ⟨209429999808, 7989207, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (6, .toTable 3)]

private noncomputable def p17_sub_176 : DagTree := DagTree.split p17_ent_174 195451907141 p17_ent_175

private noncomputable def p17_sub_177 : DagTree := DagTree.split p17_ent_173 195451841607 p17_sub_176

private noncomputable def p17_sub_178 : DagTree := DagTree.split p17_sub_172 195443387483 p17_sub_177

private noncomputable def p17_sub_179 : DagTree := DagTree.split p17_sub_169 194746622040 p17_sub_178

noncomputable def p17_chunk_180 : DagTree := p17_sub_179

noncomputable def p17_node_181 : DagTree := DagTree.split p17_chunk_162 193088368902 p17_chunk_180

private noncomputable def p17_ent_182 : DagTree :=
  DagTree.entry 23627850819 78402589568 171840702468 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 78402589572, next0 := 171840702480, footprint := 5, threats := ⟨12291, 138, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 78402589572, next0 := 171840702480, footprint := 122, threats := ⟨209430773952, 8255317, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (6, .toTable 2)]

private noncomputable def p17_ent_183 : DagTree :=
  DagTree.entry 23640433731 78390006656 171840702468 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23640433739, opp0 := 78390006660, next0 := 171840702480, footprint := 5, threats := ⟨12291, 138, 3, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 23640433739, opp0 := 78390006660, next0 := 171840702480, footprint := 122, threats := ⟨209430773952, 8255317, 798912, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (6, .toTable 2)]

private noncomputable def p17_sub_184 : DagTree := DagTree.split p17_ent_182 195468553287 p17_ent_183

private noncomputable def p17_ent_185 : DagTree :=
  DagTree.entry 23726432279 78807388232 172344082592 [(1, .toTable 6)]

private noncomputable def p17_ent_186 : DagTree :=
  DagTree.entry 23726432341 78807388170 172344082592 [(1, .toTable 6)]

private noncomputable def p17_sub_187 : DagTree := DagTree.split p17_ent_185 196070514871 p17_ent_186

private noncomputable def p17_sub_188 : DagTree := DagTree.split p17_sub_184 195481136199 p17_sub_187

private noncomputable def p17_ent_189 : DagTree :=
  DagTree.entry 24697384961 77326762176 171834409218 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p17_ent_190 : DagTree :=
  DagTree.entry 24697385473 77326762432 171834409986 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 88)))]

private noncomputable def p17_sub_191 : DagTree := DagTree.split p17_ent_189 196531794179 p17_ent_190

private noncomputable def p17_ent_192 : DagTree :=
  DagTree.entry 24703741960 77326762183 171840766224 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24703742472, opp0 := 77326762439, next0 := 171840766992, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24703742472, opp0 := 77326762439, next0 := 171840766992, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_193 : DagTree :=
  DagTree.entry 24697417729 77362380992 171870060802 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (6, .toTable 4)]

private noncomputable def p17_ent_194 : DagTree :=
  DagTree.entry 24697418241 77362381248 171870061570 [(0, .toTable 2), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77362382272, next0 := 171937171458, footprint := 12, threats := ⟨798720, 32962, 66, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77362382272, next0 := 171937171458, footprint := 115, threats := ⟨209429987523, 8222493, 798849, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77362446784, next0 := 171937235970, footprint := 10, threats := ⟨786624, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77362446784, next0 := 171937235970, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77366575552, next0 := 171941364738, footprint := 6, threats := ⟨12480, 33418, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 24764527105, opp0 := 77366575552, next0 := 171941364738, footprint := 121, threats := ⟨209430773763, 8222037, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p17_sub_195 : DagTree := DagTree.split p17_ent_193 196567478531 p17_ent_194

private noncomputable def p17_sub_196 : DagTree := DagTree.split p17_ent_192 196544508184 p17_sub_195

private noncomputable def p17_sub_197 : DagTree := DagTree.split p17_sub_191 196531795459 p17_sub_196

private noncomputable def p17_sub_198 : DagTree := DagTree.split p17_sub_188 196070514933 p17_sub_197

noncomputable def p17_chunk_199 : DagTree := p17_sub_198

private noncomputable def p17_ent_200 : DagTree :=
  DagTree.entry 24697483265 77362380994 171870126340 [(0, .toTable 4), (1, .toTable 1), (3, .toTable 4), (6, .toTable 4)]

private noncomputable def p17_ent_201 : DagTree :=
  DagTree.entry 24697483777 77362381250 171870127108 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77362381254, next0 := 171937235976, footprint := 10, threats := ⟨786624, 4, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77362381254, next0 := 171937235976, footprint := 117, threats := ⟨209429999619, 8255451, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77362382274, next0 := 171937236996, footprint := 9, threats := ⟨786435, 4, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77362382274, next0 := 171937236996, footprint := 118, threats := ⟨209429999808, 8255451, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77366575554, next0 := 171941430276, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77366575554, next0 := 171941430276, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_202 : DagTree := DagTree.split p17_ent_200 196567609605 p17_ent_201

private noncomputable def p17_ent_203 : DagTree :=
  DagTree.entry 24697483265 77366575296 171874320642 [(0, .toTable 4), (1, .toTable 1), (6, .toTable 4)]

private noncomputable def p17_ent_204 : DagTree :=
  DagTree.entry 24697483777 77366575552 171874321410 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77366575554, next0 := 171941430276, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24764592641, opp0 := 77366575554, next0 := 171941430276, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_205 : DagTree := DagTree.split p17_ent_203 196571803907 p17_ent_204

private noncomputable def p17_sub_206 : DagTree := DagTree.split p17_sub_202 196567610885 p17_sub_205

private noncomputable def p17_ent_207 : DagTree :=
  DagTree.entry 24701612033 77362446528 171874320642 [(0, .toTable 4), (1, .toTable 1), (6, .toTable 4)]

private noncomputable def p17_ent_208 : DagTree :=
  DagTree.entry 24701612545 77362446784 171874321410 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24768721409, opp0 := 77362446786, next0 := 171941430276, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24768721409, opp0 := 77362446786, next0 := 171941430276, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_209 : DagTree := DagTree.split p17_ent_207 196575932675 p17_ent_208

private noncomputable def p17_ent_210 : DagTree :=
  DagTree.entry 24730939393 77326762178 171867963652 [(0, .toTable 0), (1, .toTable 1), (2, .toMirror 6), (3, .toTable 3), (6, .toTable 4)]

private noncomputable def p17_ent_211 : DagTree :=
  DagTree.entry 24730939401 77326762182 171867963664 [(1, .toTable 1)]

private noncomputable def p17_ent_212 : DagTree :=
  DagTree.entry 24730939905 77326762434 171867964420 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (3, .toTable 3), (6, .toExpr 0 (C4Expr.staticThreat (.steady 88)))]

private noncomputable def p17_sub_213 : DagTree := DagTree.split p17_ent_211 196598903065 p17_ent_212

private noncomputable def p17_sub_214 : DagTree := DagTree.split p17_ent_210 196598903045 p17_sub_213

private noncomputable def p17_sub_215 : DagTree := DagTree.split p17_sub_209 196575933955 p17_sub_214

private noncomputable def p17_sub_216 : DagTree := DagTree.split p17_sub_206 196571805187 p17_sub_215

noncomputable def p17_chunk_217 : DagTree := p17_sub_216

noncomputable def p17_node_218 : DagTree := DagTree.split p17_chunk_199 196567479811 p17_chunk_217

noncomputable def p17_node_219 : DagTree := DagTree.split p17_node_181 195460295751 p17_node_218

private noncomputable def p17_ent_220 : DagTree :=
  DagTree.entry 24730939913 77326762438 171867964432 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (3, .toTable 3), (6, .toExpr 0 (C4Expr.staticThreat (.steady 88)))]

private noncomputable def p17_ent_221 : DagTree :=
  DagTree.entry 24730939905 77326763456 171867965442 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (3, .toTable 3), (6, .toExpr 0 (C4Expr.staticThreat (.steady 88)))]

private noncomputable def p17_sub_222 : DagTree := DagTree.split p17_ent_220 196598904345 p17_ent_221

private noncomputable def p17_ent_223 : DagTree :=
  DagTree.entry 24730939393 77326827712 171868029186 [(0, .toMirror 6), (1, .toTable 1), (3, .toTable 3), (6, .toTable 4)]

private noncomputable def p17_ent_224 : DagTree :=
  DagTree.entry 24730939905 77326827968 171868029954 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 88))), (1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (3, .toTable 3), (6, .toExpr 0 (C4Expr.staticThreat (.steady 88)))]

private noncomputable def p17_sub_225 : DagTree := DagTree.split p17_ent_223 196598968579 p17_ent_224

private noncomputable def p17_sub_226 : DagTree := DagTree.split p17_sub_222 196598905347 p17_sub_225

private noncomputable def p17_ent_227 : DagTree :=
  DagTree.entry 24730939393 77328859328 171870060802 [(0, .toTable 3), (1, .toTable 1), (2, .toTable 3), (3, .toTable 0), (6, .toMirror 6)]

private noncomputable def p17_ent_228 : DagTree :=
  DagTree.entry 24730939905 77328859584 171870061570 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 0), (6, .toExpr 3 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_229 : DagTree := DagTree.split p17_ent_227 196601000195 p17_ent_228

private noncomputable def p17_ent_230 : DagTree :=
  DagTree.entry 24730939393 77328924736 171870126210 [(0, .toMirror 6), (1, .toTable 3), (3, .toTable 0), (6, .toMirror 6)]

private noncomputable def p17_ent_231 : DagTree :=
  DagTree.entry 24730939395 77333053632 171874255108 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 6), (6, .toMirror 6)]

private noncomputable def p17_ent_232 : DagTree :=
  DagTree.entry 24730939403 77333053636 171874255120 [(1, .toTable 1)]

private noncomputable def p17_sub_233 : DagTree := DagTree.split p17_ent_231 196605194503 p17_ent_232

private noncomputable def p17_sub_234 : DagTree := DagTree.split p17_ent_230 196601065603 p17_sub_233

private noncomputable def p17_sub_235 : DagTree := DagTree.split p17_sub_229 196601001475 p17_sub_234

private noncomputable def p17_sub_236 : DagTree := DagTree.split p17_sub_226 196598969859 p17_sub_235

noncomputable def p17_chunk_237 : DagTree := p17_sub_236

private noncomputable def p17_ent_238 : DagTree :=
  DagTree.entry 24730939522 77333053505 171874255108 [(0, .toTable 0), (1, .toTable 1), (2, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p17_ent_239 : DagTree :=
  DagTree.entry 24730939530 77333053509 171874255120 [(1, .toTable 1)]

private noncomputable def p17_sub_240 : DagTree := DagTree.split p17_ent_238 196605194630 p17_ent_239

private noncomputable def p17_ent_241 : DagTree :=
  DagTree.entry 24730939907 77333053888 171874255876 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 81))), (1, .toTable 0), (2, .toTable 6), (6, .toExpr 0 (C4Expr.staticThreat (.steady 81)))]

private noncomputable def p17_ent_242 : DagTree :=
  DagTree.entry 24730939915 77333053892 171874255888 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_243 : DagTree := DagTree.split p17_ent_241 196605195783 p17_ent_242

private noncomputable def p17_sub_244 : DagTree := DagTree.split p17_sub_240 196605194650 p17_sub_243

private noncomputable def p17_ent_245 : DagTree :=
  DagTree.entry 24730940034 77333053761 171874255876 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 81))), (1, .toMirror 6), (2, .toMirror 6), (6, .toExpr 0 (C4Expr.staticThreat (.steady 81)))]

private noncomputable def p17_ent_246 : DagTree :=
  DagTree.entry 24730940042 77333053765 171874255888 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 6), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_247 : DagTree := DagTree.split p17_ent_245 196605195910 p17_ent_246

private noncomputable def p17_ent_248 : DagTree :=
  DagTree.entry 24730939911 77333054912 171874256904 [(0, .toTable 0)]

private noncomputable def p17_ent_249 : DagTree :=
  DagTree.entry 24730939927 77333054920 171874256928 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_250 : DagTree :=
  DagTree.entry 24730939931 77333054916 171874256928 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_251 : DagTree := DagTree.split p17_ent_249 196605196855 p17_ent_250

private noncomputable def p17_sub_252 : DagTree := DagTree.split p17_ent_248 196605196815 p17_sub_251

private noncomputable def p17_sub_253 : DagTree := DagTree.split p17_sub_247 196605195930 p17_sub_252

private noncomputable def p17_sub_254 : DagTree := DagTree.split p17_sub_244 196605195803 p17_sub_253

noncomputable def p17_chunk_255 : DagTree := p17_sub_254

noncomputable def p17_node_256 : DagTree := DagTree.split p17_chunk_237 196605194523 p17_chunk_255

private noncomputable def p17_ent_257 : DagTree :=
  DagTree.entry 24730940058 77333054789 171874256928 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_258 : DagTree :=
  DagTree.entry 24730940939 77333053908 171874256928 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_259 : DagTree := DagTree.split p17_ent_257 196605196986 p17_ent_258

private noncomputable def p17_ent_260 : DagTree :=
  DagTree.entry 24730941066 77333053781 171874256928 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_261 : DagTree :=
  DagTree.entry 24730939395 77333119040 171874320516 [(0, .toTable 0), (1, .toTable 6), (6, .toMirror 6)]

private noncomputable def p17_sub_262 : DagTree := DagTree.split p17_ent_260 196605197994 p17_ent_261

private noncomputable def p17_sub_263 : DagTree := DagTree.split p17_sub_259 196605197867 p17_sub_262

private noncomputable def p17_ent_264 : DagTree :=
  DagTree.entry 24730939403 77333119044 171874320528 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_265 : DagTree :=
  DagTree.entry 24730939931 77333119428 171874321440 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_266 : DagTree := DagTree.split p17_ent_264 196605259931 p17_ent_265

private noncomputable def p17_ent_267 : DagTree :=
  DagTree.entry 24735133697 77328859330 171874255108 [(0, .toTable 0), (1, .toTable 1), (2, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p17_ent_268 : DagTree :=
  DagTree.entry 24735133705 77328859334 171874255120 [(1, .toTable 1)]

private noncomputable def p17_ent_269 : DagTree :=
  DagTree.entry 24735133832 77328859207 171874255120 [(1, .toTable 1)]

private noncomputable def p17_sub_270 : DagTree := DagTree.split p17_ent_268 196609388825 p17_ent_269

private noncomputable def p17_sub_271 : DagTree := DagTree.split p17_ent_267 196609388805 p17_sub_270

private noncomputable def p17_sub_272 : DagTree := DagTree.split p17_sub_266 196605261371 p17_sub_271

private noncomputable def p17_sub_273 : DagTree := DagTree.split p17_sub_263 196605259911 p17_sub_272

noncomputable def p17_chunk_274 : DagTree := p17_sub_273

private noncomputable def p17_ent_275 : DagTree :=
  DagTree.entry 24735134209 77328859586 171874255876 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_ent_276 : DagTree :=
  DagTree.entry 24735134217 77328859590 171874255888 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_277 : DagTree := DagTree.split p17_ent_275 196609390085 p17_ent_276

private noncomputable def p17_ent_278 : DagTree :=
  DagTree.entry 24735134344 77328859463 171874255888 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_ent_279 : DagTree :=
  DagTree.entry 24735134209 77328860608 171874256898 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_280 : DagTree := DagTree.split p17_ent_278 196609390232 p17_ent_279

private noncomputable def p17_sub_281 : DagTree := DagTree.split p17_sub_277 196609390105 p17_sub_280

private noncomputable def p17_ent_282 : DagTree :=
  DagTree.entry 24735133697 77328924864 171874320642 [(0, .toMirror 6), (1, .toTable 1), (6, .toMirror 6)]

private noncomputable def p17_ent_283 : DagTree :=
  DagTree.entry 24735134209 77328925120 171874321410 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 80))), (1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 80)))]

private noncomputable def p17_sub_284 : DagTree := DagTree.split p17_ent_282 196609454339 p17_ent_283

private noncomputable def p17_ent_285 : DagTree :=
  DagTree.entry 24764493825 77360316608 171935072514 [(4, .toTable 3)]

private noncomputable def p17_ent_286 : DagTree :=
  DagTree.entry 24764494337 77360316864 171935073282 [(4, .toTable 3)]

private noncomputable def p17_ent_287 : DagTree :=
  DagTree.entry 24764592129 77362380998 171937235208 [(4, .toTable 4)]

private noncomputable def p17_sub_288 : DagTree := DagTree.split p17_ent_286 196699567619 p17_ent_287

private noncomputable def p17_sub_289 : DagTree := DagTree.split p17_ent_285 196699566339 p17_sub_288

private noncomputable def p17_sub_290 : DagTree := DagTree.split p17_sub_284 196609455619 p17_sub_289

private noncomputable def p17_sub_291 : DagTree := DagTree.split p17_sub_281 196609391107 p17_sub_290

noncomputable def p17_chunk_292 : DagTree := p17_sub_291

noncomputable def p17_node_293 : DagTree := DagTree.split p17_chunk_274 196609388952 p17_chunk_292

noncomputable def p17_node_294 : DagTree := DagTree.split p17_node_256 196605196859 p17_node_293

noncomputable def p17_node_295 : DagTree := DagTree.split p17_node_219 196598904325 p17_node_294

noncomputable def p17_node_296 : DagTree := DagTree.split p17_node_146 192048169414 p17_node_295

private noncomputable def p17_ent_297 : DagTree :=
  DagTree.entry 24764592129 77366575298 171941429508 [(4, .toTable 4)]

private noncomputable def p17_ent_298 : DagTree :=
  DagTree.entry 24768720897 77362446530 171941429508 [(4, .toTable 4)]

private noncomputable def p17_sub_299 : DagTree := DagTree.split p17_ent_297 196706021637 p17_ent_298

private noncomputable def p17_ent_300 : DagTree :=
  DagTree.entry 24764592264 77496598599 172071452944 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p17_ent_301 : DagTree :=
  DagTree.entry 24766590977 77494534336 172071387394 [(2, .toTable 3)]

private noncomputable def p17_sub_302 : DagTree := DagTree.split p17_ent_300 196836045208 p17_ent_301

private noncomputable def p17_sub_303 : DagTree := DagTree.split p17_sub_299 196710150405 p17_sub_302

private noncomputable def p17_ent_304 : DagTree :=
  DagTree.entry 24766591489 77494534592 172071388162 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24770785793, opp0 := 77494600128, next0 := 172075648002, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 24770785793, opp0 := 77494600128, next0 := 172075648002, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_305 : DagTree :=
  DagTree.entry 24770785281 77494599872 172075647234 [(0, .toMirror 6), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24770785793, opp0 := 77494600128, next0 := 172075648002, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 24770785793, opp0 := 77494600128, next0 := 172075648002, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0)]

private noncomputable def p17_sub_306 : DagTree := DagTree.split p17_ent_304 196837979651 p17_ent_305

private noncomputable def p17_ent_307 : DagTree :=
  DagTree.entry 24766590978 77762936897 172339789956 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24766590986, opp0 := 77762936901, next0 := 172339789968, footprint := 9, threats := ⟨786435, 32768, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 24766590986, opp0 := 77762936901, next0 := 172339789968, footprint := 118, threats := ⟨209429999808, 8222687, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toMirror 6), (3, .toTable 1)]

private noncomputable def p17_ent_308 : DagTree :=
  DagTree.entry 24766591106 77767131201 172343984388 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24766591618, opp0 := 77767131457, next0 := 172343985156, footprint := 3, threats := ⟨195, 0, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24766591618, opp0 := 77767131457, next0 := 172343985156, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_309 : DagTree := DagTree.split p17_ent_307 197106380934 p17_ent_308

private noncomputable def p17_sub_310 : DagTree := DagTree.split p17_sub_306 196846432515 p17_sub_309

private noncomputable def p17_sub_311 : DagTree := DagTree.split p17_sub_303 196837978371 p17_sub_310

noncomputable def p17_chunk_312 : DagTree := p17_sub_311

private noncomputable def p17_ent_313 : DagTree :=
  DagTree.entry 24766591114 77767131205 172343984400 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24766591626, opp0 := 77767131461, next0 := 172343985168, footprint := 3, threats := ⟨195, 0, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24766591626, opp0 := 77767131461, next0 := 172343985168, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_314 : DagTree :=
  DagTree.entry 24768786568 77765034055 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24768787080, opp0 := 77765034311, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24768787080, opp0 := 77765034311, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_315 : DagTree := DagTree.split p17_ent_313 197110575514 p17_ent_314

private noncomputable def p17_ent_316 : DagTree :=
  DagTree.entry 24770785283 77763035328 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24770785795, opp0 := 77763035584, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24770785795, opp0 := 77763035584, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_317 : DagTree :=
  DagTree.entry 24770785291 77763035332 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24770785803, opp0 := 77763035588, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24770785803, opp0 := 77763035588, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_318 : DagTree := DagTree.split p17_ent_316 197114867975 p17_ent_317

private noncomputable def p17_sub_319 : DagTree := DagTree.split p17_sub_315 197112869272 p17_sub_318

private noncomputable def p17_ent_320 : DagTree :=
  DagTree.entry 24770818050 77763002561 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24770818562, opp0 := 77763002817, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 24770818562, opp0 := 77763002817, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_321 : DagTree :=
  DagTree.entry 24999366663 77534339144 172343967888 [(0, .toTable 6), (1, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_sub_322 : DagTree := DagTree.split p17_ent_320 197114900742 p17_ent_321

private noncomputable def p17_ent_323 : DagTree :=
  DagTree.entry 24999366679 77534339272 172343968032 [(1, .toTable 1), (6, .toTable 1)]

private noncomputable def p17_ent_324 : DagTree :=
  DagTree.entry 24999367191 77534339528 172343968800 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_325 : DagTree :=
  DagTree.entry 25032962049 77496664256 172339888386 [(0, .toTable 3), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25032962561, opp0 := 77496664512, next0 := 172339889154, footprint := 10, threats := ⟨786624, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 25032962561, opp0 := 77496664512, next0 := 172339889154, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0)]

private noncomputable def p17_sub_326 : DagTree := DagTree.split p17_ent_324 197343335991 p17_ent_325

private noncomputable def p17_sub_327 : DagTree := DagTree.split p17_ent_323 197343334711 p17_sub_326

private noncomputable def p17_sub_328 : DagTree := DagTree.split p17_sub_322 197343334551 p17_sub_327

private noncomputable def p17_sub_329 : DagTree := DagTree.split p17_sub_319 197114867995 p17_sub_328

noncomputable def p17_chunk_330 : DagTree := p17_sub_329

noncomputable def p17_node_331 : DagTree := DagTree.split p17_chunk_312 197110575494 p17_chunk_330

private noncomputable def p17_ent_332 : DagTree :=
  DagTree.entry 25033027585 77496598726 172339888392 [(3, .toTable 0)]

private noncomputable def p17_ent_333 : DagTree :=
  DagTree.entry 25032962051 77500858560 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25032962563, opp0 := 77500858816, next0 := 172344083460, footprint := 3, threats := ⟨195, 16, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25032962563, opp0 := 77500858816, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255439, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_334 : DagTree := DagTree.split p17_ent_332 197372915977 p17_ent_333

private noncomputable def p17_ent_335 : DagTree :=
  DagTree.entry 25032962059 77500858564 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25032962571, opp0 := 77500858820, next0 := 172344083472, footprint := 3, threats := ⟨195, 16, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25032962571, opp0 := 77500858820, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255439, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_336 : DagTree :=
  DagTree.entry 25032962178 77500858433 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25032962690, opp0 := 77500858689, next0 := 172344083460, footprint := 3, threats := ⟨195, 16, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25032962690, opp0 := 77500858689, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255439, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_337 : DagTree := DagTree.split p17_ent_335 197377044763 p17_ent_336

private noncomputable def p17_sub_338 : DagTree := DagTree.split p17_sub_334 197377044743 p17_sub_337

private noncomputable def p17_ent_339 : DagTree :=
  DagTree.entry 25032962186 77500858437 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25032962698, opp0 := 77500858693, next0 := 172344083472, footprint := 3, threats := ⟨195, 16, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25032962698, opp0 := 77500858693, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255439, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_340 : DagTree :=
  DagTree.entry 25033027585 77500793026 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25033028097, opp0 := 77500793282, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25033028097, opp0 := 77500793282, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_341 : DagTree := DagTree.split p17_ent_339 197377044890 p17_ent_340

private noncomputable def p17_ent_342 : DagTree :=
  DagTree.entry 25033027593 77500793030 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25033028105, opp0 := 77500793286, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25033028105, opp0 := 77500793286, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_343 : DagTree :=
  DagTree.entry 25033027720 77500792903 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25033028232, opp0 := 77500793159, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25033028232, opp0 := 77500793159, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_344 : DagTree :=
  DagTree.entry 25035059202 77498761409 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25035059714, opp0 := 77498761665, next0 := 172344083460, footprint := 3, threats := ⟨195, 16, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25035059714, opp0 := 77498761665, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255439, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_345 : DagTree := DagTree.split p17_ent_343 197377110424 p17_ent_344

private noncomputable def p17_sub_346 : DagTree := DagTree.split p17_ent_342 197377110297 p17_sub_345

private noncomputable def p17_sub_347 : DagTree := DagTree.split p17_sub_341 197377110277 p17_sub_346

private noncomputable def p17_sub_348 : DagTree := DagTree.split p17_sub_338 197377044870 p17_sub_347

noncomputable def p17_chunk_349 : DagTree := p17_sub_348

private noncomputable def p17_ent_350 : DagTree :=
  DagTree.entry 25035059210 77498761413 172344082704 []

private noncomputable def p17_ent_351 : DagTree :=
  DagTree.entry 25035059336 77498761287 172344082704 []

private noncomputable def p17_sub_352 : DagTree := DagTree.split p17_ent_350 197379141914 p17_ent_351

private noncomputable def p17_ent_353 : DagTree :=
  DagTree.entry 25037156353 77496664258 172344082692 [(0, .toMirror 6), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25037156865, opp0 := 77496664514, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25037156865, opp0 := 77496664514, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_354 : DagTree :=
  DagTree.entry 25037156488 77496664135 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25037157000, opp0 := 77496664391, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25037157000, opp0 := 77496664391, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_355 : DagTree := DagTree.split p17_ent_353 197381239045 p17_ent_354

private noncomputable def p17_sub_356 : DagTree := DagTree.split p17_sub_352 197379142040 p17_sub_355

private noncomputable def p17_ent_357 : DagTree :=
  DagTree.entry 25872384029 76258783298 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163311337501, opp0 := 76393001026, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163311337501, opp0 := 76393001026, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26006601757, opp0 := 213697736770, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 26006601757, opp0 := 213697736770, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_358 : DagTree :=
  DagTree.entry 25872384077 76258783250 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163311337549, opp0 := 76393000978, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163311337549, opp0 := 76393000978, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26006601805, opp0 := 213697736722, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 26006601805, opp0 := 213697736722, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_359 : DagTree := DagTree.split p17_ent_357 197813813437 p17_ent_358

private noncomputable def p17_ent_360 : DagTree :=
  DagTree.entry 25872416779 76258750548 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163311370251, opp0 := 76392968276, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163311370251, opp0 := 76392968276, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26006634507, opp0 := 213697704020, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 26006634507, opp0 := 213697704020, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_361 : DagTree :=
  DagTree.entry 25888579652 76242489347 171941331080 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163327533124, opp0 := 76376707075, next0 := 309514502280, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163327533124, opp0 := 76376707075, next0 := 309514502280, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_362 : DagTree :=
  DagTree.entry 25888579668 76242489355 171941331104 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163327533140, opp0 := 76376707083, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163327533140, opp0 := 76376707083, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_363 : DagTree := DagTree.split p17_ent_361 197829910732 p17_ent_362

private noncomputable def p17_sub_364 : DagTree := DagTree.split p17_ent_360 197813846187 p17_sub_363

private noncomputable def p17_sub_365 : DagTree := DagTree.split p17_sub_359 197813813485 p17_sub_364

private noncomputable def p17_sub_366 : DagTree := DagTree.split p17_sub_356 197381239192 p17_sub_365

noncomputable def p17_chunk_367 : DagTree := p17_sub_366

noncomputable def p17_node_368 : DagTree := DagTree.split p17_chunk_349 197379141894 p17_chunk_367

noncomputable def p17_node_369 : DagTree := DagTree.split p17_node_331 197372850435 p17_node_368

private noncomputable def p17_ent_370 : DagTree :=
  DagTree.entry 25888645188 76242522115 171941429384 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163327598660, opp0 := 76376739843, next0 := 309514600584, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163327598660, opp0 := 76376739843, next0 := 309514600584, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_371 : DagTree :=
  DagTree.entry 25888645204 76242522123 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163327598676, opp0 := 76376739851, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163327598676, opp0 := 76376739851, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_372 : DagTree := DagTree.split p17_ent_370 197830074572 p17_ent_371

private noncomputable def p17_ent_373 : DagTree :=
  DagTree.entry 25888662210 76242507013 171941431304 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p17_ent_374 : DagTree :=
  DagTree.entry 25888662212 76242507011 171941431304 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p17_sub_375 : DagTree := DagTree.split p17_ent_373 197830093514 p17_ent_374

private noncomputable def p17_sub_376 : DagTree := DagTree.split p17_sub_372 197830074612 p17_sub_375

private noncomputable def p17_ent_377 : DagTree :=
  DagTree.entry 25888662226 76242507021 171941431328 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p17_ent_378 : DagTree :=
  DagTree.entry 25888662228 76242507019 171941431328 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p17_sub_379 : DagTree := DagTree.split p17_ent_377 197830093554 p17_ent_378

private noncomputable def p17_ent_380 : DagTree :=
  DagTree.entry 25878175873 76655644738 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25878176385, opp0 := 76655644994, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25878176385, opp0 := 76655644994, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p17_ent_381 : DagTree :=
  DagTree.entry 25878175881 76655644742 172344082704 []

private noncomputable def p17_ent_382 : DagTree :=
  DagTree.entry 25892823234 76640997377 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25892823746, opp0 := 76640997633, next0 := 172344083460, footprint := 3, threats := ⟨195, 520, 129, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25892823746, opp0 := 76640997633, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8254935, 798786, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p17_sub_383 : DagTree := DagTree.split p17_ent_381 198222258585 p17_ent_382

private noncomputable def p17_sub_384 : DagTree := DagTree.split p17_ent_380 198222258565 p17_sub_383

private noncomputable def p17_sub_385 : DagTree := DagTree.split p17_sub_379 197830093556 p17_sub_384

private noncomputable def p17_sub_386 : DagTree := DagTree.split p17_sub_376 197830093516 p17_sub_385

noncomputable def p17_chunk_387 : DagTree := p17_sub_386

private noncomputable def p17_ent_388 : DagTree :=
  DagTree.entry 25892823242 76640997381 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25892823754, opp0 := 76640997637, next0 := 172344083472, footprint := 3, threats := ⟨195, 520, 129, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 25892823754, opp0 := 76640997637, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8254935, 798786, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_389 : DagTree :=
  DagTree.entry 26945609796 75185557507 171941429384 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 164384563268, opp0 := 75319775235, next0 := 309514600584, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 164384563268, opp0 := 75319775235, next0 := 309514600584, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_390 : DagTree := DagTree.split p17_ent_388 198236905946 p17_ent_389

private noncomputable def p17_ent_391 : DagTree :=
  DagTree.entry 26945609812 75185557515 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 164384563284, opp0 := 75319775243, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 164384563284, opp0 := 75319775243, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_392 : DagTree :=
  DagTree.entry 27985241678 74145927569 171941431328 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28119459406, opp0 := 211584881041, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 28119459406, opp0 := 211584881041, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_393 : DagTree := DagTree.split p17_ent_391 198887039220 p17_ent_392

private noncomputable def p17_sub_394 : DagTree := DagTree.split p17_sub_390 198887039180 p17_sub_393

private noncomputable def p17_ent_395 : DagTree :=
  DagTree.entry 28036128776 74095038471 171941429328 [(4, .toTable 6)]

private noncomputable def p17_ent_396 : DagTree :=
  DagTree.entry 28226912450 74306908161 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28226912962, opp0 := 74306908417, next0 := 172344083460, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 28226912962, opp0 := 74306908417, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_397 : DagTree := DagTree.split p17_ent_395 199977558104 p17_ent_396

private noncomputable def p17_ent_398 : DagTree :=
  DagTree.entry 29093032450 73038071233 171941365764 [(4, .toMirror 6)]

private noncomputable def p17_ent_399 : DagTree :=
  DagTree.entry 29093032450 73038135745 171941430276 [(4, .toMirror 6)]

private noncomputable def p17_ent_400 : DagTree :=
  DagTree.entry 31256748040 71008522247 172075532368 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 31256764424, opp0 := 71008522263, next0 := 172075548768, footprint := 18, threats := ⟨50331840, 512, 2, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 31256764424, opp0 := 71008522263, next0 := 172075548768, footprint := 109, threats := ⟨209380454403, 8254943, 798913, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 31256764424, opp0 := 71276957703, next0 := 172343984208, footprint := 3, threats := ⟨195, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 31256764424, opp0 := 71276957703, next0 := 172343984208, footprint := 124, threats := ⟨209430786048, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p17_sub_401 : DagTree := DagTree.split p17_ent_399 201034462726 p17_ent_400

private noncomputable def p17_sub_402 : DagTree := DagTree.split p17_ent_398 201034398214 p17_sub_401

private noncomputable def p17_sub_403 : DagTree := DagTree.split p17_sub_397 200570995142 p17_sub_402

private noncomputable def p17_sub_404 : DagTree := DagTree.split p17_sub_394 199926673006 p17_sub_403

noncomputable def p17_chunk_405 : DagTree := p17_sub_404

noncomputable def p17_node_406 : DagTree := DagTree.split p17_chunk_387 198236905926 p17_chunk_405

private noncomputable def p17_ent_407 : DagTree :=
  DagTree.entry 68721320711 6313176 138537895968 [(2, .toTable 2), (4, .toTable 4), (5, .toTable 6), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343599227655, opp0 := 137445266648, next0 := 550854756384, footprint := 48, threats := ⟨3271557120, 2129920, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 343599227655, opp0 := 137445266648, next0 := 550854756384, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_408 : DagTree :=
  DagTree.entry 68721344666 6320197 138537926944 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69795086490, opp0 := 23097413, next0 := 139628445984, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 69795086490, opp0 := 23097413, next0 := 139628445984, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 1)]

private noncomputable def p17_sub_409 : DagTree := DagTree.split p17_ent_407 207259216679 p17_ent_408

private noncomputable def p17_ent_410 : DagTree :=
  DagTree.entry 68721344922 6385733 138537992736 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69795086746, opp0 := 137445339205, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69795086746, opp0 := 137445339205, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_411 : DagTree :=
  DagTree.entry 68721345946 6386245 138537994272 [(5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69795087770, opp0 := 137445339717, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69795087770, opp0 := 137445339717, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_412 : DagTree := DagTree.split p17_ent_410 207259337658 p17_ent_411

private noncomputable def p17_sub_413 : DagTree := DagTree.split p17_sub_409 207259271610 p17_sub_412

private noncomputable def p17_ent_414 : DagTree :=
  DagTree.entry 68721386247 6345944 138537994272 [(4, .toTable 4), (5, .toTable 6), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343599293191, opp0 := 137445299416, next0 := 550854854688, footprint := 48, threats := ⟨3271557120, 2129920, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 343599293191, opp0 := 137445299416, next0 := 550854854688, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_415 : DagTree :=
  DagTree.entry 68737081349 1069258 138548412688 [(5, .toTable 3)]

private noncomputable def p17_sub_416 : DagTree := DagTree.split p17_ent_414 207259380519 p17_ent_415

private noncomputable def p17_ent_417 : DagTree :=
  DagTree.entry 68742299714 2142349 138554704144 [(5, .toMirror 6)]

private noncomputable def p17_ent_418 : DagTree :=
  DagTree.entry 68737605697 40390784 138588258562 [(5, .toMirror 6)]

private noncomputable def p17_ent_419 : DagTree :=
  DagTree.entry 68754875143 23090392 138588227616 [(2, .toTable 2), (4, .toTable 5), (6, .toTable 5)]

private noncomputable def p17_sub_420 : DagTree := DagTree.split p17_ent_418 207325864259 p17_ent_419

private noncomputable def p17_sub_421 : DagTree := DagTree.split p17_ent_417 207297003858 p17_sub_420

private noncomputable def p17_sub_422 : DagTree := DagTree.split p17_sub_416 207285494037 p17_sub_421

private noncomputable def p17_sub_423 : DagTree := DagTree.split p17_sub_413 207259340218 p17_sub_422

noncomputable def p17_chunk_424 : DagTree := p17_sub_423

private noncomputable def p17_ent_425 : DagTree :=
  DagTree.entry 68754940679 23123160 138588325920 [(4, .toTable 6), (6, .toTable 6)]

private noncomputable def p17_ent_426 : DagTree :=
  DagTree.entry 68738089613 106959186 138655310880 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68872307341, opp0 := 1180701010, next0 := 139863270432, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68872307341, opp0 := 1180701010, next0 := 139863270432, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_427 : DagTree := DagTree.split p17_ent_425 207343266599 p17_ent_426

private noncomputable def p17_ent_428 : DagTree :=
  DagTree.entry 68738123405 106983762 138655369248 [(5, .toTable 4)]

private noncomputable def p17_ent_429 : DagTree :=
  DagTree.entry 68756447261 88657986 138655367328 [(2, .toTable 6), (4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p17_sub_430 : DagTree := DagTree.split p17_ent_428 207393492653 p17_ent_429

private noncomputable def p17_sub_431 : DagTree := DagTree.split p17_sub_427 207393400493 p17_sub_430

private noncomputable def p17_ent_432 : DagTree :=
  DagTree.entry 68771659907 69316684 138651238672 [(5, .toTable 5)]

private noncomputable def p17_ent_433 : DagTree :=
  DagTree.entry 68823547906 151519425 138785329412 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p17_sub_434 : DagTree := DagTree.split p17_ent_432 207422898579 p17_ent_433

private noncomputable def p17_ent_435 : DagTree :=
  DagTree.entry 68823548418 151519681 138785330180 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p17_ent_436 : DagTree :=
  DagTree.entry 68823560200 155729927 138789552208 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560264, opp0 := 155729943, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560264, opp0 := 155729943, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 155729991, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 155729991, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 424165383, next0 := 139057987680, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 424165383, next0 := 139057987680, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p17_ent_437 : DagTree :=
  DagTree.entry 68823568392 155721735 138789552208 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p17_sub_438 : DagTree := DagTree.split p17_ent_436 207613112408 p17_ent_437

private noncomputable def p17_sub_439 : DagTree := DagTree.split p17_ent_435 207608878598 p17_sub_438

private noncomputable def p17_sub_440 : DagTree := DagTree.split p17_sub_434 207608877318 p17_sub_439

private noncomputable def p17_sub_441 : DagTree := DagTree.split p17_sub_431 207411814589 p17_sub_440

noncomputable def p17_chunk_442 : DagTree := p17_sub_441

noncomputable def p17_node_443 : DagTree := DagTree.split p17_chunk_424 207343102759 p17_chunk_442

noncomputable def p17_node_444 : DagTree := DagTree.split p17_node_406 203332280408 p17_node_443

noncomputable def p17_node_445 : DagTree := DagTree.split p17_node_369 197829910772 p17_node_444

private noncomputable def p17_ent_446 : DagTree :=
  DagTree.entry 68823568520 155721799 138789552400 []

private noncomputable def p17_ent_447 : DagTree :=
  DagTree.entry 68823560196 155762691 138789584968 [(0, .toTable 5), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_sub_448 : DagTree := DagTree.split p17_ent_446 207613120920 p17_ent_447

private noncomputable def p17_ent_449 : DagTree :=
  DagTree.entry 68823560204 155762755 138789585040 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625740, opp0 := 155762771, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625740, opp0 := 155762771, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 155828291, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 155828291, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424198211, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424198211, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_ent_450 : DagTree :=
  DagTree.entry 68823560204 155828227 138789650512 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560268, opp0 := 155828243, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560268, opp0 := 155828243, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 155828291, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 155828291, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424263683, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 66560, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424263683, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8188895, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_451 : DagTree := DagTree.split p17_ent_449 207613145244 p17_ent_450

private noncomputable def p17_sub_452 : DagTree := DagTree.split p17_sub_448 207613145164 p17_sub_451

private noncomputable def p17_ent_453 : DagTree :=
  DagTree.entry 68823625736 155762695 138789650512 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625800, opp0 := 155762711, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625800, opp0 := 155762711, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625752, opp0 := 155762759, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68823625752, opp0 := 155762759, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823625752, opp0 := 424198151, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68823625752, opp0 := 424198151, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_454 : DagTree :=
  DagTree.entry 68827750421 151638090 138789650592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69096185877, opp0 := 151638218, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69096185877, opp0 := 151638218, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_455 : DagTree := DagTree.split p17_ent_453 207613276248 p17_ent_454

private noncomputable def p17_ent_456 : DagTree :=
  DagTree.entry 68827754504 151633927 138789650512 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754568, opp0 := 151633943, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68827754568, opp0 := 151633943, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 151633991, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 151633991, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420069383, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420069383, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_ent_457 : DagTree :=
  DagTree.entry 68827820040 151568583 138789650704 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p17_sub_458 : DagTree := DagTree.split p17_ent_456 207617405016 p17_ent_457

private noncomputable def p17_sub_459 : DagTree := DagTree.split p17_sub_455 207617401013 p17_sub_458

private noncomputable def p17_sub_460 : DagTree := DagTree.split p17_sub_452 207613210716 p17_sub_459

noncomputable def p17_chunk_461 : DagTree := p17_sub_460

private noncomputable def p17_ent_462 : DagTree :=
  DagTree.entry 68855530246 119537865 138785330192 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p17_ent_463 : DagTree :=
  DagTree.entry 68855529626 123732037 138789523744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533722, opp0 := 123732293, next0 := 138789528096, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855533722, opp0 := 123732293, next0 := 138789528096, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 392167493, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 65536, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 392167493, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1197473861, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1197473861, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_sub_464 : DagTree := DagTree.split p17_ent_462 207640860438 p17_ent_463

private noncomputable def p17_ent_465 : DagTree :=
  DagTree.entry 68859724033 119537858 138789523972 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 119541954, next0 := 138789528072, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 119541954, next0 := 138789528072, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 387973314, next0 := 139057959432, footprint := 36, threats := ⟨3221237760, 8, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 387973314, next0 := 139057959432, footprint := 91, threats := ⟨206209548483, 8255447, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 1193279682, next0 := 139863265800, footprint := 20, threats := ⟨50343936, 2130440, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 1193279682, next0 := 139863265800, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_466 : DagTree :=
  DagTree.entry 68859724033 119538368 138789524482 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 119539392, next0 := 138789529602, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 119539392, next0 := 138789529602, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 387973824, next0 := 139057964034, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 387973824, next0 := 139057964034, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 1193280192, next0 := 139863270402, footprint := 18, threats := ⟨50331840, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 1193280192, next0 := 139863270402, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_467 : DagTree := DagTree.split p17_ent_465 207649248005 p17_ent_466

private noncomputable def p17_sub_468 : DagTree := DagTree.split p17_sub_464 207645053370 p17_sub_467

private noncomputable def p17_ent_469 : DagTree :=
  DagTree.entry 68859724545 119537862 138789524488 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728641, opp0 := 119538886, next0 := 138789529608, footprint := 48, threats := ⟨3271557120, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859728641, opp0 := 119538886, next0 := 138789529608, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725569, opp0 := 387973318, next0 := 139057960968, footprint := 36, threats := ⟨3221237760, 0, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859725569, opp0 := 387973318, next0 := 139057960968, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725569, opp0 := 1193279686, next0 := 139863267336, footprint := 20, threats := ⟨50343936, 2129920, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859725569, opp0 := 1193279686, next0 := 139863267336, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_470 : DagTree :=
  DagTree.entry 68859724561 119537870 138789524512 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728657, opp0 := 119538894, next0 := 138789529632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859728657, opp0 := 119538894, next0 := 138789529632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 119541966, next0 := 138789529632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 119541966, next0 := 138789529632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 387973326, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 387973326, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 1193279694, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859725585, opp0 := 1193279694, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_471 : DagTree := DagTree.split p17_ent_469 207649249033 p17_ent_470

private noncomputable def p17_ent_472 : DagTree :=
  DagTree.entry 68823560200 419971079 139053793360 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560264, opp0 := 419971095, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2129920, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68823560264, opp0 := 419971095, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 6125535, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 419971143, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2129920, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 419971143, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 6125535, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 424165383, next0 := 139057987680, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68823560216, opp0 := 424165383, next0 := 139057987680, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p17_ent_473 : DagTree :=
  DagTree.entry 68823568392 419962887 139053793360 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (2, .toTable 6), (3, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p17_ent_474 : DagTree :=
  DagTree.entry 68823568520 419962951 139053793552 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827762824, opp0 := 419963207, next0 := 139057988112, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 68827762824, opp0 := 419963207, next0 := 139057988112, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_475 : DagTree := DagTree.split p17_ent_473 207877361752 p17_ent_474

private noncomputable def p17_sub_476 : DagTree := DagTree.split p17_ent_472 207877353560 p17_sub_475

private noncomputable def p17_sub_477 : DagTree := DagTree.split p17_sub_471 207649249073 p17_sub_476

private noncomputable def p17_sub_478 : DagTree := DagTree.split p17_sub_468 207649248515 p17_sub_477

noncomputable def p17_chunk_479 : DagTree := p17_sub_478

noncomputable def p17_node_480 : DagTree := DagTree.split p17_chunk_461 207617470744 p17_chunk_479

private noncomputable def p17_ent_481 : DagTree :=
  DagTree.entry 68823556117 420007946 139053826144 [(1, .toTable 3), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750421, opp0 := 420073482, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750421, opp0 := 420073482, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (6, .toTable 1)]

private noncomputable def p17_ent_482 : DagTree :=
  DagTree.entry 68823560204 424198147 139058020432 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560268, opp0 := 424198163, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68823560268, opp0 := 424198163, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424198211, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424198211, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424263683, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 66560, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68823560220, opp0 := 424263683, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8188895, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_483 : DagTree := DagTree.split p17_ent_481 207877382261 p17_ent_482

private noncomputable def p17_ent_484 : DagTree :=
  DagTree.entry 68827750421 420008010 139058020512 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827815957, opp0 := 420008138, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827815957, opp0 := 420008138, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_ent_485 : DagTree :=
  DagTree.entry 68827754504 420003847 139058020432 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754568, opp0 := 420003863, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68827754568, opp0 := 420003863, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420003911, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420003911, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420069383, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68827754520, opp0 := 420069383, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_sub_486 : DagTree := DagTree.split p17_ent_484 207885770933 p17_ent_485

private noncomputable def p17_sub_487 : DagTree := DagTree.split p17_sub_483 207881580636 p17_sub_486

private noncomputable def p17_ent_488 : DagTree :=
  DagTree.entry 68855533722 387981381 139053777184 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855550106, opp0 := 387981637, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 532480, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855550106, opp0 := 387981637, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 387997765, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 548864, 262144, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 387997765, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 7706591, 536771, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 392175685, next0 := 139057971744, footprint := 36, threats := ⟨3221237760, 65536, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 392175685, next0 := 139057971744, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 1461723205, next0 := 140127519264, footprint := 12, threats := ⟨798720, 536641, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855533978, opp0 := 1461723205, next0 := 140127519264, footprint := 115, threats := ⟨209429987523, 7718814, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_ent_489 : DagTree :=
  DagTree.entry 68859724033 387973312 139057959426 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 387973314, next0 := 139057959432, footprint := 36, threats := ⟨3221237760, 8, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859724037, opp0 := 387973314, next0 := 139057959432, footprint := 91, threats := ⟨206209548483, 8255447, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 387973824, next0 := 139057964034, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 387973824, next0 := 139057964034, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724545, opp0 := 1461715136, next0 := 140131701762, footprint := 6, threats := ⟨12480, 8, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68859724545, opp0 := 1461715136, next0 := 140131701762, footprint := 121, threats := ⟨209430773763, 8255447, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 137826926784, next0 := 276496916994, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68859728129, opp0 := 137826926784, next0 := 276496916994, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_490 : DagTree := DagTree.split p17_ent_488 207909310906 p17_ent_489

private noncomputable def p17_ent_491 : DagTree :=
  DagTree.entry 69091991557 151638082 139053891720 [(0, .toTable 3), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69096185861, opp0 := 151638210, next0 := 139058086152, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69096185861, opp0 := 151638210, next0 := 139058086152, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091991565, opp0 := 155832386, next0 := 139058086032, footprint := 33, threats := ⟨3221225475, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 69091991565, opp0 := 155832386, next0 := 139058086032, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_ent_492 : DagTree :=
  DagTree.entry 69091991557 155832322 139058085960 [(0, .toTable 5), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69091991565, opp0 := 155832386, next0 := 139058086032, footprint := 33, threats := ⟨3221225475, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 69091991565, opp0 := 155832386, next0 := 139058086032, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_493 : DagTree :=
  DagTree.entry 69096185861 151638090 139058086032 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69096185989, opp0 := 151638106, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69096185989, opp0 := 151638106, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69096185877, opp0 := 151638218, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69096185877, opp0 := 151638218, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_494 : DagTree := DagTree.split p17_ent_492 208150077517 p17_ent_493

private noncomputable def p17_sub_495 : DagTree := DagTree.split p17_ent_491 208145883277 p17_sub_494

private noncomputable def p17_sub_496 : DagTree := DagTree.split p17_sub_490 207917683459 p17_sub_495

private noncomputable def p17_sub_497 : DagTree := DagTree.split p17_sub_487 207885774936 p17_sub_496

noncomputable def p17_chunk_498 : DagTree := p17_sub_497

private noncomputable def p17_ent_499 : DagTree :=
  DagTree.entry 68739178501 1074811082 139624251664 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739178757, opp0 := 1074811098, next0 := 139624251936, footprint := 12, threats := ⟨798720, 2663050, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68739178757, opp0 := 1074811098, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 5592405, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739178517, opp0 := 1074876618, next0 := 139624317216, footprint := 10, threats := ⟨786624, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 3) ({ w := 7, h := 5, mine0 := 68739178517, opp0 := 1074876618, next0 := 139624317216, footprint := 117, threats := ⟨209429999619, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739178517, opp0 := 1079005386, next0 := 139628445984, footprint := 6, threats := ⟨12480, 0, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 68739178517, opp0 := 1079005386, next0 := 139628445984, footprint := 121, threats := ⟨209430773763, 8255455, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_500 : DagTree :=
  DagTree.entry 68739179013 1074811338 139624252432 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739180037, opp0 := 1074811354, next0 := 139624253472, footprint := 12, threats := ⟨798720, 2662530, 66, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68739180037, opp0 := 1074811354, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 5592925, 798849, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1074812362, next0 := 139624253472, footprint := 12, threats := ⟨798720, 2662530, 66, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1074812362, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 5592925, 798849, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1074876874, next0 := 139624317984, footprint := 10, threats := ⟨786624, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1074876874, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1079005642, next0 := 139628446752, footprint := 6, threats := ⟨12480, 0, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68739179029, opp0 := 1079005642, next0 := 139628446752, footprint := 121, threats := ⟨209430773763, 8255455, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_501 : DagTree := DagTree.split p17_ent_499 208363430165 p17_ent_500

private noncomputable def p17_ent_502 : DagTree :=
  DagTree.entry 68805197832 1109393415 139724853328 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68805201928, opp0 := 1109393479, next0 := 139724857488, footprint := 9, threats := ⟨786435, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 68805201928, opp0 := 1109393479, next0 := 139724857488, footprint := 118, threats := ⟨209429999808, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68805197896, opp0 := 1109397511, next0 := 139724857488, footprint := 9, threats := ⟨786435, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 68805197896, opp0 := 1109397511, next0 := 139724857488, footprint := 118, threats := ⟨209429999808, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 6), (6, .toTable 0)]

private noncomputable def p17_ent_503 : DagTree :=
  DagTree.entry 68805197896 1109393431 139724853408 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_504 : DagTree := DagTree.split p17_ent_502 208530051160 p17_ent_503

private noncomputable def p17_sub_505 : DagTree := DagTree.split p17_sub_501 208363431445 p17_sub_504

private noncomputable def p17_ent_506 : DagTree :=
  DagTree.entry 68806287877 1108365770 139724915728 []

private noncomputable def p17_ent_507 : DagTree :=
  DagTree.entry 68805197848 1113587719 139729047648 [(1, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73100165144, opp0 := 3261071367, next0 := 146171498592, footprint := 6, threats := ⟨12480, 33280, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 73100165144, opp0 := 3261071367, next0 := 146171498592, footprint := 121, threats := ⟨209430773763, 8222175, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343683104792, opp0 := 138552541191, next0 := 552045908064, footprint := 6, threats := ⟨12480, 512, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 343683104792, opp0 := 138552541191, next0 := 552045908064, footprint := 121, threats := ⟨209430773763, 8254943, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_508 : DagTree := DagTree.split p17_ent_506 208531203605 p17_ent_507

private noncomputable def p17_ent_509 : DagTree :=
  DagTree.entry 68805197848 1243611143 139859071072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68805201944, opp0 := 1243611207, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68805201944, opp0 := 1243611207, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68805197912, opp0 := 1243615239, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 536706, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68805197912, opp0 := 1243615239, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7718749, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p17_ent_510 : DagTree :=
  DagTree.entry 68805197912 1247805447 139863265440 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_511 : DagTree :=
  DagTree.entry 68823588865 1225347136 139859198082 [(5, .toMirror 5)]

private noncomputable def p17_sub_512 : DagTree := DagTree.split p17_ent_510 208668463352 p17_ent_511

private noncomputable def p17_sub_513 : DagTree := DagTree.split p17_ent_509 208664268920 p17_sub_512

private noncomputable def p17_sub_514 : DagTree := DagTree.split p17_sub_508 208534245496 p17_sub_513

private noncomputable def p17_sub_515 : DagTree := DagTree.split p17_sub_505 208530051304 p17_sub_514

noncomputable def p17_chunk_516 : DagTree := p17_sub_515

noncomputable def p17_node_517 : DagTree := DagTree.split p17_chunk_498 208154271893 p17_chunk_516

noncomputable def p17_node_518 : DagTree := DagTree.split p17_node_480 207877362072 p17_node_517

private noncomputable def p17_ent_519 : DagTree :=
  DagTree.entry 68823588867 1229541440 139863392388 [(5, .toTable 0)]

private noncomputable def p17_ent_520 : DagTree :=
  DagTree.entry 68827779220 1225351243 139863392544 [(5, .toTable 5)]

private noncomputable def p17_sub_521 : DagTree := DagTree.split p17_ent_519 208686981255 p17_ent_520

private noncomputable def p17_ent_522 : DagTree :=
  DagTree.entry 68855529626 1193279557 139859071264 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533722, opp0 := 1193279813, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 2662912, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68855533722, opp0 := 1193279813, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 5592543, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1197473861, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1197473861, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1461715013, next0 := 140127506976, footprint := 12, threats := ⟨798720, 536641, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855529882, opp0 := 1461715013, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7718814, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p17_ent_523 : DagTree :=
  DagTree.entry 68872341133 1180725586 139863328800 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71019824781, opp0 := 1180791122, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2162688, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 71019824781, opp0 := 1180791122, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68872406669, opp0 := 3328209234, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68872406669, opp0 := 3328209234, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68872406669, opp0 := 138619679058, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68872406669, opp0 := 138619679058, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_524 : DagTree := DagTree.split p17_ent_522 208714600890 p17_ent_523

private noncomputable def p17_sub_525 : DagTree := DagTree.split p17_sub_521 208691171764 p17_sub_524

private noncomputable def p17_ent_526 : DagTree :=
  DagTree.entry 68890681601 1158189760 139859133442 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_ent_527 : DagTree :=
  DagTree.entry 68890681603 1158190784 139859134468 []

private noncomputable def p17_sub_528 : DagTree := DagTree.split p17_ent_526 208749815043 p17_ent_527

private noncomputable def p17_ent_529 : DagTree :=
  DagTree.entry 68890681601 1158254784 139859198466 [(1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_ent_530 : DagTree :=
  DagTree.entry 68890681603 1158255296 139859198980 []

private noncomputable def p17_ent_531 : DagTree :=
  DagTree.entry 68890681601 1162383552 139863327234 [(1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_sub_532 : DagTree := DagTree.split p17_ent_530 208749880583 p17_ent_531

private noncomputable def p17_sub_533 : DagTree := DagTree.split p17_ent_529 208749880067 p17_sub_532

private noncomputable def p17_sub_534 : DagTree := DagTree.split p17_sub_528 208749816071 p17_sub_533

private noncomputable def p17_sub_535 : DagTree := DagTree.split p17_sub_525 208735669933 p17_sub_534

noncomputable def p17_chunk_536 : DagTree := p17_sub_535

private noncomputable def p17_ent_537 : DagTree :=
  DagTree.entry 68890681603 1162384064 139863327748 []

private noncomputable def p17_ent_538 : DagTree :=
  DagTree.entry 68890681603 1162449088 139863392772 []

private noncomputable def p17_sub_539 : DagTree := DagTree.split p17_ent_537 208754009351 p17_ent_538

private noncomputable def p17_ent_540 : DagTree :=
  DagTree.entry 68771128772 1546129923 140127520776 []

private noncomputable def p17_ent_541 : DagTree :=
  DagTree.entry 68805197912 1512046599 140127506592 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_542 : DagTree := DagTree.split p17_ent_540 208898649548 p17_ent_541

private noncomputable def p17_sub_543 : DagTree := DagTree.split p17_sub_539 208754074375 p17_sub_542

private noncomputable def p17_ent_544 : DagTree :=
  DagTree.entry 68890681601 1426624704 140127568386 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_ent_545 : DagTree :=
  DagTree.entry 68890681603 1426625216 140127568900 []

private noncomputable def p17_sub_546 : DagTree := DagTree.split p17_ent_544 209018249987 p17_ent_545

private noncomputable def p17_ent_547 : DagTree :=
  DagTree.entry 68890681603 1426690240 140127633924 []

private noncomputable def p17_ent_548 : DagTree :=
  DagTree.entry 68890681603 1430819008 140131762692 []

private noncomputable def p17_ent_549 : DagTree :=
  DagTree.entry 68894925462 1426642249 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p17_sub_550 : DagTree := DagTree.split p17_ent_548 209022444295 p17_ent_549

private noncomputable def p17_sub_551 : DagTree := DagTree.split p17_ent_547 209018315527 p17_sub_550

private noncomputable def p17_sub_552 : DagTree := DagTree.split p17_sub_546 209018250503 p17_sub_551

private noncomputable def p17_sub_553 : DagTree := DagTree.split p17_sub_543 208932704504 p17_sub_552

noncomputable def p17_chunk_554 : DagTree := p17_sub_553

noncomputable def p17_node_555 : DagTree := DagTree.split p17_chunk_536 208754008835 p17_chunk_554

private noncomputable def p17_ent_556 : DagTree :=
  DagTree.entry 69163295382 1158272329 140131829792 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p17_ent_557 : DagTree :=
  DagTree.entry 69794554369 2658752 139607475202 [(4, .toMirror 6)]

private noncomputable def p17_sub_558 : DagTree := DagTree.split p17_ent_556 209295125174 p17_ent_557

private noncomputable def p17_ent_559 : DagTree :=
  DagTree.entry 69828616967 90199256 139729078304 []

private noncomputable def p17_ent_560 : DagTree :=
  DagTree.entry 69897302020 155762699 139863326800 [(5, .toTable 5)]

private noncomputable def p17_sub_561 : DagTree := DagTree.split p17_ent_559 209557695271 p17_ent_560

private noncomputable def p17_sub_562 : DagTree := DagTree.split p17_sub_558 209402029571 p17_sub_561

private noncomputable def p17_ent_563 : DagTree :=
  DagTree.entry 69897297941 424202250 140131762272 [(5, .toTable 5)]

private noncomputable def p17_ent_564 : DagTree :=
  DagTree.entry 70165733381 155832330 140131827792 [(5, .toTable 5)]

private noncomputable def p17_sub_565 : DagTree := DagTree.split p17_ent_563 210029060213 p17_ent_564

private noncomputable def p17_ent_566 : DagTree :=
  DagTree.entry 68771119308 3290959875 141872341264 [(0, .toTable 1), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p17_ent_567 : DagTree :=
  DagTree.entry 68771119564 3290959891 141872341536 []

private noncomputable def p17_ent_568 : DagTree :=
  DagTree.entry 68771119564 3290968067 141872349712 []

private noncomputable def p17_sub_569 : DagTree := DagTree.split p17_ent_567 210643461100 p17_ent_568

private noncomputable def p17_sub_570 : DagTree := DagTree.split p17_ent_566 210643460572 p17_sub_569

private noncomputable def p17_sub_571 : DagTree := DagTree.split p17_sub_565 210297561173 p17_sub_570

private noncomputable def p17_sub_572 : DagTree := DagTree.split p17_sub_562 209760628820 p17_sub_571

noncomputable def p17_chunk_573 : DagTree := p17_sub_572

private noncomputable def p17_ent_574 : DagTree :=
  DagTree.entry 68771119564 3295154179 141876535824 []

private noncomputable def p17_ent_575 : DagTree :=
  DagTree.entry 68775313612 3290960131 141876535824 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_sub_576 : DagTree := DagTree.split p17_ent_574 210647655388 p17_ent_575

private noncomputable def p17_ent_577 : DagTree :=
  DagTree.entry 68775321804 3290960147 141876544032 [(4, .toTable 1)]

private noncomputable def p17_ent_578 : DagTree :=
  DagTree.entry 68775329996 3290968323 141876560400 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p17_sub_579 : DagTree := DagTree.split p17_ent_577 210651865836 p17_ent_578

private noncomputable def p17_sub_580 : DagTree := DagTree.split p17_sub_576 210651849436 p17_sub_579

private noncomputable def p17_ent_581 : DagTree :=
  DagTree.entry 68775395532 3291001091 141876658704 [(0, .toTable 4), (1, .toTable 4), (4, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p17_ent_582 : DagTree :=
  DagTree.entry 68771119564 3425177603 142006559248 []

private noncomputable def p17_sub_583 : DagTree := DagTree.split p17_ent_581 210652054236 p17_ent_582

private noncomputable def p17_ent_584 : DagTree :=
  DagTree.entry 68771128772 3425178115 142006568968 []

private noncomputable def p17_ent_585 : DagTree :=
  DagTree.entry 68775314124 3425177859 142010754064 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 2)]

private noncomputable def p17_ent_586 : DagTree :=
  DagTree.entry 68775322316 3425177875 142010762272 [(1, .toTable 6), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68775323340, opp0 := 3693613331, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68775323340, opp0 := 3693613331, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p17_sub_587 : DagTree := DagTree.split p17_ent_585 210786068188 p17_ent_586

private noncomputable def p17_sub_588 : DagTree := DagTree.split p17_ent_584 210777697740 p17_sub_587

private noncomputable def p17_sub_589 : DagTree := DagTree.split p17_sub_583 210777678812 p17_sub_588

private noncomputable def p17_sub_590 : DagTree := DagTree.split p17_sub_580 210651890396 p17_sub_589

noncomputable def p17_chunk_591 : DagTree := p17_sub_590

noncomputable def p17_node_592 : DagTree := DagTree.split p17_chunk_573 210643469276 p17_chunk_591

noncomputable def p17_node_593 : DagTree := DagTree.split p17_node_555 209026755254 p17_node_592

noncomputable def p17_node_594 : DagTree := DagTree.split p17_node_518 208682786947 p17_node_593

noncomputable def p17_node_595 : DagTree := DagTree.split p17_node_445 207613120600 p17_node_594

noncomputable def p17_node_596 : DagTree := DagTree.split p17_node_296 196701827337 p17_node_595

private noncomputable def p17_ent_597 : DagTree :=
  DagTree.entry 68775322316 3425178883 142010763280 [(0, .toTable 6), (2, .toTable 0), (4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p17_ent_598 : DagTree :=
  DagTree.entry 68775322332 3425195267 142010779680 [(2, .toTable 2), (4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7720162563, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7720162563, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_599 : DagTree := DagTree.split p17_ent_597 210786085596 p17_ent_598

private noncomputable def p17_ent_600 : DagTree :=
  DagTree.entry 68775323340 3425194259 142010779680 [(2, .toTable 2)]

private noncomputable def p17_ent_601 : DagTree :=
  DagTree.entry 68775330508 3425186051 142010778640 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p17_sub_602 : DagTree := DagTree.split p17_ent_600 210786103020 p17_ent_601

private noncomputable def p17_sub_603 : DagTree := DagTree.split p17_sub_599 210786102012 p17_sub_602

private noncomputable def p17_ent_604 : DagTree :=
  DagTree.entry 68775331532 3425186067 142010779680 [(2, .toTable 2)]

private noncomputable def p17_ent_605 : DagTree :=
  DagTree.entry 68775387868 3425228035 142010877984 [(4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365322460, opp0 := 7720195331, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365322460, opp0 := 7720195331, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_606 : DagTree := DagTree.split p17_ent_604 210786111212 p17_ent_605

private noncomputable def p17_ent_607 : DagTree :=
  DagTree.entry 68775388876 3425227027 142010877984 [(4, .toTable 6)]

private noncomputable def p17_ent_608 : DagTree :=
  DagTree.entry 68775396044 3425218819 142010876944 [(0, .toTable 1), (1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p17_sub_609 : DagTree := DagTree.split p17_ent_607 210786266860 p17_ent_608

private noncomputable def p17_sub_610 : DagTree := DagTree.split p17_sub_606 210786265852 p17_sub_609

private noncomputable def p17_sub_611 : DagTree := DagTree.split p17_sub_603 210786109148 p17_sub_610

noncomputable def p17_chunk_612 : DagTree := p17_sub_611

private noncomputable def p17_ent_613 : DagTree :=
  DagTree.entry 68775397068 3425218835 142010877984 [(4, .toTable 6)]

private noncomputable def p17_ent_614 : DagTree :=
  DagTree.entry 68805197912 3391094791 142006554784 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_615 : DagTree := DagTree.split p17_ent_613 210786275052 p17_ent_614

private noncomputable def p17_ent_616 : DagTree :=
  DagTree.entry 68823588871 3377025088 142010876040 [(0, .toTable 5)]

private noncomputable def p17_ent_617 : DagTree :=
  DagTree.entry 68855529878 3340763209 142006555168 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533974, opp0 := 3344957513, next0 := 142010753568, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68855533974, opp0 := 3344957513, next0 := 142010753568, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855533974, opp0 := 3609198665, next0 := 142274994720, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 68855533974, opp0 := 3609198665, next0 := 142274994720, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p17_sub_618 : DagTree := DagTree.split p17_ent_616 210834464911 p17_ent_617

private noncomputable def p17_sub_619 : DagTree := DagTree.split p17_sub_615 210811752696 p17_sub_618

private noncomputable def p17_ent_620 : DagTree :=
  DagTree.entry 68855530902 3340763721 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855534998, opp0 := 3344958025, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68855534998, opp0 := 3344958025, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855534998, opp0 := 3609199177, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 68855534998, opp0 := 3609199177, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_ent_621 : DagTree :=
  DagTree.entry 68855531278 3340763345 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535374, opp0 := 3344957649, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68855535374, opp0 := 3344957649, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535374, opp0 := 3609198801, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 532608, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 68855535374, opp0 := 3609198801, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7722847, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_sub_622 : DagTree := DagTree.split p17_ent_620 210862087606 p17_ent_621

private noncomputable def p17_ent_623 : DagTree :=
  DagTree.entry 68855531290 3340763333 142006556704 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535386, opp0 := 3344957637, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68855535386, opp0 := 3344957637, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855535386, opp0 := 3609198789, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 532608, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 68855535386, opp0 := 3609198789, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7722847, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_ent_624 : DagTree :=
  DagTree.entry 68890681601 3305672896 142006616578 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p17_ent_625 : DagTree :=
  DagTree.entry 68890681603 3305673408 142006617092 []

private noncomputable def p17_sub_626 : DagTree := DagTree.split p17_ent_624 210897298179 p17_ent_625

private noncomputable def p17_sub_627 : DagTree := DagTree.split p17_ent_623 210862087994 p17_sub_626

private noncomputable def p17_sub_628 : DagTree := DagTree.split p17_sub_622 210862087982 p17_sub_627

private noncomputable def p17_sub_629 : DagTree := DagTree.split p17_sub_619 210862085046 p17_sub_628

noncomputable def p17_chunk_630 : DagTree := p17_sub_629

noncomputable def p17_node_631 : DagTree := DagTree.split p17_chunk_612 210786272988 p17_chunk_630

private noncomputable def p17_ent_632 : DagTree :=
  DagTree.entry 68890681603 3305738432 142006682116 []

private noncomputable def p17_ent_633 : DagTree :=
  DagTree.entry 68890681603 3309867200 142010810884 []

private noncomputable def p17_sub_634 : DagTree := DagTree.split p17_ent_632 210897363719 p17_ent_633

private noncomputable def p17_ent_635 : DagTree :=
  DagTree.entry 68909531340 3290960643 142010754064 [(2, .toTable 2)]

private noncomputable def p17_ent_636 : DagTree :=
  DagTree.entry 68909547724 3290968339 142010778144 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77499482316, opp0 := 7585935635, next0 := 154895680032, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77499482316, opp0 := 7585935635, next0 := 154895680032, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_637 : DagTree := DagTree.split p17_ent_635 210920285404 p17_ent_636

private noncomputable def p17_sub_638 : DagTree := DagTree.split p17_sub_634 210901492487 p17_sub_637

private noncomputable def p17_ent_639 : DagTree :=
  DagTree.entry 68909547724 3290968835 142010778640 [(0, .toTable 1), (1, .toTable 6), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p17_ent_640 : DagTree :=
  DagTree.entry 68909548748 3290968851 142010779680 [(2, .toTable 2)]

private noncomputable def p17_sub_641 : DagTree := DagTree.split p17_ent_639 210920326364 p17_ent_640

private noncomputable def p17_ent_642 : DagTree :=
  DagTree.entry 68909613260 3291001107 142010876448 [(1, .toTable 1), (4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77499547852, opp0 := 7585968403, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77499547852, opp0 := 7585968403, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_ent_643 : DagTree :=
  DagTree.entry 68909613260 3291001603 142010876944 [(0, .toTable 1), (1, .toTable 6), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p17_ent_644 : DagTree :=
  DagTree.entry 68909614284 3291001619 142010877984 [(4, .toTable 6)]

private noncomputable def p17_sub_645 : DagTree := DagTree.split p17_ent_643 210920490204 p17_ent_644

private noncomputable def p17_sub_646 : DagTree := DagTree.split p17_ent_642 210920489708 p17_sub_645

private noncomputable def p17_sub_647 : DagTree := DagTree.split p17_sub_641 210920328428 p17_sub_646

private noncomputable def p17_sub_648 : DagTree := DagTree.split p17_sub_638 210920325868 p17_sub_647

noncomputable def p17_chunk_649 : DagTree := p17_sub_648

private noncomputable def p17_ent_650 : DagTree :=
  DagTree.entry 68775322316 3693613315 142279197712 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68775323340, opp0 := 3693613331, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68775323340, opp0 := 3693613331, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 6), (2, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p17_ent_651 : DagTree :=
  DagTree.entry 68775323076 3693613571 142279198728 []

private noncomputable def p17_sub_652 : DagTree := DagTree.split p17_ent_650 211054520028 p17_ent_651

private noncomputable def p17_ent_653 : DagTree :=
  DagTree.entry 68775323340 3693629699 142279215120 [(2, .toTable 2)]

private noncomputable def p17_ent_654 : DagTree :=
  DagTree.entry 68775331532 3693621507 142279215120 [(2, .toTable 2)]

private noncomputable def p17_sub_655 : DagTree := DagTree.split p17_ent_653 211054538460 p17_ent_654

private noncomputable def p17_sub_656 : DagTree := DagTree.split p17_sub_652 211054521804 p17_sub_655

private noncomputable def p17_ent_657 : DagTree :=
  DagTree.entry 68775388876 3693662467 142279313424 [(0, .toTable 6)]

private noncomputable def p17_ent_658 : DagTree :=
  DagTree.entry 68775397068 3693654275 142279313424 [(0, .toTable 6)]

private noncomputable def p17_sub_659 : DagTree := DagTree.split p17_ent_657 211054702300 p17_ent_658

private noncomputable def p17_ent_660 : DagTree :=
  DagTree.entry 68890681603 3574108352 142275052036 []

private noncomputable def p17_ent_661 : DagTree :=
  DagTree.entry 68909548748 3559404291 142279215120 [(2, .toTable 2)]

private noncomputable def p17_ent_662 : DagTree :=
  DagTree.entry 68909614284 3559437059 142279313424 [(0, .toTable 6)]

private noncomputable def p17_sub_663 : DagTree := DagTree.split p17_ent_661 211188763868 p17_ent_662

private noncomputable def p17_sub_664 : DagTree := DagTree.split p17_ent_660 211165733639 p17_sub_663

private noncomputable def p17_sub_665 : DagTree := DagTree.split p17_sub_659 211054710492 p17_sub_664

private noncomputable def p17_sub_666 : DagTree := DagTree.split p17_sub_656 211054546652 p17_sub_665

noncomputable def p17_chunk_667 : DagTree := p17_sub_666

noncomputable def p17_node_668 : DagTree := DagTree.split p17_chunk_649 210920492268 p17_chunk_667

noncomputable def p17_node_669 : DagTree := DagTree.split p17_node_631 210897298695 p17_node_668

private noncomputable def p17_ent_670 : DagTree :=
  DagTree.entry 69043765964 3425187075 142279215120 [(0, .toTable 6), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633700556, opp0 := 7720154371, next0 := 155164117008, footprint := 33, threats := ⟨3221225475, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77633700556, opp0 := 7720154371, next0 := 155164117008, footprint := 94, threats := ⟨206209560768, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_671 : DagTree :=
  DagTree.entry 69043831500 3425219843 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77633766092, opp0 := 7720187139, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77633766092, opp0 := 7720187139, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_672 : DagTree := DagTree.split p17_ent_670 211322981084 p17_ent_671

private noncomputable def p17_ent_673 : DagTree :=
  DagTree.entry 69045870600 3423113223 142279245904 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69045936136, opp0 := 3423113239, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69045936136, opp0 := 3423113239, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69045870616, opp0 := 3423178759, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69045870616, opp0 := 3423178759, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p17_ent_674 : DagTree :=
  DagTree.entry 69163295382 3305754953 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77753229974, opp0 := 7600722249, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77753229974, opp0 := 7600722249, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_sub_675 : DagTree := DagTree.split p17_ent_673 211325116504 p17_ent_674

private noncomputable def p17_sub_676 : DagTree := DagTree.split p17_sub_672 211323144924 p17_sub_675

private noncomputable def p17_ent_677 : DagTree :=
  DagTree.entry 69180096706 3288954625 142279313412 [(0, .toMirror 6), (6, .toTable 0)]

private noncomputable def p17_ent_678 : DagTree :=
  DagTree.entry 69794554371 2150142400 141754958852 [(4, .toTable 0)]

private noncomputable def p17_sub_679 : DagTree := DagTree.split p17_ent_677 211459410118 p17_ent_678

private noncomputable def p17_ent_680 : DagTree :=
  DagTree.entry 69794554379 2150142404 141754958864 [(4, .toTable 6)]

private noncomputable def p17_ent_681 : DagTree :=
  DagTree.entry 69794554391 2150143432 141754959904 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_682 : DagTree :=
  DagTree.entry 69794554395 2150143428 141754959904 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_683 : DagTree := DagTree.split p17_ent_681 211549514295 p17_ent_682

private noncomputable def p17_sub_684 : DagTree := DagTree.split p17_ent_680 211549513243 p17_sub_683

private noncomputable def p17_sub_685 : DagTree := DagTree.split p17_sub_679 211549513223 p17_sub_684

private noncomputable def p17_sub_686 : DagTree := DagTree.split p17_sub_676 211442607798 p17_sub_685

noncomputable def p17_chunk_687 : DagTree := p17_sub_686

private noncomputable def p17_ent_688 : DagTree :=
  DagTree.entry 69794555403 2150142420 141754959904 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_689 : DagTree :=
  DagTree.entry 69794554391 2154336712 141759153184 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_690 : DagTree := DagTree.split p17_ent_688 211549515307 p17_ent_689

private noncomputable def p17_ent_691 : DagTree :=
  DagTree.entry 69794554395 2154336708 141759153184 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_692 : DagTree :=
  DagTree.entry 69794554375 2166919616 141771736072 [(0, .toTable 6)]

private noncomputable def p17_sub_693 : DagTree := DagTree.split p17_ent_691 211553707579 p17_ent_692

private noncomputable def p17_sub_694 : DagTree := DagTree.split p17_sub_690 211553707575 p17_sub_693

private noncomputable def p17_ent_695 : DagTree :=
  DagTree.entry 69795140762 2204148549 141809551392 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69929358490, opp0 := 2271257413, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69929358490, opp0 := 2271257413, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p17_ent_696 : DagTree :=
  DagTree.entry 69828087815 2233999432 141872349328 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_sub_697 : DagTree := DagTree.split p17_ent_695 211604692154 p17_ent_696

private noncomputable def p17_ent_698 : DagTree :=
  DagTree.entry 69828104199 2233999448 141872365728 [(2, .toTable 2)]

private noncomputable def p17_ent_699 : DagTree :=
  DagTree.entry 69828104199 2233999560 141872365840 []

private noncomputable def p17_ent_700 : DagTree :=
  DagTree.entry 69828169735 2234032216 141872464032 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387463, opp0 := 2238226520, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69962387463, opp0 := 2238226520, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962387463, opp0 := 6528999512, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2662528, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 69962387463, opp0 := 6528999512, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 5592927, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p17_sub_701 : DagTree := DagTree.split p17_ent_699 211700470039 p17_ent_700

private noncomputable def p17_sub_702 : DagTree := DagTree.split p17_ent_698 211700469927 p17_sub_701

private noncomputable def p17_sub_703 : DagTree := DagTree.split p17_sub_697 211700437143 p17_sub_702

private noncomputable def p17_sub_704 : DagTree := DagTree.split p17_sub_694 211566290447 p17_sub_703

noncomputable def p17_chunk_705 : DagTree := p17_sub_704

noncomputable def p17_node_706 : DagTree := DagTree.split p17_chunk_687 211549514299 p17_chunk_705

private noncomputable def p17_ent_707 : DagTree :=
  DagTree.entry 69828104199 2368217160 142006583440 [(2, .toTable 2)]

private noncomputable def p17_ent_708 : DagTree :=
  DagTree.entry 69828169735 2368249928 142006681744 [(0, .toTable 6), (3, .toTable 6), (4, .toTable 6), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p17_sub_709 : DagTree := DagTree.split p17_ent_707 211834687639 p17_ent_708

private noncomputable def p17_ent_710 : DagTree :=
  DagTree.entry 69897297929 2299056134 142006616144 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p17_ent_711 : DagTree :=
  DagTree.entry 69897297993 2299056150 142006616224 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492297, opp0 := 2299121686, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69901492297, opp0 := 2299121686, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265289, opp0 := 2303250454, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 74192265289, opp0 := 2303250454, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69897363529, opp0 := 2567491606, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 2134016, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69897363529, opp0 := 2567491606, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 6121439, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492297, opp0 := 6594023446, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69901492297, opp0 := 6594023446, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_sub_712 : DagTree := DagTree.split p17_ent_710 211903914073 p17_ent_711

private noncomputable def p17_sub_713 : DagTree := DagTree.split p17_sub_709 211834851479 p17_sub_712

private noncomputable def p17_ent_714 : DagTree :=
  DagTree.entry 69897297945 2303250438 142010810464 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2303250502, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2303250502, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2303315974, next0 := 146305843296, footprint := 18, threats := ⟨50331840, 525312, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2303315974, next0 := 146305843296, footprint := 109, threats := ⟨209380454403, 7730143, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2571685894, next0 := 146574213216, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2571685894, next0 := 146574213216, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p17_ent_715 : DagTree :=
  DagTree.entry 69962305539 2238193728 142010761348 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p17_sub_716 : DagTree := DagTree.split p17_ent_714 211908108409 p17_ent_715

private noncomputable def p17_ent_717 : DagTree :=
  DagTree.entry 69962305543 2238193736 142010761360 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 2238193752, next0 := 142010777760, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 2238193752, next0 := 142010777760, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 2506629192, next0 := 142279213200, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 2506629192, next0 := 142279213200, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 6533161032, next0 := 146305745040, footprint := 17, threats := ⟨50331651, 2662530, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 69962321927, opp0 := 6533161032, next0 := 146305745040, footprint := 110, threats := ⟨209380454592, 5592925, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_ent_718 : DagTree :=
  DagTree.entry 69962305547 2238193732 142010761360 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 2238193748, next0 := 142010777760, footprint := 48, threats := ⟨3271557120, 2663040, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 2238193748, next0 := 142010777760, footprint := 79, threats := ⟨206159229123, 5592415, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 2506629188, next0 := 142279213200, footprint := 33, threats := ⟨3221225475, 10, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 2506629188, next0 := 142279213200, footprint := 94, threats := ⟨206209560768, 8255445, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 6533161028, next0 := 146305745040, footprint := 17, threats := ⟨50331651, 2663050, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 69962321931, opp0 := 6533161028, next0 := 146305745040, footprint := 110, threats := ⟨209380454592, 5592405, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_ent_719 : DagTree :=
  DagTree.entry 69897297945 2567491590 142275051616 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69897363481, opp0 := 2567491654, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 2134080, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69897363481, opp0 := 2567491654, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 6121375, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69897298009, opp0 := 2567557126, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 2199552, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69897298009, opp0 := 2567557126, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 6055903, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2571685894, next0 := 146574213216, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 74192265241, opp0 := 2571685894, next0 := 146574213216, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6862458886, next0 := 146574213216, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6862458886, next0 := 146574213216, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_sub_720 : DagTree := DagTree.split p17_ent_718 211973066907 p17_ent_719

private noncomputable def p17_sub_721 : DagTree := DagTree.split p17_ent_717 211973066903 p17_sub_720

private noncomputable def p17_sub_722 : DagTree := DagTree.split p17_sub_716 211973066887 p17_sub_721

private noncomputable def p17_sub_723 : DagTree := DagTree.split p17_sub_713 211903914217 p17_sub_722

noncomputable def p17_chunk_724 : DagTree := p17_sub_723

private noncomputable def p17_ent_725 : DagTree :=
  DagTree.entry 70028939272 2440044551 142279245904 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70028939336, opp0 := 2440044567, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 65536, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 70028939336, opp0 := 2440044567, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70028939288, opp0 := 2440044615, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 65536, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 70028939288, opp0 := 2440044615, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p17_ent_726 : DagTree :=
  DagTree.entry 70165733385 2299121670 142275117136 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70165733449, opp0 := 2299121686, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 2134016, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 70165733449, opp0 := 2299121686, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 6121439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70165733401, opp0 := 2299121734, next0 := 142275117216, footprint := 40, threats := ⟨3222011904, 2134080, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 70165733401, opp0 := 2299121734, next0 := 142275117216, footprint := 87, threats := ⟨206208774339, 6121375, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74460700681, opp0 := 2303315974, next0 := 146574278736, footprint := 3, threats := ⟨195, 16, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 74460700681, opp0 := 2303315974, next0 := 146574278736, footprint := 124, threats := ⟨209430786048, 8255439, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70169927689, opp0 := 6594088966, next0 := 146574278736, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 70169927689, opp0 := 6594088966, next0 := 146574278736, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_727 : DagTree := DagTree.split p17_ent_725 212308185176 p17_ent_726

private noncomputable def p17_ent_728 : DagTree :=
  DagTree.entry 70903930909 1162399810 141876592800 [(2, .toTable 6), (4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p17_ent_729 : DagTree :=
  DagTree.entry 70919143555 1143058508 141872464144 [(6, .toTable 5)]

private noncomputable def p17_sub_730 : DagTree := DagTree.split p17_ent_728 212780523709 p17_ent_729

private noncomputable def p17_sub_731 : DagTree := DagTree.split p17_sub_727 212440850521 p17_sub_730

private noncomputable def p17_ent_732 : DagTree :=
  DagTree.entry 71057048257 1412003074 142279313412 [(0, .toMirror 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79646982849, opp0 := 5706970370, next0 := 155164215300, footprint := 33, threats := ⟨3221225475, 0, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 79646982849, opp0 := 5706970370, next0 := 155164215300, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_733 : DagTree :=
  DagTree.entry 72109789384 359145479 142279196944 [(0, .toTable 2), (1, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p17_sub_734 : DagTree := DagTree.split p17_ent_732 213336361669 p17_ent_733

private noncomputable def p17_ent_735 : DagTree :=
  DagTree.entry 72109805768 359145495 142279213344 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109806024, opp0 := 359178263, next0 := 142279246368, footprint := 36, threats := ⟨3221237760, 65536, 4096, 66064⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 72109806024, opp0 := 359178263, next0 := 142279246368, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6325256⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_736 : DagTree :=
  DagTree.entry 72176386305 288404160 142275052546 [(6, .toMirror 5)]

private noncomputable def p17_ent_737 : DagTree :=
  DagTree.entry 72248291848 220759495 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80838226440, opp0 := 4515726791, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 80838226440, opp0 := 4515726791, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_sub_738 : DagTree := DagTree.split p17_ent_736 214451438851 p17_ent_737

private noncomputable def p17_sub_739 : DagTree := DagTree.split p17_ent_735 214389019112 p17_sub_738

private noncomputable def p17_sub_740 : DagTree := DagTree.split p17_sub_734 214388986328 p17_sub_739

private noncomputable def p17_sub_741 : DagTree := DagTree.split p17_sub_731 212791607699 p17_sub_740

noncomputable def p17_chunk_742 : DagTree := p17_sub_741

noncomputable def p17_node_743 : DagTree := DagTree.split p17_chunk_724 212172349561 p17_chunk_742

noncomputable def p17_node_744 : DagTree := DagTree.split p17_node_706 211700633767 p17_node_743

noncomputable def p17_node_745 : DagTree := DagTree.split p17_node_669 211188927708 p17_node_744

private noncomputable def p17_ent_746 : DagTree :=
  DagTree.entry 69897297945 6594023430 146301583456 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6594023494, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6594023494, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6594088966, next0 := 146305843296, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6594088966, next0 := 146305843296, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6862458886, next0 := 146574213216, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 69901492249, opp0 := 6862458886, next0 := 146574213216, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p17_ent_747 : DagTree :=
  DagTree.entry 69962306242 6533161217 146305729540 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962307266, opp0 := 6533161221, next0 := 146305730568, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69962307266, opp0 := 6533161221, next0 := 146305730568, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962306246, opp0 := 6533162241, next0 := 146305730568, footprint := 20, threats := ⟨50343936, 2663424, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 69962306246, opp0 := 6533162241, next0 := 146305730568, footprint := 107, threats := ⟨209380442307, 5592031, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69962306246, opp0 := 6801596673, next0 := 146574165000, footprint := 6, threats := ⟨12480, 1032, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 69962306246, opp0 := 6801596673, next0 := 146574165000, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p17_sub_748 : DagTree := DagTree.split p17_ent_746 216198881401 p17_ent_747

private noncomputable def p17_ent_749 : DagTree :=
  DagTree.entry 69966500040 6528966663 146305728784 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966516424, opp0 := 6528966679, next0 := 146305745184, footprint := 18, threats := ⟨50331840, 2663042, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 69966516424, opp0 := 6528966679, next0 := 146305745184, footprint := 109, threats := ⟨209380454403, 5592413, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69966500056, opp0 := 6797402119, next0 := 146574164256, footprint := 6, threats := ⟨12480, 2, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 69966500056, opp0 := 6797402119, next0 := 146574164256, footprint := 121, threats := ⟨209430773763, 8255453, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p17_ent_750 : DagTree :=
  DagTree.entry 72109805768 4654112775 146574180624 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109806024, opp0 := 4654145543, next0 := 146574213648, footprint := 5, threats := ⟨12291, 8, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 72109806024, opp0 := 4654145543, next0 := 146574213648, footprint := 122, threats := ⟨209430773952, 8255447, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_751 : DagTree := DagTree.split p17_ent_749 216272228824 p17_ent_750

private noncomputable def p17_sub_752 : DagTree := DagTree.split p17_sub_748 216268035782 p17_sub_751

private noncomputable def p17_ent_753 : DagTree :=
  DagTree.entry 73049329671 3307741256 146167333008 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73183547399, opp0 := 3307741272, next0 := 146301550752, footprint := 24, threats := ⟨51118080, 2662528, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 73183547399, opp0 := 3307741272, next0 := 146301550752, footprint := 103, threats := ⟨209379668163, 5592927, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73183547399, opp0 := 3311935560, next0 := 146305745040, footprint := 17, threats := ⟨50331651, 2662530, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 73183547399, opp0 := 3311935560, next0 := 146305745040, footprint := 110, threats := ⟨209380454592, 5592925, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 70))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p17_ent_754 : DagTree :=
  DagTree.entry 73049395207 3307774024 146167431312 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73183612935, opp0 := 3307774040, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2662528, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 73183612935, opp0 := 3307774040, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 5592927, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73183612935, opp0 := 3311968328, next0 := 146305843344, footprint := 17, threats := ⟨50331651, 2662530, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 73183612935, opp0 := 3311968328, next0 := 146305843344, footprint := 110, threats := ⟨209380454592, 5592925, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p17_sub_755 : DagTree := DagTree.split p17_ent_753 219216662679 p17_ent_754

private noncomputable def p17_ent_756 : DagTree :=
  DagTree.entry 73118556673 3372765632 146301584386 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73118622209, opp0 := 3372766656, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 528704, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 73118622209, opp0 := 3372766656, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 7726751, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_757 : DagTree :=
  DagTree.entry 73118556167 3377025096 146305843344 [(0, .toTable 4), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p17_sub_758 : DagTree := DagTree.split p17_ent_756 219420141059 p17_ent_757

private noncomputable def p17_sub_759 : DagTree := DagTree.split p17_sub_755 219216826519 p17_sub_758

private noncomputable def p17_sub_760 : DagTree := DagTree.split p17_sub_752 218683986392 p17_sub_759

noncomputable def p17_chunk_761 : DagTree := p17_sub_760

private noncomputable def p17_ent_762 : DagTree :=
  DagTree.entry 73118556183 3377025224 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73118556695, opp0 := 3377025480, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 525312, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 73118556695, opp0 := 3377025480, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7730143, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p17_ent_763 : DagTree :=
  DagTree.entry 73122746516 3372834891 146305843488 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73122747028, opp0 := 3372835147, next0 := 146305844256, footprint := 18, threats := ⟨50331840, 532610, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 73122747028, opp0 := 3372835147, next0 := 146305844256, footprint := 109, threats := ⟨209380454403, 7722845, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210561699988, opp0 := 3641270347, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 210561699988, opp0 := 3641270347, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4)]

private noncomputable def p17_sub_764 : DagTree := DagTree.split p17_ent_762 219424399671 p17_ent_763

private noncomputable def p17_ent_765 : DagTree :=
  DagTree.entry 73118556183 3645460552 146574278816 [(1, .toTable 6), (5, .toTable 5)]

private noncomputable def p17_ent_766 : DagTree :=
  DagTree.entry 73386991623 3377025112 146574278816 [(1, .toTable 6), (5, .toTable 5)]

private noncomputable def p17_sub_767 : DagTree := DagTree.split p17_ent_765 219692834999 p17_ent_766

private noncomputable def p17_sub_768 : DagTree := DagTree.split p17_sub_764 219428590004 p17_sub_767

private noncomputable def p17_ent_769 : DagTree :=
  DagTree.entry 74192269316 2303246347 146305777744 [(0, .toTable 2), (1, .toTable 6), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0)]

private noncomputable def p17_ent_770 : DagTree :=
  DagTree.entry 74192269826 2303246785 146305778692 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192270850, opp0 := 2303246789, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 74192270850, opp0 := 2303246789, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2303247809, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 533632, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2303247809, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 7721823, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2303312321, next0 := 146305844232, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2303312321, next0 := 146305844232, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2571682241, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1024, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 74192269830, opp0 := 2571682241, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254431, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p17_sub_771 : DagTree := DagTree.split p17_ent_769 220498047060 p17_ent_770

private noncomputable def p17_ent_772 : DagTree :=
  DagTree.entry 74192269332 2303311883 146305843296 [(1, .toTable 6), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p17_ent_773 : DagTree :=
  DagTree.entry 74192334852 2303246363 146305843296 [(1, .toTable 6), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p17_ent_774 : DagTree :=
  DagTree.entry 74192265237 2571685898 146574213216 [(1, .toTable 6), (2, .toTable 6), (5, .toTable 2)]

private noncomputable def p17_sub_775 : DagTree := DagTree.split p17_ent_773 220498178148 p17_ent_774

private noncomputable def p17_sub_776 : DagTree := DagTree.split p17_ent_772 220498112628 p17_sub_775

private noncomputable def p17_sub_777 : DagTree := DagTree.split p17_sub_771 220498048518 p17_sub_776

private noncomputable def p17_sub_778 : DagTree := DagTree.split p17_sub_768 219961270439 p17_sub_777

noncomputable def p17_chunk_779 : DagTree := p17_sub_778

noncomputable def p17_node_780 : DagTree := DagTree.split p17_chunk_761 219424399511 p17_chunk_779

private noncomputable def p17_ent_781 : DagTree :=
  DagTree.entry 74192269332 2571681803 146574213216 [(1, .toTable 6), (2, .toTable 6), (5, .toTable 2)]

private noncomputable def p17_ent_782 : DagTree :=
  DagTree.entry 74460700677 2303315978 146574278736 [(0, .toTable 5), (1, .toTable 6), (5, .toTable 0)]

private noncomputable def p17_sub_783 : DagTree := DagTree.split p17_ent_781 220766482548 p17_ent_782

private noncomputable def p17_ent_784 : DagTree :=
  DagTree.entry 76404756680 359145735 146574164496 [(5, .toTable 1)]

private noncomputable def p17_ent_785 : DagTree :=
  DagTree.entry 72082559106 13271326785 155164147972 []

private noncomputable def p17_sub_786 : DagTree := DagTree.split p17_ent_784 222978921176 p17_ent_785

private noncomputable def p17_sub_787 : DagTree := DagTree.split p17_sub_783 221034979413 p17_sub_786

private noncomputable def p17_ent_788 : DagTree :=
  DagTree.entry 73032065346 11814376065 154656703492 [(3, .toTable 5)]

private noncomputable def p17_ent_789 : DagTree :=
  DagTree.entry 73066620179 11884565196 154761447456 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_sub_790 : DagTree := DagTree.split p17_ent_788 227688768838 p17_ent_789

private noncomputable def p17_ent_791 : DagTree :=
  DagTree.entry 73082397121 11998924802 154891584004 [(1, .toTable 3)]

private noncomputable def p17_ent_792 : DagTree :=
  DagTree.entry 73086591425 11998925314 154895778820 [(1, .toTable 4), (4, .toMirror 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p17_ent_793 : DagTree :=
  DagTree.entry 73118556183 11966959688 154895777952 [(1, .toTable 4), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p17_sub_794 : DagTree := DagTree.split p17_ent_792 227982370245 p17_ent_793

private noncomputable def p17_sub_795 : DagTree := DagTree.split p17_ent_791 227973981125 p17_sub_794

private noncomputable def p17_sub_796 : DagTree := DagTree.split p17_sub_790 227828067635 p17_sub_795

private noncomputable def p17_sub_797 : DagTree := DagTree.split p17_sub_787 227246707078 p17_sub_796

noncomputable def p17_chunk_798 : DagTree := p17_sub_797

private noncomputable def p17_ent_799 : DagTree :=
  DagTree.entry 73134776328 11946430471 154891468880 [(0, .toTable 1), (2, .toExpr 1 (C4Expr.staticThreat (.steady 70))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_ent_800 : DagTree :=
  DagTree.entry 73134776392 11946430487 154891468960 []

private noncomputable def p17_sub_801 : DagTree := DagTree.split p17_ent_799 228026245208 p17_ent_800

private noncomputable def p17_ent_802 : DagTree :=
  DagTree.entry 73134776344 11950624775 154895663200 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 11950641159, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 16384, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 11950641159, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12219060231, next0 := 155164098720, footprint := 36, threats := ⟨3221237760, 65536, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12219060231, next0 := 155164098720, footprint := 91, threats := ⟨206209548483, 8189919, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29130493959, next0 := 172075532448, footprint := 20, threats := ⟨50343936, 65536, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29130493959, next0 := 172075532448, footprint := 107, threats := ⟨209380442307, 8189919, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_ent_803 : DagTree :=
  DagTree.entry 73134776344 12214865927 155159904352 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12214882311, next0 := 155159920800, footprint := 40, threats := ⟨3222011904, 2129920, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12214882311, next0 := 155159920800, footprint := 87, threats := ⟨206208774339, 6125535, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12219060231, next0 := 155164098720, footprint := 36, threats := ⟨3221237760, 65536, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 12219060231, next0 := 155164098720, footprint := 91, threats := ⟨206209548483, 8189919, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29394735111, next0 := 172339773600, footprint := 12, threats := ⟨798720, 2195458, 8321, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29394735111, next0 := 172339773600, footprint := 115, threats := ⟨209429987523, 6059997, 790594, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_sub_804 : DagTree := DagTree.split p17_ent_802 228030439544 p17_ent_803

private noncomputable def p17_sub_805 : DagTree := DagTree.split p17_sub_801 228026245352 p17_sub_804

private noncomputable def p17_ent_806 : DagTree :=
  DagTree.entry 73335055635 12018782924 155164100640 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_807 : DagTree :=
  DagTree.entry 73355026881 11998926338 155164215300 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210793980353, opp0 := 29178795522, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 210793980353, opp0 := 29178795522, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 90534896065, opp0 := 149437879810, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 90534896065, opp0 := 149437879810, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_808 : DagTree := DagTree.split p17_ent_806 228499156275 p17_ent_807

private noncomputable def p17_ent_809 : DagTree :=
  DagTree.entry 73386991639 11966959816 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73386992151, opp0 := 11966960072, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 73386992151, opp0 := 11966960072, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210825945111, opp0 := 29146829000, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 210825945111, opp0 := 29146829000, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_810 : DagTree :=
  DagTree.entry 73391181972 11962769483 155164213536 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73391182484, opp0 := 11962769739, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 73391182484, opp0 := 11962769739, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210830135444, opp0 := 29142638667, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 210830135444, opp0 := 29142638667, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_811 : DagTree :=
  DagTree.entry 74192269332 10893180939 154895712352 [(1, .toTable 6), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2)]

private noncomputable def p17_sub_812 : DagTree := DagTree.split p17_ent_810 228555395508 p17_ent_811

private noncomputable def p17_sub_813 : DagTree := DagTree.split p17_ent_809 228551205175 p17_sub_812

private noncomputable def p17_sub_814 : DagTree := DagTree.split p17_sub_808 228519242181 p17_sub_813

private noncomputable def p17_sub_815 : DagTree := DagTree.split p17_sub_805 228294680696 p17_sub_814

noncomputable def p17_chunk_816 : DagTree := p17_sub_815

noncomputable def p17_node_817 : DagTree := DagTree.split p17_chunk_798 228014334135 p17_chunk_816

noncomputable def p17_node_818 : DagTree := DagTree.split p17_node_780 220766478453 p17_node_817

private noncomputable def p17_ent_819 : DagTree :=
  DagTree.entry 74192330773 11161620490 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_ent_820 : DagTree :=
  DagTree.entry 74192334868 11161616395 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_sub_821 : DagTree := DagTree.split p17_ent_819 229356544117 p17_ent_820

private noncomputable def p17_ent_822 : DagTree :=
  DagTree.entry 74460700693 10893250570 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_ent_823 : DagTree :=
  DagTree.entry 74460704788 10893246475 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_sub_824 : DagTree := DagTree.split p17_ent_822 229624914037 p17_ent_823

private noncomputable def p17_sub_825 : DagTree := DagTree.split p17_sub_821 229356548212 p17_sub_824

private noncomputable def p17_ent_826 : DagTree :=
  DagTree.entry 74460770308 10893180955 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_ent_827 : DagTree :=
  DagTree.entry 74462265352 10891558919 155164086352 [(0, .toTable 5), (1, .toTable 1), (2, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p17_sub_828 : DagTree := DagTree.split p17_ent_826 229624983652 p17_ent_827

private noncomputable def p17_ent_829 : DagTree :=
  DagTree.entry 74462265480 10891558983 155164086544 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p17_ent_830 : DagTree :=
  DagTree.entry 74462273544 10891563015 155164098640 [(0, .toTable 5), (2, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p17_ent_831 : DagTree :=
  DagTree.entry 74462306312 10891579399 155164147792 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p17_sub_832 : DagTree := DagTree.split p17_ent_830 229626372184 p17_ent_831

private noncomputable def p17_sub_833 : DagTree := DagTree.split p17_ent_829 229626352024 p17_sub_832

private noncomputable def p17_sub_834 : DagTree := DagTree.split p17_sub_828 229626351704 p17_sub_833

private noncomputable def p17_sub_835 : DagTree := DagTree.split p17_sub_825 229624918132 p17_sub_834

noncomputable def p17_chunk_836 : DagTree := p17_sub_835

private noncomputable def p17_ent_837 : DagTree :=
  DagTree.entry 75167449284 9666310403 154644021768 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449292, opp0 := 9683087619, next0 := 154660798992, footprint := 33, threats := ⟨3221225475, 532488, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 75167449292, opp0 := 9683087619, next0 := 154660798992, footprint := 94, threats := ⟨206209560768, 7722967, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449292, opp0 := 26846179587, next0 := 171823890960, footprint := 17, threats := ⟨50331651, 2130440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 75167449292, opp0 := 26846179587, next0 := 171823890960, footprint := 110, threats := ⟨209380454592, 6125015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_838 : DagTree :=
  DagTree.entry 75167449300 9666310411 154644021792 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449812, opp0 := 9683087627, next0 := 154660799520, footprint := 34, threats := ⟨3221225664, 532618, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 75167449812, opp0 := 9683087627, next0 := 154660799520, footprint := 93, threats := ⟨206209560579, 7722837, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449812, opp0 := 26846179595, next0 := 171823891488, footprint := 18, threats := ⟨50331840, 2130570, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 75167449812, opp0 := 26846179595, next0 := 171823891488, footprint := 109, threats := ⟨209380454403, 6124885, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_sub_839 : DagTree := DagTree.split p17_ent_837 229811471052 p17_ent_838

private noncomputable def p17_ent_840 : DagTree :=
  DagTree.entry 75167449292 9666310915 154644022288 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450316, opp0 := 9666310931, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167450316, opp0 := 9666310931, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9666311939, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9666311939, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9683088131, next0 := 154660799520, footprint := 34, threats := ⟨3221225664, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9683088131, next0 := 154660799520, footprint := 93, threats := ⟨206209560579, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 26846180099, next0 := 171823891488, footprint := 18, threats := ⟨50331840, 2130562, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 26846180099, next0 := 171823891488, footprint := 109, threats := ⟨209380454403, 6124893, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_841 : DagTree :=
  DagTree.entry 75167449292 9666343171 154644054544 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167514828, opp0 := 9666343187, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167514828, opp0 := 9666343187, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9666408707, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9666408707, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9683120387, next0 := 154660831776, footprint := 36, threats := ⟨3221237760, 532480, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 9683120387, next0 := 154660831776, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 26846212355, next0 := 171823923744, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 75167449308, opp0 := 26846212355, next0 := 171823923744, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_842 : DagTree := DagTree.split p17_ent_840 229811471580 p17_ent_841

private noncomputable def p17_sub_843 : DagTree := DagTree.split p17_sub_839 229811471092 p17_sub_842

private noncomputable def p17_ent_844 : DagTree :=
  DagTree.entry 75167449812 9666343179 154644055072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167515348, opp0 := 9666344203, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2662400, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167515348, opp0 := 9666344203, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 5593055, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 9666408715, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2662400, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 9666408715, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 5593055, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 9683120395, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 9683120395, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 26846212363, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 75167450836, opp0 := 26846212363, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_845 : DagTree :=
  DagTree.entry 75167482068 9666310923 154644055072 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167547604, opp0 := 9666311947, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167547604, opp0 := 9666311947, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 9666376459, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 9666376459, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 9683088139, next0 := 154660833312, footprint := 36, threats := ⟨3221237760, 532488, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 9683088139, next0 := 154660833312, footprint := 91, threats := ⟨206209548483, 7722967, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 26846180107, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 75167483092, opp0 := 26846180107, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_846 : DagTree := DagTree.split p17_ent_844 229811504884 p17_ent_845

private noncomputable def p17_ent_847 : DagTree :=
  DagTree.entry 75397615619 9952141504 155160019204 [(6, .toTable 0)]

private noncomputable def p17_ent_848 : DagTree :=
  DagTree.entry 76371251336 8710004807 154891518224 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toTable 1)]

private noncomputable def p17_ent_849 : DagTree :=
  DagTree.entry 76408967176 8676483095 154895712352 [(6, .toTable 4)]

private noncomputable def p17_sub_850 : DagTree := DagTree.split p17_ent_848 231262769560 p17_ent_849

private noncomputable def p17_sub_851 : DagTree := DagTree.split p17_ent_847 230557634823 p17_sub_850

private noncomputable def p17_sub_852 : DagTree := DagTree.split p17_sub_846 229811537140 p17_sub_851

private noncomputable def p17_sub_853 : DagTree := DagTree.split p17_sub_843 229811503836 p17_sub_852

noncomputable def p17_chunk_854 : DagTree := p17_sub_853

noncomputable def p17_node_855 : DagTree := DagTree.split p17_chunk_836 229626454104 p17_chunk_854

private noncomputable def p17_ent_856 : DagTree :=
  DagTree.entry 76408967186 8676483277 154895712544 [(6, .toTable 4)]

private noncomputable def p17_ent_857 : DagTree :=
  DagTree.entry 76404757192 8949080327 155164099600 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p17_sub_858 : DagTree := DagTree.split p17_ent_856 231304679730 p17_ent_857

private noncomputable def p17_ent_859 : DagTree :=
  DagTree.entry 77361094856 7518834695 154690191632 [(1, .toTable 4)]

private noncomputable def p17_ent_860 : DagTree :=
  DagTree.entry 77365289672 7518835975 154694387728 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365355208, opp0 := 7518835991, next0 := 154694453280, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365355208, opp0 := 7518835991, next0 := 154694453280, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77432398536, opp0 := 7518901511, next0 := 154761562128, footprint := 33, threats := ⟨3221225475, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77432398536, opp0 := 7518901511, next0 := 154761562128, footprint := 94, threats := ⟨206209560768, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365289688, opp0 := 24698705159, next0 := 171874256928, footprint := 20, threats := ⟨50343936, 532480, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 77365289688, opp0 := 24698705159, next0 := 171874256928, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p17_sub_861 : DagTree := DagTree.split p17_ent_859 232051286488 p17_ent_860

private noncomputable def p17_sub_862 : DagTree := DagTree.split p17_sub_858 231568856792 p17_sub_861

private noncomputable def p17_ent_863 : DagTree :=
  DagTree.entry 77344882717 7606415362 154761560160 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100445, opp0 := 7606415426, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77479100445, opp0 := 7606415426, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100445, opp0 := 24786284546, next0 := 172075647072, footprint := 18, threats := ⟨50331840, 512, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 77479100445, opp0 := 24786284546, next0 := 172075647072, footprint := 109, threats := ⟨209380454403, 8254943, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_ent_864 : DagTree :=
  DagTree.entry 77344915467 7606382612 154761560160 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133195, opp0 := 7606382676, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77479133195, opp0 := 7606382676, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133195, opp0 := 24786251796, next0 := 172075647072, footprint := 18, threats := ⟨50331840, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 77479133195, opp0 := 24786251796, next0 := 172075647072, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_865 : DagTree := DagTree.split p17_ent_863 232106442877 p17_ent_864

private noncomputable def p17_ent_866 : DagTree :=
  DagTree.entry 77361053900 7585927171 154757243152 [(0, .toTable 1), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p17_ent_867 : DagTree :=
  DagTree.entry 77361054156 7585927187 154757243424 []

private noncomputable def p17_ent_868 : DagTree :=
  DagTree.entry 77361054156 7585935363 154757251600 []

private noncomputable def p17_sub_869 : DagTree := DagTree.split p17_ent_867 232118297580 p17_ent_868

private noncomputable def p17_sub_870 : DagTree := DagTree.split p17_ent_866 232118297052 p17_sub_869

private noncomputable def p17_sub_871 : DagTree := DagTree.split p17_sub_865 232106475627 p17_sub_870

private noncomputable def p17_sub_872 : DagTree := DagTree.split p17_sub_862 232059677400 p17_sub_871

noncomputable def p17_chunk_873 : DagTree := p17_sub_872

private noncomputable def p17_ent_874 : DagTree :=
  DagTree.entry 77361054156 7590121475 154761437712 []

private noncomputable def p17_ent_875 : DagTree :=
  DagTree.entry 77365248204 7585927427 154761437712 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365248716, opp0 := 7585927443, next0 := 154761438240, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365248716, opp0 := 7585927443, next0 := 154761438240, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365248716, opp0 := 24765796611, next0 := 171941307408, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 77365248716, opp0 := 24765796611, next0 := 171941307408, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_876 : DagTree := DagTree.split p17_ent_874 232122491868 p17_ent_875

private noncomputable def p17_ent_877 : DagTree :=
  DagTree.entry 77365264588 7585935619 154761462288 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365265100, opp0 := 7585935635, next0 := 154761462816, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365265100, opp0 := 7585935635, next0 := 154761462816, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365265100, opp0 := 24765804803, next0 := 171941331984, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 77365265100, opp0 := 24765804803, next0 := 171941331984, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_878 : DagTree :=
  DagTree.entry 77365330124 7585968387 154761560592 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365330636, opp0 := 7585968403, next0 := 154761561120, footprint := 34, threats := ⟨3221225664, 2130434, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365330636, opp0 := 7585968403, next0 := 154761561120, footprint := 93, threats := ⟨206209560579, 6125021, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365330636, opp0 := 24765837571, next0 := 171941430288, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 77365330636, opp0 := 24765837571, next0 := 171941430288, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p17_sub_879 : DagTree := DagTree.split p17_ent_877 232126726876 p17_ent_878

private noncomputable def p17_sub_880 : DagTree := DagTree.split p17_sub_876 232126685916 p17_sub_879

private noncomputable def p17_ent_881 : DagTree :=
  DagTree.entry 77428203720 7518834951 154757300752 [(4, .toExpr 6 (C4Expr.staticThreat (.safePairs 102793380)))]

private noncomputable def p17_ent_882 : DagTree :=
  DagTree.entry 77361054156 7720144899 154891461136 []

private noncomputable def p17_sub_883 : DagTree := DagTree.split p17_ent_881 232185504472 p17_ent_882

private noncomputable def p17_ent_884 : DagTree :=
  DagTree.entry 77365256908 7720145171 154895664160 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365273292, opp0 := 7720146195, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365273292, opp0 := 7720146195, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7720161555, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7720161555, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7988580627, next0 := 155164100640, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7988580627, next0 := 155164100640, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 24900014355, next0 := 172075534368, footprint := 20, threats := ⟨50343936, 532480, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 24900014355, next0 := 172075534368, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_885 : DagTree :=
  DagTree.entry 77365256908 7720146179 154895665168 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365273292, opp0 := 7720146195, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365273292, opp0 := 7720146195, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7720162563, next0 := 154895681568, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7720162563, next0 := 154895681568, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988581635, next0 := 155164100640, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988581635, next0 := 155164100640, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 24900015363, next0 := 172075534368, footprint := 20, threats := ⟨50343936, 532480, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 24900015363, next0 := 172075534368, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_886 : DagTree :=
  DagTree.entry 77411385411 7669813248 154891460740 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 7669813252, next0 := 154895655048, footprint := 48, threats := ⟨3271557120, 2662528, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 7669813252, next0 := 154895655048, footprint := 79, threats := ⟨206159229123, 5592927, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 0), (3, .toMirror 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 7938248704, next0 := 155164090500, footprint := 33, threats := ⟨3221225475, 2129922, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 7938248704, next0 := 155164090500, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 24849682432, next0 := 172075524228, footprint := 17, threats := ⟨50331651, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 77415579715, opp0 := 24849682432, next0 := 172075524228, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_887 : DagTree := DagTree.split p17_ent_885 232260922076 p17_ent_886

private noncomputable def p17_sub_888 : DagTree := DagTree.split p17_ent_884 232260921068 p17_sub_887

private noncomputable def p17_sub_889 : DagTree := DagTree.split p17_sub_883 232252515292 p17_sub_888

private noncomputable def p17_sub_890 : DagTree := DagTree.split p17_sub_880 232126890716 p17_sub_889

noncomputable def p17_chunk_891 : DagTree := p17_sub_890

noncomputable def p17_node_892 : DagTree := DagTree.split p17_chunk_873 232118305756 p17_chunk_891

noncomputable def p17_node_893 : DagTree := DagTree.split p17_node_855 231304679528 p17_node_892

noncomputable def p17_node_894 : DagTree := DagTree.split p17_node_818 229087981684 p17_node_893

noncomputable def p17_node_895 : DagTree := DagTree.split p17_node_745 214527605272 p17_node_894

private noncomputable def p17_ent_896 : DagTree :=
  DagTree.entry 77411385415 7669821440 154891468936 [(0, .toTable 2)]

private noncomputable def p17_ent_897 : DagTree :=
  DagTree.entry 77411401799 7669821448 154891485328 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 7669821464, next0 := 154895679648, footprint := 48, threats := ⟨3271557120, 2662528, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 7669821464, next0 := 154895679648, footprint := 79, threats := ⟨206159229123, 5592927, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 7938256904, next0 := 155164115088, footprint := 33, threats := ⟨3221225475, 2129922, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 7938256904, next0 := 155164115088, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 24849690632, next0 := 172075548816, footprint := 17, threats := ⟨50331651, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 77415596103, opp0 := 24849690632, next0 := 172075548816, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p17_sub_898 : DagTree := DagTree.split p17_ent_896 232302854351 p17_ent_897

private noncomputable def p17_ent_899 : DagTree :=
  DagTree.entry 77445464470 7635730505 154891457056 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 7639924809, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 7639924809, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 7904165961, next0 := 155159896608, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 7904165961, next0 := 155159896608, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 24815599689, next0 := 172071330336, footprint := 24, threats := ⟨51118080, 532480, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 77445468566, opp0 := 24815599689, next0 := 172071330336, footprint := 103, threats := ⟨209379668163, 7722975, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p17_ent_900 : DagTree :=
  DagTree.entry 77445465494 7635731017 154891458592 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 7639925321, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 7639925321, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 7904166473, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 532480, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 7904166473, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7722975, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 24815600201, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 532480, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 77445469590, opp0 := 24815600201, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 7722975, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_sub_901 : DagTree := DagTree.split p17_ent_899 232336921526 p17_ent_900

private noncomputable def p17_sub_902 : DagTree := DagTree.split p17_sub_898 232302887127 p17_sub_901

private noncomputable def p17_ent_903 : DagTree :=
  DagTree.entry 77445465870 7635730641 154891458592 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 7639924945, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 7639924945, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 7904166097, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 532608, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 7904166097, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7722847, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 24815599825, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 77445469966, opp0 := 24815599825, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_ent_904 : DagTree :=
  DagTree.entry 77445465882 7635730629 154891458592 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 7639924933, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 7639924933, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 7904166085, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 532608, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 7904166085, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7722847, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 24815599813, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 532608, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 77445469978, opp0 := 24815599813, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 7722847, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p17_sub_905 : DagTree := DagTree.split p17_ent_903 232336924462 p17_ent_904

private noncomputable def p17_ent_906 : DagTree :=
  DagTree.entry 77365256908 7988580611 155164099600 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7988580627, next0 := 155164100640, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77365257932, opp0 := 7988580627, next0 := 155164100640, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988581635, next0 := 155164100640, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988581635, next0 := 155164100640, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988596995, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 2130432, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 7988596995, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 6125023, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 25168449795, next0 := 172343968800, footprint := 6, threats := ⟨12480, 514, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 77365256924, opp0 := 25168449795, next0 := 172343968800, footprint := 121, threats := ⟨209430773763, 8254941, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_ent_907 : DagTree :=
  DagTree.entry 77545603138 7804026881 155159892100 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 7804026885, next0 := 155159896200, footprint := 40, threats := ⟨3222011904, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 7804026885, next0 := 155159896200, footprint := 87, threats := ⟨206208774339, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 7808221185, next0 := 155164090500, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 7808221185, next0 := 155164090500, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 24983896065, next0 := 172339765380, footprint := 9, threats := ⟨786435, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 77545607234, opp0 := 24983896065, next0 := 172339765380, footprint := 118, threats := ⟨209429999808, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p17_sub_908 : DagTree := DagTree.split p17_ent_906 232529356508 p17_ent_907

private noncomputable def p17_sub_909 : DagTree := DagTree.split p17_sub_905 232336924474 p17_sub_908

private noncomputable def p17_sub_910 : DagTree := DagTree.split p17_sub_902 232336924086 p17_sub_909

noncomputable def p17_chunk_911 : DagTree := p17_sub_910

private noncomputable def p17_ent_912 : DagTree :=
  DagTree.entry 78385075354 6499115845 154694453280 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78519293082, opp0 := 6566224709, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78519293082, opp0 := 6566224709, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_913 : DagTree :=
  DagTree.entry 78418022407 6528966728 154757251216 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p17_sub_914 : DagTree := DagTree.split p17_ent_912 233079528634 p17_ent_913

private noncomputable def p17_ent_915 : DagTree :=
  DagTree.entry 78418038791 6528966744 154757267616 [(2, .toTable 2)]

private noncomputable def p17_ent_916 : DagTree :=
  DagTree.entry 78418038791 6528966856 154757267728 []

private noncomputable def p17_sub_917 : DagTree := DagTree.split p17_ent_915 233175306407 p17_ent_916

private noncomputable def p17_sub_918 : DagTree := DagTree.split p17_sub_914 233175273623 p17_sub_917

private noncomputable def p17_ent_919 : DagTree :=
  DagTree.entry 78418104327 6528999512 154757365920 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 6533193816, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 6533193816, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6663217240, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6663217240, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 143967952984, next0 := 292200513696, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 143967952984, next0 := 292200513696, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_920 : DagTree :=
  DagTree.entry 78418038791 6533161032 154761461904 [(2, .toTable 2)]

private noncomputable def p17_sub_921 : DagTree := DagTree.split p17_ent_919 233175470247 p17_ent_920

private noncomputable def p17_ent_922 : DagTree :=
  DagTree.entry 78418104327 6533193800 154761560208 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 6533193816, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 6533193816, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 23713062984, next0 := 172075647120, footprint := 17, threats := ⟨50331651, 532610, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 78552322055, opp0 := 23713062984, next0 := 172075647120, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_ent_923 : DagTree :=
  DagTree.entry 78418038791 6663184456 154891485328 [(2, .toTable 2)]

private noncomputable def p17_ent_924 : DagTree :=
  DagTree.entry 78418104327 6663217224 154891583632 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6663217240, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2662528, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6663217240, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6931652680, next0 := 155164213392, footprint := 33, threats := ⟨3221225475, 2129922, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 6931652680, next0 := 155164213392, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 23843086408, next0 := 172075647120, footprint := 17, threats := ⟨50331651, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 78422298631, opp0 := 23843086408, next0 := 172075647120, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p17_sub_925 : DagTree := DagTree.split p17_ent_923 233309524119 p17_ent_924

private noncomputable def p17_sub_926 : DagTree := DagTree.split p17_ent_922 233179664535 p17_sub_925

private noncomputable def p17_sub_927 : DagTree := DagTree.split p17_sub_921 233179500695 p17_sub_926

private noncomputable def p17_sub_928 : DagTree := DagTree.split p17_sub_918 233175306519 p17_sub_927

noncomputable def p17_chunk_929 : DagTree := p17_sub_928

noncomputable def p17_node_930 : DagTree := DagTree.split p17_chunk_911 232705495238 p17_chunk_929

private noncomputable def p17_ent_931 : DagTree :=
  DagTree.entry 79460401352 5386039303 154656702736 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p17_ent_932 : DagTree :=
  DagTree.entry 79493865501 5457367106 154761494688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79628083229, opp0 := 5457432642, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 79628083229, opp0 := 5457432642, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79628083229, opp0 := 22637236290, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 65666, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 79628083229, opp0 := 22637236290, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 8189789, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_933 : DagTree := DagTree.split p17_ent_931 234117104088 p17_ent_932

private noncomputable def p17_ent_934 : DagTree :=
  DagTree.entry 82782269444 2571681819 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_ent_935 : DagTree :=
  DagTree.entry 83050635269 2303315994 155164213344 [(1, .toTable 6), (5, .toTable 6)]

private noncomputable def p17_sub_936 : DagTree := DagTree.split p17_ent_934 237946482788 p17_ent_935

private noncomputable def p17_sub_937 : DagTree := DagTree.split p17_sub_933 234255360189 p17_sub_936

private noncomputable def p17_ent_938 : DagTree :=
  DagTree.entry 72082624642 30451195969 172344082692 []

private noncomputable def p17_ent_939 : DagTree :=
  DagTree.entry 73103368513 29162017408 172075648002 [(0, .toTable 4)]

private noncomputable def p17_sub_940 : DagTree := DagTree.split p17_ent_938 244426707334 p17_ent_939

private noncomputable def p17_ent_941 : DagTree :=
  DagTree.entry 73134776344 29126299655 172071338080 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29126316039, next0 := 172071354528, footprint := 24, threats := ⟨51118080, 2658304, 4225, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29126316039, next0 := 172071354528, footprint := 103, threats := ⟨209379668163, 5597151, 794690, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29130493959, next0 := 172075532448, footprint := 20, threats := ⟨50343936, 65536, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29130493959, next0 := 172075532448, footprint := 107, threats := ⟨209380442307, 8189919, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29394735111, next0 := 172339773600, footprint := 12, threats := ⟨798720, 2195458, 8321, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 73134776408, opp0 := 29394735111, next0 := 172339773600, footprint := 115, threats := ⟨209429987523, 6059997, 790594, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 70)))]

private noncomputable def p17_ent_942 : DagTree :=
  DagTree.entry 73355026881 29178794498 172344083460 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210793980353, opp0 := 29178795522, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 210793980353, opp0 := 29178795522, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73355027905, opp0 := 166617747970, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 73355027905, opp0 := 166617747970, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_943 : DagTree :=
  DagTree.entry 73371803969 29162017410 172344083460 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210810757441, opp0 := 29162018434, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 210810757441, opp0 := 29162018434, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73371804993, opp0 := 166600970882, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 73371804993, opp0 := 166600970882, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_944 : DagTree := DagTree.split p17_ent_942 245699110341 p17_ent_943

private noncomputable def p17_sub_945 : DagTree := DagTree.split p17_ent_941 245206114424 p17_sub_944

private noncomputable def p17_sub_946 : DagTree := DagTree.split p17_sub_940 245179016515 p17_sub_945

private noncomputable def p17_sub_947 : DagTree := DagTree.split p17_sub_937 238214848613 p17_sub_946

noncomputable def p17_chunk_948 : DagTree := p17_sub_947

private noncomputable def p17_ent_949 : DagTree :=
  DagTree.entry 73386991639 29146828872 172344082592 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210825945111, opp0 := 29146829000, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 210825945111, opp0 := 29146829000, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_950 : DagTree :=
  DagTree.entry 74192334868 28073050123 172075647072 [(1, .toTable 6), (4, .toTable 6)]

private noncomputable def p17_sub_951 : DagTree := DagTree.split p17_ent_949 245731074231 p17_ent_950

private noncomputable def p17_ent_952 : DagTree :=
  DagTree.entry 75184227521 26846278400 171840768002 [(0, .toMirror 6), (6, .toTable 0)]

private noncomputable def p17_ent_953 : DagTree :=
  DagTree.entry 76408967176 25856352263 172075581520 [(6, .toTable 4)]

private noncomputable def p17_sub_954 : DagTree := DagTree.split p17_ent_952 247024995523 p17_ent_953

private noncomputable def p17_sub_955 : DagTree := DagTree.split p17_sub_951 246267981940 p17_sub_954

private noncomputable def p17_ent_956 : DagTree :=
  DagTree.entry 77344882781 24786284546 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 24920502274, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214783836253, opp0 := 24920502274, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 162225238018, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 77479100509, opp0 := 162225238018, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_957 : DagTree :=
  DagTree.entry 77344915531 24786251796 171941429408 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 24786251924, next0 := 172075647264, footprint := 18, threats := ⟨50331840, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 24786251924, next0 := 172075647264, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 24920469524, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 214783869003, opp0 := 24920469524, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 162225205268, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 77479133259, opp0 := 162225205268, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_958 : DagTree := DagTree.split p17_ent_956 249286312189 p17_ent_957

private noncomputable def p17_ent_959 : DagTree :=
  DagTree.entry 77361054156 24765796355 171937112592 []

private noncomputable def p17_ent_960 : DagTree :=
  DagTree.entry 77417783433 25116037190 172344082704 []

private noncomputable def p17_ent_961 : DagTree :=
  DagTree.entry 77686218761 24847601862 172344082704 []

private noncomputable def p17_sub_962 : DagTree := DagTree.split p17_ent_960 249761866137 p17_ent_961

private noncomputable def p17_sub_963 : DagTree := DagTree.split p17_ent_959 249298166748 p17_sub_962

private noncomputable def p17_sub_964 : DagTree := DagTree.split p17_sub_958 249286344939 p17_sub_963

private noncomputable def p17_sub_965 : DagTree := DagTree.split p17_sub_955 248484548696 p17_sub_964

noncomputable def p17_chunk_966 : DagTree := p17_sub_965

noncomputable def p17_node_967 : DagTree := DagTree.split p17_chunk_948 245715887429 p17_chunk_966

noncomputable def p17_node_968 : DagTree := DagTree.split p17_node_930 233309687959 p17_node_967

private noncomputable def p17_ent_969 : DagTree :=
  DagTree.entry 78422216711 23708835912 171941314704 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422216839, opp0 := 23708835928, next0 := 171941314848, footprint := 6, threats := ⟨12480, 520, 0, 66064⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 78422216839, opp0 := 23708835928, next0 := 171941314848, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6325256⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422216727, opp0 := 23708836040, next0 := 171941314848, footprint := 6, threats := ⟨12480, 520, 0, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 78422216727, opp0 := 23708836040, next0 := 171941314848, footprint := 121, threats := ⟨209430773763, 8254935, 798915, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 23843053640, next0 := 172075548816, footprint := 17, threats := ⟨50331651, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 23843053640, next0 := 172075548816, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 161147789384, next0 := 309380284560, footprint := 65, threats := ⟨206158430211, 2, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 78422233095, opp0 := 161147789384, next0 := 309380284560, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_970 : DagTree :=
  DagTree.entry 79766520002 22767300609 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 79766520514, opp0 := 22767300865, next0 := 172344083460, footprint := 3, threats := ⟨195, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 79766520514, opp0 := 22767300865, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_971 : DagTree := DagTree.split p17_ent_969 250363531415 p17_ent_970

private noncomputable def p17_ent_972 : DagTree :=
  DagTree.entry 80565596674 21565571521 171941430276 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699814402, opp0 := 21565571525, next0 := 172075648008, footprint := 18, threats := ⟨50331840, 520, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 80699814402, opp0 := 21565571525, next0 := 172075648008, footprint := 109, threats := ⟨209380454403, 8254935, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80699814402, opp0 := 21565572545, next0 := 172075649028, footprint := 17, threats := ⟨50331651, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 80699814402, opp0 := 21565572545, next0 := 172075649028, footprint := 110, threats := ⟨209380454592, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (6, .toTable 4)]

private noncomputable def p17_ent_973 : DagTree :=
  DagTree.entry 80670404738 21863415873 172344082692 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670405250, opp0 := 21863416129, next0 := 172344083460, footprint := 3, threats := ⟨195, 0, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670405250, opp0 := 21863416129, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255455, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_974 : DagTree := DagTree.split p17_ent_972 252507026950 p17_ent_973

private noncomputable def p17_sub_975 : DagTree := DagTree.split p17_sub_971 252110602694 p17_sub_974

private noncomputable def p17_ent_976 : DagTree :=
  DagTree.entry 80670437506 21863383105 172344082692 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670438018, opp0 := 21863383361, next0 := 172344083460, footprint := 3, threats := ⟨195, 8, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670438018, opp0 := 21863383361, next0 := 172344083460, footprint := 124, threats := ⟨209430786048, 8255447, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p17_ent_977 : DagTree :=
  DagTree.entry 80670437514 21863383109 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670438026, opp0 := 21863383365, next0 := 172344083472, footprint := 3, threats := ⟨195, 8, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670438026, opp0 := 21863383365, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255447, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_978 : DagTree := DagTree.split p17_ent_976 253014520198 p17_ent_977

private noncomputable def p17_ent_979 : DagTree :=
  DagTree.entry 80670470280 21863350343 172344082704 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80670470792, opp0 := 21863350599, next0 := 172344083472, footprint := 3, threats := ⟨195, 0, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 80670470792, opp0 := 21863350599, next0 := 172344083472, footprint := 124, threats := ⟨209430786048, 8255455, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_980 : DagTree :=
  DagTree.entry 87077167129 15183958022 172071387232 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15183958086, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15183958086, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15184023558, next0 := 172075647072, footprint := 18, threats := ⟨50331840, 524288, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15184023558, next0 := 172075647072, footprint := 109, threats := ⟨209380454403, 7731167, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15452393478, next0 := 172344016992, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 87081361433, opp0 := 15452393478, next0 := 172344016992, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p17_ent_981 : DagTree :=
  DagTree.entry 87081353608 15183905351 172075521040 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081354632, opp0 := 15183905367, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 532480, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87081354632, opp0 := 15183905367, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 7722975, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081353624, opp0 := 15183906375, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 532480, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87081353624, opp0 := 15183906375, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 7722975, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87081353624, opp0 := 15452340807, next0 := 172343956512, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 87081353624, opp0 := 15452340807, next0 := 172343956512, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p17_sub_982 : DagTree := DagTree.split p17_ent_980 259148554361 p17_ent_981

private noncomputable def p17_sub_983 : DagTree := DagTree.split p17_ent_979 253014552984 p17_sub_982

private noncomputable def p17_sub_984 : DagTree := DagTree.split p17_sub_978 253014520218 p17_sub_983

private noncomputable def p17_sub_985 : DagTree := DagTree.split p17_sub_975 253014487430 p17_sub_984

noncomputable def p17_chunk_986 : DagTree := p17_sub_985

private noncomputable def p17_ent_987 : DagTree :=
  DagTree.entry 87142175426 15123095809 172075533316 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142176450, opp0 := 15123095813, next0 := 172075534344, footprint := 20, threats := ⟨50343936, 2662400, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87142176450, opp0 := 15123095813, next0 := 172075534344, footprint := 107, threats := ⟨209380442307, 5593055, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142175430, opp0 := 15123096833, next0 := 172075534344, footprint := 20, threats := ⟨50343936, 2663424, 4096, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 87142175430, opp0 := 15123096833, next0 := 172075534344, footprint := 107, threats := ⟨209380442307, 5592031, 794819, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87142175430, opp0 := 15391531265, next0 := 172343968776, footprint := 6, threats := ⟨12480, 1032, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 87142175430, opp0 := 15391531265, next0 := 172343968776, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p17_ent_988 : DagTree :=
  DagTree.entry 87146369224 15118901255 172075532560 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87146385608, opp0 := 15118901271, next0 := 172075548960, footprint := 18, threats := ⟨50331840, 2663042, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 87146385608, opp0 := 15118901271, next0 := 172075548960, footprint := 109, threats := ⟨209380454403, 5592413, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 87146369240, opp0 := 15387336711, next0 := 172343968032, footprint := 6, threats := ⟨12480, 2, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 87146369240, opp0 := 15387336711, next0 := 172343968032, footprint := 121, threats := ⟨209430773763, 8255453, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_989 : DagTree := DagTree.split p17_ent_987 259217708742 p17_ent_988

private noncomputable def p17_ent_990 : DagTree :=
  DagTree.entry 89262428290 13271392321 172344082692 []

private noncomputable def p17_ent_991 : DagTree :=
  DagTree.entry 90211934530 11818570369 171840766980 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227650888002, opp0 := 11818571393, next0 := 309279721476, footprint := 65, threats := ⟨206158430211, 2097168, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 227650888002, opp0 := 11818571393, next0 := 309279721476, footprint := 62, threats := ⟨3272356032, 6158287, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 90211935554, opp0 := 149257523841, next0 := 309279721476, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 90211935554, opp0 := 149257523841, next0 := 309279721476, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_992 : DagTree := DagTree.split p17_ent_990 261606510982 p17_ent_991

private noncomputable def p17_sub_993 : DagTree := DagTree.split p17_sub_989 259221901784 p17_sub_992

private noncomputable def p17_ent_994 : DagTree :=
  DagTree.entry 90279043394 11852124801 171941430276 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227717996866, opp0 := 11852125825, next0 := 309380384772, footprint := 65, threats := ⟨206158430211, 2097168, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 227717996866, opp0 := 11852125825, next0 := 309380384772, footprint := 62, threats := ⟨3272356032, 6158287, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 90279044418, opp0 := 149291078273, next0 := 309380384772, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 90279044418, opp0 := 149291078273, next0 := 309380384772, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_995 : DagTree :=
  DagTree.entry 90279044418 11986342529 172075649028 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227717997890, opp0 := 12254777985, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 227717997890, opp0 := 12254777985, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 90547479874, opp0 := 149425296001, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 90547479874, opp0 := 149425296001, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_996 : DagTree := DagTree.split p17_ent_994 262220473670 p17_ent_995

private noncomputable def p17_ent_997 : DagTree :=
  DagTree.entry 90298425367 12235395144 172344082592 [(1, .toTable 6)]

private noncomputable def p17_ent_998 : DagTree :=
  DagTree.entry 90566860807 11966959704 172344082592 [(1, .toTable 6)]

private noncomputable def p17_ent_999 : DagTree :=
  DagTree.entry 91637948424 10891563015 172339773520 [(0, .toTable 3), (2, .toTable 2), (3, .toTable 6), (6, .toTable 3)]

private noncomputable def p17_sub_1000 : DagTree := DagTree.split p17_ent_998 262910943399 p17_ent_999

private noncomputable def p17_sub_1001 : DagTree := DagTree.split p17_ent_997 262642507959 p17_sub_1000

private noncomputable def p17_sub_1002 : DagTree := DagTree.split p17_sub_996 262354693446 p17_sub_1001

private noncomputable def p17_sub_1003 : DagTree := DagTree.split p17_sub_993 262052701510 p17_sub_1002

noncomputable def p17_chunk_1004 : DagTree := p17_sub_1003

noncomputable def p17_node_1005 : DagTree := DagTree.split p17_chunk_986 259156874648 p17_chunk_1004

private noncomputable def p17_ent_1006 : DagTree :=
  DagTree.entry 91637981192 10891579399 172339822672 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 66))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p17_ent_1007 : DagTree :=
  DagTree.entry 91642134536 10891558935 172343955552 [(1, .toTable 1), (2, .toTable 2), (6, .toTable 1)]

private noncomputable def p17_sub_1008 : DagTree := DagTree.split p17_ent_1006 263977803864 p17_ent_1007

private noncomputable def p17_ent_1009 : DagTree :=
  DagTree.entry 91642134664 10891558999 172343955744 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_1010 : DagTree :=
  DagTree.entry 91642142728 10891563031 172343967840 [(2, .toTable 2), (6, .toTable 1)]

private noncomputable def p17_sub_1011 : DagTree := DagTree.split p17_ent_1009 263986090408 p17_ent_1010

private noncomputable def p17_sub_1012 : DagTree := DagTree.split p17_sub_1008 263986090088 p17_sub_1011

private noncomputable def p17_ent_1013 : DagTree :=
  DagTree.entry 91642175496 10891579415 172344016992 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p17_ent_1014 : DagTree :=
  DagTree.entry 94491117085 7539265986 171840645152 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 231930070557, opp0 := 7572820418, next0 := 309313153056, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 231930070557, opp0 := 7572820418, next0 := 309313153056, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p17_sub_1015 : DagTree := DagTree.split p17_ent_1013 263986192488 p17_ent_1014

private noncomputable def p17_ent_1016 : DagTree :=
  DagTree.entry 94524751901 7606415426 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 231963705373, opp0 := 7740633154, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 231963705373, opp0 := 7740633154, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 94658969629, opp0 := 145045368898, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 94658969629, opp0 := 145045368898, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_1017 : DagTree :=
  DagTree.entry 94524751949 7606415378 171941429408 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 231963705421, opp0 := 7740633106, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 231963705421, opp0 := 7740633106, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 94658969677, opp0 := 145045368850, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 94658969677, opp0 := 145045368850, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_ent_1018 : DagTree :=
  DagTree.entry 94524784651 7606382676 171941429408 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 94659002379, opp0 := 7606382804, next0 := 172075647264, footprint := 18, threats := ⟨50331840, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 94659002379, opp0 := 7606382804, next0 := 172075647264, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 231963738123, opp0 := 7740600404, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 231963738123, opp0 := 7740600404, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 94659002379, opp0 := 145045336148, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 94659002379, opp0 := 145045336148, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p17_sub_1019 : DagTree := DagTree.split p17_ent_1017 266466181357 p17_ent_1018

private noncomputable def p17_sub_1020 : DagTree := DagTree.split p17_ent_1016 266466181309 p17_sub_1019

private noncomputable def p17_sub_1021 : DagTree := DagTree.split p17_sub_1015 266331762237 p17_sub_1020

private noncomputable def p17_sub_1022 : DagTree := DagTree.split p17_sub_1012 263986110568 p17_sub_1021

noncomputable def p17_chunk_1023 : DagTree := p17_sub_1022

private noncomputable def p17_ent_1024 : DagTree :=
  DagTree.entry 266304 206158430208 275968958593 []

private noncomputable def p17_ent_1025 : DagTree :=
  DagTree.entry 1314880 206158954496 275970531457 []

private noncomputable def p17_sub_1026 : DagTree := DagTree.split p17_ent_1024 275969224897 p17_ent_1025

private noncomputable def p17_ent_1027 : DagTree :=
  DagTree.entry 1339392 206158954560 275970556033 [(2, .toTable 4)]

private noncomputable def p17_ent_1028 : DagTree :=
  DagTree.entry 1839104 206158430272 275970531457 [(3, .toMirror 4)]

private noncomputable def p17_sub_1029 : DagTree := DagTree.split p17_ent_1027 275971895425 p17_ent_1028

private noncomputable def p17_sub_1030 : DagTree := DagTree.split p17_sub_1026 275971846337 p17_sub_1029

private noncomputable def p17_ent_1031 : DagTree :=
  DagTree.entry 811086 206161580161 275972653328 []

private noncomputable def p17_ent_1032 : DagTree :=
  DagTree.entry 811350 206161580169 275972653600 [(1, .toTable 2)]

private noncomputable def p17_sub_1033 : DagTree := DagTree.split p17_ent_1031 275973464414 p17_ent_1032

private noncomputable def p17_ent_1034 : DagTree :=
  DagTree.entry 844098 206161580161 275972686340 []

private noncomputable def p17_ent_1035 : DagTree :=
  DagTree.entry 844118 206161580681 275972686880 []

private noncomputable def p17_ent_1036 : DagTree :=
  DagTree.entry 1835267 206160527552 275972624900 [(0, .toMirror 6), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toMirror 6)]

private noncomputable def p17_sub_1037 : DagTree := DagTree.split p17_ent_1035 275973530998 p17_ent_1036

private noncomputable def p17_sub_1038 : DagTree := DagTree.split p17_ent_1034 275973530438 p17_sub_1037

private noncomputable def p17_sub_1039 : DagTree := DagTree.split p17_sub_1033 275973464950 p17_sub_1038

private noncomputable def p17_sub_1040 : DagTree := DagTree.split p17_sub_1030 275972370561 p17_sub_1039

noncomputable def p17_chunk_1041 : DagTree := p17_sub_1040

noncomputable def p17_node_1042 : DagTree := DagTree.split p17_chunk_1023 266466214059 p17_chunk_1041

noncomputable def p17_node_1043 : DagTree := DagTree.split p17_node_1005 263977721944 p17_node_1042

noncomputable def p17_node_1044 : DagTree := DagTree.split p17_node_968 250030301465 p17_node_1043

private noncomputable def p17_ent_1045 : DagTree :=
  DagTree.entry 1835277 206160527554 275972624912 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 6)]

private noncomputable def p17_ent_1046 : DagTree :=
  DagTree.entry 1835278 206160527553 275972624912 [(0, .toTable 2)]

private noncomputable def p17_sub_1047 : DagTree := DagTree.split p17_ent_1045 275974460189 p17_ent_1046

private noncomputable def p17_ent_1048 : DagTree :=
  DagTree.entry 1835271 206160528064 275972625416 [(0, .toTable 6)]

private noncomputable def p17_ent_1049 : DagTree :=
  DagTree.entry 1835291 206160528068 275972625440 [(1, .toTable 6), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_sub_1050 : DagTree := DagTree.split p17_ent_1048 275974460687 p17_ent_1049

private noncomputable def p17_sub_1051 : DagTree := DagTree.split p17_sub_1047 275974460190 p17_sub_1050

private noncomputable def p17_ent_1052 : DagTree :=
  DagTree.entry 1835293 206160528066 275972625440 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1053 : DagTree :=
  DagTree.entry 1835789 206160527570 275972625440 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p17_sub_1054 : DagTree := DagTree.split p17_ent_1052 275974460733 p17_ent_1053

private noncomputable def p17_ent_1055 : DagTree :=
  DagTree.entry 1835797 206160527562 275972625440 [(1, .toTable 6), (2, .toTable 1), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1056 : DagTree :=
  DagTree.entry 1835798 206160527561 275972625440 [(1, .toTable 6), (2, .toTable 6), (3, .toTable 6), (4, .toTable 6), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p17_sub_1057 : DagTree := DagTree.split p17_ent_1055 275974461237 p17_ent_1056

private noncomputable def p17_sub_1058 : DagTree := DagTree.split p17_sub_1054 275974461229 p17_sub_1057

private noncomputable def p17_sub_1059 : DagTree := DagTree.split p17_sub_1051 275974460731 p17_sub_1058

noncomputable def p17_chunk_1060 : DagTree := p17_sub_1059

private noncomputable def p17_ent_1061 : DagTree :=
  DagTree.entry 1835022 206160531457 275972628560 [(0, .toTable 6)]

private noncomputable def p17_ent_1062 : DagTree :=
  DagTree.entry 1835015 206160531520 275972628616 [(0, .toTable 0)]

private noncomputable def p17_sub_1063 : DagTree := DagTree.split p17_ent_1061 275974463582 p17_ent_1062

private noncomputable def p17_ent_1064 : DagTree :=
  DagTree.entry 1835031 206160531528 275972628640 [(1, .toTable 6), (2, .toTable 6), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879741975, opp0 := 206164725832, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879741975, opp0 := 206164725832, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1065 : DagTree :=
  DagTree.entry 1835037 206160531522 275972628640 [(1, .toTable 1), (2, .toTable 6), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879741981, opp0 := 206164725826, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879741981, opp0 := 206164725826, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 6)]

private noncomputable def p17_sub_1066 : DagTree := DagTree.split p17_ent_1064 275974463671 p17_ent_1065

private noncomputable def p17_sub_1067 : DagTree := DagTree.split p17_sub_1063 275974463631 p17_sub_1066

private noncomputable def p17_ent_1068 : DagTree :=
  DagTree.entry 1835094 206160531465 275972628640 [(1, .toTable 6), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742038, opp0 := 206164725769, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742038, opp0 := 206164725769, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_ent_1069 : DagTree :=
  DagTree.entry 1835098 206160531461 275972628640 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_sub_1070 : DagTree := DagTree.split p17_ent_1068 275974463734 p17_ent_1069

private noncomputable def p17_ent_1071 : DagTree :=
  DagTree.entry 1835271 206160531648 275972629000 [(0, .toTable 0)]

private noncomputable def p17_ent_1072 : DagTree :=
  DagTree.entry 1835287 206160531656 275972629024 [(1, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029591, opp0 := 206177308872, next0 := 275993600544, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029591, opp0 := 206177308872, next0 := 275993600544, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1073 : DagTree :=
  DagTree.entry 1835293 206160531650 275972629024 []

private noncomputable def p17_sub_1074 : DagTree := DagTree.split p17_ent_1072 275974464311 p17_ent_1073

private noncomputable def p17_sub_1075 : DagTree := DagTree.split p17_ent_1071 275974464271 p17_sub_1074

private noncomputable def p17_sub_1076 : DagTree := DagTree.split p17_sub_1070 275974463738 p17_sub_1075

private noncomputable def p17_sub_1077 : DagTree := DagTree.split p17_sub_1067 275974463677 p17_sub_1076

noncomputable def p17_chunk_1078 : DagTree := p17_sub_1077

noncomputable def p17_node_1079 : DagTree := DagTree.split p17_chunk_1060 275974461238 p17_chunk_1078

private noncomputable def p17_ent_1080 : DagTree :=
  DagTree.entry 1835354 206160531589 275972629024 [(2, .toTable 2)]

private noncomputable def p17_ent_1081 : DagTree :=
  DagTree.entry 1835405 206160531538 275972629024 []

private noncomputable def p17_sub_1082 : DagTree := DagTree.split p17_ent_1080 275974464378 p17_ent_1081

private noncomputable def p17_ent_1083 : DagTree :=
  DagTree.entry 1835790 206160531649 275972629520 []

private noncomputable def p17_ent_1084 : DagTree :=
  DagTree.entry 1836571 206160531908 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743515, opp0 := 206164726212, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743515, opp0 := 206164726212, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030875, opp0 := 206177309124, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030875, opp0 := 206177309124, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_sub_1085 : DagTree := DagTree.split p17_ent_1083 275974465310 p17_ent_1084

private noncomputable def p17_sub_1086 : DagTree := DagTree.split p17_sub_1082 275974464429 p17_sub_1085

private noncomputable def p17_ent_1087 : DagTree :=
  DagTree.entry 1836573 206160531906 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743517, opp0 := 206164726210, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743517, opp0 := 206164726210, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030877, opp0 := 206177309122, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030877, opp0 := 206177309122, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_ent_1088 : DagTree :=
  DagTree.entry 1836807 206160531672 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743751, opp0 := 206164725976, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743751, opp0 := 206164725976, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031111, opp0 := 206177308888, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6031111, opp0 := 206177308888, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toMirror 6)]

private noncomputable def p17_sub_1089 : DagTree := DagTree.split p17_ent_1087 275974467133 p17_ent_1088

private noncomputable def p17_ent_1090 : DagTree :=
  DagTree.entry 1836819 206160531660 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743763, opp0 := 206164725964, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743763, opp0 := 206164725964, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031123, opp0 := 206177308876, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6031123, opp0 := 206177308876, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1091 : DagTree :=
  DagTree.entry 1836821 206160531658 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879743765, opp0 := 206164725962, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879743765, opp0 := 206164725962, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031125, opp0 := 206177308874, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6031125, opp0 := 206177308874, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_ent_1092 : DagTree :=
  DagTree.entry 1839110 206160527425 275972628616 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746054, opp0 := 206164721729, next0 := 550854729864, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746054, opp0 := 206164721729, next0 := 550854729864, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toMirror 6)]

private noncomputable def p17_sub_1093 : DagTree := DagTree.split p17_ent_1091 275974467381 p17_ent_1092

private noncomputable def p17_sub_1094 : DagTree := DagTree.split p17_ent_1090 275974467379 p17_sub_1093

private noncomputable def p17_sub_1095 : DagTree := DagTree.split p17_sub_1089 275974467367 p17_sub_1094

private noncomputable def p17_sub_1096 : DagTree := DagTree.split p17_sub_1086 275974467131 p17_sub_1095

noncomputable def p17_chunk_1097 : DagTree := p17_sub_1096

private noncomputable def p17_ent_1098 : DagTree :=
  DagTree.entry 1839126 206160527433 275972628640 [(1, .toTable 6), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879746070, opp0 := 206164721737, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879746070, opp0 := 206164721737, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_ent_1099 : DagTree :=
  DagTree.entry 1839130 206160527429 275972628640 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_sub_1100 : DagTree := DagTree.split p17_ent_1098 275974467766 p17_ent_1099

private noncomputable def p17_ent_1101 : DagTree :=
  DagTree.entry 1839118 206160527553 275972628752 [(0, .toTable 1)]

private noncomputable def p17_ent_1102 : DagTree :=
  DagTree.entry 1839374 206160527569 275972629024 []

private noncomputable def p17_sub_1103 : DagTree := DagTree.split p17_ent_1101 275974467870 p17_ent_1102

private noncomputable def p17_sub_1104 : DagTree := DagTree.split p17_sub_1100 275974467770 p17_sub_1103

private noncomputable def p17_ent_1105 : DagTree :=
  DagTree.entry 1839386 206160527557 275972629024 [(2, .toTable 2)]

private noncomputable def p17_ent_1106 : DagTree :=
  DagTree.entry 1839389 206160529090 275972630560 []

private noncomputable def p17_sub_1107 : DagTree := DagTree.split p17_ent_1105 275974468410 p17_ent_1106

private noncomputable def p17_ent_1108 : DagTree :=
  DagTree.entry 1839885 206160528594 275972630560 []

private noncomputable def p17_ent_1109 : DagTree :=
  DagTree.entry 1840395 206160528084 275972630560 [(2, .toTable 3)]

private noncomputable def p17_ent_1110 : DagTree :=
  DagTree.entry 1840397 206160528082 275972630560 []

private noncomputable def p17_sub_1111 : DagTree := DagTree.split p17_ent_1109 275974470955 p17_ent_1110

private noncomputable def p17_sub_1112 : DagTree := DagTree.split p17_ent_1108 275974470445 p17_sub_1111

private noncomputable def p17_sub_1113 : DagTree := DagTree.split p17_sub_1107 275974469949 p17_sub_1112

private noncomputable def p17_sub_1114 : DagTree := DagTree.split p17_sub_1104 275974468398 p17_sub_1113

noncomputable def p17_chunk_1115 : DagTree := p17_sub_1114

noncomputable def p17_node_1116 : DagTree := DagTree.split p17_chunk_1097 275974467726 p17_chunk_1115

noncomputable def p17_node_1117 : DagTree := DagTree.split p17_node_1079 275974464317 p17_node_1116

private noncomputable def p17_ent_1118 : DagTree :=
  DagTree.entry 1840398 206160528081 275972630560 []

private noncomputable def p17_ent_1119 : DagTree :=
  DagTree.entry 1840405 206160528074 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747349, opp0 := 206164722378, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747349, opp0 := 206164722378, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034709, opp0 := 206177305290, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034709, opp0 := 206177305290, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_sub_1120 : DagTree := DagTree.split p17_ent_1118 275974470958 p17_ent_1119

private noncomputable def p17_ent_1121 : DagTree :=
  DagTree.entry 1840406 206160528073 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747350, opp0 := 206164722377, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747350, opp0 := 206164722377, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034710, opp0 := 206177305289, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034710, opp0 := 206177305289, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_ent_1122 : DagTree :=
  DagTree.entry 1840666 206160527813 275972630560 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879747610, opp0 := 206164722117, next0 := 550854731808, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879747610, opp0 := 206164722117, next0 := 550854731808, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034970, opp0 := 206177305029, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034970, opp0 := 206177305029, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_sub_1123 : DagTree := DagTree.split p17_ent_1121 275974470966 p17_ent_1122

private noncomputable def p17_sub_1124 : DagTree := DagTree.split p17_sub_1120 275974470965 p17_sub_1123

private noncomputable def p17_ent_1125 : DagTree :=
  DagTree.entry 1843479 206160532168 275972637728 [(2, .toTable 2)]

private noncomputable def p17_ent_1126 : DagTree :=
  DagTree.entry 1851406 206160539649 275972653136 [(0, .toTable 6)]

private noncomputable def p17_sub_1127 : DagTree := DagTree.split p17_ent_1125 275974481207 p17_ent_1126

private noncomputable def p17_ent_1128 : DagTree :=
  DagTree.entry 1851399 206160539712 275972653192 [(0, .toTable 0)]

private noncomputable def p17_ent_1129 : DagTree :=
  DagTree.entry 1851415 206160539720 275972653216 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758359, opp0 := 206164734024, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 207234281544, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 207234281544, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1130 : DagTree :=
  DagTree.entry 1851419 206160539716 275972653216 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 207234281540, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 207234281540, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_sub_1131 : DagTree := DagTree.split p17_ent_1129 275974504631 p17_ent_1130

private noncomputable def p17_sub_1132 : DagTree := DagTree.split p17_ent_1128 275974504591 p17_sub_1131

private noncomputable def p17_sub_1133 : DagTree := DagTree.split p17_sub_1127 275974504542 p17_sub_1132

private noncomputable def p17_sub_1134 : DagTree := DagTree.split p17_sub_1124 275974471226 p17_sub_1133

noncomputable def p17_chunk_1135 : DagTree := p17_sub_1134

private noncomputable def p17_ent_1136 : DagTree :=
  DagTree.entry 1851421 206160539714 275972653216 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758365, opp0 := 206164734018, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758365, opp0 := 206164734018, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 207234281538, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 207234281538, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1137 : DagTree :=
  DagTree.entry 1851478 206160539657 275972653216 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758422, opp0 := 206164733961, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758422, opp0 := 206164733961, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628694, opp0 := 207234281481, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18628694, opp0 := 207234281481, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_sub_1138 : DagTree := DagTree.split p17_ent_1136 275974504637 p17_ent_1137

private noncomputable def p17_ent_1139 : DagTree :=
  DagTree.entry 1851482 206160539653 275972653216 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628698, opp0 := 207234281477, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18628698, opp0 := 207234281477, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1140 : DagTree :=
  DagTree.entry 1851675 206160539844 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_1141 : DagTree := DagTree.split p17_ent_1139 275974504698 p17_ent_1140

private noncomputable def p17_sub_1142 : DagTree := DagTree.split p17_sub_1138 275974504694 p17_sub_1141

private noncomputable def p17_ent_1143 : DagTree :=
  DagTree.entry 1851738 206160539781 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_1144 : DagTree :=
  DagTree.entry 1851802 206160539717 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_1145 : DagTree := DagTree.split p17_ent_1143 275974505338 p17_ent_1144

private noncomputable def p17_ent_1146 : DagTree :=
  DagTree.entry 1851850 206160539669 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p17_ent_1147 : DagTree :=
  DagTree.entry 1852291 206160539724 275972654096 []

private noncomputable def p17_ent_1148 : DagTree :=
  DagTree.entry 1855489 206160535616 275972653186 [(0, .toTable 5), (1, .toTable 0), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632705, opp0 := 207234277440, next0 := 277063172226, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632705, opp0 := 207234277440, next0 := 277063172226, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p17_sub_1149 : DagTree := DagTree.split p17_ent_1147 275974506387 p17_ent_1148

private noncomputable def p17_sub_1150 : DagTree := DagTree.split p17_ent_1146 275974505450 p17_sub_1149

private noncomputable def p17_sub_1151 : DagTree := DagTree.split p17_sub_1145 275974505402 p17_sub_1150

private noncomputable def p17_sub_1152 : DagTree := DagTree.split p17_sub_1142 275974505275 p17_sub_1151

noncomputable def p17_chunk_1153 : DagTree := p17_sub_1152

noncomputable def p17_node_1154 : DagTree := DagTree.split p17_chunk_1135 275974504635 p17_chunk_1153

private noncomputable def p17_ent_1155 : DagTree :=
  DagTree.entry 1855510 206160535625 275972653216 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879762454, opp0 := 206164729929, next0 := 550854754464, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879762454, opp0 := 206164729929, next0 := 550854754464, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632726, opp0 := 207234277449, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632726, opp0 := 207234277449, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1156 : DagTree :=
  DagTree.entry 1855514 206160535621 275972653216 [(1, .toTable 1), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632730, opp0 := 207234277445, next0 := 277063172256, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632730, opp0 := 207234277445, next0 := 277063172256, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_sub_1157 : DagTree := DagTree.split p17_ent_1155 275974508726 p17_ent_1156

private noncomputable def p17_ent_1158 : DagTree :=
  DagTree.entry 1855491 206160535744 275972653316 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toMirror 6)]

private noncomputable def p17_ent_1159 : DagTree :=
  DagTree.entry 1855499 206160535748 275972653328 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 4), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p17_sub_1160 : DagTree := DagTree.split p17_ent_1158 275974508807 p17_ent_1159

private noncomputable def p17_sub_1161 : DagTree := DagTree.split p17_sub_1157 275974508730 p17_sub_1160

private noncomputable def p17_ent_1162 : DagTree :=
  DagTree.entry 1855755 206160535764 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632971, opp0 := 206164730068, next0 := 275993625120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 18632971, opp0 := 206164730068, next0 := 275993625120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632971, opp0 := 207234277588, next0 := 277063172640, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632971, opp0 := 207234277588, next0 := 277063172640, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1163 : DagTree :=
  DagTree.entry 1855770 206160535749 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_1164 : DagTree := DagTree.split p17_ent_1162 275974509355 p17_ent_1163

private noncomputable def p17_ent_1165 : DagTree :=
  DagTree.entry 1855882 206160535637 275972653600 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18633098, opp0 := 206164729941, next0 := 275993625120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 18633098, opp0 := 206164729941, next0 := 275993625120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18633098, opp0 := 207234277461, next0 := 277063172640, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18633098, opp0 := 207234277461, next0 := 277063172640, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p17_ent_1166 : DagTree :=
  DagTree.entry 1856003 206160536000 275972654084 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_ent_1167 : DagTree :=
  DagTree.entry 1856011 206160536004 275972654096 []

private noncomputable def p17_sub_1168 : DagTree := DagTree.split p17_ent_1166 275974510087 p17_ent_1167

private noncomputable def p17_sub_1169 : DagTree := DagTree.split p17_ent_1165 275974509482 p17_sub_1168

private noncomputable def p17_sub_1170 : DagTree := DagTree.split p17_sub_1164 275974509370 p17_sub_1169

private noncomputable def p17_sub_1171 : DagTree := DagTree.split p17_sub_1161 275974508827 p17_sub_1170

noncomputable def p17_chunk_1172 : DagTree := p17_sub_1171

private noncomputable def p17_ent_1173 : DagTree :=
  DagTree.entry 1860355 206160531660 275972654096 []

private noncomputable def p17_ent_1174 : DagTree :=
  DagTree.entry 1861131 206160531924 275972655136 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p17_sub_1175 : DagTree := DagTree.split p17_ent_1173 275974514451 p17_ent_1174

private noncomputable def p17_ent_1176 : DagTree :=
  DagTree.entry 1851399 206160572416 275972685896 [(0, .toTable 6)]

private noncomputable def p17_ent_1177 : DagTree :=
  DagTree.entry 1851419 206160572420 275972685920 [(1, .toTable 6), (2, .toTable 6), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p17_sub_1178 : DagTree := DagTree.split p17_ent_1176 275974537295 p17_ent_1177

private noncomputable def p17_sub_1179 : DagTree := DagTree.split p17_sub_1175 275974516267 p17_sub_1178

private noncomputable def p17_ent_1180 : DagTree :=
  DagTree.entry 1851421 206160572418 275972685920 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p17_ent_1181 : DagTree :=
  DagTree.entry 1851543 206160572488 275972686112 []

private noncomputable def p17_sub_1182 : DagTree := DagTree.split p17_ent_1180 275974537341 p17_ent_1181

private noncomputable def p17_ent_1183 : DagTree :=
  DagTree.entry 1851549 206160572482 275972686112 []

private noncomputable def p17_ent_1184 : DagTree :=
  DagTree.entry 1851595 206160572436 275972686112 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p17_ent_1185 : DagTree :=
  DagTree.entry 1851605 206160572426 275972686112 []

private noncomputable def p17_sub_1186 : DagTree := DagTree.split p17_ent_1184 275974537707 p17_ent_1185

private noncomputable def p17_sub_1187 : DagTree := DagTree.split p17_ent_1183 275974537661 p17_sub_1186

private noncomputable def p17_sub_1188 : DagTree := DagTree.split p17_sub_1182 275974537655 p17_sub_1187

private noncomputable def p17_sub_1189 : DagTree := DagTree.split p17_sub_1179 275974537339 p17_sub_1188

noncomputable def p17_chunk_1190 : DagTree := p17_sub_1189

noncomputable def p17_node_1191 : DagTree := DagTree.split p17_chunk_1172 275974510107 p17_chunk_1190

noncomputable def p17_node_1192 : DagTree := DagTree.split p17_node_1154 275974508675 p17_node_1191

noncomputable def p17_node_1193 : DagTree := DagTree.split p17_node_1117 275974470957 p17_node_1192

noncomputable def p17_node_1194 : DagTree := DagTree.split p17_node_1044 275974460167 p17_node_1193

noncomputable def p17_node_1195 : DagTree := DagTree.split p17_node_895 232302846151 p17_node_1194

noncomputable def p17_node_1196 : DagTree := DagTree.split p17_node_596 210786084588 p17_node_1195

noncomputable def part_17 : DagTree := p17_node_1196

end LeanC4PL.Exports.B7x5Draw1
