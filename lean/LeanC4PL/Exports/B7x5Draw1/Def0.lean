import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p0_ent_0 : DagTree :=
  DagTree.entry 262144 0 69810524225 [(0, .toMirror 4), (1, .toTable 3), (2, .toTable 3), (3, .toTable 3), (4, .toMirror 3), (5, .toMirror 3), (6, .toTable 2)]

private noncomputable def p0_ent_1 : DagTree :=
  DagTree.entry 786432 64 69811048577 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toMirror 4), (4, .toTable 3), (5, .toTable 3), (6, .toTable 2)]

private noncomputable def p0_sub_2 : DagTree := DagTree.split p0_ent_0 69810786369 p0_ent_1

private noncomputable def p0_ent_3 : DagTree :=
  DagTree.entry 786432 4096 69811052609 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toMirror 3), (6, .toMirror 3)]

private noncomputable def p0_ent_4 : DagTree :=
  DagTree.entry 794624 1052672 69812109377 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 2), (6, .toTable 3)]

private noncomputable def p0_sub_5 : DagTree := DagTree.split p0_ent_3 69811839041 p0_ent_4

private noncomputable def p0_sub_6 : DagTree := DagTree.split p0_sub_2 69811835009 p0_sub_5

private noncomputable def p0_ent_7 : DagTree :=
  DagTree.entry 1310720 524288 69812097089 [(0, .toMirror 4), (1, .toMirror 5), (2, .toTable 2), (3, .toTable 2), (4, .toMirror 4), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_ent_8 : DagTree :=
  DagTree.entry 1318912 528384 69812109377 [(0, .toTable 2), (1, .toMirror 5), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_sub_9 : DagTree := DagTree.split p0_ent_7 69813407809 p0_ent_8

private noncomputable def p0_ent_10 : DagTree :=
  DagTree.entry 1335296 528385 69812125762 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_11 : DagTree :=
  DagTree.entry 1835008 65 69812097154 [(3, .toTable 0)]

private noncomputable def p0_sub_12 : DagTree := DagTree.split p0_ent_10 69813461058 p0_ent_11

private noncomputable def p0_sub_13 : DagTree := DagTree.split p0_sub_9 69813428289 p0_sub_12

private noncomputable def p0_sub_14 : DagTree := DagTree.split p0_sub_6 69812904001 p0_sub_13

noncomputable def p0_chunk_15 : DagTree := p0_sub_14

private noncomputable def p0_ent_16 : DagTree :=
  DagTree.entry 1835008 192 69812097281 [(3, .toTable 1)]

private noncomputable def p0_ent_17 : DagTree :=
  DagTree.entry 1835008 4097 69812101186 [(3, .toTable 0)]

private noncomputable def p0_sub_18 : DagTree := DagTree.split p0_ent_16 69813932289 p0_ent_17

private noncomputable def p0_ent_19 : DagTree :=
  DagTree.entry 1835008 4160 69812101249 [(3, .toTable 0)]

private noncomputable def p0_ent_20 : DagTree :=
  DagTree.entry 1835008 12288 69812109377 [(3, .toTable 2)]

private noncomputable def p0_sub_21 : DagTree := DagTree.split p0_ent_19 69813936257 p0_ent_20

private noncomputable def p0_sub_22 : DagTree := DagTree.split p0_sub_18 69813936194 p0_sub_21

private noncomputable def p0_ent_23 : DagTree :=
  DagTree.entry 811008 3149824 69814222913 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_24 : DagTree :=
  DagTree.entry 811072 3149825 69814222978 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_25 : DagTree := DagTree.split p0_ent_23 69815033921 p0_ent_24

private noncomputable def p0_ent_26 : DagTree :=
  DagTree.entry 811328 3149953 69814223362 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_27 : DagTree :=
  DagTree.entry 811332 3149955 69814223368 [(0, .toTable 1)]

private noncomputable def p0_ent_28 : DagTree :=
  DagTree.entry 811844 3149963 69814223888 []

private noncomputable def p0_sub_29 : DagTree := DagTree.split p0_ent_27 69815034700 p0_ent_28

private noncomputable def p0_sub_30 : DagTree := DagTree.split p0_ent_26 69815034690 p0_sub_29

private noncomputable def p0_sub_31 : DagTree := DagTree.split p0_sub_25 69815034050 p0_sub_30

private noncomputable def p0_sub_32 : DagTree := DagTree.split p0_sub_22 69813944385 p0_sub_31

noncomputable def p0_chunk_33 : DagTree := p0_sub_32

noncomputable def p0_node_34 : DagTree := DagTree.split p0_chunk_15 69813932162 p0_chunk_33

private noncomputable def p0_ent_35 : DagTree :=
  DagTree.entry 811072 3182592 69814255745 [(0, .toTable 1), (1, .toTable 1), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_ent_36 : DagTree :=
  DagTree.entry 811200 3182593 69814255874 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_sub_37 : DagTree := DagTree.split p0_ent_35 69815066817 p0_ent_36

private noncomputable def p0_ent_38 : DagTree :=
  DagTree.entry 811328 3182720 69814256129 [(0, .toTable 1), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 1)]

private noncomputable def p0_ent_39 : DagTree :=
  DagTree.entry 811840 3182721 69814256642 [(4, .toTable 4)]

private noncomputable def p0_sub_40 : DagTree := DagTree.split p0_ent_38 69815067457 p0_ent_39

private noncomputable def p0_sub_41 : DagTree := DagTree.split p0_sub_37 69815067074 p0_sub_40

private noncomputable def p0_ent_42 : DagTree :=
  DagTree.entry 843840 3149827 69814255748 [(2, .toTable 1)]

private noncomputable def p0_ent_43 : DagTree :=
  DagTree.entry 844096 3150465 69814256642 [(2, .toTable 3)]

private noncomputable def p0_sub_44 : DagTree := DagTree.split p0_ent_42 69815099588 p0_ent_43

private noncomputable def p0_ent_45 : DagTree :=
  DagTree.entry 811840 3248256 69814322177 [(4, .toTable 4)]

private noncomputable def p0_ent_46 : DagTree :=
  DagTree.entry 843968 3215363 69814321412 [(0, .toTable 0), (1, .toTable 4), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_ent_47 : DagTree :=
  DagTree.entry 843976 3215367 69814321424 [(1, .toTable 1)]

private noncomputable def p0_sub_48 : DagTree := DagTree.split p0_ent_46 69815165380 p0_ent_47

private noncomputable def p0_sub_49 : DagTree := DagTree.split p0_ent_45 69815134017 p0_sub_48

private noncomputable def p0_sub_50 : DagTree := DagTree.split p0_sub_44 69815100738 p0_sub_49

private noncomputable def p0_sub_51 : DagTree := DagTree.split p0_sub_41 69815068482 p0_sub_50

noncomputable def p0_chunk_52 : DagTree := p0_sub_51

private noncomputable def p0_ent_53 : DagTree :=
  DagTree.entry 844488 3215623 69814322192 []

private noncomputable def p0_ent_54 : DagTree :=
  DagTree.entry 1314816 2621440 69814198337 [(0, .toTable 4), (1, .toMirror 5), (2, .toTable 1), (3, .toTable 1), (4, .toMirror 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_55 : DagTree := DagTree.split p0_ent_53 69815166680 p0_ent_54

private noncomputable def p0_ent_56 : DagTree :=
  DagTree.entry 1314880 2629632 69814206593 []

private noncomputable def p0_ent_57 : DagTree :=
  DagTree.entry 1335296 2625536 69814222913 [(0, .toTable 2), (1, .toTable 2), (2, .toMirror 5), (3, .toTable 4), (4, .toTable 1), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p0_sub_58 : DagTree := DagTree.split p0_ent_56 69815521473 p0_ent_57

private noncomputable def p0_sub_59 : DagTree := DagTree.split p0_sub_55 69815513153 p0_sub_58

private noncomputable def p0_ent_60 : DagTree :=
  DagTree.entry 1368064 2625537 69814255682 [(2, .toMirror 5)]

private noncomputable def p0_ent_61 : DagTree :=
  DagTree.entry 1368064 2625600 69814255745 [(2, .toMirror 5)]

private noncomputable def p0_sub_62 : DagTree := DagTree.split p0_ent_60 69815623746 p0_ent_61

private noncomputable def p0_ent_63 : DagTree :=
  DagTree.entry 1835010 2097217 69814194308 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p0_ent_64 : DagTree :=
  DagTree.entry 1835018 2097221 69814194320 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p0_ent_65 : DagTree :=
  DagTree.entry 1835034 2097349 69814194464 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_sub_66 : DagTree := DagTree.split p0_ent_64 69816029338 p0_ent_65

private noncomputable def p0_sub_67 : DagTree := DagTree.split p0_ent_63 69816029318 p0_sub_66

private noncomputable def p0_sub_68 : DagTree := DagTree.split p0_sub_62 69815623809 p0_sub_67

private noncomputable def p0_sub_69 : DagTree := DagTree.split p0_sub_59 69815558209 p0_sub_68

noncomputable def p0_chunk_70 : DagTree := p0_sub_69

noncomputable def p0_node_71 : DagTree := DagTree.split p0_chunk_52 69815165400 p0_chunk_70

noncomputable def p0_node_72 : DagTree := DagTree.split p0_node_34 69815035732 p0_node_71

private noncomputable def p0_ent_73 : DagTree :=
  DagTree.entry 1835146 2097237 69814194464 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_ent_74 : DagTree :=
  DagTree.entry 1835264 2097344 69814194689 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_75 : DagTree := DagTree.split p0_ent_73 69816029610 p0_ent_74

private noncomputable def p0_ent_76 : DagTree :=
  DagTree.entry 1835266 2097345 69814194692 [(0, .toTable 3), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p0_ent_77 : DagTree :=
  DagTree.entry 1835265 2097856 69814195202 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_sub_78 : DagTree := DagTree.split p0_ent_76 69816029958 p0_ent_77

private noncomputable def p0_sub_79 : DagTree := DagTree.split p0_sub_75 69816029953 p0_sub_78

private noncomputable def p0_ent_80 : DagTree :=
  DagTree.entry 1835269 2097858 69814195208 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_ent_81 : DagTree :=
  DagTree.entry 1835270 2097857 69814195208 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_82 : DagTree := DagTree.split p0_ent_80 69816030477 p0_ent_81

private noncomputable def p0_ent_83 : DagTree :=
  DagTree.entry 1835285 2097866 69814195232 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_84 : DagTree :=
  DagTree.entry 1835286 2097865 69814195232 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_85 : DagTree := DagTree.split p0_ent_83 69816030517 p0_ent_84

private noncomputable def p0_sub_86 : DagTree := DagTree.split p0_sub_82 69816030478 p0_sub_85

private noncomputable def p0_sub_87 : DagTree := DagTree.split p0_sub_79 69816030467 p0_sub_86

noncomputable def p0_chunk_88 : DagTree := p0_sub_87

private noncomputable def p0_ent_89 : DagTree :=
  DagTree.entry 1835546 2097605 69814195232 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_ent_90 : DagTree :=
  DagTree.entry 1835267 2098880 69814196228 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_91 : DagTree := DagTree.split p0_ent_89 69816030778 p0_ent_90

private noncomputable def p0_ent_92 : DagTree :=
  DagTree.entry 1835275 2098884 69814196240 [(0, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_93 : DagTree :=
  DagTree.entry 1835277 2098882 69814196240 [(0, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_94 : DagTree := DagTree.split p0_ent_92 69816031515 p0_ent_93

private noncomputable def p0_sub_95 : DagTree := DagTree.split p0_sub_91 69816031495 p0_sub_94

private noncomputable def p0_ent_96 : DagTree :=
  DagTree.entry 1835278 2098881 69814196240 [(0, .toTable 2)]

private noncomputable def p0_ent_97 : DagTree :=
  DagTree.entry 1835010 2101249 69814198340 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_98 : DagTree := DagTree.split p0_ent_96 69816031518 p0_ent_97

private noncomputable def p0_ent_99 : DagTree :=
  DagTree.entry 1835018 2101253 69814198352 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_100 : DagTree :=
  DagTree.entry 1835009 2101312 69814198402 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_101 : DagTree :=
  DagTree.entry 1835013 2101314 69814198408 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_sub_102 : DagTree := DagTree.split p0_ent_100 69816033411 p0_ent_101

private noncomputable def p0_sub_103 : DagTree := DagTree.split p0_ent_99 69816033370 p0_sub_102

private noncomputable def p0_sub_104 : DagTree := DagTree.split p0_sub_98 69816033350 p0_sub_103

private noncomputable def p0_sub_105 : DagTree := DagTree.split p0_sub_95 69816031517 p0_sub_104

noncomputable def p0_chunk_106 : DagTree := p0_sub_105

noncomputable def p0_node_107 : DagTree := DagTree.split p0_chunk_88 69816030518 p0_chunk_106

private noncomputable def p0_ent_108 : DagTree :=
  DagTree.entry 1835014 2101313 69814198408 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_109 : DagTree :=
  DagTree.entry 1835029 2101322 69814198432 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_sub_110 : DagTree := DagTree.split p0_ent_108 69816033422 p0_ent_109

private noncomputable def p0_ent_111 : DagTree :=
  DagTree.entry 1835030 2101321 69814198432 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_112 : DagTree :=
  DagTree.entry 1835034 2101317 69814198432 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_113 : DagTree := DagTree.split p0_ent_111 69816033462 p0_ent_112

private noncomputable def p0_sub_114 : DagTree := DagTree.split p0_sub_110 69816033461 p0_sub_113

private noncomputable def p0_ent_115 : DagTree :=
  DagTree.entry 1835082 2101269 69814198432 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_116 : DagTree :=
  DagTree.entry 1835011 2101440 69814198532 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_117 : DagTree := DagTree.split p0_ent_115 69816033514 p0_ent_116

private noncomputable def p0_ent_118 : DagTree :=
  DagTree.entry 1835021 2101442 69814198544 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_119 : DagTree :=
  DagTree.entry 1835022 2101441 69814198544 [(0, .toTable 1)]

private noncomputable def p0_ent_120 : DagTree :=
  DagTree.entry 1835265 2101440 69814198786 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029569, opp0 := 18878656, next0 := 69835170306, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029569, opp0 := 18878656, next0 := 69835170306, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_sub_121 : DagTree := DagTree.split p0_ent_119 69816033566 p0_ent_120

private noncomputable def p0_sub_122 : DagTree := DagTree.split p0_ent_118 69816033565 p0_sub_121

private noncomputable def p0_sub_123 : DagTree := DagTree.split p0_sub_117 69816033543 p0_sub_122

private noncomputable def p0_sub_124 : DagTree := DagTree.split p0_sub_114 69816033466 p0_sub_123

noncomputable def p0_chunk_125 : DagTree := p0_sub_124

private noncomputable def p0_ent_126 : DagTree :=
  DagTree.entry 1835267 2101444 69814198792 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 2), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p0_ent_127 : DagTree :=
  DagTree.entry 1835269 2101442 69814198792 [(0, .toTable 0), (1, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029573, opp0 := 18878658, next0 := 69835170312, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029573, opp0 := 18878658, next0 := 69835170312, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 2)]

private noncomputable def p0_sub_128 : DagTree := DagTree.split p0_ent_126 69816034059 p0_ent_127

private noncomputable def p0_ent_129 : DagTree :=
  DagTree.entry 1835277 2101458 69814198816 []

private noncomputable def p0_ent_130 : DagTree :=
  DagTree.entry 1835278 2101457 69814198816 []

private noncomputable def p0_sub_131 : DagTree := DagTree.split p0_ent_129 69816034093 p0_ent_130

private noncomputable def p0_sub_132 : DagTree := DagTree.split p0_sub_128 69816034061 p0_sub_131

private noncomputable def p0_ent_133 : DagTree :=
  DagTree.entry 1835283 2101452 69814198816 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_134 : DagTree :=
  DagTree.entry 1835285 2101450 69814198816 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029589, opp0 := 18878666, next0 := 69835170336, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029589, opp0 := 18878666, next0 := 69835170336, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_135 : DagTree := DagTree.split p0_ent_133 69816034099 p0_ent_134

private noncomputable def p0_ent_136 : DagTree :=
  DagTree.entry 1835286 2101449 69814198816 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029590, opp0 := 18878665, next0 := 69835170336, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029590, opp0 := 18878665, next0 := 69835170336, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_137 : DagTree :=
  DagTree.entry 1835290 2101445 69814198816 [(2, .toTable 2)]

private noncomputable def p0_ent_138 : DagTree :=
  DagTree.entry 1835338 2101397 69814198816 [(2, .toTable 2)]

private noncomputable def p0_sub_139 : DagTree := DagTree.split p0_ent_137 69816034106 p0_ent_138

private noncomputable def p0_sub_140 : DagTree := DagTree.split p0_ent_136 69816034102 p0_sub_139

private noncomputable def p0_sub_141 : DagTree := DagTree.split p0_sub_135 69816034101 p0_sub_140

private noncomputable def p0_sub_142 : DagTree := DagTree.split p0_sub_132 69816034094 p0_sub_141

noncomputable def p0_chunk_143 : DagTree := p0_sub_142

noncomputable def p0_node_144 : DagTree := DagTree.split p0_chunk_125 69816034051 p0_chunk_143

noncomputable def p0_node_145 : DagTree := DagTree.split p0_node_107 69816033421 p0_node_144

noncomputable def p0_node_146 : DagTree := DagTree.split p0_node_72 69816029498 p0_node_145

private noncomputable def p0_ent_147 : DagTree :=
  DagTree.entry 1835267 2101952 69814199300 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_148 : DagTree :=
  DagTree.entry 1835275 2101956 69814199312 [(2, .toTable 2)]

private noncomputable def p0_sub_149 : DagTree := DagTree.split p0_ent_147 69816034567 p0_ent_148

private noncomputable def p0_ent_150 : DagTree :=
  DagTree.entry 1835278 2101953 69814199312 []

private noncomputable def p0_ent_151 : DagTree :=
  DagTree.entry 1835523 2101696 69814199300 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_152 : DagTree := DagTree.split p0_ent_150 69816034590 p0_ent_151

private noncomputable def p0_sub_153 : DagTree := DagTree.split p0_sub_149 69816034587 p0_sub_152

private noncomputable def p0_ent_154 : DagTree :=
  DagTree.entry 1835531 2101700 69814199312 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_155 : DagTree :=
  DagTree.entry 1835533 2101698 69814199312 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_156 : DagTree := DagTree.split p0_ent_154 69816034843 p0_ent_155

private noncomputable def p0_ent_157 : DagTree :=
  DagTree.entry 1835778 2101441 69814199300 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_158 : DagTree :=
  DagTree.entry 1835786 2101445 69814199312 [(2, .toTable 2)]

private noncomputable def p0_sub_159 : DagTree := DagTree.split p0_ent_157 69816035078 p0_ent_158

private noncomputable def p0_sub_160 : DagTree := DagTree.split p0_sub_156 69816034845 p0_sub_159

private noncomputable def p0_sub_161 : DagTree := DagTree.split p0_sub_153 69816034823 p0_sub_160

noncomputable def p0_chunk_162 : DagTree := p0_sub_161

private noncomputable def p0_ent_163 : DagTree :=
  DagTree.entry 1835271 2102976 69814200328 [(0, .toTable 0)]

private noncomputable def p0_ent_164 : DagTree :=
  DagTree.entry 1835287 2102984 69814200352 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029591, opp0 := 18880200, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029591, opp0 := 18880200, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_165 : DagTree := DagTree.split p0_ent_163 69816035599 p0_ent_164

private noncomputable def p0_ent_166 : DagTree :=
  DagTree.entry 1835527 2102720 69814200328 [(0, .toTable 0)]

private noncomputable def p0_ent_167 : DagTree :=
  DagTree.entry 1835543 2102728 69814200352 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029847, opp0 := 18879944, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029847, opp0 := 18879944, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_168 : DagTree := DagTree.split p0_ent_166 69816035855 p0_ent_167

private noncomputable def p0_sub_169 : DagTree := DagTree.split p0_sub_165 69816035639 p0_sub_168

private noncomputable def p0_ent_170 : DagTree :=
  DagTree.entry 1835547 2102724 69814200352 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029851, opp0 := 18879940, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029851, opp0 := 18879940, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_171 : DagTree :=
  DagTree.entry 1835782 2102465 69814200328 [(0, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030086, opp0 := 18879681, next0 := 69835171848, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030086, opp0 := 18879681, next0 := 69835171848, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_172 : DagTree := DagTree.split p0_ent_170 69816035899 p0_ent_171

private noncomputable def p0_ent_173 : DagTree :=
  DagTree.entry 1835798 2102473 69814200352 [(3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030102, opp0 := 18879689, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030102, opp0 := 18879689, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 3)]

private noncomputable def p0_ent_174 : DagTree :=
  DagTree.entry 1836309 2101962 69814200352 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030613, opp0 := 18879178, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030613, opp0 := 18879178, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_175 : DagTree :=
  DagTree.entry 1836310 2101961 69814200352 [(3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030614, opp0 := 18879177, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030614, opp0 := 18879177, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 3)]

private noncomputable def p0_sub_176 : DagTree := DagTree.split p0_ent_174 69816036661 p0_ent_175

private noncomputable def p0_sub_177 : DagTree := DagTree.split p0_ent_173 69816036150 p0_sub_176

private noncomputable def p0_sub_178 : DagTree := DagTree.split p0_sub_172 69816036110 p0_sub_177

private noncomputable def p0_sub_179 : DagTree := DagTree.split p0_sub_169 69816035895 p0_sub_178

noncomputable def p0_chunk_180 : DagTree := p0_sub_179

noncomputable def p0_node_181 : DagTree := DagTree.split p0_chunk_162 69816035098 p0_chunk_180

private noncomputable def p0_ent_182 : DagTree :=
  DagTree.entry 1836555 2101716 69814200352 [(2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_183 : DagTree :=
  DagTree.entry 1836570 2101701 69814200352 [(3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030874, opp0 := 18878917, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030874, opp0 := 18878917, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 3)]

private noncomputable def p0_sub_184 : DagTree := DagTree.split p0_ent_182 69816036907 p0_ent_183

private noncomputable def p0_ent_185 : DagTree :=
  DagTree.entry 1839242 2097493 69814198816 [(2, .toTable 2)]

private noncomputable def p0_ent_186 : DagTree :=
  DagTree.entry 1839371 2098900 69814200352 [(2, .toTable 2)]

private noncomputable def p0_sub_187 : DagTree := DagTree.split p0_ent_185 69816038058 p0_ent_186

private noncomputable def p0_sub_188 : DagTree := DagTree.split p0_sub_184 69816036922 p0_sub_187

private noncomputable def p0_ent_189 : DagTree :=
  DagTree.entry 1839373 2098898 69814200352 []

private noncomputable def p0_ent_190 : DagTree :=
  DagTree.entry 1839374 2098897 69814200352 []

private noncomputable def p0_sub_191 : DagTree := DagTree.split p0_ent_189 69816039725 p0_ent_190

private noncomputable def p0_ent_192 : DagTree :=
  DagTree.entry 1839381 2098890 69814200352 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033685, opp0 := 18876106, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033685, opp0 := 18876106, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_193 : DagTree :=
  DagTree.entry 1839382 2098889 69814200352 [(3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033686, opp0 := 18876105, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033686, opp0 := 18876105, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 3)]

private noncomputable def p0_ent_194 : DagTree :=
  DagTree.entry 1839642 2098629 69814200352 [(3, .toTable 4), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033946, opp0 := 18875845, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033946, opp0 := 18875845, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 3)]

private noncomputable def p0_sub_195 : DagTree := DagTree.split p0_ent_193 69816039734 p0_ent_194

private noncomputable def p0_sub_196 : DagTree := DagTree.split p0_ent_192 69816039733 p0_sub_195

private noncomputable def p0_sub_197 : DagTree := DagTree.split p0_sub_191 69816039726 p0_sub_196

private noncomputable def p0_sub_198 : DagTree := DagTree.split p0_sub_188 69816039723 p0_sub_197

noncomputable def p0_chunk_199 : DagTree := p0_sub_198

private noncomputable def p0_ent_200 : DagTree :=
  DagTree.entry 1835011 2109504 69814206596 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_201 : DagTree :=
  DagTree.entry 1835021 2109506 69814206608 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 2)]

private noncomputable def p0_sub_202 : DagTree := DagTree.split p0_ent_200 69816041607 p0_ent_201

private noncomputable def p0_ent_203 : DagTree :=
  DagTree.entry 1835022 2109505 69814206608 [(0, .toTable 2)]

private noncomputable def p0_ent_204 : DagTree :=
  DagTree.entry 1835015 2109632 69814206728 [(0, .toTable 0)]

private noncomputable def p0_sub_205 : DagTree := DagTree.split p0_ent_203 69816041630 p0_ent_204

private noncomputable def p0_sub_206 : DagTree := DagTree.split p0_sub_202 69816041629 p0_sub_205

private noncomputable def p0_ent_207 : DagTree :=
  DagTree.entry 1835031 2109640 69814206752 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_208 : DagTree :=
  DagTree.entry 1835037 2109634 69814206752 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_209 : DagTree := DagTree.split p0_ent_207 69816041783 p0_ent_208

private noncomputable def p0_ent_210 : DagTree :=
  DagTree.entry 1835157 2109514 69814206752 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_211 : DagTree :=
  DagTree.entry 1835158 2109513 69814206752 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_212 : DagTree :=
  DagTree.entry 1835162 2109509 69814206752 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_213 : DagTree := DagTree.split p0_ent_211 69816041910 p0_ent_212

private noncomputable def p0_sub_214 : DagTree := DagTree.split p0_ent_210 69816041909 p0_sub_213

private noncomputable def p0_sub_215 : DagTree := DagTree.split p0_sub_209 69816041789 p0_sub_214

private noncomputable def p0_sub_216 : DagTree := DagTree.split p0_sub_206 69816041743 p0_sub_215

noncomputable def p0_chunk_217 : DagTree := p0_sub_216

noncomputable def p0_node_218 : DagTree := DagTree.split p0_chunk_199 69816039994 p0_chunk_217

noncomputable def p0_node_219 : DagTree := DagTree.split p0_node_181 69816036662 p0_node_218

private noncomputable def p0_ent_220 : DagTree :=
  DagTree.entry 1835267 2109632 69814206980 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_221 : DagTree :=
  DagTree.entry 1835275 2109636 69814206992 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 2)]

private noncomputable def p0_sub_222 : DagTree := DagTree.split p0_ent_220 69816042247 p0_ent_221

private noncomputable def p0_ent_223 : DagTree :=
  DagTree.entry 1835271 2110144 69814207496 []

private noncomputable def p0_ent_224 : DagTree :=
  DagTree.entry 1835527 2109888 69814207496 [(0, .toTable 0)]

private noncomputable def p0_sub_225 : DagTree := DagTree.split p0_ent_223 69816042767 p0_ent_224

private noncomputable def p0_sub_226 : DagTree := DagTree.split p0_sub_222 69816042267 p0_sub_225

private noncomputable def p0_ent_227 : DagTree :=
  DagTree.entry 1835543 2109896 69814207520 [(2, .toTable 2)]

private noncomputable def p0_ent_228 : DagTree :=
  DagTree.entry 1835549 2109890 69814207520 [(2, .toTable 2)]

private noncomputable def p0_sub_229 : DagTree := DagTree.split p0_ent_227 69816043063 p0_ent_228

private noncomputable def p0_ent_230 : DagTree :=
  DagTree.entry 1843461 2101954 69814207496 []

private noncomputable def p0_ent_231 : DagTree :=
  DagTree.entry 1843475 2101964 69814207520 [(1, .toTable 3), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p0_ent_232 : DagTree :=
  DagTree.entry 1851392 2109440 69814222913 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p0_sub_233 : DagTree := DagTree.split p0_ent_231 69816050995 p0_ent_232

private noncomputable def p0_sub_234 : DagTree := DagTree.split p0_ent_230 69816050957 p0_sub_233

private noncomputable def p0_sub_235 : DagTree := DagTree.split p0_sub_229 69816043069 p0_sub_234

private noncomputable def p0_sub_236 : DagTree := DagTree.split p0_sub_226 69816043023 p0_sub_235

noncomputable def p0_chunk_237 : DagTree := p0_sub_236

private noncomputable def p0_ent_238 : DagTree :=
  DagTree.entry 1851394 2109441 69814222916 [(0, .toTable 3), (1, .toTable 2), (2, .toTable 0), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_239 : DagTree :=
  DagTree.entry 1851402 2109445 69814222928 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 3), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_240 : DagTree := DagTree.split p0_ent_238 69816074310 p0_ent_239

private noncomputable def p0_ent_241 : DagTree :=
  DagTree.entry 1851393 2109504 69814222978 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628609, opp0 := 1075851328, next0 := 70904742018, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628609, opp0 := 1075851328, next0 := 70904742018, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p0_ent_242 : DagTree :=
  DagTree.entry 1851395 2109508 69814222984 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_243 : DagTree := DagTree.split p0_ent_241 69816074371 p0_ent_242

private noncomputable def p0_sub_244 : DagTree := DagTree.split p0_sub_240 69816074330 p0_sub_243

private noncomputable def p0_ent_245 : DagTree :=
  DagTree.entry 1851397 2109506 69814222984 [(0, .toTable 0), (2, .toTable 0), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328133, opp0 := 6303810, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328133, opp0 := 6303810, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628613, opp0 := 1075851330, next0 := 70904742024, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628613, opp0 := 1075851330, next0 := 70904742024, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045701, opp0 := 68721586242, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045701, opp0 := 68721586242, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_246 : DagTree :=
  DagTree.entry 1851405 2109522 69814223008 [(2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328141, opp0 := 6303826, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328141, opp0 := 6303826, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628621, opp0 := 1075851346, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628621, opp0 := 1075851346, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045709, opp0 := 68721586258, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045709, opp0 := 68721586258, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_247 : DagTree := DagTree.split p0_ent_245 69816074381 p0_ent_246

private noncomputable def p0_ent_248 : DagTree :=
  DagTree.entry 1851406 2109521 69814223008 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328142, opp0 := 6303825, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328142, opp0 := 6303825, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628622, opp0 := 1075851345, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 532609, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628622, opp0 := 1075851345, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7722846, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045710, opp0 := 68721586257, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045710, opp0 := 68721586257, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_249 : DagTree :=
  DagTree.entry 1851413 2109514 69814223008 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328149, opp0 := 6303818, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328149, opp0 := 6303818, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628629, opp0 := 1075851338, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628629, opp0 := 1075851338, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045717, opp0 := 68721586250, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045717, opp0 := 68721586250, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_250 : DagTree :=
  DagTree.entry 1851466 2109461 69814223008 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628682, opp0 := 1075851285, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628682, opp0 := 1075851285, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_sub_251 : DagTree := DagTree.split p0_ent_249 69816074421 p0_ent_250

private noncomputable def p0_sub_252 : DagTree := DagTree.split p0_ent_248 69816074414 p0_sub_251

private noncomputable def p0_sub_253 : DagTree := DagTree.split p0_sub_247 69816074413 p0_sub_252

private noncomputable def p0_sub_254 : DagTree := DagTree.split p0_sub_244 69816074379 p0_sub_253

noncomputable def p0_chunk_255 : DagTree := p0_sub_254

noncomputable def p0_node_256 : DagTree := DagTree.split p0_chunk_237 69816074305 p0_chunk_255

private noncomputable def p0_ent_257 : DagTree :=
  DagTree.entry 1851395 2109632 69814223108 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_258 : DagTree :=
  DagTree.entry 1851403 2109636 69814223120 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_259 : DagTree := DagTree.split p0_ent_257 69816074503 p0_ent_258

private noncomputable def p0_ent_260 : DagTree :=
  DagTree.entry 1851523 2109516 69814223120 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p0_ent_261 : DagTree :=
  DagTree.entry 1851541 2109770 69814223392 [(1, .toTable 2)]

private noncomputable def p0_sub_262 : DagTree := DagTree.split p0_ent_260 69816074643 p0_ent_261

private noncomputable def p0_sub_263 : DagTree := DagTree.split p0_sub_259 69816074523 p0_sub_262

private noncomputable def p0_ent_264 : DagTree :=
  DagTree.entry 1851542 2109769 69814223392 [(1, .toTable 2)]

private noncomputable def p0_ent_265 : DagTree :=
  DagTree.entry 1851546 2109765 69814223392 [(1, .toTable 2)]

private noncomputable def p0_sub_266 : DagTree := DagTree.split p0_ent_264 69816074934 p0_ent_265

private noncomputable def p0_ent_267 : DagTree :=
  DagTree.entry 1851659 2109652 69814223392 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628875, opp0 := 6303956, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628875, opp0 := 6303956, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045963, opp0 := 1075851476, next0 := 70892159520, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6045963, opp0 := 1075851476, next0 := 70892159520, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045963, opp0 := 68721586388, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045963, opp0 := 68721586388, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_268 : DagTree :=
  DagTree.entry 1851667 2109644 69814223392 [(1, .toTable 2)]

private noncomputable def p0_ent_269 : DagTree :=
  DagTree.entry 1851674 2109637 69814223392 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_270 : DagTree := DagTree.split p0_ent_268 69816075059 p0_ent_269

private noncomputable def p0_sub_271 : DagTree := DagTree.split p0_ent_267 69816075051 p0_sub_270

private noncomputable def p0_sub_272 : DagTree := DagTree.split p0_sub_266 69816074938 p0_sub_271

private noncomputable def p0_sub_273 : DagTree := DagTree.split p0_sub_263 69816074933 p0_sub_272

noncomputable def p0_chunk_274 : DagTree := p0_sub_273

private noncomputable def p0_ent_275 : DagTree :=
  DagTree.entry 1851722 2109589 69814223392 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628938, opp0 := 6303893, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628938, opp0 := 6303893, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046026, opp0 := 1075851413, next0 := 70892159520, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6046026, opp0 := 1075851413, next0 := 70892159520, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046026, opp0 := 68721586325, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6046026, opp0 := 68721586325, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_276 : DagTree :=
  DagTree.entry 1851659 2110148 69814223888 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p0_sub_277 : DagTree := DagTree.split p0_ent_275 69816075114 p0_ent_276

private noncomputable def p0_ent_278 : DagTree :=
  DagTree.entry 1851907 2109888 69814223876 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_279 : DagTree :=
  DagTree.entry 1851915 2109892 69814223888 []

private noncomputable def p0_sub_280 : DagTree := DagTree.split p0_ent_278 69816075783 p0_ent_279

private noncomputable def p0_sub_281 : DagTree := DagTree.split p0_sub_277 69816075547 p0_sub_280

private noncomputable def p0_ent_282 : DagTree :=
  DagTree.entry 1852035 2109772 69814223888 []

private noncomputable def p0_ent_283 : DagTree :=
  DagTree.entry 1852162 2109633 69814223876 []

private noncomputable def p0_sub_284 : DagTree := DagTree.split p0_ent_282 69816075923 p0_ent_283

private noncomputable def p0_ent_285 : DagTree :=
  DagTree.entry 1852170 2109637 69814223888 []

private noncomputable def p0_ent_286 : DagTree :=
  DagTree.entry 1852939 2109908 69814224928 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_287 : DagTree :=
  DagTree.entry 1855626 2105685 69814223392 [(1, .toTable 1), (2, .toTable 4), (3, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p0_sub_288 : DagTree := DagTree.split p0_ent_286 69816077867 p0_ent_287

private noncomputable def p0_sub_289 : DagTree := DagTree.split p0_ent_285 69816076058 p0_sub_288

private noncomputable def p0_sub_290 : DagTree := DagTree.split p0_sub_284 69816076038 p0_sub_289

private noncomputable def p0_sub_291 : DagTree := DagTree.split p0_sub_281 69816075803 p0_sub_290

noncomputable def p0_chunk_292 : DagTree := p0_sub_291

noncomputable def p0_node_293 : DagTree := DagTree.split p0_chunk_274 69816075066 p0_chunk_292

noncomputable def p0_node_294 : DagTree := DagTree.split p0_node_256 69816074474 p0_node_293

noncomputable def p0_node_295 : DagTree := DagTree.split p0_node_219 69816041914 p0_node_294

noncomputable def p0_node_296 : DagTree := DagTree.split p0_node_146 69816034154 p0_node_295

private noncomputable def p0_ent_297 : DagTree :=
  DagTree.entry 1855755 2107092 69814224928 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632971, opp0 := 6301396, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18632971, opp0 := 6301396, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6050059, opp0 := 18884308, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6050059, opp0 := 18884308, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6050059, opp0 := 1075848916, next0 := 70892161056, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6050059, opp0 := 1075848916, next0 := 70892161056, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6050059, opp0 := 68721583828, next0 := 138537895968, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6050059, opp0 := 68721583828, next0 := 138537895968, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_298 : DagTree :=
  DagTree.entry 1856650 2106197 69814224928 [(2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_sub_299 : DagTree := DagTree.split p0_ent_297 69816080683 p0_ent_298

private noncomputable def p0_ent_300 : DagTree :=
  DagTree.entry 1851393 2142208 69814255682 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_301 : DagTree :=
  DagTree.entry 1851397 2142210 69814255688 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_302 : DagTree := DagTree.split p0_ent_300 69816107075 p0_ent_301

private noncomputable def p0_sub_303 : DagTree := DagTree.split p0_sub_299 69816081578 p0_sub_302

private noncomputable def p0_ent_304 : DagTree :=
  DagTree.entry 1851398 2142209 69814255688 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_ent_305 : DagTree :=
  DagTree.entry 1851413 2142218 69814255712 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_306 : DagTree := DagTree.split p0_ent_304 69816107086 p0_ent_305

private noncomputable def p0_ent_307 : DagTree :=
  DagTree.entry 1851414 2142217 69814255712 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_308 : DagTree :=
  DagTree.entry 1851395 2142272 69814255748 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_sub_309 : DagTree := DagTree.split p0_ent_307 69816107126 p0_ent_308

private noncomputable def p0_sub_310 : DagTree := DagTree.split p0_sub_306 69816107125 p0_sub_309

private noncomputable def p0_sub_311 : DagTree := DagTree.split p0_sub_303 69816107085 p0_sub_310

noncomputable def p0_chunk_312 : DagTree := p0_sub_311

private noncomputable def p0_ent_313 : DagTree :=
  DagTree.entry 1851403 2142276 69814255760 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_314 : DagTree :=
  DagTree.entry 1851405 2142274 69814255760 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_sub_315 : DagTree := DagTree.split p0_ent_313 69816107163 p0_ent_314

private noncomputable def p0_ent_316 : DagTree :=
  DagTree.entry 1851406 2142273 69814255760 [(0, .toTable 1)]

private noncomputable def p0_ent_317 : DagTree :=
  DagTree.entry 1851399 2142400 69814255880 []

private noncomputable def p0_sub_318 : DagTree := DagTree.split p0_ent_316 69816107166 p0_ent_317

private noncomputable def p0_sub_319 : DagTree := DagTree.split p0_sub_315 69816107165 p0_sub_318

private noncomputable def p0_ent_320 : DagTree :=
  DagTree.entry 1851531 2142292 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_321 : DagTree :=
  DagTree.entry 1851534 2142289 69814255904 [(1, .toTable 1)]

private noncomputable def p0_sub_322 : DagTree := DagTree.split p0_ent_320 69816107435 p0_ent_321

private noncomputable def p0_ent_323 : DagTree :=
  DagTree.entry 1851541 2142282 69814255904 []

private noncomputable def p0_ent_324 : DagTree :=
  DagTree.entry 1851542 2142281 69814255904 []

private noncomputable def p0_ent_325 : DagTree :=
  DagTree.entry 1851594 2142229 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_326 : DagTree := DagTree.split p0_ent_324 69816107446 p0_ent_325

private noncomputable def p0_sub_327 : DagTree := DagTree.split p0_ent_323 69816107445 p0_sub_326

private noncomputable def p0_sub_328 : DagTree := DagTree.split p0_sub_322 69816107438 p0_sub_327

private noncomputable def p0_sub_329 : DagTree := DagTree.split p0_sub_319 69816107279 p0_sub_328

noncomputable def p0_chunk_330 : DagTree := p0_sub_329

noncomputable def p0_node_331 : DagTree := DagTree.split p0_chunk_312 69816107143 p0_chunk_330

private noncomputable def p0_ent_332 : DagTree :=
  DagTree.entry 1851659 2142404 69814256144 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p0_ent_333 : DagTree :=
  DagTree.entry 1851675 2142916 69814256672 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_334 : DagTree := DagTree.split p0_ent_332 69816107803 p0_ent_333

private noncomputable def p0_ent_335 : DagTree :=
  DagTree.entry 1852043 2142548 69814256672 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_336 : DagTree :=
  DagTree.entry 1852046 2142545 69814256672 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_337 : DagTree := DagTree.split p0_ent_335 69816108715 p0_ent_336

private noncomputable def p0_sub_338 : DagTree := DagTree.split p0_sub_334 69816108347 p0_sub_337

private noncomputable def p0_ent_339 : DagTree :=
  DagTree.entry 1852106 2142485 69814256672 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_340 : DagTree :=
  DagTree.entry 1867779 2125888 69814255748 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_sub_341 : DagTree := DagTree.split p0_ent_339 69816108778 p0_ent_340

private noncomputable def p0_ent_342 : DagTree :=
  DagTree.entry 1867787 2125892 69814255760 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_343 : DagTree :=
  DagTree.entry 1867789 2125890 69814255760 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_344 : DagTree :=
  DagTree.entry 1867783 2126016 69814255880 [(0, .toTable 1)]

private noncomputable def p0_sub_345 : DagTree := DagTree.split p0_ent_343 69816123549 p0_ent_344

private noncomputable def p0_sub_346 : DagTree := DagTree.split p0_ent_342 69816123547 p0_sub_345

private noncomputable def p0_sub_347 : DagTree := DagTree.split p0_sub_341 69816123527 p0_sub_346

private noncomputable def p0_sub_348 : DagTree := DagTree.split p0_sub_338 69816108718 p0_sub_347

noncomputable def p0_chunk_349 : DagTree := p0_sub_348

private noncomputable def p0_ent_350 : DagTree :=
  DagTree.entry 1867799 2126024 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_351 : DagTree :=
  DagTree.entry 1867803 2126020 69814255904 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_352 : DagTree := DagTree.split p0_ent_350 69816123703 p0_ent_351

private noncomputable def p0_ent_353 : DagTree :=
  DagTree.entry 1867805 2126018 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_354 : DagTree :=
  DagTree.entry 1867915 2125908 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_355 : DagTree := DagTree.split p0_ent_353 69816123709 p0_ent_354

private noncomputable def p0_sub_356 : DagTree := DagTree.split p0_sub_352 69816123707 p0_sub_355

private noncomputable def p0_ent_357 : DagTree :=
  DagTree.entry 1867917 2125906 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_358 : DagTree :=
  DagTree.entry 1867925 2125898 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_359 : DagTree := DagTree.split p0_ent_357 69816123821 p0_ent_358

private noncomputable def p0_ent_360 : DagTree :=
  DagTree.entry 1867926 2125897 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_361 : DagTree :=
  DagTree.entry 1867930 2125893 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_362 : DagTree :=
  DagTree.entry 1868035 2126016 69814256132 [(3, .toTable 0)]

private noncomputable def p0_sub_363 : DagTree := DagTree.split p0_ent_361 69816123834 p0_ent_362

private noncomputable def p0_sub_364 : DagTree := DagTree.split p0_ent_360 69816123830 p0_sub_363

private noncomputable def p0_sub_365 : DagTree := DagTree.split p0_sub_359 69816123829 p0_sub_364

private noncomputable def p0_sub_366 : DagTree := DagTree.split p0_sub_356 69816123819 p0_sub_365

noncomputable def p0_chunk_367 : DagTree := p0_sub_366

noncomputable def p0_node_368 : DagTree := DagTree.split p0_chunk_349 69816123663 p0_chunk_367

noncomputable def p0_node_369 : DagTree := DagTree.split p0_node_331 69816107498 p0_node_368

private noncomputable def p0_ent_370 : DagTree :=
  DagTree.entry 1868039 2126024 69814256144 [(3, .toTable 0)]

private noncomputable def p0_ent_371 : DagTree :=
  DagTree.entry 1868043 2126020 69814256144 [(3, .toTable 0)]

private noncomputable def p0_sub_372 : DagTree := DagTree.split p0_ent_370 69816124183 p0_ent_371

private noncomputable def p0_ent_373 : DagTree :=
  DagTree.entry 1868311 2126280 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_374 : DagTree :=
  DagTree.entry 1868315 2126276 69814256672 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_375 : DagTree := DagTree.split p0_ent_373 69816124983 p0_ent_374

private noncomputable def p0_sub_376 : DagTree := DagTree.split p0_sub_372 69816124187 p0_sub_375

private noncomputable def p0_ent_377 : DagTree :=
  DagTree.entry 1868317 2126274 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_378 : DagTree :=
  DagTree.entry 1868427 2126164 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_379 : DagTree := DagTree.split p0_ent_377 69816124989 p0_ent_378

private noncomputable def p0_ent_380 : DagTree :=
  DagTree.entry 1868429 2126162 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_381 : DagTree :=
  DagTree.entry 1868437 2126154 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_382 : DagTree :=
  DagTree.entry 1868438 2126153 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_383 : DagTree := DagTree.split p0_ent_381 69816125109 p0_ent_382

private noncomputable def p0_sub_384 : DagTree := DagTree.split p0_ent_380 69816125101 p0_sub_383

private noncomputable def p0_sub_385 : DagTree := DagTree.split p0_sub_379 69816125099 p0_sub_384

private noncomputable def p0_sub_386 : DagTree := DagTree.split p0_sub_376 69816124987 p0_sub_385

noncomputable def p0_chunk_387 : DagTree := p0_sub_386

private noncomputable def p0_ent_388 : DagTree :=
  DagTree.entry 1868442 2126149 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_389 : DagTree :=
  DagTree.entry 1876243 2118348 69814256672 [(3, .toTable 4)]

private noncomputable def p0_sub_390 : DagTree := DagTree.split p0_ent_388 69816125114 p0_ent_389

private noncomputable def p0_ent_391 : DagTree :=
  DagTree.entry 1884162 2109505 69814255748 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_392 : DagTree :=
  DagTree.entry 1884170 2109509 69814255760 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_sub_393 : DagTree := DagTree.split p0_ent_391 69816139910 p0_ent_392

private noncomputable def p0_sub_394 : DagTree := DagTree.split p0_sub_390 69816132915 p0_sub_393

private noncomputable def p0_ent_395 : DagTree :=
  DagTree.entry 1884186 2109637 69814255904 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p0_ent_396 : DagTree :=
  DagTree.entry 1884291 2109532 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_397 : DagTree := DagTree.split p0_ent_395 69816140090 p0_ent_396

private noncomputable def p0_ent_398 : DagTree :=
  DagTree.entry 1884298 2109525 69814255904 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_399 : DagTree :=
  DagTree.entry 1884418 2109633 69814256132 []

private noncomputable def p0_ent_400 : DagTree :=
  DagTree.entry 1884309 2110282 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_401 : DagTree := DagTree.split p0_ent_399 69816140550 p0_ent_400

private noncomputable def p0_sub_402 : DagTree := DagTree.split p0_ent_398 69816140202 p0_sub_401

private noncomputable def p0_sub_403 : DagTree := DagTree.split p0_sub_397 69816140195 p0_sub_402

private noncomputable def p0_sub_404 : DagTree := DagTree.split p0_sub_394 69816139930 p0_sub_403

noncomputable def p0_chunk_405 : DagTree := p0_sub_404

noncomputable def p0_node_406 : DagTree := DagTree.split p0_chunk_387 69816125110 p0_chunk_405

private noncomputable def p0_ent_407 : DagTree :=
  DagTree.entry 1884310 2110281 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_408 : DagTree :=
  DagTree.entry 1884314 2110277 69814256672 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_409 : DagTree := DagTree.split p0_ent_407 69816140982 p0_ent_408

private noncomputable def p0_ent_410 : DagTree :=
  DagTree.entry 1884435 2110156 69814256672 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_411 : DagTree :=
  DagTree.entry 1884803 2109788 69814256672 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_412 : DagTree := DagTree.split p0_ent_410 69816141107 p0_ent_411

private noncomputable def p0_sub_413 : DagTree := DagTree.split p0_sub_409 69816140986 p0_sub_412

private noncomputable def p0_ent_414 : DagTree :=
  DagTree.entry 1884810 2109781 69814256672 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_415 : DagTree :=
  DagTree.entry 1851395 2207744 69814321220 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_416 : DagTree := DagTree.split p0_ent_414 69816141482 p0_ent_415

private noncomputable def p0_ent_417 : DagTree :=
  DagTree.entry 1851403 2207748 69814321232 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_418 : DagTree :=
  DagTree.entry 1851405 2207746 69814321232 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_419 : DagTree :=
  DagTree.entry 1851406 2207745 69814321232 [(0, .toTable 1)]

private noncomputable def p0_sub_420 : DagTree := DagTree.split p0_ent_418 69816172637 p0_ent_419

private noncomputable def p0_sub_421 : DagTree := DagTree.split p0_ent_417 69816172635 p0_sub_420

private noncomputable def p0_sub_422 : DagTree := DagTree.split p0_sub_416 69816172615 p0_sub_421

private noncomputable def p0_sub_423 : DagTree := DagTree.split p0_sub_413 69816141475 p0_sub_422

noncomputable def p0_chunk_424 : DagTree := p0_sub_423

private noncomputable def p0_ent_425 : DagTree :=
  DagTree.entry 1851399 2207808 69814321288 [(0, .toTable 0)]

private noncomputable def p0_ent_426 : DagTree :=
  DagTree.entry 1851415 2207816 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1075949640, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1075949640, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_427 : DagTree := DagTree.split p0_ent_425 69816172687 p0_ent_426

private noncomputable def p0_ent_428 : DagTree :=
  DagTree.entry 1851419 2207812 69814321312 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1075949636, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1075949636, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_ent_429 : DagTree :=
  DagTree.entry 1851421 2207810 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1075949634, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1075949634, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_430 : DagTree := DagTree.split p0_ent_428 69816172731 p0_ent_429

private noncomputable def p0_sub_431 : DagTree := DagTree.split p0_sub_427 69816172727 p0_sub_430

private noncomputable def p0_ent_432 : DagTree :=
  DagTree.entry 1851467 2207764 69814321312 [(1, .toTable 1), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1075949588, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1075949588, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_ent_433 : DagTree :=
  DagTree.entry 1851469 2207762 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328205, opp0 := 6402066, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328205, opp0 := 6402066, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1075949586, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1075949586, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045773, opp0 := 68721684498, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045773, opp0 := 68721684498, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_434 : DagTree := DagTree.split p0_ent_432 69816172779 p0_ent_433

private noncomputable def p0_ent_435 : DagTree :=
  DagTree.entry 1851470 2207761 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328206, opp0 := 6402065, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328206, opp0 := 6402065, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628686, opp0 := 1075949585, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628686, opp0 := 1075949585, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045774, opp0 := 68721684497, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045774, opp0 := 68721684497, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_436 : DagTree :=
  DagTree.entry 1851477 2207754 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328213, opp0 := 6402058, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328213, opp0 := 6402058, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1075949578, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1075949578, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045781, opp0 := 68721684490, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045781, opp0 := 68721684490, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_437 : DagTree :=
  DagTree.entry 1851478 2207753 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328214, opp0 := 6402057, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328214, opp0 := 6402057, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628694, opp0 := 1075949577, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18628694, opp0 := 1075949577, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045782, opp0 := 68721684489, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045782, opp0 := 68721684489, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_438 : DagTree := DagTree.split p0_ent_436 69816172789 p0_ent_437

private noncomputable def p0_sub_439 : DagTree := DagTree.split p0_ent_435 69816172782 p0_sub_438

private noncomputable def p0_sub_440 : DagTree := DagTree.split p0_sub_434 69816172781 p0_sub_439

private noncomputable def p0_sub_441 : DagTree := DagTree.split p0_sub_431 69816172733 p0_sub_440

noncomputable def p0_chunk_442 : DagTree := p0_sub_441

noncomputable def p0_node_443 : DagTree := DagTree.split p0_chunk_424 69816172638 p0_chunk_442

noncomputable def p0_node_444 : DagTree := DagTree.split p0_node_406 69816140981 p0_node_443

noncomputable def p0_node_445 : DagTree := DagTree.split p0_node_369 69816124167 p0_node_444

private noncomputable def p0_ent_446 : DagTree :=
  DagTree.entry 1851675 2207940 69814321696 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_447 : DagTree :=
  DagTree.entry 1851723 2207892 69814321696 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046027, opp0 := 18985108, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6046027, opp0 := 18985108, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046027, opp0 := 1075949716, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6046027, opp0 := 1075949716, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046027, opp0 := 68721684628, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6046027, opp0 := 68721684628, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_448 : DagTree := DagTree.split p0_ent_446 69816173371 p0_ent_447

private noncomputable def p0_ent_449 : DagTree :=
  DagTree.entry 1851787 2207828 69814321696 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629003, opp0 := 6402132, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18629003, opp0 := 6402132, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046091, opp0 := 18985044, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6046091, opp0 := 18985044, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046091, opp0 := 1075949652, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6046091, opp0 := 1075949652, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046091, opp0 := 68721684564, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6046091, opp0 := 68721684564, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_450 : DagTree :=
  DagTree.entry 1851850 2207765 69814321696 [(1, .toTable 1)]

private noncomputable def p0_sub_451 : DagTree := DagTree.split p0_ent_449 69816173483 p0_ent_450

private noncomputable def p0_sub_452 : DagTree := DagTree.split p0_sub_448 69816173419 p0_sub_451

private noncomputable def p0_ent_453 : DagTree :=
  DagTree.entry 1852747 2208404 69814323232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629963, opp0 := 6402708, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18629963, opp0 := 6402708, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047051, opp0 := 18985620, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6047051, opp0 := 18985620, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047051, opp0 := 1075950228, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047051, opp0 := 1075950228, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047051, opp0 := 68721685140, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047051, opp0 := 68721685140, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_454 : DagTree :=
  DagTree.entry 1852811 2208340 69814323232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18630027, opp0 := 6402644, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18630027, opp0 := 6402644, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047115, opp0 := 18985556, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6047115, opp0 := 18985556, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047115, opp0 := 1075950164, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047115, opp0 := 1075950164, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047115, opp0 := 68721685076, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047115, opp0 := 68721685076, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_455 : DagTree := DagTree.split p0_ent_453 69816175979 p0_ent_454

private noncomputable def p0_ent_456 : DagTree :=
  DagTree.entry 1852874 2208277 69814323232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18630090, opp0 := 6402581, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18630090, opp0 := 6402581, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047178, opp0 := 18985493, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6047178, opp0 := 18985493, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047178, opp0 := 1075950101, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6047178, opp0 := 1075950101, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047178, opp0 := 68721685013, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047178, opp0 := 68721685013, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_457 : DagTree :=
  DagTree.entry 1867783 2191424 69814321288 [(0, .toTable 0)]

private noncomputable def p0_sub_458 : DagTree := DagTree.split p0_ent_456 69816176106 p0_ent_457

private noncomputable def p0_sub_459 : DagTree := DagTree.split p0_sub_455 69816176043 p0_sub_458

private noncomputable def p0_sub_460 : DagTree := DagTree.split p0_sub_452 69816173546 p0_sub_459

noncomputable def p0_chunk_461 : DagTree := p0_sub_460

private noncomputable def p0_ent_462 : DagTree :=
  DagTree.entry 1867799 2191432 69814321312 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609623, opp0 := 6385736, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609623, opp0 := 6385736, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062103, opp0 := 18968648, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062103, opp0 := 18968648, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_463 : DagTree :=
  DagTree.entry 1867803 2191428 69814321312 [(1, .toTable 3), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609627, opp0 := 6385732, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609627, opp0 := 6385732, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062107, opp0 := 18968644, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062107, opp0 := 18968644, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_464 : DagTree := DagTree.split p0_ent_462 69816189111 p0_ent_463

private noncomputable def p0_ent_465 : DagTree :=
  DagTree.entry 1867805 2191426 69814321312 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609629, opp0 := 6385730, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609629, opp0 := 6385730, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062109, opp0 := 18968642, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062109, opp0 := 18968642, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_466 : DagTree :=
  DagTree.entry 1868055 2191560 69814321696 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609879, opp0 := 6385864, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609879, opp0 := 6385864, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_467 : DagTree := DagTree.split p0_ent_465 69816189117 p0_ent_466

private noncomputable def p0_sub_468 : DagTree := DagTree.split p0_sub_464 69816189115 p0_sub_467

private noncomputable def p0_ent_469 : DagTree :=
  DagTree.entry 1868061 2191554 69814321696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609885, opp0 := 6385858, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609885, opp0 := 6385858, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062365, opp0 := 18968770, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062365, opp0 := 18968770, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_470 : DagTree :=
  DagTree.entry 1868171 2191444 69814321696 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609995, opp0 := 6385748, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609995, opp0 := 6385748, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_471 : DagTree := DagTree.split p0_ent_469 69816189757 p0_ent_470

private noncomputable def p0_ent_472 : DagTree :=
  DagTree.entry 1868173 2191442 69814321696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609997, opp0 := 6385746, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609997, opp0 := 6385746, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062477, opp0 := 18968658, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062477, opp0 := 18968658, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_ent_473 : DagTree :=
  DagTree.entry 1868181 2191434 69814321696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610005, opp0 := 6385738, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610005, opp0 := 6385738, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062485, opp0 := 18968650, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062485, opp0 := 18968650, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_474 : DagTree :=
  DagTree.entry 1868182 2191433 69814321696 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610006, opp0 := 6385737, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610006, opp0 := 6385737, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_475 : DagTree := DagTree.split p0_ent_473 69816189877 p0_ent_474

private noncomputable def p0_sub_476 : DagTree := DagTree.split p0_ent_472 69816189869 p0_sub_475

private noncomputable def p0_sub_477 : DagTree := DagTree.split p0_sub_471 69816189867 p0_sub_476

private noncomputable def p0_sub_478 : DagTree := DagTree.split p0_sub_468 69816189751 p0_sub_477

noncomputable def p0_chunk_479 : DagTree := p0_sub_478

noncomputable def p0_node_480 : DagTree := DagTree.split p0_chunk_461 69816189071 p0_chunk_479

private noncomputable def p0_ent_481 : DagTree :=
  DagTree.entry 1868186 2191429 69814321696 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610010, opp0 := 6385733, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610010, opp0 := 6385733, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_482 : DagTree :=
  DagTree.entry 1869085 2192066 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610909, opp0 := 6386370, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610909, opp0 := 6386370, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063389, opp0 := 1075933890, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063389, opp0 := 1075933890, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063389, opp0 := 68721668802, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063389, opp0 := 68721668802, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_483 : DagTree := DagTree.split p0_ent_481 69816189882 p0_ent_482

private noncomputable def p0_ent_484 : DagTree :=
  DagTree.entry 1869197 2191954 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611021, opp0 := 6386258, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611021, opp0 := 6386258, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063501, opp0 := 1075933778, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063501, opp0 := 1075933778, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063501, opp0 := 68721668690, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063501, opp0 := 68721668690, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_485 : DagTree :=
  DagTree.entry 1869205 2191946 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611029, opp0 := 6386250, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611029, opp0 := 6386250, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063509, opp0 := 1075933770, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063509, opp0 := 1075933770, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063509, opp0 := 68721668682, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063509, opp0 := 68721668682, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_486 : DagTree := DagTree.split p0_ent_484 69816192429 p0_ent_485

private noncomputable def p0_sub_487 : DagTree := DagTree.split p0_sub_483 69816192317 p0_sub_486

private noncomputable def p0_ent_488 : DagTree :=
  DagTree.entry 1869335 2191816 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611159, opp0 := 6386120, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611159, opp0 := 6386120, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063639, opp0 := 1075933640, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063639, opp0 := 1075933640, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063639, opp0 := 68721668552, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063639, opp0 := 68721668552, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_489 : DagTree :=
  DagTree.entry 1869341 2191810 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611165, opp0 := 6386114, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611165, opp0 := 6386114, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063645, opp0 := 1075933634, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063645, opp0 := 1075933634, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063645, opp0 := 68721668546, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063645, opp0 := 68721668546, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_490 : DagTree := DagTree.split p0_ent_488 69816192567 p0_ent_489

private noncomputable def p0_ent_491 : DagTree :=
  DagTree.entry 1869451 2191700 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611275, opp0 := 6386004, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611275, opp0 := 6386004, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063755, opp0 := 1075933524, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063755, opp0 := 1075933524, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063755, opp0 := 68721668436, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063755, opp0 := 68721668436, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_492 : DagTree :=
  DagTree.entry 1869453 2191698 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611277, opp0 := 6386002, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611277, opp0 := 6386002, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063757, opp0 := 1075933522, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063757, opp0 := 1075933522, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063757, opp0 := 68721668434, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063757, opp0 := 68721668434, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_493 : DagTree :=
  DagTree.entry 1869461 2191690 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611285, opp0 := 6385994, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611285, opp0 := 6385994, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063765, opp0 := 1075933514, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063765, opp0 := 1075933514, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063765, opp0 := 68721668426, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063765, opp0 := 68721668426, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_494 : DagTree := DagTree.split p0_ent_492 69816192685 p0_ent_493

private noncomputable def p0_sub_495 : DagTree := DagTree.split p0_ent_491 69816192683 p0_sub_494

private noncomputable def p0_sub_496 : DagTree := DagTree.split p0_sub_490 69816192573 p0_sub_495

private noncomputable def p0_sub_497 : DagTree := DagTree.split p0_sub_487 69816192437 p0_sub_496

noncomputable def p0_chunk_498 : DagTree := p0_sub_497

private noncomputable def p0_ent_499 : DagTree :=
  DagTree.entry 1869462 2191689 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611286, opp0 := 6385993, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611286, opp0 := 6385993, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063766, opp0 := 1075933513, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063766, opp0 := 1075933513, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063766, opp0 := 68721668425, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063766, opp0 := 68721668425, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_500 : DagTree :=
  DagTree.entry 1869466 2191685 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611290, opp0 := 6385989, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611290, opp0 := 6385989, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063770, opp0 := 1075933509, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063770, opp0 := 1075933509, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063770, opp0 := 68721668421, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063770, opp0 := 68721668421, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_501 : DagTree := DagTree.split p0_ent_499 69816192694 p0_ent_500

private noncomputable def p0_ent_502 : DagTree :=
  DagTree.entry 1884166 2175041 69814321288 [(0, .toTable 0), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078470, opp0 := 18952257, next0 := 69835292808, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6078470, opp0 := 18952257, next0 := 69835292808, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1075916865, next0 := 70904840328, footprint := 72, threats := ⟨206159216640, 532609, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1075916865, next0 := 70904840328, footprint := 55, threats := ⟨3271569603, 7722846, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078470, opp0 := 68721651777, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078470, opp0 := 68721651777, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_503 : DagTree :=
  DagTree.entry 1884182 2175049 69814321312 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078486, opp0 := 18952265, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6078486, opp0 := 18952265, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1075916873, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532609, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1075916873, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722846, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078486, opp0 := 68721651785, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078486, opp0 := 68721651785, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_504 : DagTree := DagTree.split p0_ent_502 69816205454 p0_ent_503

private noncomputable def p0_sub_505 : DagTree := DagTree.split p0_sub_501 69816192698 p0_sub_504

private noncomputable def p0_ent_506 : DagTree :=
  DagTree.entry 1884186 2175045 69814321312 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078490, opp0 := 18952261, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6078490, opp0 := 18952261, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1075916869, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532609, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1075916869, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722846, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078490, opp0 := 68721651781, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078490, opp0 := 68721651781, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_507 : DagTree :=
  DagTree.entry 1884547 2175068 69814321696 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661763, opp0 := 6369372, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18661763, opp0 := 6369372, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_508 : DagTree := DagTree.split p0_ent_506 69816205498 p0_ent_507

private noncomputable def p0_ent_509 : DagTree :=
  DagTree.entry 1884554 2175061 69814321696 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661770, opp0 := 6369365, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18661770, opp0 := 6369365, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_510 : DagTree :=
  DagTree.entry 1885333 2175818 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627157, opp0 := 6370122, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627157, opp0 := 6370122, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079637, opp0 := 1075917642, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6079637, opp0 := 1075917642, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079637, opp0 := 68721652554, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079637, opp0 := 68721652554, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_511 : DagTree :=
  DagTree.entry 1885334 2175817 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627158, opp0 := 6370121, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627158, opp0 := 6370121, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079638, opp0 := 1075917641, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6079638, opp0 := 1075917641, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079638, opp0 := 68721652553, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079638, opp0 := 68721652553, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_512 : DagTree := DagTree.split p0_ent_510 69816208565 p0_ent_511

private noncomputable def p0_sub_513 : DagTree := DagTree.split p0_ent_509 69816206250 p0_sub_512

private noncomputable def p0_sub_514 : DagTree := DagTree.split p0_sub_508 69816206243 p0_sub_513

private noncomputable def p0_sub_515 : DagTree := DagTree.split p0_sub_505 69816205494 p0_sub_514

noncomputable def p0_chunk_516 : DagTree := p0_sub_515

noncomputable def p0_node_517 : DagTree := DagTree.split p0_chunk_498 69816192693 p0_chunk_516

noncomputable def p0_node_518 : DagTree := DagTree.split p0_node_480 69816189878 p0_node_517

private noncomputable def p0_ent_519 : DagTree :=
  DagTree.entry 1885338 2175813 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627162, opp0 := 6370117, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627162, opp0 := 6370117, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079642, opp0 := 1075917637, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6079642, opp0 := 1075917637, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079642, opp0 := 68721652549, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079642, opp0 := 68721652549, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_520 : DagTree :=
  DagTree.entry 1916941 2142290 69814321312 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721393677, opp0 := 6336594, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721393677, opp0 := 6336594, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18694157, opp0 := 1075884114, next0 := 70904840352, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18694157, opp0 := 1075884114, next0 := 70904840352, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6111245, opp0 := 68721619026, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6111245, opp0 := 68721619026, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_521 : DagTree := DagTree.split p0_ent_519 69816208570 p0_ent_520

private noncomputable def p0_ent_522 : DagTree :=
  DagTree.entry 1921291 2139860 69814323232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18698507, opp0 := 6334164, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18698507, opp0 := 6334164, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6115595, opp0 := 18917076, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 6115595, opp0 := 18917076, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6115595, opp0 := 1075881684, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6115595, opp0 := 1075881684, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6115595, opp0 := 68721616596, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6115595, opp0 := 68721616596, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_523 : DagTree :=
  DagTree.entry 1933847 2127304 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675671, opp0 := 6321608, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675671, opp0 := 6321608, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128151, opp0 := 18904520, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128151, opp0 := 18904520, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_sub_524 : DagTree := DagTree.split p0_ent_522 69816244523 p0_ent_523

private noncomputable def p0_sub_525 : DagTree := DagTree.split p0_sub_521 69816238253 p0_sub_524

private noncomputable def p0_ent_526 : DagTree :=
  DagTree.entry 1933851 2127300 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675675, opp0 := 6321604, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675675, opp0 := 6321604, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128155, opp0 := 18904516, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128155, opp0 := 18904516, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_ent_527 : DagTree :=
  DagTree.entry 1933853 2127298 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675677, opp0 := 6321602, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675677, opp0 := 6321602, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128157, opp0 := 18904514, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128157, opp0 := 18904514, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_sub_528 : DagTree := DagTree.split p0_ent_526 69816257083 p0_ent_527

private noncomputable def p0_ent_529 : DagTree :=
  DagTree.entry 1933963 2127188 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675787, opp0 := 6321492, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675787, opp0 := 6321492, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128267, opp0 := 18904404, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128267, opp0 := 18904404, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_ent_530 : DagTree :=
  DagTree.entry 1933965 2127186 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675789, opp0 := 6321490, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675789, opp0 := 6321490, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128269, opp0 := 18904402, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128269, opp0 := 18904402, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_ent_531 : DagTree :=
  DagTree.entry 1933973 2127178 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675797, opp0 := 6321482, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675797, opp0 := 6321482, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128277, opp0 := 18904394, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128277, opp0 := 18904394, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_sub_532 : DagTree := DagTree.split p0_ent_530 69816257197 p0_ent_531

private noncomputable def p0_sub_533 : DagTree := DagTree.split p0_ent_529 69816257195 p0_sub_532

private noncomputable def p0_sub_534 : DagTree := DagTree.split p0_sub_528 69816257085 p0_sub_533

private noncomputable def p0_sub_535 : DagTree := DagTree.split p0_sub_525 69816257079 p0_sub_534

noncomputable def p0_chunk_536 : DagTree := p0_sub_535

private noncomputable def p0_ent_537 : DagTree :=
  DagTree.entry 1933974 2127177 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675798, opp0 := 6321481, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675798, opp0 := 6321481, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128278, opp0 := 18904393, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128278, opp0 := 18904393, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_ent_538 : DagTree :=
  DagTree.entry 1933978 2127173 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075675802, opp0 := 6321477, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075675802, opp0 := 6321477, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6128282, opp0 := 18904389, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6128282, opp0 := 18904389, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 3)]

private noncomputable def p0_sub_539 : DagTree := DagTree.split p0_ent_537 69816257206 p0_ent_538

private noncomputable def p0_ent_540 : DagTree :=
  DagTree.entry 1949845 2111306 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075691669, opp0 := 6305610, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075691669, opp0 := 6305610, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144149, opp0 := 18888522, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6144149, opp0 := 18888522, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18727061, opp0 := 1075853130, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 532480, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18727061, opp0 := 1075853130, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7722975, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144149, opp0 := 68721588042, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6144149, opp0 := 68721588042, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_541 : DagTree :=
  DagTree.entry 1949846 2111305 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075691670, opp0 := 6305609, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075691670, opp0 := 6305609, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144150, opp0 := 18888521, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6144150, opp0 := 18888521, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18727062, opp0 := 1075853129, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 532481, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18727062, opp0 := 1075853129, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7722974, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144150, opp0 := 68721588041, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6144150, opp0 := 68721588041, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_542 : DagTree := DagTree.split p0_ent_540 69816273077 p0_ent_541

private noncomputable def p0_sub_543 : DagTree := DagTree.split p0_sub_539 69816257210 p0_sub_542

private noncomputable def p0_ent_544 : DagTree :=
  DagTree.entry 1949850 2111301 69814323232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075691674, opp0 := 6305605, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075691674, opp0 := 6305605, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144154, opp0 := 18888517, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6144154, opp0 := 18888517, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18727066, opp0 := 1075853125, next0 := 70904842272, footprint := 72, threats := ⟨206159216640, 532481, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 18727066, opp0 := 1075853125, next0 := 70904842272, footprint := 55, threats := ⟨3271569603, 7722974, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144154, opp0 := 68721588037, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6144154, opp0 := 68721588037, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_545 : DagTree :=
  DagTree.entry 2891776 1069056 69814222913 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toMirror 5), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p0_sub_546 : DagTree := DagTree.split p0_ent_544 69816273082 p0_ent_545

private noncomputable def p0_ent_547 : DagTree :=
  DagTree.entry 3416064 544768 69814222913 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 4), (3, .toMirror 6), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p0_ent_548 : DagTree :=
  DagTree.entry 811072 7344128 69818417281 [(0, .toTable 2), (1, .toTable 2), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_ent_549 : DagTree :=
  DagTree.entry 811840 7344257 69818418178 [(4, .toTable 2)]

private noncomputable def p0_sub_550 : DagTree := DagTree.split p0_ent_548 69819228353 p0_ent_549

private noncomputable def p0_sub_551 : DagTree := DagTree.split p0_ent_547 69817638977 p0_sub_550

private noncomputable def p0_sub_552 : DagTree := DagTree.split p0_sub_546 69817114689 p0_sub_551

private noncomputable def p0_sub_553 : DagTree := DagTree.split p0_sub_543 69816273078 p0_sub_552

noncomputable def p0_chunk_554 : DagTree := p0_sub_553

noncomputable def p0_node_555 : DagTree := DagTree.split p0_chunk_536 69816257205 p0_chunk_554

private noncomputable def p0_ent_556 : DagTree :=
  DagTree.entry 811840 7377024 69818450945 [(4, .toTable 4)]

private noncomputable def p0_ent_557 : DagTree :=
  DagTree.entry 843840 7344129 69818450050 [(2, .toTable 1)]

private noncomputable def p0_sub_558 : DagTree := DagTree.split p0_ent_556 69819262785 p0_ent_557

private noncomputable def p0_ent_559 : DagTree :=
  DagTree.entry 843840 7344256 69818450177 [(2, .toTable 4)]

private noncomputable def p0_ent_560 : DagTree :=
  DagTree.entry 843968 7409665 69818515714 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_sub_561 : DagTree := DagTree.split p0_ent_559 69819294017 p0_ent_560

private noncomputable def p0_sub_562 : DagTree := DagTree.split p0_sub_558 69819293890 p0_sub_561

private noncomputable def p0_ent_563 : DagTree :=
  DagTree.entry 1314880 6815744 69818392705 []

private noncomputable def p0_ent_564 : DagTree :=
  DagTree.entry 1835014 6291521 69818388616 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p0_sub_565 : DagTree := DagTree.split p0_ent_563 69819707585 p0_ent_564

private noncomputable def p0_ent_566 : DagTree :=
  DagTree.entry 1835030 6291529 69818388640 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_ent_567 : DagTree :=
  DagTree.entry 1835034 6291525 69818388640 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p0_ent_568 : DagTree :=
  DagTree.entry 1835022 6291649 69818388752 [(0, .toTable 1)]

private noncomputable def p0_sub_569 : DagTree := DagTree.split p0_ent_567 69820223674 p0_ent_568

private noncomputable def p0_sub_570 : DagTree := DagTree.split p0_ent_566 69820223670 p0_sub_569

private noncomputable def p0_sub_571 : DagTree := DagTree.split p0_sub_565 69820223630 p0_sub_570

private noncomputable def p0_sub_572 : DagTree := DagTree.split p0_sub_562 69819359682 p0_sub_571

noncomputable def p0_chunk_573 : DagTree := p0_sub_572

private noncomputable def p0_ent_574 : DagTree :=
  DagTree.entry 1835265 6291648 69818388994 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_ent_575 : DagTree :=
  DagTree.entry 1835269 6291650 69818389000 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_sub_576 : DagTree := DagTree.split p0_ent_574 69820224259 p0_ent_575

private noncomputable def p0_ent_577 : DagTree :=
  DagTree.entry 1835278 6291665 69818389024 [(1, .toTable 1), (4, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312014, opp0 := 1080033489, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312014, opp0 := 1080033489, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_578 : DagTree :=
  DagTree.entry 1835285 6291658 69818389024 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_579 : DagTree := DagTree.split p0_ent_577 69820224302 p0_ent_578

private noncomputable def p0_sub_580 : DagTree := DagTree.split p0_sub_576 69820224269 p0_sub_579

private noncomputable def p0_ent_581 : DagTree :=
  DagTree.entry 1835286 6291657 69818389024 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_582 : DagTree :=
  DagTree.entry 1835290 6291653 69818389024 [(1, .toTable 1), (4, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312026, opp0 := 1080033477, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312026, opp0 := 1080033477, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_sub_583 : DagTree := DagTree.split p0_ent_581 69820224310 p0_ent_582

private noncomputable def p0_ent_584 : DagTree :=
  DagTree.entry 1835402 6291541 69818389024 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_ent_585 : DagTree :=
  DagTree.entry 1835267 6292160 69818389508 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_586 : DagTree :=
  DagTree.entry 1835275 6292164 69818389520 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p0_sub_587 : DagTree := DagTree.split p0_ent_585 69820224775 p0_ent_586

private noncomputable def p0_sub_588 : DagTree := DagTree.split p0_ent_584 69820224426 p0_sub_587

private noncomputable def p0_sub_589 : DagTree := DagTree.split p0_sub_583 69820224314 p0_sub_588

private noncomputable def p0_sub_590 : DagTree := DagTree.split p0_sub_580 69820224309 p0_sub_589

noncomputable def p0_chunk_591 : DagTree := p0_sub_590

noncomputable def p0_node_592 : DagTree := DagTree.split p0_chunk_573 69820223774 p0_chunk_591

noncomputable def p0_node_593 : DagTree := DagTree.split p0_node_555 69819230018 p0_node_592

noncomputable def p0_node_594 : DagTree := DagTree.split p0_node_518 69816208566 p0_node_593

noncomputable def p0_node_595 : DagTree := DagTree.split p0_node_445 69816172790 p0_node_594

noncomputable def p0_node_596 : DagTree := DagTree.split p0_node_296 69816079018 p0_node_595

private noncomputable def p0_ent_597 : DagTree :=
  DagTree.entry 1835277 6292162 69818389520 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_598 : DagTree :=
  DagTree.entry 1835278 6292161 69818389520 [(0, .toTable 1)]

private noncomputable def p0_sub_599 : DagTree := DagTree.split p0_ent_597 69820224797 p0_ent_598

private noncomputable def p0_ent_600 : DagTree :=
  DagTree.entry 1835778 6291649 69818389508 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_601 : DagTree :=
  DagTree.entry 1835786 6291653 69818389520 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_602 : DagTree := DagTree.split p0_ent_600 69820225286 p0_ent_601

private noncomputable def p0_sub_603 : DagTree := DagTree.split p0_sub_599 69820224798 p0_sub_602

private noncomputable def p0_ent_604 : DagTree :=
  DagTree.entry 1835271 6293184 69818390536 [(0, .toTable 0)]

private noncomputable def p0_ent_605 : DagTree :=
  DagTree.entry 1835287 6293192 69818390560 [(2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_606 : DagTree := DagTree.split p0_ent_604 69820225807 p0_ent_605

private noncomputable def p0_ent_607 : DagTree :=
  DagTree.entry 1835291 6293188 69818390560 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_608 : DagTree :=
  DagTree.entry 1835293 6293186 69818390560 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_609 : DagTree := DagTree.split p0_ent_607 69820225851 p0_ent_608

private noncomputable def p0_sub_610 : DagTree := DagTree.split p0_sub_606 69820225847 p0_sub_609

private noncomputable def p0_sub_611 : DagTree := DagTree.split p0_sub_603 69820225306 p0_sub_610

noncomputable def p0_chunk_612 : DagTree := p0_sub_611

private noncomputable def p0_ent_613 : DagTree :=
  DagTree.entry 1835782 6292673 69818390536 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_614 : DagTree :=
  DagTree.entry 1835798 6292681 69818390560 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_sub_615 : DagTree := DagTree.split p0_ent_613 69820226318 p0_ent_614

private noncomputable def p0_ent_616 : DagTree :=
  DagTree.entry 1835802 6292677 69818390560 [(4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130944, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312538, opp0 := 1080034501, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6124511, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_617 : DagTree :=
  DagTree.entry 1836299 6292180 69818390560 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_618 : DagTree := DagTree.split p0_ent_616 69820226362 p0_ent_617

private noncomputable def p0_sub_619 : DagTree := DagTree.split p0_sub_615 69820226358 p0_sub_618

private noncomputable def p0_ent_620 : DagTree :=
  DagTree.entry 1836301 6292178 69818390560 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_621 : DagTree :=
  DagTree.entry 1836302 6292177 69818390560 [(4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313038, opp0 := 1080034001, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313038, opp0 := 1080034001, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_622 : DagTree := DagTree.split p0_ent_620 69820226861 p0_ent_621

private noncomputable def p0_ent_623 : DagTree :=
  DagTree.entry 1836309 6292170 69818390560 [(2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_624 : DagTree :=
  DagTree.entry 1836310 6292169 69818390560 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_625 : DagTree :=
  DagTree.entry 1836314 6292165 69818390560 [(4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313050, opp0 := 1080033989, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313050, opp0 := 1080033989, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_626 : DagTree := DagTree.split p0_ent_624 69820226870 p0_ent_625

private noncomputable def p0_sub_627 : DagTree := DagTree.split p0_ent_623 69820226869 p0_sub_626

private noncomputable def p0_sub_628 : DagTree := DagTree.split p0_sub_622 69820226862 p0_sub_627

private noncomputable def p0_sub_629 : DagTree := DagTree.split p0_sub_619 69820226859 p0_sub_628

noncomputable def p0_chunk_630 : DagTree := p0_sub_629

noncomputable def p0_node_631 : DagTree := DagTree.split p0_chunk_612 69820225853 p0_chunk_630

private noncomputable def p0_ent_632 : DagTree :=
  DagTree.entry 1836426 6292053 69818390560 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_633 : DagTree :=
  DagTree.entry 1836570 6291909 69818390560 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_sub_634 : DagTree := DagTree.split p0_ent_632 69820226986 p0_ent_633

private noncomputable def p0_ent_635 : DagTree :=
  DagTree.entry 1836810 6291669 69818390560 [(4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721313546, opp0 := 1080033493, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721313546, opp0 := 1080033493, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_636 : DagTree :=
  DagTree.entry 1835014 6295553 69818392648 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_637 : DagTree := DagTree.split p0_ent_635 69820227370 p0_ent_636

private noncomputable def p0_sub_638 : DagTree := DagTree.split p0_sub_634 69820227130 p0_sub_637

private noncomputable def p0_ent_639 : DagTree :=
  DagTree.entry 1835030 6295561 69818392672 [(1, .toTable 1), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_640 : DagTree :=
  DagTree.entry 1835034 6295557 69818392672 [(1, .toTable 1), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_641 : DagTree := DagTree.split p0_ent_639 69820227702 p0_ent_640

private noncomputable def p0_ent_642 : DagTree :=
  DagTree.entry 1835011 6295616 69818392708 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_643 : DagTree :=
  DagTree.entry 1835021 6295618 69818392720 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_644 : DagTree :=
  DagTree.entry 1835022 6295617 69818392720 [(0, .toTable 1)]

private noncomputable def p0_sub_645 : DagTree := DagTree.split p0_ent_643 69820227741 p0_ent_644

private noncomputable def p0_sub_646 : DagTree := DagTree.split p0_ent_642 69820227719 p0_sub_645

private noncomputable def p0_sub_647 : DagTree := DagTree.split p0_sub_641 69820227706 p0_sub_646

private noncomputable def p0_sub_648 : DagTree := DagTree.split p0_sub_638 69820227662 p0_sub_647

noncomputable def p0_chunk_649 : DagTree := p0_sub_648

private noncomputable def p0_ent_650 : DagTree :=
  DagTree.entry 1835015 6295744 69818392840 [(0, .toTable 1)]

private noncomputable def p0_ent_651 : DagTree :=
  DagTree.entry 1835037 6295746 69818392864 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_652 : DagTree := DagTree.split p0_ent_650 69820227855 p0_ent_651

private noncomputable def p0_ent_653 : DagTree :=
  DagTree.entry 1835149 6295634 69818392864 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_654 : DagTree :=
  DagTree.entry 1835150 6295633 69818392864 [(2, .toTable 1)]

private noncomputable def p0_sub_655 : DagTree := DagTree.split p0_ent_653 69820228013 p0_ent_654

private noncomputable def p0_sub_656 : DagTree := DagTree.split p0_sub_652 69820227901 p0_sub_655

private noncomputable def p0_ent_657 : DagTree :=
  DagTree.entry 1835157 6295626 69818392864 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_ent_658 : DagTree :=
  DagTree.entry 1835158 6295625 69818392864 [(2, .toTable 1)]

private noncomputable def p0_sub_659 : DagTree := DagTree.split p0_ent_657 69820228021 p0_ent_658

private noncomputable def p0_ent_660 : DagTree :=
  DagTree.entry 1835162 6295621 69818392864 [(2, .toTable 2)]

private noncomputable def p0_ent_661 : DagTree :=
  DagTree.entry 1835210 6295573 69818392864 [(2, .toTable 1)]

private noncomputable def p0_ent_662 : DagTree :=
  DagTree.entry 1835267 6295744 69818393092 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_sub_663 : DagTree := DagTree.split p0_ent_661 69820228074 p0_ent_662

private noncomputable def p0_sub_664 : DagTree := DagTree.split p0_ent_660 69820228026 p0_sub_663

private noncomputable def p0_sub_665 : DagTree := DagTree.split p0_sub_659 69820228022 p0_sub_664

private noncomputable def p0_sub_666 : DagTree := DagTree.split p0_sub_656 69820228014 p0_sub_665

noncomputable def p0_chunk_667 : DagTree := p0_sub_666

noncomputable def p0_node_668 : DagTree := DagTree.split p0_chunk_649 69820227742 p0_chunk_667

noncomputable def p0_node_669 : DagTree := DagTree.split p0_node_631 69820226874 p0_node_668

private noncomputable def p0_ent_670 : DagTree :=
  DagTree.entry 1835271 6295752 69818393104 [(0, .toTable 1), (1, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p0_ent_671 : DagTree :=
  DagTree.entry 1835271 6296256 69818393608 [(0, .toTable 0)]

private noncomputable def p0_sub_672 : DagTree := DagTree.split p0_ent_670 69820228375 p0_ent_671

private noncomputable def p0_ent_673 : DagTree :=
  DagTree.entry 1835287 6296264 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_674 : DagTree :=
  DagTree.entry 1835527 6296000 69818393608 [(0, .toTable 0)]

private noncomputable def p0_sub_675 : DagTree := DagTree.split p0_ent_673 69820228919 p0_ent_674

private noncomputable def p0_sub_676 : DagTree := DagTree.split p0_sub_672 69820228879 p0_sub_675

private noncomputable def p0_ent_677 : DagTree :=
  DagTree.entry 1835543 6296008 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_678 : DagTree :=
  DagTree.entry 1835547 6296004 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_679 : DagTree := DagTree.split p0_ent_677 69820229175 p0_ent_678

private noncomputable def p0_ent_680 : DagTree :=
  DagTree.entry 1835549 6296002 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_681 : DagTree :=
  DagTree.entry 1835669 6295882 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_682 : DagTree :=
  DagTree.entry 1835782 6295745 69818393608 [(0, .toTable 0), (1, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_683 : DagTree := DagTree.split p0_ent_681 69820229301 p0_ent_682

private noncomputable def p0_sub_684 : DagTree := DagTree.split p0_ent_680 69820229181 p0_sub_683

private noncomputable def p0_sub_685 : DagTree := DagTree.split p0_sub_679 69820229179 p0_sub_684

private noncomputable def p0_sub_686 : DagTree := DagTree.split p0_sub_676 69820229135 p0_sub_685

noncomputable def p0_chunk_687 : DagTree := p0_sub_686

private noncomputable def p0_ent_688 : DagTree :=
  DagTree.entry 1835783 6295768 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_689 : DagTree :=
  DagTree.entry 1835795 6295756 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_690 : DagTree := DagTree.split p0_ent_688 69820229415 p0_ent_689

private noncomputable def p0_ent_691 : DagTree :=
  DagTree.entry 1835797 6295754 69818393632 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_692 : DagTree :=
  DagTree.entry 1835798 6295753 69818393632 [(1, .toTable 4), (4, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_693 : DagTree := DagTree.split p0_ent_691 69820229429 p0_ent_692

private noncomputable def p0_sub_694 : DagTree := DagTree.split p0_sub_690 69820229427 p0_sub_693

private noncomputable def p0_ent_695 : DagTree :=
  DagTree.entry 1835790 6296769 69818394640 []

private noncomputable def p0_ent_696 : DagTree :=
  DagTree.entry 1835022 6303745 69818400848 [(0, .toTable 2)]

private noncomputable def p0_sub_697 : DagTree := DagTree.split p0_ent_695 69820230430 p0_ent_696

private noncomputable def p0_ent_698 : DagTree :=
  DagTree.entry 1835015 6303808 69818400904 [(0, .toTable 2)]

private noncomputable def p0_ent_699 : DagTree :=
  DagTree.entry 1835271 6303936 69818401288 []

private noncomputable def p0_ent_700 : DagTree :=
  DagTree.entry 1835287 6303944 69818401312 [(2, .toTable 2)]

private noncomputable def p0_sub_701 : DagTree := DagTree.split p0_ent_699 69820236559 p0_ent_700

private noncomputable def p0_sub_702 : DagTree := DagTree.split p0_ent_698 69820235919 p0_sub_701

private noncomputable def p0_sub_703 : DagTree := DagTree.split p0_sub_697 69820235870 p0_sub_702

private noncomputable def p0_sub_704 : DagTree := DagTree.split p0_sub_694 69820229430 p0_sub_703

noncomputable def p0_chunk_705 : DagTree := p0_sub_704

noncomputable def p0_node_706 : DagTree := DagTree.split p0_chunk_687 69820229390 p0_chunk_705

private noncomputable def p0_ent_707 : DagTree :=
  DagTree.entry 1835293 6303938 69818401312 [(2, .toTable 2)]

private noncomputable def p0_ent_708 : DagTree :=
  DagTree.entry 1835406 6303825 69818401312 [(2, .toTable 2)]

private noncomputable def p0_sub_709 : DagTree := DagTree.split p0_ent_707 69820236605 p0_ent_708

private noncomputable def p0_ent_710 : DagTree :=
  DagTree.entry 1835413 6303818 69818401312 [(2, .toTable 2)]

private noncomputable def p0_ent_711 : DagTree :=
  DagTree.entry 1835414 6303817 69818401312 [(2, .toTable 2)]

private noncomputable def p0_sub_712 : DagTree := DagTree.split p0_ent_710 69820236725 p0_ent_711

private noncomputable def p0_sub_713 : DagTree := DagTree.split p0_sub_709 69820236718 p0_sub_712

private noncomputable def p0_ent_714 : DagTree :=
  DagTree.entry 1835466 6303765 69818401312 [(1, .toTable 2)]

private noncomputable def p0_ent_715 : DagTree :=
  DagTree.entry 1843203 6295620 69818400904 [(1, .toTable 1)]

private noncomputable def p0_sub_716 : DagTree := DagTree.split p0_ent_714 69820236778 p0_ent_715

private noncomputable def p0_ent_717 : DagTree :=
  DagTree.entry 1843459 6295748 69818401288 [(0, .toTable 2)]

private noncomputable def p0_ent_718 : DagTree :=
  DagTree.entry 1843461 6295746 69818401288 []

private noncomputable def p0_ent_719 : DagTree :=
  DagTree.entry 1843479 6297288 69818402848 [(2, .toTable 2)]

private noncomputable def p0_sub_720 : DagTree := DagTree.split p0_ent_718 69820244749 p0_ent_719

private noncomputable def p0_sub_721 : DagTree := DagTree.split p0_ent_717 69820244747 p0_sub_720

private noncomputable def p0_sub_722 : DagTree := DagTree.split p0_sub_716 69820244107 p0_sub_721

private noncomputable def p0_sub_723 : DagTree := DagTree.split p0_sub_713 69820236726 p0_sub_722

noncomputable def p0_chunk_724 : DagTree := p0_sub_723

private noncomputable def p0_ent_725 : DagTree :=
  DagTree.entry 1843735 6297032 69818402848 [(2, .toTable 2)]

private noncomputable def p0_ent_726 : DagTree :=
  DagTree.entry 1843739 6297028 69818402848 [(2, .toTable 2)]

private noncomputable def p0_sub_727 : DagTree := DagTree.split p0_ent_725 69820246583 p0_ent_726

private noncomputable def p0_ent_728 : DagTree :=
  DagTree.entry 1843741 6297026 69818402848 [(2, .toTable 2)]

private noncomputable def p0_ent_729 : DagTree :=
  DagTree.entry 1843861 6296906 69818402848 [(2, .toTable 2)]

private noncomputable def p0_sub_730 : DagTree := DagTree.split p0_ent_728 69820246589 p0_ent_729

private noncomputable def p0_sub_731 : DagTree := DagTree.split p0_sub_727 69820246587 p0_sub_730

private noncomputable def p0_ent_732 : DagTree :=
  DagTree.entry 1843975 6296792 69818402848 [(2, .toTable 6)]

private noncomputable def p0_ent_733 : DagTree :=
  DagTree.entry 1843987 6296780 69818402848 [(2, .toTable 2)]

private noncomputable def p0_sub_734 : DagTree := DagTree.split p0_ent_732 69820246823 p0_ent_733

private noncomputable def p0_ent_735 : DagTree :=
  DagTree.entry 1843989 6296778 69818402848 [(2, .toTable 2)]

private noncomputable def p0_ent_736 : DagTree :=
  DagTree.entry 1844501 6296266 69818402848 [(2, .toTable 2)]

private noncomputable def p0_ent_737 : DagTree :=
  DagTree.entry 1844747 6296020 69818402848 [(2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1861131, opp0 := 68725772756, next0 := 138537895968, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1861131, opp0 := 68725772756, next0 := 138537895968, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_738 : DagTree := DagTree.split p0_ent_736 69820247349 p0_ent_737

private noncomputable def p0_sub_739 : DagTree := DagTree.split p0_ent_735 69820246837 p0_sub_738

private noncomputable def p0_sub_740 : DagTree := DagTree.split p0_sub_734 69820246835 p0_sub_739

private noncomputable def p0_sub_741 : DagTree := DagTree.split p0_sub_731 69820246709 p0_sub_740

noncomputable def p0_chunk_742 : DagTree := p0_sub_741

noncomputable def p0_node_743 : DagTree := DagTree.split p0_chunk_724 69820246327 p0_chunk_742

noncomputable def p0_node_744 : DagTree := DagTree.split p0_node_706 69820236599 p0_node_743

noncomputable def p0_node_745 : DagTree := DagTree.split p0_node_669 69820228359 p0_node_744

private noncomputable def p0_ent_746 : DagTree :=
  DagTree.entry 1847573 6293194 69818402848 [(2, .toTable 2)]

private noncomputable def p0_ent_747 : DagTree :=
  DagTree.entry 1851393 6303744 69818417218 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_748 : DagTree := DagTree.split p0_ent_746 69820250421 p0_ent_747

private noncomputable def p0_ent_749 : DagTree :=
  DagTree.entry 1851397 6303746 69818417224 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328133, opp0 := 6303810, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328133, opp0 := 6303810, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593221, opp0 := 23080962, next0 := 70908936264, footprint := 66, threats := ⟨206158430400, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593221, opp0 := 23080962, next0 := 70908936264, footprint := 61, threats := ⟨3272355843, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628613, opp0 := 1080045570, next0 := 70908936264, footprint := 66, threats := ⟨206158430400, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628613, opp0 := 1080045570, next0 := 70908936264, footprint := 61, threats := ⟨3272355843, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851461, opp0 := 68725780482, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851461, opp0 := 68725780482, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_750 : DagTree :=
  DagTree.entry 1851406 6303761 69818417248 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328142, opp0 := 6303825, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328142, opp0 := 6303825, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593230, opp0 := 23080977, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593230, opp0 := 23080977, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628622, opp0 := 1080045585, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628622, opp0 := 1080045585, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851470, opp0 := 68725780497, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851470, opp0 := 68725780497, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_751 : DagTree := DagTree.split p0_ent_749 69820268621 p0_ent_750

private noncomputable def p0_sub_752 : DagTree := DagTree.split p0_sub_748 69820268611 p0_sub_751

private noncomputable def p0_ent_753 : DagTree :=
  DagTree.entry 1851413 6303754 69818417248 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328149, opp0 := 6303818, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328149, opp0 := 6303818, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593237, opp0 := 23080970, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593237, opp0 := 23080970, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628629, opp0 := 1080045578, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 520, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628629, opp0 := 1080045578, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254935, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851477, opp0 := 68725780490, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851477, opp0 := 68725780490, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_754 : DagTree :=
  DagTree.entry 1851414 6303753 69818417248 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328150, opp0 := 6303817, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328150, opp0 := 6303817, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593238, opp0 := 23080969, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593238, opp0 := 23080969, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628630, opp0 := 1080045577, next0 := 70908936288, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628630, opp0 := 1080045577, next0 := 70908936288, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_755 : DagTree := DagTree.split p0_ent_753 69820268661 p0_ent_754

private noncomputable def p0_ent_756 : DagTree :=
  DagTree.entry 1851418 6303749 69818417248 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_757 : DagTree :=
  DagTree.entry 1851395 6303808 69818417284 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851399, opp0 := 68725780544, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851399, opp0 := 68725780544, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_758 : DagTree := DagTree.split p0_ent_756 69820268666 p0_ent_757

private noncomputable def p0_sub_759 : DagTree := DagTree.split p0_sub_755 69820268662 p0_sub_758

private noncomputable def p0_sub_760 : DagTree := DagTree.split p0_sub_752 69820268654 p0_sub_759

noncomputable def p0_chunk_761 : DagTree := p0_sub_760

private noncomputable def p0_ent_762 : DagTree :=
  DagTree.entry 1851399 6303816 69818417296 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328135, opp0 := 6303832, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328135, opp0 := 6303832, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593223, opp0 := 23081032, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1075593223, opp0 := 23081032, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628615, opp0 := 1080045640, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 18628615, opp0 := 1080045640, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_763 : DagTree :=
  DagTree.entry 1851403 6303812 69818417296 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593227, opp0 := 23081028, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1075593227, opp0 := 23081028, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1080045636, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 18628619, opp0 := 1080045636, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p0_sub_764 : DagTree := DagTree.split p0_ent_762 69820268695 p0_ent_763

private noncomputable def p0_ent_765 : DagTree :=
  DagTree.entry 1851405 6303810 69818417296 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328141, opp0 := 6303826, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328141, opp0 := 6303826, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593229, opp0 := 23081026, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1075593229, opp0 := 23081026, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628621, opp0 := 1080045634, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 18628621, opp0 := 1080045634, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_766 : DagTree :=
  DagTree.entry 1851399 6303936 69818417416 []

private noncomputable def p0_sub_767 : DagTree := DagTree.split p0_ent_765 69820268701 p0_ent_766

private noncomputable def p0_sub_768 : DagTree := DagTree.split p0_sub_764 69820268699 p0_sub_767

private noncomputable def p0_ent_769 : DagTree :=
  DagTree.entry 1851531 6303828 69818417440 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 23081044, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 23081044, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 1080045652, next0 := 70892159520, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 1080045652, next0 := 70892159520, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68725780564, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68725780564, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_770 : DagTree :=
  DagTree.entry 1851533 6303826 69818417440 [(1, .toTable 2)]

private noncomputable def p0_sub_771 : DagTree := DagTree.split p0_ent_769 69820268971 p0_ent_770

private noncomputable def p0_ent_772 : DagTree :=
  DagTree.entry 1851546 6303813 69818417440 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 23081029, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 23081029, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 1080045637, next0 := 70892159520, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 1080045637, next0 := 70892159520, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68725780549, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68725780549, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_773 : DagTree :=
  DagTree.entry 1851659 6303940 69818417680 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628875, opp0 := 6303956, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628875, opp0 := 6303956, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 23081156, next0 := 69835194912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 23081156, next0 := 69835194912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 1080045764, next0 := 70892159520, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 1080045764, next0 := 70892159520, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68725780676, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68725780676, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_774 : DagTree :=
  DagTree.entry 1851850 6304277 69818418208 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629066, opp0 := 6305301, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18629066, opp0 := 6305301, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1852874, opp0 := 23081493, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1852874, opp0 := 23081493, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1852874, opp0 := 1080046101, next0 := 70892161056, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1852874, opp0 := 1080046101, next0 := 70892161056, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1852874, opp0 := 68725781013, next0 := 138537895968, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1852874, opp0 := 68725781013, next0 := 138537895968, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_775 : DagTree := DagTree.split p0_ent_773 69820269339 p0_ent_774

private noncomputable def p0_sub_776 : DagTree := DagTree.split p0_ent_772 69820268986 p0_sub_775

private noncomputable def p0_sub_777 : DagTree := DagTree.split p0_sub_771 69820268973 p0_sub_776

private noncomputable def p0_sub_778 : DagTree := DagTree.split p0_sub_768 69820268815 p0_sub_777

noncomputable def p0_chunk_779 : DagTree := p0_sub_778

noncomputable def p0_node_780 : DagTree := DagTree.split p0_chunk_761 69820268679 p0_chunk_779

private noncomputable def p0_ent_781 : DagTree :=
  DagTree.entry 1852043 6304084 69818418208 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593867, opp0 := 23081300, next0 := 70908937248, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593867, opp0 := 23081300, next0 := 70908937248, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_782 : DagTree :=
  DagTree.entry 1859843 6295756 69818417680 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_783 : DagTree := DagTree.split p0_ent_781 69820270251 p0_ent_782

private noncomputable def p0_ent_784 : DagTree :=
  DagTree.entry 1860355 6295772 69818418208 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1861379, opp0 := 23072988, next0 := 69835196448, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1861379, opp0 := 23072988, next0 := 69835196448, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_785 : DagTree :=
  DagTree.entry 1851395 6336512 69818449988 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_786 : DagTree := DagTree.split p0_ent_784 69820278563 p0_ent_785

private noncomputable def p0_sub_787 : DagTree := DagTree.split p0_sub_783 69820277523 p0_sub_786

private noncomputable def p0_ent_788 : DagTree :=
  DagTree.entry 1851403 6336516 69818450000 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_789 : DagTree :=
  DagTree.entry 1851405 6336514 69818450000 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_790 : DagTree := DagTree.split p0_ent_788 69820301403 p0_ent_789

private noncomputable def p0_ent_791 : DagTree :=
  DagTree.entry 1851406 6336513 69818450000 [(0, .toTable 1)]

private noncomputable def p0_ent_792 : DagTree :=
  DagTree.entry 1851399 6336576 69818450056 [(0, .toTable 0)]

private noncomputable def p0_ent_793 : DagTree :=
  DagTree.entry 1851415 6336584 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23113800, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23113800, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080078408, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080078408, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1916951, opp0 := 68725813320, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1916951, opp0 := 68725813320, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_794 : DagTree := DagTree.split p0_ent_792 69820301455 p0_ent_793

private noncomputable def p0_sub_795 : DagTree := DagTree.split p0_ent_791 69820301406 p0_sub_794

private noncomputable def p0_sub_796 : DagTree := DagTree.split p0_sub_790 69820301405 p0_sub_795

private noncomputable def p0_sub_797 : DagTree := DagTree.split p0_sub_787 69820301383 p0_sub_796

noncomputable def p0_chunk_798 : DagTree := p0_sub_797

private noncomputable def p0_ent_799 : DagTree :=
  DagTree.entry 1851419 6336580 69818450080 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593243, opp0 := 23113796, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593243, opp0 := 23113796, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1080078404, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 1080078404, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_ent_800 : DagTree :=
  DagTree.entry 1851421 6336578 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23113794, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23113794, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080078402, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080078402, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1916957, opp0 := 68725813314, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1916957, opp0 := 68725813314, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_801 : DagTree := DagTree.split p0_ent_799 69820301499 p0_ent_800

private noncomputable def p0_ent_802 : DagTree :=
  DagTree.entry 1851467 6336532 69818450080 [(1, .toTable 1), (2, .toTable 4), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593291, opp0 := 23113748, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593291, opp0 := 23113748, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1080078356, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 1080078356, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_ent_803 : DagTree :=
  DagTree.entry 1851469 6336530 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328205, opp0 := 6402066, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328205, opp0 := 6402066, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593293, opp0 := 23113746, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593293, opp0 := 23113746, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1080078354, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 1080078354, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917005, opp0 := 68725813266, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917005, opp0 := 68725813266, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_804 : DagTree := DagTree.split p0_ent_802 69820301547 p0_ent_803

private noncomputable def p0_sub_805 : DagTree := DagTree.split p0_sub_801 69820301501 p0_sub_804

private noncomputable def p0_ent_806 : DagTree :=
  DagTree.entry 1851470 6336529 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328206, opp0 := 6402065, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328206, opp0 := 6402065, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593294, opp0 := 23113745, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593294, opp0 := 23113745, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628686, opp0 := 1080078353, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628686, opp0 := 1080078353, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917006, opp0 := 68725813265, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917006, opp0 := 68725813265, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_807 : DagTree :=
  DagTree.entry 1851477 6336522 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328213, opp0 := 6402058, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328213, opp0 := 6402058, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593301, opp0 := 23113738, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593301, opp0 := 23113738, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1080078346, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 1080078346, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917013, opp0 := 68725813258, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917013, opp0 := 68725813258, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_808 : DagTree := DagTree.split p0_ent_806 69820301550 p0_ent_807

private noncomputable def p0_ent_809 : DagTree :=
  DagTree.entry 1851478 6336521 69818450080 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328214, opp0 := 6402057, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328214, opp0 := 6402057, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593302, opp0 := 23113737, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593302, opp0 := 23113737, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628694, opp0 := 1080078345, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628694, opp0 := 1080078345, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917014, opp0 := 68725813257, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917014, opp0 := 68725813257, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_810 : DagTree :=
  DagTree.entry 1851482 6336517 69818450080 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593306, opp0 := 23113733, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075593306, opp0 := 23113733, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628698, opp0 := 1080078341, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18628698, opp0 := 1080078341, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p0_ent_811 : DagTree :=
  DagTree.entry 1851675 6336708 69818450464 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_812 : DagTree := DagTree.split p0_ent_810 69820301562 p0_ent_811

private noncomputable def p0_sub_813 : DagTree := DagTree.split p0_ent_809 69820301558 p0_sub_812

private noncomputable def p0_sub_814 : DagTree := DagTree.split p0_sub_808 69820301557 p0_sub_813

private noncomputable def p0_sub_815 : DagTree := DagTree.split p0_sub_805 69820301549 p0_sub_814

noncomputable def p0_chunk_816 : DagTree := p0_sub_815

noncomputable def p0_node_817 : DagTree := DagTree.split p0_chunk_798 69820301495 p0_chunk_816

noncomputable def p0_node_818 : DagTree := DagTree.split p0_node_780 69820270058 p0_node_817

private noncomputable def p0_ent_819 : DagTree :=
  DagTree.entry 1851723 6336660 69818450464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18628939, opp0 := 6402196, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 23113876, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 23113876, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1080078484, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 1080078484, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68725813396, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68725813396, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_820 : DagTree :=
  DagTree.entry 1851738 6336645 69818450464 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_821 : DagTree := DagTree.split p0_ent_819 69820302187 p0_ent_820

private noncomputable def p0_ent_822 : DagTree :=
  DagTree.entry 1851787 6336596 69818450464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629003, opp0 := 6402132, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18629003, opp0 := 6402132, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 23113812, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 23113812, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1080078420, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 1080078420, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68725813332, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68725813332, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_823 : DagTree :=
  DagTree.entry 1851802 6336581 69818450464 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_824 : DagTree := DagTree.split p0_ent_822 69820302251 p0_ent_823

private noncomputable def p0_sub_825 : DagTree := DagTree.split p0_sub_821 69820302202 p0_sub_824

private noncomputable def p0_ent_826 : DagTree :=
  DagTree.entry 1851850 6336533 69818450464 [(1, .toTable 1)]

private noncomputable def p0_ent_827 : DagTree :=
  DagTree.entry 1852747 6337172 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629963, opp0 := 6402708, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18629963, opp0 := 6402708, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 23114388, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 23114388, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1080078996, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 1080078996, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68725813908, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68725813908, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_828 : DagTree := DagTree.split p0_ent_826 69820302314 p0_ent_827

private noncomputable def p0_ent_829 : DagTree :=
  DagTree.entry 1852811 6337108 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18630027, opp0 := 6402644, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18630027, opp0 := 6402644, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 23114324, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 23114324, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1080078932, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 1080078932, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68725813844, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68725813844, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_830 : DagTree :=
  DagTree.entry 1852874 6337045 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18630090, opp0 := 6402581, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18630090, opp0 := 6402581, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 23114261, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 23114261, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1080078869, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 1080078869, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68725813781, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68725813781, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_831 : DagTree :=
  DagTree.entry 1860355 6328524 69818450960 []

private noncomputable def p0_sub_832 : DagTree := DagTree.split p0_ent_830 69820304874 p0_ent_831

private noncomputable def p0_sub_833 : DagTree := DagTree.split p0_ent_829 69820304811 p0_sub_832

private noncomputable def p0_sub_834 : DagTree := DagTree.split p0_sub_828 69820304747 p0_sub_833

private noncomputable def p0_sub_835 : DagTree := DagTree.split p0_sub_825 69820302266 p0_sub_834

noncomputable def p0_chunk_836 : DagTree := p0_sub_835

private noncomputable def p0_ent_837 : DagTree :=
  DagTree.entry 1867783 6320192 69818450056 [(0, .toTable 0)]

private noncomputable def p0_ent_838 : DagTree :=
  DagTree.entry 1867799 6320200 69818450080 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609623, opp0 := 6385736, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609623, opp0 := 6385736, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_839 : DagTree := DagTree.split p0_ent_837 69820317839 p0_ent_838

private noncomputable def p0_ent_840 : DagTree :=
  DagTree.entry 1867803 6320196 69818450080 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609627, opp0 := 6385732, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609627, opp0 := 6385732, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_841 : DagTree :=
  DagTree.entry 1867805 6320194 69818450080 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609629, opp0 := 6385730, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609629, opp0 := 6385730, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_842 : DagTree := DagTree.split p0_ent_840 69820317883 p0_ent_841

private noncomputable def p0_sub_843 : DagTree := DagTree.split p0_sub_839 69820317879 p0_sub_842

private noncomputable def p0_ent_844 : DagTree :=
  DagTree.entry 1868039 6320320 69818450440 [(0, .toTable 0)]

private noncomputable def p0_ent_845 : DagTree :=
  DagTree.entry 1868055 6320328 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609879, opp0 := 6385864, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609879, opp0 := 6385864, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_846 : DagTree := DagTree.split p0_ent_844 69820318479 p0_ent_845

private noncomputable def p0_ent_847 : DagTree :=
  DagTree.entry 1868059 6320324 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609883, opp0 := 6385860, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609883, opp0 := 6385860, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_848 : DagTree :=
  DagTree.entry 1868061 6320322 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609885, opp0 := 6385858, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609885, opp0 := 6385858, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_849 : DagTree :=
  DagTree.entry 1868171 6320212 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609995, opp0 := 6385748, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609995, opp0 := 6385748, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_sub_850 : DagTree := DagTree.split p0_ent_848 69820318525 p0_ent_849

private noncomputable def p0_sub_851 : DagTree := DagTree.split p0_ent_847 69820318523 p0_sub_850

private noncomputable def p0_sub_852 : DagTree := DagTree.split p0_sub_846 69820318519 p0_sub_851

private noncomputable def p0_sub_853 : DagTree := DagTree.split p0_sub_843 69820317885 p0_sub_852

noncomputable def p0_chunk_854 : DagTree := p0_sub_853

noncomputable def p0_node_855 : DagTree := DagTree.split p0_chunk_836 69820311315 p0_chunk_854

private noncomputable def p0_ent_856 : DagTree :=
  DagTree.entry 1868173 6320210 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609997, opp0 := 6385746, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609997, opp0 := 6385746, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_ent_857 : DagTree :=
  DagTree.entry 1868174 6320209 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075609998, opp0 := 6385745, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075609998, opp0 := 6385745, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 1)]

private noncomputable def p0_sub_858 : DagTree := DagTree.split p0_ent_856 69820318637 p0_ent_857

private noncomputable def p0_ent_859 : DagTree :=
  DagTree.entry 1868181 6320202 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610005, opp0 := 6385738, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610005, opp0 := 6385738, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_860 : DagTree :=
  DagTree.entry 1868182 6320201 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610006, opp0 := 6385737, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610006, opp0 := 6385737, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_861 : DagTree := DagTree.split p0_ent_859 69820318645 p0_ent_860

private noncomputable def p0_sub_862 : DagTree := DagTree.split p0_sub_858 69820318638 p0_sub_861

private noncomputable def p0_ent_863 : DagTree :=
  DagTree.entry 1869079 6320840 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610903, opp0 := 6386376, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610903, opp0 := 6386376, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934615, opp0 := 1080062664, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934615, opp0 := 1080062664, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_864 : DagTree :=
  DagTree.entry 1869083 6320836 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610907, opp0 := 6386372, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610907, opp0 := 6386372, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934619, opp0 := 1080062660, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934619, opp0 := 1080062660, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_865 : DagTree := DagTree.split p0_ent_863 69820321079 p0_ent_864

private noncomputable def p0_ent_866 : DagTree :=
  DagTree.entry 1869085 6320834 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610909, opp0 := 6386370, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610909, opp0 := 6386370, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934621, opp0 := 1080062658, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934621, opp0 := 1080062658, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_867 : DagTree :=
  DagTree.entry 1869195 6320724 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611019, opp0 := 6386260, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611019, opp0 := 6386260, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934731, opp0 := 1080062548, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934731, opp0 := 1080062548, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_868 : DagTree :=
  DagTree.entry 1869197 6320722 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611021, opp0 := 6386258, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611021, opp0 := 6386258, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934733, opp0 := 1080062546, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934733, opp0 := 1080062546, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_869 : DagTree := DagTree.split p0_ent_867 69820321195 p0_ent_868

private noncomputable def p0_sub_870 : DagTree := DagTree.split p0_ent_866 69820321085 p0_sub_869

private noncomputable def p0_sub_871 : DagTree := DagTree.split p0_sub_865 69820321083 p0_sub_870

private noncomputable def p0_sub_872 : DagTree := DagTree.split p0_sub_862 69820318646 p0_sub_871

noncomputable def p0_chunk_873 : DagTree := p0_sub_872

private noncomputable def p0_ent_874 : DagTree :=
  DagTree.entry 1869198 6320721 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611022, opp0 := 6386257, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611022, opp0 := 6386257, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934734, opp0 := 1080062545, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934734, opp0 := 1080062545, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_875 : DagTree :=
  DagTree.entry 1869205 6320714 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611029, opp0 := 6386250, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611029, opp0 := 6386250, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934741, opp0 := 1080062538, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934741, opp0 := 1080062538, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_876 : DagTree := DagTree.split p0_ent_874 69820321198 p0_ent_875

private noncomputable def p0_ent_877 : DagTree :=
  DagTree.entry 1869206 6320713 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611030, opp0 := 6386249, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611030, opp0 := 6386249, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934742, opp0 := 1080062537, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934742, opp0 := 1080062537, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_878 : DagTree :=
  DagTree.entry 1869335 6320584 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611159, opp0 := 6386120, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611159, opp0 := 6386120, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934871, opp0 := 1080062408, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934871, opp0 := 1080062408, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_879 : DagTree := DagTree.split p0_ent_877 69820321206 p0_ent_878

private noncomputable def p0_sub_880 : DagTree := DagTree.split p0_sub_876 69820321205 p0_sub_879

private noncomputable def p0_ent_881 : DagTree :=
  DagTree.entry 1869339 6320580 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611163, opp0 := 6386116, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611163, opp0 := 6386116, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934875, opp0 := 1080062404, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934875, opp0 := 1080062404, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_882 : DagTree :=
  DagTree.entry 1869341 6320578 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611165, opp0 := 6386114, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611165, opp0 := 6386114, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934877, opp0 := 1080062402, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934877, opp0 := 1080062402, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_883 : DagTree := DagTree.split p0_ent_881 69820321339 p0_ent_882

private noncomputable def p0_ent_884 : DagTree :=
  DagTree.entry 1869451 6320468 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611275, opp0 := 6386004, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611275, opp0 := 6386004, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934987, opp0 := 1080062292, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934987, opp0 := 1080062292, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_885 : DagTree :=
  DagTree.entry 1869461 6320458 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611285, opp0 := 6385994, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611285, opp0 := 6385994, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934997, opp0 := 1080062282, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934997, opp0 := 1080062282, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_886 : DagTree :=
  DagTree.entry 1869462 6320457 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611286, opp0 := 6385993, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611286, opp0 := 6385993, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934998, opp0 := 1080062281, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934998, opp0 := 1080062281, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_887 : DagTree := DagTree.split p0_ent_885 69820321461 p0_ent_886

private noncomputable def p0_sub_888 : DagTree := DagTree.split p0_ent_884 69820321451 p0_sub_887

private noncomputable def p0_sub_889 : DagTree := DagTree.split p0_sub_883 69820321341 p0_sub_888

private noncomputable def p0_sub_890 : DagTree := DagTree.split p0_sub_880 69820321335 p0_sub_889

noncomputable def p0_chunk_891 : DagTree := p0_sub_890

noncomputable def p0_node_892 : DagTree := DagTree.split p0_chunk_873 69820321197 p0_chunk_891

noncomputable def p0_node_893 : DagTree := DagTree.split p0_node_855 69820318635 p0_node_892

noncomputable def p0_node_894 : DagTree := DagTree.split p0_node_818 69820302139 p0_node_893

noncomputable def p0_node_895 : DagTree := DagTree.split p0_node_745 69820247595 p0_node_894

private noncomputable def p0_ent_896 : DagTree :=
  DagTree.entry 1869466 6320453 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611290, opp0 := 6385989, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611290, opp0 := 6385989, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935002, opp0 := 1080062277, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935002, opp0 := 1080062277, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_897 : DagTree :=
  DagTree.entry 1876247 6313672 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618071, opp0 := 6379208, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618071, opp0 := 6379208, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_898 : DagTree := DagTree.split p0_ent_896 69820321466 p0_ent_897

private noncomputable def p0_ent_899 : DagTree :=
  DagTree.entry 1876503 6313416 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618327, opp0 := 6378952, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618327, opp0 := 6378952, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_900 : DagTree :=
  DagTree.entry 1876507 6313412 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618331, opp0 := 6378948, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618331, opp0 := 6378948, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_901 : DagTree := DagTree.split p0_ent_899 69820328503 p0_ent_900

private noncomputable def p0_sub_902 : DagTree := DagTree.split p0_sub_898 69820328247 p0_sub_901

private noncomputable def p0_ent_903 : DagTree :=
  DagTree.entry 1876509 6313410 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618333, opp0 := 6378946, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618333, opp0 := 6378946, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_904 : DagTree :=
  DagTree.entry 1876629 6313290 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618453, opp0 := 6378826, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618453, opp0 := 6378826, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1942165, opp0 := 1080055114, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1942165, opp0 := 1080055114, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_905 : DagTree := DagTree.split p0_ent_903 69820328509 p0_ent_904

private noncomputable def p0_ent_906 : DagTree :=
  DagTree.entry 1876755 6313164 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618579, opp0 := 6378700, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618579, opp0 := 6378700, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_907 : DagTree :=
  DagTree.entry 1876757 6313162 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075618581, opp0 := 6378698, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075618581, opp0 := 6378698, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_sub_908 : DagTree := DagTree.split p0_ent_906 69820328755 p0_ent_907

private noncomputable def p0_sub_909 : DagTree := DagTree.split p0_sub_905 69820328629 p0_sub_908

private noncomputable def p0_sub_910 : DagTree := DagTree.split p0_sub_902 69820328507 p0_sub_909

noncomputable def p0_chunk_911 : DagTree := p0_sub_910

private noncomputable def p0_ent_912 : DagTree :=
  DagTree.entry 1877269 6312650 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075619093, opp0 := 6378186, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075619093, opp0 := 6378186, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1942805, opp0 := 1080054474, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1942805, opp0 := 1080054474, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_ent_913 : DagTree :=
  DagTree.entry 1877515 6312404 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075619339, opp0 := 6377940, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075619339, opp0 := 6377940, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1943051, opp0 := 1080054228, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1943051, opp0 := 1080054228, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_914 : DagTree := DagTree.split p0_ent_912 69820329269 p0_ent_913

private noncomputable def p0_ent_915 : DagTree :=
  DagTree.entry 1880341 6309578 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075622165, opp0 := 6375114, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2098176, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075622165, opp0 := 6375114, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6157279, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p0_ent_916 : DagTree :=
  DagTree.entry 1884162 6303745 69818449988 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_917 : DagTree := DagTree.split p0_ent_915 69820332341 p0_ent_916

private noncomputable def p0_sub_918 : DagTree := DagTree.split p0_sub_914 69820329515 p0_sub_917

private noncomputable def p0_ent_919 : DagTree :=
  DagTree.entry 1884170 6303749 69818450000 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_920 : DagTree :=
  DagTree.entry 1884166 6303809 69818450056 [(0, .toTable 0), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23081025, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23081025, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080045633, next0 := 70908969096, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080045633, next0 := 70908969096, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949702, opp0 := 68725780545, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949702, opp0 := 68725780545, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_921 : DagTree := DagTree.split p0_ent_919 69820334170 p0_ent_920

private noncomputable def p0_ent_922 : DagTree :=
  DagTree.entry 1884182 6303817 69818450080 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23081033, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23081033, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080045641, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080045641, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949718, opp0 := 68725780553, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949718, opp0 := 68725780553, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_923 : DagTree :=
  DagTree.entry 1884186 6303813 69818450080 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23081029, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23081029, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080045637, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080045637, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949722, opp0 := 68725780549, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949722, opp0 := 68725780549, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_924 : DagTree :=
  DagTree.entry 1884234 6303765 69818450080 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626058, opp0 := 6369301, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626058, opp0 := 6369301, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626058, opp0 := 23080981, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626058, opp0 := 23080981, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661450, opp0 := 1080045589, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661450, opp0 := 1080045589, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949770, opp0 := 68725780501, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949770, opp0 := 68725780501, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_925 : DagTree := DagTree.split p0_ent_923 69820334266 p0_ent_924

private noncomputable def p0_sub_926 : DagTree := DagTree.split p0_ent_922 69820334262 p0_sub_925

private noncomputable def p0_sub_927 : DagTree := DagTree.split p0_sub_921 69820334222 p0_sub_926

private noncomputable def p0_sub_928 : DagTree := DagTree.split p0_sub_918 69820334150 p0_sub_927

noncomputable def p0_chunk_929 : DagTree := p0_sub_928

noncomputable def p0_node_930 : DagTree := DagTree.split p0_chunk_911 69820328757 p0_chunk_929

private noncomputable def p0_ent_931 : DagTree :=
  DagTree.entry 1884291 6303820 69818450192 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_932 : DagTree :=
  DagTree.entry 1884301 6304082 69818450464 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626125, opp0 := 6369618, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626125, opp0 := 6369618, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626125, opp0 := 23081298, next0 := 70908969504, footprint := 68, threats := ⟨206158442496, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1075626125, opp0 := 23081298, next0 := 70908969504, footprint := 59, threats := ⟨3272343747, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661517, opp0 := 1080045906, next0 := 70908969504, footprint := 68, threats := ⟨206158442496, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18661517, opp0 := 1080045906, next0 := 70908969504, footprint := 59, threats := ⟨3272343747, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949837, opp0 := 68725780818, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949837, opp0 := 68725780818, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_933 : DagTree := DagTree.split p0_ent_931 69820334483 p0_ent_932

private noncomputable def p0_ent_934 : DagTree :=
  DagTree.entry 1884490 6303893 69818450464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661706, opp0 := 6369429, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18661706, opp0 := 6369429, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950026, opp0 := 23081109, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1950026, opp0 := 23081109, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950026, opp0 := 1080045717, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1950026, opp0 := 1080045717, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950026, opp0 := 68725780629, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950026, opp0 := 68725780629, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_935 : DagTree :=
  DagTree.entry 1884547 6303836 69818450464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661763, opp0 := 6369372, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18661763, opp0 := 6369372, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950083, opp0 := 23081052, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1950083, opp0 := 23081052, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950083, opp0 := 1080045660, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1950083, opp0 := 1080045660, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950083, opp0 := 68725780572, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950083, opp0 := 68725780572, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_936 : DagTree := DagTree.split p0_ent_934 69820334954 p0_ent_935

private noncomputable def p0_sub_937 : DagTree := DagTree.split p0_sub_933 69820334765 p0_sub_936

private noncomputable def p0_ent_938 : DagTree :=
  DagTree.entry 1884554 6303829 69818450464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661770, opp0 := 6369365, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18661770, opp0 := 6369365, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950090, opp0 := 23081045, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1950090, opp0 := 23081045, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950090, opp0 := 1080045653, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1950090, opp0 := 1080045653, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950090, opp0 := 68725780565, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950090, opp0 := 68725780565, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_939 : DagTree :=
  DagTree.entry 1884803 6304076 69818450960 []

private noncomputable def p0_sub_940 : DagTree := DagTree.split p0_ent_938 69820335018 p0_ent_939

private noncomputable def p0_ent_941 : DagTree :=
  DagTree.entry 1885325 6304594 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627149, opp0 := 6370130, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627149, opp0 := 6370130, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950861, opp0 := 1080046418, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1950861, opp0 := 1080046418, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950861, opp0 := 68725781330, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950861, opp0 := 68725781330, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_942 : DagTree :=
  DagTree.entry 1885333 6304586 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627157, opp0 := 6370122, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627157, opp0 := 6370122, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950869, opp0 := 1080046410, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1950869, opp0 := 1080046410, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950869, opp0 := 68725781322, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950869, opp0 := 68725781322, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_943 : DagTree :=
  DagTree.entry 1885334 6304585 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627158, opp0 := 6370121, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627158, opp0 := 6370121, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950870, opp0 := 1080046409, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1950870, opp0 := 1080046409, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950870, opp0 := 68725781321, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950870, opp0 := 68725781321, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_944 : DagTree := DagTree.split p0_ent_942 69820337333 p0_ent_943

private noncomputable def p0_sub_945 : DagTree := DagTree.split p0_ent_941 69820337325 p0_sub_944

private noncomputable def p0_sub_946 : DagTree := DagTree.split p0_sub_940 69820335763 p0_sub_945

private noncomputable def p0_sub_947 : DagTree := DagTree.split p0_sub_937 69820335011 p0_sub_946

noncomputable def p0_chunk_948 : DagTree := p0_sub_947

private noncomputable def p0_ent_949 : DagTree :=
  DagTree.entry 1885338 6304581 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075627162, opp0 := 6370117, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075627162, opp0 := 6370117, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950874, opp0 := 1080046405, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1950874, opp0 := 1080046405, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950874, opp0 := 68725781317, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950874, opp0 := 68725781317, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_950 : DagTree :=
  DagTree.entry 1885514 6304405 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662730, opp0 := 6369941, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18662730, opp0 := 6369941, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951050, opp0 := 1080046229, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1951050, opp0 := 1080046229, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951050, opp0 := 68725781141, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1951050, opp0 := 68725781141, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_951 : DagTree := DagTree.split p0_ent_949 69820337338 p0_ent_950

private noncomputable def p0_ent_952 : DagTree :=
  DagTree.entry 1885571 6304348 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662787, opp0 := 6369884, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18662787, opp0 := 6369884, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951107, opp0 := 1080046172, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1951107, opp0 := 1080046172, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951107, opp0 := 68725781084, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1951107, opp0 := 68725781084, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_953 : DagTree :=
  DagTree.entry 1885578 6304341 69818452000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662794, opp0 := 6369877, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18662794, opp0 := 6369877, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951114, opp0 := 1080046165, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1951114, opp0 := 1080046165, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1951114, opp0 := 68725781077, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1951114, opp0 := 68725781077, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_954 : DagTree := DagTree.split p0_ent_952 69820337571 p0_ent_953

private noncomputable def p0_sub_955 : DagTree := DagTree.split p0_sub_951 69820337514 p0_sub_954

private noncomputable def p0_ent_956 : DagTree :=
  DagTree.entry 1889418 6300501 69818452000 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075631242, opp0 := 6366037, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075631242, opp0 := 6366037, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954954, opp0 := 1080042325, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1954954, opp0 := 1080042325, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954954, opp0 := 68725777237, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1954954, opp0 := 68725777237, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_957 : DagTree :=
  DagTree.entry 1892611 6296268 69818450960 [(2, .toTable 0)]

private noncomputable def p0_sub_958 : DagTree := DagTree.split p0_ent_956 69820341418 p0_ent_957

private noncomputable def p0_ent_959 : DagTree :=
  DagTree.entry 1851399 6402048 69818515528 [(0, .toTable 0)]

private noncomputable def p0_ent_960 : DagTree :=
  DagTree.entry 1851415 6402056 69818515552 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328151, opp0 := 6402120, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23179272, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593239, opp0 := 23179272, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 1080143880, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 68725878792, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 68725878792, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_961 : DagTree :=
  DagTree.entry 1851419 6402052 69818515552 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_962 : DagTree := DagTree.split p0_ent_960 69820366967 p0_ent_961

private noncomputable def p0_sub_963 : DagTree := DagTree.split p0_ent_959 69820366927 p0_sub_962

private noncomputable def p0_sub_964 : DagTree := DagTree.split p0_sub_958 69820343571 p0_sub_963

private noncomputable def p0_sub_965 : DagTree := DagTree.split p0_sub_955 69820337578 p0_sub_964

noncomputable def p0_chunk_966 : DagTree := p0_sub_965

noncomputable def p0_node_967 : DagTree := DagTree.split p0_chunk_948 69820337334 p0_chunk_966

noncomputable def p0_node_968 : DagTree := DagTree.split p0_node_930 69820334314 p0_node_967

private noncomputable def p0_ent_969 : DagTree :=
  DagTree.entry 1851421 6402050 69818515552 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 4259840⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68721328157, opp0 := 6402114, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 2131480⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23179266, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075593245, opp0 := 23179266, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 512, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 1080143874, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 68725878786, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 68725878786, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_970 : DagTree :=
  DagTree.entry 1851547 6402116 69818515744 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 23179332, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 23179332, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 1080143940, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 1080143940, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68725878852, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68725878852, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_971 : DagTree := DagTree.split p0_ent_969 69820366973 p0_ent_970

private noncomputable def p0_ent_972 : DagTree :=
  DagTree.entry 1851610 6402053 69818515744 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 23179269, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 23179269, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 1080143877, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 1080143877, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68725878789, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68725878789, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_973 : DagTree :=
  DagTree.entry 1884166 6369281 69818515528 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 6369345, next0 := 70892257416, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23146497, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075625990, opp0 := 23146497, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080111105, next0 := 70909034568, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 1080111105, next0 := 70909034568, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884230, opp0 := 68725846017, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1884230, opp0 := 68725846017, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_974 : DagTree := DagTree.split p0_ent_972 69820367354 p0_ent_973

private noncomputable def p0_sub_975 : DagTree := DagTree.split p0_sub_971 69820367291 p0_sub_974

private noncomputable def p0_ent_976 : DagTree :=
  DagTree.entry 1884182 6369289 69818515552 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 6369353, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23146505, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075626006, opp0 := 23146505, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080111113, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 1080111113, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884246, opp0 := 68725846025, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1884246, opp0 := 68725846025, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_977 : DagTree :=
  DagTree.entry 1884186 6369285 69818515552 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 6369349, next0 := 70892257440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23146501, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075626010, opp0 := 23146501, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080111109, next0 := 70909034592, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 1080111109, next0 := 70909034592, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884250, opp0 := 68725846021, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1884250, opp0 := 68725846021, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_978 : DagTree := DagTree.split p0_ent_976 69820399734 p0_ent_977

private noncomputable def p0_ent_979 : DagTree :=
  DagTree.entry 1884307 6369356 69818515744 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 23146572, next0 := 69835293216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 23146572, next0 := 69835293216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 1080111180, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1884563, opp0 := 68725846092, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1884563, opp0 := 68725846092, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_980 : DagTree :=
  DagTree.entry 1892627 6361804 69818516512 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18669843, opp0 := 6362828, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 18669843, opp0 := 6362828, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1893651, opp0 := 23139020, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1893651, opp0 := 23139020, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1893651, opp0 := 1080103628, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1893651, opp0 := 1080103628, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1893651, opp0 := 68725838540, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1893651, opp0 := 68725838540, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_981 : DagTree :=
  DagTree.entry 5005632 3183232 69818450945 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 0), (4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 0)]

private noncomputable def p0_sub_982 : DagTree := DagTree.split p0_ent_980 69820409139 p0_ent_981

private noncomputable def p0_sub_983 : DagTree := DagTree.split p0_ent_979 69820400051 p0_sub_982

private noncomputable def p0_sub_984 : DagTree := DagTree.split p0_sub_978 69820399738 p0_sub_983

private noncomputable def p0_sub_985 : DagTree := DagTree.split p0_sub_975 69820399694 p0_sub_984

noncomputable def p0_chunk_986 : DagTree := p0_sub_985

private noncomputable def p0_ent_987 : DagTree :=
  DagTree.entry 5005633 3248768 69818516482 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p0_ent_988 : DagTree :=
  DagTree.entry 5005635 3249792 69818517508 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 6)]

private noncomputable def p0_sub_989 : DagTree := DagTree.split p0_ent_987 69823522115 p0_ent_988

private noncomputable def p0_ent_990 : DagTree :=
  DagTree.entry 5006657 3248770 69818517508 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p0_ent_991 : DagTree :=
  DagTree.entry 5038400 3216001 69818516482 [(0, .toTable 1)]

private noncomputable def p0_sub_992 : DagTree := DagTree.split p0_ent_990 69823524165 p0_ent_991

private noncomputable def p0_sub_993 : DagTree := DagTree.split p0_sub_989 69823523143 p0_sub_992

private noncomputable def p0_ent_994 : DagTree :=
  DagTree.entry 5039424 3216003 69818517508 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5039428, opp0 := 19993219, next0 := 69835294728, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5039428, opp0 := 19993219, next0 := 69835294728, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21816640, opp0 := 1076957827, next0 := 70909036548, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 21816640, opp0 := 1076957827, next0 := 70909036548, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21816640, opp0 := 68722692739, next0 := 138554771460, footprint := 33, threats := ⟨3221225475, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 21816640, opp0 := 68722692739, next0 := 138554771460, footprint := 94, threats := ⟨206209560768, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_995 : DagTree :=
  DagTree.entry 5071168 3183233 69818516482 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p0_sub_996 : DagTree := DagTree.split p0_ent_994 69823556932 p0_ent_995

private noncomputable def p0_ent_997 : DagTree :=
  DagTree.entry 5071168 3184256 69818517505 [(0, .toTable 0), (4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 0)]

private noncomputable def p0_ent_998 : DagTree :=
  DagTree.entry 5071170 3184257 69818517508 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 6)]

private noncomputable def p0_ent_999 : DagTree :=
  DagTree.entry 5072192 3183235 69818517508 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p0_sub_1000 : DagTree := DagTree.split p0_ent_998 69823588678 p0_ent_999

private noncomputable def p0_sub_1001 : DagTree := DagTree.split p0_ent_997 69823588673 p0_sub_1000

private noncomputable def p0_sub_1002 : DagTree := DagTree.split p0_sub_996 69823587650 p0_sub_1001

private noncomputable def p0_sub_1003 : DagTree := DagTree.split p0_sub_993 69823554882 p0_sub_1002

noncomputable def p0_chunk_1004 : DagTree := p0_sub_1003

noncomputable def p0_node_1005 : DagTree := DagTree.split p0_chunk_986 69823456577 p0_chunk_1004

private noncomputable def p0_ent_1006 : DagTree :=
  DagTree.entry 6029570 2097349 69818389000 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_1007 : DagTree :=
  DagTree.entry 6029578 2097861 69818389520 [(0, .toTable 1), (1, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_sub_1008 : DagTree := DagTree.split p0_ent_1006 69824418570 p0_ent_1007

private noncomputable def p0_ent_1009 : DagTree :=
  DagTree.entry 6030082 2097357 69818389520 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_1010 : DagTree :=
  DagTree.entry 6029594 2098885 69818390560 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033690, opp0 := 18876101, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033690, opp0 := 18876101, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1075840709, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725506330, opp0 := 1075840709, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_1011 : DagTree := DagTree.split p0_ent_1009 69824419602 p0_ent_1010

private noncomputable def p0_sub_1012 : DagTree := DagTree.split p0_sub_1008 69824419098 p0_sub_1011

private noncomputable def p0_ent_1013 : DagTree :=
  DagTree.entry 6030098 2098381 69818390560 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807314, opp0 := 2102477, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22807314, opp0 := 2102477, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034194, opp0 := 18875597, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034194, opp0 := 18875597, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_1014 : DagTree :=
  DagTree.entry 6030602 2097877 69818390560 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6034698, opp0 := 18875093, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6034698, opp0 := 18875093, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68725507338, opp0 := 1075839701, next0 := 139611609120, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68725507338, opp0 := 1075839701, next0 := 139611609120, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p0_sub_1015 : DagTree := DagTree.split p0_ent_1013 69824420658 p0_ent_1014

private noncomputable def p0_ent_1016 : DagTree :=
  DagTree.entry 6031106 2097373 69818390560 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22808322, opp0 := 2101469, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22808322, opp0 := 2101469, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6035202, opp0 := 18874589, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6035202, opp0 := 18874589, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_1017 : DagTree :=
  DagTree.entry 6029578 2101445 69818393104 [(2, .toTable 2)]

private noncomputable def p0_ent_1018 : DagTree :=
  DagTree.entry 6029837 2101714 69818393632 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807053, opp0 := 2102738, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22807053, opp0 := 2102738, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_1019 : DagTree := DagTree.split p0_ent_1017 69824422682 p0_ent_1018

private noncomputable def p0_sub_1020 : DagTree := DagTree.split p0_ent_1016 69824421666 p0_sub_1019

private noncomputable def p0_sub_1021 : DagTree := DagTree.split p0_sub_1015 69824421162 p0_sub_1020

private noncomputable def p0_sub_1022 : DagTree := DagTree.split p0_sub_1012 69824420154 p0_sub_1021

noncomputable def p0_chunk_1023 : DagTree := p0_sub_1022

private noncomputable def p0_ent_1024 : DagTree :=
  DagTree.entry 6029837 2102722 69818394640 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807053, opp0 := 2102738, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22807053, opp0 := 2102738, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029853, opp0 := 18879938, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029853, opp0 := 18879938, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1025 : DagTree :=
  DagTree.entry 6037779 2102988 69818402848 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (6, .toTable 4)]

private noncomputable def p0_sub_1026 : DagTree := DagTree.split p0_ent_1024 69824424477 p0_ent_1025

private noncomputable def p0_ent_1027 : DagTree :=
  DagTree.entry 6045698 2109445 69818417224 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p0_ent_1028 : DagTree :=
  DagTree.entry 6045706 2109509 69818417296 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22822922, opp0 := 1075851333, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 22822922, opp0 := 1075851333, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_1029 : DagTree := DagTree.split p0_ent_1027 69824462922 p0_ent_1028

private noncomputable def p0_sub_1030 : DagTree := DagTree.split p0_sub_1026 69824440627 p0_sub_1029

private noncomputable def p0_ent_1031 : DagTree :=
  DagTree.entry 6045762 2109453 69818417296 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 4), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p0_ent_1032 : DagTree :=
  DagTree.entry 6045778 2109581 69818417440 [(2, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p0_sub_1033 : DagTree := DagTree.split p0_ent_1031 69824463058 p0_ent_1032

private noncomputable def p0_ent_1034 : DagTree :=
  DagTree.entry 6045962 2109637 69818417680 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1035 : DagTree :=
  DagTree.entry 6045706 2142213 69818450000 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1036 : DagTree :=
  DagTree.entry 6078530 2109469 69818450080 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22855746, opp0 := 2175005, next0 := 69835292832, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22855746, opp0 := 2175005, next0 := 69835292832, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075851293, next0 := 70908969120, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 22855746, opp0 := 1075851293, next0 := 70908969120, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6144066, opp0 := 68721586205, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6144066, opp0 := 68721586205, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1037 : DagTree := DagTree.split p0_ent_1035 69824495706 p0_ent_1036

private noncomputable def p0_sub_1038 : DagTree := DagTree.split p0_ent_1034 69824463642 p0_sub_1037

private noncomputable def p0_sub_1039 : DagTree := DagTree.split p0_sub_1033 69824463218 p0_sub_1038

private noncomputable def p0_sub_1040 : DagTree := DagTree.split p0_sub_1030 69824463002 p0_sub_1039

noncomputable def p0_chunk_1041 : DagTree := p0_sub_1040

noncomputable def p0_node_1042 : DagTree := DagTree.split p0_chunk_1023 69824423469 p0_chunk_1041

noncomputable def p0_node_1043 : DagTree := DagTree.split p0_node_1005 69823589700 p0_node_1042

noncomputable def p0_node_1044 : DagTree := DagTree.split p0_node_968 69820366971 p0_node_1043

private noncomputable def p0_ent_1045 : DagTree :=
  DagTree.entry 6062107 2191556 69818515744 [(1, .toTable 1)]

private noncomputable def p0_ent_1046 : DagTree :=
  DagTree.entry 6062619 2191812 69818516512 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22839835, opp0 := 2192836, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22839835, opp0 := 2192836, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063643, opp0 := 18969028, next0 := 69835294752, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6063643, opp0 := 18969028, next0 := 69835294752, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063643, opp0 := 1075933636, next0 := 70892259360, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063643, opp0 := 1075933636, next0 := 70892259360, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063643, opp0 := 68721668548, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063643, opp0 := 68721668548, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1047 : DagTree := DagTree.split p0_ent_1045 69824577851 p0_ent_1046

private noncomputable def p0_ent_1048 : DagTree :=
  DagTree.entry 6111314 2142349 69818515744 [(4, .toTable 5), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p0_ent_1049 : DagTree :=
  DagTree.entry 1335296 17305600 69828902977 [(0, .toTable 2), (1, .toMirror 5), (2, .toMirror 6), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_1050 : DagTree := DagTree.split p0_ent_1048 69824627058 p0_ent_1049

private noncomputable def p0_sub_1051 : DagTree := DagTree.split p0_sub_1047 69824579131 p0_sub_1050

private noncomputable def p0_ent_1052 : DagTree :=
  DagTree.entry 1368064 17305601 69828935746 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1368128, opp0 := 17371137, next0 := 69829001346, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1368128, opp0 := 17371137, next0 := 69829001346, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1053 : DagTree :=
  DagTree.entry 1835008 16777217 69828874306 [(3, .toTable 0)]

private noncomputable def p0_sub_1054 : DagTree := DagTree.split p0_ent_1052 69830303810 p0_ent_1053

private noncomputable def p0_ent_1055 : DagTree :=
  DagTree.entry 1835008 16777280 69828874369 [(3, .toTable 0)]

private noncomputable def p0_ent_1056 : DagTree :=
  DagTree.entry 811200 19927041 69831000322 []

private noncomputable def p0_sub_1057 : DagTree := DagTree.split p0_ent_1055 69830709377 p0_ent_1056

private noncomputable def p0_sub_1058 : DagTree := DagTree.split p0_sub_1054 69830709314 p0_sub_1057

private noncomputable def p0_sub_1059 : DagTree := DagTree.split p0_sub_1051 69830238273 p0_sub_1058

noncomputable def p0_chunk_1060 : DagTree := p0_sub_1059

private noncomputable def p0_ent_1061 : DagTree :=
  DagTree.entry 844096 19927169 69831033346 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5038400, opp0 := 19992705, next0 := 69835293186, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5038400, opp0 := 19992705, next0 := 69835293186, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1062 : DagTree :=
  DagTree.entry 1335360 19402752 69831000193 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 5), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p0_sub_1063 : DagTree := DagTree.split p0_ent_1061 69831877442 p0_ent_1062

private noncomputable def p0_ent_1064 : DagTree :=
  DagTree.entry 1335361 19402880 69831000322 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1335617, opp0 := 23597184, next0 := 69835194882, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1335617, opp0 := 23597184, next0 := 69835194882, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p0_ent_1065 : DagTree :=
  DagTree.entry 1335365 19402882 69831000328 [(1, .toTable 2)]

private noncomputable def p0_sub_1066 : DagTree := DagTree.split p0_ent_1064 69832335683 p0_ent_1065

private noncomputable def p0_sub_1067 : DagTree := DagTree.split p0_sub_1063 69832335553 p0_sub_1066

private noncomputable def p0_ent_1068 : DagTree :=
  DagTree.entry 1335617 19435648 69831033346 [(1, .toTable 5), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5529921, opp0 := 19501184, next0 := 69835293186, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5529921, opp0 := 19501184, next0 := 69835293186, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1401153, opp0 := 23629952, next0 := 69835293186, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1401153, opp0 := 23629952, next0 := 69835293186, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p0_ent_1069 : DagTree :=
  DagTree.entry 1368128 19402753 69831032962 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5562432, opp0 := 19468289, next0 := 69835292802, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5562432, opp0 := 19468289, next0 := 69835292802, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1070 : DagTree := DagTree.split p0_ent_1068 69832368963 p0_ent_1069

private noncomputable def p0_ent_1071 : DagTree :=
  DagTree.entry 1368129 19403136 69831033346 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5562433, opp0 := 19468672, next0 := 69835293186, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5562433, opp0 := 19468672, next0 := 69835293186, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1072 : DagTree :=
  DagTree.entry 1368133 19403138 69831033352 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5562437, opp0 := 19468674, next0 := 69835293192, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5562437, opp0 := 19468674, next0 := 69835293192, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1073 : DagTree :=
  DagTree.entry 1835010 18874369 69830971460 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_1074 : DagTree := DagTree.split p0_ent_1072 69832401485 p0_ent_1073

private noncomputable def p0_sub_1075 : DagTree := DagTree.split p0_ent_1071 69832401475 p0_sub_1074

private noncomputable def p0_sub_1076 : DagTree := DagTree.split p0_sub_1070 69832401090 p0_sub_1075

private noncomputable def p0_sub_1077 : DagTree := DagTree.split p0_sub_1067 69832335693 p0_sub_1076

noncomputable def p0_chunk_1078 : DagTree := p0_sub_1077

noncomputable def p0_node_1079 : DagTree := DagTree.split p0_chunk_1060 69831811522 p0_chunk_1078

private noncomputable def p0_ent_1080 : DagTree :=
  DagTree.entry 1835018 18874373 69830971472 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_1081 : DagTree :=
  DagTree.entry 1835009 18874432 69830971522 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_1082 : DagTree := DagTree.split p0_ent_1080 69832806490 p0_ent_1081

private noncomputable def p0_ent_1083 : DagTree :=
  DagTree.entry 1835014 18874433 69830971528 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p0_ent_1084 : DagTree :=
  DagTree.entry 1835030 18874441 69830971552 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_sub_1085 : DagTree := DagTree.split p0_ent_1083 69832806542 p0_ent_1084

private noncomputable def p0_sub_1086 : DagTree := DagTree.split p0_sub_1082 69832806531 p0_sub_1085

private noncomputable def p0_ent_1087 : DagTree :=
  DagTree.entry 1835034 18874437 69830971552 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p0_ent_1088 : DagTree :=
  DagTree.entry 1835082 18874389 69830971552 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_1089 : DagTree := DagTree.split p0_ent_1087 69832806586 p0_ent_1088

private noncomputable def p0_ent_1090 : DagTree :=
  DagTree.entry 1835022 18874561 69830971664 [(0, .toTable 1)]

private noncomputable def p0_ent_1091 : DagTree :=
  DagTree.entry 1835265 18874560 69830971906 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029569, opp0 := 18878656, next0 := 69835170306, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029569, opp0 := 18878656, next0 := 69835170306, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (4, .toTable 3), (5, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1092 : DagTree :=
  DagTree.entry 1835278 18874577 69830971936 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577102, opp0 := 68738351313, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565953, 65, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577102, opp0 := 68738351313, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1093 : DagTree := DagTree.split p0_ent_1091 69832807171 p0_ent_1092

private noncomputable def p0_sub_1094 : DagTree := DagTree.split p0_ent_1090 69832806686 p0_sub_1093

private noncomputable def p0_sub_1095 : DagTree := DagTree.split p0_sub_1089 69832806634 p0_sub_1094

private noncomputable def p0_sub_1096 : DagTree := DagTree.split p0_sub_1086 69832806582 p0_sub_1095

noncomputable def p0_chunk_1097 : DagTree := p0_sub_1096

private noncomputable def p0_ent_1098 : DagTree :=
  DagTree.entry 1835286 18874569 69830971936 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6029590, opp0 := 18878665, next0 := 69835170336, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6029590, opp0 := 18878665, next0 := 69835170336, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577110, opp0 := 68738351305, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577110, opp0 := 68738351305, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1099 : DagTree :=
  DagTree.entry 1835290 18874565 69830971936 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_1100 : DagTree := DagTree.split p0_ent_1098 69832807222 p0_ent_1099

private noncomputable def p0_ent_1101 : DagTree :=
  DagTree.entry 1835338 18874517 69830971936 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_1102 : DagTree :=
  DagTree.entry 1835278 18875073 69830972432 [(0, .toTable 1)]

private noncomputable def p0_sub_1103 : DagTree := DagTree.split p0_ent_1101 69832807274 p0_ent_1102

private noncomputable def p0_sub_1104 : DagTree := DagTree.split p0_sub_1100 69832807226 p0_sub_1103

private noncomputable def p0_ent_1105 : DagTree :=
  DagTree.entry 1835778 18874561 69830972420 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_1106 : DagTree :=
  DagTree.entry 1835786 18874565 69830972432 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_sub_1107 : DagTree := DagTree.split p0_ent_1105 69832808198 p0_ent_1106

private noncomputable def p0_ent_1108 : DagTree :=
  DagTree.entry 1835782 18875585 69830973448 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030086, opp0 := 18879681, next0 := 69835171848, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030086, opp0 := 18879681, next0 := 69835171848, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68738352321, next0 := 139624192008, footprint := 12, threats := ⟨798720, 565441, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68738352321, next0 := 139624192008, footprint := 115, threats := ⟨209429987523, 7690014, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1109 : DagTree :=
  DagTree.entry 1835798 18875593 69830973472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030102, opp0 := 18879689, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030102, opp0 := 18879689, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68738352329, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565441, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68738352329, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690014, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1110 : DagTree :=
  DagTree.entry 1835802 18875589 69830973472 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030106, opp0 := 68738352325, next0 := 138554644512, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6030106, opp0 := 68738352325, next0 := 138554644512, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1111 : DagTree := DagTree.split p0_ent_1109 69832809270 p0_ent_1110

private noncomputable def p0_sub_1112 : DagTree := DagTree.split p0_ent_1108 69832809230 p0_sub_1111

private noncomputable def p0_sub_1113 : DagTree := DagTree.split p0_sub_1107 69832808218 p0_sub_1112

private noncomputable def p0_sub_1114 : DagTree := DagTree.split p0_sub_1104 69832807710 p0_sub_1113

noncomputable def p0_chunk_1115 : DagTree := p0_sub_1114

noncomputable def p0_node_1116 : DagTree := DagTree.split p0_chunk_1097 69832807214 p0_chunk_1115

noncomputable def p0_node_1117 : DagTree := DagTree.split p0_node_1079 69832806470 p0_node_1116

private noncomputable def p0_ent_1118 : DagTree :=
  DagTree.entry 1836302 18875089 69830973472 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075578126, opp0 := 68738351825, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565953, 65, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075578126, opp0 := 68738351825, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1119 : DagTree :=
  DagTree.entry 1836310 18875081 69830973472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030614, opp0 := 18879177, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030614, opp0 := 18879177, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075578134, opp0 := 68738351817, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075578134, opp0 := 68738351817, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1120 : DagTree := DagTree.split p0_ent_1118 69832809774 p0_ent_1119

private noncomputable def p0_ent_1121 : DagTree :=
  DagTree.entry 1836314 18875077 69830973472 [(3, .toTable 2), (4, .toTable 3), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 2)]

private noncomputable def p0_ent_1122 : DagTree :=
  DagTree.entry 1836362 18875029 69830973472 [(3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 2)]

private noncomputable def p0_sub_1123 : DagTree := DagTree.split p0_ent_1121 69832809786 p0_ent_1122

private noncomputable def p0_sub_1124 : DagTree := DagTree.split p0_sub_1120 69832809782 p0_sub_1123

private noncomputable def p0_ent_1125 : DagTree :=
  DagTree.entry 1836570 18874821 69830973472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030874, opp0 := 18878917, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030874, opp0 := 18878917, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075578394, opp0 := 68738351557, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565445, 65, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075578394, opp0 := 68738351557, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7690010, 798850, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1126 : DagTree :=
  DagTree.entry 1836810 18874581 69830973472 [(3, .toTable 2), (4, .toTable 3), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031114, opp0 := 68738351317, next0 := 138554644512, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031114, opp0 := 68738351317, next0 := 138554644512, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1127 : DagTree := DagTree.split p0_ent_1125 69832810042 p0_ent_1126

private noncomputable def p0_ent_1128 : DagTree :=
  DagTree.entry 1835275 18878660 69830976016 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p0_ent_1129 : DagTree :=
  DagTree.entry 1835795 18878668 69830976544 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6030099, opp0 := 18879692, next0 := 69835171872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6030099, opp0 := 18879692, next0 := 69835171872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1130 : DagTree :=
  DagTree.entry 1851403 18886724 69831000208 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593227, opp0 := 23081028, next0 := 70908936336, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1075593227, opp0 := 23081028, next0 := 70908936336, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851419, opp0 := 1092628548, next0 := 70904742048, footprint := 72, threats := ⟨206159216640, 798912, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1851419, opp0 := 1092628548, next0 := 70904742048, footprint := 55, threats := ⟨3271569603, 7456543, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_sub_1131 : DagTree := DagTree.split p0_ent_1129 69832812339 p0_ent_1130

private noncomputable def p0_sub_1132 : DagTree := DagTree.split p0_ent_1128 69832811291 p0_sub_1131

private noncomputable def p0_sub_1133 : DagTree := DagTree.split p0_sub_1127 69832810282 p0_sub_1132

private noncomputable def p0_sub_1134 : DagTree := DagTree.split p0_sub_1124 69832809834 p0_sub_1133

noncomputable def p0_chunk_1135 : DagTree := p0_sub_1134

private noncomputable def p0_ent_1136 : DagTree :=
  DagTree.entry 1856138 18882901 69831001120 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075597962, opp0 := 23077205, next0 := 70908937248, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1075597962, opp0 := 23077205, next0 := 70908937248, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857162, opp0 := 1092624725, next0 := 70904743968, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1857162, opp0 := 1092624725, next0 := 70904743968, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p0_ent_1137 : DagTree :=
  DagTree.entry 1884291 18886732 69831033104 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (4, .toTable 1), (5, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p0_sub_1138 : DagTree := DagTree.split p0_ent_1136 69832857258 p0_ent_1137

private noncomputable def p0_ent_1139 : DagTree :=
  DagTree.entry 1889418 18883413 69831034912 [(4, .toTable 4)]

private noncomputable def p0_ent_1140 : DagTree :=
  DagTree.entry 843840 24121344 69835227265 [(2, .toTable 4)]

private noncomputable def p0_sub_1141 : DagTree := DagTree.split p0_ent_1139 69832924330 p0_ent_1140

private noncomputable def p0_sub_1142 : DagTree := DagTree.split p0_sub_1138 69832917395 p0_sub_1141

private noncomputable def p0_ent_1143 : DagTree :=
  DagTree.entry 844608 24121473 69835228162 [(2, .toTable 4)]

private noncomputable def p0_ent_1144 : DagTree :=
  DagTree.entry 1368128 23597056 69835227265 [(2, .toTable 4)]

private noncomputable def p0_sub_1145 : DagTree := DagTree.split p0_ent_1143 69836072770 p0_ent_1144

private noncomputable def p0_ent_1146 : DagTree :=
  DagTree.entry 1835014 23068673 69835165768 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p0_ent_1147 : DagTree :=
  DagTree.entry 1835030 23068681 69835165792 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_1148 : DagTree :=
  DagTree.entry 1835034 23068677 69835165792 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_sub_1149 : DagTree := DagTree.split p0_ent_1147 69837000822 p0_ent_1148

private noncomputable def p0_sub_1150 : DagTree := DagTree.split p0_ent_1146 69837000782 p0_sub_1149

private noncomputable def p0_sub_1151 : DagTree := DagTree.split p0_sub_1145 69836595393 p0_sub_1150

private noncomputable def p0_sub_1152 : DagTree := DagTree.split p0_sub_1142 69836071105 p0_sub_1151

noncomputable def p0_chunk_1153 : DagTree := p0_sub_1152

noncomputable def p0_node_1154 : DagTree := DagTree.split p0_chunk_1135 69832851611 p0_chunk_1153

private noncomputable def p0_ent_1155 : DagTree :=
  DagTree.entry 1835022 23068737 69835165840 [(0, .toTable 1)]

private noncomputable def p0_ent_1156 : DagTree :=
  DagTree.entry 1835150 23068753 69835165984 [(1, .toTable 2), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 50))), (6, .toTable 2)]

private noncomputable def p0_sub_1157 : DagTree := DagTree.split p0_ent_1155 69837000862 p0_ent_1156

private noncomputable def p0_ent_1158 : DagTree :=
  DagTree.entry 1835158 23068745 69835165984 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p0_ent_1159 : DagTree :=
  DagTree.entry 1835162 23068741 69835165984 [(1, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p0_sub_1160 : DagTree := DagTree.split p0_ent_1158 69837001142 p0_ent_1159

private noncomputable def p0_sub_1161 : DagTree := DagTree.split p0_sub_1157 69837001134 p0_sub_1160

private noncomputable def p0_ent_1162 : DagTree :=
  DagTree.entry 1835210 23068693 69835165984 [(1, .toTable 2), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 50))), (6, .toTable 2)]

private noncomputable def p0_ent_1163 : DagTree :=
  DagTree.entry 1835271 23069376 69835166728 [(0, .toTable 0)]

private noncomputable def p0_sub_1164 : DagTree := DagTree.split p0_ent_1162 69837001194 p0_ent_1163

private noncomputable def p0_ent_1165 : DagTree :=
  DagTree.entry 1835287 23069384 69835166752 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577111, opp0 := 68742546120, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577111, opp0 := 68742546120, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1166 : DagTree :=
  DagTree.entry 1835291 23069380 69835166752 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p0_ent_1167 : DagTree :=
  DagTree.entry 1835293 23069378 69835166752 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577117, opp0 := 68742546114, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577117, opp0 := 68742546114, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1168 : DagTree := DagTree.split p0_ent_1166 69837002043 p0_ent_1167

private noncomputable def p0_sub_1169 : DagTree := DagTree.split p0_ent_1165 69837002039 p0_sub_1168

private noncomputable def p0_sub_1170 : DagTree := DagTree.split p0_sub_1164 69837001999 p0_sub_1169

private noncomputable def p0_sub_1171 : DagTree := DagTree.split p0_sub_1161 69837001146 p0_sub_1170

noncomputable def p0_chunk_1172 : DagTree := p0_sub_1171

private noncomputable def p0_ent_1173 : DagTree :=
  DagTree.entry 1835782 23068865 69835166728 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68742545601, next0 := 139628385288, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68742545601, next0 := 139628385288, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1174 : DagTree :=
  DagTree.entry 1835790 23068881 69835166752 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577614, opp0 := 68742545617, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577614, opp0 := 68742545617, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1175 : DagTree := DagTree.split p0_ent_1173 69837002510 p0_ent_1174

private noncomputable def p0_ent_1176 : DagTree :=
  DagTree.entry 1835798 23068873 69835166752 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 52))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68742545609, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68742545609, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_ent_1177 : DagTree :=
  DagTree.entry 1835802 23068869 69835166752 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577626, opp0 := 68742545605, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577626, opp0 := 68742545605, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p0_sub_1178 : DagTree := DagTree.split p0_ent_1176 69837002550 p0_ent_1177

private noncomputable def p0_sub_1179 : DagTree := DagTree.split p0_sub_1175 69837002542 p0_sub_1178

private noncomputable def p0_ent_1180 : DagTree :=
  DagTree.entry 1835850 23068821 69835166752 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p0_ent_1181 : DagTree :=
  DagTree.entry 1835790 23069889 69835167760 [(0, .toTable 2)]

private noncomputable def p0_sub_1182 : DagTree := DagTree.split p0_ent_1180 69837002602 p0_ent_1181

private noncomputable def p0_ent_1183 : DagTree :=
  DagTree.entry 1835293 23072962 69835170336 []

private noncomputable def p0_ent_1184 : DagTree :=
  DagTree.entry 1835413 23072842 69835170336 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944277, opp0 := 56627274, next0 := 69935833632, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68944277, opp0 := 56627274, next0 := 69935833632, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p0_ent_1185 : DagTree :=
  DagTree.entry 1839246 23069009 69835170336 [(2, .toTable 2)]

private noncomputable def p0_sub_1186 : DagTree := DagTree.split p0_ent_1184 69837005749 p0_ent_1185

private noncomputable def p0_sub_1187 : DagTree := DagTree.split p0_ent_1183 69837005629 p0_sub_1186

private noncomputable def p0_sub_1188 : DagTree := DagTree.split p0_sub_1182 69837003550 p0_sub_1187

private noncomputable def p0_sub_1189 : DagTree := DagTree.split p0_sub_1179 69837002554 p0_sub_1188

noncomputable def p0_chunk_1190 : DagTree := p0_sub_1189

noncomputable def p0_node_1191 : DagTree := DagTree.split p0_chunk_1172 69837002045 p0_chunk_1190

noncomputable def p0_node_1192 : DagTree := DagTree.split p0_node_1154 69837000826 p0_node_1191

noncomputable def p0_node_1193 : DagTree := DagTree.split p0_node_1117 69832809274 p0_node_1192

noncomputable def p0_node_1194 : DagTree := DagTree.split p0_node_1044 69824528610 p0_node_1193

noncomputable def p0_node_1195 : DagTree := DagTree.split p0_node_895 69820321462 p0_node_1194

noncomputable def p0_node_1196 : DagTree := DagTree.split p0_node_596 69820224795 p0_node_1195

noncomputable def part_0 : DagTree := p0_node_1196

end LeanC4PL.Exports.B7x5Draw1
