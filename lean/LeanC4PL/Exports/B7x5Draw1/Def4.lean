import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p4_ent_0 : DagTree :=
  DagTree.entry 175399574 1158255945 71143917600 [(4, .toTable 5)]

private noncomputable def p4_ent_1 : DagTree :=
  DagTree.entry 175427584 1158226112 71143915777 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894904320, opp0 := 1426661568, next0 := 140131827969, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 1) ({ w := 7, h := 5, mine0 := 68894904320, opp0 := 1426661568, next0 := 140131827969, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 443863040, opp0 := 69877702848, next0 := 140131827969, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 1) ({ w := 7, h := 5, mine0 := 443863040, opp0 := 69877702848, next0 := 140131827969, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_2 : DagTree := DagTree.split p4_ent_0 71319317174 p4_ent_1

private noncomputable def p4_ent_3 : DagTree :=
  DagTree.entry 175448726 1158206793 71143917600 [(4, .toTable 6), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69877683529, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69877683529, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_4 : DagTree :=
  DagTree.entry 185860288 1141379329 71137501698 [(2, .toTable 3)]

private noncomputable def p4_sub_5 : DagTree := DagTree.split p4_ent_3 71319366326 p4_ent_4

private noncomputable def p4_sub_6 : DagTree := DagTree.split p4_sub_2 71319343361 p4_sub_5

private noncomputable def p4_ent_7 : DagTree :=
  DagTree.entry 185860292 1141379331 71137501704 [(2, .toTable 3)]

private noncomputable def p4_ent_8 : DagTree :=
  DagTree.entry 185860308 1141379339 71137501728 [(2, .toTable 3)]

private noncomputable def p4_sub_9 : DagTree := DagTree.split p4_ent_7 71323361996 p4_ent_8

private noncomputable def p4_ent_10 : DagTree :=
  DagTree.entry 185861568 1143484929 71139608578 [(0, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p4_ent_11 : DagTree :=
  DagTree.entry 185877952 1143484931 71139624964 []

private noncomputable def p4_sub_12 : DagTree := DagTree.split p4_ent_10 71325470146 p4_ent_11

private noncomputable def p4_sub_13 : DagTree := DagTree.split p4_sub_9 71323362036 p4_sub_12

private noncomputable def p4_sub_14 : DagTree := DagTree.split p4_sub_6 71323361986 p4_sub_13

noncomputable def p4_chunk_15 : DagTree := p4_sub_14

private noncomputable def p4_ent_16 : DagTree :=
  DagTree.entry 187957440 1141387521 71139607042 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_17 : DagTree :=
  DagTree.entry 187957444 1141387523 71139607048 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_18 : DagTree := DagTree.split p4_ent_16 71327564482 p4_ent_17

private noncomputable def p4_ent_19 : DagTree :=
  DagTree.entry 187957460 1141387531 71139607072 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_20 : DagTree :=
  DagTree.entry 187973824 1141388033 71139623938 [(4, .toTable 1)]

private noncomputable def p4_sub_21 : DagTree := DagTree.split p4_ent_19 71327564532 p4_ent_20

private noncomputable def p4_sub_22 : DagTree := DagTree.split p4_sub_18 71327564492 p4_sub_21

private noncomputable def p4_ent_23 : DagTree :=
  DagTree.entry 187973828 1141388035 71139623944 [(4, .toTable 2)]

private noncomputable def p4_ent_24 : DagTree :=
  DagTree.entry 187973844 1141388043 71139623968 [(4, .toTable 1)]

private noncomputable def p4_sub_25 : DagTree := DagTree.split p4_ent_23 71327597772 p4_ent_24

private noncomputable def p4_ent_26 : DagTree :=
  DagTree.entry 187990208 1141403905 71139656194 []

private noncomputable def p4_ent_27 : DagTree :=
  DagTree.entry 187990212 1141403907 71139656200 []

private noncomputable def p4_ent_28 : DagTree :=
  DagTree.entry 187990228 1141403915 71139656224 []

private noncomputable def p4_sub_29 : DagTree := DagTree.split p4_ent_27 71327646412 p4_ent_28

private noncomputable def p4_sub_30 : DagTree := DagTree.split p4_ent_26 71327646402 p4_sub_29

private noncomputable def p4_sub_31 : DagTree := DagTree.split p4_sub_25 71327597812 p4_sub_30

private noncomputable def p4_sub_32 : DagTree := DagTree.split p4_sub_22 71327597762 p4_sub_31

noncomputable def p4_chunk_33 : DagTree := p4_sub_32

noncomputable def p4_node_34 : DagTree := DagTree.split p4_chunk_15 71325502916 p4_chunk_33

private noncomputable def p4_ent_35 : DagTree :=
  DagTree.entry 187957442 1145581825 71143801348 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_36 : DagTree :=
  DagTree.entry 187957450 1145581829 71143801360 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_37 : DagTree := DagTree.split p4_ent_35 71331758790 p4_ent_36

private noncomputable def p4_ent_38 : DagTree :=
  DagTree.entry 187957962 1145581845 71143801888 [(1, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_39 : DagTree :=
  DagTree.entry 187973834 1145582341 71143818256 [(4, .toTable 2)]

private noncomputable def p4_sub_40 : DagTree := DagTree.split p4_ent_38 71331759850 p4_ent_39

private noncomputable def p4_sub_41 : DagTree := DagTree.split p4_sub_37 71331758810 p4_sub_40

private noncomputable def p4_ent_42 : DagTree :=
  DagTree.entry 187974346 1145582869 71143819296 []

private noncomputable def p4_ent_43 : DagTree :=
  DagTree.entry 187990210 1145598209 71143850500 []

private noncomputable def p4_sub_44 : DagTree := DagTree.split p4_ent_42 71331793642 p4_ent_43

private noncomputable def p4_ent_45 : DagTree :=
  DagTree.entry 187990218 1145598213 71143850512 []

private noncomputable def p4_ent_46 : DagTree :=
  DagTree.entry 187998336 1145655360 71143915777 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_47 : DagTree :=
  DagTree.entry 202125532 1131414275 71143801888 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p4_sub_48 : DagTree := DagTree.split p4_ent_46 71331914113 p4_ent_47

private noncomputable def p4_sub_49 : DagTree := DagTree.split p4_ent_45 71331840730 p4_sub_48

private noncomputable def p4_sub_50 : DagTree := DagTree.split p4_sub_44 71331840710 p4_sub_49

private noncomputable def p4_sub_51 : DagTree := DagTree.split p4_sub_41 71331792090 p4_sub_50

noncomputable def p4_chunk_52 : DagTree := p4_sub_51

private noncomputable def p4_ent_53 : DagTree :=
  DagTree.entry 202158300 1131430659 71143851040 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202223836, opp0 := 1131431683, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 202223836, opp0 := 1131431683, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1131496195, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1131496195, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1399866115, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1399866115, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202159324, opp0 := 69850907395, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 2130688, 2, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 202159324, opp0 := 69850907395, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 6124767, 798913, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_54 : DagTree :=
  DagTree.entry 218931333 1110462538 71139655952 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_sub_55 : DagTree := DagTree.split p4_ent_53 71346009340 p4_ent_54

private noncomputable def p4_ent_56 : DagTree :=
  DagTree.entry 236191808 1091043331 71137497220 [(4, .toTable 1)]

private noncomputable def p4_ent_57 : DagTree :=
  DagTree.entry 236191808 1091043457 71137497346 [(4, .toTable 3)]

private noncomputable def p4_sub_58 : DagTree := DagTree.split p4_ent_56 71373689028 p4_ent_57

private noncomputable def p4_sub_59 : DagTree := DagTree.split p4_sub_55 71358587285 p4_sub_58

private noncomputable def p4_ent_60 : DagTree :=
  DagTree.entry 236191808 1091047552 71137501441 []

private noncomputable def p4_ent_61 : DagTree :=
  DagTree.entry 236191809 1091047808 71137501698 []

private noncomputable def p4_sub_62 : DagTree := DagTree.split p4_ent_60 71373693249 p4_ent_61

private noncomputable def p4_ent_63 : DagTree :=
  DagTree.entry 236191808 1091055616 71137509505 [(4, .toTable 2)]

private noncomputable def p4_ent_64 : DagTree :=
  DagTree.entry 236195904 1093140483 71139598468 []

private noncomputable def p4_ent_65 : DagTree :=
  DagTree.entry 236204040 1093140487 71139606608 []

private noncomputable def p4_sub_66 : DagTree := DagTree.split p4_ent_64 71375794372 p4_ent_65

private noncomputable def p4_sub_67 : DagTree := DagTree.split p4_ent_63 71373701313 p4_sub_66

private noncomputable def p4_sub_68 : DagTree := DagTree.split p4_sub_62 71373693507 p4_sub_67

private noncomputable def p4_sub_69 : DagTree := DagTree.split p4_sub_59 71373689154 p4_sub_68

noncomputable def p4_chunk_70 : DagTree := p4_sub_69

noncomputable def p4_node_71 : DagTree := DagTree.split p4_chunk_52 71345927420 p4_chunk_70

noncomputable def p4_node_72 : DagTree := DagTree.split p4_node_34 71327646452 p4_node_71

private noncomputable def p4_ent_73 : DagTree :=
  DagTree.entry 238289408 1091043776 71139595265 [(4, .toTable 2)]

private noncomputable def p4_ent_74 : DagTree :=
  DagTree.entry 236193408 1097335104 71143790593 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68955670144, opp0 := 1365770560, next0 := 140131702785, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 68955670144, opp0 := 1365770560, next0 := 140131702785, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_75 : DagTree := DagTree.split p4_ent_73 71377884673 p4_ent_74

private noncomputable def p4_ent_76 : DagTree :=
  DagTree.entry 238293132 1095246147 71143801360 [(4, .toTable 1)]

private noncomputable def p4_ent_77 : DagTree :=
  DagTree.entry 238293132 1095262275 71143817488 [(4, .toTable 2)]

private noncomputable def p4_sub_78 : DagTree := DagTree.split p4_ent_76 71382094492 p4_ent_77

private noncomputable def p4_sub_79 : DagTree := DagTree.split p4_sub_75 71379984001 p4_sub_78

private noncomputable def p4_ent_80 : DagTree :=
  DagTree.entry 238325900 1095327811 71143915792 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_81 : DagTree :=
  DagTree.entry 36986945 1560809472 71408058498 [(1, .toTable 2)]

private noncomputable def p4_sub_82 : DagTree := DagTree.split p4_ent_80 71382241692 p4_ent_81

private noncomputable def p4_ent_83 : DagTree :=
  DagTree.entry 36986970 1560809477 71408058528 [(2, .toTable 3), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_84 : DagTree :=
  DagTree.entry 36986909 1560842242 71408091232 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_sub_85 : DagTree := DagTree.split p4_ent_83 71445045498 p4_ent_84

private noncomputable def p4_sub_86 : DagTree := DagTree.split p4_sub_82 71445045443 p4_sub_85

private noncomputable def p4_sub_87 : DagTree := DagTree.split p4_sub_79 71382110620 p4_sub_86

noncomputable def p4_chunk_88 : DagTree := p4_sub_87

private noncomputable def p4_ent_89 : DagTree :=
  DagTree.entry 36987203 1560842368 71408091652 []

private noncomputable def p4_ent_90 : DagTree :=
  DagTree.entry 37019714 1560809473 71408091268 [(2, .toTable 3)]

private noncomputable def p4_sub_91 : DagTree := DagTree.split p4_ent_89 71445078855 p4_ent_90

private noncomputable def p4_ent_92 : DagTree :=
  DagTree.entry 37019713 1560809600 71408091394 [(2, .toTable 1)]

private noncomputable def p4_ent_93 : DagTree :=
  DagTree.entry 36986973 1560907778 71408156832 []

private noncomputable def p4_sub_94 : DagTree := DagTree.split p4_ent_92 71445111107 p4_ent_93

private noncomputable def p4_sub_95 : DagTree := DagTree.split p4_sub_91 71445110982 p4_sub_94

private noncomputable def p4_ent_96 : DagTree :=
  DagTree.entry 37019969 1560875136 71408157186 [(3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_97 : DagTree :=
  DagTree.entry 36972189 1565004098 71412238368 []

private noncomputable def p4_sub_98 : DagTree := DagTree.split p4_ent_96 71445177155 p4_ent_97

private noncomputable def p4_ent_99 : DagTree :=
  DagTree.entry 36986887 1565003776 71412252744 [(0, .toTable 0)]

private noncomputable def p4_ent_100 : DagTree :=
  DagTree.entry 36986903 1565003784 71412252768 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_101 : DagTree :=
  DagTree.entry 36986907 1565003780 71412252768 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_sub_102 : DagTree := DagTree.split p4_ent_100 71449239671 p4_ent_101

private noncomputable def p4_sub_103 : DagTree := DagTree.split p4_ent_99 71449239631 p4_sub_102

private noncomputable def p4_sub_104 : DagTree := DagTree.split p4_sub_98 71449210557 p4_sub_103

private noncomputable def p4_sub_105 : DagTree := DagTree.split p4_sub_95 71445143805 p4_sub_104

noncomputable def p4_chunk_106 : DagTree := p4_sub_105

noncomputable def p4_node_107 : DagTree := DagTree.split p4_chunk_88 71445078141 p4_chunk_106

private noncomputable def p4_ent_108 : DagTree :=
  DagTree.entry 36986909 1565003778 71412252768 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_109 : DagTree :=
  DagTree.entry 36986958 1565003777 71412252816 [(0, .toTable 1)]

private noncomputable def p4_sub_110 : DagTree := DagTree.split p4_ent_108 71449239677 p4_ent_109

private noncomputable def p4_ent_111 : DagTree :=
  DagTree.entry 36987086 1565003793 71412252960 [(1, .toTable 2)]

private noncomputable def p4_ent_112 : DagTree :=
  DagTree.entry 36987098 1565003781 71412252960 [(1, .toTable 2)]

private noncomputable def p4_sub_113 : DagTree := DagTree.split p4_ent_111 71449240046 p4_ent_112

private noncomputable def p4_sub_114 : DagTree := DagTree.split p4_sub_110 71449239774 p4_sub_113

private noncomputable def p4_ent_115 : DagTree :=
  DagTree.entry 36986967 1565036552 71412285600 []

private noncomputable def p4_ent_116 : DagTree :=
  DagTree.entry 36986971 1565036548 71412285600 []

private noncomputable def p4_sub_117 : DagTree := DagTree.split p4_ent_115 71449272567 p4_ent_116

private noncomputable def p4_ent_118 : DagTree :=
  DagTree.entry 36986973 1565036546 71412285600 []

private noncomputable def p4_ent_119 : DagTree :=
  DagTree.entry 37003355 1565020164 71412285600 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_120 : DagTree :=
  DagTree.entry 37019854 1565004049 71412285984 []

private noncomputable def p4_sub_121 : DagTree := DagTree.split p4_ent_119 71449288955 p4_ent_120

private noncomputable def p4_sub_122 : DagTree := DagTree.split p4_ent_118 71449272573 p4_sub_121

private noncomputable def p4_sub_123 : DagTree := DagTree.split p4_sub_117 71449272571 p4_sub_122

private noncomputable def p4_sub_124 : DagTree := DagTree.split p4_sub_114 71449240058 p4_sub_123

noncomputable def p4_chunk_125 : DagTree := p4_sub_124

private noncomputable def p4_ent_126 : DagTree :=
  DagTree.entry 37019866 1565004037 71412285984 []

private noncomputable def p4_ent_127 : DagTree :=
  DagTree.entry 37003483 1565085700 71412351264 []

private noncomputable def p4_sub_128 : DagTree := DagTree.split p4_ent_126 71449305850 p4_ent_127

private noncomputable def p4_ent_129 : DagTree :=
  DagTree.entry 37019971 1565069440 71412351492 []

private noncomputable def p4_ent_130 : DagTree :=
  DagTree.entry 41181254 1560842241 71412285576 [(0, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_131 : DagTree := DagTree.split p4_ent_129 71449371463 p4_ent_130

private noncomputable def p4_sub_132 : DagTree := DagTree.split p4_sub_128 71449354747 p4_sub_131

private noncomputable def p4_ent_133 : DagTree :=
  DagTree.entry 41181270 1560842249 71412285600 [(2, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_134 : DagTree :=
  DagTree.entry 41181274 1560842245 71412285600 [(2, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_sub_135 : DagTree := DagTree.split p4_ent_133 71453466870 p4_ent_134

private noncomputable def p4_ent_136 : DagTree :=
  DagTree.entry 41198465 1560826944 71412287490 [(0, .toTable 5)]

private noncomputable def p4_ent_137 : DagTree :=
  DagTree.entry 41181262 1560907777 71412351120 [(0, .toTable 5)]

private noncomputable def p4_ent_138 : DagTree :=
  DagTree.entry 41214018 1560875009 71412351108 [(0, .toTable 0), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_sub_139 : DagTree := DagTree.split p4_ent_137 71453532382 p4_ent_138

private noncomputable def p4_sub_140 : DagTree := DagTree.split p4_ent_136 71453485955 p4_sub_139

private noncomputable def p4_sub_141 : DagTree := DagTree.split p4_sub_135 71453466874 p4_sub_140

private noncomputable def p4_sub_142 : DagTree := DagTree.split p4_sub_132 71453466830 p4_sub_141

noncomputable def p4_chunk_143 : DagTree := p4_sub_142

noncomputable def p4_node_144 : DagTree := DagTree.split p4_chunk_125 71449305838 p4_chunk_143

noncomputable def p4_node_145 : DagTree := DagTree.split p4_node_107 71449239675 p4_node_144

noncomputable def p4_node_146 : DagTree := DagTree.split p4_node_72 71375810648 p4_node_145

private noncomputable def p4_ent_147 : DagTree :=
  DagTree.entry 41214026 1560875013 71412351120 [(0, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_148 : DagTree :=
  DagTree.entry 41214154 1560875029 71412351264 []

private noncomputable def p4_sub_149 : DagTree := DagTree.split p4_ent_147 71453565146 p4_ent_148

private noncomputable def p4_ent_150 : DagTree :=
  DagTree.entry 51652032 1544032769 71405946882 [(0, .toTable 0), (3, .toMirror 6), (5, .toMirror 6), (6, .toTable 3)]

private noncomputable def p4_ent_151 : DagTree :=
  DagTree.entry 51652036 1544032771 71405946888 []

private noncomputable def p4_sub_152 : DagTree := DagTree.split p4_ent_150 71457598914 p4_ent_151

private noncomputable def p4_sub_153 : DagTree := DagTree.split p4_sub_149 71453565418 p4_sub_152

private noncomputable def p4_ent_154 : DagTree :=
  DagTree.entry 51652052 1544032779 71405946912 []

private noncomputable def p4_ent_155 : DagTree :=
  DagTree.entry 57935296 1544040961 71412238338 [(0, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777412032, opp0 := 3691524609, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68777412032, opp0 := 3691524609, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2205418944, opp0 := 70263517697, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2205418944, opp0 := 70263517697, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_156 : DagTree := DagTree.split p4_ent_154 71457598964 p4_ent_155

private noncomputable def p4_ent_157 : DagTree :=
  DagTree.entry 57951680 1544040963 71412254724 []

private noncomputable def p4_ent_158 : DagTree :=
  DagTree.entry 106205378 1495818241 71412285700 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_sub_159 : DagTree := DagTree.split p4_ent_157 71470206404 p4_ent_158

private noncomputable def p4_sub_160 : DagTree := DagTree.split p4_sub_156 71470173634 p4_sub_159

private noncomputable def p4_sub_161 : DagTree := DagTree.split p4_sub_153 71457598924 p4_sub_160

noncomputable def p4_chunk_162 : DagTree := p4_sub_161

private noncomputable def p4_ent_163 : DagTree :=
  DagTree.entry 106205386 1495818245 71412285712 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_164 : DagTree :=
  DagTree.entry 171188366 1426592065 71408042512 [(0, .toTable 1)]

private noncomputable def p4_sub_165 : DagTree := DagTree.split p4_ent_163 71518491098 p4_ent_164

private noncomputable def p4_ent_166 : DagTree :=
  DagTree.entry 171188610 1426591809 71408042500 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_167 : DagTree :=
  DagTree.entry 171188878 1426592081 71408043040 [(1, .toTable 3), (3, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p4_sub_168 : DagTree := DagTree.split p4_ent_166 71579231110 p4_ent_167

private noncomputable def p4_sub_169 : DagTree := DagTree.split p4_sub_165 71579230878 p4_sub_168

private noncomputable def p4_ent_170 : DagTree :=
  DagTree.entry 171188886 1426592073 71408043040 [(1, .toTable 2), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_171 : DagTree :=
  DagTree.entry 171188890 1426592069 71408043040 [(1, .toTable 3), (3, .toTable 5), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p4_sub_172 : DagTree := DagTree.split p4_ent_170 71579231926 p4_ent_171

private noncomputable def p4_ent_173 : DagTree :=
  DagTree.entry 171189122 1426608193 71408059396 []

private noncomputable def p4_ent_174 : DagTree :=
  DagTree.entry 171204994 1426592321 71408059396 []

private noncomputable def p4_ent_175 : DagTree :=
  DagTree.entry 171205270 1426593097 71408060448 [(2, .toTable 3)]

private noncomputable def p4_sub_176 : DagTree := DagTree.split p4_ent_174 71579264390 p4_ent_175

private noncomputable def p4_sub_177 : DagTree := DagTree.split p4_ent_173 71579248518 p4_sub_176

private noncomputable def p4_sub_178 : DagTree := DagTree.split p4_sub_172 71579231930 p4_sub_177

private noncomputable def p4_sub_179 : DagTree := DagTree.split p4_sub_169 71579231918 p4_sub_178

noncomputable def p4_chunk_180 : DagTree := p4_sub_179

noncomputable def p4_node_181 : DagTree := DagTree.split p4_chunk_162 71518491078 p4_chunk_180

private noncomputable def p4_ent_182 : DagTree :=
  DagTree.entry 171225236 1426604107 71408091424 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_183 : DagTree :=
  DagTree.entry 171233536 1426596032 71408091649 []

private noncomputable def p4_sub_184 : DagTree := DagTree.split p4_ent_182 71579316660 p4_ent_183

private noncomputable def p4_ent_185 : DagTree :=
  DagTree.entry 171237510 1426592577 71408092168 []

private noncomputable def p4_ent_186 : DagTree :=
  DagTree.entry 171237526 1426592585 71408092192 []

private noncomputable def p4_sub_187 : DagTree := DagTree.split p4_ent_185 71579329678 p4_ent_186

private noncomputable def p4_sub_188 : DagTree := DagTree.split p4_sub_184 71579325185 p4_sub_187

private noncomputable def p4_ent_189 : DagTree :=
  DagTree.entry 171237530 1426592581 71408092192 []

private noncomputable def p4_ent_190 : DagTree :=
  DagTree.entry 171255438 1426641233 71408158752 [(3, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p4_sub_191 : DagTree := DagTree.split p4_ent_189 71579329722 p4_ent_190

private noncomputable def p4_ent_192 : DagTree :=
  DagTree.entry 171270158 1426624593 71408156832 [(3, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p4_ent_193 : DagTree :=
  DagTree.entry 171188614 1430786113 71412236808 []

private noncomputable def p4_ent_194 : DagTree :=
  DagTree.entry 171189910 1430786377 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68890666646, opp0 := 3578270025, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68890666646, opp0 := 3578270025, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2318673558, opp0 := 70150263113, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2318673558, opp0 := 70150263113, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_195 : DagTree := DagTree.split p4_ent_193 71583425422 p4_ent_194

private noncomputable def p4_sub_196 : DagTree := DagTree.split p4_ent_192 71579426990 p4_sub_195

private noncomputable def p4_sub_197 : DagTree := DagTree.split p4_sub_191 71579414190 p4_sub_196

private noncomputable def p4_sub_198 : DagTree := DagTree.split p4_sub_188 71579329718 p4_sub_197

noncomputable def p4_chunk_199 : DagTree := p4_sub_198

private noncomputable def p4_ent_200 : DagTree :=
  DagTree.entry 171221021 1430802498 71412285600 [(2, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p4_ent_201 : DagTree :=
  DagTree.entry 171221127 1430802504 71412285712 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_sub_202 : DagTree := DagTree.split p4_ent_200 71583506621 p4_ent_201

private noncomputable def p4_ent_203 : DagTree :=
  DagTree.entry 171221149 1430868034 71412351264 []

private noncomputable def p4_ent_204 : DagTree :=
  DagTree.entry 171254659 1430836288 71412353028 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68890731395, opp0 := 3578319936, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68890731395, opp0 := 3578319936, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2318738307, opp0 := 70150313024, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2318738307, opp0 := 70150313024, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_205 : DagTree := DagTree.split p4_ent_203 71583572413 p4_ent_204

private noncomputable def p4_sub_206 : DagTree := DagTree.split p4_sub_202 71583506839 p4_sub_205

private noncomputable def p4_ent_207 : DagTree :=
  DagTree.entry 175383170 1426592065 71412237316 [(0, .toTable 1), (1, .toTable 2), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p4_ent_208 : DagTree :=
  DagTree.entry 175383182 1426593105 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859918, opp0 := 3574076753, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859918, opp0 := 3574076753, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2322866830, opp0 := 70146069841, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2322866830, opp0 := 70146069841, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_209 : DagTree := DagTree.split p4_ent_207 71587620486 p4_ent_208

private noncomputable def p4_ent_210 : DagTree :=
  DagTree.entry 175383194 1426593093 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859930, opp0 := 3574076741, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859930, opp0 := 3574076741, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2322866842, opp0 := 70146069829, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2322866842, opp0 := 70146069829, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_211 : DagTree :=
  DagTree.entry 175384194 1426592069 71412238344 [(0, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894860930, opp0 := 3574075717, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894860930, opp0 := 3574075717, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2322867842, opp0 := 70146068805, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2322867842, opp0 := 70146068805, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_212 : DagTree :=
  DagTree.entry 175384196 1426592067 71412238344 [(0, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894860932, opp0 := 3574075715, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894860932, opp0 := 3574075715, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2322867844, opp0 := 70146068803, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2322867844, opp0 := 70146068803, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_213 : DagTree := DagTree.split p4_ent_211 71587622538 p4_ent_212

private noncomputable def p4_sub_214 : DagTree := DagTree.split p4_ent_210 71587621562 p4_sub_213

private noncomputable def p4_sub_215 : DagTree := DagTree.split p4_sub_209 71587621550 p4_sub_214

private noncomputable def p4_sub_216 : DagTree := DagTree.split p4_sub_206 71583607687 p4_sub_215

noncomputable def p4_chunk_217 : DagTree := p4_sub_216

noncomputable def p4_node_218 : DagTree := DagTree.split p4_chunk_199 71583428278 p4_chunk_217

noncomputable def p4_node_219 : DagTree := DagTree.split p4_node_181 71579265718 p4_node_218

private noncomputable def p4_ent_220 : DagTree :=
  DagTree.entry 175399554 1426593089 71412254724 [(2, .toTable 2)]

private noncomputable def p4_ent_221 : DagTree :=
  DagTree.entry 175400578 1426592077 71412254736 [(2, .toTable 2)]

private noncomputable def p4_sub_222 : DagTree := DagTree.split p4_ent_220 71587654278 p4_ent_221

private noncomputable def p4_ent_223 : DagTree :=
  DagTree.entry 175400580 1426592075 71412254736 [(2, .toTable 2)]

private noncomputable def p4_ent_224 : DagTree :=
  DagTree.entry 175384218 1426641221 71412287520 [(2, .toTable 5)]

private noncomputable def p4_sub_225 : DagTree := DagTree.split p4_ent_223 71587655316 p4_ent_224

private noncomputable def p4_sub_226 : DagTree := DagTree.split p4_sub_222 71587655314 p4_sub_225

private noncomputable def p4_ent_227 : DagTree :=
  DagTree.entry 175399574 1426625865 71412287520 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146102601, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614353046, opp0 := 70146102601, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_228 : DagTree :=
  DagTree.entry 175448726 1426641225 71412352032 [(1, .toTable 6)]

private noncomputable def p4_sub_229 : DagTree := DagTree.split p4_ent_227 71587687094 p4_ent_228

private noncomputable def p4_ent_230 : DagTree :=
  DagTree.entry 175465090 1426625857 71412353028 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614418562, opp0 := 70146102593, next0 := 277570783236, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 137614418562, opp0 := 70146102593, next0 := 277570783236, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_231 : DagTree :=
  DagTree.entry 175466114 1426624845 71412353040 [(0, .toTable 5)]

private noncomputable def p4_ent_232 : DagTree :=
  DagTree.entry 175466116 1426624843 71412353040 [(0, .toTable 5)]

private noncomputable def p4_sub_233 : DagTree := DagTree.split p4_ent_231 71587819154 p4_ent_232

private noncomputable def p4_sub_234 : DagTree := DagTree.split p4_ent_230 71587818118 p4_sub_233

private noncomputable def p4_sub_235 : DagTree := DagTree.split p4_sub_229 71587800758 p4_sub_234

private noncomputable def p4_sub_236 : DagTree := DagTree.split p4_sub_226 71587671738 p4_sub_235

noncomputable def p4_chunk_237 : DagTree := p4_sub_236

private noncomputable def p4_ent_238 : DagTree :=
  DagTree.entry 185877952 1411920385 71408060418 [(2, .toTable 2)]

private noncomputable def p4_ent_239 : DagTree :=
  DagTree.entry 185943488 1411953153 71408158722 [(3, .toTable 5), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p4_sub_240 : DagTree := DagTree.split p4_ent_238 71593938370 p4_ent_239

private noncomputable def p4_ent_241 : DagTree :=
  DagTree.entry 187974848 1409823489 71408060418 [(2, .toTable 3)]

private noncomputable def p4_ent_242 : DagTree :=
  DagTree.entry 187974868 1409823499 71408060448 [(2, .toTable 3)]

private noncomputable def p4_sub_243 : DagTree := DagTree.split p4_ent_241 71596035266 p4_ent_242

private noncomputable def p4_sub_244 : DagTree := DagTree.split p4_sub_240 71594102210 p4_sub_243

private noncomputable def p4_ent_245 : DagTree :=
  DagTree.entry 188006596 1409823491 71408092168 [(1, .toTable 3)]

private noncomputable def p4_ent_246 : DagTree :=
  DagTree.entry 187957446 1414017281 71412236808 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_247 : DagTree := DagTree.split p4_ent_245 71596098764 p4_ent_246

private noncomputable def p4_ent_248 : DagTree :=
  DagTree.entry 187957462 1414017289 71412236832 [(1, .toTable 1), (2, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_249 : DagTree :=
  DagTree.entry 187957466 1414017285 71412236832 [(1, .toTable 1), (2, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_250 : DagTree :=
  DagTree.entry 187958470 1414017793 71412238344 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907435206, opp0 := 3561501441, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907435206, opp0 := 3561501441, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335442118, opp0 := 70133494529, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335442118, opp0 := 70133494529, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_251 : DagTree := DagTree.split p4_ent_249 71600194298 p4_ent_250

private noncomputable def p4_sub_252 : DagTree := DagTree.split p4_ent_248 71600194294 p4_sub_251

private noncomputable def p4_sub_253 : DagTree := DagTree.split p4_sub_247 71600194254 p4_sub_252

private noncomputable def p4_sub_254 : DagTree := DagTree.split p4_sub_244 71596035316 p4_sub_253

noncomputable def p4_chunk_255 : DagTree := p4_sub_254

noncomputable def p4_node_256 : DagTree := DagTree.split p4_chunk_237 71587819156 p4_chunk_255

private noncomputable def p4_ent_257 : DagTree :=
  DagTree.entry 187958486 1414017801 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907435222, opp0 := 3561501449, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907435222, opp0 := 3561501449, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335442134, opp0 := 70133494537, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335442134, opp0 := 70133494537, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_258 : DagTree :=
  DagTree.entry 187958490 1414017797 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907435226, opp0 := 3561501445, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907435226, opp0 := 3561501445, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335442138, opp0 := 70133494533, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335442138, opp0 := 70133494533, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_259 : DagTree := DagTree.split p4_ent_257 71600196854 p4_ent_258

private noncomputable def p4_ent_260 : DagTree :=
  DagTree.entry 187990214 1414033665 71412285960 []

private noncomputable def p4_ent_261 : DagTree :=
  DagTree.entry 187990230 1414033673 71412285984 []

private noncomputable def p4_sub_262 : DagTree := DagTree.split p4_ent_260 71600276174 p4_ent_261

private noncomputable def p4_sub_263 : DagTree := DagTree.split p4_sub_259 71600196858 p4_sub_262

private noncomputable def p4_ent_264 : DagTree :=
  DagTree.entry 187990234 1414033669 71412285984 []

private noncomputable def p4_ent_265 : DagTree :=
  DagTree.entry 188006602 1414017797 71412286480 [(1, .toTable 2)]

private noncomputable def p4_sub_266 : DagTree := DagTree.split p4_ent_264 71600276218 p4_ent_265

private noncomputable def p4_ent_267 : DagTree :=
  DagTree.entry 188072138 1414018821 71412353040 [(0, .toTable 5), (5, .toTable 0), (6, .toTable 5)]

private noncomputable def p4_ent_268 : DagTree :=
  DagTree.entry 192151744 1409822977 71412236802 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105216, opp0 := 70129299713, next0 := 277570667010, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 137631105216, opp0 := 70129299713, next0 := 277570667010, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_269 : DagTree :=
  DagTree.entry 192151748 1409822979 71412236808 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105220, opp0 := 70129299715, next0 := 277570667016, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 137631105220, opp0 := 70129299715, next0 := 277570667016, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_270 : DagTree := DagTree.split p4_ent_268 71604388546 p4_ent_269

private noncomputable def p4_sub_271 : DagTree := DagTree.split p4_ent_267 71600425178 p4_sub_270

private noncomputable def p4_sub_272 : DagTree := DagTree.split p4_sub_266 71600293082 p4_sub_271

private noncomputable def p4_sub_273 : DagTree := DagTree.split p4_sub_263 71600276214 p4_sub_272

noncomputable def p4_chunk_274 : DagTree := p4_sub_273

private noncomputable def p4_ent_275 : DagTree :=
  DagTree.entry 192151764 1409822987 71412236832 [(1, .toTable 1), (2, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631105236, opp0 := 70129299723, next0 := 277570667040, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 137631105236, opp0 := 70129299723, next0 := 277570667040, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_276 : DagTree :=
  DagTree.entry 192152768 1409823489 71412238338 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629504, opp0 := 3557307137, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629504, opp0 := 3557307137, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339636416, opp0 := 70129300225, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339636416, opp0 := 70129300225, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_277 : DagTree := DagTree.split p4_ent_275 71604388596 p4_ent_276

private noncomputable def p4_ent_278 : DagTree :=
  DagTree.entry 192152772 1409823491 71412238344 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629508, opp0 := 3557307139, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629508, opp0 := 3557307139, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339636420, opp0 := 70129300227, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339636420, opp0 := 70129300227, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_279 : DagTree :=
  DagTree.entry 192152788 1409823499 71412238368 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629524, opp0 := 3557307147, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629524, opp0 := 3557307147, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2339636436, opp0 := 70129300235, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2339636436, opp0 := 70129300235, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_280 : DagTree := DagTree.split p4_ent_278 71604391116 p4_ent_279

private noncomputable def p4_sub_281 : DagTree := DagTree.split p4_sub_277 71604391106 p4_sub_280

private noncomputable def p4_ent_282 : DagTree :=
  DagTree.entry 192169152 1409856257 71412287490 [(0, .toTable 2), (2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631122624, opp0 := 70129332993, next0 := 277570717698, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631122624, opp0 := 70129332993, next0 := 277570717698, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_283 : DagTree :=
  DagTree.entry 192169172 1409856267 71412287520 [(2, .toTable 5)]

private noncomputable def p4_sub_284 : DagTree := DagTree.split p4_ent_282 71604456642 p4_ent_283

private noncomputable def p4_ent_285 : DagTree :=
  DagTree.entry 192184512 1409839361 71412285954 []

private noncomputable def p4_ent_286 : DagTree :=
  DagTree.entry 192184516 1409839363 71412285960 []

private noncomputable def p4_ent_287 : DagTree :=
  DagTree.entry 192184532 1409839371 71412285984 []

private noncomputable def p4_sub_288 : DagTree := DagTree.split p4_ent_286 71604470476 p4_ent_287

private noncomputable def p4_sub_289 : DagTree := DagTree.split p4_ent_285 71604470466 p4_sub_288

private noncomputable def p4_sub_290 : DagTree := DagTree.split p4_sub_284 71604456692 p4_sub_289

private noncomputable def p4_sub_291 : DagTree := DagTree.split p4_sub_281 71604391156 p4_sub_290

noncomputable def p4_chunk_292 : DagTree := p4_sub_291

noncomputable def p4_node_293 : DagTree := DagTree.split p4_chunk_274 71604388556 p4_chunk_292

noncomputable def p4_node_294 : DagTree := DagTree.split p4_node_256 71600196814 p4_node_293

noncomputable def p4_node_295 : DagTree := DagTree.split p4_node_219 71587622540 p4_node_294

noncomputable def p4_node_296 : DagTree := DagTree.split p4_node_146 71453565126 p4_node_295

private noncomputable def p4_ent_297 : DagTree :=
  DagTree.entry 192200900 1409824515 71412287496 [(0, .toTable 2), (2, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631154372, opp0 := 70129301251, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137631154372, opp0 := 70129301251, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_298 : DagTree :=
  DagTree.entry 192234688 1409856259 71412353028 [(0, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631188160, opp0 := 70129332995, next0 := 277570783236, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 137631188160, opp0 := 70129332995, next0 := 277570783236, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_299 : DagTree := DagTree.split p4_ent_297 71604488396 p4_ent_298

private noncomputable def p4_ent_300 : DagTree :=
  DagTree.entry 192234696 1409856263 71412353040 [(0, .toTable 5)]

private noncomputable def p4_ent_301 : DagTree :=
  DagTree.entry 192266436 1409824523 71412353040 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137631219908, opp0 := 70129301259, next0 := 277570783248, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 137631219908, opp0 := 70129301259, next0 := 277570783248, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_302 : DagTree := DagTree.split p4_ent_300 71604587736 p4_ent_301

private noncomputable def p4_sub_303 : DagTree := DagTree.split p4_sub_299 71604587716 p4_sub_302

private noncomputable def p4_ent_304 : DagTree :=
  DagTree.entry 202126556 1399849731 71412238368 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1399866115, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 202159324, opp0 := 1399866115, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68921603292, opp0 := 3547333379, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68921603292, opp0 := 3547333379, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349610204, opp0 := 70119326467, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2349610204, opp0 := 70119326467, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_305 : DagTree :=
  DagTree.entry 236191872 1359478848 71405932801 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192128, opp0 := 1359478849, next0 := 71405933058, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192128, opp0 := 1359478849, next0 := 71405933058, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192128, opp0 := 70078955584, next0 := 140125409793, footprint := 5, threats := ⟨12291, 8, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 236192128, opp0 := 70078955584, next0 := 140125409793, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_306 : DagTree := DagTree.split p4_ent_304 71614364924 p4_ent_305

private noncomputable def p4_ent_307 : DagTree :=
  DagTree.entry 236191936 1359478787 71405932804 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236191940, opp0 := 70078955523, next0 := 140125409544, footprint := 6, threats := ⟨12480, 10, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 236191940, opp0 := 70078955523, next0 := 140125409544, footprint := 121, threats := ⟨209430773763, 8255445, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_308 : DagTree :=
  DagTree.entry 236191944 1359478791 71405932816 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192200, opp0 := 1359478807, next0 := 71405933088, footprint := 68, threats := ⟨206158442496, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192200, opp0 := 1359478807, next0 := 71405933088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236191960, opp0 := 1359479047, next0 := 71405933088, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236191960, opp0 := 1359479047, next0 := 71405933088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236191960, opp0 := 70078955527, next0 := 140125409568, footprint := 6, threats := ⟨12480, 2, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 236191960, opp0 := 70078955527, next0 := 140125409568, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_309 : DagTree := DagTree.split p4_ent_307 71642124740 p4_ent_308

private noncomputable def p4_sub_310 : DagTree := DagTree.split p4_sub_306 71642124673 p4_sub_309

private noncomputable def p4_sub_311 : DagTree := DagTree.split p4_sub_303 71604619476 p4_sub_310

noncomputable def p4_chunk_312 : DagTree := p4_sub_311

private noncomputable def p4_ent_313 : DagTree :=
  DagTree.entry 236208192 1359491072 71405961345 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208194, opp0 := 1359491073, next0 := 71405961348, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 236208194, opp0 := 1359491073, next0 := 71405961348, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (3, .toMirror 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236208320, opp0 := 70078967808, next0 := 140125438209, footprint := 3, threats := ⟨195, 10, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 1) ({ w := 7, h := 5, mine0 := 236208320, opp0 := 70078967808, next0 := 140125438209, footprint := 124, threats := ⟨209430786048, 8255445, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_314 : DagTree :=
  DagTree.entry 235688086 1362108745 71408058912 [(1, .toTable 2)]

private noncomputable def p4_sub_315 : DagTree := DagTree.split p4_ent_313 71642169537 p4_ent_314

private noncomputable def p4_ent_316 : DagTree :=
  DagTree.entry 235687937 1362141184 71408091202 [(1, .toTable 0)]

private noncomputable def p4_ent_317 : DagTree :=
  DagTree.entry 235687939 1362141248 71408091268 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toTable 5), (3, .toTable 5), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_318 : DagTree := DagTree.split p4_ent_316 71643779139 p4_ent_317

private noncomputable def p4_sub_319 : DagTree := DagTree.split p4_sub_315 71643746998 p4_sub_318

private noncomputable def p4_ent_320 : DagTree :=
  DagTree.entry 235687943 1362141376 71408091400 [(0, .toTable 0)]

private noncomputable def p4_ent_321 : DagTree :=
  DagTree.entry 235687959 1362141384 71408091424 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_sub_322 : DagTree := DagTree.split p4_ent_320 71643779343 p4_ent_321

private noncomputable def p4_ent_323 : DagTree :=
  DagTree.entry 235720854 1362109257 71408092192 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235786390, opp0 := 1362110281, next0 := 71408158752, footprint := 72, threats := ⟨206159216640, 262144, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235786390, opp0 := 1362110281, next0 := 71408158752, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235721878, opp0 := 1362174793, next0 := 71408158752, footprint := 72, threats := ⟨206159216640, 262144, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235721878, opp0 := 1362174793, next0 := 71408158752, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235721878, opp0 := 1366303561, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 235721878, opp0 := 1366303561, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235721878, opp0 := 70081585993, next0 := 140127569952, footprint := 12, threats := ⟨798720, 266313, 0, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 235721878, opp0 := 70081585993, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7989142, 798915, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_324 : DagTree :=
  DagTree.entry 236191808 1361575936 71408029825 [(0, .toTable 0), (1, .toTable 2), (3, .toExpr 2 (C4Expr.staticThreat (.steady 38))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 38)))]

private noncomputable def p4_ent_325 : DagTree :=
  DagTree.entry 236191810 1361575937 71408029828 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 1361575941, next0 := 71408033928, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 1361575941, next0 := 71408033928, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 1365770241, next0 := 71412228228, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 1365770241, next0 := 71412228228, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 70081052673, next0 := 140127510660, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 70081052673, next0 := 140127510660, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_326 : DagTree := DagTree.split p4_ent_324 71644221633 p4_ent_325

private noncomputable def p4_sub_327 : DagTree := DagTree.split p4_ent_323 71643813046 p4_sub_326

private noncomputable def p4_sub_328 : DagTree := DagTree.split p4_sub_322 71643779383 p4_sub_327

private noncomputable def p4_sub_329 : DagTree := DagTree.split p4_sub_319 71643779207 p4_sub_328

noncomputable def p4_chunk_330 : DagTree := p4_sub_329

noncomputable def p4_node_331 : DagTree := DagTree.split p4_chunk_312 71642124760 p4_chunk_330

private noncomputable def p4_ent_332 : DagTree :=
  DagTree.entry 236191940 1361575939 71408029960 [(0, .toTable 1), (1, .toTable 3), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192196, opp0 := 1365770243, next0 := 71412224520, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192196, opp0 := 1365770243, next0 := 71412224520, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192196, opp0 := 70081052675, next0 := 140127506952, footprint := 12, threats := ⟨798720, 266248, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236192196, opp0 := 70081052675, next0 := 140127506952, footprint := 115, threats := ⟨209429987523, 7989207, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_333 : DagTree :=
  DagTree.entry 236191960 1361575943 71408029984 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386264, opp0 := 1361576199, next0 := 71412224544, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 240386264, opp0 := 1361576199, next0 := 71412224544, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192216, opp0 := 1365770247, next0 := 71412224544, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192216, opp0 := 1365770247, next0 := 71412224544, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192216, opp0 := 70081052679, next0 := 140127506976, footprint := 12, threats := ⟨798720, 266240, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236192216, opp0 := 70081052679, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7989215, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_334 : DagTree := DagTree.split p4_ent_332 71644221900 p4_ent_333

private noncomputable def p4_ent_335 : DagTree :=
  DagTree.entry 236192128 1361576000 71408030209 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 1361576001, next0 := 71408034306, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 1361576001, next0 := 71408034306, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1361580096, next0 := 71408034306, footprint := 72, threats := ⟨206159216640, 266304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1361580096, next0 := 71408034306, footprint := 55, threats := ⟨3271569603, 7989151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1365770304, next0 := 71412224514, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1365770304, next0 := 71412224514, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 70081052736, next0 := 140127506946, footprint := 12, threats := ⟨798720, 266312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 70081052736, next0 := 140127506946, footprint := 115, threats := ⟨209429987523, 7989143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_336 : DagTree :=
  DagTree.entry 236192196 1361575947 71408030224 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p4_sub_337 : DagTree := DagTree.split p4_ent_335 71644222337 p4_ent_336

private noncomputable def p4_sub_338 : DagTree := DagTree.split p4_sub_334 71644221944 p4_sub_337

private noncomputable def p4_ent_339 : DagTree :=
  DagTree.entry 236195904 1361576064 71408034049 []

private noncomputable def p4_ent_340 : DagTree :=
  DagTree.entry 238288960 1359478913 71408029954 [(0, .toMirror 5), (1, .toMirror 5), (3, .toMirror 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p4_sub_341 : DagTree := DagTree.split p4_ent_339 71644229953 p4_ent_340

private noncomputable def p4_ent_342 : DagTree :=
  DagTree.entry 238289153 1359483072 71408034306 [(0, .toTable 2), (1, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238289155, opp0 := 1363677376, next0 := 71412228612, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 238289155, opp0 := 1363677376, next0 := 71412228612, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238289155, opp0 := 70078959808, next0 := 140127511044, footprint := 9, threats := ⟨786435, 266307, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 238289155, opp0 := 70078959808, next0 := 140127511044, footprint := 118, threats := ⟨209429999808, 7989148, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_343 : DagTree :=
  DagTree.entry 238293504 1359479232 71408034817 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toMirror 6), (2, .toTable 1), (3, .toMirror 6), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_344 : DagTree :=
  DagTree.entry 238294528 1359487424 71408044033 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68957771264, opp0 := 1363681728, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 68957771264, opp0 := 1363681728, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242488832, opp0 := 70078964160, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 242488832, opp0 := 70078964160, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_345 : DagTree := DagTree.split p4_ent_343 71646328321 p4_ent_344

private noncomputable def p4_sub_346 : DagTree := DagTree.split p4_ent_342 71646323459 p4_sub_345

private noncomputable def p4_sub_347 : DagTree := DagTree.split p4_sub_341 71646318914 p4_sub_346

private noncomputable def p4_sub_348 : DagTree := DagTree.split p4_sub_338 71644222420 p4_sub_347

noncomputable def p4_chunk_349 : DagTree := p4_sub_348

private noncomputable def p4_ent_350 : DagTree :=
  DagTree.entry 238297345 1359483074 71408042500 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_351 : DagTree :=
  DagTree.entry 238293644 1363681603 71412237328 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p4_sub_352 : DagTree := DagTree.split p4_ent_350 71646339845 p4_ent_351

private noncomputable def p4_ent_353 : DagTree :=
  DagTree.entry 238293660 1363682627 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_ent_354 : DagTree :=
  DagTree.entry 238294668 1363681619 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_sub_355 : DagTree := DagTree.split p4_ent_353 71650532028 p4_ent_354

private noncomputable def p4_sub_356 : DagTree := DagTree.split p4_sub_352 71650530972 p4_sub_355

private noncomputable def p4_ent_357 : DagTree :=
  DagTree.entry 238294676 1363681611 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_ent_358 : DagTree :=
  DagTree.entry 238294680 1363681607 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 5)]

private noncomputable def p4_sub_359 : DagTree := DagTree.split p4_ent_357 71650533044 p4_ent_358

private noncomputable def p4_ent_360 : DagTree :=
  DagTree.entry 238325900 1363697731 71412285712 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_361 : DagTree :=
  DagTree.entry 239865986 1362108481 71412236548 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865990, opp0 := 70081585217, next0 := 140131713288, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 239865990, opp0 := 70081585217, next0 := 140131713288, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_362 : DagTree :=
  DagTree.entry 239865994 1362108485 71412236560 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362108501, next0 := 71412236832, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362108501, next0 := 71412236832, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239882378, opp0 := 1362108741, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239882378, opp0 := 1362108741, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362124869, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362124869, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866010, opp0 := 70081585221, next0 := 140131713312, footprint := 6, threats := ⟨12480, 4, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 239866010, opp0 := 70081585221, next0 := 140131713312, footprint := 121, threats := ⟨209430773763, 8255451, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_363 : DagTree := DagTree.split p4_ent_361 71652102534 p4_ent_362

private noncomputable def p4_sub_364 : DagTree := DagTree.split p4_ent_360 71650611612 p4_sub_363

private noncomputable def p4_sub_365 : DagTree := DagTree.split p4_sub_359 71650533048 p4_sub_364

private noncomputable def p4_sub_366 : DagTree := DagTree.split p4_sub_356 71650533036 p4_sub_365

noncomputable def p4_chunk_367 : DagTree := p4_sub_366

noncomputable def p4_node_368 : DagTree := DagTree.split p4_chunk_349 71646338561 p4_chunk_367

noncomputable def p4_node_369 : DagTree := DagTree.split p4_node_331 71644221638 p4_node_368

private noncomputable def p4_ent_370 : DagTree :=
  DagTree.entry 239865990 1362108737 71412236808 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 70081585473, next0 := 140131713552, footprint := 5, threats := ⟨12291, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 70081585473, next0 := 140131713552, footprint := 122, threats := ⟨209430773952, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_371 : DagTree :=
  DagTree.entry 239865990 1362124865 71412252936 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 70081601601, next0 := 140131729680, footprint := 3, threats := ⟨195, 12, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 70081601601, next0 := 140131729680, footprint := 124, threats := ⟨209430786048, 8255443, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_372 : DagTree := DagTree.split p4_ent_370 71652102798 p4_ent_371

private noncomputable def p4_ent_373 : DagTree :=
  DagTree.entry 239931526 1362157633 71412351240 [(0, .toTable 5), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931534, opp0 := 1362157889, next0 := 71412351504, footprint := 65, threats := ⟨206158430211, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239931534, opp0 := 1362157889, next0 := 71412351504, footprint := 62, threats := ⟨3272356032, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931534, opp0 := 70081634369, next0 := 140131827984, footprint := 3, threats := ⟨195, 12, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 239931534, opp0 := 70081634369, next0 := 140131827984, footprint := 124, threats := ⟨209430786048, 8255443, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_374 : DagTree :=
  DagTree.entry 240386244 1361576195 71412224520 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386252, opp0 := 70081052931, next0 := 140131701264, footprint := 5, threats := ⟨12291, 8, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 240386252, opp0 := 70081052931, next0 := 140131701264, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_375 : DagTree := DagTree.split p4_ent_373 71652282766 p4_ent_374

private noncomputable def p4_sub_376 : DagTree := DagTree.split p4_sub_372 71652118926 p4_sub_375

private noncomputable def p4_ent_377 : DagTree :=
  DagTree.entry 240386252 1361576707 71412225040 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240387276, opp0 := 1361576723, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 240387276, opp0 := 1361576723, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386268, opp0 := 1361577731, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 240386268, opp0 := 1361577731, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386268, opp0 := 70081053443, next0 := 140131701792, footprint := 6, threats := ⟨12480, 2, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 240386268, opp0 := 70081053443, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_378 : DagTree :=
  DagTree.entry 305422350 1292406801 71408091232 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_sub_379 : DagTree := DagTree.split p4_ent_377 71652611292 p4_ent_378

private noncomputable def p4_ent_380 : DagTree :=
  DagTree.entry 305422362 1292406789 71408091232 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_381 : DagTree :=
  DagTree.entry 305422414 1292472337 71408156832 []

private noncomputable def p4_ent_382 : DagTree :=
  DagTree.entry 305422426 1292472325 71408156832 []

private noncomputable def p4_sub_383 : DagTree := DagTree.split p4_ent_381 71713579246 p4_ent_382

private noncomputable def p4_sub_384 : DagTree := DagTree.split p4_ent_380 71713513594 p4_sub_383

private noncomputable def p4_sub_385 : DagTree := DagTree.split p4_sub_379 71713513582 p4_sub_384

private noncomputable def p4_sub_386 : DagTree := DagTree.split p4_sub_376 71652610764 p4_sub_385

noncomputable def p4_chunk_387 : DagTree := p4_sub_386

private noncomputable def p4_ent_388 : DagTree :=
  DagTree.entry 305455106 1292439553 71408156740 [(0, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_ent_389 : DagTree :=
  DagTree.entry 305455114 1292439557 71408156752 [(0, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_390 : DagTree := DagTree.split p4_ent_388 71713611846 p4_ent_389

private noncomputable def p4_ent_391 : DagTree :=
  DagTree.entry 305455178 1292439573 71408156832 []

private noncomputable def p4_ent_392 : DagTree :=
  DagTree.entry 305422414 1296601105 71412285600 []

private noncomputable def p4_sub_393 : DagTree := DagTree.split p4_ent_391 71713612010 p4_ent_392

private noncomputable def p4_sub_394 : DagTree := DagTree.split p4_sub_390 71713611866 p4_sub_393

private noncomputable def p4_ent_395 : DagTree :=
  DagTree.entry 305422426 1296601093 71412285600 []

private noncomputable def p4_ent_396 : DagTree :=
  DagTree.entry 305455110 1296633857 71412351048 [(0, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_397 : DagTree := DagTree.split p4_ent_395 71717708026 p4_ent_396

private noncomputable def p4_ent_398 : DagTree :=
  DagTree.entry 305455126 1296633865 71412351072 [(5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_399 : DagTree :=
  DagTree.entry 305455130 1296633861 71412351072 [(5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_400 : DagTree :=
  DagTree.entry 309633920 1292457024 71412353025 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69029110656, opp0 := 3439940672, next0 := 142279313409, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 69029110656, opp0 := 3439940672, next0 := 142279313409, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2457117568, opp0 := 70011933760, next0 := 142279313409, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2457117568, opp0 := 70011933760, next0 := 142279313409, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_401 : DagTree := DagTree.split p4_ent_399 71717806202 p4_ent_400

private noncomputable def p4_sub_402 : DagTree := DagTree.split p4_ent_398 71717806198 p4_sub_401

private noncomputable def p4_sub_403 : DagTree := DagTree.split p4_sub_397 71717806158 p4_sub_402

private noncomputable def p4_sub_404 : DagTree := DagTree.split p4_sub_394 71717708014 p4_sub_403

noncomputable def p4_chunk_405 : DagTree := p4_sub_404

noncomputable def p4_node_406 : DagTree := DagTree.split p4_chunk_387 71713579258 p4_chunk_405

private noncomputable def p4_ent_407 : DagTree :=
  DagTree.entry 336376540 1265648899 71412287520 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2483860188, opp0 := 1265714435, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2483860188, opp0 := 1265714435, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 336442076, opp0 := 3413132547, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 336442076, opp0 := 3413132547, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_ent_408 : DagTree :=
  DagTree.entry 336376540 1265713411 71412352032 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2483860188, opp0 := 1265714435, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2483860188, opp0 := 1265714435, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 336377564, opp0 := 3413197059, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 336377564, opp0 := 3413197059, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_sub_409 : DagTree := DagTree.split p4_ent_407 71748664060 p4_ent_408

private noncomputable def p4_ent_410 : DagTree :=
  DagTree.entry 357867585 1244156034 71412285700 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toTable 5), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357867841, opp0 := 1244221570, next0 := 71412351492, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 357867841, opp0 := 1244221570, next0 := 71412351492, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_411 : DagTree :=
  DagTree.entry 372511388 1229464899 71412238368 []

private noncomputable def p4_sub_412 : DagTree := DagTree.split p4_ent_410 71770153285 p4_ent_411

private noncomputable def p4_sub_413 : DagTree := DagTree.split p4_sub_409 71748728572 p4_sub_412

private noncomputable def p4_ent_414 : DagTree :=
  DagTree.entry 372512396 1229463891 71412238368 []

private noncomputable def p4_ent_415 : DagTree :=
  DagTree.entry 372512404 1229463883 71412238368 []

private noncomputable def p4_sub_416 : DagTree := DagTree.split p4_ent_414 71784750764 p4_ent_415

private noncomputable def p4_ent_417 : DagTree :=
  DagTree.entry 372512408 1229463879 71412238368 []

private noncomputable def p4_ent_418 : DagTree :=
  DagTree.entry 387227713 1210601858 71408091652 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (5, .toTable 1), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930078594, next0 := 140127568392, footprint := 12, threats := ⟨798720, 33290, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930078594, next0 := 140127568392, footprint := 115, threats := ⟨209429987523, 8222165, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_419 : DagTree :=
  DagTree.entry 387227713 1210667138 71408156932 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930143874, next0 := 140127633672, footprint := 10, threats := ⟨786624, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69930143874, next0 := 140127633672, footprint := 117, threats := ⟨209429999619, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_420 : DagTree := DagTree.split p4_ent_418 71795319365 p4_ent_419

private noncomputable def p4_sub_421 : DagTree := DagTree.split p4_ent_417 71784750776 p4_sub_420

private noncomputable def p4_sub_422 : DagTree := DagTree.split p4_sub_416 71784750772 p4_sub_421

private noncomputable def p4_sub_423 : DagTree := DagTree.split p4_sub_413 71784749756 p4_sub_422

noncomputable def p4_chunk_424 : DagTree := p4_sub_423

private noncomputable def p4_ent_425 : DagTree :=
  DagTree.entry 387227713 1214795906 71412285700 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69934272642, next0 := 140131762440, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 387227717, opp0 := 69934272642, next0 := 140131762440, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_426 : DagTree :=
  DagTree.entry 439625370 1158271301 71408158752 [(3, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p4_sub_427 : DagTree := DagTree.split p4_ent_425 71799513413 p4_ent_426

private noncomputable def p4_ent_428 : DagTree :=
  DagTree.entry 439689870 1158206801 71408158752 [(3, .toTable 5), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p4_ent_429 : DagTree :=
  DagTree.entry 439625370 1162400069 71412287520 [(2, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_sub_430 : DagTree := DagTree.split p4_ent_428 71847848622 p4_ent_429

private noncomputable def p4_sub_431 : DagTree := DagTree.split p4_sub_427 71847784122 p4_sub_430

private noncomputable def p4_ent_432 : DagTree :=
  DagTree.entry 439624579 1162466368 71412353028 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69159101315, opp0 := 3309950016, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 69159101315, opp0 := 3309950016, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2587108227, opp0 := 69881943104, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2587108227, opp0 := 69881943104, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_433 : DagTree :=
  DagTree.entry 439689870 1162400081 71412352032 [(1, .toTable 5), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p4_sub_434 : DagTree := DagTree.split p4_ent_432 71851977607 p4_ent_433

private noncomputable def p4_ent_435 : DagTree :=
  DagTree.entry 443818646 1158271305 71412352032 [(1, .toTable 6), (5, .toTable 6), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 69877748041, next0 := 277570782240, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 137882772118, opp0 := 69877748041, next0 := 277570782240, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_436 : DagTree :=
  DagTree.entry 454297024 1147679233 71412238338 [(0, .toTable 2), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p4_ent_437 : DagTree :=
  DagTree.entry 454313408 1147679235 71412254724 []

private noncomputable def p4_sub_438 : DagTree := DagTree.split p4_ent_436 71866535362 p4_ent_437

private noncomputable def p4_sub_439 : DagTree := DagTree.split p4_ent_435 71856170678 p4_sub_438

private noncomputable def p4_sub_440 : DagTree := DagTree.split p4_sub_434 71852041902 p4_sub_439

private noncomputable def p4_sub_441 : DagTree := DagTree.split p4_sub_431 71851912890 p4_sub_440

noncomputable def p4_chunk_442 : DagTree := p4_sub_441

noncomputable def p4_node_443 : DagTree := DagTree.split p4_chunk_424 71795384645 p4_chunk_442

noncomputable def p4_node_444 : DagTree := DagTree.split p4_node_406 71721986945 p4_node_443

noncomputable def p4_node_445 : DagTree := DagTree.split p4_node_369 71652102554 p4_node_444

private noncomputable def p4_ent_446 : DagTree :=
  DagTree.entry 456392900 1145581827 71412236808 [(2, .toTable 2)]

private noncomputable def p4_ent_447 : DagTree :=
  DagTree.entry 456392916 1145581835 71412236832 [(2, .toTable 2)]

private noncomputable def p4_sub_448 : DagTree := DagTree.split p4_ent_446 71868629708 p4_ent_447

private noncomputable def p4_ent_449 : DagTree :=
  DagTree.entry 456392898 1145582337 71412237316 [(2, .toTable 2)]

private noncomputable def p4_ent_450 : DagTree :=
  DagTree.entry 456425668 1145598211 71412285960 []

private noncomputable def p4_sub_451 : DagTree := DagTree.split p4_ent_449 71868630214 p4_ent_450

private noncomputable def p4_sub_452 : DagTree := DagTree.split p4_sub_448 71868629748 p4_sub_451

private noncomputable def p4_ent_453 : DagTree :=
  DagTree.entry 456425684 1145598219 71412285984 []

private noncomputable def p4_ent_454 : DagTree :=
  DagTree.entry 456425666 1145598721 71412286468 [(1, .toTable 5)]

private noncomputable def p4_sub_455 : DagTree := DagTree.split p4_ent_453 71868711668 p4_ent_454

private noncomputable def p4_ent_456 : DagTree :=
  DagTree.entry 470560988 1131415299 71412238368 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 470593756, opp0 := 1131431683, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 470593756, opp0 := 1131431683, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69190037724, opp0 := 3278898947, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 69190037724, opp0 := 3278898947, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2618044636, opp0 := 69850892035, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2618044636, opp0 := 69850892035, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_457 : DagTree :=
  DagTree.entry 1075077632 528832 70885868545 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (3, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 24))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (6, .toTable 2)]

private noncomputable def p4_sub_458 : DagTree := DagTree.split p4_ent_456 71882799356 p4_ent_457

private noncomputable def p4_sub_459 : DagTree := DagTree.split p4_sub_455 71868712134 p4_sub_458

private noncomputable def p4_sub_460 : DagTree := DagTree.split p4_sub_452 71868711628 p4_sub_459

noncomputable def p4_chunk_461 : DagTree := p4_sub_460

private noncomputable def p4_ent_462 : DagTree :=
  DagTree.entry 1075077633 2625984 70887965698 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 6), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p4_ent_463 : DagTree :=
  DagTree.entry 1075077637 2625986 70887965704 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_sub_464 : DagTree := DagTree.split p4_ent_462 71963043331 p4_ent_463

private noncomputable def p4_ent_465 : DagTree :=
  DagTree.entry 1075077653 2625994 70887965728 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p4_ent_466 : DagTree :=
  DagTree.entry 1075077635 2627008 70887966724 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (2, .toTable 4), (3, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p4_sub_467 : DagTree := DagTree.split p4_ent_465 71963043381 p4_ent_466

private noncomputable def p4_sub_468 : DagTree := DagTree.split p4_sub_464 71963043341 p4_sub_467

private noncomputable def p4_ent_469 : DagTree :=
  DagTree.entry 1075077645 2627010 70887966736 [(0, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_470 : DagTree :=
  DagTree.entry 1075110413 2627026 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079304717, opp0 := 2692562, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079304717, opp0 := 2692562, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_471 : DagTree := DagTree.split p4_ent_469 71963044381 p4_ent_470

private noncomputable def p4_ent_472 : DagTree :=
  DagTree.entry 1075110421 2627018 70887999520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079304725, opp0 := 2692554, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079304725, opp0 := 2692554, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_473 : DagTree :=
  DagTree.entry 1075077635 6820288 70892160004 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (2, .toTable 4), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p4_ent_474 : DagTree :=
  DagTree.entry 1075110405 6820290 70892192776 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075111429, opp0 := 6885826, next0 := 70892259336, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075111429, opp0 := 6885826, next0 := 70892259336, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_475 : DagTree := DagTree.split p4_ent_473 71967237639 p4_ent_474

private noncomputable def p4_sub_476 : DagTree := DagTree.split p4_ent_472 71963109941 p4_sub_475

private noncomputable def p4_sub_477 : DagTree := DagTree.split p4_sub_471 71963109933 p4_sub_476

private noncomputable def p4_sub_478 : DagTree := DagTree.split p4_sub_468 71963044359 p4_sub_477

noncomputable def p4_chunk_479 : DagTree := p4_sub_478

noncomputable def p4_node_480 : DagTree := DagTree.split p4_chunk_461 71960946177 p4_chunk_479

private noncomputable def p4_ent_481 : DagTree :=
  DagTree.entry 1075110421 6820298 70892192800 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075111445, opp0 := 6885834, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075111445, opp0 := 6885834, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_482 : DagTree :=
  DagTree.entry 1075110413 6821314 70892193808 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075110429, opp0 := 6886850, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2622464, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075110429, opp0 := 6886850, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 5632991, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_483 : DagTree := DagTree.split p4_ent_481 71967303221 p4_ent_482

private noncomputable def p4_ent_484 : DagTree :=
  DagTree.entry 1079271941 2658754 70892192776 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p4_ent_485 : DagTree :=
  DagTree.entry 1079271957 2658762 70892192800 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 2)]

private noncomputable def p4_sub_486 : DagTree := DagTree.split p4_ent_484 71971464717 p4_ent_485

private noncomputable def p4_sub_487 : DagTree := DagTree.split p4_sub_483 71967304221 p4_sub_486

private noncomputable def p4_ent_488 : DagTree :=
  DagTree.entry 1079271949 2659778 70892193808 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p4_ent_489 : DagTree :=
  DagTree.entry 1075052672 17301568 70902616321 [(0, .toMirror 5), (1, .toMirror 5), (2, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (3, .toMirror 5), (4, .toMirror 5), (5, .toTable 4), (6, .toMirror 5)]

private noncomputable def p4_sub_490 : DagTree := DagTree.split p4_ent_488 71971465757 p4_ent_489

private noncomputable def p4_ent_491 : DagTree :=
  DagTree.entry 1075077184 19435520 70904774785 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p4_ent_492 : DagTree :=
  DagTree.entry 1075077440 19435648 70904775169 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p4_ent_493 : DagTree :=
  DagTree.entry 1075077441 19436160 70904775682 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p4_sub_494 : DagTree := DagTree.split p4_ent_492 71979852609 p4_ent_493

private noncomputable def p4_sub_495 : DagTree := DagTree.split p4_ent_491 71979851969 p4_sub_494

private noncomputable def p4_sub_496 : DagTree := DagTree.split p4_sub_490 71977668993 p4_sub_495

private noncomputable def p4_sub_497 : DagTree := DagTree.split p4_sub_487 71971464757 p4_sub_496

noncomputable def p4_chunk_498 : DagTree := p4_sub_497

private noncomputable def p4_ent_499 : DagTree :=
  DagTree.entry 1075110401 19403200 70904775682 []

private noncomputable def p4_ent_500 : DagTree :=
  DagTree.entry 1075110405 19403202 70904775688 []

private noncomputable def p4_sub_501 : DagTree := DagTree.split p4_ent_499 71979886083 p4_ent_500

private noncomputable def p4_ent_502 : DagTree :=
  DagTree.entry 1075110421 19403210 70904775712 []

private noncomputable def p4_ent_503 : DagTree :=
  DagTree.entry 1075110403 19404224 70904776708 []

private noncomputable def p4_sub_504 : DagTree := DagTree.split p4_ent_502 71979886133 p4_ent_503

private noncomputable def p4_sub_505 : DagTree := DagTree.split p4_sub_501 71979886093 p4_sub_504

private noncomputable def p4_ent_506 : DagTree :=
  DagTree.entry 1075110413 19404226 70904776720 []

private noncomputable def p4_ent_507 : DagTree :=
  DagTree.entry 1075110403 23597504 70908969988 []

private noncomputable def p4_sub_508 : DagTree := DagTree.split p4_ent_506 71979887133 p4_ent_507

private noncomputable def p4_ent_509 : DagTree :=
  DagTree.entry 1075598478 23110481 70908971040 [(2, .toTable 5), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370565774, opp0 := 2170594129, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5370565774, opp0 := 2170594129, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_ent_510 : DagTree :=
  DagTree.entry 1075598538 23110421 70908971040 [(2, .toTable 5), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370565834, opp0 := 2170594069, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5370565834, opp0 := 2170594069, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p4_ent_511 : DagTree :=
  DagTree.entry 1079853138 18919565 70909034784 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p4_sub_512 : DagTree := DagTree.split p4_ent_510 71984569578 p4_ent_511

private noncomputable def p4_sub_513 : DagTree := DagTree.split p4_ent_509 71984569518 p4_sub_512

private noncomputable def p4_sub_514 : DagTree := DagTree.split p4_sub_508 71984080391 p4_sub_513

private noncomputable def p4_sub_515 : DagTree := DagTree.split p4_sub_505 71979887111 p4_sub_514

noncomputable def p4_chunk_516 : DagTree := p4_sub_515

noncomputable def p4_node_517 : DagTree := DagTree.split p4_chunk_498 71979853123 p4_chunk_516

noncomputable def p4_node_518 : DagTree := DagTree.split p4_node_480 71967303181 p4_node_517

private noncomputable def p4_ent_519 : DagTree :=
  DagTree.entry 1091854851 2659776 70904776708 [(6, .toTable 0)]

private noncomputable def p4_ent_520 : DagTree :=
  DagTree.entry 1091854851 6853056 70908969988 [(6, .toTable 0)]

private noncomputable def p4_sub_521 : DagTree := DagTree.split p4_ent_519 71996631559 p4_ent_520

private noncomputable def p4_ent_522 : DagTree :=
  DagTree.entry 1092370563 6336588 70908969232 [(6, .toTable 6)]

private noncomputable def p4_ent_523 : DagTree :=
  DagTree.entry 1096564802 2142237 70908969120 [(6, .toTable 4)]

private noncomputable def p4_sub_524 : DagTree := DagTree.split p4_ent_522 72001339795 p4_ent_523

private noncomputable def p4_sub_525 : DagTree := DagTree.split p4_sub_521 72000824839 p4_sub_524

private noncomputable def p4_ent_526 : DagTree :=
  DagTree.entry 1096564802 2207757 70909034640 [(6, .toTable 4)]

private noncomputable def p4_ent_527 : DagTree :=
  DagTree.entry 1075664026 56664901 70942591008 [(4, .toTable 4), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p4_sub_528 : DagTree := DagTree.split p4_ent_526 72005599442 p4_ent_527

private noncomputable def p4_ent_529 : DagTree :=
  DagTree.entry 1079271488 52989952 70942523521 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p4_ent_530 : DagTree :=
  DagTree.entry 1079271616 52989953 70942523650 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_531 : DagTree :=
  DagTree.entry 1079271872 52989955 70942523908 []

private noncomputable def p4_sub_532 : DagTree := DagTree.split p4_ent_530 72021795266 p4_ent_531

private noncomputable def p4_sub_533 : DagTree := DagTree.split p4_ent_529 72021795009 p4_sub_532

private noncomputable def p4_sub_534 : DagTree := DagTree.split p4_sub_528 72018255034 p4_sub_533

private noncomputable def p4_sub_535 : DagTree := DagTree.split p4_sub_525 72005533922 p4_sub_534

noncomputable def p4_chunk_536 : DagTree := p4_sub_535

private noncomputable def p4_ent_537 : DagTree :=
  DagTree.entry 1079271872 53055489 70942589442 []

private noncomputable def p4_ent_538 : DagTree :=
  DagTree.entry 1091313665 34623552 70936199298 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410817, opp0 := 68754100288, next0 := 139657773186, footprint := 24, threats := ⟨51118080, 2654792, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1093410817, opp0 := 68754100288, next0 := 139657773186, footprint := 103, threats := ⟨209379668163, 5600663, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_539 : DagTree := DagTree.split p4_ent_537 72021861314 p4_ent_538

private noncomputable def p4_ent_540 : DagTree :=
  DagTree.entry 1091313669 34623554 70936199304 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410821, opp0 := 68754100290, next0 := 139657773192, footprint := 24, threats := ⟨51118080, 2654792, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1093410821, opp0 := 68754100290, next0 := 139657773192, footprint := 103, threats := ⟨209379668163, 5600663, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_541 : DagTree :=
  DagTree.entry 1091313921 34623680 70936199682 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093411073, opp0 := 68754100416, next0 := 139657773570, footprint := 24, threats := ⟨51118080, 2654792, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1093411073, opp0 := 68754100416, next0 := 139657773570, footprint := 103, threats := ⟨209379668163, 5600663, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_542 : DagTree := DagTree.split p4_ent_540 72027512973 p4_ent_541

private noncomputable def p4_sub_543 : DagTree := DagTree.split p4_sub_539 72027512963 p4_sub_542

private noncomputable def p4_ent_544 : DagTree :=
  DagTree.entry 1091313677 34656322 70936232080 [(6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_545 : DagTree :=
  DagTree.entry 1091870785 36196482 70938329348 [(6, .toTable 5)]

private noncomputable def p4_sub_546 : DagTree := DagTree.split p4_ent_544 72027545757 p4_ent_545

private noncomputable def p4_ent_547 : DagTree :=
  DagTree.entry 1091870785 36196736 70938329602 [(6, .toTable 5)]

private noncomputable def p4_ent_548 : DagTree :=
  DagTree.entry 1091870912 36262144 70938395137 [(6, .toTable 4)]

private noncomputable def p4_ent_549 : DagTree :=
  DagTree.entry 1091854400 40407040 70942523521 [(6, .toTable 4)]

private noncomputable def p4_sub_550 : DagTree := DagTree.split p4_ent_548 72030266049 p4_ent_549

private noncomputable def p4_sub_551 : DagTree := DagTree.split p4_ent_547 72030200387 p4_sub_550

private noncomputable def p4_sub_552 : DagTree := DagTree.split p4_sub_546 72030200133 p4_sub_551

private noncomputable def p4_sub_553 : DagTree := DagTree.split p4_sub_543 72027513603 p4_sub_552

noncomputable def p4_chunk_554 : DagTree := p4_sub_553

noncomputable def p4_node_555 : DagTree := DagTree.split p4_chunk_536 72021795780 p4_chunk_554

private noncomputable def p4_ent_556 : DagTree :=
  DagTree.entry 1091870912 40390657 70942523650 [(6, .toTable 5)]

private noncomputable def p4_ent_557 : DagTree :=
  DagTree.entry 1091870912 40456192 70942589185 [(6, .toTable 5)]

private noncomputable def p4_sub_558 : DagTree := DagTree.split p4_ent_556 72034394562 p4_ent_557

private noncomputable def p4_ent_559 : DagTree :=
  DagTree.entry 1108619776 19399104 70938280961 [(0, .toTable 2), (1, .toTable 3), (3, .toTable 4), (4, .toTable 5), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p4_ent_560 : DagTree :=
  DagTree.entry 1108636160 19399105 70938297346 [(2, .toTable 5)]

private noncomputable def p4_sub_561 : DagTree := DagTree.split p4_ent_559 72046900737 p4_ent_560

private noncomputable def p4_sub_562 : DagTree := DagTree.split p4_sub_558 72034460097 p4_sub_561

private noncomputable def p4_ent_563 : DagTree :=
  DagTree.entry 1108631616 19435521 70938329218 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 19501057, next0 := 71005503618, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 19501057, next0 := 71005503618, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23629825, next0 := 71009632386, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23629825, next0 := 71009632386, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68738912257, next0 := 139724914818, footprint := 12, threats := ⟨798720, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68738912257, next0 := 139724914818, footprint := 115, threats := ⟨209429987523, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_564 : DagTree :=
  DagTree.entry 1108631616 19501056 70938394753 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 19501057, next0 := 71005503618, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 19501057, next0 := 71005503618, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23695360, next0 := 71009697921, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23695360, next0 := 71009697921, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68738977792, next0 := 139724980353, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68738977792, next0 := 139724980353, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_565 : DagTree := DagTree.split p4_ent_563 72046960834 p4_ent_564

private noncomputable def p4_ent_566 : DagTree :=
  DagTree.entry 1108611075 23601216 70942474372 [(0, .toTable 2), (1, .toTable 0), (4, .toTable 0), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_567 : DagTree :=
  DagTree.entry 1108611079 23601344 70942474504 [(0, .toTable 2)]

private noncomputable def p4_ent_568 : DagTree :=
  DagTree.entry 1108627459 23601220 70942490760 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175736323, opp0 := 23633988, next0 := 71009632392, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1175736323, opp0 := 23633988, next0 := 71009632392, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_569 : DagTree := DagTree.split p4_ent_567 72051085583 p4_ent_568

private noncomputable def p4_sub_570 : DagTree := DagTree.split p4_ent_566 72051085447 p4_sub_569

private noncomputable def p4_sub_571 : DagTree := DagTree.split p4_sub_565 72047026369 p4_sub_570

private noncomputable def p4_sub_572 : DagTree := DagTree.split p4_sub_562 72046933506 p4_sub_571

noncomputable def p4_chunk_573 : DagTree := p4_sub_572

private noncomputable def p4_ent_574 : DagTree :=
  DagTree.entry 1108627463 23601352 70942490896 []

private noncomputable def p4_ent_575 : DagTree :=
  DagTree.entry 1108631616 23629824 70942523521 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23629825, next0 := 71009632386, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23629825, next0 := 71009632386, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23695360, next0 := 71009697921, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 23695360, next0 := 71009697921, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68743106560, next0 := 139729109121, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1175740480, opp0 := 68743106560, next0 := 139729109121, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_576 : DagTree := DagTree.split p4_ent_574 72051118359 p4_ent_575

private noncomputable def p4_ent_577 : DagTree :=
  DagTree.entry 1112814080 19400128 70942476289 [(0, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_578 : DagTree :=
  DagTree.entry 1112830464 19400129 70942492674 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 19432897, next0 := 71009634306, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 19432897, next0 := 71009634306, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_579 : DagTree := DagTree.split p4_ent_577 72055290369 p4_ent_578

private noncomputable def p4_sub_580 : DagTree := DagTree.split p4_sub_576 72051155137 p4_sub_579

private noncomputable def p4_ent_581 : DagTree :=
  DagTree.entry 1124868353 1102528 70936232962 []

private noncomputable def p4_ent_582 : DagTree :=
  DagTree.entry 1124868353 1167552 70936297986 []

private noncomputable def p4_sub_583 : DagTree := DagTree.split p4_ent_581 72061101315 p4_ent_582

private noncomputable def p4_ent_584 : DagTree :=
  DagTree.entry 1124868101 3166402 70938296584 []

private noncomputable def p4_ent_585 : DagTree :=
  DagTree.entry 1124868353 3166402 70938296836 []

private noncomputable def p4_ent_586 : DagTree :=
  DagTree.entry 1124868353 3166912 70938297346 []

private noncomputable def p4_sub_587 : DagTree := DagTree.split p4_ent_585 72063165189 p4_ent_586

private noncomputable def p4_sub_588 : DagTree := DagTree.split p4_ent_584 72063164685 p4_sub_587

private noncomputable def p4_sub_589 : DagTree := DagTree.split p4_sub_583 72061166339 p4_sub_588

private noncomputable def p4_sub_590 : DagTree := DagTree.split p4_sub_580 72055323138 p4_sub_589

noncomputable def p4_chunk_591 : DagTree := p4_sub_590

noncomputable def p4_node_592 : DagTree := DagTree.split p4_chunk_573 72051118219 p4_chunk_591

noncomputable def p4_node_593 : DagTree := DagTree.split p4_node_555 72034377921 p4_node_592

noncomputable def p4_node_594 : DagTree := DagTree.split p4_node_518 71988887922 p4_node_593

noncomputable def p4_node_595 : DagTree := DagTree.split p4_node_445 71866568132 p4_node_594

noncomputable def p4_node_596 : DagTree := DagTree.split p4_node_296 71604470516 p4_node_595

private noncomputable def p4_ent_597 : DagTree :=
  DagTree.entry 1124868353 3199168 70938329602 []

private noncomputable def p4_ent_598 : DagTree :=
  DagTree.entry 1124868353 7360704 70942491138 []

private noncomputable def p4_sub_599 : DagTree := DagTree.split p4_ent_597 72063197955 p4_ent_598

private noncomputable def p4_ent_600 : DagTree :=
  DagTree.entry 1108611079 86515784 71005388944 [(0, .toTable 5), (1, .toTable 2), (3, .toTable 4), (4, .toTable 5), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p4_ent_601 : DagTree :=
  DagTree.entry 1108627463 86515912 71005405456 []

private noncomputable def p4_sub_602 : DagTree := DagTree.split p4_ent_600 72114000023 p4_ent_601

private noncomputable def p4_sub_603 : DagTree := DagTree.split p4_sub_599 72067359491 p4_sub_602

private noncomputable def p4_ent_604 : DagTree :=
  DagTree.entry 1108611079 90710080 71009583240 [(0, .toTable 4)]

private noncomputable def p4_ent_605 : DagTree :=
  DagTree.entry 1110708227 88613056 71009583364 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110708231, opp0 := 68808089792, next0 := 139729060104, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1110708231, opp0 := 68808089792, next0 := 139729060104, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_606 : DagTree := DagTree.split p4_ent_604 72118194319 p4_ent_605

private noncomputable def p4_ent_607 : DagTree :=
  DagTree.entry 1110716928 88605120 71009584129 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69830193664, opp0 := 88606144, next0 := 139729061889, footprint := 5, threats := ⟨12291, 18, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 69830193664, opp0 := 88606144, next0 := 139729061889, footprint := 122, threats := ⟨209430773952, 8255437, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110717952, opp0 := 68808081856, next0 := 139729061889, footprint := 5, threats := ⟨12291, 2, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1110717952, opp0 := 68808081856, next0 := 139729061889, footprint := 122, threats := ⟨209430773952, 8255453, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_608 : DagTree :=
  DagTree.entry 1110724610 88645633 71009632324 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724674, opp0 := 88645637, next0 := 71009632392, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1110724674, opp0 := 88645637, next0 := 71009632392, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 88645697, next0 := 71009632392, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 88645697, next0 := 71009632392, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 88711169, next0 := 71009697864, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 88711169, next0 := 71009697864, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 68808122369, next0 := 139729109064, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1110724614, opp0 := 68808122369, next0 := 139729109064, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_609 : DagTree := DagTree.split p4_ent_607 72120301057 p4_ent_608

private noncomputable def p4_sub_610 : DagTree := DagTree.split p4_sub_606 72120291591 p4_sub_609

private noncomputable def p4_sub_611 : DagTree := DagTree.split p4_sub_603 72114032919 p4_sub_610

noncomputable def p4_chunk_612 : DagTree := p4_sub_611

private noncomputable def p4_ent_613 : DagTree :=
  DagTree.entry 1110724736 88645696 71009632513 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110724992, opp0 := 88645697, next0 := 71009632770, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1110724992, opp0 := 88645697, next0 := 71009632770, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_614 : DagTree :=
  DagTree.entry 1124868353 68210880 71003341314 []

private noncomputable def p4_sub_615 : DagTree := DagTree.split p4_ent_613 72120357249 p4_ent_614

private noncomputable def p4_ent_616 : DagTree :=
  DagTree.entry 1124868353 70275264 71005405698 []

private noncomputable def p4_ent_617 : DagTree :=
  DagTree.entry 1125924995 69251164 71005438240 [(6, .toTable 5)]

private noncomputable def p4_sub_618 : DagTree := DagTree.split p4_ent_616 72130274051 p4_ent_617

private noncomputable def p4_sub_619 : DagTree := DagTree.split p4_sub_615 72128209667 p4_sub_618

private noncomputable def p4_ent_620 : DagTree :=
  DagTree.entry 1125909645 73413458 71009585184 [(6, .toTable 5)]

private noncomputable def p4_ent_621 : DagTree :=
  DagTree.entry 1125916947 73406156 71009585184 []

private noncomputable def p4_sub_622 : DagTree := DagTree.split p4_ent_620 72135494829 p4_ent_621

private noncomputable def p4_ent_623 : DagTree :=
  DagTree.entry 1142218880 53022784 71005503745 [(1, .toMirror 5)]

private noncomputable def p4_ent_624 : DagTree :=
  DagTree.entry 1142685846 52429641 71005377568 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toTable 3)]

private noncomputable def p4_ent_625 : DagTree :=
  DagTree.entry 1142686870 56623945 71009572896 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 2204107593, next0 := 77452023840, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 2204107593, next0 := 77452023840, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p4_sub_626 : DagTree := DagTree.split p4_ent_624 72148063414 p4_ent_625

private noncomputable def p4_sub_627 : DagTree := DagTree.split p4_ent_623 72147722625 p4_sub_626

private noncomputable def p4_sub_628 : DagTree := DagTree.split p4_sub_622 72135502131 p4_sub_627

private noncomputable def p4_sub_629 : DagTree := DagTree.split p4_sub_619 72131363235 p4_sub_628

noncomputable def p4_chunk_630 : DagTree := p4_sub_629

noncomputable def p4_node_631 : DagTree := DagTree.split p4_chunk_612 72120356934 p4_chunk_630

private noncomputable def p4_ent_632 : DagTree :=
  DagTree.entry 1146380352 52990080 71009632513 []

private noncomputable def p4_ent_633 : DagTree :=
  DagTree.entry 1146380480 52990209 71009632770 [(4, .toTable 1)]

private noncomputable def p4_sub_634 : DagTree := DagTree.split p4_ent_632 72156012865 p4_ent_633

private noncomputable def p4_ent_635 : DagTree :=
  DagTree.entry 1146380352 53055488 71009697921 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_636 : DagTree :=
  DagTree.entry 1146880150 52430665 71009572896 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5441847446, opp0 := 2199914313, next0 := 77452023840, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5441847446, opp0 := 2199914313, next0 := 77452023840, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_sub_637 : DagTree := DagTree.split p4_ent_635 72156078273 p4_ent_636

private noncomputable def p4_sub_638 : DagTree := DagTree.split p4_sub_634 72156013250 p4_sub_637

private noncomputable def p4_ent_639 : DagTree :=
  DagTree.entry 1146962002 52473997 71009698080 []

private noncomputable def p4_ent_640 : DagTree :=
  DagTree.entry 1175740480 19435649 71005438210 []

private noncomputable def p4_sub_641 : DagTree := DagTree.split p4_ent_639 72156660082 p4_ent_640

private noncomputable def p4_ent_642 : DagTree :=
  DagTree.entry 1175740480 19501184 71005503745 []

private noncomputable def p4_ent_643 : DagTree :=
  DagTree.entry 1175728640 23593408 71009584129 [(0, .toTable 2), (1, .toMirror 6), (4, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p4_ent_644 : DagTree :=
  DagTree.entry 1175745024 23593409 71009600514 [(2, .toTable 0)]

private noncomputable def p4_sub_645 : DagTree := DagTree.split p4_ent_643 72185312769 p4_ent_644

private noncomputable def p4_sub_646 : DagTree := DagTree.split p4_ent_642 72181244225 p4_sub_645

private noncomputable def p4_sub_647 : DagTree := DagTree.split p4_sub_641 72181178690 p4_sub_646

private noncomputable def p4_sub_648 : DagTree := DagTree.split p4_sub_638 72156453046 p4_sub_647

noncomputable def p4_chunk_649 : DagTree := p4_sub_648

private noncomputable def p4_ent_650 : DagTree :=
  DagTree.entry 1175740480 23629952 71009632513 []

private noncomputable def p4_ent_651 : DagTree :=
  DagTree.entry 1175745026 23626177 71009633284 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175746050, opp0 := 23626181, next0 := 71009634312, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1175746050, opp0 := 23626181, next0 := 71009634312, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 23627201, next0 := 71009634312, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 23627201, next0 := 71009634312, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 23691713, next0 := 71009698824, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 23691713, next0 := 71009698824, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 68743102913, next0 := 139729110024, footprint := 6, threats := ⟨12480, 520, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175745030, opp0 := 68743102913, next0 := 139729110024, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_652 : DagTree := DagTree.split p4_ent_650 72185372993 p4_ent_651

private noncomputable def p4_ent_653 : DagTree :=
  DagTree.entry 1110712341 222826506 71143800928 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p4_ent_654 : DagTree :=
  DagTree.entry 1110728725 222826570 71143817376 []

private noncomputable def p4_sub_655 : DagTree := DagTree.split p4_ent_653 72254513269 p4_ent_654

private noncomputable def p4_sub_656 : DagTree := DagTree.split p4_sub_652 72185378310 p4_sub_655

private noncomputable def p4_ent_657 : DagTree :=
  DagTree.entry 1146380992 187207937 71143851010 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_658 : DagTree :=
  DagTree.entry 1146880150 186647369 71143789600 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p4_sub_659 : DagTree := DagTree.split p4_ent_657 72290232002 p4_ent_658

private noncomputable def p4_ent_660 : DagTree :=
  DagTree.entry 1158455429 170938442 71139655952 [(6, .toTable 6)]

private noncomputable def p4_ent_661 : DagTree :=
  DagTree.entry 1158979776 174608640 71143850497 [(6, .toMirror 6)]

private noncomputable def p4_ent_662 : DagTree :=
  DagTree.entry 1175715841 151531520 71137509442 [(0, .toTable 2), (1, .toTable 0), (3, .toTable 2), (4, .toTable 0), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p4_sub_663 : DagTree := DagTree.split p4_ent_661 72302830273 p4_ent_662

private noncomputable def p4_sub_664 : DagTree := DagTree.split p4_ent_660 72298111381 p4_sub_663

private noncomputable def p4_sub_665 : DagTree := DagTree.split p4_sub_659 72290669750 p4_sub_664

private noncomputable def p4_sub_666 : DagTree := DagTree.split p4_sub_656 72254546101 p4_sub_665

noncomputable def p4_chunk_667 : DagTree := p4_sub_666

noncomputable def p4_node_668 : DagTree := DagTree.split p4_chunk_649 72185345538 p4_chunk_667

noncomputable def p4_node_669 : DagTree := DagTree.split p4_node_631 72152259766 p4_node_668

private noncomputable def p4_ent_670 : DagTree :=
  DagTree.entry 1175715843 151531584 71137509508 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 151531588, next0 := 71137525896, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 151531588, next0 := 71137525896, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419967040, next0 := 71405961348, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419967040, next0 := 71405961348, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008320, next0 := 139857002628, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008320, next0 := 139857002628, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_671 : DagTree :=
  DagTree.entry 1175732225 151531522 71137525828 [(2, .toTable 3)]

private noncomputable def p4_sub_672 : DagTree := DagTree.split p4_ent_670 72313225351 p4_ent_671

private noncomputable def p4_ent_673 : DagTree :=
  DagTree.entry 1175724608 153620864 71139607553 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_674 : DagTree :=
  DagTree.entry 1175732225 153628672 71139622978 [(2, .toTable 0)]

private noncomputable def p4_sub_675 : DagTree := DagTree.split p4_ent_673 72315332161 p4_ent_674

private noncomputable def p4_sub_676 : DagTree := DagTree.split p4_sub_672 72313258053 p4_sub_675

private noncomputable def p4_ent_677 : DagTree :=
  DagTree.entry 1175740480 153620609 71139623170 []

private noncomputable def p4_ent_678 : DagTree :=
  DagTree.entry 1175740992 153620865 71139623938 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_sub_679 : DagTree := DagTree.split p4_ent_677 72315363650 p4_ent_678

private noncomputable def p4_ent_680 : DagTree :=
  DagTree.entry 1175740992 153621888 71139624961 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_681 : DagTree :=
  DagTree.entry 1175732227 153661440 71139655748 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_ent_682 : DagTree :=
  DagTree.entry 1175736322 153657345 71139655748 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p4_sub_683 : DagTree := DagTree.split p4_ent_681 72315387975 p4_ent_682

private noncomputable def p4_sub_684 : DagTree := DagTree.split p4_ent_680 72315365953 p4_sub_683

private noncomputable def p4_sub_685 : DagTree := DagTree.split p4_sub_679 72315364930 p4_sub_684

private noncomputable def p4_sub_686 : DagTree := DagTree.split p4_sub_676 72315355203 p4_sub_685

noncomputable def p4_chunk_687 : DagTree := p4_sub_686

private noncomputable def p4_ent_688 : DagTree :=
  DagTree.entry 1177829377 151564290 71139655748 [(0, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_689 : DagTree :=
  DagTree.entry 1175721600 157819200 71143802881 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 4)]

private noncomputable def p4_sub_690 : DagTree := DagTree.split p4_ent_688 72317485125 p4_ent_689

private noncomputable def p4_ent_691 : DagTree :=
  DagTree.entry 1175740480 157814912 71143817473 []

private noncomputable def p4_ent_692 : DagTree :=
  DagTree.entry 1191977472 135287232 71137526785 []

private noncomputable def p4_sub_693 : DagTree := DagTree.split p4_ent_691 72319557953 p4_ent_692

private noncomputable def p4_sub_694 : DagTree := DagTree.split p4_sub_690 72319524481 p4_sub_693

private noncomputable def p4_ent_695 : DagTree :=
  DagTree.entry 1209881754 123773765 71143917600 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 392209221, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 392209221, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69929358490, opp0 := 2271257413, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69929358490, opp0 := 2271257413, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 68843250501, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365402, opp0 := 68843250501, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_696 : DagTree :=
  DagTree.entry 1242828807 90710088 71143800976 [(0, .toTable 2), (1, .toTable 2), (4, .toTable 2), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p4_sub_697 : DagTree := DagTree.split p4_ent_695 72353799354 p4_ent_696

private noncomputable def p4_ent_698 : DagTree :=
  DagTree.entry 1242845191 90710104 71143817376 [(2, .toTable 5)]

private noncomputable def p4_ent_699 : DagTree :=
  DagTree.entry 1242845191 90710216 71143817488 []

private noncomputable def p4_ent_700 : DagTree :=
  DagTree.entry 1244930176 88608833 71143801090 [(0, .toTable 2), (1, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_sub_701 : DagTree := DagTree.split p4_ent_699 72386662679 p4_ent_700

private noncomputable def p4_sub_702 : DagTree := DagTree.split p4_ent_698 72386662567 p4_sub_701

private noncomputable def p4_sub_703 : DagTree := DagTree.split p4_sub_697 72386629783 p4_sub_702

private noncomputable def p4_sub_704 : DagTree := DagTree.split p4_sub_694 72329504257 p4_sub_703

noncomputable def p4_chunk_705 : DagTree := p4_sub_704

noncomputable def p4_node_706 : DagTree := DagTree.split p4_chunk_687 72315392070 p4_chunk_705

private noncomputable def p4_ent_707 : DagTree :=
  DagTree.entry 1244946560 88608835 71143817476 []

private noncomputable def p4_ent_708 : DagTree :=
  DagTree.entry 1244946560 88609089 71143817730 []

private noncomputable def p4_sub_709 : DagTree := DagTree.split p4_ent_707 72388764036 p4_ent_708

private noncomputable def p4_ent_710 : DagTree :=
  DagTree.entry 1110712405 491261962 71412236448 [(1, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_711 : DagTree :=
  DagTree.entry 1110728789 491262090 71412252960 []

private noncomputable def p4_sub_712 : DagTree := DagTree.split p4_ent_710 72522948853 p4_ent_711

private noncomputable def p4_sub_713 : DagTree := DagTree.split p4_sub_709 72388764290 p4_sub_712

private noncomputable def p4_ent_714 : DagTree :=
  DagTree.entry 1146881174 455082825 71412226080 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 2602566473, next0 := 77854677024, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 2602566473, next0 := 77854677024, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_ent_715 : DagTree :=
  DagTree.entry 1175715843 419966976 71405944900 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419966980, next0 := 71405961288, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419966980, next0 := 71405961288, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419967040, next0 := 71405961348, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 419967040, next0 := 71405961348, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 69139443712, next0 := 140125438020, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 69139443712, next0 := 140125438020, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_716 : DagTree := DagTree.split p4_ent_714 72559107254 p4_ent_715

private noncomputable def p4_ent_717 : DagTree :=
  DagTree.entry 1175740480 422056064 71408058625 []

private noncomputable def p4_ent_718 : DagTree :=
  DagTree.entry 1175740992 422056320 71408059393 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_719 : DagTree :=
  DagTree.entry 1175721600 426246464 71412230145 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (2, .toMirror 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470688896, opp0 := 2573730112, next0 := 77854681089, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 5470688896, opp0 := 2573730112, next0 := 77854681089, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p4_sub_720 : DagTree := DagTree.split p4_ent_718 72583800385 p4_ent_719

private noncomputable def p4_sub_721 : DagTree := DagTree.split p4_ent_717 72583799105 p4_sub_720

private noncomputable def p4_sub_722 : DagTree := DagTree.split p4_sub_716 72581660743 p4_sub_721

private noncomputable def p4_sub_723 : DagTree := DagTree.split p4_sub_713 72522981749 p4_sub_722

noncomputable def p4_chunk_724 : DagTree := p4_sub_723

private noncomputable def p4_ent_725 : DagTree :=
  DagTree.entry 1177899012 424189955 71412351048 []

private noncomputable def p4_ent_726 : DagTree :=
  DagTree.entry 1177899028 424189963 71412351072 []

private noncomputable def p4_sub_727 : DagTree := DagTree.split p4_ent_725 72590250060 p4_ent_726

private noncomputable def p4_ent_728 : DagTree :=
  DagTree.entry 1177899032 424189959 71412351072 []

private noncomputable def p4_ent_729 : DagTree :=
  DagTree.entry 1242845191 359145544 71412252816 [(2, .toTable 5)]

private noncomputable def p4_sub_730 : DagTree := DagTree.split p4_ent_728 72590250104 p4_ent_729

private noncomputable def p4_sub_731 : DagTree := DagTree.split p4_sub_727 72590250100 p4_sub_730

private noncomputable def p4_ent_732 : DagTree :=
  DagTree.entry 1244946560 357044289 71412252930 [(2, .toTable 1)]

private noncomputable def p4_ent_733 : DagTree :=
  DagTree.entry 1244946816 357077057 71412285954 [(1, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p4_sub_734 : DagTree := DagTree.split p4_ent_732 72657199490 p4_ent_733

private noncomputable def p4_ent_735 : DagTree :=
  DagTree.entry 1244946818 357077569 71412286468 []

private noncomputable def p4_ent_736 : DagTree :=
  DagTree.entry 1244946818 357142593 71412351492 []

private noncomputable def p4_ent_737 : DagTree :=
  DagTree.entry 1309409408 288358720 71408030209 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603712, opp0 := 69007835456, next0 := 140131701249, footprint := 5, threats := ⟨12291, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1313603712, opp0 := 69007835456, next0 := 140131701249, footprint := 122, threats := ⟨209430773952, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_738 : DagTree := DagTree.split p4_ent_736 72657298310 p4_ent_737

private noncomputable def p4_sub_739 : DagTree := DagTree.split p4_ent_735 72657233286 p4_sub_738

private noncomputable def p4_sub_740 : DagTree := DagTree.split p4_sub_734 72657232770 p4_sub_739

private noncomputable def p4_sub_741 : DagTree := DagTree.split p4_sub_731 72655098007 p4_sub_740

noncomputable def p4_chunk_742 : DagTree := p4_sub_741

noncomputable def p4_node_743 : DagTree := DagTree.split p4_chunk_724 72587951745 p4_chunk_742

noncomputable def p4_node_744 : DagTree := DagTree.split p4_node_706 72388731266 p4_node_743

noncomputable def p4_node_745 : DagTree := DagTree.split p4_node_669 72313225283 p4_node_744

private noncomputable def p4_ent_746 : DagTree :=
  DagTree.entry 1309409537 288359104 71408030722 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (2, .toTable 5), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p4_ent_747 : DagTree :=
  DagTree.entry 1309410560 288359104 71408031745 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (2, .toTable 5), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toTable 2), (6, .toTable 3)]

private noncomputable def p4_sub_748 : DagTree := DagTree.split p4_ent_746 72717440259 p4_ent_747

private noncomputable def p4_ent_749 : DagTree :=
  DagTree.entry 1309933956 287834187 71408030224 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938052, opp0 := 287834203, next0 := 71408034336, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309938052, opp0 := 287834203, next0 := 71408034336, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 287838283, next0 := 71408034336, footprint := 72, threats := ⟨206159216640, 65, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 287838283, next0 := 71408034336, footprint := 55, threats := ⟨3271569603, 8255390, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 292028491, next0 := 71412224544, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 292028491, next0 := 71412224544, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 69007310923, next0 := 140127506976, footprint := 12, threats := ⟨798720, 73, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1309933972, opp0 := 69007310923, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 8255382, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_750 : DagTree :=
  DagTree.entry 1309945864 287834183 71408042128 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 287834199, next0 := 71408058528, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 287834199, next0 := 71408058528, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 292028487, next0 := 71412252816, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 292028487, next0 := 71412252816, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 69007310919, next0 := 140127535248, footprint := 9, threats := ⟨786435, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 1309962248, opp0 := 69007310919, next0 := 140127535248, footprint := 118, threats := ⟨209429999808, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_751 : DagTree := DagTree.split p4_ent_749 72717964180 p4_ent_750

private noncomputable def p4_sub_752 : DagTree := DagTree.split p4_sub_748 72717442305 p4_sub_751

private noncomputable def p4_ent_753 : DagTree :=
  DagTree.entry 1312034824 285745175 71408042080 [(1, .toTable 1), (3, .toTable 2), (5, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316229128, opp0 := 69005221911, next0 := 140131713120, footprint := 6, threats := ⟨12480, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1316229128, opp0 := 69005221911, next0 := 140131713120, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_754 : DagTree :=
  DagTree.entry 1312034952 285745239 71408042272 [(1, .toTable 1), (3, .toTable 2), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1312051336, opp0 := 69005221975, next0 := 140127535392, footprint := 10, threats := ⟨786624, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 1312051336, opp0 := 69005221975, next0 := 140127535392, footprint := 117, threats := ⟨209429999619, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_755 : DagTree := DagTree.split p4_ent_753 72720076904 p4_ent_754

private noncomputable def p4_ent_756 : DagTree :=
  DagTree.entry 1312034944 285745475 71408042500 [(0, .toTable 0), (1, .toTable 2), (3, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_757 : DagTree :=
  DagTree.entry 1312034952 285745479 71408042512 [(0, .toTable 1), (1, .toTable 2), (3, .toTable 1), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p4_sub_758 : DagTree := DagTree.split p4_ent_756 72720077444 p4_ent_757

private noncomputable def p4_sub_759 : DagTree := DagTree.split p4_sub_755 72720077224 p4_sub_758

private noncomputable def p4_sub_760 : DagTree := DagTree.split p4_sub_752 72717987992 p4_sub_759

noncomputable def p4_chunk_761 : DagTree := p4_sub_760

private noncomputable def p4_ent_762 : DagTree :=
  DagTree.entry 1312035464 285745495 71408043040 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316229768, opp0 := 285746519, next0 := 71412238368, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1316229768, opp0 := 285746519, next0 := 71412238368, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316229768, opp0 := 69005222231, next0 := 140131714080, footprint := 6, threats := ⟨12480, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1316229768, opp0 := 69005222231, next0 := 140131714080, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_763 : DagTree :=
  DagTree.entry 1312051328 285745987 71408059396 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_sub_764 : DagTree := DagTree.split p4_ent_762 72720078504 p4_ent_763

private noncomputable def p4_ent_765 : DagTree :=
  DagTree.entry 1312051336 285745991 71408059408 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p4_ent_766 : DagTree :=
  DagTree.entry 1309409408 292552768 71412224257 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309409664, opp0 := 69012029504, next0 := 140131701249, footprint := 5, threats := ⟨12291, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1309409664, opp0 := 69012029504, next0 := 140131701249, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_767 : DagTree := DagTree.split p4_ent_765 72720110744 p4_ent_766

private noncomputable def p4_sub_768 : DagTree := DagTree.split p4_sub_764 72720110724 p4_sub_767

private noncomputable def p4_ent_769 : DagTree :=
  DagTree.entry 1309413506 292560961 71412236548 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413762, opp0 := 69012037697, next0 := 140131713540, footprint := 5, threats := ⟨12291, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1309413762, opp0 := 69012037697, next0 := 140131713540, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_770 : DagTree :=
  DagTree.entry 1309413514 292560965 71412236560 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413770, opp0 := 292560981, next0 := 71412236832, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309413770, opp0 := 292560981, next0 := 71412236832, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309429898, opp0 := 292561221, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309429898, opp0 := 292561221, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413770, opp0 := 292577349, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309413770, opp0 := 292577349, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413530, opp0 := 69012037701, next0 := 140131713312, footprint := 6, threats := ⟨12480, 1028, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1309413530, opp0 := 69012037701, next0 := 140131713312, footprint := 121, threats := ⟨209430773763, 8254427, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_771 : DagTree := DagTree.split p4_ent_769 72721650054 p4_ent_770

private noncomputable def p4_ent_772 : DagTree :=
  DagTree.entry 1309413510 292561217 71412236808 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 292577601, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 12, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 292577601, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255443, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440044865, next0 := 77854687752, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440044865, next0 := 77854687752, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 69012037953, next0 := 140131713552, footprint := 5, threats := ⟨12291, 12, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 69012037953, next0 := 140131713552, footprint := 122, threats := ⟨209430773952, 8255443, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_773 : DagTree :=
  DagTree.entry 1309413526 292561225 71412236832 [(1, .toTable 1), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309414038, opp0 := 292577609, next0 := 71412253728, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1309414038, opp0 := 292577609, next0 := 71412253728, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440044873, next0 := 77854687776, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440044873, next0 := 77854687776, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309414038, opp0 := 69012037961, next0 := 140131714080, footprint := 6, threats := ⟨12480, 1032, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1309414038, opp0 := 69012037961, next0 := 140131714080, footprint := 121, threats := ⟨209430773763, 8254423, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_774 : DagTree :=
  DagTree.entry 1309413518 292561729 71412237328 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309414542, opp0 := 292561745, next0 := 71412238368, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309414542, opp0 := 292561745, next0 := 71412238368, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_775 : DagTree := DagTree.split p4_ent_773 72721650358 p4_ent_774

private noncomputable def p4_sub_776 : DagTree := DagTree.split p4_ent_772 72721650318 p4_sub_775

private noncomputable def p4_sub_777 : DagTree := DagTree.split p4_sub_771 72721650074 p4_sub_776

private noncomputable def p4_sub_778 : DagTree := DagTree.split p4_sub_768 72721633665 p4_sub_777

noncomputable def p4_chunk_779 : DagTree := p4_sub_778

noncomputable def p4_node_780 : DagTree := DagTree.split p4_chunk_761 72720077464 p4_chunk_779

private noncomputable def p4_ent_781 : DagTree :=
  DagTree.entry 1309414550 292561737 71412238368 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309447318, opp0 := 292578121, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309447318, opp0 := 292578121, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604381846, opp0 := 2440045385, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5604381846, opp0 := 2440045385, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456898198, opp0 := 69012038473, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3456898198, opp0 := 69012038473, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_782 : DagTree :=
  DagTree.entry 1309413510 292577345 71412252936 [(0, .toTable 2), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 292577601, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 12, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 292577601, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255443, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440060993, next0 := 77854703880, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440060993, next0 := 77854703880, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 69012054081, next0 := 140131729680, footprint := 3, threats := ⟨195, 12, 131, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1309413518, opp0 := 69012054081, next0 := 140131729680, footprint := 124, threats := ⟨209430786048, 8255443, 798784, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_783 : DagTree := DagTree.split p4_ent_781 72721652918 p4_ent_782

private noncomputable def p4_ent_784 : DagTree :=
  DagTree.entry 1309446278 292577353 71412285712 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446534, opp0 := 292577369, next0 := 71412285984, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309446534, opp0 := 292577369, next0 := 71412285984, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 292577609, next0 := 71412285984, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 292577609, next0 := 71412285984, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 292642889, next0 := 71412351264, footprint := 66, threats := ⟨206158430400, 1024, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 292642889, next0 := 71412351264, footprint := 61, threats := ⟨3272355843, 8254431, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 69012054089, next0 := 140131762464, footprint := 6, threats := ⟨12480, 1032, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1309446294, opp0 := 69012054089, next0 := 140131762464, footprint := 121, threats := ⟨209430773763, 8254423, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_785 : DagTree :=
  DagTree.entry 1309479046 292610113 71412351240 [(0, .toTable 5), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309479054, opp0 := 292610369, next0 := 71412351504, footprint := 65, threats := ⟨206158430211, 12, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309479054, opp0 := 292610369, next0 := 71412351504, footprint := 62, threats := ⟨3272356032, 8255443, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604446342, opp0 := 2440093761, next0 := 77854802184, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5604446342, opp0 := 2440093761, next0 := 77854802184, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309479054, opp0 := 69012086849, next0 := 140131827984, footprint := 3, threats := ⟨195, 12, 131, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1309479054, opp0 := 69012086849, next0 := 140131827984, footprint := 124, threats := ⟨209430786048, 8255443, 798784, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_786 : DagTree := DagTree.split p4_ent_784 72721731990 p4_ent_785

private noncomputable def p4_sub_787 : DagTree := DagTree.split p4_sub_783 72721666446 p4_sub_786

private noncomputable def p4_ent_788 : DagTree :=
  DagTree.entry 1309935232 292032832 71412230145 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309935234, opp0 := 292032833, next0 := 71412230148, footprint := 65, threats := ⟨206158430211, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309935234, opp0 := 292032833, next0 := 71412230148, footprint := 62, threats := ⟨3272356032, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70029411968, opp0 := 292041024, next0 := 140131715073, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 70029411968, opp0 := 292041024, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604902528, opp0 := 2439516480, next0 := 77854681089, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 5604902528, opp0 := 2439516480, next0 := 77854681089, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309943424, opp0 := 69011509568, next0 := 140131715073, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1309943424, opp0 := 69011509568, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_789 : DagTree :=
  DagTree.entry 1312034824 289939463 71412236368 [(0, .toTable 2), (1, .toTable 1), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p4_sub_790 : DagTree := DagTree.split p4_ent_788 72722165377 p4_ent_789

private noncomputable def p4_ent_791 : DagTree :=
  DagTree.entry 1312034944 289939523 71412236548 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p4_ent_792 : DagTree :=
  DagTree.entry 1312034952 289939527 71412236560 [(0, .toTable 2), (1, .toTable 1), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p4_ent_793 : DagTree :=
  DagTree.entry 1312035456 289939779 71412237316 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 1)]

private noncomputable def p4_sub_794 : DagTree := DagTree.split p4_ent_792 72724271512 p4_ent_793

private noncomputable def p4_sub_795 : DagTree := DagTree.split p4_ent_791 72724271492 p4_sub_794

private noncomputable def p4_sub_796 : DagTree := DagTree.split p4_sub_790 72724271192 p4_sub_795

private noncomputable def p4_sub_797 : DagTree := DagTree.split p4_sub_787 72721830286 p4_sub_796

noncomputable def p4_chunk_798 : DagTree := p4_sub_797

private noncomputable def p4_ent_799 : DagTree :=
  DagTree.entry 1312035464 289939783 71412237328 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p4_ent_800 : DagTree :=
  DagTree.entry 1312035460 289940803 71412238344 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_sub_801 : DagTree := DagTree.split p4_ent_799 72724272792 p4_ent_800

private noncomputable def p4_ent_802 : DagTree :=
  DagTree.entry 1312035476 289940811 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_ent_803 : DagTree :=
  DagTree.entry 1312035480 289940807 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_sub_804 : DagTree := DagTree.split p4_ent_802 72724273844 p4_ent_803

private noncomputable def p4_sub_805 : DagTree := DagTree.split p4_sub_801 72724273804 p4_sub_804

private noncomputable def p4_ent_806 : DagTree :=
  DagTree.entry 1312036488 289939799 71412238368 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p4_ent_807 : DagTree :=
  DagTree.entry 1312051208 289939479 71412252768 [(2, .toTable 5)]

private noncomputable def p4_sub_808 : DagTree := DagTree.split p4_ent_806 72724274856 p4_ent_807

private noncomputable def p4_ent_809 : DagTree :=
  DagTree.entry 1312051336 289939543 71412252960 []

private noncomputable def p4_ent_810 : DagTree :=
  DagTree.entry 1313603592 288358407 71412224080 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603656, opp0 := 288358423, next0 := 71412224160, footprint := 68, threats := ⟨206158442496, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1313603656, opp0 := 288358423, next0 := 71412224160, footprint := 59, threats := ⟨3272343747, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 288358471, next0 := 71412224160, footprint := 68, threats := ⟨206158442496, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 288358471, next0 := 71412224160, footprint := 59, threats := ⟨3272343747, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 288362503, next0 := 71412228192, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 288362503, next0 := 71412228192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 69007835143, next0 := 140131700832, footprint := 6, threats := ⟨12480, 4, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1313603608, opp0 := 69007835143, next0 := 140131700832, footprint := 121, threats := ⟨209430773763, 8255451, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_811 : DagTree :=
  DagTree.entry 1313603716 288358475 71412224272 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313603732, opp0 := 69007835211, next0 := 140131701024, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1313603732, opp0 := 69007835211, next0 := 140131701024, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_812 : DagTree := DagTree.split p4_ent_810 72725827672 p4_ent_811

private noncomputable def p4_sub_813 : DagTree := DagTree.split p4_ent_809 72724304296 p4_sub_812

private noncomputable def p4_sub_814 : DagTree := DagTree.split p4_sub_808 72724303976 p4_sub_813

private noncomputable def p4_sub_815 : DagTree := DagTree.split p4_sub_805 72724273848 p4_sub_814

noncomputable def p4_chunk_816 : DagTree := p4_sub_815

noncomputable def p4_node_817 : DagTree := DagTree.split p4_chunk_798 72724272772 p4_chunk_816

noncomputable def p4_node_818 : DagTree := DagTree.split p4_node_780 72721650846 p4_node_817

private noncomputable def p4_ent_819 : DagTree :=
  DagTree.entry 1314131976 287842311 71412236368 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70033608712, opp0 := 287842327, next0 := 140131713120, footprint := 6, threats := ⟨12480, 2, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 70033608712, opp0 := 287842327, next0 := 140131713120, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314131992, opp0 := 69007319047, next0 := 140131713120, footprint := 6, threats := ⟨12480, 2, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1314131992, opp0 := 69007319047, next0 := 140131713120, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_820 : DagTree :=
  DagTree.entry 1314132096 287842371 71412236548 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314132100, opp0 := 69007319107, next0 := 140131713288, footprint := 6, threats := ⟨12480, 10, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1314132100, opp0 := 69007319107, next0 := 140131713288, footprint := 121, threats := ⟨209430773763, 8255445, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_821 : DagTree := DagTree.split p4_ent_819 72726368344 p4_ent_820

private noncomputable def p4_ent_822 : DagTree :=
  DagTree.entry 1314132104 287842375 71412236560 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314148488, opp0 := 287842391, next0 := 71412252960, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1314148488, opp0 := 287842391, next0 := 71412252960, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314132120, opp0 := 69007319111, next0 := 140131713312, footprint := 6, threats := ⟨12480, 2, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1314132120, opp0 := 69007319111, next0 := 140131713312, footprint := 121, threats := ⟨209430773763, 8255453, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_823 : DagTree :=
  DagTree.entry 1379152384 222822848 71412237313 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70098629120, opp0 := 222823872, next0 := 140131715073, footprint := 5, threats := ⟨12291, 18, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 70098629120, opp0 := 222823872, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255437, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1379153408, opp0 := 68942299584, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1379153408, opp0 := 68942299584, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_824 : DagTree := DagTree.split p4_ent_822 72726368664 p4_ent_823

private noncomputable def p4_sub_825 : DagTree := DagTree.split p4_sub_821 72726368644 p4_sub_824

private noncomputable def p4_ent_826 : DagTree :=
  DagTree.entry 1411122326 190841673 71412226080 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5706089622, opp0 := 2338325321, next0 := 77854677024, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5706089622, opp0 := 2338325321, next0 := 77854677024, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p4_ent_827 : DagTree :=
  DagTree.entry 1415315606 186648393 71412226080 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5710282902, opp0 := 2334132041, next0 := 77854677024, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5710282902, opp0 := 2334132041, next0 := 77854677024, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p4_sub_828 : DagTree := DagTree.split p4_ent_826 72823348406 p4_ent_827

private noncomputable def p4_ent_829 : DagTree :=
  DagTree.entry 1444160064 157815168 71412237313 [(0, .toTable 2), (1, .toMirror 6), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p4_ent_830 : DagTree :=
  DagTree.entry 1444164096 157811136 71412237313 [(0, .toTable 2), (1, .toMirror 6), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p4_ent_831 : DagTree :=
  DagTree.entry 1444176448 157815169 71412253698 [(2, .toTable 0)]

private noncomputable def p4_sub_832 : DagTree := DagTree.split p4_ent_830 72856401409 p4_ent_831

private noncomputable def p4_sub_833 : DagTree := DagTree.split p4_ent_829 72856397377 p4_sub_832

private noncomputable def p4_sub_834 : DagTree := DagTree.split p4_sub_828 72827541686 p4_sub_833

private noncomputable def p4_sub_835 : DagTree := DagTree.split p4_sub_825 72791389697 p4_sub_834

noncomputable def p4_chunk_836 : DagTree := p4_sub_835

private noncomputable def p4_ent_837 : DagTree :=
  DagTree.entry 1444180480 157811137 71412253698 [(2, .toTable 0)]

private noncomputable def p4_ent_838 : DagTree :=
  DagTree.entry 1444176450 157847937 71412286468 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444177474, opp0 := 157847941, next0 := 71412287496, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1444177474, opp0 := 157847941, next0 := 71412287496, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 157848961, next0 := 71412287496, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 157848961, next0 := 71412287496, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 157913473, next0 := 71412352008, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 157913473, next0 := 71412352008, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 68877324673, next0 := 140131763208, footprint := 6, threats := ⟨12480, 520, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1444176454, opp0 := 68877324673, next0 := 140131763208, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_839 : DagTree := DagTree.split p4_ent_837 72856434178 p4_ent_838

private noncomputable def p4_ent_840 : DagTree :=
  DagTree.entry 1444180482 157843905 71412286468 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444181506, opp0 := 157843909, next0 := 71412287496, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1444181506, opp0 := 157843909, next0 := 71412287496, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 157844929, next0 := 71412287496, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 157844929, next0 := 71412287496, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 157909441, next0 := 71412352008, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 157909441, next0 := 71412352008, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 68877320641, next0 := 140131763208, footprint := 6, threats := ⟨12480, 520, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1444180486, opp0 := 68877320641, next0 := 140131763208, footprint := 121, threats := ⟨209430773763, 8254935, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_841 : DagTree :=
  DagTree.entry 790592 3222274048 73033326721 []

private noncomputable def p4_sub_842 : DagTree := DagTree.split p4_ent_840 72856466950 p4_ent_841

private noncomputable def p4_sub_843 : DagTree := DagTree.split p4_sub_839 72856462918 p4_sub_842

private noncomputable def p4_ent_844 : DagTree :=
  DagTree.entry 798722 3222274049 73033334852 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_845 : DagTree :=
  DagTree.entry 798732 3222274051 73033334864 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_846 : DagTree := DagTree.split p4_ent_844 73034133574 p4_ent_845

private noncomputable def p4_ent_847 : DagTree :=
  DagTree.entry 798748 3222274115 73033334944 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_848 : DagTree :=
  DagTree.entry 798786 3222274053 73033334920 []

private noncomputable def p4_ent_849 : DagTree :=
  DagTree.entry 798796 3222274067 73033334944 [(4, .toTable 1)]

private noncomputable def p4_sub_850 : DagTree := DagTree.split p4_ent_848 73034133706 p4_ent_849

private noncomputable def p4_sub_851 : DagTree := DagTree.split p4_ent_847 73034133692 p4_sub_850

private noncomputable def p4_sub_852 : DagTree := DagTree.split p4_sub_846 73034133596 p4_sub_851

private noncomputable def p4_sub_853 : DagTree := DagTree.split p4_sub_843 73034117313 p4_sub_852

noncomputable def p4_chunk_854 : DagTree := p4_sub_853

noncomputable def p4_node_855 : DagTree := DagTree.split p4_chunk_836 72856430146 p4_chunk_854

private noncomputable def p4_ent_856 : DagTree :=
  DagTree.entry 798786 3222290433 73033351300 []

private noncomputable def p4_ent_857 : DagTree :=
  DagTree.entry 798796 3222290435 73033351312 [(4, .toTable 1)]

private noncomputable def p4_sub_858 : DagTree := DagTree.split p4_ent_856 73034150086 p4_ent_857

private noncomputable def p4_ent_859 : DagTree :=
  DagTree.entry 798876 3222290499 73033351456 [(1, .toTable 2)]

private noncomputable def p4_ent_860 : DagTree :=
  DagTree.entry 815124 3222274059 73033351264 [(2, .toTable 1)]

private noncomputable def p4_sub_861 : DagTree := DagTree.split p4_ent_859 73034150332 p4_ent_860

private noncomputable def p4_sub_862 : DagTree := DagTree.split p4_sub_858 73034150108 p4_sub_861

private noncomputable def p4_ent_863 : DagTree :=
  DagTree.entry 815188 3222306827 73033384096 [(4, .toTable 4)]

private noncomputable def p4_ent_864 : DagTree :=
  DagTree.entry 815244 3222306883 73033384208 [(1, .toTable 1)]

private noncomputable def p4_sub_865 : DagTree := DagTree.split p4_ent_863 73034199284 p4_ent_864

private noncomputable def p4_ent_866 : DagTree :=
  DagTree.entry 815756 3222307139 73033384976 []

private noncomputable def p4_ent_867 : DagTree :=
  DagTree.entry 831644 3222290755 73033384480 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 17608860, opp0 := 3222356291, next0 := 73050227232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 17608860, opp0 := 3222356291, next0 := 73050227232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 897180, opp0 := 71941767491, next0 := 141752926752, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 897180, opp0 := 71941767491, next0 := 141752926752, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_868 : DagTree :=
  DagTree.entry 843776 3222278144 73033384001 [(2, .toMirror 5)]

private noncomputable def p4_sub_869 : DagTree := DagTree.split p4_ent_867 73034216124 p4_ent_868

private noncomputable def p4_sub_870 : DagTree := DagTree.split p4_ent_866 73034200732 p4_sub_869

private noncomputable def p4_sub_871 : DagTree := DagTree.split p4_sub_865 73034199452 p4_sub_870

private noncomputable def p4_sub_872 : DagTree := DagTree.split p4_sub_862 73034166388 p4_sub_871

noncomputable def p4_chunk_873 : DagTree := p4_sub_872

private noncomputable def p4_ent_874 : DagTree :=
  DagTree.entry 1314880 3221749760 73033326721 []

private noncomputable def p4_ent_875 : DagTree :=
  DagTree.entry 798786 3224371201 73035432068 []

private noncomputable def p4_sub_876 : DagTree := DagTree.split p4_ent_874 73034641601 p4_ent_875

private noncomputable def p4_ent_877 : DagTree :=
  DagTree.entry 798796 3224371203 73035432080 [(4, .toTable 1)]

private noncomputable def p4_ent_878 : DagTree :=
  DagTree.entry 798876 3224371267 73035432224 [(1, .toTable 2)]

private noncomputable def p4_sub_879 : DagTree := DagTree.split p4_ent_877 73036230876 p4_ent_878

private noncomputable def p4_sub_880 : DagTree := DagTree.split p4_sub_876 73036230854 p4_sub_879

private noncomputable def p4_ent_881 : DagTree :=
  DagTree.entry 811086 3224375425 73035448592 []

private noncomputable def p4_ent_882 : DagTree :=
  DagTree.entry 811350 3224375433 73035448864 [(1, .toTable 2)]

private noncomputable def p4_sub_883 : DagTree := DagTree.split p4_ent_881 73036259678 p4_ent_882

private noncomputable def p4_ent_884 : DagTree :=
  DagTree.entry 815260 3224371523 73035448864 []

private noncomputable def p4_ent_885 : DagTree :=
  DagTree.entry 844098 3224375425 73035481604 []

private noncomputable def p4_ent_886 : DagTree :=
  DagTree.entry 844118 3224375945 73035482144 []

private noncomputable def p4_sub_887 : DagTree := DagTree.split p4_ent_885 73036325702 p4_ent_886

private noncomputable def p4_sub_888 : DagTree := DagTree.split p4_ent_884 73036264124 p4_sub_887

private noncomputable def p4_sub_889 : DagTree := DagTree.split p4_sub_883 73036260214 p4_sub_888

private noncomputable def p4_sub_890 : DagTree := DagTree.split p4_sub_880 73036231100 p4_sub_889

noncomputable def p4_chunk_891 : DagTree := p4_sub_890

noncomputable def p4_node_892 : DagTree := DagTree.split p4_chunk_873 73034227777 p4_chunk_891

noncomputable def p4_node_893 : DagTree := DagTree.split p4_node_855 73034133740 p4_node_892

noncomputable def p4_node_894 : DagTree := DagTree.split p4_node_818 72725827988 p4_node_893

noncomputable def p4_node_895 : DagTree := DagTree.split p4_node_745 72717439617 p4_node_894

private noncomputable def p4_ent_896 : DagTree :=
  DagTree.entry 897180 3224387907 73035547168 [(1, .toTable 3), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295864476, opp0 := 3228582211, next0 := 77334708768, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295864476, opp0 := 3228582211, next0 := 77334708768, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091484, opp0 := 71943864643, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 5091484, opp0 := 71943864643, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_897 : DagTree :=
  DagTree.entry 1835011 3223322688 73035419780 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_898 : DagTree := DagTree.split p4_ent_896 73036444348 p4_ent_897

private noncomputable def p4_ent_899 : DagTree :=
  DagTree.entry 1835019 3223322692 73035419792 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 0), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_900 : DagTree :=
  DagTree.entry 1835022 3223322689 73035419792 [(0, .toTable 5)]

private noncomputable def p4_sub_901 : DagTree := DagTree.split p4_ent_899 73037254811 p4_ent_900

private noncomputable def p4_sub_902 : DagTree := DagTree.split p4_sub_898 73037254791 p4_sub_901

private noncomputable def p4_ent_903 : DagTree :=
  DagTree.entry 1835015 3223322816 73035419912 [(0, .toTable 5)]

private noncomputable def p4_ent_904 : DagTree :=
  DagTree.entry 1835158 3223322697 73035419936 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_905 : DagTree := DagTree.split p4_ent_903 73037254927 p4_ent_904

private noncomputable def p4_ent_906 : DagTree :=
  DagTree.entry 1835162 3223322693 73035419936 [(1, .toTable 2), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_907 : DagTree :=
  DagTree.entry 1835267 3223322816 73035420164 [(0, .toTable 5), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_908 : DagTree := DagTree.split p4_ent_906 73037255098 p4_ent_907

private noncomputable def p4_sub_909 : DagTree := DagTree.split p4_sub_905 73037255094 p4_sub_908

private noncomputable def p4_sub_910 : DagTree := DagTree.split p4_sub_902 73037254814 p4_sub_909

noncomputable def p4_chunk_911 : DagTree := p4_sub_910

private noncomputable def p4_ent_912 : DagTree :=
  DagTree.entry 1835271 3223323328 73035420680 [(0, .toTable 5)]

private noncomputable def p4_ent_913 : DagTree :=
  DagTree.entry 1835527 3223323072 73035420680 [(0, .toTable 5)]

private noncomputable def p4_sub_914 : DagTree := DagTree.split p4_ent_912 73037255951 p4_ent_913

private noncomputable def p4_ent_915 : DagTree :=
  DagTree.entry 1835782 3223322817 73035420680 [(0, .toTable 5), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_ent_916 : DagTree :=
  DagTree.entry 1835795 3223322828 73035420704 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_sub_917 : DagTree := DagTree.split p4_ent_915 73037256462 p4_ent_916

private noncomputable def p4_sub_918 : DagTree := DagTree.split p4_sub_914 73037256207 p4_sub_917

private noncomputable def p4_ent_919 : DagTree :=
  DagTree.entry 1835798 3223322825 73035420704 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_920 : DagTree :=
  DagTree.entry 1835802 3223322821 73035420704 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_921 : DagTree := DagTree.split p4_ent_919 73037256502 p4_ent_920

private noncomputable def p4_ent_922 : DagTree :=
  DagTree.entry 1835914 3223322709 73035420704 [(1, .toTable 2)]

private noncomputable def p4_ent_923 : DagTree :=
  DagTree.entry 1835790 3223323841 73035421712 [(0, .toTable 2)]

private noncomputable def p4_ent_924 : DagTree :=
  DagTree.entry 1835015 3223326784 73035423880 [(0, .toTable 0)]

private noncomputable def p4_sub_925 : DagTree := DagTree.split p4_ent_923 73037257502 p4_ent_924

private noncomputable def p4_sub_926 : DagTree := DagTree.split p4_ent_922 73037256618 p4_sub_925

private noncomputable def p4_sub_927 : DagTree := DagTree.split p4_sub_921 73037256506 p4_sub_926

private noncomputable def p4_sub_928 : DagTree := DagTree.split p4_sub_918 73037256499 p4_sub_927

noncomputable def p4_chunk_929 : DagTree := p4_sub_928

noncomputable def p4_node_930 : DagTree := DagTree.split p4_chunk_911 73037255431 p4_chunk_929

private noncomputable def p4_ent_931 : DagTree :=
  DagTree.entry 1835031 3223326792 73035423904 [(1, .toTable 5), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_932 : DagTree :=
  DagTree.entry 1835035 3223326788 73035423904 [(1, .toTable 2), (2, .toTable 5), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_933 : DagTree := DagTree.split p4_ent_931 73037258935 p4_ent_932

private noncomputable def p4_ent_934 : DagTree :=
  DagTree.entry 1835271 3223326912 73035424264 [(0, .toTable 5)]

private noncomputable def p4_ent_935 : DagTree :=
  DagTree.entry 1835293 3223326914 73035424288 []

private noncomputable def p4_sub_936 : DagTree := DagTree.split p4_ent_934 73037259535 p4_ent_935

private noncomputable def p4_sub_937 : DagTree := DagTree.split p4_sub_933 73037258939 p4_sub_936

private noncomputable def p4_ent_938 : DagTree :=
  DagTree.entry 1835790 3223326913 73035424784 []

private noncomputable def p4_ent_939 : DagTree :=
  DagTree.entry 1836573 3223327170 73035425824 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803869, opp0 := 3227521474, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296803869, opp0 := 3227521474, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030877, opp0 := 3240104386, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030877, opp0 := 3240104386, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_sub_940 : DagTree := DagTree.split p4_ent_938 73037260574 p4_ent_939

private noncomputable def p4_ent_941 : DagTree :=
  DagTree.entry 1839254 3223322953 73035424288 [(2, .toTable 1)]

private noncomputable def p4_ent_942 : DagTree :=
  DagTree.entry 1839258 3223322949 73035424288 [(2, .toTable 2)]

private noncomputable def p4_ent_943 : DagTree :=
  DagTree.entry 1839389 3223324354 73035425824 []

private noncomputable def p4_sub_944 : DagTree := DagTree.split p4_ent_942 73037263546 p4_ent_943

private noncomputable def p4_sub_945 : DagTree := DagTree.split p4_ent_941 73037263542 p4_sub_944

private noncomputable def p4_sub_946 : DagTree := DagTree.split p4_sub_940 73037262397 p4_sub_945

private noncomputable def p4_sub_947 : DagTree := DagTree.split p4_sub_937 73037259581 p4_sub_946

noncomputable def p4_chunk_948 : DagTree := p4_sub_947

private noncomputable def p4_ent_949 : DagTree :=
  DagTree.entry 1839886 3223323857 73035425824 []

private noncomputable def p4_ent_950 : DagTree :=
  DagTree.entry 1839898 3223323845 73035425824 []

private noncomputable def p4_sub_951 : DagTree := DagTree.split p4_ent_949 73037265710 p4_ent_950

private noncomputable def p4_ent_952 : DagTree :=
  DagTree.entry 1840010 3223323733 73035425824 [(2, .toTable 2)]

private noncomputable def p4_ent_953 : DagTree :=
  DagTree.entry 1840398 3223323345 73035425824 []

private noncomputable def p4_sub_954 : DagTree := DagTree.split p4_ent_952 73037265834 p4_ent_953

private noncomputable def p4_sub_955 : DagTree := DagTree.split p4_sub_951 73037265722 p4_sub_954

private noncomputable def p4_ent_956 : DagTree :=
  DagTree.entry 1840406 3223323337 73035425824 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807702, opp0 := 3227517641, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807702, opp0 := 3227517641, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034710, opp0 := 3240100553, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034710, opp0 := 3240100553, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_957 : DagTree :=
  DagTree.entry 1840522 3223323221 73035425824 [(2, .toTable 3)]

private noncomputable def p4_sub_958 : DagTree := DagTree.split p4_ent_956 73037266230 p4_ent_957

private noncomputable def p4_ent_959 : DagTree :=
  DagTree.entry 1840666 3223323077 73035425824 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807962, opp0 := 3227517381, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807962, opp0 := 3227517381, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034970, opp0 := 3240100293, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034970, opp0 := 3240100293, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_960 : DagTree :=
  DagTree.entry 1840906 3223322837 73035425824 [(2, .toTable 2)]

private noncomputable def p4_ent_961 : DagTree :=
  DagTree.entry 1839766 3223331145 73035432992 [(2, .toTable 2)]

private noncomputable def p4_sub_962 : DagTree := DagTree.split p4_ent_960 73037266730 p4_ent_961

private noncomputable def p4_sub_963 : DagTree := DagTree.split p4_ent_959 73037266490 p4_sub_962

private noncomputable def p4_sub_964 : DagTree := DagTree.split p4_sub_958 73037266346 p4_sub_963

private noncomputable def p4_sub_965 : DagTree := DagTree.split p4_sub_955 73037266222 p4_sub_964

noncomputable def p4_chunk_966 : DagTree := p4_sub_965

noncomputable def p4_node_967 : DagTree := DagTree.split p4_chunk_948 73037265213 p4_chunk_966

noncomputable def p4_node_968 : DagTree := DagTree.split p4_node_930 73037258895 p4_node_967

private noncomputable def p4_ent_969 : DagTree :=
  DagTree.entry 1843227 3223326916 73035432224 [(1, .toTable 1)]

private noncomputable def p4_ent_970 : DagTree :=
  DagTree.entry 1843739 3223327172 73035432992 [(2, .toTable 5)]

private noncomputable def p4_sub_971 : DagTree := DagTree.split p4_ent_969 73037275451 p4_ent_970

private noncomputable def p4_ent_972 : DagTree :=
  DagTree.entry 1851415 3223334984 73035448480 [(2, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3227529288, next0 := 77334610080, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3227529288, next0 := 77334610080, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 71942811720, next0 := 146049892512, footprint := 24, threats := ⟨51118080, 2928832, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 71942811720, next0 := 146049892512, footprint := 103, threats := ⟨209379668163, 5326623, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_973 : DagTree :=
  DagTree.entry 1851419 3223334980 73035448480 [(1, .toTable 1), (2, .toTable 5), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 3227529284, next0 := 77334610080, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 3227529284, next0 := 77334610080, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 71942811716, next0 := 146049892512, footprint := 24, threats := ⟨51118080, 2929344, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 71942811716, next0 := 146049892512, footprint := 103, threats := ⟨209379668163, 5326111, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_974 : DagTree := DagTree.split p4_ent_972 73037299895 p4_ent_973

private noncomputable def p4_sub_975 : DagTree := DagTree.split p4_sub_971 73037276731 p4_sub_974

private noncomputable def p4_ent_976 : DagTree :=
  DagTree.entry 1851675 3223335108 73035448864 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_ent_977 : DagTree :=
  DagTree.entry 1855642 3223331141 73035448864 [(1, .toTable 5)]

private noncomputable def p4_sub_978 : DagTree := DagTree.split p4_ent_976 73037300539 p4_ent_977

private noncomputable def p4_ent_979 : DagTree :=
  DagTree.entry 1856394 3223331925 73035450400 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6050698, opp0 := 3240109141, next0 := 73056421920, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6050698, opp0 := 3240109141, next0 := 73056421920, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_980 : DagTree :=
  DagTree.entry 1857290 3223331029 73035450400 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_ent_981 : DagTree :=
  DagTree.entry 1851399 3223367680 73035481160 [(0, .toTable 5)]

private noncomputable def p4_sub_982 : DagTree := DagTree.split p4_ent_980 73037307690 p4_ent_981

private noncomputable def p4_sub_983 : DagTree := DagTree.split p4_ent_979 73037306794 p4_sub_982

private noncomputable def p4_sub_984 : DagTree := DagTree.split p4_sub_978 73037304506 p4_sub_983

private noncomputable def p4_sub_985 : DagTree := DagTree.split p4_sub_975 73037299899 p4_sub_984

noncomputable def p4_chunk_986 : DagTree := p4_sub_985

private noncomputable def p4_ent_987 : DagTree :=
  DagTree.entry 1851419 3223367684 73035481184 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_988 : DagTree :=
  DagTree.entry 1851421 3223367682 73035481184 [(1, .toTable 1), (2, .toTable 5), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_989 : DagTree := DagTree.split p4_ent_987 73037332603 p4_ent_988

private noncomputable def p4_ent_990 : DagTree :=
  DagTree.entry 1851543 3223367752 73035481376 []

private noncomputable def p4_ent_991 : DagTree :=
  DagTree.entry 1851549 3223367746 73035481376 []

private noncomputable def p4_sub_992 : DagTree := DagTree.split p4_ent_990 73037332919 p4_ent_991

private noncomputable def p4_sub_993 : DagTree := DagTree.split p4_sub_989 73037332605 p4_sub_992

private noncomputable def p4_ent_994 : DagTree :=
  DagTree.entry 1851595 3223367700 73035481376 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_995 : DagTree :=
  DagTree.entry 1851605 3223367690 73035481376 []

private noncomputable def p4_sub_996 : DagTree := DagTree.split p4_ent_994 73037332971 p4_ent_995

private noncomputable def p4_ent_997 : DagTree :=
  DagTree.entry 1868573 3223351490 73035482144 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_998 : DagTree :=
  DagTree.entry 1868685 3223351378 73035482144 [(1, .toTable 5)]

private noncomputable def p4_ent_999 : DagTree :=
  DagTree.entry 1868693 3223351370 73035482144 [(1, .toTable 5)]

private noncomputable def p4_sub_1000 : DagTree := DagTree.split p4_ent_998 73037350829 p4_ent_999

private noncomputable def p4_sub_1001 : DagTree := DagTree.split p4_ent_997 73037350717 p4_sub_1000

private noncomputable def p4_sub_1002 : DagTree := DagTree.split p4_sub_996 73037332981 p4_sub_1001

private noncomputable def p4_sub_1003 : DagTree := DagTree.split p4_sub_993 73037332925 p4_sub_1002

noncomputable def p4_chunk_1004 : DagTree := p4_sub_1003

noncomputable def p4_node_1005 : DagTree := DagTree.split p4_chunk_986 73037332559 p4_chunk_1004

private noncomputable def p4_ent_1006 : DagTree :=
  DagTree.entry 1872534 3223347529 73035482144 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_1007 : DagTree :=
  DagTree.entry 1884307 3223334988 73035481376 [(2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_1008 : DagTree := DagTree.split p4_ent_1006 73037354678 p4_ent_1007

private noncomputable def p4_ent_1009 : DagTree :=
  DagTree.entry 1851851 3223433236 73035547168 [(1, .toTable 5)]

private noncomputable def p4_ent_1010 : DagTree :=
  DagTree.entry 1884563 3223400524 73035547168 []

private noncomputable def p4_sub_1011 : DagTree := DagTree.split p4_ent_1009 73037399019 p4_ent_1010

private noncomputable def p4_sub_1012 : DagTree := DagTree.split p4_sub_1008 73037365683 p4_sub_1011

private noncomputable def p4_ent_1013 : DagTree :=
  DagTree.entry 1917005 3223367698 73035546784 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884301, opp0 := 3227562002, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884301, opp0 := 3227562002, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884301, opp0 := 71942844434, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928770, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296884301, opp0 := 71942844434, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326685, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1014 : DagTree :=
  DagTree.entry 1934733 3223351890 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296902029, opp0 := 3227546194, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296902029, opp0 := 3227546194, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129037, opp0 := 71942828626, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6129037, opp0 := 71942828626, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1015 : DagTree := DagTree.split p4_ent_1013 73037463789 p4_ent_1014

private noncomputable def p4_ent_1016 : DagTree :=
  DagTree.entry 1934987 3223351636 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296902283, opp0 := 3227545940, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296902283, opp0 := 3227545940, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129291, opp0 := 71942828372, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6129291, opp0 := 71942828372, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1017 : DagTree :=
  DagTree.entry 1934989 3223351634 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296902285, opp0 := 3227545938, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296902285, opp0 := 3227545938, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129293, opp0 := 71942828370, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6129293, opp0 := 71942828370, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1018 : DagTree :=
  DagTree.entry 1954954 3223331669 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296922250, opp0 := 3227525973, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296922250, opp0 := 3227525973, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6149258, opp0 := 71942808405, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6149258, opp0 := 71942808405, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1019 : DagTree := DagTree.split p4_ent_1017 73037483693 p4_ent_1018

private noncomputable def p4_sub_1020 : DagTree := DagTree.split p4_ent_1016 73037483691 p4_sub_1019

private noncomputable def p4_sub_1021 : DagTree := DagTree.split p4_sub_1015 73037483437 p4_sub_1020

private noncomputable def p4_sub_1022 : DagTree := DagTree.split p4_sub_1012 73037431731 p4_sub_1021

noncomputable def p4_chunk_1023 : DagTree := p4_sub_1022

private noncomputable def p4_ent_1024 : DagTree :=
  DagTree.entry 3432448 3221753856 73035448385 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 0), (3, .toTable 2), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 2)]

private noncomputable def p4_ent_1025 : DagTree :=
  DagTree.entry 3432576 3221753920 73035448577 [(0, .toTable 2)]

private noncomputable def p4_sub_1026 : DagTree := DagTree.split p4_ent_1024 73038880833 p4_ent_1025

private noncomputable def p4_ent_1027 : DagTree :=
  DagTree.entry 3432449 3221786624 73035481154 [(0, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p4_ent_1028 : DagTree :=
  DagTree.entry 3432453 3221786626 73035481160 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_1029 : DagTree := DagTree.split p4_ent_1027 73038913603 p4_ent_1028

private noncomputable def p4_sub_1030 : DagTree := DagTree.split p4_sub_1026 73038881153 p4_sub_1029

private noncomputable def p4_ent_1031 : DagTree :=
  DagTree.entry 3432469 3221786634 73035481184 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_1032 : DagTree :=
  DagTree.entry 3465344 3221753921 73035481346 [(2, .toTable 1)]

private noncomputable def p4_sub_1033 : DagTree := DagTree.split p4_ent_1031 73038913653 p4_ent_1032

private noncomputable def p4_ent_1034 : DagTree :=
  DagTree.entry 3432461 3221852162 73035546704 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_ent_1035 : DagTree :=
  DagTree.entry 3432513 3221852160 73035546754 [(1, .toTable 1)]

private noncomputable def p4_ent_1036 : DagTree :=
  DagTree.entry 3432525 3221852178 73035546784 []

private noncomputable def p4_sub_1037 : DagTree := DagTree.split p4_ent_1035 73038979267 p4_ent_1036

private noncomputable def p4_sub_1038 : DagTree := DagTree.split p4_ent_1034 73038979165 p4_sub_1037

private noncomputable def p4_sub_1039 : DagTree := DagTree.split p4_sub_1033 73038946690 p4_sub_1038

private noncomputable def p4_sub_1040 : DagTree := DagTree.split p4_sub_1030 73038913613 p4_sub_1039

noncomputable def p4_chunk_1041 : DagTree := p4_sub_1040

noncomputable def p4_node_1042 : DagTree := DagTree.split p4_chunk_1023 73037503658 p4_chunk_1041

noncomputable def p4_node_1043 : DagTree := DagTree.split p4_node_1005 73037350837 p4_node_1042

noncomputable def p4_node_1044 : DagTree := DagTree.split p4_node_968 73037272758 p4_node_1043

private noncomputable def p4_ent_1045 : DagTree :=
  DagTree.entry 3432533 3221852170 73035546784 []

private noncomputable def p4_ent_1046 : DagTree :=
  DagTree.entry 3432769 3221852288 73035547138 [(1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_1047 : DagTree := DagTree.split p4_ent_1045 73038979317 p4_ent_1046

private noncomputable def p4_ent_1048 : DagTree :=
  DagTree.entry 3432771 3221852800 73035547652 []

private noncomputable def p4_ent_1049 : DagTree :=
  DagTree.entry 3465600 3221819457 73035547138 [(1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p4_sub_1050 : DagTree := DagTree.split p4_ent_1048 73038980423 p4_ent_1049

private noncomputable def p4_sub_1051 : DagTree := DagTree.split p4_sub_1047 73038979907 p4_sub_1050

private noncomputable def p4_ent_1052 : DagTree :=
  DagTree.entry 3465602 3221819969 73035547652 []

private noncomputable def p4_ent_1053 : DagTree :=
  DagTree.entry 798812 3228565507 73039626400 [(4, .toTable 1)]

private noncomputable def p4_sub_1054 : DagTree := DagTree.split p4_ent_1052 73039013254 p4_ent_1053

private noncomputable def p4_ent_1055 : DagTree :=
  DagTree.entry 897692 3228582211 73039741984 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295864988, opp0 := 3228583235, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295864988, opp0 := 3228583235, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_1056 : DagTree :=
  DagTree.entry 1835015 3227516992 73039614088 [(0, .toTable 5)]

private noncomputable def p4_sub_1057 : DagTree := DagTree.split p4_ent_1055 73040639676 p4_ent_1056

private noncomputable def p4_sub_1058 : DagTree := DagTree.split p4_sub_1054 73040425212 p4_sub_1057

private noncomputable def p4_sub_1059 : DagTree := DagTree.split p4_sub_1051 73039012738 p4_sub_1058

noncomputable def p4_chunk_1060 : DagTree := p4_sub_1059

private noncomputable def p4_ent_1061 : DagTree :=
  DagTree.entry 1835271 3227517120 73039614472 [(0, .toTable 5)]

private noncomputable def p4_ent_1062 : DagTree :=
  DagTree.entry 1835414 3227517001 73039614496 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_sub_1063 : DagTree := DagTree.split p4_ent_1061 73041449743 p4_ent_1062

private noncomputable def p4_ent_1064 : DagTree :=
  DagTree.entry 1835790 3227517121 73039614992 [(0, .toTable 1)]

private noncomputable def p4_ent_1065 : DagTree :=
  DagTree.entry 1836317 3227517634 73039616032 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p4_sub_1066 : DagTree := DagTree.split p4_ent_1064 73041450782 p4_ent_1065

private noncomputable def p4_sub_1067 : DagTree := DagTree.split p4_sub_1063 73041449910 p4_sub_1066

private noncomputable def p4_ent_1068 : DagTree :=
  DagTree.entry 1836438 3227517513 73039616032 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p4_ent_1069 : DagTree :=
  DagTree.entry 1836814 3227517137 73039616032 [(4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p4_sub_1070 : DagTree := DagTree.split p4_ent_1068 73041452470 p4_ent_1069

private noncomputable def p4_ent_1071 : DagTree :=
  DagTree.entry 1836826 3227517125 73039616032 [(4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p4_ent_1072 : DagTree :=
  DagTree.entry 1835159 3227521096 73039618336 [(2, .toTable 2)]

private noncomputable def p4_ent_1073 : DagTree :=
  DagTree.entry 1835163 3227521092 73039618336 [(2, .toTable 2)]

private noncomputable def p4_sub_1074 : DagTree := DagTree.split p4_ent_1072 73041453495 p4_ent_1073

private noncomputable def p4_sub_1075 : DagTree := DagTree.split p4_ent_1071 73041452858 p4_sub_1074

private noncomputable def p4_sub_1076 : DagTree := DagTree.split p4_sub_1070 73041452846 p4_sub_1075

private noncomputable def p4_sub_1077 : DagTree := DagTree.split p4_sub_1067 73041452349 p4_sub_1076

noncomputable def p4_chunk_1078 : DagTree := p4_sub_1077

noncomputable def p4_node_1079 : DagTree := DagTree.split p4_chunk_1060 73041449103 p4_chunk_1078

private noncomputable def p4_ent_1080 : DagTree :=
  DagTree.entry 1851399 3227529216 73039642696 [(0, .toTable 5)]

private noncomputable def p4_ent_1081 : DagTree :=
  DagTree.entry 1851543 3227529288 73039642912 []

private noncomputable def p4_sub_1082 : DagTree := DagTree.split p4_ent_1080 73041494095 p4_ent_1081

private noncomputable def p4_ent_1083 : DagTree :=
  DagTree.entry 1851547 3227529284 73039642912 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 3244306500, next0 := 73056420384, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 3244306500, next0 := 73056420384, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818843, opp0 := 71947006020, next0 := 146054086944, footprint := 18, threats := ⟨50331840, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296818843, opp0 := 71947006020, next0 := 146054086944, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1084 : DagTree :=
  DagTree.entry 1851483 3227561988 73039675552 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3227627524, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3227627524, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3244339204, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3244339204, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71947038724, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71947038724, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1085 : DagTree := DagTree.split p4_ent_1083 73041494459 p4_ent_1084

private noncomputable def p4_sub_1086 : DagTree := DagTree.split p4_sub_1082 73041494455 p4_sub_1085

private noncomputable def p4_ent_1087 : DagTree :=
  DagTree.entry 1851739 3227562116 73039675936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_ent_1088 : DagTree :=
  DagTree.entry 1851803 3227562052 73039675936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_sub_1089 : DagTree := DagTree.split p4_ent_1087 73041527675 p4_ent_1088

private noncomputable def p4_ent_1090 : DagTree :=
  DagTree.entry 1851851 3227562004 73039675936 [(1, .toTable 5)]

private noncomputable def p4_ent_1091 : DagTree :=
  DagTree.entry 1884171 3227529220 73039675472 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 5), (4, .toTable 5), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_1092 : DagTree :=
  DagTree.entry 1884174 3227529217 73039675472 [(0, .toTable 5)]

private noncomputable def p4_sub_1093 : DagTree := DagTree.split p4_ent_1091 73041559643 p4_ent_1092

private noncomputable def p4_sub_1094 : DagTree := DagTree.split p4_ent_1090 73041527787 p4_sub_1093

private noncomputable def p4_sub_1095 : DagTree := DagTree.split p4_sub_1089 73041527739 p4_sub_1094

private noncomputable def p4_sub_1096 : DagTree := DagTree.split p4_sub_1086 73041527035 p4_sub_1095

noncomputable def p4_chunk_1097 : DagTree := p4_sub_1096

private noncomputable def p4_ent_1098 : DagTree :=
  DagTree.entry 1884243 3227529228 73039675552 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 3227594764, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 3227594764, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 3244306444, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 3244306444, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 71947005964, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130440, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851539, opp0 := 71947005964, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1099 : DagTree :=
  DagTree.entry 1884246 3227529225 73039675552 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 3227594761, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 3227594761, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 3244306441, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 3244306441, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 71947005961, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851542, opp0 := 71947005961, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1100 : DagTree := DagTree.split p4_ent_1098 73041559795 p4_ent_1099

private noncomputable def p4_ent_1101 : DagTree :=
  DagTree.entry 1884250 3227529221 73039675552 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 3227594757, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 3227594757, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 3244306437, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 3244306437, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 71947005957, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851546, opp0 := 71947005957, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1102 : DagTree :=
  DagTree.entry 1884499 3227529356 73039675936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_sub_1103 : DagTree := DagTree.split p4_ent_1101 73041559802 p4_ent_1102

private noncomputable def p4_sub_1104 : DagTree := DagTree.split p4_sub_1100 73041559798 p4_sub_1103

private noncomputable def p4_ent_1105 : DagTree :=
  DagTree.entry 1884506 3227529349 73039675936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_ent_1106 : DagTree :=
  DagTree.entry 1884563 3227529292 73039675936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_sub_1107 : DagTree := DagTree.split p4_ent_1105 73041560442 p4_ent_1106

private noncomputable def p4_ent_1108 : DagTree :=
  DagTree.entry 1889430 3227525961 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 3227591497, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 3227591497, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 71947002697, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 71947002697, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1109 : DagTree :=
  DagTree.entry 1916957 3227561986 73039741024 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 3227562050, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 3227562050, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 3244339202, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 3244339202, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 71947038722, next0 := 146054185056, footprint := 18, threats := ⟨50331840, 2130432, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296884253, opp0 := 71947038722, next0 := 146054185056, footprint := 109, threats := ⟨209380454403, 6125023, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1110 : DagTree :=
  DagTree.entry 3432461 3225980930 73039675472 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_1111 : DagTree := DagTree.split p4_ent_1109 73041657981 p4_ent_1110

private noncomputable def p4_sub_1112 : DagTree := DagTree.split p4_ent_1108 73041566902 p4_sub_1111

private noncomputable def p4_sub_1113 : DagTree := DagTree.split p4_sub_1107 73041560499 p4_sub_1112

private noncomputable def p4_sub_1114 : DagTree := DagTree.split p4_sub_1104 73041560435 p4_sub_1113

noncomputable def p4_chunk_1115 : DagTree := p4_sub_1114

noncomputable def p4_node_1116 : DagTree := DagTree.split p4_chunk_1097 73041559646 p4_chunk_1115

noncomputable def p4_node_1117 : DagTree := DagTree.split p4_node_1079 73041453499 p4_node_1116

private noncomputable def p4_ent_1118 : DagTree :=
  DagTree.entry 3432513 3225980928 73039675522 [(1, .toTable 1)]

private noncomputable def p4_ent_1119 : DagTree :=
  DagTree.entry 3432525 3225980946 73039675552 []

private noncomputable def p4_sub_1120 : DagTree := DagTree.split p4_ent_1118 73043108035 p4_ent_1119

private noncomputable def p4_ent_1121 : DagTree :=
  DagTree.entry 3432533 3225980938 73039675552 []

private noncomputable def p4_ent_1122 : DagTree :=
  DagTree.entry 3432769 3225981056 73039675906 [(1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_sub_1123 : DagTree := DagTree.split p4_ent_1121 73043108085 p4_ent_1122

private noncomputable def p4_sub_1124 : DagTree := DagTree.split p4_sub_1120 73043108077 p4_sub_1123

private noncomputable def p4_ent_1125 : DagTree :=
  DagTree.entry 3432771 3225981568 73039676420 []

private noncomputable def p4_ent_1126 : DagTree :=
  DagTree.entry 3465216 3225948160 73039675457 [(2, .toTable 0)]

private noncomputable def p4_sub_1127 : DagTree := DagTree.split p4_ent_1125 73043109191 p4_ent_1126

private noncomputable def p4_ent_1128 : DagTree :=
  DagTree.entry 3432477 3226046466 73039741024 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_1129 : DagTree :=
  DagTree.entry 3432771 3226046592 73039741444 []

private noncomputable def p4_ent_1130 : DagTree :=
  DagTree.entry 3465217 3226013696 73039740994 [(0, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298432513, opp0 := 3242790912, next0 := 77351485506, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298432513, opp0 := 3242790912, next0 := 77351485506, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 1)]

private noncomputable def p4_sub_1131 : DagTree := DagTree.split p4_ent_1129 73043174215 p4_ent_1130

private noncomputable def p4_sub_1132 : DagTree := DagTree.split p4_ent_1128 73043173501 p4_sub_1131

private noncomputable def p4_sub_1133 : DagTree := DagTree.split p4_sub_1127 73043140673 p4_sub_1132

private noncomputable def p4_sub_1134 : DagTree := DagTree.split p4_sub_1124 73043108675 p4_sub_1133

noncomputable def p4_chunk_1135 : DagTree := p4_sub_1134

private noncomputable def p4_ent_1136 : DagTree :=
  DagTree.entry 3465221 3226013698 73039741000 [(0, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298432517, opp0 := 3242790914, next0 := 77351485512, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298432517, opp0 := 3242790914, next0 := 77351485512, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 0)]

private noncomputable def p4_ent_1137 : DagTree :=
  DagTree.entry 3465237 3226013706 73039741024 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298432533, opp0 := 3242790922, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298432533, opp0 := 3242790922, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 1)]

private noncomputable def p4_sub_1138 : DagTree := DagTree.split p4_ent_1136 73043206221 p4_ent_1137

private noncomputable def p4_ent_1139 : DagTree :=
  DagTree.entry 3465602 3226013761 73039741444 []

private noncomputable def p4_ent_1140 : DagTree :=
  DagTree.entry 5009436 3224404035 73039675552 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (4, .toTable 4), (5, .toTable 5), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p4_sub_1141 : DagTree := DagTree.split p4_ent_1139 73043207046 p4_ent_1140

private noncomputable def p4_sub_1142 : DagTree := DagTree.split p4_sub_1138 73043206261 p4_sub_1141

private noncomputable def p4_ent_1143 : DagTree :=
  DagTree.entry 5091468 3224387907 73039741456 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21868684, opp0 := 3224387923, next0 := 73056518688, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 21868684, opp0 := 3224387923, next0 := 73056518688, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091484, opp0 := 71943864643, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 5091484, opp0 := 71943864643, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1144 : DagTree :=
  DagTree.entry 5091484 3224388419 73039741984 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21868700, opp0 := 3224389443, next0 := 73056520224, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 21868700, opp0 := 3224389443, next0 := 73056520224, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1145 : DagTree := DagTree.split p4_ent_1143 73044832924 p4_ent_1144

private noncomputable def p4_ent_1146 : DagTree :=
  DagTree.entry 6029594 3223322821 73039614496 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033690, opp0 := 3240100037, next0 := 73056395808, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033690, opp0 := 3240100037, next0 := 73056395808, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p4_ent_1147 : DagTree :=
  DagTree.entry 6031122 3223322829 73039616032 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22808338, opp0 := 3223326925, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22808338, opp0 := 3223326925, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6035218, opp0 := 3240100045, next0 := 73056397344, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6035218, opp0 := 3240100045, next0 := 73056397344, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p4_ent_1148 : DagTree :=
  DagTree.entry 6033690 3223323333 73039619104 [(2, .toTable 2)]

private noncomputable def p4_sub_1149 : DagTree := DagTree.split p4_ent_1147 73045647154 p4_ent_1148

private noncomputable def p4_sub_1150 : DagTree := DagTree.split p4_ent_1146 73045644090 p4_sub_1149

private noncomputable def p4_sub_1151 : DagTree := DagTree.split p4_sub_1145 73044833468 p4_sub_1150

private noncomputable def p4_sub_1152 : DagTree := DagTree.split p4_sub_1142 73044684988 p4_sub_1151

noncomputable def p4_chunk_1153 : DagTree := p4_sub_1152

noncomputable def p4_node_1154 : DagTree := DagTree.split p4_chunk_1135 73043206211 p4_chunk_1153

private noncomputable def p4_ent_1155 : DagTree :=
  DagTree.entry 6034826 3223331413 73039628320 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6051210, opp0 := 3240108629, next0 := 73056421920, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6051210, opp0 := 3240108629, next0 := 73056421920, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_ent_1156 : DagTree :=
  DagTree.entry 6050074 3223331525 73039643680 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p4_sub_1157 : DagTree := DagTree.split p4_ent_1155 73045663146 p4_ent_1156

private noncomputable def p4_ent_1158 : DagTree :=
  DagTree.entry 798726 3239051265 73050112072 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_ent_1159 : DagTree :=
  DagTree.entry 798876 3239051331 73050112288 []

private noncomputable def p4_sub_1160 : DagTree := DagTree.split p4_ent_1158 73050910798 p4_ent_1159

private noncomputable def p4_sub_1161 : DagTree := DagTree.split p4_sub_1157 73045693754 p4_sub_1160

private noncomputable def p4_ent_1162 : DagTree :=
  DagTree.entry 798924 3239051283 73050112288 []

private noncomputable def p4_ent_1163 : DagTree :=
  DagTree.entry 798734 3239067649 73050128464 [(0, .toTable 1)]

private noncomputable def p4_sub_1164 : DagTree := DagTree.split p4_ent_1162 73050911212 p4_ent_1163

private noncomputable def p4_ent_1165 : DagTree :=
  DagTree.entry 798798 3239067665 73050128544 []

private noncomputable def p4_ent_1166 : DagTree :=
  DagTree.entry 798924 3239067651 73050128656 []

private noncomputable def p4_ent_1167 : DagTree :=
  DagTree.entry 815110 3239051273 73050128464 [(2, .toTable 4)]

private noncomputable def p4_sub_1168 : DagTree := DagTree.split p4_ent_1166 73050927580 p4_ent_1167

private noncomputable def p4_sub_1169 : DagTree := DagTree.split p4_ent_1165 73050927342 p4_sub_1168

private noncomputable def p4_sub_1170 : DagTree := DagTree.split p4_sub_1164 73050927198 p4_sub_1169

private noncomputable def p4_sub_1171 : DagTree := DagTree.split p4_sub_1161 73050911164 p4_sub_1170

noncomputable def p4_chunk_1172 : DagTree := p4_sub_1171

private noncomputable def p4_ent_1173 : DagTree :=
  DagTree.entry 815116 3239051267 73050128464 [(2, .toTable 4)]

private noncomputable def p4_ent_1174 : DagTree :=
  DagTree.entry 798734 3241148417 73052209232 [(0, .toTable 1)]

private noncomputable def p4_sub_1175 : DagTree := DagTree.split p4_ent_1173 73050943580 p4_ent_1174

private noncomputable def p4_ent_1176 : DagTree :=
  DagTree.entry 798798 3241148433 73052209312 []

private noncomputable def p4_ent_1177 : DagTree :=
  DagTree.entry 798924 3241148419 73052209424 []

private noncomputable def p4_sub_1178 : DagTree := DagTree.split p4_ent_1176 73053008110 p4_ent_1177

private noncomputable def p4_sub_1179 : DagTree := DagTree.split p4_sub_1175 73053007966 p4_sub_1178

private noncomputable def p4_ent_1180 : DagTree :=
  DagTree.entry 1835790 3240100033 73052197904 [(0, .toTable 1)]

private noncomputable def p4_ent_1181 : DagTree :=
  DagTree.entry 1836814 3240100049 73052198944 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031118, opp0 := 71959576785, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031118, opp0 := 71959576785, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_sub_1182 : DagTree := DagTree.split p4_ent_1180 73054033694 p4_ent_1181

private noncomputable def p4_ent_1183 : DagTree :=
  DagTree.entry 1836826 3240100037 73052198944 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p4_ent_1184 : DagTree :=
  DagTree.entry 3432461 3238563842 73052258384 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p4_ent_1185 : DagTree :=
  DagTree.entry 3432513 3238563840 73052258434 [(1, .toTable 1)]

private noncomputable def p4_sub_1186 : DagTree := DagTree.split p4_ent_1184 73055690845 p4_ent_1185

private noncomputable def p4_sub_1187 : DagTree := DagTree.split p4_ent_1183 73054035770 p4_sub_1186

private noncomputable def p4_sub_1188 : DagTree := DagTree.split p4_sub_1182 73054035758 p4_sub_1187

private noncomputable def p4_sub_1189 : DagTree := DagTree.split p4_sub_1179 73053008348 p4_sub_1188

noncomputable def p4_chunk_1190 : DagTree := p4_sub_1189

noncomputable def p4_node_1191 : DagTree := DagTree.split p4_chunk_1172 73050943574 p4_chunk_1190

noncomputable def p4_node_1192 : DagTree := DagTree.split p4_node_1154 73045652794 p4_node_1191

noncomputable def p4_node_1193 : DagTree := DagTree.split p4_node_1117 73043107933 p4_node_1192

noncomputable def p4_node_1194 : DagTree := DagTree.split p4_node_1044 73038979309 p4_node_1193

noncomputable def p4_node_1195 : DagTree := DagTree.split p4_node_895 73036326262 p4_node_1194

noncomputable def p4_node_1196 : DagTree := DagTree.split p4_node_596 72063165699 p4_node_1195

noncomputable def part_4 : DagTree := p4_node_1196

end LeanC4PL.Exports.B7x5Draw1
