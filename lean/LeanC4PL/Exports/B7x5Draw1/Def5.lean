import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p5_ent_0 : DagTree :=
  DagTree.entry 3432525 3238563858 73052258464 []

private noncomputable def p5_ent_1 : DagTree :=
  DagTree.entry 3432533 3238563850 73052258464 []

private noncomputable def p5_sub_2 : DagTree := DagTree.split p5_ent_0 73055690989 p5_ent_1

private noncomputable def p5_ent_3 : DagTree :=
  DagTree.entry 3432769 3238563968 73052258818 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p5_ent_4 : DagTree :=
  DagTree.entry 3432771 3238564480 73052259332 []

private noncomputable def p5_sub_5 : DagTree := DagTree.split p5_ent_3 73055691587 p5_ent_4

private noncomputable def p5_sub_6 : DagTree := DagTree.split p5_sub_2 73055690997 p5_sub_5

private noncomputable def p5_ent_7 : DagTree :=
  DagTree.entry 3465216 3238531072 73052258369 [(2, .toMirror 5)]

private noncomputable def p5_ent_8 : DagTree :=
  DagTree.entry 3432477 3238629378 73052323936 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p5_sub_9 : DagTree := DagTree.split p5_ent_7 73055723585 p5_ent_8

private noncomputable def p5_ent_10 : DagTree :=
  DagTree.entry 3432771 3238629504 73052324356 []

private noncomputable def p5_ent_11 : DagTree :=
  DagTree.entry 3465602 3238596673 73052324356 []

private noncomputable def p5_sub_12 : DagTree := DagTree.split p5_ent_10 73055757127 p5_ent_11

private noncomputable def p5_sub_13 : DagTree := DagTree.split p5_sub_9 73055756413 p5_sub_12

private noncomputable def p5_sub_14 : DagTree := DagTree.split p5_sub_6 73055692103 p5_sub_13

noncomputable def p5_chunk_15 : DagTree := p5_sub_14

private noncomputable def p5_ent_16 : DagTree :=
  DagTree.entry 798940 3245342723 73056403744 []

private noncomputable def p5_ent_17 : DagTree :=
  DagTree.entry 1840910 3244294353 73056397344 []

private noncomputable def p5_sub_18 : DagTree := DagTree.split p5_ent_16 73057202684 p5_ent_17

private noncomputable def p5_ent_19 : DagTree :=
  DagTree.entry 1840922 3244294341 73056397344 []

private noncomputable def p5_ent_20 : DagTree :=
  DagTree.entry 3432477 3242758146 73056452704 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 524288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4298399773, opp0 := 3242823682, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p5_sub_21 : DagTree := DagTree.split p5_ent_19 73058238266 p5_ent_20

private noncomputable def p5_sub_22 : DagTree := DagTree.split p5_sub_18 73058238254 p5_sub_21

private noncomputable def p5_ent_23 : DagTree :=
  DagTree.entry 3432771 3242758272 73056453124 []

private noncomputable def p5_ent_24 : DagTree :=
  DagTree.entry 17608716 3224387587 73052258384 [(1, .toTable 1)]

private noncomputable def p5_sub_25 : DagTree := DagTree.split p5_ent_23 73059885895 p5_ent_24

private noncomputable def p5_ent_26 : DagTree :=
  DagTree.entry 17608844 3224387651 73052258576 []

private noncomputable def p5_ent_27 : DagTree :=
  DagTree.entry 17608732 3224453123 73052323936 [(1, .toTable 1)]

private noncomputable def p5_ent_28 : DagTree :=
  DagTree.entry 17608860 3224453187 73052324128 []

private noncomputable def p5_sub_29 : DagTree := DagTree.split p5_ent_27 73069932668 p5_ent_28

private noncomputable def p5_sub_30 : DagTree := DagTree.split p5_ent_26 73069867420 p5_sub_29

private noncomputable def p5_sub_31 : DagTree := DagTree.split p5_sub_25 73069867100 p5_sub_30

private noncomputable def p5_sub_32 : DagTree := DagTree.split p5_sub_22 73059885181 p5_sub_31

noncomputable def p5_chunk_33 : DagTree := p5_sub_32

noncomputable def p5_node_34 : DagTree := DagTree.split p5_chunk_15 73055789958 p5_chunk_33

private noncomputable def p5_ent_35 : DagTree :=
  DagTree.entry 17674252 3224387603 73052323936 [(1, .toTable 1)]

private noncomputable def p5_ent_36 : DagTree :=
  DagTree.entry 17674380 3224387667 73052324128 []

private noncomputable def p5_sub_37 : DagTree := DagTree.split p5_ent_35 73069998188 p5_ent_36

private noncomputable def p5_ent_38 : DagTree :=
  DagTree.entry 18112833 3223883904 73052258818 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p5_ent_39 : DagTree :=
  DagTree.entry 18112835 3223884416 73052259332 []

private noncomputable def p5_sub_40 : DagTree := DagTree.split p5_ent_38 73070371651 p5_ent_39

private noncomputable def p5_sub_41 : DagTree := DagTree.split p5_sub_37 73069998508 p5_sub_40

private noncomputable def p5_ent_42 : DagTree :=
  DagTree.entry 18129088 3223867392 73052258561 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toMirror 5), (6, .toTable 1)]

private noncomputable def p5_ent_43 : DagTree :=
  DagTree.entry 18129090 3223867393 73052258564 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_44 : DagTree := DagTree.split p5_ent_42 73070387649 p5_ent_43

private noncomputable def p5_ent_45 : DagTree :=
  DagTree.entry 18129217 3223867520 73052258818 [(0, .toTable 4), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p5_ent_46 : DagTree :=
  DagTree.entry 18129346 3223867397 73052258824 []

private noncomputable def p5_ent_47 : DagTree :=
  DagTree.entry 18129219 3223868032 73052259332 [(3, .toTable 1)]

private noncomputable def p5_sub_48 : DagTree := DagTree.split p5_ent_46 73070388170 p5_ent_47

private noncomputable def p5_sub_49 : DagTree := DagTree.split p5_ent_45 73070388035 p5_sub_48

private noncomputable def p5_sub_50 : DagTree := DagTree.split p5_sub_44 73070387654 p5_sub_49

private noncomputable def p5_sub_51 : DagTree := DagTree.split p5_sub_41 73070372167 p5_sub_50

noncomputable def p5_chunk_52 : DagTree := p5_sub_51

private noncomputable def p5_ent_53 : DagTree :=
  DagTree.entry 18112835 3223949440 73052324356 []

private noncomputable def p5_ent_54 : DagTree :=
  DagTree.entry 18129219 3223933056 73052324356 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313096515, opp0 := 3228127360, next0 := 77351485956, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4313096515, opp0 := 3228127360, next0 := 77351485956, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_55 : DagTree := DagTree.split p5_ent_53 73070437191 p5_ent_54

private noncomputable def p5_ent_56 : DagTree :=
  DagTree.entry 18129344 3223932928 73052324353 [(1, .toTable 1)]

private noncomputable def p5_ent_57 : DagTree :=
  DagTree.entry 18129346 3223932929 73052324356 []

private noncomputable def p5_sub_58 : DagTree := DagTree.split p5_ent_56 73070453697 p5_ent_57

private noncomputable def p5_sub_59 : DagTree := DagTree.split p5_sub_55 73070453575 p5_sub_58

private noncomputable def p5_ent_60 : DagTree :=
  DagTree.entry 18130368 3223933440 73052325889 [(4, .toTable 4)]

private noncomputable def p5_ent_61 : DagTree :=
  DagTree.entry 18616320 3223322625 73052201026 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p5_sub_62 : DagTree := DagTree.split p5_ent_60 73070456257 p5_ent_61

private noncomputable def p5_ent_63 : DagTree :=
  DagTree.entry 18628811 3223367956 73052258848 [(1, .toTable 5)]

private noncomputable def p5_ent_64 : DagTree :=
  DagTree.entry 19702017 3222294720 73052258818 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23896321, opp0 := 3222360256, next0 := 73056518658, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 23896321, opp0 := 3222360256, next0 := 73056518658, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4314669313, opp0 := 3226489024, next0 := 77351420418, footprint := 68, threats := ⟨206158442496, 0, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4314669313, opp0 := 3226489024, next0 := 77351420418, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23896321, opp0 := 71941771456, next0 := 141775929858, footprint := 36, threats := ⟨3221237760, 0, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 23896321, opp0 := 71941771456, next0 := 141775929858, footprint := 91, threats := ⟨206209548483, 8255455, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_65 : DagTree :=
  DagTree.entry 20209664 3221753857 73052225602 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_sub_66 : DagTree := DagTree.split p5_ent_64 73071960835 p5_ent_65

private noncomputable def p5_sub_67 : DagTree := DagTree.split p5_ent_63 73070887659 p5_sub_66

private noncomputable def p5_sub_68 : DagTree := DagTree.split p5_sub_62 73070817346 p5_sub_67

private noncomputable def p5_sub_69 : DagTree := DagTree.split p5_sub_59 73070453702 p5_sub_68

noncomputable def p5_chunk_70 : DagTree := p5_sub_69

noncomputable def p5_node_71 : DagTree := DagTree.split p5_chunk_52 73070388551 p5_chunk_70

noncomputable def p5_node_72 : DagTree := DagTree.split p5_node_34 73069932988 p5_node_71

private noncomputable def p5_ent_73 : DagTree :=
  DagTree.entry 20242432 3221753859 73052258372 [(2, .toTable 4)]

private noncomputable def p5_ent_74 : DagTree :=
  DagTree.entry 20242432 3221753921 73052258434 [(2, .toTable 4)]

private noncomputable def p5_sub_75 : DagTree := DagTree.split p5_ent_73 73072500804 p5_ent_74

private noncomputable def p5_ent_76 : DagTree :=
  DagTree.entry 17608732 3228581891 73056452704 [(1, .toTable 1)]

private noncomputable def p5_ent_77 : DagTree :=
  DagTree.entry 17608860 3228581955 73056452896 []

private noncomputable def p5_sub_78 : DagTree := DagTree.split p5_ent_76 73074061436 p5_ent_77

private noncomputable def p5_sub_79 : DagTree := DagTree.split p5_sub_75 73072500866 p5_sub_78

private noncomputable def p5_ent_80 : DagTree :=
  DagTree.entry 18112835 3228078208 73056453124 []

private noncomputable def p5_ent_81 : DagTree :=
  DagTree.entry 18129219 3228061824 73056453124 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313096515, opp0 := 3228127360, next0 := 77351485956, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4313096515, opp0 := 3228127360, next0 := 77351485956, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p5_sub_82 : DagTree := DagTree.split p5_ent_80 73074565959 p5_ent_81

private noncomputable def p5_ent_83 : DagTree :=
  DagTree.entry 18129344 3228061696 73056453121 [(1, .toTable 4)]

private noncomputable def p5_ent_84 : DagTree :=
  DagTree.entry 18129346 3228061697 73056453124 [(1, .toTable 4)]

private noncomputable def p5_sub_85 : DagTree := DagTree.split p5_ent_83 73074582465 p5_ent_84

private noncomputable def p5_sub_86 : DagTree := DagTree.split p5_sub_82 73074582343 p5_sub_85

private noncomputable def p5_sub_87 : DagTree := DagTree.split p5_sub_79 73074061756 p5_sub_86

noncomputable def p5_chunk_88 : DagTree := p5_sub_87

private noncomputable def p5_ent_89 : DagTree :=
  DagTree.entry 18130243 3228062336 73056454660 [(4, .toTable 4)]

private noncomputable def p5_ent_90 : DagTree :=
  DagTree.entry 20242432 3225948161 73056452674 [(2, .toTable 4)]

private noncomputable def p5_sub_91 : DagTree := DagTree.split p5_ent_89 73074584903 p5_ent_90

private noncomputable def p5_ent_92 : DagTree :=
  DagTree.entry 798734 3272605697 73083666512 [(0, .toTable 1)]

private noncomputable def p5_ent_93 : DagTree :=
  DagTree.entry 798798 3272605713 73083666592 []

private noncomputable def p5_sub_94 : DagTree := DagTree.split p5_ent_92 73084465246 p5_ent_93

private noncomputable def p5_sub_95 : DagTree := DagTree.split p5_sub_91 73076695106 p5_sub_94

private noncomputable def p5_ent_96 : DagTree :=
  DagTree.entry 1368261 3272151042 73083781384 []

private noncomputable def p5_ent_97 : DagTree :=
  DagTree.entry 1840910 3273654481 73085757472 []

private noncomputable def p5_sub_98 : DagTree := DagTree.split p5_ent_96 73085149645 p5_ent_97

private noncomputable def p5_ent_99 : DagTree :=
  DagTree.entry 1840922 3273654469 73085757472 []

private noncomputable def p5_ent_100 : DagTree :=
  DagTree.entry 3432477 3272118274 73085812832 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p5_ent_101 : DagTree :=
  DagTree.entry 3432541 3272183810 73085878432 []

private noncomputable def p5_sub_102 : DagTree := DagTree.split p5_ent_100 73089245309 p5_ent_101

private noncomputable def p5_sub_103 : DagTree := DagTree.split p5_ent_99 73087598394 p5_sub_102

private noncomputable def p5_sub_104 : DagTree := DagTree.split p5_sub_98 73087598382 p5_sub_103

private noncomputable def p5_sub_105 : DagTree := DagTree.split p5_sub_95 73084465390 p5_sub_104

noncomputable def p5_chunk_106 : DagTree := p5_sub_105

noncomputable def p5_node_107 : DagTree := DagTree.split p5_chunk_88 73074582470 p5_chunk_106

private noncomputable def p5_ent_108 : DagTree :=
  DagTree.entry 3432541 3276312578 73090007200 []

private noncomputable def p5_ent_109 : DagTree :=
  DagTree.entry 18129219 3257421952 73085813252 [(3, .toTable 4)]

private noncomputable def p5_sub_110 : DagTree := DagTree.split p5_ent_108 73093439741 p5_ent_109

private noncomputable def p5_ent_111 : DagTree :=
  DagTree.entry 18129344 3257421824 73085813249 [(1, .toTable 4)]

private noncomputable def p5_ent_112 : DagTree :=
  DagTree.entry 18129346 3257421825 73085813252 []

private noncomputable def p5_sub_113 : DagTree := DagTree.split p5_ent_111 73103942593 p5_ent_112

private noncomputable def p5_sub_114 : DagTree := DagTree.split p5_sub_110 73103942471 p5_sub_113

private noncomputable def p5_ent_115 : DagTree :=
  DagTree.entry 20242432 3255308289 73085812802 [(2, .toTable 4)]

private noncomputable def p5_ent_116 : DagTree :=
  DagTree.entry 22323521 3257421952 73090007554 [(0, .toTable 4)]

private noncomputable def p5_sub_117 : DagTree := DagTree.split p5_ent_115 73106055234 p5_ent_116

private noncomputable def p5_ent_118 : DagTree :=
  DagTree.entry 34353152 3239051264 73083666497 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (3, .toTable 1), (4, .toTable 1), (5, .toMirror 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p5_ent_119 : DagTree :=
  DagTree.entry 34369542 3239084041 73083715664 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p5_ent_120 : DagTree :=
  DagTree.entry 34369548 3239084035 73083715664 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 42))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p5_sub_121 : DagTree := DagTree.split p5_ent_119 73118085206 p5_ent_120

private noncomputable def p5_sub_122 : DagTree := DagTree.split p5_ent_118 73118019649 p5_sub_121

private noncomputable def p5_sub_123 : DagTree := DagTree.split p5_sub_117 73112331075 p5_sub_122

private noncomputable def p5_sub_124 : DagTree := DagTree.split p5_sub_114 73103942598 p5_sub_123

noncomputable def p5_chunk_125 : DagTree := p5_sub_124

private noncomputable def p5_ent_126 : DagTree :=
  DagTree.entry 34369620 3239084043 73083715744 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p5_ent_127 : DagTree :=
  DagTree.entry 34353216 3241148416 73085763713 []

private noncomputable def p5_sub_128 : DagTree := DagTree.split p5_ent_126 73118085364 p5_ent_127

private noncomputable def p5_ent_129 : DagTree :=
  DagTree.entry 34369612 3241181187 73085812880 []

private noncomputable def p5_ent_130 : DagTree :=
  DagTree.entry 34885639 3240632384 73085780104 [(0, .toTable 5)]

private noncomputable def p5_sub_131 : DagTree := DagTree.split p5_ent_129 73120182492 p5_ent_130

private noncomputable def p5_sub_132 : DagTree := DagTree.split p5_sub_128 73120116929 p5_sub_131

private noncomputable def p5_ent_133 : DagTree :=
  DagTree.entry 38563868 3241181251 73090007200 []

private noncomputable def p5_ent_134 : DagTree :=
  DagTree.entry 51666944 3221786624 73083715649 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toMirror 4), (4, .toTable 3), (5, .toMirror 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p5_sub_135 : DagTree := DagTree.split p5_ent_133 73128571068 p5_ent_134

private noncomputable def p5_ent_136 : DagTree :=
  DagTree.entry 51650624 3223851008 73085763713 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_137 : DagTree :=
  DagTree.entry 51650752 3223867392 73085780225 [(0, .toTable 4), (1, .toTable 2), (2, .toTable 3), (3, .toTable 1), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_138 : DagTree :=
  DagTree.entry 51667008 3223851009 73085780098 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_sub_139 : DagTree := DagTree.split p5_ent_137 73137430977 p5_ent_138

private noncomputable def p5_sub_140 : DagTree := DagTree.split p5_ent_136 73137414337 p5_sub_139

private noncomputable def p5_sub_141 : DagTree := DagTree.split p5_sub_135 73135382593 p5_sub_140

private noncomputable def p5_sub_142 : DagTree := DagTree.split p5_sub_132 73120665743 p5_sub_141

noncomputable def p5_chunk_143 : DagTree := p5_sub_142

noncomputable def p5_node_144 : DagTree := DagTree.split p5_chunk_125 73118085212 p5_chunk_143

noncomputable def p5_node_145 : DagTree := DagTree.split p5_node_107 73089310973 p5_node_144

noncomputable def p5_node_146 : DagTree := DagTree.split p5_node_72 73072435266 p5_node_145

private noncomputable def p5_ent_147 : DagTree :=
  DagTree.entry 51667008 3223851136 73085780225 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_148 : DagTree :=
  DagTree.entry 51683520 3223867648 73085813249 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_sub_149 : DagTree := DagTree.split p5_ent_147 73137447233 p5_ent_148

private noncomputable def p5_ent_150 : DagTree :=
  DagTree.entry 51683522 3223867649 73085813252 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p5_ent_151 : DagTree :=
  DagTree.entry 51683649 3223867522 73085813252 [(2, .toTable 4), (3, .toTable 5), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p5_sub_152 : DagTree := DagTree.split p5_ent_150 73137496774 p5_ent_151

private noncomputable def p5_sub_153 : DagTree := DagTree.split p5_sub_149 73137496769 p5_sub_152

private noncomputable def p5_ent_154 : DagTree :=
  DagTree.entry 51683905 3223867776 73085813762 [(1, .toTable 5)]

private noncomputable def p5_ent_155 : DagTree :=
  DagTree.entry 53764096 3221786625 73085812802 [(0, .toMirror 4), (1, .toMirror 4), (2, .toMirror 4), (3, .toMirror 4), (4, .toTable 0), (5, .toMirror 5), (6, .toMirror 4)]

private noncomputable def p5_sub_156 : DagTree := DagTree.split p5_ent_154 73137497667 p5_ent_155

private noncomputable def p5_ent_157 : DagTree :=
  DagTree.entry 53796864 3221819395 73085878340 [(0, .toTable 0), (1, .toTable 4), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_158 : DagTree :=
  DagTree.entry 53796872 3221819399 73085878352 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 4)]

private noncomputable def p5_sub_159 : DagTree := DagTree.split p5_ent_157 73139675204 p5_ent_158

private noncomputable def p5_sub_160 : DagTree := DagTree.split p5_sub_156 73139576898 p5_sub_159

private noncomputable def p5_sub_161 : DagTree := DagTree.split p5_sub_153 73137496901 p5_sub_160

noncomputable def p5_chunk_162 : DagTree := p5_sub_161

private noncomputable def p5_ent_163 : DagTree :=
  DagTree.entry 53796864 3221819457 73085878402 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 4), (4, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_164 : DagTree :=
  DagTree.entry 51651008 3228061696 73089974785 [(1, .toTable 2)]

private noncomputable def p5_sub_165 : DagTree := DagTree.split p5_ent_163 73139675266 p5_ent_164

private noncomputable def p5_ent_166 : DagTree :=
  DagTree.entry 51667008 3228045312 73089974401 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_167 : DagTree :=
  DagTree.entry 51683776 3228062208 73090008065 [(1, .toTable 4)]

private noncomputable def p5_sub_168 : DagTree := DagTree.split p5_ent_166 73141641409 p5_ent_167

private noncomputable def p5_sub_169 : DagTree := DagTree.split p5_sub_165 73141625793 p5_sub_168

private noncomputable def p5_ent_170 : DagTree :=
  DagTree.entry 51683778 3228062209 73090008068 [(1, .toTable 4)]

private noncomputable def p5_ent_171 : DagTree :=
  DagTree.entry 53796864 3226013697 73090072642 [(0, .toTable 4), (1, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_sub_172 : DagTree := DagTree.split p5_ent_170 73141691846 p5_ent_171

private noncomputable def p5_ent_173 : DagTree :=
  DagTree.entry 55845056 3223900160 73090007297 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_ent_174 : DagTree :=
  DagTree.entry 55845568 3223900416 73090008065 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p5_ent_175 : DagTree :=
  DagTree.entry 55910592 3223900161 73090072834 [(0, .toTable 1), (1, .toTable 1), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p5_sub_176 : DagTree := DagTree.split p5_ent_174 73145853633 p5_ent_175

private noncomputable def p5_sub_177 : DagTree := DagTree.split p5_ent_173 73145852353 p5_sub_176

private noncomputable def p5_sub_178 : DagTree := DagTree.split p5_sub_172 73143869506 p5_sub_177

private noncomputable def p5_sub_179 : DagTree := DagTree.split p5_sub_169 73141691841 p5_sub_178

noncomputable def p5_chunk_180 : DagTree := p5_sub_179

noncomputable def p5_node_181 : DagTree := DagTree.split p5_chunk_162 73139675224 p5_chunk_180

private noncomputable def p5_ent_182 : DagTree :=
  DagTree.entry 55910848 3223900163 73090073092 [(1, .toMirror 6)]

private noncomputable def p5_ent_183 : DagTree :=
  DagTree.entry 55911104 3223900417 73090073602 [(0, .toTable 4), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68775387840, opp0 := 3223901441, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68775387840, opp0 := 3223901441, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p5_sub_184 : DagTree := DagTree.split p5_ent_182 73145983940 p5_ent_183

private noncomputable def p5_ent_185 : DagTree :=
  DagTree.entry 55911104 3223901440 73090074625 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68775387840, opp0 := 3223901441, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 68775387840, opp0 := 3223901441, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p5_ent_186 : DagTree :=
  DagTree.entry 34353216 3306160128 73150775425 []

private noncomputable def p5_sub_187 : DagTree := DagTree.split p5_ent_185 73145985729 p5_ent_186

private noncomputable def p5_sub_188 : DagTree := DagTree.split p5_sub_184 73145984706 p5_sub_187

private noncomputable def p5_ent_189 : DagTree :=
  DagTree.entry 34369612 3306192899 73150824592 []

private noncomputable def p5_ent_190 : DagTree :=
  DagTree.entry 36466694 3306192905 73152921680 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 82))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 82))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 82))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 98))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p5_sub_191 : DagTree := DagTree.split p5_ent_189 73185194204 p5_ent_190

private noncomputable def p5_ent_192 : DagTree :=
  DagTree.entry 36970881 3305640000 73152872962 [(2, .toTable 1)]

private noncomputable def p5_ent_193 : DagTree :=
  DagTree.entry 36974604 3305635843 73152872528 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (3, .toTable 0), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_194 : DagTree :=
  DagTree.entry 36974668 3305635859 73152872608 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p5_sub_195 : DagTree := DagTree.split p5_ent_193 73189847132 p5_ent_194

private noncomputable def p5_sub_196 : DagTree := DagTree.split p5_ent_192 73189843843 p5_sub_195

private noncomputable def p5_sub_197 : DagTree := DagTree.split p5_sub_191 73189388374 p5_sub_196

private noncomputable def p5_sub_198 : DagTree := DagTree.split p5_sub_188 73185128641 p5_sub_197

noncomputable def p5_chunk_199 : DagTree := p5_sub_198

private noncomputable def p5_ent_200 : DagTree :=
  DagTree.entry 36974676 3305635851 73152872608 [(4, .toTable 2)]

private noncomputable def p5_ent_201 : DagTree :=
  DagTree.entry 36971393 3305656384 73152889858 [(1, .toTable 2)]

private noncomputable def p5_sub_202 : DagTree := DagTree.split p5_ent_200 73189847284 p5_ent_201

private noncomputable def p5_ent_203 : DagTree :=
  DagTree.entry 36986886 3305639937 73152888904 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_204 : DagTree :=
  DagTree.entry 36986902 3305639945 73152888928 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_205 : DagTree := DagTree.split p5_ent_203 73189875790 p5_ent_204

private noncomputable def p5_sub_206 : DagTree := DagTree.split p5_sub_202 73189861251 p5_sub_205

private noncomputable def p5_ent_207 : DagTree :=
  DagTree.entry 36986906 3305639941 73152888928 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_208 : DagTree :=
  DagTree.entry 36986894 3305640001 73152888976 [(0, .toTable 1)]

private noncomputable def p5_sub_209 : DagTree := DagTree.split p5_ent_207 73189875834 p5_ent_208

private noncomputable def p5_ent_210 : DagTree :=
  DagTree.entry 36987022 3305640017 73152889120 [(1, .toTable 2)]

private noncomputable def p5_ent_211 : DagTree :=
  DagTree.entry 36987030 3305640009 73152889120 [(1, .toTable 1)]

private noncomputable def p5_ent_212 : DagTree :=
  DagTree.entry 36987034 3305640005 73152889120 [(1, .toTable 2)]

private noncomputable def p5_sub_213 : DagTree := DagTree.split p5_ent_211 73189876150 p5_ent_212

private noncomputable def p5_sub_214 : DagTree := DagTree.split p5_ent_210 73189876142 p5_sub_213

private noncomputable def p5_sub_215 : DagTree := DagTree.split p5_sub_209 73189875870 p5_sub_214

private noncomputable def p5_sub_216 : DagTree := DagTree.split p5_sub_206 73189875830 p5_sub_215

noncomputable def p5_chunk_217 : DagTree := p5_sub_216

noncomputable def p5_node_218 : DagTree := DagTree.split p5_chunk_199 73189847276 p5_chunk_217

noncomputable def p5_node_219 : DagTree := DagTree.split p5_node_181 73145983426 p5_node_218

private noncomputable def p5_ent_220 : DagTree :=
  DagTree.entry 36987542 3305640265 73152889888 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p5_ent_221 : DagTree :=
  DagTree.entry 36986894 3305672705 73152921680 [(0, .toTable 1)]

private noncomputable def p5_sub_222 : DagTree := DagTree.split p5_ent_220 73189877430 p5_ent_221

private noncomputable def p5_ent_223 : DagTree :=
  DagTree.entry 36986958 3305672721 73152921760 [(4, .toTable 4)]

private noncomputable def p5_ent_224 : DagTree :=
  DagTree.entry 36986966 3305672713 73152921760 [(4, .toTable 1)]

private noncomputable def p5_sub_225 : DagTree := DagTree.split p5_ent_223 73189908718 p5_ent_224

private noncomputable def p5_sub_226 : DagTree := DagTree.split p5_sub_222 73189908574 p5_sub_225

private noncomputable def p5_ent_227 : DagTree :=
  DagTree.entry 36986970 3305672709 73152921760 [(4, .toTable 1)]

private noncomputable def p5_ent_228 : DagTree :=
  DagTree.entry 37004161 3305657408 73152923650 [(4, .toTable 3)]

private noncomputable def p5_sub_229 : DagTree := DagTree.split p5_ent_227 73189908730 p5_ent_228

private noncomputable def p5_ent_230 : DagTree :=
  DagTree.entry 37019790 3305640273 73152922144 []

private noncomputable def p5_ent_231 : DagTree :=
  DagTree.entry 37019802 3305640261 73152922144 []

private noncomputable def p5_ent_232 : DagTree :=
  DagTree.entry 37020310 3305641289 73152923680 []

private noncomputable def p5_sub_233 : DagTree := DagTree.split p5_ent_231 73189941946 p5_ent_232

private noncomputable def p5_sub_234 : DagTree := DagTree.split p5_ent_230 73189941934 p5_sub_233

private noncomputable def p5_sub_235 : DagTree := DagTree.split p5_sub_229 73189927811 p5_sub_234

private noncomputable def p5_sub_236 : DagTree := DagTree.split p5_sub_226 73189908726 p5_sub_235

noncomputable def p5_chunk_237 : DagTree := p5_sub_236

private noncomputable def p5_ent_238 : DagTree :=
  DagTree.entry 37020544 3305641025 73152923650 []

private noncomputable def p5_ent_239 : DagTree :=
  DagTree.entry 36963997 3309834562 73157060640 [(4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p5_sub_240 : DagTree := DagTree.split p5_ent_238 73189944194 p5_ent_239

private noncomputable def p5_ent_241 : DagTree :=
  DagTree.entry 36970503 3309834240 73157066824 [(0, .toTable 0)]

private noncomputable def p5_ent_242 : DagTree :=
  DagTree.entry 36970519 3309834248 73157066848 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_243 : DagTree := DagTree.split p5_ent_241 73194037327 p5_ent_242

private noncomputable def p5_sub_244 : DagTree := DagTree.split p5_sub_240 73194024637 p5_sub_243

private noncomputable def p5_ent_245 : DagTree :=
  DagTree.entry 36970523 3309834244 73157066848 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_246 : DagTree :=
  DagTree.entry 36970525 3309834242 73157066848 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_247 : DagTree := DagTree.split p5_ent_245 73194037371 p5_ent_246

private noncomputable def p5_ent_248 : DagTree :=
  DagTree.entry 36970651 3309834308 73157067040 []

private noncomputable def p5_ent_249 : DagTree :=
  DagTree.entry 36970653 3309834306 73157067040 []

private noncomputable def p5_ent_250 : DagTree :=
  DagTree.entry 36974620 3309830147 73157066848 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 3309846531, next0 := 77452050528, footprint := 66, threats := ⟨206158430400, 0, 524290, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 3309846531, next0 := 77452050528, footprint := 61, threats := ⟨3272355843, 8255455, 274625, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72029306883, next0 := 146171510880, footprint := 6, threats := ⟨12480, 2, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72029306883, next0 := 146171510880, footprint := 121, threats := ⟨209430773763, 8255453, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_251 : DagTree := DagTree.split p5_ent_249 73194037693 p5_ent_250

private noncomputable def p5_sub_252 : DagTree := DagTree.split p5_ent_248 73194037691 p5_sub_251

private noncomputable def p5_sub_253 : DagTree := DagTree.split p5_sub_247 73194037373 p5_sub_252

private noncomputable def p5_sub_254 : DagTree := DagTree.split p5_sub_244 73194037367 p5_sub_253

noncomputable def p5_chunk_255 : DagTree := p5_sub_254

noncomputable def p5_node_256 : DagTree := DagTree.split p5_chunk_237 73189943990 p5_chunk_255

private noncomputable def p5_ent_257 : DagTree :=
  DagTree.entry 36986894 3309834241 73157083216 [(0, .toTable 1)]

private noncomputable def p5_ent_258 : DagTree :=
  DagTree.entry 36986903 3309834312 73157083296 []

private noncomputable def p5_sub_259 : DagTree := DagTree.split p5_ent_257 73194070110 p5_ent_258

private noncomputable def p5_ent_260 : DagTree :=
  DagTree.entry 36986958 3309834257 73157083296 [(4, .toTable 4)]

private noncomputable def p5_ent_261 : DagTree :=
  DagTree.entry 36986966 3309834249 73157083296 [(4, .toTable 1)]

private noncomputable def p5_sub_262 : DagTree := DagTree.split p5_ent_260 73194070254 p5_ent_261

private noncomputable def p5_sub_263 : DagTree := DagTree.split p5_sub_259 73194070199 p5_sub_262

private noncomputable def p5_ent_264 : DagTree :=
  DagTree.entry 36986970 3309834245 73157083296 [(4, .toTable 1)]

private noncomputable def p5_ent_265 : DagTree :=
  DagTree.entry 37020310 3309834569 73157116960 []

private noncomputable def p5_sub_266 : DagTree := DagTree.split p5_ent_264 73194070266 p5_ent_265

private noncomputable def p5_ent_267 : DagTree :=
  DagTree.entry 41181338 3305672773 73157116192 [(1, .toTable 4)]

private noncomputable def p5_ent_268 : DagTree :=
  DagTree.entry 41181846 3305673033 73157116960 [(1, .toTable 2), (2, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_ent_269 : DagTree :=
  DagTree.entry 41213958 3305705537 73157181576 [(0, .toTable 0), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631148550, opp0 := 7600672833, next0 := 86042083464, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631148550, opp0 := 7600672833, next0 := 86042083464, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p5_sub_270 : DagTree := DagTree.split p5_ent_268 73198298806 p5_ent_269

private noncomputable def p5_sub_271 : DagTree := DagTree.split p5_ent_267 73198297530 p5_sub_270

private noncomputable def p5_sub_272 : DagTree := DagTree.split p5_sub_266 73194137270 p5_sub_271

private noncomputable def p5_sub_273 : DagTree := DagTree.split p5_sub_263 73194070262 p5_sub_272

noncomputable def p5_chunk_274 : DagTree := p5_sub_273

private noncomputable def p5_ent_275 : DagTree :=
  DagTree.entry 41213974 3305705545 73157181600 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631148566, opp0 := 7600672841, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631148566, opp0 := 7600672841, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_276 : DagTree :=
  DagTree.entry 41213978 3305705541 73157181600 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631148570, opp0 := 7600672837, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631148570, opp0 := 7600672837, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41214106, opp0 := 72025182277, next0 := 141876658464, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41214106, opp0 := 72025182277, next0 := 141876658464, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_277 : DagTree := DagTree.split p5_ent_275 73198395574 p5_ent_276

private noncomputable def p5_ent_278 : DagTree :=
  DagTree.entry 41247382 3305674057 73157183520 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631181974, opp0 := 7600641353, next0 := 86042085408, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631181974, opp0 := 7600641353, next0 := 86042085408, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p5_ent_279 : DagTree :=
  DagTree.entry 51642572 3288862723 73150767376 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 6), (4, .toTable 1), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p5_sub_280 : DagTree := DagTree.split p5_ent_278 73198430902 p5_ent_279

private noncomputable def p5_sub_281 : DagTree := DagTree.split p5_sub_277 73198395578 p5_sub_280

private noncomputable def p5_ent_282 : DagTree :=
  DagTree.entry 51642828 3288862739 73150767648 []

private noncomputable def p5_ent_283 : DagTree :=
  DagTree.entry 51642836 3288862731 73150767648 [(1, .toTable 2)]

private noncomputable def p5_sub_284 : DagTree := DagTree.split p5_ent_282 73202410476 p5_ent_283

private noncomputable def p5_ent_285 : DagTree :=
  DagTree.entry 51642828 3288870915 73150775824 []

private noncomputable def p5_ent_286 : DagTree :=
  DagTree.entry 51651028 3288863243 73150776352 []

private noncomputable def p5_ent_287 : DagTree :=
  DagTree.entry 51660224 3288871425 73150793730 [(2, .toTable 3)]

private noncomputable def p5_sub_288 : DagTree := DagTree.split p5_ent_286 73202427380 p5_ent_287

private noncomputable def p5_sub_289 : DagTree := DagTree.split p5_ent_285 73202418652 p5_sub_288

private noncomputable def p5_sub_290 : DagTree := DagTree.split p5_sub_284 73202410484 p5_sub_289

private noncomputable def p5_sub_291 : DagTree := DagTree.split p5_sub_281 73202409948 p5_sub_290

noncomputable def p5_chunk_292 : DagTree := p5_sub_291

noncomputable def p5_node_293 : DagTree := DagTree.split p5_chunk_274 73198395534 p5_chunk_292

noncomputable def p5_node_294 : DagTree := DagTree.split p5_node_256 73194041468 p5_node_293

noncomputable def p5_node_295 : DagTree := DagTree.split p5_node_219 73189876154 p5_node_294

noncomputable def p5_node_296 : DagTree := DagTree.split p5_node_146 73137447106 p5_node_295

private noncomputable def p5_ent_297 : DagTree :=
  DagTree.entry 53757376 3288904193 73152923650 [(2, .toTable 3), (3, .toTable 4), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p5_ent_298 : DagTree :=
  DagTree.entry 53764096 3288895488 73152921665 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p5_sub_299 : DagTree := DagTree.split p5_ent_297 73206681026 p5_ent_298

private noncomputable def p5_ent_300 : DagTree :=
  DagTree.entry 53764098 3288895489 73152921668 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_301 : DagTree :=
  DagTree.entry 53764106 3288895493 73152921680 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_302 : DagTree := DagTree.split p5_ent_300 73206685766 p5_ent_301

private noncomputable def p5_sub_303 : DagTree := DagTree.split p5_sub_299 73206685761 p5_sub_302

private noncomputable def p5_ent_304 : DagTree :=
  DagTree.entry 53764122 3288895557 73152921760 [(2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p5_ent_305 : DagTree :=
  DagTree.entry 53764170 3288895509 73152921760 [(4, .toTable 4)]

private noncomputable def p5_sub_306 : DagTree := DagTree.split p5_ent_304 73206685882 p5_ent_305

private noncomputable def p5_ent_307 : DagTree :=
  DagTree.entry 53764224 3288895552 73152921857 [(0, .toTable 4)]

private noncomputable def p5_ent_308 : DagTree :=
  DagTree.entry 53764097 3288961024 73152987202 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57958401, opp0 := 72008437760, next0 := 141876658242, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 57958401, opp0 := 72008437760, next0 := 141876658242, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_309 : DagTree := DagTree.split p5_ent_307 73206686081 p5_ent_308

private noncomputable def p5_sub_310 : DagTree := DagTree.split p5_sub_306 73206685930 p5_sub_309

private noncomputable def p5_sub_311 : DagTree := DagTree.split p5_sub_303 73206685786 p5_sub_310

noncomputable def p5_chunk_312 : DagTree := p5_sub_311

private noncomputable def p5_ent_313 : DagTree :=
  DagTree.entry 53764102 3288961025 73152987208 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_314 : DagTree :=
  DagTree.entry 53764118 3288961033 73152987232 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_315 : DagTree := DagTree.split p5_ent_313 73206751310 p5_ent_314

private noncomputable def p5_ent_316 : DagTree :=
  DagTree.entry 53764122 3288961029 73152987232 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_317 : DagTree :=
  DagTree.entry 53764161 3288961026 73152987268 []

private noncomputable def p5_sub_318 : DagTree := DagTree.split p5_ent_316 73206751354 p5_ent_317

private noncomputable def p5_sub_319 : DagTree := DagTree.split p5_sub_315 73206751350 p5_sub_318

private noncomputable def p5_ent_320 : DagTree :=
  DagTree.entry 53764230 3288961089 73152987400 [(1, .toTable 4)]

private noncomputable def p5_ent_321 : DagTree :=
  DagTree.entry 53764097 3293089792 73157115970 [(0, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_322 : DagTree := DagTree.split p5_ent_320 73206751630 p5_ent_321

private noncomputable def p5_ent_323 : DagTree :=
  DagTree.entry 53764102 3293089793 73157115976 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_324 : DagTree :=
  DagTree.entry 53764118 3293089801 73157116000 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_325 : DagTree :=
  DagTree.entry 53764122 3293089797 73157116000 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_326 : DagTree := DagTree.split p5_ent_324 73210880118 p5_ent_325

private noncomputable def p5_sub_327 : DagTree := DagTree.split p5_ent_323 73210880078 p5_sub_326

private noncomputable def p5_sub_328 : DagTree := DagTree.split p5_sub_322 73210880067 p5_sub_327

private noncomputable def p5_sub_329 : DagTree := DagTree.split p5_sub_319 73206751429 p5_sub_328

noncomputable def p5_chunk_330 : DagTree := p5_sub_329

noncomputable def p5_node_331 : DagTree := DagTree.split p5_chunk_312 73206751299 p5_chunk_330

private noncomputable def p5_ent_332 : DagTree :=
  DagTree.entry 53764110 3293089857 73157116048 [(0, .toTable 4)]

private noncomputable def p5_ent_333 : DagTree :=
  DagTree.entry 53764161 3293089794 73157116036 []

private noncomputable def p5_sub_334 : DagTree := DagTree.split p5_ent_332 73210880158 p5_ent_333

private noncomputable def p5_ent_335 : DagTree :=
  DagTree.entry 53764246 3293089865 73157116192 [(1, .toTable 4)]

private noncomputable def p5_ent_336 : DagTree :=
  DagTree.entry 53764250 3293089861 73157116192 [(1, .toTable 4)]

private noncomputable def p5_sub_337 : DagTree := DagTree.split p5_ent_335 73210880438 p5_ent_336

private noncomputable def p5_sub_338 : DagTree := DagTree.split p5_sub_334 73210880197 p5_sub_337

private noncomputable def p5_ent_339 : DagTree :=
  DagTree.entry 53764110 3293155329 73157181520 [(0, .toTable 1)]

private noncomputable def p5_ent_340 : DagTree :=
  DagTree.entry 53764161 3293155328 73157181570 []

private noncomputable def p5_sub_341 : DagTree := DagTree.split p5_ent_339 73210945630 p5_ent_340

private noncomputable def p5_ent_342 : DagTree :=
  DagTree.entry 53764174 3293155345 73157181600 [(4, .toTable 4)]

private noncomputable def p5_ent_343 : DagTree :=
  DagTree.entry 53764182 3293155337 73157181600 [(4, .toTable 4)]

private noncomputable def p5_ent_344 : DagTree :=
  DagTree.entry 53764186 3293155333 73157181600 [(4, .toTable 4)]

private noncomputable def p5_sub_345 : DagTree := DagTree.split p5_ent_343 73210945782 p5_ent_344

private noncomputable def p5_sub_346 : DagTree := DagTree.split p5_ent_342 73210945774 p5_sub_345

private noncomputable def p5_sub_347 : DagTree := DagTree.split p5_sub_341 73210945731 p5_sub_346

private noncomputable def p5_sub_348 : DagTree := DagTree.split p5_sub_338 73210880442 p5_sub_347

noncomputable def p5_chunk_349 : DagTree := p5_sub_348

private noncomputable def p5_ent_350 : DagTree :=
  DagTree.entry 57951680 3288969729 73157183490 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 7583937025, next0 := 86042085378, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 7583937025, next0 := 86042085378, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p5_ent_351 : DagTree :=
  DagTree.entry 57958422 3288961097 73157181600 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 7583928393, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 7583928393, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_sub_352 : DagTree := DagTree.split p5_ent_350 73215135170 p5_ent_351

private noncomputable def p5_ent_353 : DagTree :=
  DagTree.entry 57958426 3288961093 73157181600 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_354 : DagTree :=
  DagTree.entry 68476993 3272151040 73150890114 []

private noncomputable def p5_sub_355 : DagTree := DagTree.split p5_ent_353 73215140026 p5_ent_354

private noncomputable def p5_sub_356 : DagTree := DagTree.split p5_sub_352 73215140022 p5_sub_355

private noncomputable def p5_ent_357 : DagTree :=
  DagTree.entry 67908316 3278897411 73157067808 [(2, .toTable 2)]

private noncomputable def p5_ent_358 : DagTree :=
  DagTree.entry 67941084 3278913795 73157116960 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68006620, opp0 := 3278914819, next0 := 73157183520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 68006620, opp0 := 3278914819, next0 := 73157183520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 67942108, opp0 := 3278979331, next0 := 73157183520, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 67942108, opp0 := 3278979331, next0 := 73157183520, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 5)]

private noncomputable def p5_sub_359 : DagTree := DagTree.split p5_ent_357 73224976124 p5_ent_358

private noncomputable def p5_ent_360 : DagTree :=
  DagTree.entry 72671297 3274248192 73157181570 []

private noncomputable def p5_ent_361 : DagTree :=
  DagTree.entry 72671301 3274248194 73157181576 []

private noncomputable def p5_ent_362 : DagTree :=
  DagTree.entry 85221440 3257405440 73152888961 []

private noncomputable def p5_sub_363 : DagTree := DagTree.split p5_ent_361 73229852877 p5_ent_362

private noncomputable def p5_sub_364 : DagTree := DagTree.split p5_ent_360 73229852867 p5_sub_363

private noncomputable def p5_sub_365 : DagTree := DagTree.split p5_sub_359 73225058044 p5_sub_364

private noncomputable def p5_sub_366 : DagTree := DagTree.split p5_sub_356 73219367107 p5_sub_365

noncomputable def p5_chunk_367 : DagTree := p5_sub_366

noncomputable def p5_node_368 : DagTree := DagTree.split p5_chunk_349 73210945786 p5_chunk_367

noncomputable def p5_node_369 : DagTree := DagTree.split p5_node_331 73210880122 p5_node_368

private noncomputable def p5_ent_370 : DagTree :=
  DagTree.entry 85238208 3257422336 73152922625 [(4, .toTable 3)]

private noncomputable def p5_ent_371 : DagTree :=
  DagTree.entry 85239232 3257487872 73152989185 [(4, .toTable 3)]

private noncomputable def p5_sub_372 : DagTree := DagTree.split p5_ent_370 73238160833 p5_ent_371

private noncomputable def p5_ent_373 : DagTree :=
  DagTree.entry 87351296 3255373825 73152987202 [(5, .toMirror 5)]

private noncomputable def p5_ent_374 : DagTree :=
  DagTree.entry 85238083 3261616256 73157116420 [(4, .toTable 4)]

private noncomputable def p5_sub_375 : DagTree := DagTree.split p5_ent_373 73240338498 p5_ent_374

private noncomputable def p5_sub_376 : DagTree := DagTree.split p5_sub_372 73238228417 p5_sub_375

private noncomputable def p5_ent_377 : DagTree :=
  DagTree.entry 85239107 3261616768 73157117956 [(4, .toTable 4)]

private noncomputable def p5_ent_378 : DagTree :=
  DagTree.entry 85254209 3261665280 73157181570 []

private noncomputable def p5_sub_379 : DagTree := DagTree.split p5_ent_377 73242357063 p5_ent_378

private noncomputable def p5_ent_380 : DagTree :=
  DagTree.entry 85254213 3261665282 73157181576 []

private noncomputable def p5_ent_381 : DagTree :=
  DagTree.entry 85254229 3261665290 73157181600 []

private noncomputable def p5_ent_382 : DagTree :=
  DagTree.entry 89432385 3257421954 73157116420 [(4, .toTable 4)]

private noncomputable def p5_sub_383 : DagTree := DagTree.split p5_ent_381 73242435829 p5_ent_382

private noncomputable def p5_sub_384 : DagTree := DagTree.split p5_ent_380 73242435789 p5_sub_383

private noncomputable def p5_sub_385 : DagTree := DagTree.split p5_sub_379 73242435779 p5_sub_384

private noncomputable def p5_sub_386 : DagTree := DagTree.split p5_sub_376 73242354503 p5_sub_385

noncomputable def p5_chunk_387 : DagTree := p5_sub_386

private noncomputable def p5_ent_388 : DagTree :=
  DagTree.entry 89498048 3257422339 73157182468 [(4, .toTable 1)]

private noncomputable def p5_ent_389 : DagTree :=
  DagTree.entry 101974080 3238526976 73150763137 [(0, .toTable 4), (1, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 12))), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toMirror 5), (6, .toExpr 2 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p5_sub_390 : DagTree := DagTree.split p5_ent_388 73246680516 p5_ent_389

private noncomputable def p5_ent_391 : DagTree :=
  DagTree.entry 101478402 3241181185 73152921668 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_392 : DagTree :=
  DagTree.entry 101478406 3241181193 73152921680 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_sub_393 : DagTree := DagTree.split p5_ent_391 73254400070 p5_ent_392

private noncomputable def p5_sub_394 : DagTree := DagTree.split p5_sub_390 73252737217 p5_sub_393

private noncomputable def p5_ent_395 : DagTree :=
  DagTree.entry 101494796 3241164803 73152921680 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_396 : DagTree :=
  DagTree.entry 101494812 3241230339 73152987232 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p5_sub_397 : DagTree := DagTree.split p5_ent_395 73254416476 p5_ent_396

private noncomputable def p5_ent_398 : DagTree :=
  DagTree.entry 101560332 3241164819 73152987232 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p5_ent_399 : DagTree :=
  DagTree.entry 101974081 3240624128 73152860290 [(2, .toTable 4)]

private noncomputable def p5_ent_400 : DagTree :=
  DagTree.entry 101998657 3240628352 73152889090 []

private noncomputable def p5_sub_401 : DagTree := DagTree.split p5_ent_399 73254834371 p5_ent_400

private noncomputable def p5_sub_402 : DagTree := DagTree.split p5_ent_398 73254547564 p5_sub_401

private noncomputable def p5_sub_403 : DagTree := DagTree.split p5_sub_397 73254482044 p5_sub_402

private noncomputable def p5_sub_404 : DagTree := DagTree.split p5_sub_394 73254400086 p5_sub_403

noncomputable def p5_chunk_405 : DagTree := p5_sub_404

noncomputable def p5_node_406 : DagTree := DagTree.split p5_chunk_387 73246548805 p5_chunk_405

private noncomputable def p5_ent_407 : DagTree :=
  DagTree.entry 102031424 3240693760 73152987265 []

private noncomputable def p5_ent_408 : DagTree :=
  DagTree.entry 104091780 3238535235 73152889096 []

private noncomputable def p5_sub_409 : DagTree := DagTree.split p5_ent_407 73255018689 p5_ent_408

private noncomputable def p5_ent_410 : DagTree :=
  DagTree.entry 104091796 3238535243 73152889120 []

private noncomputable def p5_ent_411 : DagTree :=
  DagTree.entry 104091800 3238535239 73152889120 []

private noncomputable def p5_sub_412 : DagTree := DagTree.split p5_ent_410 73256980916 p5_ent_411

private noncomputable def p5_sub_413 : DagTree := DagTree.split p5_sub_409 73256980876 p5_sub_412

private noncomputable def p5_ent_414 : DagTree :=
  DagTree.entry 104112129 3238547520 73152921730 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (3, .toTable 4), (4, .toTable 5), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_415 : DagTree :=
  DagTree.entry 104112133 3238547522 73152921736 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_416 : DagTree := DagTree.split p5_ent_414 73257033859 p5_ent_415

private noncomputable def p5_ent_417 : DagTree :=
  DagTree.entry 104112131 3238613056 73152987268 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306435, opp0 := 3238613060, next0 := 73157181576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108306435, opp0 := 3238613060, next0 := 73157181576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958089792, next0 := 141876658308, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958089792, next0 := 141876658308, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_418 : DagTree :=
  DagTree.entry 104112141 3238613058 73152987280 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306445, opp0 := 3238613074, next0 := 73157181600, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108306445, opp0 := 3238613074, next0 := 73157181600, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958089794, next0 := 141876658320, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958089794, next0 := 141876658320, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_419 : DagTree :=
  DagTree.entry 101494812 3245359107 73157116000 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 98))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_sub_420 : DagTree := DagTree.split p5_ent_418 73257099421 p5_ent_419

private noncomputable def p5_sub_421 : DagTree := DagTree.split p5_ent_417 73257099399 p5_sub_420

private noncomputable def p5_sub_422 : DagTree := DagTree.split p5_sub_416 73257033869 p5_sub_421

private noncomputable def p5_sub_423 : DagTree := DagTree.split p5_sub_413 73256980920 p5_sub_422

noncomputable def p5_chunk_424 : DagTree := p5_sub_423

private noncomputable def p5_ent_425 : DagTree :=
  DagTree.entry 104091788 3242729539 73157083408 []

private noncomputable def p5_ent_426 : DagTree :=
  DagTree.entry 104112141 3242741826 73157116048 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p5_sub_427 : DagTree := DagTree.split p5_ent_425 73261175196 p5_ent_426

private noncomputable def p5_ent_428 : DagTree :=
  DagTree.entry 104112135 3242807360 73157181576 [(0, .toTable 4)]

private noncomputable def p5_ent_429 : DagTree :=
  DagTree.entry 118751296 3221753857 73150767234 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p5_sub_430 : DagTree := DagTree.split p5_ent_428 73261293711 p5_ent_429

private noncomputable def p5_sub_431 : DagTree := DagTree.split p5_sub_427 73261228189 p5_sub_430

private noncomputable def p5_ent_432 : DagTree :=
  DagTree.entry 118759616 3223867393 73152889090 [(4, .toTable 1)]

private noncomputable def p5_ent_433 : DagTree :=
  DagTree.entry 118775872 3223851011 73152888964 []

private noncomputable def p5_sub_434 : DagTree := DagTree.split p5_ent_432 73271648706 p5_ent_433

private noncomputable def p5_ent_435 : DagTree :=
  DagTree.entry 118775880 3223851015 73152888976 []

private noncomputable def p5_ent_436 : DagTree :=
  DagTree.entry 118775872 3223851137 73152889090 []

private noncomputable def p5_ent_437 : DagTree :=
  DagTree.entry 118775872 3223851392 73152889345 []

private noncomputable def p5_sub_438 : DagTree := DagTree.split p5_ent_436 73271664962 p5_ent_437

private noncomputable def p5_sub_439 : DagTree := DagTree.split p5_ent_435 73271664856 p5_sub_438

private noncomputable def p5_sub_440 : DagTree := DagTree.split p5_sub_434 73271664836 p5_sub_439

private noncomputable def p5_sub_441 : DagTree := DagTree.split p5_sub_431 73269518530 p5_sub_440

noncomputable def p5_chunk_442 : DagTree := p5_sub_441

noncomputable def p5_node_443 : DagTree := DagTree.split p5_chunk_424 73258610812 p5_chunk_442

noncomputable def p5_node_444 : DagTree := DagTree.split p5_node_406 73254887747 p5_node_443

noncomputable def p5_node_445 : DagTree := DagTree.split p5_node_369 73238110401 p5_node_444

private noncomputable def p5_ent_446 : DagTree :=
  DagTree.entry 118775872 3223883777 73152921730 []

private noncomputable def p5_ent_447 : DagTree :=
  DagTree.entry 118775872 3223883904 73152921857 []

private noncomputable def p5_sub_448 : DagTree := DagTree.split p5_ent_446 73271697602 p5_ent_447

private noncomputable def p5_ent_449 : DagTree :=
  DagTree.entry 118792384 3223867649 73152922114 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p5_ent_450 : DagTree :=
  DagTree.entry 118792386 3223867653 73152922120 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p5_sub_451 : DagTree := DagTree.split p5_ent_449 73271714498 p5_ent_450

private noncomputable def p5_sub_452 : DagTree := DagTree.split p5_sub_448 73271697729 p5_sub_451

private noncomputable def p5_ent_453 : DagTree :=
  DagTree.entry 118792384 3223933184 73152987649 [(4, .toMirror 5)]

private noncomputable def p5_ent_454 : DagTree :=
  DagTree.entry 118792386 3223933185 73152987652 [(4, .toTable 1)]

private noncomputable def p5_sub_455 : DagTree := DagTree.split p5_ent_453 73271780033 p5_ent_454

private noncomputable def p5_ent_456 : DagTree :=
  DagTree.entry 118792513 3223933058 73152987652 [(4, .toTable 4)]

private noncomputable def p5_ent_457 : DagTree :=
  DagTree.entry 118808640 3223916928 73152987649 []

private noncomputable def p5_sub_458 : DagTree := DagTree.split p5_ent_456 73271780165 p5_ent_457

private noncomputable def p5_sub_459 : DagTree := DagTree.split p5_sub_455 73271780038 p5_sub_458

private noncomputable def p5_sub_460 : DagTree := DagTree.split p5_sub_452 73271714506 p5_sub_459

noncomputable def p5_chunk_461 : DagTree := p5_sub_460

private noncomputable def p5_ent_462 : DagTree :=
  DagTree.entry 120905736 3221819415 73152987232 []

private noncomputable def p5_ent_463 : DagTree :=
  DagTree.entry 120905728 3221819459 73152987268 []

private noncomputable def p5_sub_464 : DagTree := DagTree.split p5_ent_462 73273892968 p5_ent_463

private noncomputable def p5_ent_465 : DagTree :=
  DagTree.entry 120905736 3221819463 73152987280 []

private noncomputable def p5_ent_466 : DagTree :=
  DagTree.entry 120905728 3221819585 73152987394 []

private noncomputable def p5_sub_467 : DagTree := DagTree.split p5_ent_465 73273893016 p5_ent_466

private noncomputable def p5_sub_468 : DagTree := DagTree.split p5_sub_464 73273892996 p5_sub_467

private noncomputable def p5_ent_469 : DagTree :=
  DagTree.entry 118775872 3228045313 73157083266 []

private noncomputable def p5_ent_470 : DagTree :=
  DagTree.entry 118775872 3228045440 73157083393 []

private noncomputable def p5_sub_471 : DagTree := DagTree.split p5_ent_469 73275859138 p5_ent_470

private noncomputable def p5_ent_472 : DagTree :=
  DagTree.entry 118775872 3228078080 73157116033 []

private noncomputable def p5_ent_473 : DagTree :=
  DagTree.entry 118792384 3228061952 73157116417 [(4, .toMirror 5)]

private noncomputable def p5_ent_474 : DagTree :=
  DagTree.entry 118792386 3228061953 73157116420 [(4, .toTable 5)]

private noncomputable def p5_sub_475 : DagTree := DagTree.split p5_ent_473 73275908801 p5_ent_474

private noncomputable def p5_sub_476 : DagTree := DagTree.split p5_ent_472 73275891905 p5_sub_475

private noncomputable def p5_sub_477 : DagTree := DagTree.split p5_sub_471 73275859265 p5_sub_476

private noncomputable def p5_sub_478 : DagTree := DagTree.split p5_sub_468 73273893122 p5_sub_477

noncomputable def p5_chunk_479 : DagTree := p5_sub_478

noncomputable def p5_node_480 : DagTree := DagTree.split p5_chunk_461 73271796289 p5_chunk_479

private noncomputable def p5_ent_481 : DagTree :=
  DagTree.entry 118792640 3228063232 73157117953 [(4, .toTable 5)]

private noncomputable def p5_ent_482 : DagTree :=
  DagTree.entry 118792642 3228063233 73157117956 [(4, .toTable 5)]

private noncomputable def p5_sub_483 : DagTree := DagTree.split p5_ent_481 73275910593 p5_ent_482

private noncomputable def p5_ent_484 : DagTree :=
  DagTree.entry 118808640 3228110849 73157181570 []

private noncomputable def p5_ent_485 : DagTree :=
  DagTree.entry 120905728 3226013699 73157181508 []

private noncomputable def p5_sub_486 : DagTree := DagTree.split p5_ent_484 73275990210 p5_ent_485

private noncomputable def p5_sub_487 : DagTree := DagTree.split p5_sub_483 73275910598 p5_sub_486

private noncomputable def p5_ent_488 : DagTree :=
  DagTree.entry 120905736 3226013703 73157181520 []

private noncomputable def p5_ent_489 : DagTree :=
  DagTree.entry 120905728 3226013761 73157181570 []

private noncomputable def p5_sub_490 : DagTree := DagTree.split p5_ent_488 73278087256 p5_ent_489

private noncomputable def p5_ent_491 : DagTree :=
  DagTree.entry 122953920 3223965696 73157181697 [(4, .toMirror 6)]

private noncomputable def p5_ent_492 : DagTree :=
  DagTree.entry 122954432 3223965952 73157182465 [(4, .toMirror 6)]

private noncomputable def p5_ent_493 : DagTree :=
  DagTree.entry 123019968 3223900419 73157182468 [(4, .toTable 1)]

private noncomputable def p5_sub_494 : DagTree := DagTree.split p5_ent_492 73280136897 p5_ent_493

private noncomputable def p5_sub_495 : DagTree := DagTree.split p5_ent_491 73280135617 p5_sub_494

private noncomputable def p5_sub_496 : DagTree := DagTree.split p5_sub_490 73278087298 p5_sub_495

private noncomputable def p5_sub_497 : DagTree := DagTree.split p5_sub_487 73278087236 p5_sub_496

noncomputable def p5_chunk_498 : DagTree := p5_sub_497

private noncomputable def p5_ent_499 : DagTree :=
  DagTree.entry 36986894 3439857665 73287106640 [(0, .toTable 4)]

private noncomputable def p5_ent_500 : DagTree :=
  DagTree.entry 36986950 3439857665 73287106696 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_501 : DagTree := DagTree.split p5_ent_499 73324093534 p5_ent_500

private noncomputable def p5_ent_502 : DagTree :=
  DagTree.entry 36987072 3439857664 73287106817 []

private noncomputable def p5_ent_503 : DagTree :=
  DagTree.entry 36987078 3439857673 73287106832 []

private noncomputable def p5_sub_504 : DagTree := DagTree.split p5_ent_502 73324093889 p5_ent_503

private noncomputable def p5_sub_505 : DagTree := DagTree.split p5_sub_501 73324093646 p5_sub_504

private noncomputable def p5_ent_506 : DagTree :=
  DagTree.entry 36987082 3439857669 73287106832 []

private noncomputable def p5_ent_507 : DagTree :=
  DagTree.entry 36990988 3439853571 73287106640 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_508 : DagTree := DagTree.split p5_ent_506 73324093914 p5_ent_507

private noncomputable def p5_ent_509 : DagTree :=
  DagTree.entry 36991060 3439853579 73287106720 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_510 : DagTree :=
  DagTree.entry 36986909 3439890434 73287139424 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_511 : DagTree :=
  DagTree.entry 36987078 3439890433 73287139592 []

private noncomputable def p5_sub_512 : DagTree := DagTree.split p5_ent_510 73324126333 p5_ent_511

private noncomputable def p5_sub_513 : DagTree := DagTree.split p5_ent_509 73324097780 p5_sub_512

private noncomputable def p5_sub_514 : DagTree := DagTree.split p5_sub_508 73324097628 p5_sub_513

private noncomputable def p5_sub_515 : DagTree := DagTree.split p5_sub_505 73324093910 p5_sub_514

noncomputable def p5_chunk_516 : DagTree := p5_sub_515

noncomputable def p5_node_517 : DagTree := DagTree.split p5_chunk_498 73280202436 p5_chunk_516

noncomputable def p5_node_518 : DagTree := DagTree.split p5_node_480 73275908806 p5_node_517

private noncomputable def p5_ent_519 : DagTree :=
  DagTree.entry 36987094 3439890441 73287139616 []

private noncomputable def p5_ent_520 : DagTree :=
  DagTree.entry 36987098 3439890437 73287139616 []

private noncomputable def p5_sub_521 : DagTree := DagTree.split p5_ent_519 73324126710 p5_ent_520

private noncomputable def p5_ent_522 : DagTree :=
  DagTree.entry 36987203 3439890560 73287139844 []

private noncomputable def p5_ent_523 : DagTree :=
  DagTree.entry 37019670 3439857673 73287139424 [(2, .toTable 4)]

private noncomputable def p5_sub_524 : DagTree := DagTree.split p5_ent_522 73324127047 p5_ent_523

private noncomputable def p5_sub_525 : DagTree := DagTree.split p5_sub_521 73324126714 p5_sub_524

private noncomputable def p5_ent_526 : DagTree :=
  DagTree.entry 37019674 3439857669 73287139424 [(2, .toTable 4)]

private noncomputable def p5_ent_527 : DagTree :=
  DagTree.entry 36986973 3439955970 73287205024 []

private noncomputable def p5_sub_528 : DagTree := DagTree.split p5_ent_526 73324159098 p5_ent_527

private noncomputable def p5_ent_529 : DagTree :=
  DagTree.entry 36972189 3444052290 73291286560 []

private noncomputable def p5_ent_530 : DagTree :=
  DagTree.entry 36986887 3444051968 73291300936 [(0, .toTable 0)]

private noncomputable def p5_ent_531 : DagTree :=
  DagTree.entry 36986903 3444051976 73291300960 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_532 : DagTree := DagTree.split p5_ent_530 73328287823 p5_ent_531

private noncomputable def p5_sub_533 : DagTree := DagTree.split p5_ent_529 73328258749 p5_sub_532

private noncomputable def p5_sub_534 : DagTree := DagTree.split p5_sub_528 73324191997 p5_sub_533

private noncomputable def p5_sub_535 : DagTree := DagTree.split p5_sub_525 73324159094 p5_sub_534

noncomputable def p5_chunk_536 : DagTree := p5_sub_535

private noncomputable def p5_ent_537 : DagTree :=
  DagTree.entry 36986907 3444051972 73291300960 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_538 : DagTree :=
  DagTree.entry 36986909 3444051970 73291300960 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_539 : DagTree := DagTree.split p5_ent_537 73328287867 p5_ent_538

private noncomputable def p5_ent_540 : DagTree :=
  DagTree.entry 36987078 3444051969 73291301128 []

private noncomputable def p5_ent_541 : DagTree :=
  DagTree.entry 36987094 3444051977 73291301152 []

private noncomputable def p5_sub_542 : DagTree := DagTree.split p5_ent_540 73328288206 p5_ent_541

private noncomputable def p5_sub_543 : DagTree := DagTree.split p5_sub_539 73328287869 p5_sub_542

private noncomputable def p5_ent_544 : DagTree :=
  DagTree.entry 36987098 3444051973 73291301152 []

private noncomputable def p5_ent_545 : DagTree :=
  DagTree.entry 36991004 3444047875 73291300960 [(2, .toTable 5)]

private noncomputable def p5_sub_546 : DagTree := DagTree.split p5_ent_544 73328288250 p5_ent_545

private noncomputable def p5_ent_547 : DagTree :=
  DagTree.entry 36986967 3444084744 73291333792 []

private noncomputable def p5_ent_548 : DagTree :=
  DagTree.entry 36986971 3444084740 73291333792 []

private noncomputable def p5_ent_549 : DagTree :=
  DagTree.entry 36986973 3444084738 73291333792 []

private noncomputable def p5_sub_550 : DagTree := DagTree.split p5_ent_548 73328320763 p5_ent_549

private noncomputable def p5_sub_551 : DagTree := DagTree.split p5_ent_547 73328320759 p5_sub_550

private noncomputable def p5_sub_552 : DagTree := DagTree.split p5_sub_546 73328291964 p5_sub_551

private noncomputable def p5_sub_553 : DagTree := DagTree.split p5_sub_543 73328288246 p5_sub_552

noncomputable def p5_chunk_554 : DagTree := p5_sub_553

noncomputable def p5_node_555 : DagTree := DagTree.split p5_chunk_536 73328287863 p5_chunk_554

private noncomputable def p5_ent_556 : DagTree :=
  DagTree.entry 37003355 3444068356 73291333792 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_557 : DagTree :=
  DagTree.entry 37003483 3444133892 73291399456 []

private noncomputable def p5_sub_558 : DagTree := DagTree.split p5_ent_556 73328337147 p5_ent_557

private noncomputable def p5_ent_559 : DagTree :=
  DagTree.entry 37019971 3444117632 73291399684 []

private noncomputable def p5_ent_560 : DagTree :=
  DagTree.entry 41198465 3439875136 73291335682 [(0, .toTable 2)]

private noncomputable def p5_sub_561 : DagTree := DagTree.split p5_ent_559 73328419655 p5_ent_560

private noncomputable def p5_sub_562 : DagTree := DagTree.split p5_sub_558 73328402939 p5_sub_561

private noncomputable def p5_ent_563 : DagTree :=
  DagTree.entry 41214086 3439923265 73291399432 []

private noncomputable def p5_ent_564 : DagTree :=
  DagTree.entry 41214102 3439923273 73291399456 []

private noncomputable def p5_sub_565 : DagTree := DagTree.split p5_ent_563 73332613518 p5_ent_564

private noncomputable def p5_ent_566 : DagTree :=
  DagTree.entry 41214106 3439923269 73291399456 []

private noncomputable def p5_ent_567 : DagTree :=
  DagTree.entry 41214272 3439923328 73291399681 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760691008, opp0 := 3708358784, next0 := 142279311873, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68760691008, opp0 := 3708358784, next0 := 142279311873, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649728, opp0 := 72159400064, next0 := 142279311873, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 309649728, opp0 := 72159400064, next0 := 142279311873, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_568 : DagTree :=
  DagTree.entry 41264001 3439875138 73291401220 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760740737, opp0 := 3708310594, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68760740737, opp0 := 3708310594, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309699457, opp0 := 72159351874, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 309699457, opp0 := 72159351874, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_569 : DagTree := DagTree.split p5_ent_567 73332613953 p5_ent_568

private noncomputable def p5_sub_570 : DagTree := DagTree.split p5_ent_566 73332613562 p5_sub_569

private noncomputable def p5_sub_571 : DagTree := DagTree.split p5_sub_565 73332613558 p5_sub_570

private noncomputable def p5_sub_572 : DagTree := DagTree.split p5_sub_562 73332534147 p5_sub_571

noncomputable def p5_chunk_573 : DagTree := p5_sub_572

private noncomputable def p5_ent_574 : DagTree :=
  DagTree.entry 51642828 3423080451 73284985360 []

private noncomputable def p5_ent_575 : DagTree :=
  DagTree.entry 51652052 3423080971 73284995104 []

private noncomputable def p5_sub_576 : DagTree := DagTree.split p5_ent_574 73336628188 p5_ent_575

private noncomputable def p5_ent_577 : DagTree :=
  DagTree.entry 53757376 3423089153 73287108610 []

private noncomputable def p5_ent_578 : DagTree :=
  DagTree.entry 53764250 3423113285 73287139616 []

private noncomputable def p5_sub_579 : DagTree := DagTree.split p5_ent_577 73340865986 p5_ent_578

private noncomputable def p5_sub_580 : DagTree := DagTree.split p5_sub_576 73336647156 p5_sub_579

private noncomputable def p5_ent_581 : DagTree :=
  DagTree.entry 53764161 3427307520 73291333762 [(1, .toTable 1)]

private noncomputable def p5_ent_582 : DagTree :=
  DagTree.entry 53764417 3427307648 73291334146 [(1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_583 : DagTree := DagTree.split p5_ent_581 73345097923 p5_ent_582

private noncomputable def p5_ent_584 : DagTree :=
  DagTree.entry 53764419 3427308160 73291334660 []

private noncomputable def p5_ent_585 : DagTree :=
  DagTree.entry 53764419 3427373184 73291399684 []

private noncomputable def p5_ent_586 : DagTree :=
  DagTree.entry 57958400 3423113216 73291333697 [(0, .toMirror 4), (1, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p5_sub_587 : DagTree := DagTree.split p5_ent_585 73345164103 p5_ent_586

private noncomputable def p5_sub_588 : DagTree := DagTree.split p5_ent_584 73345099079 p5_sub_587

private noncomputable def p5_sub_589 : DagTree := DagTree.split p5_sub_583 73345098563 p5_sub_588

private noncomputable def p5_sub_590 : DagTree := DagTree.split p5_sub_580 73340903866 p5_sub_589

noncomputable def p5_chunk_591 : DagTree := p5_sub_590

noncomputable def p5_node_592 : DagTree := DagTree.split p5_chunk_573 73332665221 p5_chunk_591

noncomputable def p5_node_593 : DagTree := DagTree.split p5_node_555 73328320765 p5_node_592

noncomputable def p5_node_594 : DagTree := DagTree.split p5_node_518 73324126670 p5_node_593

noncomputable def p5_node_595 : DagTree := DagTree.split p5_node_445 73271665217 p5_node_594

noncomputable def p5_node_596 : DagTree := DagTree.split p5_node_296 73202453954 p5_node_595

private noncomputable def p5_ent_597 : DagTree :=
  DagTree.entry 57958528 3423113280 73291333889 []

private noncomputable def p5_ent_598 : DagTree :=
  DagTree.entry 57958401 3423178752 73291399234 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435137, opp0 := 3691614208, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435137, opp0 := 3691614208, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393857, opp0 := 72142655488, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393857, opp0 := 72142655488, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_599 : DagTree := DagTree.split p5_ent_597 73349292417 p5_ent_598

private noncomputable def p5_ent_600 : DagTree :=
  DagTree.entry 57958405 3423178754 73291399240 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435141, opp0 := 3691614210, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435141, opp0 := 3691614210, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393861, opp0 := 72142655490, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393861, opp0 := 72142655490, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_601 : DagTree :=
  DagTree.entry 57958421 3423178762 73291399264 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435157, opp0 := 3691614218, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435157, opp0 := 3691614218, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393877, opp0 := 72142655498, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393877, opp0 := 72142655498, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_602 : DagTree := DagTree.split p5_ent_600 73349357645 p5_ent_601

private noncomputable def p5_sub_603 : DagTree := DagTree.split p5_sub_599 73349357635 p5_sub_602

private noncomputable def p5_ent_604 : DagTree :=
  DagTree.entry 57958550 3423178825 73291399456 []

private noncomputable def p5_ent_605 : DagTree :=
  DagTree.entry 57958554 3423178821 73291399456 []

private noncomputable def p5_sub_606 : DagTree := DagTree.split p5_ent_604 73349358006 p5_ent_605

private noncomputable def p5_ent_607 : DagTree :=
  DagTree.entry 89432512 3391640064 73291334657 [(1, .toTable 4), (2, .toTable 1), (4, .toTable 1), (5, .toMirror 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_608 : DagTree :=
  DagTree.entry 89433536 3391705600 73291401217 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4384400832, opp0 := 3660141056, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4384400832, opp0 := 3660141056, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_609 : DagTree := DagTree.split p5_ent_607 73380767169 p5_ent_608

private noncomputable def p5_sub_610 : DagTree := DagTree.split p5_sub_606 73349358010 p5_sub_609

private noncomputable def p5_sub_611 : DagTree := DagTree.split p5_sub_603 73349357685 p5_sub_610

noncomputable def p5_chunk_612 : DagTree := p5_sub_611

private noncomputable def p5_ent_613 : DagTree :=
  DagTree.entry 89499072 3391640067 73291401220 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4384466368, opp0 := 3660075523, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4384466368, opp0 := 3660075523, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_614 : DagTree :=
  DagTree.entry 104112141 3372765250 73287139472 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p5_sub_615 : DagTree := DagTree.split p5_ent_613 73380900292 p5_ent_614

private noncomputable def p5_ent_616 : DagTree :=
  DagTree.entry 104112141 3376959490 73291333712 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 98))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 98))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 98))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p5_ent_617 : DagTree :=
  DagTree.entry 118227072 3356491840 73284980993 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toMirror 5), (6, .toMirror 5)]

private noncomputable def p5_sub_618 : DagTree := DagTree.split p5_ent_616 73395445853 p5_ent_617

private noncomputable def p5_sub_619 : DagTree := DagTree.split p5_sub_615 73391251613 p5_sub_618

private noncomputable def p5_ent_620 : DagTree :=
  DagTree.entry 118759872 3358085121 73287107074 [(1, .toTable 2)]

private noncomputable def p5_ent_621 : DagTree :=
  DagTree.entry 118792640 3358085633 73287140354 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_622 : DagTree := DagTree.split p5_ent_620 73405866946 p5_ent_621

private noncomputable def p5_ent_623 : DagTree :=
  DagTree.entry 118792898 3358150913 73287205892 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_624 : DagTree :=
  DagTree.entry 123020992 3358118147 73291401220 [(4, .toTable 0)]

private noncomputable def p5_ent_625 : DagTree :=
  DagTree.entry 137650205 3339227138 73287139424 []

private noncomputable def p5_sub_626 : DagTree := DagTree.split p5_ent_624 73414422212 p5_ent_625

private noncomputable def p5_sub_627 : DagTree := DagTree.split p5_ent_623 73405998790 p5_sub_626

private noncomputable def p5_sub_628 : DagTree := DagTree.split p5_sub_622 73405932994 p5_sub_627

private noncomputable def p5_sub_629 : DagTree := DagTree.split p5_sub_619 73403208065 p5_sub_628

noncomputable def p5_chunk_630 : DagTree := p5_sub_629

noncomputable def p5_node_631 : DagTree := DagTree.split p5_chunk_612 73380834753 p5_chunk_630

private noncomputable def p5_ent_632 : DagTree :=
  DagTree.entry 171188358 3305640001 73287090440 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_633 : DagTree :=
  DagTree.entry 171188366 3305640257 73287090704 [(0, .toTable 1)]

private noncomputable def p5_sub_634 : DagTree := DagTree.split p5_ent_632 73458278798 p5_ent_633

private noncomputable def p5_ent_635 : DagTree :=
  DagTree.entry 171188878 3305640273 73287091232 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_ent_636 : DagTree :=
  DagTree.entry 171188886 3305640265 73287091232 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_sub_637 : DagTree := DagTree.split p5_ent_635 73458280110 p5_ent_636

private noncomputable def p5_sub_638 : DagTree := DagTree.split p5_sub_634 73458279070 p5_sub_637

private noncomputable def p5_ent_639 : DagTree :=
  DagTree.entry 171188890 3305640261 73287091232 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_ent_640 : DagTree :=
  DagTree.entry 171192332 3305652227 73287106640 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p5_sub_641 : DagTree := DagTree.split p5_ent_639 73458280122 p5_ent_640

private noncomputable def p5_ent_642 : DagTree :=
  DagTree.entry 171204736 3305640000 73287106817 []

private noncomputable def p5_ent_643 : DagTree :=
  DagTree.entry 171204742 3305640009 73287106832 []

private noncomputable def p5_ent_644 : DagTree :=
  DagTree.entry 171205262 3305641297 73287108640 []

private noncomputable def p5_sub_645 : DagTree := DagTree.split p5_ent_643 73458311574 p5_ent_644

private noncomputable def p5_sub_646 : DagTree := DagTree.split p5_ent_642 73458311553 p5_sub_645

private noncomputable def p5_sub_647 : DagTree := DagTree.split p5_sub_641 73458298972 p5_sub_646

private noncomputable def p5_sub_648 : DagTree := DagTree.split p5_sub_638 73458280118 p5_sub_647

noncomputable def p5_chunk_649 : DagTree := p5_sub_648

private noncomputable def p5_ent_650 : DagTree :=
  DagTree.entry 171205270 3305641289 73287108640 []

private noncomputable def p5_ent_651 : DagTree :=
  DagTree.entry 171205274 3305641285 73287108640 []

private noncomputable def p5_sub_652 : DagTree := DagTree.split p5_ent_650 73458313910 p5_ent_651

private noncomputable def p5_ent_653 : DagTree :=
  DagTree.entry 171204750 3305672785 73287139616 []

private noncomputable def p5_ent_654 : DagTree :=
  DagTree.entry 171233536 3305644224 73287139841 []

private noncomputable def p5_sub_655 : DagTree := DagTree.split p5_ent_653 73458344366 p5_ent_654

private noncomputable def p5_sub_656 : DagTree := DagTree.split p5_sub_652 73458313914 p5_sub_655

private noncomputable def p5_ent_657 : DagTree :=
  DagTree.entry 171188366 3309834305 73291284752 []

private noncomputable def p5_ent_658 : DagTree :=
  DagTree.entry 171188247 3309850632 73291300960 [(1, .toTable 2)]

private noncomputable def p5_sub_659 : DagTree := DagTree.split p5_ent_657 73462473118 p5_ent_658

private noncomputable def p5_ent_660 : DagTree :=
  DagTree.entry 171188251 3309850628 73291300960 [(1, .toTable 2)]

private noncomputable def p5_ent_661 : DagTree :=
  DagTree.entry 171188253 3309850626 73291300960 [(1, .toTable 2)]

private noncomputable def p5_ent_662 : DagTree :=
  DagTree.entry 171205262 3309834577 73291301920 []

private noncomputable def p5_sub_663 : DagTree := DagTree.split p5_ent_661 73462489213 p5_ent_662

private noncomputable def p5_sub_664 : DagTree := DagTree.split p5_ent_660 73462489211 p5_sub_663

private noncomputable def p5_sub_665 : DagTree := DagTree.split p5_sub_659 73462489207 p5_sub_664

private noncomputable def p5_sub_666 : DagTree := DagTree.split p5_sub_656 73458373377 p5_sub_665

noncomputable def p5_chunk_667 : DagTree := p5_sub_666

noncomputable def p5_node_668 : DagTree := DagTree.split p5_chunk_649 73458313902 p5_chunk_667

noncomputable def p5_node_669 : DagTree := DagTree.split p5_node_631 73424789629 p5_node_668

private noncomputable def p5_ent_670 : DagTree :=
  DagTree.entry 171205270 3309834569 73291301920 []

private noncomputable def p5_ent_671 : DagTree :=
  DagTree.entry 171205274 3309834565 73291301920 []

private noncomputable def p5_sub_672 : DagTree := DagTree.split p5_ent_670 73462507190 p5_ent_671

private noncomputable def p5_ent_673 : DagTree :=
  DagTree.entry 171221015 3309850696 73291333792 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_674 : DagTree :=
  DagTree.entry 171221019 3309850692 73291333792 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_sub_675 : DagTree := DagTree.split p5_ent_673 73462554807 p5_ent_674

private noncomputable def p5_sub_676 : DagTree := DagTree.split p5_sub_672 73462507194 p5_sub_675

private noncomputable def p5_ent_677 : DagTree :=
  DagTree.entry 171221021 3309850690 73291333792 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_678 : DagTree :=
  DagTree.entry 171254659 3309884480 73291401220 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68890731395, opp0 := 3578319936, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68890731395, opp0 := 3578319936, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 439690115, opp0 := 72029361216, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 439690115, opp0 := 72029361216, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_679 : DagTree := DagTree.split p5_ent_677 73462554813 p5_ent_678

private noncomputable def p5_ent_680 : DagTree :=
  DagTree.entry 171270806 3309867337 73291400224 [(4, .toTable 1)]

private noncomputable def p5_ent_681 : DagTree :=
  DagTree.entry 175384218 3305689413 73291335712 [(2, .toTable 4)]

private noncomputable def p5_ent_682 : DagTree :=
  DagTree.entry 175399066 3305673029 73291334176 [(4, .toTable 2)]

private noncomputable def p5_sub_683 : DagTree := DagTree.split p5_ent_681 73466719930 p5_ent_682

private noncomputable def p5_sub_684 : DagTree := DagTree.split p5_ent_680 73462671030 p5_sub_683

private noncomputable def p5_sub_685 : DagTree := DagTree.split p5_sub_679 73462655879 p5_sub_684

private noncomputable def p5_sub_686 : DagTree := DagTree.split p5_sub_676 73462554811 p5_sub_685

noncomputable def p5_chunk_687 : DagTree := p5_sub_686

private noncomputable def p5_ent_688 : DagTree :=
  DagTree.entry 175399574 3305738569 73291400224 [(4, .toTable 1)]

private noncomputable def p5_ent_689 : DagTree :=
  DagTree.entry 175448718 3305689425 73291400224 [(1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p5_sub_690 : DagTree := DagTree.split p5_ent_688 73466799798 p5_ent_689

private noncomputable def p5_ent_691 : DagTree :=
  DagTree.entry 175448726 3305689417 73291400224 [(1, .toTable 4)]

private noncomputable def p5_ent_692 : DagTree :=
  DagTree.entry 185860288 3288862721 73284985090 [(2, .toTable 3)]

private noncomputable def p5_sub_693 : DagTree := DagTree.split p5_ent_691 73466848950 p5_ent_692

private noncomputable def p5_sub_694 : DagTree := DagTree.split p5_sub_690 73466848942 p5_sub_693

private noncomputable def p5_ent_695 : DagTree :=
  DagTree.entry 185860300 3288862979 73284985360 [(2, .toTable 3)]

private noncomputable def p5_ent_696 : DagTree :=
  DagTree.entry 187957440 3288870913 73287090434 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 69))), (6, .toTable 0)]

private noncomputable def p5_sub_697 : DagTree := DagTree.split p5_ent_695 73470845660 p5_ent_696

private noncomputable def p5_ent_698 : DagTree :=
  DagTree.entry 187957444 3288870915 73287090440 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 69))), (6, .toTable 1)]

private noncomputable def p5_ent_699 : DagTree :=
  DagTree.entry 187957442 3288871169 73287090692 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 3), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_700 : DagTree :=
  DagTree.entry 187957450 3288871173 73287090704 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_701 : DagTree := DagTree.split p5_ent_699 73475048134 p5_ent_700

private noncomputable def p5_sub_702 : DagTree := DagTree.split p5_ent_698 73475047884 p5_sub_701

private noncomputable def p5_sub_703 : DagTree := DagTree.split p5_sub_697 73475047874 p5_sub_702

private noncomputable def p5_sub_704 : DagTree := DagTree.split p5_sub_694 73470845378 p5_sub_703

noncomputable def p5_chunk_705 : DagTree := p5_sub_704

noncomputable def p5_node_706 : DagTree := DagTree.split p5_chunk_687 73466733242 p5_chunk_705

private noncomputable def p5_ent_707 : DagTree :=
  DagTree.entry 187957452 3288871171 73287090704 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_708 : DagTree :=
  DagTree.entry 187957700 3288870923 73287090704 []

private noncomputable def p5_sub_709 : DagTree := DagTree.split p5_ent_707 73475048156 p5_ent_708

private noncomputable def p5_ent_710 : DagTree :=
  DagTree.entry 187957962 3288871189 73287091232 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_ent_711 : DagTree :=
  DagTree.entry 187957964 3288871187 73287091232 [(1, .toTable 2), (3, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p5_sub_712 : DagTree := DagTree.split p5_ent_710 73475049194 p5_ent_711

private noncomputable def p5_sub_713 : DagTree := DagTree.split p5_sub_709 73475048404 p5_sub_712

private noncomputable def p5_ent_714 : DagTree :=
  DagTree.entry 187957972 3288871179 73287091232 [(1, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p5_ent_715 : DagTree :=
  DagTree.entry 187973834 3288871685 73287107600 [(4, .toTable 1)]

private noncomputable def p5_sub_716 : DagTree := DagTree.split p5_ent_714 73475049204 p5_ent_715

private noncomputable def p5_ent_717 : DagTree :=
  DagTree.entry 187973836 3288871683 73287107600 [(4, .toTable 2)]

private noncomputable def p5_ent_718 : DagTree :=
  DagTree.entry 187974346 3288872213 73287108640 []

private noncomputable def p5_ent_719 : DagTree :=
  DagTree.entry 187974348 3288872211 73287108640 []

private noncomputable def p5_sub_720 : DagTree := DagTree.split p5_ent_718 73475082986 p5_ent_719

private noncomputable def p5_sub_721 : DagTree := DagTree.split p5_ent_717 73475081436 p5_sub_720

private noncomputable def p5_sub_722 : DagTree := DagTree.split p5_sub_716 73475081434 p5_sub_721

private noncomputable def p5_sub_723 : DagTree := DagTree.split p5_sub_713 73475049196 p5_sub_722

noncomputable def p5_chunk_724 : DagTree := p5_sub_723

private noncomputable def p5_ent_725 : DagTree :=
  DagTree.entry 187974356 3288872203 73287108640 []

private noncomputable def p5_ent_726 : DagTree :=
  DagTree.entry 187981826 3288895553 73287139460 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_727 : DagTree := DagTree.split p5_ent_725 73475082996 p5_ent_726

private noncomputable def p5_ent_728 : DagTree :=
  DagTree.entry 187981830 3288895681 73287139592 [(1, .toTable 1)]

private noncomputable def p5_ent_729 : DagTree :=
  DagTree.entry 187981952 3288895553 73287139586 [(4, .toTable 1)]

private noncomputable def p5_sub_730 : DagTree := DagTree.split p5_ent_728 73475121422 p5_ent_729

private noncomputable def p5_sub_731 : DagTree := DagTree.split p5_sub_727 73475121286 p5_sub_730

private noncomputable def p5_ent_732 : DagTree :=
  DagTree.entry 187981954 3288895557 73287139592 [(4, .toTable 1)]

private noncomputable def p5_ent_733 : DagTree :=
  DagTree.entry 187982342 3288895937 73287140360 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_734 : DagTree := DagTree.split p5_ent_732 73475121546 p5_ent_733

private noncomputable def p5_ent_735 : DagTree :=
  DagTree.entry 187982350 3288896961 73287141392 [(0, .toTable 3)]

private noncomputable def p5_ent_736 : DagTree :=
  DagTree.entry 187983366 3288895945 73287141392 [(0, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p5_ent_737 : DagTree :=
  DagTree.entry 187990210 3288887553 73287139844 []

private noncomputable def p5_sub_738 : DagTree := DagTree.split p5_ent_736 73475124758 p5_ent_737

private noncomputable def p5_sub_739 : DagTree := DagTree.split p5_ent_735 73475123742 p5_sub_738

private noncomputable def p5_sub_740 : DagTree := DagTree.split p5_sub_734 73475122702 p5_sub_739

private noncomputable def p5_sub_741 : DagTree := DagTree.split p5_sub_731 73475121538 p5_sub_740

noncomputable def p5_chunk_742 : DagTree := p5_sub_741

noncomputable def p5_node_743 : DagTree := DagTree.split p5_chunk_724 73475082988 p5_chunk_742

noncomputable def p5_node_744 : DagTree := DagTree.split p5_node_706 73475048154 p5_node_743

noncomputable def p5_node_745 : DagTree := DagTree.split p5_node_669 73462507182 p5_node_744

private noncomputable def p5_ent_746 : DagTree :=
  DagTree.entry 187990218 3288887557 73287139856 []

private noncomputable def p5_ent_747 : DagTree :=
  DagTree.entry 187990220 3288887555 73287139856 []

private noncomputable def p5_sub_748 : DagTree := DagTree.split p5_ent_746 73475130074 p5_ent_747

private noncomputable def p5_ent_749 : DagTree :=
  DagTree.entry 187981830 3288961089 73287205000 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_750 : DagTree :=
  DagTree.entry 187981958 3288961097 73287205136 []

private noncomputable def p5_sub_751 : DagTree := DagTree.split p5_ent_749 73475186830 p5_ent_750

private noncomputable def p5_sub_752 : DagTree := DagTree.split p5_sub_748 73475130076 p5_sub_751

private noncomputable def p5_ent_753 : DagTree :=
  DagTree.entry 187981958 3288961345 73287205384 [(4, .toTable 0)]

private noncomputable def p5_ent_754 : DagTree :=
  DagTree.entry 187982350 3288961473 73287205904 [(0, .toTable 3)]

private noncomputable def p5_sub_755 : DagTree := DagTree.split p5_ent_753 73475187342 p5_ent_754

private noncomputable def p5_ent_756 : DagTree :=
  DagTree.entry 188014592 3288928321 73287204994 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_757 : DagTree :=
  DagTree.entry 187957446 3293065473 73291285000 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toTable 0)]

private noncomputable def p5_sub_758 : DagTree := DagTree.split p5_ent_756 73475219586 p5_ent_757

private noncomputable def p5_sub_759 : DagTree := DagTree.split p5_sub_755 73475188254 p5_sub_758

private noncomputable def p5_sub_760 : DagTree := DagTree.split p5_sub_752 73475187094 p5_sub_759

noncomputable def p5_chunk_761 : DagTree := p5_sub_760

private noncomputable def p5_ent_762 : DagTree :=
  DagTree.entry 187957462 3293065481 73291285024 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p5_ent_763 : DagTree :=
  DagTree.entry 187957466 3293065477 73291285024 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p5_sub_764 : DagTree := DagTree.split p5_ent_762 73479242486 p5_ent_763

private noncomputable def p5_ent_765 : DagTree :=
  DagTree.entry 187957700 3293065219 73291285000 []

private noncomputable def p5_ent_766 : DagTree :=
  DagTree.entry 187973824 3293065217 73291301122 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_sub_767 : DagTree := DagTree.split p5_ent_765 73479242700 p5_ent_766

private noncomputable def p5_sub_768 : DagTree := DagTree.split p5_sub_764 73479242490 p5_sub_767

private noncomputable def p5_ent_769 : DagTree :=
  DagTree.entry 187973830 3293065985 73291301896 [(4, .toTable 1)]

private noncomputable def p5_ent_770 : DagTree :=
  DagTree.entry 187973846 3293065993 73291301920 [(4, .toTable 2)]

private noncomputable def p5_sub_771 : DagTree := DagTree.split p5_ent_769 73479275726 p5_ent_770

private noncomputable def p5_ent_772 : DagTree :=
  DagTree.entry 187973850 3293065989 73291301920 [(4, .toTable 1)]

private noncomputable def p5_ent_773 : DagTree :=
  DagTree.entry 187974346 3293065493 73291301920 []

private noncomputable def p5_ent_774 : DagTree :=
  DagTree.entry 187975104 3293098497 73291335682 [(4, .toTable 2)]

private noncomputable def p5_sub_775 : DagTree := DagTree.split p5_ent_773 73479276266 p5_ent_774

private noncomputable def p5_sub_776 : DagTree := DagTree.split p5_ent_772 73479275770 p5_sub_775

private noncomputable def p5_sub_777 : DagTree := DagTree.split p5_sub_771 73479275766 p5_sub_776

private noncomputable def p5_sub_778 : DagTree := DagTree.split p5_sub_768 73479274946 p5_sub_777

noncomputable def p5_chunk_779 : DagTree := p5_sub_778

noncomputable def p5_node_780 : DagTree := DagTree.split p5_chunk_761 73479242446 p5_chunk_779

private noncomputable def p5_ent_781 : DagTree :=
  DagTree.entry 187981830 3293089857 73291333768 [(0, .toTable 1), (2, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_782 : DagTree :=
  DagTree.entry 187981838 3293089873 73291333792 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_sub_783 : DagTree := DagTree.split p5_ent_781 73479315598 p5_ent_782

private noncomputable def p5_ent_784 : DagTree :=
  DagTree.entry 187981958 3293089865 73291333904 []

private noncomputable def p5_ent_785 : DagTree :=
  DagTree.entry 187981974 3293090121 73291334176 [(4, .toTable 2)]

private noncomputable def p5_sub_786 : DagTree := DagTree.split p5_ent_784 73479315862 p5_ent_785

private noncomputable def p5_sub_787 : DagTree := DagTree.split p5_sub_783 73479315630 p5_sub_786

private noncomputable def p5_ent_788 : DagTree :=
  DagTree.entry 187981978 3293090117 73291334176 [(4, .toTable 2)]

private noncomputable def p5_ent_789 : DagTree :=
  DagTree.entry 187982350 3293090241 73291334672 [(0, .toTable 2)]

private noncomputable def p5_sub_790 : DagTree := DagTree.split p5_ent_788 73479316154 p5_ent_789

private noncomputable def p5_ent_791 : DagTree :=
  DagTree.entry 187990214 3293081857 73291334152 []

private noncomputable def p5_ent_792 : DagTree :=
  DagTree.entry 187990230 3293081865 73291334176 []

private noncomputable def p5_ent_793 : DagTree :=
  DagTree.entry 187990234 3293081861 73291334176 []

private noncomputable def p5_sub_794 : DagTree := DagTree.split p5_ent_792 73479324406 p5_ent_793

private noncomputable def p5_sub_795 : DagTree := DagTree.split p5_ent_791 73479324366 p5_sub_794

private noncomputable def p5_sub_796 : DagTree := DagTree.split p5_sub_790 73479317022 p5_sub_795

private noncomputable def p5_sub_797 : DagTree := DagTree.split p5_sub_787 73479316150 p5_sub_796

noncomputable def p5_chunk_798 : DagTree := p5_sub_797

private noncomputable def p5_ent_799 : DagTree :=
  DagTree.entry 187981958 3293155393 73291399432 []

private noncomputable def p5_ent_800 : DagTree :=
  DagTree.entry 187981966 3293155409 73291399456 []

private noncomputable def p5_sub_801 : DagTree := DagTree.split p5_ent_799 73479381390 p5_ent_800

private noncomputable def p5_ent_802 : DagTree :=
  DagTree.entry 188047886 3293090257 73291400224 [(1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p5_ent_803 : DagTree :=
  DagTree.entry 188048902 3293090249 73291401232 [(0, .toTable 4), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p5_sub_804 : DagTree := DagTree.split p5_ent_802 73479448110 p5_ent_803

private noncomputable def p5_sub_805 : DagTree := DagTree.split p5_sub_801 73479381422 p5_sub_804

private noncomputable def p5_ent_806 : DagTree :=
  DagTree.entry 192176654 3288896977 73291335712 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_807 : DagTree :=
  DagTree.entry 192177670 3288895961 73291335712 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_sub_808 : DagTree := DagTree.split p5_ent_806 73483512366 p5_ent_807

private noncomputable def p5_ent_809 : DagTree :=
  DagTree.entry 192176654 3288961489 73291400224 [(1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_810 : DagTree :=
  DagTree.entry 192177670 3288961481 73291401232 [(0, .toTable 4), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_811 : DagTree :=
  DagTree.entry 236191808 3238526977 73284980866 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p5_sub_812 : DagTree := DagTree.split p5_ent_810 73483578902 p5_ent_811

private noncomputable def p5_sub_813 : DagTree := DagTree.split p5_ent_809 73483576878 p5_sub_812

private noncomputable def p5_sub_814 : DagTree := DagTree.split p5_sub_808 73483513382 p5_sub_813

private noncomputable def p5_sub_815 : DagTree := DagTree.split p5_sub_805 73479450134 p5_sub_814

noncomputable def p5_chunk_816 : DagTree := p5_sub_815

noncomputable def p5_node_817 : DagTree := DagTree.split p5_chunk_798 73479324410 p5_chunk_816

noncomputable def p5_node_818 : DagTree := DagTree.split p5_node_780 73479310786 p5_node_817

private noncomputable def p5_ent_819 : DagTree :=
  DagTree.entry 236191809 3240628224 73287082114 []

private noncomputable def p5_ent_820 : DagTree :=
  DagTree.entry 236195904 3240624129 73287082114 []

private noncomputable def p5_sub_821 : DagTree := DagTree.split p5_ent_819 73523273923 p5_ent_820

private noncomputable def p5_ent_822 : DagTree :=
  DagTree.entry 238293016 3238535175 73287090272 [(4, .toTable 5)]

private noncomputable def p5_ent_823 : DagTree :=
  DagTree.entry 238301192 3238543367 73287106640 []

private noncomputable def p5_sub_824 : DagTree := DagTree.split p5_ent_822 73525383288 p5_ent_823

private noncomputable def p5_sub_825 : DagTree := DagTree.split p5_sub_821 73523278018 p5_sub_824

private noncomputable def p5_ent_826 : DagTree :=
  DagTree.entry 238329861 3238547530 73287139472 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_827 : DagTree :=
  DagTree.entry 238329877 3238613066 73287205024 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_sub_828 : DagTree := DagTree.split p5_ent_826 73525469333 p5_ent_827

private noncomputable def p5_ent_829 : DagTree :=
  DagTree.entry 238329857 3242741824 73291333762 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_830 : DagTree :=
  DagTree.entry 238329863 3242807368 73291399312 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p5_ent_831 : DagTree :=
  DagTree.entry 36986958 3708293121 73555542160 [(0, .toTable 1)]

private noncomputable def p5_sub_832 : DagTree := DagTree.split p5_ent_830 73529729175 p5_ent_831

private noncomputable def p5_sub_833 : DagTree := DagTree.split p5_ent_829 73529663619 p5_sub_832

private noncomputable def p5_sub_834 : DagTree := DagTree.split p5_sub_828 73525534901 p5_sub_833

private noncomputable def p5_sub_835 : DagTree := DagTree.split p5_sub_825 73525407832 p5_sub_834

noncomputable def p5_chunk_836 : DagTree := p5_sub_835

private noncomputable def p5_ent_837 : DagTree :=
  DagTree.entry 36987086 3708293137 73555542304 [(1, .toTable 2)]

private noncomputable def p5_ent_838 : DagTree :=
  DagTree.entry 36987098 3708293125 73555542304 [(1, .toTable 2)]

private noncomputable def p5_sub_839 : DagTree := DagTree.split p5_ent_837 73592529390 p5_ent_838

private noncomputable def p5_ent_840 : DagTree :=
  DagTree.entry 36986973 3708325890 73555574944 []

private noncomputable def p5_ent_841 : DagTree :=
  DagTree.entry 37019854 3708293393 73555575328 []

private noncomputable def p5_sub_842 : DagTree := DagTree.split p5_ent_840 73592561917 p5_ent_841

private noncomputable def p5_sub_843 : DagTree := DagTree.split p5_sub_839 73592529402 p5_sub_842

private noncomputable def p5_ent_844 : DagTree :=
  DagTree.entry 37019866 3708293381 73555575328 []

private noncomputable def p5_ent_845 : DagTree :=
  DagTree.entry 37019971 3708358784 73555640836 []

private noncomputable def p5_sub_846 : DagTree := DagTree.split p5_ent_844 73592595194 p5_ent_845

private noncomputable def p5_ent_847 : DagTree :=
  DagTree.entry 36986967 3712487432 73559736480 []

private noncomputable def p5_ent_848 : DagTree :=
  DagTree.entry 36986971 3712487428 73559736480 []

private noncomputable def p5_ent_849 : DagTree :=
  DagTree.entry 36986973 3712487426 73559736480 []

private noncomputable def p5_sub_850 : DagTree := DagTree.split p5_ent_848 73596723451 p5_ent_849

private noncomputable def p5_sub_851 : DagTree := DagTree.split p5_ent_847 73596723447 p5_sub_850

private noncomputable def p5_sub_852 : DagTree := DagTree.split p5_sub_846 73592660807 p5_sub_851

private noncomputable def p5_sub_853 : DagTree := DagTree.split p5_sub_843 73592595182 p5_sub_852

noncomputable def p5_chunk_854 : DagTree := p5_sub_853

noncomputable def p5_node_855 : DagTree := DagTree.split p5_chunk_836 73592529118 p5_chunk_854

private noncomputable def p5_ent_856 : DagTree :=
  DagTree.entry 37003483 3712503812 73559769376 []

private noncomputable def p5_ent_857 : DagTree :=
  DagTree.entry 41181262 3708325889 73559769232 [(0, .toTable 2)]

private noncomputable def p5_sub_858 : DagTree := DagTree.split p5_ent_856 73596772859 p5_ent_857

private noncomputable def p5_ent_859 : DagTree :=
  DagTree.entry 41214042 3708358661 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631148634, opp0 := 8003325957, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631148634, opp0 := 8003325957, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41214170, opp0 := 72427835397, next0 := 142279311648, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41214170, opp0 := 72427835397, next0 := 142279311648, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_860 : DagTree :=
  DagTree.entry 41214146 3708358657 73559834884 [(1, .toTable 1)]

private noncomputable def p5_sub_861 : DagTree := DagTree.split p5_ent_859 73601048826 p5_ent_860

private noncomputable def p5_sub_862 : DagTree := DagTree.split p5_sub_858 73600950494 p5_sub_861

private noncomputable def p5_ent_863 : DagTree :=
  DagTree.entry 41214658 3708358913 73559835652 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68760691394, opp0 := 3708359937, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68760691394, opp0 := 3708359937, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_864 : DagTree :=
  DagTree.entry 41246798 3708325905 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631181390, opp0 := 8003293201, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631181390, opp0 := 8003293201, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_865 : DagTree := DagTree.split p5_ent_863 73601050310 p5_ent_864

private noncomputable def p5_ent_866 : DagTree :=
  DagTree.entry 41246806 3708325897 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631181398, opp0 := 8003293193, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631181398, opp0 := 8003293193, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_867 : DagTree :=
  DagTree.entry 41246810 3708325893 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631181402, opp0 := 8003293189, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631181402, opp0 := 8003293189, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_868 : DagTree :=
  DagTree.entry 53764419 3695743104 73559769604 []

private noncomputable def p5_sub_869 : DagTree := DagTree.split p5_ent_867 73601081594 p5_ent_868

private noncomputable def p5_sub_870 : DagTree := DagTree.split p5_ent_866 73601081590 p5_sub_869

private noncomputable def p5_sub_871 : DagTree := DagTree.split p5_sub_865 73601081582 p5_sub_870

private noncomputable def p5_sub_872 : DagTree := DagTree.split p5_sub_862 73601049030 p5_sub_871

noncomputable def p5_chunk_873 : DagTree := p5_sub_872

private noncomputable def p5_ent_874 : DagTree :=
  DagTree.entry 57958401 3691548672 73559769154 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435137, opp0 := 3691614208, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435137, opp0 := 3691614208, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023937, opp0 := 72411025408, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023937, opp0 := 72411025408, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_875 : DagTree :=
  DagTree.entry 57958405 3691548674 73559769160 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435141, opp0 := 3691614210, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435141, opp0 := 3691614210, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023941, opp0 := 72411025410, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023941, opp0 := 72411025410, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_876 : DagTree := DagTree.split p5_ent_874 73617727555 p5_ent_875

private noncomputable def p5_ent_877 : DagTree :=
  DagTree.entry 57958421 3691548682 73559769184 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68777435157, opp0 := 3691614218, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68777435157, opp0 := 3691614218, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023957, opp0 := 72411025418, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023957, opp0 := 72411025418, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_878 : DagTree :=
  DagTree.entry 89433536 3660075520 73559771137 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4384400832, opp0 := 3660141056, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4384400832, opp0 := 3660141056, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_879 : DagTree := DagTree.split p5_ent_877 73617727605 p5_ent_878

private noncomputable def p5_sub_880 : DagTree := DagTree.split p5_sub_876 73617727565 p5_sub_879

private noncomputable def p5_ent_881 : DagTree :=
  DagTree.entry 123020996 3626553603 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712955588, opp0 := 7921520899, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8712955588, opp0 := 7921520899, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_882 : DagTree :=
  DagTree.entry 171188366 3574075457 73555525904 []

private noncomputable def p5_sub_883 : DagTree := DagTree.split p5_ent_881 73682857676 p5_ent_882

private noncomputable def p5_ent_884 : DagTree :=
  DagTree.entry 171188614 3574075457 73555526152 []

private noncomputable def p5_ent_885 : DagTree :=
  DagTree.entry 171189910 3574075721 73555527712 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68890666646, opp0 := 3578270025, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68890666646, opp0 := 3578270025, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384214, opp0 := 72293552457, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384214, opp0 := 72293552457, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_886 : DagTree :=
  DagTree.entry 171271830 3578302793 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8761206422, opp0 := 7873270089, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8761206422, opp0 := 7873270089, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_887 : DagTree := DagTree.split p5_ent_885 73726717622 p5_ent_886

private noncomputable def p5_sub_888 : DagTree := DagTree.split p5_ent_884 73726714766 p5_sub_887

private noncomputable def p5_sub_889 : DagTree := DagTree.split p5_sub_883 73726714270 p5_sub_888

private noncomputable def p5_sub_890 : DagTree := DagTree.split p5_sub_880 73649204673 p5_sub_889

noncomputable def p5_chunk_891 : DagTree := p5_sub_890

noncomputable def p5_node_892 : DagTree := DagTree.split p5_chunk_873 73613534023 p5_chunk_891

noncomputable def p5_node_893 : DagTree := DagTree.split p5_node_855 73596723453 p5_node_892

noncomputable def p5_node_894 : DagTree := DagTree.split p5_node_818 73521172674 p5_node_893

noncomputable def p5_node_895 : DagTree := DagTree.split p5_node_745 73475130054 p5_node_894

private noncomputable def p5_ent_896 : DagTree :=
  DagTree.entry 175383182 3574075729 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859918, opp0 := 3574076753, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859918, opp0 := 3574076753, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384206, opp0 := 72293552465, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384206, opp0 := 72293552465, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_897 : DagTree :=
  DagTree.entry 175383194 3574075717 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859930, opp0 := 3574076741, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859930, opp0 := 3574076741, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384218, opp0 := 72293552453, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384218, opp0 := 72293552453, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_898 : DagTree := DagTree.split p5_ent_896 73735104174 p5_ent_897

private noncomputable def p5_ent_899 : DagTree :=
  DagTree.entry 175384194 3574075713 73559721988 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894860930, opp0 := 3574075717, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894860930, opp0 := 3574075717, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384198, opp0 := 72293552449, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384198, opp0 := 72293552449, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_900 : DagTree :=
  DagTree.entry 175400598 3574174025 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765335190, opp0 := 7869141321, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765335190, opp0 := 7869141321, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_901 : DagTree := DagTree.split p5_ent_899 73735106182 p5_ent_900

private noncomputable def p5_sub_902 : DagTree := DagTree.split p5_sub_898 73735104186 p5_sub_901

private noncomputable def p5_ent_903 : DagTree :=
  DagTree.entry 175449742 3574124881 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765384334, opp0 := 7869092177, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765384334, opp0 := 7869092177, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_904 : DagTree :=
  DagTree.entry 175464462 3574108241 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765399054, opp0 := 7869075537, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765399054, opp0 := 7869075537, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_sub_905 : DagTree := DagTree.split p5_ent_903 73735286446 p5_ent_904

private noncomputable def p5_ent_906 : DagTree :=
  DagTree.entry 175464602 3574108485 73559835168 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765399194, opp0 := 7869075781, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765399194, opp0 := 7869075781, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_907 : DagTree :=
  DagTree.entry 175465094 3574109505 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765399686, opp0 := 7869076801, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765399686, opp0 := 7869076801, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p5_sub_908 : DagTree := DagTree.split p5_ent_906 73735299770 p5_ent_907

private noncomputable def p5_sub_909 : DagTree := DagTree.split p5_sub_905 73735299246 p5_sub_908

private noncomputable def p5_sub_910 : DagTree := DagTree.split p5_sub_902 73735237302 p5_sub_909

noncomputable def p5_chunk_911 : DagTree := p5_sub_910

private noncomputable def p5_ent_912 : DagTree :=
  DagTree.entry 175465110 3574109513 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8765399702, opp0 := 7869076809, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8765399702, opp0 := 7869076809, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_913 : DagTree :=
  DagTree.entry 187957466 3557306629 73555526176 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_sub_914 : DagTree := DagTree.split p5_ent_912 73735301814 p5_ent_913

private noncomputable def p5_ent_915 : DagTree :=
  DagTree.entry 187957696 3557306369 73555526146 [(1, .toTable 1)]

private noncomputable def p5_ent_916 : DagTree :=
  DagTree.entry 187957700 3557306371 73555526152 []

private noncomputable def p5_sub_917 : DagTree := DagTree.split p5_ent_915 73743483842 p5_ent_916

private noncomputable def p5_sub_918 : DagTree := DagTree.split p5_sub_914 73743483642 p5_sub_917

private noncomputable def p5_ent_919 : DagTree :=
  DagTree.entry 187958490 3557307141 73555527712 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907435226, opp0 := 3561501445, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907435226, opp0 := 3561501445, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152794, opp0 := 72276783877, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152794, opp0 := 72276783877, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_920 : DagTree :=
  DagTree.entry 187958720 3557306881 73555527682 [(0, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907435456, opp0 := 3561501185, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907435456, opp0 := 3561501185, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153024, opp0 := 72276783617, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153024, opp0 := 72276783617, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_921 : DagTree := DagTree.split p5_ent_919 73743486202 p5_ent_920

private noncomputable def p5_ent_922 : DagTree :=
  DagTree.entry 187973836 3557306627 73555542544 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_923 : DagTree :=
  DagTree.entry 187974348 3557306643 73555543072 [(2, .toTable 3)]

private noncomputable def p5_ent_924 : DagTree :=
  DagTree.entry 187974858 3557307141 73555544080 [(2, .toTable 0)]

private noncomputable def p5_sub_925 : DagTree := DagTree.split p5_ent_923 73743517420 p5_ent_924

private noncomputable def p5_sub_926 : DagTree := DagTree.split p5_ent_922 73743516380 p5_sub_925

private noncomputable def p5_sub_927 : DagTree := DagTree.split p5_sub_921 73743486402 p5_sub_926

private noncomputable def p5_sub_928 : DagTree := DagTree.split p5_sub_918 73743483852 p5_sub_927

noncomputable def p5_chunk_929 : DagTree := p5_sub_928

noncomputable def p5_node_930 : DagTree := DagTree.split p5_chunk_911 73735301774 p5_chunk_929

private noncomputable def p5_ent_931 : DagTree :=
  DagTree.entry 187975104 3557306883 73555544068 []

private noncomputable def p5_ent_932 : DagTree :=
  DagTree.entry 187974874 3557339909 73555576864 [(2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p5_sub_933 : DagTree := DagTree.split p5_ent_931 73743519172 p5_ent_932

private noncomputable def p5_ent_934 : DagTree :=
  DagTree.entry 187981830 3557331009 73555574920 [(0, .toTable 3), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_935 : DagTree :=
  DagTree.entry 187982208 3557331009 73555575298 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p5_sub_936 : DagTree := DagTree.split p5_ent_934 73743556750 p5_ent_935

private noncomputable def p5_sub_937 : DagTree := DagTree.split p5_sub_933 73743551738 p5_sub_936

private noncomputable def p5_ent_938 : DagTree :=
  DagTree.entry 187982210 3557331013 73555575304 [(0, .toTable 1)]

private noncomputable def p5_ent_939 : DagTree :=
  DagTree.entry 187982210 3557331521 73555575812 []

private noncomputable def p5_sub_940 : DagTree := DagTree.split p5_ent_938 73743557514 p5_ent_939

private noncomputable def p5_ent_941 : DagTree :=
  DagTree.entry 187982350 3557331393 73555575824 [(0, .toTable 3)]

private noncomputable def p5_ent_942 : DagTree :=
  DagTree.entry 187982722 3557331021 73555575824 [(1, .toTable 3)]

private noncomputable def p5_ent_943 : DagTree :=
  DagTree.entry 187990234 3557323013 73555575328 []

private noncomputable def p5_sub_944 : DagTree := DagTree.split p5_ent_942 73743558546 p5_ent_943

private noncomputable def p5_sub_945 : DagTree := DagTree.split p5_ent_941 73743558174 p5_sub_944

private noncomputable def p5_sub_946 : DagTree := DagTree.split p5_sub_940 73743558022 p5_sub_945

private noncomputable def p5_sub_947 : DagTree := DagTree.split p5_sub_937 73743557506 p5_sub_946

noncomputable def p5_chunk_948 : DagTree := p5_sub_947

private noncomputable def p5_ent_949 : DagTree :=
  DagTree.entry 188006604 3557307139 73555575824 [(1, .toTable 3)]

private noncomputable def p5_ent_950 : DagTree :=
  DagTree.entry 187981838 3557396545 73555640464 [(0, .toTable 3)]

private noncomputable def p5_sub_951 : DagTree := DagTree.split p5_ent_949 73743582428 p5_ent_950

private noncomputable def p5_ent_952 : DagTree :=
  DagTree.entry 187981966 3557396801 73555640848 [(0, .toTable 3)]

private noncomputable def p5_ent_953 : DagTree :=
  DagTree.entry 187982210 3557396545 73555640836 []

private noncomputable def p5_sub_954 : DagTree := DagTree.split p5_ent_952 73743622814 p5_ent_953

private noncomputable def p5_sub_955 : DagTree := DagTree.split p5_sub_951 73743622302 p5_sub_954

private noncomputable def p5_ent_956 : DagTree :=
  DagTree.entry 187957454 3561500929 73559720464 [(0, .toTable 1)]

private noncomputable def p5_ent_957 : DagTree :=
  DagTree.entry 187957966 3561500945 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907434702, opp0 := 3561501969, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66576, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907434702, opp0 := 3561501969, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188879, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_958 : DagTree := DagTree.split p5_ent_956 73747677918 p5_ent_957

private noncomputable def p5_ent_959 : DagTree :=
  DagTree.entry 187957974 3561500937 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907434710, opp0 := 3561501961, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907434710, opp0 := 3561501961, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_960 : DagTree :=
  DagTree.entry 187957978 3561500933 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68907434714, opp0 := 3561501957, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68907434714, opp0 := 3561501957, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_961 : DagTree :=
  DagTree.entry 187974854 3561501441 73559738376 [(2, .toTable 0)]

private noncomputable def p5_sub_962 : DagTree := DagTree.split p5_ent_960 73747678970 p5_ent_961

private noncomputable def p5_sub_963 : DagTree := DagTree.split p5_ent_959 73747678966 p5_sub_962

private noncomputable def p5_sub_964 : DagTree := DagTree.split p5_sub_958 73747678958 p5_sub_963

private noncomputable def p5_sub_965 : DagTree := DagTree.split p5_sub_955 73743623046 p5_sub_964

noncomputable def p5_chunk_966 : DagTree := p5_sub_965

noncomputable def p5_node_967 : DagTree := DagTree.split p5_chunk_948 73743565562 p5_chunk_966

noncomputable def p5_node_968 : DagTree := DagTree.split p5_node_930 73743518938 p5_node_967

private noncomputable def p5_ent_969 : DagTree :=
  DagTree.entry 187974874 3561501445 73559738400 [(2, .toTable 2)]

private noncomputable def p5_ent_970 : DagTree :=
  DagTree.entry 187974862 3561534209 73559771152 [(0, .toTable 2)]

private noncomputable def p5_sub_971 : DagTree := DagTree.split p5_ent_969 73747713274 p5_ent_970

private noncomputable def p5_ent_972 : DagTree :=
  DagTree.entry 187981838 3561525313 73559769232 [(0, .toTable 2)]

private noncomputable def p5_ent_973 : DagTree :=
  DagTree.entry 187982210 3561525313 73559769604 []

private noncomputable def p5_sub_974 : DagTree := DagTree.split p5_ent_972 73747751070 p5_ent_973

private noncomputable def p5_sub_975 : DagTree := DagTree.split p5_sub_971 73747746014 p5_sub_974

private noncomputable def p5_ent_976 : DagTree :=
  DagTree.entry 188006604 3561500931 73559769616 []

private noncomputable def p5_ent_977 : DagTree :=
  DagTree.entry 188006614 3561501449 73559770144 [(1, .toTable 2)]

private noncomputable def p5_sub_978 : DagTree := DagTree.split p5_ent_976 73747776220 p5_ent_977

private noncomputable def p5_ent_979 : DagTree :=
  DagTree.entry 188040398 3561534225 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777974990, opp0 := 7856501521, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777974990, opp0 := 7856501521, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_980 : DagTree :=
  DagTree.entry 188040410 3561534213 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 7856501509, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 7856501509, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_981 : DagTree :=
  DagTree.entry 188040640 3561533953 73559836674 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975232, opp0 := 7856501249, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777975232, opp0 := 7856501249, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p5_sub_982 : DagTree := DagTree.split p5_ent_980 73747877114 p5_ent_981

private noncomputable def p5_sub_983 : DagTree := DagTree.split p5_ent_979 73747877102 p5_sub_982

private noncomputable def p5_sub_984 : DagTree := DagTree.split p5_sub_978 73747776758 p5_sub_983

private noncomputable def p5_sub_985 : DagTree := DagTree.split p5_sub_975 73747751814 p5_sub_984

noncomputable def p5_chunk_986 : DagTree := p5_sub_985

private noncomputable def p5_ent_987 : DagTree :=
  DagTree.entry 188047374 3561525329 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981966, opp0 := 7856492625, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777981966, opp0 := 7856492625, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_988 : DagTree :=
  DagTree.entry 188047510 3561525577 73559835168 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777982102, opp0 := 7856492873, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777982102, opp0 := 7856492873, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_989 : DagTree := DagTree.split p5_ent_987 73747882158 p5_ent_988

private noncomputable def p5_ent_990 : DagTree :=
  DagTree.entry 188047514 3561525573 73559835168 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777982106, opp0 := 7856492869, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777982106, opp0 := 7856492869, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_991 : DagTree :=
  DagTree.entry 188048534 3561526089 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983126, opp0 := 7856493385, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777983126, opp0 := 7856493385, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_992 : DagTree := DagTree.split p5_ent_990 73747882682 p5_ent_991

private noncomputable def p5_sub_993 : DagTree := DagTree.split p5_sub_989 73747882678 p5_sub_992

private noncomputable def p5_ent_994 : DagTree :=
  DagTree.entry 188048538 3561526085 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983130, opp0 := 7856493381, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777983130, opp0 := 7856493381, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_995 : DagTree :=
  DagTree.entry 188048910 3561525713 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983502, opp0 := 7856493009, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777983502, opp0 := 7856493009, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_996 : DagTree := DagTree.split p5_ent_994 73747885242 p5_ent_995

private noncomputable def p5_ent_997 : DagTree :=
  DagTree.entry 188048918 3561525705 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983510, opp0 := 7856493001, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777983510, opp0 := 7856493001, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_998 : DagTree :=
  DagTree.entry 188072150 3561502473 73559836704 [(6, .toTable 6)]

private noncomputable def p5_ent_999 : DagTree :=
  DagTree.entry 188072154 3561502469 73559836704 [(6, .toTable 6)]

private noncomputable def p5_sub_1000 : DagTree := DagTree.split p5_ent_998 73747908854 p5_ent_999

private noncomputable def p5_sub_1001 : DagTree := DagTree.split p5_ent_997 73747885622 p5_sub_1000

private noncomputable def p5_sub_1002 : DagTree := DagTree.split p5_sub_996 73747885614 p5_sub_1001

private noncomputable def p5_sub_1003 : DagTree := DagTree.split p5_sub_993 73747885238 p5_sub_1002

noncomputable def p5_chunk_1004 : DagTree := p5_sub_1003

noncomputable def p5_node_1005 : DagTree := DagTree.split p5_chunk_986 73747877314 p5_chunk_1004

private noncomputable def p5_ent_1006 : DagTree :=
  DagTree.entry 192151746 3557306625 73559720452 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p5_ent_1007 : DagTree :=
  DagTree.entry 192152266 3557306645 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629002, opp0 := 3557307669, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629002, opp0 := 3557307669, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1008 : DagTree := DagTree.split p5_ent_1006 73751872198 p5_ent_1007

private noncomputable def p5_ent_1009 : DagTree :=
  DagTree.entry 192152276 3557306635 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629012, opp0 := 3557307659, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629012, opp0 := 3557307659, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153300, opp0 := 72276783371, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153300, opp0 := 72276783371, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1010 : DagTree :=
  DagTree.entry 192152770 3557307137 73559721988 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68911629506, opp0 := 3557307141, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68911629506, opp0 := 3557307141, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152774, opp0 := 72276783873, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152774, opp0 := 72276783873, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1011 : DagTree := DagTree.split p5_ent_1009 73751873268 p5_ent_1010

private noncomputable def p5_sub_1012 : DagTree := DagTree.split p5_sub_1008 73751873258 p5_sub_1011

private noncomputable def p5_ent_1013 : DagTree :=
  DagTree.entry 192168130 3557306629 73559736840 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102722, opp0 := 7852273925, next0 := 86444638728, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782102722, opp0 := 7852273925, next0 := 86444638728, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p5_ent_1014 : DagTree :=
  DagTree.entry 192168132 3557306627 73559736840 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102724, opp0 := 7852273923, next0 := 86444638728, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782102724, opp0 := 7852273923, next0 := 86444638728, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p5_sub_1015 : DagTree := DagTree.split p5_ent_1013 73751904970 p5_ent_1014

private noncomputable def p5_ent_1016 : DagTree :=
  DagTree.entry 192168146 3557306637 73559736864 [(1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102738, opp0 := 7852273933, next0 := 86444638752, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782102738, opp0 := 7852273933, next0 := 86444638752, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1017 : DagTree :=
  DagTree.entry 192168148 3557306635 73559736864 [(1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102740, opp0 := 7852273931, next0 := 86444638752, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782102740, opp0 := 7852273931, next0 := 86444638752, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1018 : DagTree :=
  DagTree.entry 192169154 3557307141 73559738376 [(2, .toTable 2)]

private noncomputable def p5_sub_1019 : DagTree := DagTree.split p5_ent_1017 73751905012 p5_ent_1018

private noncomputable def p5_sub_1020 : DagTree := DagTree.split p5_ent_1016 73751905010 p5_sub_1019

private noncomputable def p5_sub_1021 : DagTree := DagTree.split p5_sub_1015 73751904972 p5_sub_1020

private noncomputable def p5_sub_1022 : DagTree := DagTree.split p5_sub_1012 73751874758 p5_sub_1021

noncomputable def p5_chunk_1023 : DagTree := p5_sub_1022

private noncomputable def p5_ent_1024 : DagTree :=
  DagTree.entry 192169156 3557307139 73559738376 [(2, .toTable 2)]

private noncomputable def p5_ent_1025 : DagTree :=
  DagTree.entry 192169170 3557307149 73559738400 []

private noncomputable def p5_sub_1026 : DagTree := DagTree.split p5_ent_1024 73751907532 p5_ent_1025

private noncomputable def p5_ent_1027 : DagTree :=
  DagTree.entry 192169172 3557307147 73559738400 []

private noncomputable def p5_ent_1028 : DagTree :=
  DagTree.entry 192168140 3557339395 73559769616 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p5_sub_1029 : DagTree := DagTree.split p5_ent_1027 73751907572 p5_ent_1028

private noncomputable def p5_sub_1030 : DagTree := DagTree.split p5_sub_1026 73751907570 p5_sub_1029

private noncomputable def p5_ent_1031 : DagTree :=
  DagTree.entry 192168652 3557339411 73559770144 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_1032 : DagTree :=
  DagTree.entry 192176134 3557331017 73559769232 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p5_sub_1033 : DagTree := DagTree.split p5_ent_1031 73751938796 p5_ent_1032

private noncomputable def p5_ent_1034 : DagTree :=
  DagTree.entry 192176654 3557331409 73559770144 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_1035 : DagTree :=
  DagTree.entry 192177026 3557332045 73559771152 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p5_ent_1036 : DagTree :=
  DagTree.entry 192177670 3557331401 73559771152 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p5_sub_1037 : DagTree := DagTree.split p5_ent_1035 73751948178 p5_ent_1036

private noncomputable def p5_sub_1038 : DagTree := DagTree.split p5_ent_1034 73751946798 p5_sub_1037

private noncomputable def p5_sub_1039 : DagTree := DagTree.split p5_sub_1033 73751945366 p5_sub_1038

private noncomputable def p5_sub_1040 : DagTree := DagTree.split p5_sub_1030 73751937756 p5_sub_1039

noncomputable def p5_chunk_1041 : DagTree := p5_sub_1040

noncomputable def p5_node_1042 : DagTree := DagTree.split p5_chunk_1023 73751907530 p5_chunk_1041

noncomputable def p5_node_1043 : DagTree := DagTree.split p5_node_1005 73747908858 p5_node_1042

noncomputable def p5_node_1044 : DagTree := DagTree.split p5_node_968 73747713230 p5_node_1043

private noncomputable def p5_ent_1045 : DagTree :=
  DagTree.entry 192184514 3557323009 73559769604 []

private noncomputable def p5_ent_1046 : DagTree :=
  DagTree.entry 192200908 3557308163 73559771152 [(0, .toTable 2), (2, .toTable 0), (6, .toTable 0)]

private noncomputable def p5_sub_1047 : DagTree := DagTree.split p5_ent_1045 73751954118 p5_ent_1046

private noncomputable def p5_ent_1048 : DagTree :=
  DagTree.entry 192168156 3557404931 73559835168 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 7852372227, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 7852372227, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1049 : DagTree :=
  DagTree.entry 192169178 3557405445 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782103770, opp0 := 7852372741, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782103770, opp0 := 7852372741, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1050 : DagTree := DagTree.split p5_ent_1048 73752003324 p5_ent_1049

private noncomputable def p5_sub_1051 : DagTree := DagTree.split p5_sub_1047 73751972060 p5_sub_1050

private noncomputable def p5_ent_1052 : DagTree :=
  DagTree.entry 192169180 3557405443 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782103772, opp0 := 7852372739, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782103772, opp0 := 7852372739, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1053 : DagTree :=
  DagTree.entry 192169676 3557404947 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782104268, opp0 := 7852372243, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782104268, opp0 := 7852372243, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1054 : DagTree := DagTree.split p5_ent_1052 73752005884 p5_ent_1053

private noncomputable def p5_ent_1055 : DagTree :=
  DagTree.entry 192176142 3557396561 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782110734, opp0 := 7852363857, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782110734, opp0 := 7852363857, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1056 : DagTree :=
  DagTree.entry 192176150 3557396553 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782110742, opp0 := 7852363849, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782110742, opp0 := 7852363849, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_sub_1057 : DagTree := DagTree.split p5_ent_1055 73752010926 p5_ent_1056

private noncomputable def p5_sub_1058 : DagTree := DagTree.split p5_sub_1054 73752006380 p5_sub_1057

private noncomputable def p5_sub_1059 : DagTree := DagTree.split p5_sub_1051 73752005882 p5_sub_1058

noncomputable def p5_chunk_1060 : DagTree := p5_sub_1059

private noncomputable def p5_ent_1061 : DagTree :=
  DagTree.entry 192176270 3557396817 73559835168 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782110862, opp0 := 7852364113, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782110862, opp0 := 7852364113, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1062 : DagTree :=
  DagTree.entry 192177042 3557397581 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782111634, opp0 := 7852364877, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782111634, opp0 := 7852364877, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1063 : DagTree := DagTree.split p5_ent_1061 73752011438 p5_ent_1062

private noncomputable def p5_ent_1064 : DagTree :=
  DagTree.entry 192177294 3557397329 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782111886, opp0 := 7852364625, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782111886, opp0 := 7852364625, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1065 : DagTree :=
  DagTree.entry 192177678 3557396945 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782112270, opp0 := 7852364241, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782112270, opp0 := 7852364241, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1066 : DagTree := DagTree.split p5_ent_1064 73752013998 p5_ent_1065

private noncomputable def p5_sub_1067 : DagTree := DagTree.split p5_sub_1063 73752013746 p5_sub_1066

private noncomputable def p5_ent_1068 : DagTree :=
  DagTree.entry 192177686 3557396937 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782112278, opp0 := 7852364233, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782112278, opp0 := 7852364233, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1069 : DagTree :=
  DagTree.entry 192200924 3557373699 73559836704 [(6, .toTable 6)]

private noncomputable def p5_sub_1070 : DagTree := DagTree.split p5_ent_1068 73752014390 p5_ent_1069

private noncomputable def p5_ent_1071 : DagTree :=
  DagTree.entry 192233666 3557339397 73559835144 [(0, .toTable 0), (1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168258, opp0 := 7852306693, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782168258, opp0 := 7852306693, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1072 : DagTree :=
  DagTree.entry 192233682 3557339405 73559835168 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168274, opp0 := 7852306701, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782168274, opp0 := 7852306701, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1073 : DagTree :=
  DagTree.entry 192233684 3557339403 73559835168 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168276, opp0 := 7852306699, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782168276, opp0 := 7852306699, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_sub_1074 : DagTree := DagTree.split p5_ent_1072 73752068850 p5_ent_1073

private noncomputable def p5_sub_1075 : DagTree := DagTree.split p5_ent_1071 73752068810 p5_sub_1074

private noncomputable def p5_sub_1076 : DagTree := DagTree.split p5_sub_1070 73752037628 p5_sub_1075

private noncomputable def p5_sub_1077 : DagTree := DagTree.split p5_sub_1067 73752014382 p5_sub_1076

noncomputable def p5_chunk_1078 : DagTree := p5_sub_1077

noncomputable def p5_node_1079 : DagTree := DagTree.split p5_chunk_1060 73752010934 p5_chunk_1078

private noncomputable def p5_ent_1080 : DagTree :=
  DagTree.entry 192233676 3557339907 73559835664 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p5_ent_1081 : DagTree :=
  DagTree.entry 192233692 3557340931 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168284, opp0 := 7852308227, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782168284, opp0 := 7852308227, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1082 : DagTree := DagTree.split p5_ent_1080 73752069340 p5_ent_1081

private noncomputable def p5_ent_1083 : DagTree :=
  DagTree.entry 192234188 3557340435 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168780, opp0 := 7852307731, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782168780, opp0 := 7852307731, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1084 : DagTree :=
  DagTree.entry 192234688 3557339905 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169280, opp0 := 7852307201, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782169280, opp0 := 7852307201, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p5_sub_1085 : DagTree := DagTree.split p5_ent_1083 73752070892 p5_ent_1084

private noncomputable def p5_sub_1086 : DagTree := DagTree.split p5_sub_1082 73752070396 p5_sub_1085

private noncomputable def p5_ent_1087 : DagTree :=
  DagTree.entry 192234690 3557339909 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169282, opp0 := 7852307205, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782169282, opp0 := 7852307205, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1088 : DagTree :=
  DagTree.entry 192234692 3557339907 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169284, opp0 := 7852307203, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782169284, opp0 := 7852307203, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p5_sub_1089 : DagTree := DagTree.split p5_ent_1087 73752071370 p5_ent_1088

private noncomputable def p5_ent_1090 : DagTree :=
  DagTree.entry 192234700 3557339923 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169292, opp0 := 7852307219, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782169292, opp0 := 7852307219, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1091 : DagTree :=
  DagTree.entry 192241670 3557331033 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782176262, opp0 := 7852298329, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782176262, opp0 := 7852298329, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p5_ent_1092 : DagTree :=
  DagTree.entry 192242190 3557332433 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782176782, opp0 := 7852299729, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782176782, opp0 := 7852299729, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1093 : DagTree := DagTree.split p5_ent_1091 73752076454 p5_ent_1092

private noncomputable def p5_sub_1094 : DagTree := DagTree.split p5_ent_1090 73752071404 p5_sub_1093

private noncomputable def p5_sub_1095 : DagTree := DagTree.split p5_sub_1089 73752071372 p5_sub_1094

private noncomputable def p5_sub_1096 : DagTree := DagTree.split p5_sub_1086 73752071362 p5_sub_1095

noncomputable def p5_chunk_1097 : DagTree := p5_sub_1096

private noncomputable def p5_ent_1098 : DagTree :=
  DagTree.entry 192242562 3557332061 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782177154, opp0 := 7852299357, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782177154, opp0 := 7852299357, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1099 : DagTree :=
  DagTree.entry 192243206 3557331417 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782177798, opp0 := 7852298713, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782177798, opp0 := 7852298713, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1100 : DagTree := DagTree.split p5_ent_1098 73752079266 p5_ent_1099

private noncomputable def p5_ent_1101 : DagTree :=
  DagTree.entry 192266444 3557308179 73559836704 [(6, .toTable 6)]

private noncomputable def p5_ent_1102 : DagTree :=
  DagTree.entry 192266452 3557308171 73559836704 [(6, .toTable 6)]

private noncomputable def p5_sub_1103 : DagTree := DagTree.split p5_ent_1101 73752103148 p5_ent_1102

private noncomputable def p5_sub_1104 : DagTree := DagTree.split p5_sub_1100 73752079910 p5_sub_1103

private noncomputable def p5_ent_1105 : DagTree :=
  DagTree.entry 236192129 3509059648 73555513858 [(0, .toTable 1), (1, .toTable 5), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386433, opp0 := 3509063744, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 240386433, opp0 := 3509063744, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4531159425, opp0 := 3513253952, next0 := 77854675458, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4531159425, opp0 := 3513253952, next0 := 77854675458, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196225, opp0 := 72228536384, next0 := 142274994690, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 236196225, opp0 := 72228536384, next0 := 142274994690, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1106 : DagTree :=
  DagTree.entry 236192641 3509059650 73555514372 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_1107 : DagTree := DagTree.split p5_ent_1105 73791705987 p5_ent_1106

private noncomputable def p5_ent_1108 : DagTree :=
  DagTree.entry 238301696 3506962880 73555526657 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_1109 : DagTree :=
  DagTree.entry 238310912 3506971072 73555544065 []

private noncomputable def p5_ent_1110 : DagTree :=
  DagTree.entry 305422350 3439857681 73555542112 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309616654, opp0 := 72159334417, next0 := 142279213152, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309616654, opp0 := 72159334417, next0 := 142279213152, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1111 : DagTree := DagTree.split p5_ent_1109 73793854977 p5_ent_1110

private noncomputable def p5_sub_1112 : DagTree := DagTree.split p5_ent_1108 73793828353 p5_sub_1111

private noncomputable def p5_sub_1113 : DagTree := DagTree.split p5_sub_1107 73791707013 p5_sub_1112

private noncomputable def p5_sub_1114 : DagTree := DagTree.split p5_sub_1104 73752103156 p5_sub_1113

noncomputable def p5_chunk_1115 : DagTree := p5_sub_1114

noncomputable def p5_node_1116 : DagTree := DagTree.split p5_chunk_1097 73752078894 p5_chunk_1115

noncomputable def p5_node_1117 : DagTree := DagTree.split p5_node_1079 73752068852 p5_node_1116

private noncomputable def p5_ent_1118 : DagTree :=
  DagTree.entry 305422414 3439890449 73555574944 []

private noncomputable def p5_ent_1119 : DagTree :=
  DagTree.entry 305422426 3439890437 73555574944 []

private noncomputable def p5_sub_1120 : DagTree := DagTree.split p5_ent_1118 73860997358 p5_ent_1119

private noncomputable def p5_ent_1121 : DagTree :=
  DagTree.entry 305455110 3439923201 73555640392 [(0, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649414, opp0 := 72159399937, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649414, opp0 := 72159399937, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1122 : DagTree :=
  DagTree.entry 305455126 3439923209 73555640416 [(3, .toTable 1), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649430, opp0 := 72159399945, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649430, opp0 := 72159399945, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1123 : DagTree := DagTree.split p5_ent_1121 73861095502 p5_ent_1122

private noncomputable def p5_sub_1124 : DagTree := DagTree.split p5_sub_1120 73860997370 p5_sub_1123

private noncomputable def p5_ent_1125 : DagTree :=
  DagTree.entry 305455130 3439923205 73555640416 [(3, .toTable 1), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 309649434, opp0 := 72159399941, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 309649434, opp0 := 72159399941, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1126 : DagTree :=
  DagTree.entry 305422414 3444051985 73559736480 []

private noncomputable def p5_sub_1127 : DagTree := DagTree.split p5_ent_1125 73861095546 p5_ent_1126

private noncomputable def p5_ent_1128 : DagTree :=
  DagTree.entry 305455118 3444117505 73559834704 [(0, .toTable 1)]

private noncomputable def p5_ent_1129 : DagTree :=
  DagTree.entry 305455182 3444117521 73559834784 []

private noncomputable def p5_ent_1130 : DagTree :=
  DagTree.entry 305455190 3444117513 73559834784 []

private noncomputable def p5_sub_1131 : DagTree := DagTree.split p5_ent_1129 73865289966 p5_ent_1130

private noncomputable def p5_sub_1132 : DagTree := DagTree.split p5_ent_1128 73865289822 p5_sub_1131

private noncomputable def p5_sub_1133 : DagTree := DagTree.split p5_sub_1127 73865158894 p5_sub_1132

private noncomputable def p5_sub_1134 : DagTree := DagTree.split p5_sub_1124 73861095542 p5_sub_1133

noncomputable def p5_chunk_1135 : DagTree := p5_sub_1134

private noncomputable def p5_ent_1136 : DagTree :=
  DagTree.entry 305455194 3444117509 73559834784 []

private noncomputable def p5_ent_1137 : DagTree :=
  DagTree.entry 322199554 3423113217 73555574852 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_sub_1138 : DagTree := DagTree.split p5_ent_1136 73865289978 p5_ent_1137

private noncomputable def p5_ent_1139 : DagTree :=
  DagTree.entry 322199562 3423113221 73555574864 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_1140 : DagTree :=
  DagTree.entry 322199626 3423113237 73555574944 []

private noncomputable def p5_sub_1141 : DagTree := DagTree.split p5_ent_1139 73877774426 p5_ent_1140

private noncomputable def p5_sub_1142 : DagTree := DagTree.split p5_sub_1138 73877774406 p5_sub_1141

private noncomputable def p5_ent_1143 : DagTree :=
  DagTree.entry 322199558 3423178753 73555640392 [(0, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393862, opp0 := 72142655489, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393862, opp0 := 72142655489, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1144 : DagTree :=
  DagTree.entry 322199574 3423178761 73555640416 [(3, .toTable 1), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1145 : DagTree := DagTree.split p5_ent_1143 73877839950 p5_ent_1144

private noncomputable def p5_ent_1146 : DagTree :=
  DagTree.entry 322199578 3423178757 73555640416 [(3, .toTable 1), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_ent_1147 : DagTree :=
  DagTree.entry 322199558 3427307521 73559769160 [(0, .toTable 0), (2, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p5_ent_1148 : DagTree :=
  DagTree.entry 322199574 3427307529 73559769184 [(2, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p5_sub_1149 : DagTree := DagTree.split p5_ent_1147 73881968718 p5_ent_1148

private noncomputable def p5_sub_1150 : DagTree := DagTree.split p5_ent_1146 73877839994 p5_sub_1149

private noncomputable def p5_sub_1151 : DagTree := DagTree.split p5_sub_1145 73877839990 p5_sub_1150

private noncomputable def p5_sub_1152 : DagTree := DagTree.split p5_sub_1142 73877774570 p5_sub_1151

noncomputable def p5_chunk_1153 : DagTree := p5_sub_1152

noncomputable def p5_node_1154 : DagTree := DagTree.split p5_chunk_1135 73865289974 p5_chunk_1153

private noncomputable def p5_ent_1155 : DagTree :=
  DagTree.entry 322199578 3427307525 73559769184 [(2, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p5_ent_1156 : DagTree :=
  DagTree.entry 322199566 3427373057 73559834704 [(0, .toTable 1)]

private noncomputable def p5_sub_1157 : DagTree := DagTree.split p5_ent_1155 73881968762 p5_ent_1156

private noncomputable def p5_ent_1158 : DagTree :=
  DagTree.entry 322199630 3427373073 73559834784 []

private noncomputable def p5_ent_1159 : DagTree :=
  DagTree.entry 322199638 3427373065 73559834784 []

private noncomputable def p5_sub_1160 : DagTree := DagTree.split p5_ent_1158 73882034414 p5_ent_1159

private noncomputable def p5_sub_1161 : DagTree := DagTree.split p5_sub_1157 73882034270 p5_sub_1160

private noncomputable def p5_ent_1162 : DagTree :=
  DagTree.entry 322199642 3427373061 73559834784 []

private noncomputable def p5_ent_1163 : DagTree :=
  DagTree.entry 336376540 3413131523 73559770144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 336442076, opp0 := 3413132547, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 336442076, opp0 := 3413132547, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 336377564, opp0 := 3413197059, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 336377564, opp0 := 3413197059, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1164 : DagTree := DagTree.split p5_ent_1162 73882034426 p5_ent_1163

private noncomputable def p5_ent_1165 : DagTree :=
  DagTree.entry 353673539 3395833984 73559769604 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4648640835, opp0 := 3395899520, next0 := 77854802436, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4648640835, opp0 := 3395899520, next0 := 77854802436, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p5_ent_1166 : DagTree :=
  DagTree.entry 353674563 3395834496 73559771140 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4648641859, opp0 := 3395900032, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4648641859, opp0 := 3395900032, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_1167 : DagTree :=
  DagTree.entry 357867841 3391639682 73559769604 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4652835137, opp0 := 3391705218, next0 := 77854802436, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4652835137, opp0 := 3391705218, next0 := 77854802436, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_sub_1168 : DagTree := DagTree.split p5_ent_1166 73913445703 p5_ent_1167

private noncomputable def p5_sub_1169 : DagTree := DagTree.split p5_ent_1165 73913443143 p5_sub_1168

private noncomputable def p5_sub_1170 : DagTree := DagTree.split p5_sub_1164 73896146684 p5_sub_1169

private noncomputable def p5_sub_1171 : DagTree := DagTree.split p5_sub_1161 73882034422 p5_sub_1170

noncomputable def p5_chunk_1172 : DagTree := p5_sub_1171

private noncomputable def p5_ent_1173 : DagTree :=
  DagTree.entry 357867968 3391641088 73559771137 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4652835264, opp0 := 3391706624, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4652835264, opp0 := 3391706624, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_1174 : DagTree :=
  DagTree.entry 357868865 3391640194 73559771140 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4652836161, opp0 := 3391705730, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 4652836161, opp0 := 3391705730, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1175 : DagTree := DagTree.split p5_ent_1173 73917639105 p5_ent_1174

private noncomputable def p5_ent_1176 : DagTree :=
  DagTree.entry 387228225 3358085506 73555575812 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p5_ent_1177 : DagTree :=
  DagTree.entry 387227969 3358150786 73555640836 [(3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 391422273, opp0 := 72077627522, next0 := 142279311876, footprint := 33, threats := ⟨3221225475, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 391422273, opp0 := 72077627522, next0 := 142279311876, footprint := 94, threats := ⟨206209560768, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p5_sub_1178 : DagTree := DagTree.split p5_ent_1176 73942804037 p5_ent_1177

private noncomputable def p5_sub_1179 : DagTree := DagTree.split p5_sub_1175 73917640005 p5_sub_1178

private noncomputable def p5_ent_1180 : DagTree :=
  DagTree.entry 439690894 3309883729 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029625486, opp0 := 7604851025, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9029625486, opp0 := 7604851025, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1181 : DagTree :=
  DagTree.entry 439690906 3309883717 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029625498, opp0 := 7604851013, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9029625498, opp0 := 7604851013, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1182 : DagTree := DagTree.split p5_ent_1180 73999527598 p5_ent_1181

private noncomputable def p5_ent_1183 : DagTree :=
  DagTree.entry 443819674 3305754949 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9033754266, opp0 := 7600722245, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9033754266, opp0 := 7600722245, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1184 : DagTree :=
  DagTree.entry 443884174 3305690449 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9033818766, opp0 := 7600657745, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9033818766, opp0 := 7600657745, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_ent_1185 : DagTree :=
  DagTree.entry 443884182 3305690441 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9033818774, opp0 := 7600657737, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9033818774, opp0 := 7600657737, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p5_sub_1186 : DagTree := DagTree.split p5_ent_1184 74003720878 p5_ent_1185

private noncomputable def p5_sub_1187 : DagTree := DagTree.split p5_ent_1183 74003656378 p5_sub_1186

private noncomputable def p5_sub_1188 : DagTree := DagTree.split p5_sub_1182 73999527610 p5_sub_1187

private noncomputable def p5_sub_1189 : DagTree := DagTree.split p5_sub_1179 73942868805 p5_sub_1188

noncomputable def p5_chunk_1190 : DagTree := p5_sub_1189

noncomputable def p5_node_1191 : DagTree := DagTree.split p5_chunk_1172 73917637445 p5_chunk_1190

noncomputable def p5_node_1192 : DagTree := DagTree.split p5_node_1154 73881968758 p5_node_1191

noncomputable def p5_node_1193 : DagTree := DagTree.split p5_node_1117 73860964462 p5_node_1192

noncomputable def p5_node_1194 : DagTree := DagTree.split p5_node_1044 73751948822 p5_node_1193

noncomputable def p5_node_1195 : DagTree := DagTree.split p5_node_895 73731108534 p5_node_1194

noncomputable def p5_node_1196 : DagTree := DagTree.split p5_node_596 73349292097 p5_node_1195

noncomputable def part_5 : DagTree := p5_node_1196

end LeanC4PL.Exports.B7x5Draw1
