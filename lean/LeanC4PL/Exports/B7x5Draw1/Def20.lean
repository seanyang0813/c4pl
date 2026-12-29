import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p20_ent_0 : DagTree :=
  DagTree.entry 798812 209380704259 279191765152 [(4, .toTable 1)]

private noncomputable def p20_ent_1 : DagTree :=
  DagTree.entry 1835926 209381752905 279193850912 [(1, .toTable 2)]

private noncomputable def p20_sub_2 : DagTree := DagTree.split p20_ent_0 279192563964 p20_ent_1

private noncomputable def p20_ent_3 : DagTree :=
  DagTree.entry 1840022 209381753929 279193856032 []

private noncomputable def p20_ent_4 : DagTree :=
  DagTree.entry 1840413 209381753538 279193856032 []

private noncomputable def p20_sub_5 : DagTree := DagTree.split p20_ent_3 279195696054 p20_ent_4

private noncomputable def p20_sub_6 : DagTree := DagTree.split p20_sub_2 279195686838 p20_sub_5

private noncomputable def p20_ent_7 : DagTree :=
  DagTree.entry 1840534 209381753417 279193856032 []

private noncomputable def p20_ent_8 : DagTree :=
  DagTree.entry 1840909 209381753042 279193856032 []

private noncomputable def p20_sub_9 : DagTree := DagTree.split p20_ent_7 279195696566 p20_ent_8

private noncomputable def p20_ent_10 : DagTree :=
  DagTree.entry 1840910 209381753041 279193856032 []

private noncomputable def p20_ent_11 : DagTree :=
  DagTree.entry 1840922 209381753029 279193856032 []

private noncomputable def p20_sub_12 : DagTree := DagTree.split p20_ent_10 279195696942 p20_ent_11

private noncomputable def p20_sub_13 : DagTree := DagTree.split p20_sub_9 279195696941 p20_sub_12

private noncomputable def p20_sub_14 : DagTree := DagTree.split p20_sub_6 279195696445 p20_sub_13

noncomputable def p20_chunk_15 : DagTree := p20_sub_14

private noncomputable def p20_ent_16 : DagTree :=
  DagTree.entry 1851803 209381765188 279193879072 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p20_ent_17 : DagTree :=
  DagTree.entry 1851613 209381797890 279193911584 []

private noncomputable def p20_sub_18 : DagTree := DagTree.split p20_ent_16 279195730875 p20_ent_17

private noncomputable def p20_ent_19 : DagTree :=
  DagTree.entry 1954958 209381761873 279193978912 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296922254, opp0 := 209385956177, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4296922254, opp0 := 209385956177, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_20 : DagTree :=
  DagTree.entry 1954966 209381761865 279193978912 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296922262, opp0 := 209385956169, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4296922262, opp0 := 209385956169, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_21 : DagTree := DagTree.split p20_ent_19 279195933870 p20_ent_20

private noncomputable def p20_sub_22 : DagTree := DagTree.split p20_sub_18 279195763197 p20_sub_21

private noncomputable def p20_ent_23 : DagTree :=
  DagTree.entry 3432477 209380216834 279193911392 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_24 : DagTree :=
  DagTree.entry 3432541 209380282370 279193976992 []

private noncomputable def p20_sub_25 : DagTree := DagTree.split p20_ent_23 279197343869 p20_ent_24

private noncomputable def p20_ent_26 : DagTree :=
  DagTree.entry 3432541 209384411138 279198105760 []

private noncomputable def p20_ent_27 : DagTree :=
  DagTree.entry 3465245 209384443906 279198171232 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p20_ent_28 : DagTree :=
  DagTree.entry 3465539 209384444032 279198171652 []

private noncomputable def p20_sub_29 : DagTree := DagTree.split p20_ent_27 279201636477 p20_ent_28

private noncomputable def p20_sub_30 : DagTree := DagTree.split p20_ent_26 279201538301 p20_sub_29

private noncomputable def p20_sub_31 : DagTree := DagTree.split p20_sub_25 279197409533 p20_sub_30

private noncomputable def p20_sub_32 : DagTree := DagTree.split p20_sub_22 279195933878 p20_sub_31

noncomputable def p20_chunk_33 : DagTree := p20_sub_32

noncomputable def p20_node_34 : DagTree := DagTree.split p20_chunk_15 279195696954 p20_chunk_33

private noncomputable def p20_ent_35 : DagTree :=
  DagTree.entry 6031130 209381753029 279198046240 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6035226, opp0 := 209398530245, next0 := 279214827552, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6035226, opp0 := 209398530245, next0 := 279214827552, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_36 : DagTree :=
  DagTree.entry 6083738 209381761861 279198107680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22860954, opp0 := 209381827397, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22860954, opp0 := 209381827397, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_37 : DagTree := DagTree.split p20_ent_35 279204077370 p20_ent_36

private noncomputable def p20_ent_38 : DagTree :=
  DagTree.entry 798940 209397481475 279208542496 []

private noncomputable def p20_ent_39 : DagTree :=
  DagTree.entry 831708 209397497859 279208591648 []

private noncomputable def p20_sub_40 : DagTree := DagTree.split p20_ent_38 279209341436 p20_ent_39

private noncomputable def p20_sub_41 : DagTree := DagTree.split p20_sub_37 279204191418 p20_sub_40

private noncomputable def p20_ent_42 : DagTree :=
  DagTree.entry 17674268 209382817795 279210754144 [(1, .toTable 1)]

private noncomputable def p20_ent_43 : DagTree :=
  DagTree.entry 17674396 209382817859 279210754336 []

private noncomputable def p20_sub_44 : DagTree := DagTree.split p20_ent_42 279228428412 p20_ent_43

private noncomputable def p20_ent_45 : DagTree :=
  DagTree.entry 34877510 209396957185 279242096776 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_46 : DagTree :=
  DagTree.entry 34877530 209396957189 279242096800 [(2, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_47 : DagTree :=
  DagTree.entry 34877532 209396957187 279242096800 [(2, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_48 : DagTree := DagTree.split p20_ent_46 279276974330 p20_ent_47

private noncomputable def p20_sub_49 : DagTree := DagTree.split p20_ent_45 279276974286 p20_sub_48

private noncomputable def p20_sub_50 : DagTree := DagTree.split p20_sub_44 279228428732 p20_sub_49

private noncomputable def p20_sub_51 : DagTree := DagTree.split p20_sub_41 279209423356 p20_sub_50

noncomputable def p20_chunk_52 : DagTree := p20_sub_51

private noncomputable def p20_ent_53 : DagTree :=
  DagTree.entry 34877518 209396957313 279242096912 []

private noncomputable def p20_ent_54 : DagTree :=
  DagTree.entry 34877638 209396957193 279242096912 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 2), (3, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_55 : DagTree := DagTree.split p20_ent_53 279276974430 p20_ent_54

private noncomputable def p20_ent_56 : DagTree :=
  DagTree.entry 34877894 209396957209 279242097184 []

private noncomputable def p20_ent_57 : DagTree :=
  DagTree.entry 34878150 209396957449 279242097680 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toTable 2), (3, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_58 : DagTree := DagTree.split p20_ent_56 279276975078 p20_ent_57

private noncomputable def p20_sub_59 : DagTree := DagTree.split p20_sub_55 279276974550 p20_sub_58

private noncomputable def p20_ent_60 : DagTree :=
  DagTree.entry 34877518 209396973569 279242113168 [(0, .toTable 1)]

private noncomputable def p20_ent_61 : DagTree :=
  DagTree.entry 34877646 209396973585 279242113312 [(1, .toTable 1)]

private noncomputable def p20_sub_62 : DagTree := DagTree.split p20_ent_60 279276990686 p20_ent_61

private noncomputable def p20_ent_63 : DagTree :=
  DagTree.entry 34877658 209396973573 279242113312 [(1, .toTable 1)]

private noncomputable def p20_ent_64 : DagTree :=
  DagTree.entry 34877660 209396973571 279242113312 [(1, .toTable 1)]

private noncomputable def p20_ent_65 : DagTree :=
  DagTree.entry 34878158 209396973841 279242114080 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_66 : DagTree := DagTree.split p20_ent_64 279276990972 p20_ent_65

private noncomputable def p20_sub_67 : DagTree := DagTree.split p20_ent_63 279276990970 p20_sub_66

private noncomputable def p20_sub_68 : DagTree := DagTree.split p20_sub_62 279276990958 p20_sub_67

private noncomputable def p20_sub_69 : DagTree := DagTree.split p20_sub_59 279276975830 p20_sub_68

noncomputable def p20_chunk_70 : DagTree := p20_sub_69

noncomputable def p20_node_71 : DagTree := DagTree.split p20_chunk_52 279276974332 p20_chunk_70

noncomputable def p20_node_72 : DagTree := DagTree.split p20_node_34 279201637191 p20_node_71

private noncomputable def p20_ent_73 : DagTree :=
  DagTree.entry 34878170 209396973829 279242114080 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_74 : DagTree :=
  DagTree.entry 34878172 209396973827 279242114080 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_75 : DagTree := DagTree.split p20_ent_73 279276992250 p20_ent_74

private noncomputable def p20_ent_76 : DagTree :=
  DagTree.entry 34879182 209397006609 279242147872 [(2, .toTable 4), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_77 : DagTree :=
  DagTree.entry 34879194 209397006597 279242147872 [(2, .toTable 4), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_78 : DagTree := DagTree.split p20_ent_76 279277027054 p20_ent_77

private noncomputable def p20_sub_79 : DagTree := DagTree.split p20_sub_75 279276992252 p20_sub_78

private noncomputable def p20_ent_80 : DagTree :=
  DagTree.entry 34910406 209396973577 279242146064 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 0), (3, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_81 : DagTree :=
  DagTree.entry 34910918 209396973833 279242146832 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p20_sub_82 : DagTree := DagTree.split p20_ent_80 279277056470 p20_ent_81

private noncomputable def p20_ent_83 : DagTree :=
  DagTree.entry 34910926 209396974865 279242147872 [(3, .toTable 4)]

private noncomputable def p20_ent_84 : DagTree :=
  DagTree.entry 34910938 209396974853 279242147872 [(3, .toTable 4)]

private noncomputable def p20_sub_85 : DagTree := DagTree.split p20_ent_83 279277058798 p20_ent_84

private noncomputable def p20_sub_86 : DagTree := DagTree.split p20_sub_82 279277057750 p20_sub_85

private noncomputable def p20_sub_87 : DagTree := DagTree.split p20_sub_79 279277027066 p20_sub_86

noncomputable def p20_chunk_88 : DagTree := p20_sub_87

private noncomputable def p20_ent_89 : DagTree :=
  DagTree.entry 34910940 209396974851 279242147872 [(3, .toTable 4)]

private noncomputable def p20_ent_90 : DagTree :=
  DagTree.entry 34910422 209397039113 279242211616 [(1, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_91 : DagTree := DagTree.split p20_ent_89 279277058812 p20_ent_90

private noncomputable def p20_ent_92 : DagTree :=
  DagTree.entry 34910934 209397039369 279242212384 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102019798, opp0 := 209397040393, next0 := 279309322272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 102019798, opp0 := 209397040393, next0 := 279309322272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_93 : DagTree :=
  DagTree.entry 34975942 209396973593 279242211616 [(1, .toTable 1), (3, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_94 : DagTree := DagTree.split p20_ent_92 279277123318 p20_ent_93

private noncomputable def p20_sub_95 : DagTree := DagTree.split p20_sub_91 279277122038 p20_sub_94

private noncomputable def p20_ent_96 : DagTree :=
  DagTree.entry 34976454 209396973849 279242212384 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102085318, opp0 := 209396974873, next0 := 279309322272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 102085318, opp0 := 209396974873, next0 := 279309322272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_97 : DagTree :=
  DagTree.entry 36974662 209396973569 279244210312 [(0, .toTable 3), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_98 : DagTree := DagTree.split p20_ent_96 279277188838 p20_ent_97

private noncomputable def p20_ent_99 : DagTree :=
  DagTree.entry 36974670 209396973697 279244210448 []

private noncomputable def p20_ent_100 : DagTree :=
  DagTree.entry 36974670 209397006337 279244243088 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p20_ent_101 : DagTree :=
  DagTree.entry 36986909 209396994050 279244243040 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_102 : DagTree := DagTree.split p20_ent_100 279281217758 p20_ent_101

private noncomputable def p20_sub_103 : DagTree := DagTree.split p20_ent_99 279281185118 p20_sub_102

private noncomputable def p20_sub_104 : DagTree := DagTree.split p20_sub_98 279281184974 p20_sub_103

private noncomputable def p20_sub_105 : DagTree := DagTree.split p20_sub_95 279277187558 p20_sub_104

noncomputable def p20_chunk_106 : DagTree := p20_sub_105

noncomputable def p20_node_107 : DagTree := DagTree.split p20_chunk_88 279277058810 p20_chunk_106

private noncomputable def p20_ent_108 : DagTree :=
  DagTree.entry 36986973 209397059586 279244308640 []

private noncomputable def p20_ent_109 : DagTree :=
  DagTree.entry 36974670 209401167873 279248404624 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p20_sub_110 : DagTree := DagTree.split p20_ent_108 279281295613 p20_ent_109

private noncomputable def p20_ent_111 : DagTree :=
  DagTree.entry 36986973 209401188354 279248437408 []

private noncomputable def p20_ent_112 : DagTree :=
  DagTree.entry 37019677 209401221122 279248502880 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p20_sub_113 : DagTree := DagTree.split p20_ent_111 279285424381 p20_ent_112

private noncomputable def p20_sub_114 : DagTree := DagTree.split p20_sub_110 279285379294 p20_sub_113

private noncomputable def p20_ent_115 : DagTree :=
  DagTree.entry 41168966 209396973577 279248404624 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (1, .toTable 0), (2, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_116 : DagTree :=
  DagTree.entry 41168982 209396973705 279248404768 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_117 : DagTree := DagTree.split p20_ent_115 279289573590 p20_ent_116

private noncomputable def p20_ent_118 : DagTree :=
  DagTree.entry 41169108 209396973579 279248404768 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_119 : DagTree :=
  DagTree.entry 41168982 209397006345 279248437408 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_120 : DagTree :=
  DagTree.entry 41169110 209397071881 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_121 : DagTree := DagTree.split p20_ent_119 279289606390 p20_ent_120

private noncomputable def p20_sub_122 : DagTree := DagTree.split p20_ent_118 279289573876 p20_sub_121

private noncomputable def p20_sub_123 : DagTree := DagTree.split p20_sub_117 279289573750 p20_sub_122

private noncomputable def p20_sub_124 : DagTree := DagTree.split p20_sub_114 279285522557 p20_sub_123

noncomputable def p20_chunk_125 : DagTree := p20_sub_124

private noncomputable def p20_ent_126 : DagTree :=
  DagTree.entry 41234518 209397006473 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_127 : DagTree :=
  DagTree.entry 41234644 209397006347 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_128 : DagTree := DagTree.split p20_ent_126 279289737590 p20_ent_127

private noncomputable def p20_ent_129 : DagTree :=
  DagTree.entry 41267284 209396973707 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_130 : DagTree :=
  DagTree.entry 36974684 209464066051 279311302816 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p20_sub_131 : DagTree := DagTree.split p20_ent_129 279289770356 p20_ent_130

private noncomputable def p20_sub_132 : DagTree := DagTree.split p20_sub_128 279289737716 p20_sub_131

private noncomputable def p20_ent_133 : DagTree :=
  DagTree.entry 36986973 209464102914 279311351968 []

private noncomputable def p20_ent_134 : DagTree :=
  DagTree.entry 53739980 209447292931 279311294992 []

private noncomputable def p20_sub_135 : DagTree := DagTree.split p20_ent_133 279348338941 p20_ent_134

private noncomputable def p20_ent_136 : DagTree :=
  DagTree.entry 53739974 209447293441 279311295496 [(0, .toTable 2), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_137 : DagTree :=
  DagTree.entry 53740252 209447293187 279311295520 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_138 : DagTree :=
  DagTree.entry 53739982 209447294465 279311296528 []

private noncomputable def p20_sub_139 : DagTree := DagTree.split p20_ent_137 279365035772 p20_ent_138

private noncomputable def p20_sub_140 : DagTree := DagTree.split p20_ent_136 279365035470 p20_sub_139

private noncomputable def p20_sub_141 : DagTree := DagTree.split p20_sub_135 279365034972 p20_sub_140

private noncomputable def p20_sub_142 : DagTree := DagTree.split p20_sub_132 279348277500 p20_sub_141

noncomputable def p20_chunk_143 : DagTree := p20_sub_142

noncomputable def p20_node_144 : DagTree := DagTree.split p20_chunk_125 279289672182 p20_chunk_143

noncomputable def p20_node_145 : DagTree := DagTree.split p20_node_107 279281229949 p20_node_144

noncomputable def p20_node_146 : DagTree := DagTree.split p20_node_72 279276992238 p20_node_145

private noncomputable def p20_ent_147 : DagTree :=
  DagTree.entry 53748166 209447293449 279311303696 []

private noncomputable def p20_ent_148 : DagTree :=
  DagTree.entry 53748444 209447294211 279311304736 [(4, .toTable 2)]

private noncomputable def p20_sub_149 : DagTree := DagTree.split p20_ent_147 279365051862 p20_ent_148

private noncomputable def p20_ent_150 : DagTree :=
  DagTree.entry 53748956 209447293699 279311304736 [(4, .toTable 2)]

private noncomputable def p20_ent_151 : DagTree :=
  DagTree.entry 53764102 209447292929 279311319112 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_152 : DagTree := DagTree.split p20_ent_150 279365053692 p20_ent_151

private noncomputable def p20_sub_153 : DagTree := DagTree.split p20_sub_149 279365053180 p20_sub_152

private noncomputable def p20_ent_154 : DagTree :=
  DagTree.entry 53764118 209447292937 279311319136 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_155 : DagTree :=
  DagTree.entry 53764122 209447292933 279311319136 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toTable 3), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_156 : DagTree := DagTree.split p20_ent_154 279365083254 p20_ent_155

private noncomputable def p20_ent_157 : DagTree :=
  DagTree.entry 53764110 209447292993 279311319184 [(0, .toTable 1)]

private noncomputable def p20_ent_158 : DagTree :=
  DagTree.entry 53764238 209447293009 279311319328 [(1, .toTable 2)]

private noncomputable def p20_sub_159 : DagTree := DagTree.split p20_ent_157 279365083294 p20_ent_158

private noncomputable def p20_sub_160 : DagTree := DagTree.split p20_sub_156 279365083258 p20_sub_159

private noncomputable def p20_sub_161 : DagTree := DagTree.split p20_sub_153 279365083214 p20_sub_160

noncomputable def p20_chunk_162 : DagTree := p20_sub_161

private noncomputable def p20_ent_163 : DagTree :=
  DagTree.entry 53764246 209447293001 279311319328 [(1, .toTable 1)]

private noncomputable def p20_ent_164 : DagTree :=
  DagTree.entry 53764250 209447292997 279311319328 [(1, .toTable 2)]

private noncomputable def p20_sub_165 : DagTree := DagTree.split p20_ent_163 279365083574 p20_ent_164

private noncomputable def p20_ent_166 : DagTree :=
  DagTree.entry 53764758 209447293257 279311320096 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_167 : DagTree :=
  DagTree.entry 53764110 209447325697 279311351888 [(0, .toTable 1)]

private noncomputable def p20_sub_168 : DagTree := DagTree.split p20_ent_166 279365084854 p20_ent_167

private noncomputable def p20_sub_169 : DagTree := DagTree.split p20_sub_165 279365083578 p20_sub_168

private noncomputable def p20_ent_170 : DagTree :=
  DagTree.entry 53764161 209447325696 279311351938 []

private noncomputable def p20_ent_171 : DagTree :=
  DagTree.entry 53764174 209447325713 279311351968 [(4, .toTable 1)]

private noncomputable def p20_sub_172 : DagTree := DagTree.split p20_ent_170 279365116099 p20_ent_171

private noncomputable def p20_ent_173 : DagTree :=
  DagTree.entry 53764182 209447325705 279311351968 [(4, .toTable 1)]

private noncomputable def p20_ent_174 : DagTree :=
  DagTree.entry 53764186 209447325701 279311351968 [(4, .toTable 3)]

private noncomputable def p20_ent_175 : DagTree :=
  DagTree.entry 53797006 209447293265 279311352352 []

private noncomputable def p20_sub_176 : DagTree := DagTree.split p20_ent_174 279365116154 p20_ent_175

private noncomputable def p20_sub_177 : DagTree := DagTree.split p20_ent_173 279365116150 p20_sub_176

private noncomputable def p20_sub_178 : DagTree := DagTree.split p20_sub_172 279365116142 p20_sub_177

private noncomputable def p20_sub_179 : DagTree := DagTree.split p20_sub_169 279365115998 p20_sub_178

noncomputable def p20_chunk_180 : DagTree := p20_sub_179

noncomputable def p20_node_181 : DagTree := DagTree.split p20_chunk_162 279365083566 p20_chunk_180

private noncomputable def p20_ent_182 : DagTree :=
  DagTree.entry 53797018 209447293253 279311352352 []

private noncomputable def p20_ent_183 : DagTree :=
  DagTree.entry 53797526 209447294281 279311353888 []

private noncomputable def p20_sub_184 : DagTree := DagTree.split p20_ent_182 279365149370 p20_ent_183

private noncomputable def p20_ent_185 : DagTree :=
  DagTree.entry 53739982 209451487745 279315489808 []

private noncomputable def p20_ent_186 : DagTree :=
  DagTree.entry 53764110 209451487233 279315513424 [(0, .toTable 2)]

private noncomputable def p20_sub_187 : DagTree := DagTree.split p20_ent_185 279369229790 p20_ent_186

private noncomputable def p20_sub_188 : DagTree := DagTree.split p20_sub_184 279365151414 p20_sub_187

private noncomputable def p20_ent_189 : DagTree :=
  DagTree.entry 53796878 209451487249 279315546208 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p20_ent_190 : DagTree :=
  DagTree.entry 53796886 209451487241 279315546208 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p20_sub_191 : DagTree := DagTree.split p20_ent_189 279369343086 p20_ent_190

private noncomputable def p20_ent_192 : DagTree :=
  DagTree.entry 53796890 209451487237 279315546208 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p20_ent_193 : DagTree :=
  DagTree.entry 53797526 209451487561 279315547168 []

private noncomputable def p20_ent_194 : DagTree :=
  DagTree.entry 57958550 209447325769 279315546400 [(1, .toTable 4)]

private noncomputable def p20_sub_195 : DagTree := DagTree.split p20_ent_193 279369344694 p20_ent_194

private noncomputable def p20_sub_196 : DagTree := DagTree.split p20_ent_192 279369343098 p20_sub_195

private noncomputable def p20_sub_197 : DagTree := DagTree.split p20_sub_191 279369343094 p20_sub_196

private noncomputable def p20_sub_198 : DagTree := DagTree.split p20_sub_188 279369277534 p20_sub_197

noncomputable def p20_chunk_199 : DagTree := p20_sub_198

private noncomputable def p20_ent_200 : DagTree :=
  DagTree.entry 67907804 209431035907 279309205792 [(1, .toTable 1)]

private noncomputable def p20_ent_201 : DagTree :=
  DagTree.entry 67908316 209431036163 279309206560 [(2, .toTable 2)]

private noncomputable def p20_sub_202 : DagTree := DagTree.split p20_ent_200 279377113596 p20_ent_201

private noncomputable def p20_ent_203 : DagTree :=
  DagTree.entry 67940572 209431052291 279309254944 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68006108, opp0 := 209431052547, next0 := 279309320736, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 68006108, opp0 := 209431052547, next0 := 279309320736, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_204 : DagTree :=
  DagTree.entry 67941084 209431052547 279309255712 [(3, .toTable 5)]

private noncomputable def p20_sub_205 : DagTree := DagTree.split p20_ent_203 279377195516 p20_ent_204

private noncomputable def p20_sub_206 : DagTree := DagTree.split p20_sub_202 279377114876 p20_sub_205

private noncomputable def p20_ent_207 : DagTree :=
  DagTree.entry 101987036 209397006595 279309255712 [(4, .toTable 1)]

private noncomputable def p20_ent_208 : DagTree :=
  DagTree.entry 101988046 209397072145 279309322272 [(4, .toTable 4)]

private noncomputable def p20_sub_209 : DagTree := DagTree.split p20_ent_207 279411242748 p20_ent_208

private noncomputable def p20_ent_210 : DagTree :=
  DagTree.entry 101988058 209397072133 279309322272 [(4, .toTable 4)]

private noncomputable def p20_ent_211 : DagTree :=
  DagTree.entry 101560348 209399595011 279311417440 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p20_ent_212 : DagTree :=
  DagTree.entry 101986374 209399054337 279311302792 [(4, .toTable 2)]

private noncomputable def p20_sub_213 : DagTree := DagTree.split p20_ent_211 279412977788 p20_ent_212

private noncomputable def p20_sub_214 : DagTree := DagTree.split p20_ent_210 279411310330 p20_sub_213

private noncomputable def p20_sub_215 : DagTree := DagTree.split p20_sub_209 279411310318 p20_sub_214

private noncomputable def p20_sub_216 : DagTree := DagTree.split p20_sub_206 279377196796 p20_sub_215

noncomputable def p20_chunk_217 : DagTree := p20_sub_216

noncomputable def p20_node_218 : DagTree := DagTree.split p20_chunk_199 279373504950 p20_chunk_217

noncomputable def p20_node_219 : DagTree := DagTree.split p20_node_181 279365149358 p20_node_218

private noncomputable def p20_ent_220 : DagTree :=
  DagTree.entry 101986394 209399054341 279311302816 [(4, .toTable 2)]

private noncomputable def p20_ent_221 : DagTree :=
  DagTree.entry 101986396 209399054339 279311302816 [(4, .toTable 2)]

private noncomputable def p20_sub_222 : DagTree := DagTree.split p20_ent_220 279413289210 p20_ent_221

private noncomputable def p20_ent_223 : DagTree :=
  DagTree.entry 101986502 209399054345 279311302928 [(4, .toTable 1)]

private noncomputable def p20_ent_224 : DagTree :=
  DagTree.entry 101987014 209399054601 279311303696 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_225 : DagTree := DagTree.split p20_ent_223 279413289430 p20_ent_224

private noncomputable def p20_sub_226 : DagTree := DagTree.split p20_sub_222 279413289212 p20_sub_225

private noncomputable def p20_ent_227 : DagTree :=
  DagTree.entry 101987022 209399070993 279311320096 [(4, .toTable 1)]

private noncomputable def p20_ent_228 : DagTree :=
  DagTree.entry 101987034 209399070981 279311320096 [(4, .toTable 1)]

private noncomputable def p20_sub_229 : DagTree := DagTree.split p20_ent_227 279413307118 p20_ent_228

private noncomputable def p20_ent_230 : DagTree :=
  DagTree.entry 101987036 209399070979 279311320096 [(4, .toTable 1)]

private noncomputable def p20_ent_231 : DagTree :=
  DagTree.entry 101988046 209399103761 279311353888 [(4, .toTable 3)]

private noncomputable def p20_ent_232 : DagTree :=
  DagTree.entry 101988058 209399103749 279311353888 [(4, .toTable 3)]

private noncomputable def p20_sub_233 : DagTree := DagTree.split p20_ent_231 279413341934 p20_ent_232

private noncomputable def p20_sub_234 : DagTree := DagTree.split p20_ent_230 279413307132 p20_sub_233

private noncomputable def p20_sub_235 : DagTree := DagTree.split p20_sub_229 279413307130 p20_sub_234

private noncomputable def p20_sub_236 : DagTree := DagTree.split p20_sub_226 279413290710 p20_sub_235

noncomputable def p20_chunk_237 : DagTree := p20_sub_236

private noncomputable def p20_ent_238 : DagTree :=
  DagTree.entry 102019270 209399070729 279311352080 [(4, .toTable 3)]

private noncomputable def p20_ent_239 : DagTree :=
  DagTree.entry 102019790 209399072017 279311353888 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_240 : DagTree := DagTree.split p20_ent_238 279413371350 p20_ent_239

private noncomputable def p20_ent_241 : DagTree :=
  DagTree.entry 102019802 209399072005 279311353888 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_242 : DagTree :=
  DagTree.entry 102019804 209399072003 279311353888 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_243 : DagTree := DagTree.split p20_ent_241 279413373690 p20_ent_242

private noncomputable def p20_sub_244 : DagTree := DagTree.split p20_sub_240 279413373678 p20_sub_243

private noncomputable def p20_ent_245 : DagTree :=
  DagTree.entry 102019286 209399136265 279311417632 [(4, .toTable 3)]

private noncomputable def p20_ent_246 : DagTree :=
  DagTree.entry 102084806 209399070745 279311417632 [(4, .toTable 3)]

private noncomputable def p20_sub_247 : DagTree := DagTree.split p20_ent_245 279413436918 p20_ent_246

private noncomputable def p20_ent_248 : DagTree :=
  DagTree.entry 104091804 209396965443 279311319328 []

private noncomputable def p20_ent_249 : DagTree :=
  DagTree.entry 104083670 209401200649 279315546400 [(4, .toTable 5)]

private noncomputable def p20_ent_250 : DagTree :=
  DagTree.entry 104116290 209401167873 279315546244 [(4, .toTable 5)]

private noncomputable def p20_sub_251 : DagTree := DagTree.split p20_ent_249 279419630070 p20_ent_250

private noncomputable def p20_sub_252 : DagTree := DagTree.split p20_ent_248 279415411132 p20_sub_251

private noncomputable def p20_sub_253 : DagTree := DagTree.split p20_sub_247 279413502438 p20_sub_252

private noncomputable def p20_sub_254 : DagTree := DagTree.split p20_sub_244 279413373692 p20_sub_253

noncomputable def p20_chunk_255 : DagTree := p20_sub_254

noncomputable def p20_node_256 : DagTree := DagTree.split p20_chunk_237 279413341946 p20_chunk_255

private noncomputable def p20_ent_257 : DagTree :=
  DagTree.entry 104116310 209401168009 279315546400 [(4, .toTable 5)]

private noncomputable def p20_ent_258 : DagTree :=
  DagTree.entry 104116436 209401167883 279315546400 [(4, .toTable 5)]

private noncomputable def p20_sub_259 : DagTree := DagTree.split p20_ent_257 279419662710 p20_ent_258

private noncomputable def p20_ent_260 : DagTree :=
  DagTree.entry 104116418 209401233409 279315611908 [(4, .toTable 5)]

private noncomputable def p20_ent_261 : DagTree :=
  DagTree.entry 118808640 209382346752 279311417473 []

private noncomputable def p20_sub_262 : DagTree := DagTree.split p20_ent_260 279419728326 p20_ent_261

private noncomputable def p20_sub_263 : DagTree := DagTree.split p20_sub_259 279419662836 p20_sub_262

private noncomputable def p20_ent_264 : DagTree :=
  DagTree.entry 119280915 209385947852 279315490848 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_265 : DagTree :=
  DagTree.entry 53739982 209581511169 279445513232 []

private noncomputable def p20_sub_266 : DagTree := DagTree.split p20_ent_264 279434771763 p20_ent_265

private noncomputable def p20_ent_267 : DagTree :=
  DagTree.entry 53764110 209581510657 279445536848 [(0, .toTable 2)]

private noncomputable def p20_ent_268 : DagTree :=
  DagTree.entry 53764828 209581511939 279445538848 []

private noncomputable def p20_ent_269 : DagTree :=
  DagTree.entry 53765340 209581511427 279445538848 []

private noncomputable def p20_sub_270 : DagTree := DagTree.split p20_ent_268 279499303676 p20_ent_269

private noncomputable def p20_sub_271 : DagTree := DagTree.split p20_ent_267 279499300958 p20_sub_270

private noncomputable def p20_sub_272 : DagTree := DagTree.split p20_sub_266 279499253214 p20_sub_271

private noncomputable def p20_sub_273 : DagTree := DagTree.split p20_sub_263 279430226113 p20_sub_272

noncomputable def p20_chunk_274 : DagTree := p20_sub_273

private noncomputable def p20_ent_275 : DagTree :=
  DagTree.entry 53764294 209581543425 279445569800 []

private noncomputable def p20_ent_276 : DagTree :=
  DagTree.entry 53764302 209581543441 279445569824 []

private noncomputable def p20_sub_277 : DagTree := DagTree.split p20_ent_275 279499334094 p20_ent_276

private noncomputable def p20_ent_278 : DagTree :=
  DagTree.entry 53764310 209581543433 279445569824 []

private noncomputable def p20_ent_279 : DagTree :=
  DagTree.entry 53796878 209581510673 279445569632 [(2, .toTable 3)]

private noncomputable def p20_sub_280 : DagTree := DagTree.split p20_ent_278 279499334134 p20_ent_279

private noncomputable def p20_sub_281 : DagTree := DagTree.split p20_sub_277 279499334126 p20_sub_280

private noncomputable def p20_ent_282 : DagTree :=
  DagTree.entry 53796886 209581510665 279445569632 [(2, .toTable 3)]

private noncomputable def p20_ent_283 : DagTree :=
  DagTree.entry 57934556 209581510915 279449707552 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_284 : DagTree := DagTree.split p20_ent_282 279499366518 p20_ent_283

private noncomputable def p20_ent_285 : DagTree :=
  DagTree.entry 57942466 209581511169 279449715716 [(1, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_ent_286 : DagTree :=
  DagTree.entry 57942470 209581512193 279449716744 []

private noncomputable def p20_ent_287 : DagTree :=
  DagTree.entry 57943492 209581511171 279449716744 []

private noncomputable def p20_sub_288 : DagTree := DagTree.split p20_ent_286 279507659214 p20_ent_287

private noncomputable def p20_sub_289 : DagTree := DagTree.split p20_ent_285 279507658182 p20_sub_288

private noncomputable def p20_sub_290 : DagTree := DagTree.split p20_sub_284 279507642108 p20_sub_289

private noncomputable def p20_sub_291 : DagTree := DagTree.split p20_sub_281 279499366510 p20_sub_290

noncomputable def p20_chunk_292 : DagTree := p20_sub_291

noncomputable def p20_node_293 : DagTree := DagTree.split p20_chunk_274 279499304188 p20_chunk_292

noncomputable def p20_node_294 : DagTree := DagTree.split p20_node_256 279419662534 p20_node_293

noncomputable def p20_node_295 : DagTree := DagTree.split p20_node_219 279413289166 p20_node_294

noncomputable def p20_node_296 : DagTree := DagTree.split p20_node_146 279365036510 p20_node_295

private noncomputable def p20_ent_297 : DagTree :=
  DagTree.entry 57950940 209581519107 279449732128 []

private noncomputable def p20_ent_298 : DagTree :=
  DagTree.entry 57958426 209581510661 279449731168 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_299 : DagTree := DagTree.split p20_ent_297 279507683068 p20_ent_298

private noncomputable def p20_ent_300 : DagTree :=
  DagTree.entry 57958554 209581510725 279449731360 []

private noncomputable def p20_ent_301 : DagTree :=
  DagTree.entry 57958478 209581543441 279449764000 [(2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_302 : DagTree := DagTree.split p20_ent_300 279507689914 p20_ent_301

private noncomputable def p20_sub_303 : DagTree := DagTree.split p20_sub_299 279507689594 p20_sub_302

private noncomputable def p20_ent_304 : DagTree :=
  DagTree.entry 57958486 209581543433 279449764000 [(2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_305 : DagTree :=
  DagTree.entry 57958490 209581543429 279449764000 [(2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_306 : DagTree := DagTree.split p20_ent_304 279507722486 p20_ent_305

private noncomputable def p20_ent_307 : DagTree :=
  DagTree.entry 57958606 209581608977 279449829664 []

private noncomputable def p20_ent_308 : DagTree :=
  DagTree.entry 57958614 209581608969 279449829664 []

private noncomputable def p20_sub_309 : DagTree := DagTree.split p20_ent_307 279507788270 p20_ent_308

private noncomputable def p20_sub_310 : DagTree := DagTree.split p20_sub_306 279507722490 p20_sub_309

private noncomputable def p20_sub_311 : DagTree := DagTree.split p20_sub_303 279507722478 p20_sub_310

noncomputable def p20_chunk_312 : DagTree := p20_sub_311

private noncomputable def p20_ent_313 : DagTree :=
  DagTree.entry 57958618 209581608965 279449829664 []

private noncomputable def p20_ent_314 : DagTree :=
  DagTree.entry 57991182 209581576209 279449829472 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935898126, opp0 := 209850011665, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935898126, opp0 := 209850011665, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_315 : DagTree := DagTree.split p20_ent_313 279507788282 p20_ent_314

private noncomputable def p20_ent_316 : DagTree :=
  DagTree.entry 57991190 209581576201 279449829472 [(1, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_317 : DagTree :=
  DagTree.entry 57991310 209581576273 279449829664 []

private noncomputable def p20_sub_318 : DagTree := DagTree.split p20_ent_316 279507820662 p20_ent_317

private noncomputable def p20_sub_319 : DagTree := DagTree.split p20_sub_315 279507820654 p20_sub_318

private noncomputable def p20_ent_320 : DagTree :=
  DagTree.entry 57991318 209581576265 279449829664 []

private noncomputable def p20_ent_321 : DagTree :=
  DagTree.entry 72200924 209567367427 279449830432 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 340636380, opp0 := 209567368451, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 340636380, opp0 := 209567368451, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_322 : DagTree := DagTree.split p20_ent_320 279507820982 p20_ent_321

private noncomputable def p20_ent_323 : DagTree :=
  DagTree.entry 101988060 209531224323 279443474464 [(2, .toTable 4), (3, .toTable 3), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (6, .toTable 6)]

private noncomputable def p20_ent_324 : DagTree :=
  DagTree.entry 101986758 209533272073 279445520912 []

private noncomputable def p20_ent_325 : DagTree :=
  DagTree.entry 101988046 209533288721 279445538848 [(2, .toTable 3)]

private noncomputable def p20_sub_326 : DagTree := DagTree.split p20_ent_324 279547507670 p20_ent_325

private noncomputable def p20_sub_327 : DagTree := DagTree.split p20_ent_323 279545462524 p20_sub_326

private noncomputable def p20_sub_328 : DagTree := DagTree.split p20_sub_322 279522031356 p20_sub_327

private noncomputable def p20_sub_329 : DagTree := DagTree.split p20_sub_319 279507820974 p20_sub_328

noncomputable def p20_chunk_330 : DagTree := p20_sub_329

noncomputable def p20_node_331 : DagTree := DagTree.split p20_chunk_312 279507788278 p20_chunk_330

private noncomputable def p20_ent_332 : DagTree :=
  DagTree.entry 101988058 209533288709 279445538848 [(2, .toTable 3)]

private noncomputable def p20_ent_333 : DagTree :=
  DagTree.entry 101988060 209533288707 279445538848 [(2, .toTable 3)]

private noncomputable def p20_sub_334 : DagTree := DagTree.split p20_ent_332 279547526906 p20_ent_333

private noncomputable def p20_ent_335 : DagTree :=
  DagTree.entry 102002758 209533272065 279445536904 []

private noncomputable def p20_ent_336 : DagTree :=
  DagTree.entry 102002778 209533272069 279445536928 []

private noncomputable def p20_sub_337 : DagTree := DagTree.split p20_ent_335 279547539662 p20_ent_336

private noncomputable def p20_sub_338 : DagTree := DagTree.split p20_sub_334 279547526908 p20_sub_337

private noncomputable def p20_ent_339 : DagTree :=
  DagTree.entry 102002780 209533272067 279445536928 []

private noncomputable def p20_ent_340 : DagTree :=
  DagTree.entry 106182350 209533321489 279449765920 [(2, .toTable 6), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_341 : DagTree := DagTree.split p20_ent_339 279547539708 p20_ent_340

private noncomputable def p20_ent_342 : DagTree :=
  DagTree.entry 106182362 209533321477 279449765920 [(2, .toTable 6)]

private noncomputable def p20_ent_343 : DagTree :=
  DagTree.entry 106182364 209533321475 279449765920 [(2, .toTable 6)]

private noncomputable def p20_ent_344 : DagTree :=
  DagTree.entry 106213574 209533288457 279449764112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_345 : DagTree := DagTree.split p20_ent_343 279555948284 p20_ent_344

private noncomputable def p20_sub_346 : DagTree := DagTree.split p20_ent_342 279555948282 p20_sub_345

private noncomputable def p20_sub_347 : DagTree := DagTree.split p20_sub_341 279555948270 p20_sub_346

private noncomputable def p20_sub_348 : DagTree := DagTree.split p20_sub_338 279547539706 p20_sub_347

noncomputable def p20_chunk_349 : DagTree := p20_sub_348

private noncomputable def p20_ent_350 : DagTree :=
  DagTree.entry 106213590 209533353993 279449829664 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_351 : DagTree :=
  DagTree.entry 106279110 209533288473 279449829664 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_352 : DagTree := DagTree.split p20_ent_350 279556043254 p20_ent_351

private noncomputable def p20_ent_353 : DagTree :=
  DagTree.entry 108273693 209531195394 279449731168 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273757, opp0 := 209799630850, next0 := 279718166688, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108273757, opp0 := 209799630850, next0 := 279718166688, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_354 : DagTree :=
  DagTree.entry 108371991 209531195592 279449829664 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_355 : DagTree := DagTree.split p20_ent_353 279558004861 p20_ent_354

private noncomputable def p20_sub_356 : DagTree := DagTree.split p20_sub_352 279556108774 p20_sub_355

private noncomputable def p20_ent_357 : DagTree :=
  DagTree.entry 187957446 209447301121 279445520648 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toMirror 6)]

private noncomputable def p20_ent_358 : DagTree :=
  DagTree.entry 187957466 209447301125 279445520672 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 2), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_359 : DagTree := DagTree.split p20_ent_357 279633478094 p20_ent_358

private noncomputable def p20_ent_360 : DagTree :=
  DagTree.entry 187957454 209447301377 279445520912 [(0, .toTable 1)]

private noncomputable def p20_ent_361 : DagTree :=
  DagTree.entry 187957702 209447301129 279445520912 []

private noncomputable def p20_ent_362 : DagTree :=
  DagTree.entry 187957966 209447301393 279445521440 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_sub_363 : DagTree := DagTree.split p20_ent_361 279633478614 p20_ent_362

private noncomputable def p20_sub_364 : DagTree := DagTree.split p20_ent_360 279633478366 p20_sub_363

private noncomputable def p20_sub_365 : DagTree := DagTree.split p20_sub_359 279633478138 p20_sub_364

private noncomputable def p20_sub_366 : DagTree := DagTree.split p20_sub_356 279558201655 p20_sub_365

noncomputable def p20_chunk_367 : DagTree := p20_sub_366

noncomputable def p20_node_368 : DagTree := DagTree.split p20_chunk_349 279555977686 p20_chunk_367

noncomputable def p20_node_369 : DagTree := DagTree.split p20_node_331 279547526894 p20_node_368

private noncomputable def p20_ent_370 : DagTree :=
  DagTree.entry 187957974 209447301385 279445521440 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_371 : DagTree :=
  DagTree.entry 187957978 209447301381 279445521440 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_sub_372 : DagTree := DagTree.split p20_ent_370 279633479414 p20_ent_371

private noncomputable def p20_ent_373 : DagTree :=
  DagTree.entry 187957980 209447301379 279445521440 [(1, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_374 : DagTree :=
  DagTree.entry 187974350 209447302417 279445538848 []

private noncomputable def p20_sub_375 : DagTree := DagTree.split p20_ent_373 279633479420 p20_ent_374

private noncomputable def p20_sub_376 : DagTree := DagTree.split p20_sub_372 279633479418 p20_sub_375

private noncomputable def p20_ent_377 : DagTree :=
  DagTree.entry 187974358 209447302409 279445538848 []

private noncomputable def p20_ent_378 : DagTree :=
  DagTree.entry 187974362 209447302405 279445538848 []

private noncomputable def p20_sub_379 : DagTree := DagTree.split p20_ent_377 279633513206 p20_ent_378

private noncomputable def p20_ent_380 : DagTree :=
  DagTree.entry 187974364 209447302403 279445538848 []

private noncomputable def p20_ent_381 : DagTree :=
  DagTree.entry 187981958 209447325761 279445569800 []

private noncomputable def p20_ent_382 : DagTree :=
  DagTree.entry 187982486 209447326025 279445570592 [(4, .toTable 3)]

private noncomputable def p20_sub_383 : DagTree := DagTree.split p20_ent_381 279633551758 p20_ent_382

private noncomputable def p20_sub_384 : DagTree := DagTree.split p20_ent_380 279633513212 p20_sub_383

private noncomputable def p20_sub_385 : DagTree := DagTree.split p20_sub_379 279633513210 p20_sub_384

private noncomputable def p20_sub_386 : DagTree := DagTree.split p20_sub_376 279633513198 p20_sub_385

noncomputable def p20_chunk_387 : DagTree := p20_sub_386

private noncomputable def p20_ent_388 : DagTree :=
  DagTree.entry 187957980 209451487491 279449707552 [(2, .toTable 4)]

private noncomputable def p20_ent_389 : DagTree :=
  DagTree.entry 187957702 209451495425 279449715208 []

private noncomputable def p20_sub_390 : DagTree := DagTree.split p20_ent_388 279637665532 p20_ent_389

private noncomputable def p20_ent_391 : DagTree :=
  DagTree.entry 187973850 209451495429 279449731360 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p20_ent_392 : DagTree :=
  DagTree.entry 187974350 209451495697 279449732128 []

private noncomputable def p20_sub_393 : DagTree := DagTree.split p20_ent_391 279637705210 p20_ent_392

private noncomputable def p20_sub_394 : DagTree := DagTree.split p20_sub_390 279637672910 p20_sub_393

private noncomputable def p20_ent_395 : DagTree :=
  DagTree.entry 187974358 209451495689 279449732128 []

private noncomputable def p20_ent_396 : DagTree :=
  DagTree.entry 187974362 209451495685 279449732128 []

private noncomputable def p20_sub_397 : DagTree := DagTree.split p20_ent_395 279637706486 p20_ent_396

private noncomputable def p20_ent_398 : DagTree :=
  DagTree.entry 187983510 209451520329 279449765920 [(4, .toTable 2)]

private noncomputable def p20_ent_399 : DagTree :=
  DagTree.entry 192169408 209447334401 279449765890 [(4, .toTable 0)]

private noncomputable def p20_ent_400 : DagTree :=
  DagTree.entry 192176142 209447325777 279449764000 [(2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_401 : DagTree := DagTree.split p20_ent_399 279641935298 p20_ent_400

private noncomputable def p20_sub_402 : DagTree := DagTree.split p20_ent_398 279637749430 p20_sub_401

private noncomputable def p20_sub_403 : DagTree := DagTree.split p20_sub_397 279637706490 p20_sub_402

private noncomputable def p20_sub_404 : DagTree := DagTree.split p20_sub_394 279637706478 p20_sub_403

noncomputable def p20_chunk_405 : DagTree := p20_sub_404

noncomputable def p20_node_406 : DagTree := DagTree.split p20_chunk_387 279633553078 p20_chunk_405

private noncomputable def p20_ent_407 : DagTree :=
  DagTree.entry 192176278 209447326025 279449764384 [(4, .toTable 1)]

private noncomputable def p20_ent_408 : DagTree :=
  DagTree.entry 192176270 209447391313 279449829664 []

private noncomputable def p20_sub_409 : DagTree := DagTree.split p20_ent_407 279641940662 p20_ent_408

private noncomputable def p20_ent_410 : DagTree :=
  DagTree.entry 192242190 209447326161 279449830432 [(1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_411 : DagTree :=
  DagTree.entry 192243206 209447326153 279449831440 []

private noncomputable def p20_sub_412 : DagTree := DagTree.split p20_ent_410 279642072622 p20_ent_411

private noncomputable def p20_sub_413 : DagTree := DagTree.split p20_sub_409 279642005934 p20_sub_412

private noncomputable def p20_ent_414 : DagTree :=
  DagTree.entry 238329879 209401172040 279449764000 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p20_ent_415 : DagTree :=
  DagTree.entry 53749190 209849946625 279713957896 []

private noncomputable def p20_sub_416 : DagTree := DagTree.split p20_ent_414 279688093879 p20_ent_415

private noncomputable def p20_ent_417 : DagTree :=
  DagTree.entry 57935580 209849946371 279718144032 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935842524, opp0 := 209849954563, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 274935842524, opp0 := 209849954563, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647870172, opp0 := 214144913667, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647870172, opp0 := 214144913667, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_418 : DagTree :=
  DagTree.entry 57942470 209849946625 279718151176 []

private noncomputable def p20_ent_419 : DagTree :=
  DagTree.entry 57958490 209849946117 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893082, opp0 := 214144913413, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647893082, opp0 := 214144913413, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_420 : DagTree := DagTree.split p20_ent_418 279776093646 p20_ent_419

private noncomputable def p20_sub_421 : DagTree := DagTree.split p20_ent_417 279776079612 p20_sub_420

private noncomputable def p20_sub_422 : DagTree := DagTree.split p20_sub_416 279767707086 p20_sub_421

private noncomputable def p20_sub_423 : DagTree := DagTree.split p20_sub_413 279642074646 p20_sub_422

noncomputable def p20_chunk_424 : DagTree := p20_sub_423

private noncomputable def p20_ent_425 : DagTree :=
  DagTree.entry 57958429 209849978882 279718199392 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865373, opp0 := 209850044418, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865373, opp0 := 209850044418, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_426 : DagTree :=
  DagTree.entry 57958478 209849978881 279718199440 [(0, .toTable 2)]

private noncomputable def p20_sub_427 : DagTree := DagTree.split p20_ent_425 279776157821 p20_ent_426

private noncomputable def p20_ent_428 : DagTree :=
  DagTree.entry 57958723 209849979008 279718199812 []

private noncomputable def p20_ent_429 : DagTree :=
  DagTree.entry 57991254 209850011657 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647925846, opp0 := 214144978953, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647925846, opp0 := 214144978953, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_430 : DagTree := DagTree.split p20_ent_428 279776158535 p20_ent_429

private noncomputable def p20_sub_431 : DagTree := DagTree.split p20_sub_427 279776157918 p20_sub_430

private noncomputable def p20_ent_432 : DagTree :=
  DagTree.entry 58024014 209849978897 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647958606, opp0 := 214144946193, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647958606, opp0 := 214144946193, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_433 : DagTree :=
  DagTree.entry 58024022 209849978889 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647958614, opp0 := 214144946185, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647958614, opp0 := 214144946185, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_434 : DagTree := DagTree.split p20_ent_432 279776289006 p20_ent_433

private noncomputable def p20_ent_435 : DagTree :=
  DagTree.entry 58024026 209849978885 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647958618, opp0 := 214144946181, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647958618, opp0 := 214144946181, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_436 : DagTree :=
  DagTree.entry 102053596 209799659779 279711975456 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691988188, opp0 := 214094627075, next0 := 292596877344, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691988188, opp0 := 214094627075, next0 := 292596877344, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_437 : DagTree :=
  DagTree.entry 187957702 209715736577 279713956360 []

private noncomputable def p20_sub_438 : DagTree := DagTree.split p20_ent_436 279814029052 p20_ent_437

private noncomputable def p20_sub_439 : DagTree := DagTree.split p20_ent_435 279776289018 p20_sub_438

private noncomputable def p20_sub_440 : DagTree := DagTree.split p20_sub_434 279776289014 p20_sub_439

private noncomputable def p20_sub_441 : DagTree := DagTree.split p20_sub_431 279776256246 p20_sub_440

noncomputable def p20_chunk_442 : DagTree := p20_sub_441

noncomputable def p20_node_443 : DagTree := DagTree.split p20_chunk_424 279776125178 p20_chunk_442

noncomputable def p20_node_444 : DagTree := DagTree.split p20_node_406 279641940142 p20_node_443

noncomputable def p20_node_445 : DagTree := DagTree.split p20_node_369 279633479406 p20_node_444

private noncomputable def p20_ent_446 : DagTree :=
  DagTree.entry 187958990 209715736849 279713957920 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865934, opp0 := 209719931153, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865934, opp0 := 209719931153, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_447 : DagTree :=
  DagTree.entry 187974364 209715736835 279713973280 [(2, .toTable 3)]

private noncomputable def p20_sub_448 : DagTree := DagTree.split p20_ent_446 279901916910 p20_ent_447

private noncomputable def p20_ent_449 : DagTree :=
  DagTree.entry 188006858 209715737093 279714006032 []

private noncomputable def p20_ent_450 : DagTree :=
  DagTree.entry 188049046 209719955785 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983638, opp0 := 214014923081, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8777983638, opp0 := 214014923081, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_451 : DagTree := DagTree.split p20_ent_449 279902012890 p20_ent_450

private noncomputable def p20_sub_452 : DagTree := DagTree.split p20_sub_448 279901947644 p20_sub_451

private noncomputable def p20_ent_453 : DagTree :=
  DagTree.entry 188049050 209719955781 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777983642, opp0 := 214014923077, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8777983642, opp0 := 214014923077, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_454 : DagTree :=
  DagTree.entry 188072410 209719932421 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_455 : DagTree := DagTree.split p20_ent_453 279906315962 p20_ent_454

private noncomputable def p20_ent_456 : DagTree :=
  DagTree.entry 192152278 209715736841 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059222, opp0 := 209715737865, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059222, opp0 := 209715737865, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_457 : DagTree :=
  DagTree.entry 192152282 209715736837 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_sub_458 : DagTree := DagTree.split p20_ent_456 279910303478 p20_ent_457

private noncomputable def p20_sub_459 : DagTree := DagTree.split p20_sub_455 279906339322 p20_sub_458

private noncomputable def p20_sub_460 : DagTree := DagTree.split p20_sub_452 279906315958 p20_sub_459

noncomputable def p20_chunk_461 : DagTree := p20_sub_460

private noncomputable def p20_ent_462 : DagTree :=
  DagTree.entry 192152284 209715736835 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059228, opp0 := 209715737859, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059228, opp0 := 209715737859, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_463 : DagTree :=
  DagTree.entry 192168154 209715736837 279718167072 [(1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102746, opp0 := 214010704133, next0 := 292603068960, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782102746, opp0 := 214010704133, next0 := 292603068960, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_464 : DagTree := DagTree.split p20_ent_462 279910303484 p20_ent_463

private noncomputable def p20_ent_465 : DagTree :=
  DagTree.entry 192168156 209715736835 279718167072 [(1, .toTable 1), (2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 214010704131, next0 := 292603068960, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 214010704131, next0 := 292603068960, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_466 : DagTree :=
  DagTree.entry 192169178 209715737349 279718168608 []

private noncomputable def p20_sub_467 : DagTree := DagTree.split p20_ent_465 279910335228 p20_ent_466

private noncomputable def p20_sub_468 : DagTree := DagTree.split p20_sub_464 279910335226 p20_sub_467

private noncomputable def p20_ent_469 : DagTree :=
  DagTree.entry 192169180 209715737347 279718168608 []

private noncomputable def p20_ent_470 : DagTree :=
  DagTree.entry 192168668 209715769603 279718200352 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_471 : DagTree := DagTree.split p20_ent_469 279910337788 p20_ent_470

private noncomputable def p20_ent_472 : DagTree :=
  DagTree.entry 192169410 209715769857 279718201348 [(0, .toTable 0)]

private noncomputable def p20_ent_473 : DagTree :=
  DagTree.entry 192169418 209715769861 279718201360 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_474 : DagTree :=
  DagTree.entry 192176790 209715761481 279718200352 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_475 : DagTree := DagTree.split p20_ent_473 279910370778 p20_ent_474

private noncomputable def p20_sub_476 : DagTree := DagTree.split p20_ent_472 279910370758 p20_sub_475

private noncomputable def p20_sub_477 : DagTree := DagTree.split p20_sub_471 279910369020 p20_sub_476

private noncomputable def p20_sub_478 : DagTree := DagTree.split p20_sub_468 279910337786 p20_sub_477

noncomputable def p20_chunk_479 : DagTree := p20_sub_478

noncomputable def p20_node_480 : DagTree := DagTree.split p20_chunk_461 279910303482 p20_chunk_479

private noncomputable def p20_ent_481 : DagTree :=
  DagTree.entry 192169434 209715835397 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782104026, opp0 := 214010802693, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782104026, opp0 := 214010802693, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_482 : DagTree :=
  DagTree.entry 192169692 209715835139 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782104284, opp0 := 214010802435, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782104284, opp0 := 214010802435, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_483 : DagTree := DagTree.split p20_ent_481 279910436346 p20_ent_482

private noncomputable def p20_ent_484 : DagTree :=
  DagTree.entry 192177814 209715827017 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782112406, opp0 := 214010794313, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782112406, opp0 := 214010794313, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_485 : DagTree :=
  DagTree.entry 192233690 209715769605 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168282, opp0 := 214010736901, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782168282, opp0 := 214010736901, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_486 : DagTree := DagTree.split p20_ent_484 279910444726 p20_ent_485

private noncomputable def p20_sub_487 : DagTree := DagTree.split p20_sub_483 279910436604 p20_sub_486

private noncomputable def p20_ent_488 : DagTree :=
  DagTree.entry 192234204 209715770627 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168796, opp0 := 214010737923, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782168796, opp0 := 214010737923, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_489 : DagTree :=
  DagTree.entry 192234694 209715770113 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169286, opp0 := 214010737409, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782169286, opp0 := 214010737409, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_490 : DagTree := DagTree.split p20_ent_488 279910501116 p20_ent_489

private noncomputable def p20_ent_491 : DagTree :=
  DagTree.entry 192234946 209715769861 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169538, opp0 := 214010737157, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782169538, opp0 := 214010737157, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_492 : DagTree :=
  DagTree.entry 192234954 209715769877 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169546, opp0 := 214010737173, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782169546, opp0 := 214010737173, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_493 : DagTree :=
  DagTree.entry 192235202 209715769605 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782169794, opp0 := 214010736901, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782169794, opp0 := 214010736901, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_494 : DagTree := DagTree.split p20_ent_492 279910501866 p20_ent_493

private noncomputable def p20_sub_495 : DagTree := DagTree.split p20_ent_491 279910501834 p20_sub_494

private noncomputable def p20_sub_496 : DagTree := DagTree.split p20_sub_490 279910501582 p20_sub_495

private noncomputable def p20_sub_497 : DagTree := DagTree.split p20_sub_487 279910499066 p20_sub_496

noncomputable def p20_chunk_498 : DagTree := p20_sub_497

private noncomputable def p20_ent_499 : DagTree :=
  DagTree.entry 192241678 209715761233 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782176270, opp0 := 214010728529, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782176270, opp0 := 214010728529, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_500 : DagTree :=
  DagTree.entry 192242326 209715762505 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782176918, opp0 := 214010729801, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782176918, opp0 := 214010729801, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_501 : DagTree := DagTree.split p20_ent_499 279910506670 p20_ent_500

private noncomputable def p20_ent_502 : DagTree :=
  DagTree.entry 192243214 209715761617 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782177806, opp0 := 214010728913, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8782177806, opp0 := 214010728913, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_503 : DagTree :=
  DagTree.entry 192266446 209715738385 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_504 : DagTree := DagTree.split p20_ent_502 279910510126 p20_ent_503

private noncomputable def p20_sub_505 : DagTree := DagTree.split p20_sub_501 279910509238 p20_sub_504

private noncomputable def p20_ent_506 : DagTree :=
  DagTree.entry 192266460 209715738371 279718266912 [(6, .toTable 6)]

private noncomputable def p20_ent_507 : DagTree :=
  DagTree.entry 322199566 209581543425 279714005072 [(0, .toTable 1)]

private noncomputable def p20_sub_508 : DagTree := DagTree.split p20_ent_506 279910533372 p20_ent_507

private noncomputable def p20_ent_509 : DagTree :=
  DagTree.entry 322199630 209581543441 279714005152 []

private noncomputable def p20_ent_510 : DagTree :=
  DagTree.entry 322199638 209581543433 279714005152 []

private noncomputable def p20_ent_511 : DagTree :=
  DagTree.entry 322199642 209581543429 279714005152 []

private noncomputable def p20_sub_512 : DagTree := DagTree.split p20_ent_510 280036204790 p20_ent_511

private noncomputable def p20_sub_513 : DagTree := DagTree.split p20_ent_509 280036204782 p20_sub_512

private noncomputable def p20_sub_514 : DagTree := DagTree.split p20_sub_508 280036204638 p20_sub_513

private noncomputable def p20_sub_515 : DagTree := DagTree.split p20_sub_505 279910533358 p20_sub_514

noncomputable def p20_chunk_516 : DagTree := p20_sub_515

noncomputable def p20_node_517 : DagTree := DagTree.split p20_chunk_498 279910502090 p20_chunk_516

noncomputable def p20_node_518 : DagTree := DagTree.split p20_node_480 279910377142 p20_node_517

private noncomputable def p20_ent_519 : DagTree :=
  DagTree.entry 326370012 209581511939 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916304604, opp0 := 213876479235, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916304604, opp0 := 213876479235, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_520 : DagTree :=
  DagTree.entry 326370524 209581511427 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305116, opp0 := 213876478723, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305116, opp0 := 213876478723, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_521 : DagTree := DagTree.split p20_ent_519 280044514044 p20_ent_520

private noncomputable def p20_ent_522 : DagTree :=
  DagTree.entry 326370752 209581511169 279718144002 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305344, opp0 := 213876478465, next0 := 292603045890, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305344, opp0 := 213876478465, next0 := 292603045890, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_523 : DagTree :=
  DagTree.entry 326370756 209581511171 279718144008 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 213876478467, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305348, opp0 := 213876478467, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_524 : DagTree := DagTree.split p20_ent_522 280044514754 p20_ent_523

private noncomputable def p20_sub_525 : DagTree := DagTree.split p20_sub_521 280044514556 p20_sub_524

private noncomputable def p20_ent_526 : DagTree :=
  DagTree.entry 326370772 209581511179 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916305364, opp0 := 213876478475, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916305364, opp0 := 213876478475, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_527 : DagTree :=
  DagTree.entry 326393857 209581543424 279718199362 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300801, opp0 := 209581608960, next0 := 554596171842, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300801, opp0 := 209581608960, next0 := 554596171842, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_sub_528 : DagTree := DagTree.split p20_ent_526 280044514804 p20_ent_527

private noncomputable def p20_ent_529 : DagTree :=
  DagTree.entry 326393861 209581543426 279718199368 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300805, opp0 := 209581608962, next0 := 554596171848, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300805, opp0 := 209581608962, next0 := 554596171848, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_ent_530 : DagTree :=
  DagTree.entry 326393877 209581543434 279718199392 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300821, opp0 := 209581608970, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300821, opp0 := 209581608970, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_ent_531 : DagTree :=
  DagTree.entry 326426634 209581576197 279718264912 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204333578, opp0 := 209581576213, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204333578, opp0 := 209581576213, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_532 : DagTree := DagTree.split p20_ent_530 280044593269 p20_ent_531

private noncomputable def p20_sub_533 : DagTree := DagTree.split p20_ent_529 280044593229 p20_sub_532

private noncomputable def p20_sub_534 : DagTree := DagTree.split p20_sub_528 280044593219 p20_sub_533

private noncomputable def p20_sub_535 : DagTree := DagTree.split p20_sub_525 280044514764 p20_sub_534

noncomputable def p20_chunk_536 : DagTree := p20_sub_535

private noncomputable def p20_ent_537 : DagTree :=
  DagTree.entry 326459470 209581543825 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916394062, opp0 := 213876511121, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8916394062, opp0 := 213876511121, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_538 : DagTree :=
  DagTree.entry 370423502 209531289873 279711975456 [(3, .toTable 3), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8960358094, opp0 := 213826257169, next0 := 292596877344, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8960358094, opp0 := 213826257169, next0 := 292596877344, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_539 : DagTree := DagTree.split p20_ent_537 280044724846 p20_ent_538

private noncomputable def p20_ent_540 : DagTree :=
  DagTree.entry 370423514 209531289861 279711975456 [(3, .toTable 3), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8960358106, opp0 := 213826257157, next0 := 292596877344, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8960358106, opp0 := 213826257157, next0 := 292596877344, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_541 : DagTree :=
  DagTree.entry 370423516 209531289859 279711975456 [(3, .toTable 3), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8960358108, opp0 := 213826257155, next0 := 292596877344, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8960358108, opp0 := 213826257155, next0 := 292596877344, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_542 : DagTree := DagTree.split p20_ent_540 280082398970 p20_ent_541

private noncomputable def p20_sub_543 : DagTree := DagTree.split p20_sub_539 280082398958 p20_sub_542

private noncomputable def p20_ent_544 : DagTree :=
  DagTree.entry 374617806 209533387025 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8964552398, opp0 := 213828354321, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8964552398, opp0 := 213828354321, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_545 : DagTree :=
  DagTree.entry 374617818 209533387013 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8964552410, opp0 := 213828354309, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8964552410, opp0 := 213828354309, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_546 : DagTree := DagTree.split p20_ent_544 280092884718 p20_ent_545

private noncomputable def p20_ent_547 : DagTree :=
  DagTree.entry 374617820 209533387011 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8964552412, opp0 := 213828354307, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8964552412, opp0 := 213828354307, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_548 : DagTree :=
  DagTree.entry 391454912 209516548096 279718265089 [(0, .toMirror 6), (1, .toTable 1), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p20_ent_549 : DagTree :=
  DagTree.entry 391455424 209516548352 279718265857 [(1, .toMirror 6)]

private noncomputable def p20_sub_550 : DagTree := DagTree.split p20_ent_548 280109720001 p20_ent_549

private noncomputable def p20_sub_551 : DagTree := DagTree.split p20_ent_547 280092884732 p20_sub_550

private noncomputable def p20_sub_552 : DagTree := DagTree.split p20_sub_546 280092884730 p20_sub_551

private noncomputable def p20_sub_553 : DagTree := DagTree.split p20_sub_543 280082398972 p20_sub_552

noncomputable def p20_chunk_554 : DagTree := p20_sub_553

noncomputable def p20_node_555 : DagTree := DagTree.split p20_chunk_536 280044691546 p20_chunk_554

private noncomputable def p20_ent_556 : DagTree :=
  DagTree.entry 439690907 209468313924 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029625499, opp0 := 213763281220, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9029625499, opp0 := 213763281220, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_557 : DagTree :=
  DagTree.entry 456393436 209451495683 279718151200 []

private noncomputable def p20_sub_558 : DagTree := DagTree.split p20_ent_556 280157957819 p20_ent_557

private noncomputable def p20_ent_559 : DagTree :=
  DagTree.entry 456484366 209451520465 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046418958, opp0 := 213746487761, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9046418958, opp0 := 213746487761, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_560 : DagTree :=
  DagTree.entry 456484374 209451520457 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046418966, opp0 := 213746487753, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9046418966, opp0 := 213746487753, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_561 : DagTree := DagTree.split p20_ent_559 280174751278 p20_ent_560

private noncomputable def p20_sub_562 : DagTree := DagTree.split p20_sub_558 280174544636 p20_sub_561

private noncomputable def p20_ent_563 : DagTree :=
  DagTree.entry 460677646 209447327185 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9050612238, opp0 := 213742294481, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9050612238, opp0 := 213742294481, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_564 : DagTree :=
  DagTree.entry 460685510 209447319297 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_sub_565 : DagTree := DagTree.split p20_ent_563 280178944558 p20_ent_564

private noncomputable def p20_ent_566 : DagTree :=
  DagTree.entry 460685526 209447319305 279718266912 [(6, .toTable 6)]

private noncomputable def p20_ent_567 : DagTree :=
  DagTree.entry 1077207168 208306507840 279193977089 [(0, .toTable 3)]

private noncomputable def p20_ent_568 : DagTree :=
  DagTree.entry 1079828621 208308016978 279198107680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1096605837, opp0 := 208308082514, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1096605837, opp0 := 208308082514, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_569 : DagTree := DagTree.split p20_ent_567 280271184257 p20_ent_568

private noncomputable def p20_sub_570 : DagTree := DagTree.split p20_ent_566 280178952438 p20_sub_569

private noncomputable def p20_sub_571 : DagTree := DagTree.split p20_sub_565 280178952398 p20_sub_570

private noncomputable def p20_sub_572 : DagTree := DagTree.split p20_sub_562 280174751286 p20_sub_571

noncomputable def p20_chunk_573 : DagTree := p20_sub_572

private noncomputable def p20_ent_574 : DagTree :=
  DagTree.entry 1081401472 208306507841 279198171394 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toTable 1), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_ent_575 : DagTree :=
  DagTree.entry 1081401984 208306508097 279198172162 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p20_sub_576 : DagTree := DagTree.split p20_ent_574 280279572866 p20_ent_575

private noncomputable def p20_ent_577 : DagTree :=
  DagTree.entry 1093410904 208306966535 279210639520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 208306982919, next0 := 279214850208, footprint := 96, threats := ⟨209379655680, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 208306982919, next0 := 279214850208, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378200, opp0 := 208311160839, next0 := 283509801120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5388378200, opp0 := 208311160839, next0 := 283509801120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 212601933831, next0 := 283509801120, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 212601933831, next0 := 283509801120, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_578 : DagTree :=
  DagTree.entry 1093410844 208340520963 279244193888 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p20_sub_579 : DagTree := DagTree.split p20_ent_577 280304050424 p20_ent_578

private noncomputable def p20_sub_580 : DagTree := DagTree.split p20_sub_576 280279574146 p20_sub_579

private noncomputable def p20_ent_581 : DagTree :=
  DagTree.entry 1097605212 208340570115 279248437408 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714076, opp0 := 208340635651, next0 := 279315611808, footprint := 96, threats := ⟨209379655680, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1164714076, opp0 := 208340635651, next0 := 279315611808, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5392572508, opp0 := 208407678979, next0 := 283610513568, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5392572508, opp0 := 208407678979, next0 := 283610513568, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714076, opp0 := 212635537411, next0 := 283610513568, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1164714076, opp0 := 212635537411, next0 := 283610513568, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_582 : DagTree :=
  DagTree.entry 1110716492 208323264515 279244243088 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p20_sub_583 : DagTree := DagTree.split p20_ent_581 280346042620 p20_ent_582

private noncomputable def p20_ent_584 : DagTree :=
  DagTree.entry 1110782036 208323264523 279244308640 [(1, .toTable 3), (3, .toTable 4), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p20_ent_585 : DagTree :=
  DagTree.entry 1114910796 208323264643 279248437520 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_586 : DagTree :=
  DagTree.entry 1114910932 208323330059 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992817876, opp0 := 212618297355, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992817876, opp0 := 212618297355, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_587 : DagTree := DagTree.split p20_ent_585 280363348316 p20_ent_586

private noncomputable def p20_sub_588 : DagTree := DagTree.split p20_ent_584 280355090676 p20_sub_587

private noncomputable def p20_sub_589 : DagTree := DagTree.split p20_sub_583 280354959580 p20_sub_588

private noncomputable def p20_sub_590 : DagTree := DagTree.split p20_sub_580 280337604732 p20_sub_589

noncomputable def p20_chunk_591 : DagTree := p20_sub_590

noncomputable def p20_node_592 : DagTree := DagTree.split p20_chunk_573 280277936301 p20_chunk_591

noncomputable def p20_node_593 : DagTree := DagTree.split p20_node_555 280109721281 p20_node_592

noncomputable def p20_node_594 : DagTree := DagTree.split p20_node_518 280036204794 p20_node_593

noncomputable def p20_node_595 : DagTree := DagTree.split p20_node_445 279901914062 p20_node_594

noncomputable def p20_node_596 : DagTree := DagTree.split p20_node_296 279507660236 p20_node_595

private noncomputable def p20_ent_597 : DagTree :=
  DagTree.entry 1114976340 208323264651 279248503072 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992883284, opp0 := 212618231947, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992883284, opp0 := 212618231947, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_598 : DagTree :=
  DagTree.entry 1093459980 208407629827 279311351888 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_599 : DagTree := DagTree.split p20_ent_597 280363479412 p20_ent_598

private noncomputable def p20_ent_600 : DagTree :=
  DagTree.entry 1127489624 208373551111 279311302816 [(4, .toTable 1)]

private noncomputable def p20_ent_601 : DagTree :=
  DagTree.entry 1177835008 208323224000 279311321089 []

private noncomputable def p20_sub_602 : DagTree := DagTree.split p20_ent_600 280438792440 p20_ent_601

private noncomputable def p20_sub_603 : DagTree := DagTree.split p20_sub_599 280404811868 p20_sub_602

private noncomputable def p20_ent_604 : DagTree :=
  DagTree.entry 1177890900 208327458827 279315611808 [(4, .toTable 5)]

private noncomputable def p20_ent_605 : DagTree :=
  DagTree.entry 1127489752 208507768839 279445520672 [(1, .toTable 2)]

private noncomputable def p20_sub_606 : DagTree := DagTree.split p20_ent_604 280493502708 p20_ent_605

private noncomputable def p20_ent_607 : DagTree :=
  DagTree.entry 1127506136 208507769095 279445537312 []

private noncomputable def p20_ent_608 : DagTree :=
  DagTree.entry 1127506242 208507801729 279445570052 []

private noncomputable def p20_sub_609 : DagTree := DagTree.split p20_ent_607 280573043448 p20_ent_608

private noncomputable def p20_sub_610 : DagTree := DagTree.split p20_sub_606 280573010424 p20_sub_609

private noncomputable def p20_sub_611 : DagTree := DagTree.split p20_sub_603 280489156097 p20_sub_610

noncomputable def p20_chunk_612 : DagTree := p20_sub_611

private noncomputable def p20_ent_613 : DagTree :=
  DagTree.entry 1131700288 208507768961 279449731330 [(2, .toMirror 4)]

private noncomputable def p20_ent_614 : DagTree :=
  DagTree.entry 1182085188 208457482371 279449829640 [(0, .toTable 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5477052484, opp0 := 208725917827, next0 := 284013232392, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5477052484, opp0 := 208725917827, next0 := 284013232392, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_sub_615 : DagTree := DagTree.split p20_ent_613 280581431618 p20_ent_614

private noncomputable def p20_ent_616 : DagTree :=
  DagTree.entry 1244931607 208394523080 279449716768 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276122838551, opp0 := 208662958536, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276122838551, opp0 := 208662958536, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_617 : DagTree :=
  DagTree.entry 1245012503 208394555848 279449830432 [(1, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_618 : DagTree := DagTree.split p20_ent_616 280694648375 p20_ent_617

private noncomputable def p20_sub_619 : DagTree := DagTree.split p20_sub_615 280631914828 p20_sub_618

private noncomputable def p20_ent_620 : DagTree :=
  DagTree.entry 1131765828 208776237059 279718264968 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9721700420, opp0 := 213071204355, next0 := 292603166856, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9721700420, opp0 := 213071204355, next0 := 292603166856, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_621 : DagTree :=
  DagTree.entry 1131765844 208776237067 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9721700436, opp0 := 213071204363, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9721700436, opp0 := 213071204363, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_622 : DagTree := DagTree.split p20_ent_620 280850030796 p20_ent_621

private noncomputable def p20_ent_623 : DagTree :=
  DagTree.entry 1131765848 208776237063 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9721700440, opp0 := 213071204359, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9721700440, opp0 := 213071204359, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_624 : DagTree :=
  DagTree.entry 1131765852 208776237443 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9721700444, opp0 := 213071204739, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9721700444, opp0 := 213071204739, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_625 : DagTree :=
  DagTree.entry 1131766080 208776237185 279718265346 [(1, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9721700672, opp0 := 213071204481, next0 := 292603167234, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9721700672, opp0 := 213071204481, next0 := 292603167234, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_626 : DagTree := DagTree.split p20_ent_624 280850031228 p20_ent_625

private noncomputable def p20_sub_627 : DagTree := DagTree.split p20_ent_623 280850030840 p20_sub_626

private noncomputable def p20_sub_628 : DagTree := DagTree.split p20_sub_622 280850030836 p20_sub_627

private noncomputable def p20_sub_629 : DagTree := DagTree.split p20_sub_619 280694842935 p20_sub_628

noncomputable def p20_chunk_630 : DagTree := p20_sub_629

noncomputable def p20_node_631 : DagTree := DagTree.split p20_chunk_612 280573076294 p20_chunk_630

private noncomputable def p20_ent_632 : DagTree :=
  DagTree.entry 1131766082 208776237697 279718265860 []

private noncomputable def p20_ent_633 : DagTree :=
  DagTree.entry 1244930438 208658763841 279713956360 []

private noncomputable def p20_sub_634 : DagTree := DagTree.split p20_ent_632 280850031942 p20_ent_633

private noncomputable def p20_ent_635 : DagTree :=
  DagTree.entry 1245013527 208662991304 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9834948119, opp0 := 212957958600, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9834948119, opp0 := 212957958600, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_636 : DagTree :=
  DagTree.entry 1249207438 208658797393 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9839142030, opp0 := 212953764689, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9839142030, opp0 := 212953764689, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_637 : DagTree := DagTree.split p20_ent_635 280963280439 p20_ent_636

private noncomputable def p20_sub_638 : DagTree := DagTree.split p20_sub_634 280958886798 p20_sub_637

private noncomputable def p20_ent_639 : DagTree :=
  DagTree.entry 1361862732 208541847555 279713972368 []

private noncomputable def p20_ent_640 : DagTree :=
  DagTree.entry 1395941400 208507768839 279713972320 [(2, .toTable 1)]

private noncomputable def p20_sub_641 : DagTree := DagTree.split p20_ent_639 281075835100 p20_ent_640

private noncomputable def p20_ent_642 : DagTree :=
  DagTree.entry 1395941464 208507801607 279714005152 []

private noncomputable def p20_ent_643 : DagTree :=
  DagTree.entry 1400136000 208507867265 279718265346 [(1, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990070592, opp0 := 212802834561, next0 := 292603167234, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9990070592, opp0 := 212802834561, next0 := 292603167234, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_644 : DagTree :=
  DagTree.entry 1400136002 208507867777 279718265860 []

private noncomputable def p20_sub_645 : DagTree := DagTree.split p20_ent_643 281118401346 p20_ent_644

private noncomputable def p20_sub_646 : DagTree := DagTree.split p20_ent_642 281109946616 p20_sub_645

private noncomputable def p20_sub_647 : DagTree := DagTree.split p20_sub_641 281109913720 p20_sub_646

private noncomputable def p20_sub_648 : DagTree := DagTree.split p20_sub_638 280967474350 p20_sub_647

noncomputable def p20_chunk_649 : DagTree := p20_sub_648

private noncomputable def p20_ent_650 : DagTree :=
  DagTree.entry 1400201280 208507801985 279718265346 [(0, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990135872, opp0 := 212802769281, next0 := 292603167234, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9990135872, opp0 := 212802769281, next0 := 292603167234, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_651 : DagTree :=
  DagTree.entry 1400201792 208507801987 279718265860 [(1, .toTable 0)]

private noncomputable def p20_sub_652 : DagTree := DagTree.split p20_ent_650 281118466626 p20_ent_651

private noncomputable def p20_ent_653 : DagTree :=
  DagTree.entry 1400201796 208507803011 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990136388, opp0 := 212802770307, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9990136388, opp0 := 212802770307, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_654 : DagTree :=
  DagTree.entry 1400201812 208507803019 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9990136404, opp0 := 212802770315, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 9990136404, opp0 := 212802770315, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_655 : DagTree := DagTree.split p20_ent_653 281118468684 p20_ent_654

private noncomputable def p20_sub_656 : DagTree := DagTree.split p20_sub_652 281118467652 p20_sub_655

private noncomputable def p20_ent_657 : DagTree :=
  DagTree.entry 1415320726 208492561225 279718144032 [(2, .toTable 5)]

private noncomputable def p20_ent_658 : DagTree :=
  DagTree.entry 1513383447 208394621384 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10103318039, opp0 := 212689588680, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10103318039, opp0 := 212689588680, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_659 : DagTree := DagTree.split p20_ent_657 281133464758 p20_ent_658

private noncomputable def p20_ent_660 : DagTree :=
  DagTree.entry 1513447959 208394556872 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10103382551, opp0 := 212689524168, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10103382551, opp0 := 212689524168, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_661 : DagTree :=
  DagTree.entry 2148820035 207232701312 279191783428 [(0, .toTable 0), (2, .toTable 5), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 24))), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p20_ent_662 : DagTree :=
  DagTree.entry 2148820043 207232701316 279191783440 [(0, .toTable 2), (2, .toTable 5), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 24))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p20_sub_663 : DagTree := DagTree.split p20_ent_661 281340603463 p20_ent_662

private noncomputable def p20_sub_664 : DagTree := DagTree.split p20_ent_660 281231714871 p20_sub_663

private noncomputable def p20_sub_665 : DagTree := DagTree.split p20_sub_659 281231650359 p20_sub_664

private noncomputable def p20_sub_666 : DagTree := DagTree.split p20_sub_656 281118468724 p20_sub_665

noncomputable def p20_chunk_667 : DagTree := p20_sub_666

noncomputable def p20_node_668 : DagTree := DagTree.split p20_chunk_649 281118401862 p20_chunk_667

noncomputable def p20_node_669 : DagTree := DagTree.split p20_node_631 280850031426 p20_node_668

private noncomputable def p20_ent_670 : DagTree :=
  DagTree.entry 2148820046 207232701313 279191783440 [(0, .toTable 2)]

private noncomputable def p20_ent_671 : DagTree :=
  DagTree.entry 2148852811 207232701332 279191816224 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165630027, opp0 := 207232766868, next0 := 279208658976, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165630027, opp0 := 207232766868, next0 := 279208658976, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_672 : DagTree := DagTree.split p20_ent_670 281340603486 p20_ent_671

private noncomputable def p20_ent_673 : DagTree :=
  DagTree.entry 2148852814 207232701329 279191816224 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165630030, opp0 := 207232766865, next0 := 279208658976, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165630030, opp0 := 207232766865, next0 := 279208658976, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_674 : DagTree :=
  DagTree.entry 2148852822 207232701321 279191816224 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165630038, opp0 := 207232766857, next0 := 279208658976, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165630038, opp0 := 207232766857, next0 := 279208658976, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_675 : DagTree := DagTree.split p20_ent_673 281340669038 p20_ent_674

private noncomputable def p20_sub_676 : DagTree := DagTree.split p20_sub_672 281340669035 p20_sub_675

private noncomputable def p20_ent_677 : DagTree :=
  DagTree.entry 2148820039 207234798464 279193880584 [(0, .toTable 2)]

private noncomputable def p20_ent_678 : DagTree :=
  DagTree.entry 2148820059 207234798468 279193880608 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 207251575684, next0 := 283505625120, footprint := 72, threats := ⟨206159216640, 266240, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 207251575684, next0 := 283505625120, footprint := 55, threats := ⟨3271569603, 7989215, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p20_sub_679 : DagTree := DagTree.split p20_ent_677 281342700623 p20_ent_678

private noncomputable def p20_ent_680 : DagTree :=
  DagTree.entry 2148852807 207234798472 279193913360 [(2, .toTable 0)]

private noncomputable def p20_ent_681 : DagTree :=
  DagTree.entry 2148852823 207234864008 279193978912 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820119, opp0 := 207239058312, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6443820119, opp0 := 207239058312, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047127, opp0 := 211529831304, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047127, opp0 := 211529831304, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_682 : DagTree :=
  DagTree.entry 2150917198 207232734081 279193913360 [(0, .toTable 6)]

private noncomputable def p20_sub_683 : DagTree := DagTree.split p20_ent_681 281342831735 p20_ent_682

private noncomputable def p20_sub_684 : DagTree := DagTree.split p20_ent_680 281342766167 p20_sub_683

private noncomputable def p20_sub_685 : DagTree := DagTree.split p20_sub_679 281342700667 p20_sub_684

private noncomputable def p20_sub_686 : DagTree := DagTree.split p20_sub_676 281340669046 p20_sub_685

noncomputable def p20_chunk_687 : DagTree := p20_sub_686

private noncomputable def p20_ent_688 : DagTree :=
  DagTree.entry 2150982742 207232734089 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167759958, opp0 := 207236928393, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2167759958, opp0 := 207236928393, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_689 : DagTree :=
  DagTree.entry 2148852827 207238992772 279198107680 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820123, opp0 := 207239058308, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6443820123, opp0 := 207239058308, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_690 : DagTree := DagTree.split p20_ent_688 281344961654 p20_ent_689

private noncomputable def p20_ent_691 : DagTree :=
  DagTree.entry 2152554817 207235355264 279198172162 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p20_ent_692 : DagTree :=
  DagTree.entry 2152575116 207235334467 279198171664 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169352332, opp0 := 207235334483, next0 := 279214948896, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2169352332, opp0 := 207235334483, next0 := 279214948896, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152575132, opp0 := 211530301763, next0 := 283493138976, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2152575132, opp0 := 211530301763, next0 := 283493138976, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_693 : DagTree := DagTree.split p20_ent_691 281350726979 p20_ent_692

private noncomputable def p20_sub_694 : DagTree := DagTree.split p20_sub_690 281346960507 p20_sub_693

private noncomputable def p20_ent_695 : DagTree :=
  DagTree.entry 2152576140 207235334979 279198173200 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169353356, opp0 := 207235334995, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2169353356, opp0 := 207235334995, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_696 : DagTree :=
  DagTree.entry 2153014363 207234831236 279198107680 [(2, .toTable 5)]

private noncomputable def p20_sub_697 : DagTree := DagTree.split p20_ent_695 281350749340 p20_ent_696

private noncomputable def p20_ent_698 : DagTree :=
  DagTree.entry 2155159630 207249526913 279214948624 []

private noncomputable def p20_ent_699 : DagTree :=
  DagTree.entry 2155184320 207249502208 279214948609 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p20_ent_700 : DagTree :=
  DagTree.entry 2155184322 207249502209 279214948612 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p20_sub_701 : DagTree := DagTree.split p20_ent_699 281370132929 p20_ent_700

private noncomputable def p20_sub_702 : DagTree := DagTree.split p20_ent_698 281370108254 p20_sub_701

private noncomputable def p20_sub_703 : DagTree := DagTree.split p20_sub_697 281351122043 p20_sub_702

private noncomputable def p20_sub_704 : DagTree := DagTree.split p20_sub_694 281350746780 p20_sub_703

noncomputable def p20_chunk_705 : DagTree := p20_sub_704

noncomputable def p20_node_706 : DagTree := DagTree.split p20_chunk_687 281344830558 p20_chunk_705

private noncomputable def p20_ent_707 : DagTree :=
  DagTree.entry 2167726146 207270514689 279248502916 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_708 : DagTree :=
  DagTree.entry 2167726154 207270514693 279248502928 [(0, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_709 : DagTree := DagTree.split p20_ent_707 281416229062 p20_ent_708

private noncomputable def p20_ent_710 : DagTree :=
  DagTree.entry 2167726402 207270514817 279248503300 []

private noncomputable def p20_ent_711 : DagTree :=
  DagTree.entry 2169872705 207268368514 279248503300 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236981569, opp0 := 211563335810, next0 := 283610579460, footprint := 65, threats := ⟨206158430211, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2236981569, opp0 := 211563335810, next0 := 283610579460, footprint := 62, threats := ⟨3272356032, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_712 : DagTree := DagTree.split p20_ent_710 281416229702 p20_ent_711

private noncomputable def p20_sub_713 : DagTree := DagTree.split p20_sub_709 281416229082 p20_sub_712

private noncomputable def p20_ent_714 : DagTree :=
  DagTree.entry 2184454723 207249494400 279244211204 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 4), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_ent_715 : DagTree :=
  DagTree.entry 2184454727 207249495424 279244212232 [(0, .toTable 0)]

private noncomputable def p20_sub_716 : DagTree := DagTree.split p20_ent_714 281428665927 p20_ent_715

private noncomputable def p20_ent_717 : DagTree :=
  DagTree.entry 2184454743 207249495432 279244212256 [(2, .toTable 4), (3, .toTable 2), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p20_ent_718 : DagTree :=
  DagTree.entry 2184455765 207249494410 279244212256 [(2, .toTable 3)]

private noncomputable def p20_ent_719 : DagTree :=
  DagTree.entry 2184487491 207249494404 279244243976 []

private noncomputable def p20_sub_720 : DagTree := DagTree.split p20_ent_718 281428668021 p20_ent_719

private noncomputable def p20_sub_721 : DagTree := DagTree.split p20_ent_717 281428666999 p20_sub_720

private noncomputable def p20_sub_722 : DagTree := DagTree.split p20_sub_716 281428666959 p20_sub_721

private noncomputable def p20_sub_723 : DagTree := DagTree.split p20_sub_713 281418376005 p20_sub_722

noncomputable def p20_chunk_724 : DagTree := p20_sub_723

private noncomputable def p20_ent_725 : DagTree :=
  DagTree.entry 2184487493 207249494402 279244243976 []

private noncomputable def p20_ent_726 : DagTree :=
  DagTree.entry 2184454727 207253688704 279248405512 [(0, .toTable 0)]

private noncomputable def p20_sub_727 : DagTree := DagTree.split p20_ent_725 281428731469 p20_ent_726

private noncomputable def p20_ent_728 : DagTree :=
  DagTree.entry 2184454743 207253688712 279248405536 [(1, .toTable 2), (2, .toTable 4), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_729 : DagTree :=
  DagTree.entry 2184487511 207253689736 279248439328 [(2, .toTable 5), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p20_sub_730 : DagTree := DagTree.split p20_ent_728 281432860279 p20_ent_729

private noncomputable def p20_sub_731 : DagTree := DagTree.split p20_sub_727 281432860239 p20_sub_730

private noncomputable def p20_ent_732 : DagTree :=
  DagTree.entry 2188650069 207249527178 279248439328 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255758933, opp0 := 207249592714, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2255758933, opp0 := 207249592714, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_733 : DagTree :=
  DagTree.entry 2188673242 207249567749 279248503072 []

private noncomputable def p20_sub_734 : DagTree := DagTree.split p20_ent_732 281437089397 p20_ent_733

private noncomputable def p20_ent_735 : DagTree :=
  DagTree.entry 2188714070 207249526921 279248503072 []

private noncomputable def p20_ent_736 : DagTree :=
  DagTree.entry 2199158979 207234887680 279244308740 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p20_ent_737 : DagTree :=
  DagTree.entry 2199158989 207234887682 279244308752 [(0, .toTable 4), (1, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_sub_738 : DagTree := DagTree.split p20_ent_736 281443467719 p20_ent_737

private noncomputable def p20_sub_739 : DagTree := DagTree.split p20_ent_735 281437217142 p20_sub_738

private noncomputable def p20_sub_740 : DagTree := DagTree.split p20_sub_734 281437176314 p20_sub_739

private noncomputable def p20_sub_741 : DagTree := DagTree.split p20_sub_731 281432926839 p20_sub_740

noncomputable def p20_chunk_742 : DagTree := p20_sub_741

noncomputable def p20_node_743 : DagTree := DagTree.split p20_chunk_724 281428731467 p20_chunk_742

noncomputable def p20_node_744 : DagTree := DagTree.split p20_node_706 281370132934 p20_node_743

noncomputable def p20_node_745 : DagTree := DagTree.split p20_node_669 281340603483 p20_node_744

private noncomputable def p20_ent_746 : DagTree :=
  DagTree.entry 2199158983 207234887936 279244309000 [(0, .toTable 1)]

private noncomputable def p20_ent_747 : DagTree :=
  DagTree.entry 2199159235 207234887684 279244309000 []

private noncomputable def p20_sub_748 : DagTree := DagTree.split p20_ent_746 281443467983 p20_ent_747

private noncomputable def p20_ent_749 : DagTree :=
  DagTree.entry 2199159253 207234887690 279244309024 []

private noncomputable def p20_ent_750 : DagTree :=
  DagTree.entry 2199159495 207234887944 279244309520 [(1, .toTable 3)]

private noncomputable def p20_sub_751 : DagTree := DagTree.split p20_ent_749 281443468277 p20_ent_750

private noncomputable def p20_sub_752 : DagTree := DagTree.split p20_sub_748 281443468235 p20_sub_751

private noncomputable def p20_ent_753 : DagTree :=
  DagTree.entry 2199159501 207234887938 279244309520 [(1, .toTable 3)]

private noncomputable def p20_ent_754 : DagTree :=
  DagTree.entry 2199158983 207239081984 279248503048 [(0, .toTable 0)]

private noncomputable def p20_sub_755 : DagTree := DagTree.split p20_ent_753 281443469021 p20_ent_754

private noncomputable def p20_ent_756 : DagTree :=
  DagTree.entry 2199158999 207239081992 279248503072 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_757 : DagTree :=
  DagTree.entry 2199159005 207239081986 279248503072 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_sub_758 : DagTree := DagTree.split p20_ent_756 281447662071 p20_ent_757

private noncomputable def p20_sub_759 : DagTree := DagTree.split p20_sub_755 281447662031 p20_sub_758

private noncomputable def p20_sub_760 : DagTree := DagTree.split p20_sub_752 281443469015 p20_sub_759

noncomputable def p20_chunk_761 : DagTree := p20_sub_760

private noncomputable def p20_ent_762 : DagTree :=
  DagTree.entry 2199159511 207239082248 279248503840 [(1, .toTable 5)]

private noncomputable def p20_ent_763 : DagTree :=
  DagTree.entry 2199159517 207239082242 279248503840 [(1, .toTable 5)]

private noncomputable def p20_sub_764 : DagTree := DagTree.split p20_ent_762 281447663351 p20_ent_763

private noncomputable def p20_ent_765 : DagTree :=
  DagTree.entry 2201298496 207236944256 279248504833 []

private noncomputable def p20_ent_766 : DagTree :=
  DagTree.entry 2201314368 207236928384 279248504833 []

private noncomputable def p20_sub_767 : DagTree := DagTree.split p20_ent_765 281449803329 p20_ent_766

private noncomputable def p20_sub_768 : DagTree := DagTree.split p20_sub_764 281447663357 p20_sub_767

private noncomputable def p20_ent_769 : DagTree :=
  DagTree.entry 2203353799 207234888968 279248504848 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2270462663, opp0 := 207234888984, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2270462663, opp0 := 207234888984, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_ent_770 : DagTree :=
  DagTree.entry 2203353805 207234888962 279248504848 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2270462669, opp0 := 207234888978, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2270462669, opp0 := 207234888978, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_771 : DagTree := DagTree.split p20_ent_769 281451858647 p20_ent_770

private noncomputable def p20_ent_772 : DagTree :=
  DagTree.entry 2203926610 207234314381 279248503072 [(4, .toTable 5), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p20_ent_773 : DagTree :=
  DagTree.entry 2182369498 207318687749 279311319328 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_774 : DagTree :=
  DagTree.entry 2182369730 207318687745 279311319556 []

private noncomputable def p20_sub_775 : DagTree := DagTree.split p20_ent_773 281493688826 p20_ent_774

private noncomputable def p20_sub_776 : DagTree := DagTree.split p20_ent_772 281452429682 p20_sub_775

private noncomputable def p20_sub_777 : DagTree := DagTree.split p20_sub_771 281451858653 p20_sub_776

private noncomputable def p20_sub_778 : DagTree := DagTree.split p20_sub_768 281449819201 p20_sub_777

noncomputable def p20_chunk_779 : DagTree := p20_sub_778

noncomputable def p20_node_780 : DagTree := DagTree.split p20_chunk_761 281447662077 p20_chunk_779

private noncomputable def p20_ent_781 : DagTree :=
  DagTree.entry 2182402254 207318688017 279311352352 [(2, .toTable 5), (3, .toTable 5), (4, .toTable 3), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_782 : DagTree :=
  DagTree.entry 2182402262 207318688009 279311352352 [(2, .toTable 3), (3, .toTable 5), (4, .toTable 3), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_sub_783 : DagTree := DagTree.split p20_ent_781 281493754606 p20_ent_782

private noncomputable def p20_ent_784 : DagTree :=
  DagTree.entry 2182402266 207318688005 279311352352 [(2, .toTable 3), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_785 : DagTree :=
  DagTree.entry 2182402754 207318688001 279311352836 [(1, .toTable 4)]

private noncomputable def p20_sub_786 : DagTree := DagTree.split p20_ent_784 281493754618 p20_ent_785

private noncomputable def p20_sub_787 : DagTree := DagTree.split p20_sub_783 281493754614 p20_sub_786

private noncomputable def p20_ent_788 : DagTree :=
  DagTree.entry 2182402758 207318689025 279311353864 [(0, .toTable 0), (2, .toTable 0), (3, .toTable 5), (4, .toTable 3), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_ent_789 : DagTree :=
  DagTree.entry 2182402774 207318689033 279311353888 [(2, .toTable 3), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_790 : DagTree := DagTree.split p20_ent_788 281493756622 p20_ent_789

private noncomputable def p20_ent_791 : DagTree :=
  DagTree.entry 2182402766 207318754561 279311419408 [(0, .toTable 3)]

private noncomputable def p20_ent_792 : DagTree :=
  DagTree.entry 2182369754 207322882053 279315513888 [(1, .toTable 2)]

private noncomputable def p20_ent_793 : DagTree :=
  DagTree.entry 2182402522 207322882565 279315547168 [(1, .toTable 5)]

private noncomputable def p20_sub_794 : DagTree := DagTree.split p20_ent_792 281497883642 p20_ent_793

private noncomputable def p20_sub_795 : DagTree := DagTree.split p20_ent_791 281493822174 p20_sub_794

private noncomputable def p20_sub_796 : DagTree := DagTree.split p20_sub_790 281493756662 p20_sub_795

private noncomputable def p20_sub_797 : DagTree := DagTree.split p20_sub_787 281493755590 p20_sub_796

noncomputable def p20_chunk_798 : DagTree := p20_sub_797

private noncomputable def p20_ent_799 : DagTree :=
  DagTree.entry 2186596442 207318687877 279315546400 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_800 : DagTree :=
  DagTree.entry 2186596566 207318753545 279315612192 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531158, opp0 := 211613720841, next0 := 292200514080, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531158, opp0 := 211613720841, next0 := 292200514080, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_801 : DagTree := DagTree.split p20_ent_799 281502142842 p20_ent_800

private noncomputable def p20_ent_802 : DagTree :=
  DagTree.entry 2186596570 207318753541 279315612192 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 211613720837, next0 := 292200514080, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531162, opp0 := 211613720837, next0 := 292200514080, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_803 : DagTree :=
  DagTree.entry 2186597070 207318754577 279315613728 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531662, opp0 := 211613721873, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531662, opp0 := 211613721873, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_804 : DagTree := DagTree.split p20_ent_802 281502208762 p20_ent_803

private noncomputable def p20_sub_805 : DagTree := DagTree.split p20_sub_801 281502208758 p20_sub_804

private noncomputable def p20_ent_806 : DagTree :=
  DagTree.entry 2186597078 207318754569 279315613728 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 211613721865, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 211613721865, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_807 : DagTree :=
  DagTree.entry 2199126476 207301906435 279311294992 []

private noncomputable def p20_sub_808 : DagTree := DagTree.split p20_ent_806 281502210806 p20_ent_807

private noncomputable def p20_ent_809 : DagTree :=
  DagTree.entry 2199159005 207301996546 279311417632 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_810 : DagTree :=
  DagTree.entry 2199159235 207301996544 279311417860 []

private noncomputable def p20_ent_811 : DagTree :=
  DagTree.entry 2199159517 207301996802 279311418400 [(1, .toTable 3)]

private noncomputable def p20_sub_812 : DagTree := DagTree.split p20_ent_810 281510577095 p20_ent_811

private noncomputable def p20_sub_813 : DagTree := DagTree.split p20_ent_809 281510576637 p20_sub_812

private noncomputable def p20_sub_814 : DagTree := DagTree.split p20_sub_808 281510421468 p20_sub_813

private noncomputable def p20_sub_815 : DagTree := DagTree.split p20_sub_805 281502210798 p20_sub_814

noncomputable def p20_chunk_816 : DagTree := p20_sub_815

noncomputable def p20_node_817 : DagTree := DagTree.split p20_chunk_798 281497949690 p20_chunk_816

noncomputable def p20_node_818 : DagTree := DagTree.split p20_node_780 281493689286 p20_node_817

private noncomputable def p20_ent_819 : DagTree :=
  DagTree.entry 2199159255 207306190856 279315612192 []

private noncomputable def p20_ent_820 : DagTree :=
  DagTree.entry 2199159261 207306190850 279315612192 []

private noncomputable def p20_sub_821 : DagTree := DagTree.split p20_ent_819 281514771447 p20_ent_820

private noncomputable def p20_ent_822 : DagTree :=
  DagTree.entry 2199655699 207305573068 279315490848 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p20_ent_823 : DagTree :=
  DagTree.entry 2203353287 207301996800 279315612168 [(0, .toTable 0)]

private noncomputable def p20_sub_824 : DagTree := DagTree.split p20_ent_822 281515146547 p20_ent_823

private noncomputable def p20_sub_825 : DagTree := DagTree.split p20_sub_821 281514771453 p20_sub_824

private noncomputable def p20_ent_826 : DagTree :=
  DagTree.entry 2203353303 207301996808 279315612192 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287895, opp0 := 211596964104, next0 := 292200514080, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10793287895, opp0 := 211596964104, next0 := 292200514080, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_827 : DagTree :=
  DagTree.entry 2203353815 207301997832 279315613728 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288407, opp0 := 211596965128, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10793288407, opp0 := 211596965128, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_828 : DagTree := DagTree.split p20_ent_826 281518965495 p20_ent_827

private noncomputable def p20_ent_829 : DagTree :=
  DagTree.entry 2203353821 207301997826 279315613728 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288413, opp0 := 211596965122, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10793288413, opp0 := 211596965122, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_830 : DagTree :=
  DagTree.entry 2232721856 207268368896 279311352833 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_831 : DagTree :=
  DagTree.entry 2234802177 207266353152 279311417410 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2238996481, opp0 := 211561320448, next0 := 283610579010, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 2238996481, opp0 := 211561320448, next0 := 283610579010, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_832 : DagTree := DagTree.split p20_ent_830 281544074689 p20_ent_831

private noncomputable def p20_sub_833 : DagTree := DagTree.split p20_ent_829 281518967549 p20_sub_832

private noncomputable def p20_sub_834 : DagTree := DagTree.split p20_sub_828 281518967543 p20_sub_833

private noncomputable def p20_sub_835 : DagTree := DagTree.split p20_sub_825 281518965455 p20_sub_834

noncomputable def p20_chunk_836 : DagTree := p20_sub_835

private noncomputable def p20_ent_837 : DagTree :=
  DagTree.entry 2234834946 207266320449 279311417476 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239029250, opp0 := 211561287745, next0 := 283610579076, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2239029250, opp0 := 211561287745, next0 := 283610579076, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_838 : DagTree :=
  DagTree.entry 2234834954 207266320453 279311417488 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239029258, opp0 := 211561287749, next0 := 283610579088, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2239029258, opp0 := 211561287749, next0 := 283610579088, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_839 : DagTree := DagTree.split p20_ent_837 281546252422 p20_ent_838

private noncomputable def p20_ent_840 : DagTree :=
  DagTree.entry 2234802177 207270481920 279315546178 []

private noncomputable def p20_ent_841 : DagTree :=
  DagTree.entry 2234834950 207270514753 279315611784 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2369052678, opp0 := 211565482049, next0 := 283744796808, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2369052678, opp0 := 211565482049, next0 := 283744796808, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_842 : DagTree := DagTree.split p20_ent_840 281550348355 p20_ent_841

private noncomputable def p20_sub_843 : DagTree := DagTree.split p20_sub_839 281546252442 p20_sub_842

private noncomputable def p20_ent_844 : DagTree :=
  DagTree.entry 2234834966 207270514761 279315611808 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2369052694, opp0 := 211565482057, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2369052694, opp0 := 211565482057, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_845 : DagTree :=
  DagTree.entry 2234834970 207270514757 279315611808 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2369052698, opp0 := 211565482053, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2369052698, opp0 := 211565482053, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_846 : DagTree := DagTree.split p20_ent_844 281550446774 p20_ent_845

private noncomputable def p20_ent_847 : DagTree :=
  DagTree.entry 2234835018 207270514709 279315611808 []

private noncomputable def p20_ent_848 : DagTree :=
  DagTree.entry 2251563587 207249527168 279311352836 []

private noncomputable def p20_ent_849 : DagTree :=
  DagTree.entry 2251563607 207249528200 279311353888 []

private noncomputable def p20_sub_850 : DagTree := DagTree.split p20_ent_848 281562916423 p20_ent_849

private noncomputable def p20_sub_851 : DagTree := DagTree.split p20_ent_847 281550446826 p20_sub_850

private noncomputable def p20_sub_852 : DagTree := DagTree.split p20_sub_846 281550446778 p20_sub_851

private noncomputable def p20_sub_853 : DagTree := DagTree.split p20_sub_843 281550446734 p20_sub_852

noncomputable def p20_chunk_854 : DagTree := p20_sub_853

noncomputable def p20_node_855 : DagTree := DagTree.split p20_chunk_836 281546219587 p20_chunk_854

private noncomputable def p20_ent_856 : DagTree :=
  DagTree.entry 2251563607 207253721480 279315547168 []

private noncomputable def p20_ent_857 : DagTree :=
  DagTree.entry 2251608088 207253676039 279315546208 []

private noncomputable def p20_sub_858 : DagTree := DagTree.split p20_ent_856 281567110775 p20_ent_857

private noncomputable def p20_ent_859 : DagTree :=
  DagTree.entry 2266267853 207234887698 279311417632 [(4, .toTable 5)]

private noncomputable def p20_ent_860 : DagTree :=
  DagTree.entry 2182369754 207452905477 279445537312 [(1, .toTable 2)]

private noncomputable def p20_sub_861 : DagTree := DagTree.split p20_ent_859 281577685485 p20_ent_860

private noncomputable def p20_sub_862 : DagTree := DagTree.split p20_sub_858 281567154296 p20_sub_861

private noncomputable def p20_ent_863 : DagTree :=
  DagTree.entry 2182402522 207452905989 279445570592 []

private noncomputable def p20_ent_864 : DagTree :=
  DagTree.entry 2186596558 207452905745 279449764384 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_865 : DagTree := DagTree.split p20_ent_863 281627973114 p20_ent_864

private noncomputable def p20_ent_866 : DagTree :=
  DagTree.entry 2186596566 207452905737 279449764384 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_867 : DagTree :=
  DagTree.entry 2186596570 207452905733 279449764384 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_868 : DagTree :=
  DagTree.entry 2186597062 207452906753 279449765896 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_869 : DagTree := DagTree.split p20_ent_867 281636360954 p20_ent_868

private noncomputable def p20_sub_870 : DagTree := DagTree.split p20_ent_866 281636360950 p20_sub_869

private noncomputable def p20_sub_871 : DagTree := DagTree.split p20_sub_865 281636360942 p20_sub_870

private noncomputable def p20_sub_872 : DagTree := DagTree.split p20_sub_862 281627907066 p20_sub_871

noncomputable def p20_chunk_873 : DagTree := p20_sub_872

private noncomputable def p20_ent_874 : DagTree :=
  DagTree.entry 2186597078 207452906761 279449765920 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_875 : DagTree :=
  DagTree.entry 2186565326 207453004033 279449831440 [(0, .toTable 4)]

private noncomputable def p20_sub_876 : DagTree := DagTree.split p20_ent_874 281636362998 p20_ent_875

private noncomputable def p20_ent_877 : DagTree :=
  DagTree.entry 2186597070 207452972289 279449831440 [(0, .toTable 4)]

private noncomputable def p20_ent_878 : DagTree :=
  DagTree.entry 2186630850 207452938497 279449831428 [(4, .toTable 0)]

private noncomputable def p20_sub_879 : DagTree := DagTree.split p20_ent_877 281636428510 p20_ent_878

private noncomputable def p20_sub_880 : DagTree := DagTree.split p20_sub_876 281636396766 p20_sub_879

private noncomputable def p20_ent_881 : DagTree :=
  DagTree.entry 2199159261 207436214274 279445635616 []

private noncomputable def p20_ent_882 : DagTree :=
  DagTree.entry 2203329984 207436124673 279449716738 [(0, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_883 : DagTree := DagTree.split p20_ent_881 281644794877 p20_ent_882

private noncomputable def p20_ent_884 : DagTree :=
  DagTree.entry 2203329988 207436124675 279449716744 []

private noncomputable def p20_ent_885 : DagTree :=
  DagTree.entry 2203353815 207436214536 279449830432 [(1, .toTable 4)]

private noncomputable def p20_ent_886 : DagTree :=
  DagTree.entry 2234802179 207400570880 279445635140 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_887 : DagTree := DagTree.split p20_ent_885 281653184247 p20_ent_886

private noncomputable def p20_sub_888 : DagTree := DagTree.split p20_ent_884 281653046732 p20_sub_887

private noncomputable def p20_sub_889 : DagTree := DagTree.split p20_sub_883 281653046722 p20_sub_888

private noncomputable def p20_sub_890 : DagTree := DagTree.split p20_sub_880 281636462278 p20_sub_889

noncomputable def p20_chunk_891 : DagTree := p20_sub_890

noncomputable def p20_node_892 : DagTree := DagTree.split p20_chunk_873 281636362958 p20_chunk_891

noncomputable def p20_node_893 : DagTree := DagTree.split p20_node_855 281562917495 p20_node_892

noncomputable def p20_node_894 : DagTree := DagTree.split p20_node_818 281510577917 p20_node_893

noncomputable def p20_node_895 : DagTree := DagTree.split p20_node_745 281443467741 p20_node_894

private noncomputable def p20_ent_896 : DagTree :=
  DagTree.entry 2234802187 207400570884 279445635152 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_897 : DagTree :=
  DagTree.entry 2283542286 207351709905 279445514272 []

private noncomputable def p20_sub_898 : DagTree := DagTree.split p20_ent_896 281680437339 p20_ent_897

private noncomputable def p20_ent_899 : DagTree :=
  DagTree.entry 2283542298 207351709893 279445514272 []

private noncomputable def p20_ent_900 : DagTree :=
  DagTree.entry 2283537870 207355904529 279449704480 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6578505166, opp0 := 207624339985, next0 := 284013107232, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6578505166, opp0 := 207624339985, next0 := 284013107232, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283541966, opp0 := 211650871825, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2283541966, opp0 := 211650871825, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_901 : DagTree := DagTree.split p20_ent_899 281729056570 p20_ent_900

private noncomputable def p20_sub_902 : DagTree := DagTree.split p20_sub_898 281729056558 p20_sub_901

private noncomputable def p20_ent_903 : DagTree :=
  DagTree.entry 2283538254 207355904145 279449704480 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6578505550, opp0 := 207624339601, next0 := 284013107232, footprint := 68, threats := ⟨206158442496, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6578505550, opp0 := 207624339601, next0 := 284013107232, footprint := 59, threats := ⟨3272343747, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283542350, opp0 := 211650871441, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2283542350, opp0 := 211650871441, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_904 : DagTree :=
  DagTree.entry 2283618523 207355949060 279449829664 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6578585819, opp0 := 207624384516, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 6578585819, opp0 := 207624384516, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618779, opp0 := 211650916356, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2283618779, opp0 := 211650916356, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p20_sub_905 : DagTree := DagTree.split p20_ent_903 281733242734 p20_ent_904

private noncomputable def p20_ent_906 : DagTree :=
  DagTree.entry 2283651290 207355916293 279449829664 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6578618586, opp0 := 207624351749, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 6578618586, opp0 := 207624351749, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651546, opp0 := 211650883589, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2283651546, opp0 := 211650883589, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p20_ent_907 : DagTree :=
  DagTree.entry 2287730774 207351709705 279449702560 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_908 : DagTree := DagTree.split p20_ent_906 281733480954 p20_ent_907

private noncomputable def p20_sub_909 : DagTree := DagTree.split p20_sub_905 281733448187 p20_sub_908

private noncomputable def p20_sub_910 : DagTree := DagTree.split p20_sub_902 281733242350 p20_sub_909

noncomputable def p20_chunk_911 : DagTree := p20_sub_910

private noncomputable def p20_ent_912 : DagTree :=
  DagTree.entry 2287731030 207351709833 279449702944 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735126, opp0 := 207620145289, next0 := 279718142496, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287735126, opp0 := 207620145289, next0 := 279718142496, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735126, opp0 := 211646677129, next0 := 283744674336, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287735126, opp0 := 211646677129, next0 := 283744674336, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_913 : DagTree :=
  DagTree.entry 2287732054 207351710345 279449704480 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736150, opp0 := 207620145801, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287736150, opp0 := 207620145801, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736150, opp0 := 211646677641, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287736150, opp0 := 211646677641, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_914 : DagTree := DagTree.split p20_ent_912 281737433974 p20_ent_913

private noncomputable def p20_ent_915 : DagTree :=
  DagTree.entry 2287732506 207351709893 279449704480 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736602, opp0 := 207620145349, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287736602, opp0 := 207620145349, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736602, opp0 := 211646677189, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287736602, opp0 := 211646677189, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_916 : DagTree :=
  DagTree.entry 2287732554 207351709845 279449704480 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736650, opp0 := 207620145301, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287736650, opp0 := 207620145301, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287736650, opp0 := 211646677141, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287736650, opp0 := 211646677141, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_917 : DagTree := DagTree.split p20_ent_915 281737436986 p20_ent_916

private noncomputable def p20_sub_918 : DagTree := DagTree.split p20_sub_914 281737436534 p20_sub_917

private noncomputable def p20_ent_919 : DagTree :=
  DagTree.entry 2287735067 207351718084 279449715232 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287751451, opp0 := 207620153540, next0 := 279718167072, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287751451, opp0 := 207620153540, next0 := 279718167072, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287751451, opp0 := 211646685380, next0 := 283744698912, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287751451, opp0 := 211646685380, next0 := 283744698912, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_920 : DagTree :=
  DagTree.entry 2287736091 207351718596 279449716768 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287752475, opp0 := 207620154052, next0 := 279718168608, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2287752475, opp0 := 207620154052, next0 := 279718168608, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287752475, opp0 := 211646685892, next0 := 283744700448, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2287752475, opp0 := 211646685892, next0 := 283744700448, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_921 : DagTree := DagTree.split p20_ent_919 281737450299 p20_ent_920

private noncomputable def p20_ent_922 : DagTree :=
  DagTree.entry 2316587226 207318720517 279445569824 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p20_ent_923 : DagTree :=
  DagTree.entry 2316620482 207318689025 279445571588 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toMirror 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p20_ent_924 : DagTree :=
  DagTree.entry 2316619994 207322882309 279449764384 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611587290, opp0 := 207591317765, next0 := 284013167136, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6611587290, opp0 := 207591317765, next0 := 284013167136, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194526938, opp0 := 211617849605, next0 := 558622638624, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 277194526938, opp0 := 211617849605, next0 := 558622638624, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_925 : DagTree := DagTree.split p20_ent_923 281762192070 p20_ent_924

private noncomputable def p20_sub_926 : DagTree := DagTree.split p20_ent_922 281762157050 p20_sub_925

private noncomputable def p20_sub_927 : DagTree := DagTree.split p20_sub_921 281737452859 p20_sub_926

private noncomputable def p20_sub_928 : DagTree := DagTree.split p20_sub_918 281737437034 p20_sub_927

noncomputable def p20_chunk_929 : DagTree := p20_sub_928

noncomputable def p20_node_930 : DagTree := DagTree.split p20_chunk_911 281737433334 p20_chunk_929

private noncomputable def p20_ent_931 : DagTree :=
  DagTree.entry 2316620502 207322883337 279449765920 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194527446, opp0 := 211617850633, next0 := 558622640160, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 277194527446, opp0 := 211617850633, next0 := 558622640160, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_932 : DagTree :=
  DagTree.entry 2333361600 207301915137 279445538818 [(2, .toTable 4)]

private noncomputable def p20_sub_933 : DagTree := DagTree.split p20_ent_931 281766386422 p20_ent_932

private noncomputable def p20_ent_934 : DagTree :=
  DagTree.entry 2333393100 207301914883 279445570064 [(0, .toTable 4), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_935 : DagTree :=
  DagTree.entry 2333393116 207301980419 279445635616 [(3, .toTable 4), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_sub_936 : DagTree := DagTree.split p20_ent_934 281778963164 p20_ent_935

private noncomputable def p20_sub_937 : DagTree := DagTree.split p20_sub_933 281778900418 p20_sub_936

private noncomputable def p20_ent_938 : DagTree :=
  DagTree.entry 2333393116 207306109187 279449764384 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_939 : DagTree :=
  DagTree.entry 2337554652 207301915395 279449732128 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_940 : DagTree := DagTree.split p20_ent_938 281783157500 p20_ent_939

private noncomputable def p20_ent_941 : DagTree :=
  DagTree.entry 2337571523 207301996804 279449830408 [(1, .toTable 4)]

private noncomputable def p20_ent_942 : DagTree :=
  DagTree.entry 2337571525 207301996802 279449830408 [(1, .toTable 4)]

private noncomputable def p20_ent_943 : DagTree :=
  DagTree.entry 2337620172 207301947651 279449829904 [(0, .toTable 4), (1, .toTable 1), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p20_sub_944 : DagTree := DagTree.split p20_ent_942 281787401933 p20_ent_943

private noncomputable def p20_sub_945 : DagTree := DagTree.split p20_ent_941 281787401931 p20_sub_944

private noncomputable def p20_sub_946 : DagTree := DagTree.split p20_sub_940 281787286780 p20_sub_945

private noncomputable def p20_sub_947 : DagTree := DagTree.split p20_sub_937 281779028732 p20_sub_946

noncomputable def p20_chunk_948 : DagTree := p20_sub_947

private noncomputable def p20_ent_949 : DagTree :=
  DagTree.entry 2337620188 207301948163 279449830432 [(1, .toTable 4)]

private noncomputable def p20_ent_950 : DagTree :=
  DagTree.entry 2337621196 207301948163 279449831440 []

private noncomputable def p20_sub_951 : DagTree := DagTree.split p20_ent_949 281787450620 p20_ent_950

private noncomputable def p20_ent_952 : DagTree :=
  DagTree.entry 2349610204 207289844483 279449716768 [(2, .toTable 2), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277227517148, opp0 := 207558279939, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 277227517148, opp0 := 207558279939, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_953 : DagTree :=
  DagTree.entry 2349642972 207289860867 279449765920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2618078428, opp0 := 207289926403, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2618078428, opp0 := 207289926403, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2349708508, opp0 := 207558296323, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2349708508, opp0 := 207558296323, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_954 : DagTree := DagTree.split p20_ent_952 281799326972 p20_ent_953

private noncomputable def p20_sub_955 : DagTree := DagTree.split p20_sub_951 281787452636 p20_sub_954

private noncomputable def p20_ent_956 : DagTree :=
  DagTree.entry 2366931393 207268377088 279445570562 [(0, .toTable 5), (1, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p20_ent_957 : DagTree :=
  DagTree.entry 2186597070 207721342209 279718201360 [(0, .toTable 2)]

private noncomputable def p20_sub_958 : DagTree := DagTree.split p20_ent_956 281812501955 p20_ent_957

private noncomputable def p20_ent_959 : DagTree :=
  DagTree.entry 2186630854 207721373953 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776565446, opp0 := 212016341249, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776565446, opp0 := 212016341249, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_960 : DagTree :=
  DagTree.entry 2186662094 207721341201 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596686, opp0 := 212016308497, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776596686, opp0 := 212016308497, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_961 : DagTree :=
  DagTree.entry 2186662102 207721341193 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596694, opp0 := 212016308489, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776596694, opp0 := 212016308489, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_962 : DagTree := DagTree.split p20_ent_960 281904927470 p20_ent_961

private noncomputable def p20_sub_963 : DagTree := DagTree.split p20_ent_959 281904897742 p20_sub_962

private noncomputable def p20_sub_964 : DagTree := DagTree.split p20_sub_958 281904798430 p20_sub_963

private noncomputable def p20_sub_965 : DagTree := DagTree.split p20_sub_955 281799408892 p20_sub_964

noncomputable def p20_chunk_966 : DagTree := p20_sub_965

noncomputable def p20_node_967 : DagTree := DagTree.split p20_chunk_948 281787450076 p20_chunk_966

noncomputable def p20_node_968 : DagTree := DagTree.split p20_node_930 281766384378 p20_node_967

private noncomputable def p20_ent_969 : DagTree :=
  DagTree.entry 2186662106 207721341189 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596698, opp0 := 212016308485, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776596698, opp0 := 212016308485, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_970 : DagTree :=
  DagTree.entry 2186662606 207721342225 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776597198, opp0 := 212016309521, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776597198, opp0 := 212016309521, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_971 : DagTree := DagTree.split p20_ent_969 281904927482 p20_ent_970

private noncomputable def p20_ent_972 : DagTree :=
  DagTree.entry 2186662614 207721342217 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776597206, opp0 := 212016309513, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776597206, opp0 := 212016309513, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_973 : DagTree :=
  DagTree.entry 2188730454 207719272457 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778665046, opp0 := 212014239753, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10778665046, opp0 := 212014239753, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_974 : DagTree := DagTree.split p20_ent_972 281904929526 p20_ent_973

private noncomputable def p20_sub_975 : DagTree := DagTree.split p20_sub_971 281904929518 p20_sub_974

private noncomputable def p20_ent_976 : DagTree :=
  DagTree.entry 2188730458 207719272453 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778665050, opp0 := 212014239749, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10778665050, opp0 := 212014239749, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_977 : DagTree :=
  DagTree.entry 2203329986 207704560129 279718152196 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 5))), (6, .toMirror 6)]

private noncomputable def p20_sub_978 : DagTree := DagTree.split p20_ent_976 281906995450 p20_ent_977

private noncomputable def p20_ent_979 : DagTree :=
  DagTree.entry 2205442126 207702560785 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795376718, opp0 := 211997528081, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795376718, opp0 := 211997528081, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_980 : DagTree :=
  DagTree.entry 2205442134 207702560777 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795376726, opp0 := 211997528073, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795376726, opp0 := 211997528073, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_981 : DagTree :=
  DagTree.entry 2205442138 207702560773 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795376730, opp0 := 211997528069, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795376730, opp0 := 211997528069, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_982 : DagTree := DagTree.split p20_ent_980 281923707126 p20_ent_981

private noncomputable def p20_sub_983 : DagTree := DagTree.split p20_ent_979 281923707118 p20_sub_982

private noncomputable def p20_sub_984 : DagTree := DagTree.split p20_sub_978 281921482182 p20_sub_983

private noncomputable def p20_sub_985 : DagTree := DagTree.split p20_sub_975 281906995446 p20_sub_984

noncomputable def p20_chunk_986 : DagTree := p20_sub_985

private noncomputable def p20_ent_987 : DagTree :=
  DagTree.entry 2205507658 207702495253 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795442250, opp0 := 211997462549, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795442250, opp0 := 211997462549, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_988 : DagTree :=
  DagTree.entry 2205507662 207702495633 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795442254, opp0 := 211997462929, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795442254, opp0 := 211997462929, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_989 : DagTree := DagTree.split p20_ent_987 281923772650 p20_ent_988

private noncomputable def p20_ent_990 : DagTree :=
  DagTree.entry 2205508686 207702496145 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10795443278, opp0 := 211997463441, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10795443278, opp0 := 211997463441, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_991 : DagTree :=
  DagTree.entry 2234802199 207669006344 279714070624 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2238996503, opp0 := 211963973640, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 2238996503, opp0 := 211963973640, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_sub_992 : DagTree := DagTree.split p20_ent_990 281923775598 p20_ent_991

private noncomputable def p20_sub_993 : DagTree := DagTree.split p20_sub_989 281923773038 p20_sub_992

private noncomputable def p20_ent_994 : DagTree :=
  DagTree.entry 2234802203 207669006340 279714070624 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2238996507, opp0 := 211963973636, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 2238996507, opp0 := 211963973636, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p20_ent_995 : DagTree :=
  DagTree.entry 2251563037 207652147202 279713972320 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757341, opp0 := 207652147266, next0 := 279718166688, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2255757341, opp0 := 207652147266, next0 := 279718166688, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p20_sub_996 : DagTree := DagTree.split p20_ent_994 281948872827 p20_ent_995

private noncomputable def p20_ent_997 : DagTree :=
  DagTree.entry 2316686038 207591318793 279718266912 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p20_ent_998 : DagTree :=
  DagTree.entry 2318739099 207589265732 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10908673691, opp0 := 211884233028, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10908673691, opp0 := 211884233028, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_999 : DagTree :=
  DagTree.entry 2318755478 207589249353 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10908690070, opp0 := 211884216649, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10908690070, opp0 := 211884216649, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1000 : DagTree := DagTree.split p20_ent_998 282037006011 p20_ent_999

private noncomputable def p20_sub_1001 : DagTree := DagTree.split p20_ent_997 282034952950 p20_sub_1000

private noncomputable def p20_sub_1002 : DagTree := DagTree.split p20_sub_996 281965535357 p20_sub_1001

private noncomputable def p20_sub_1003 : DagTree := DagTree.split p20_sub_993 281948872823 p20_sub_1002

noncomputable def p20_chunk_1004 : DagTree := p20_sub_1003

noncomputable def p20_node_1005 : DagTree := DagTree.split p20_chunk_986 281923707130 p20_chunk_1004

private noncomputable def p20_ent_1006 : DagTree :=
  DagTree.entry 2322933390 207585071441 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912867982, opp0 := 211880038737, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10912867982, opp0 := 211880038737, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1007 : DagTree :=
  DagTree.entry 2322948110 207585054801 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912882702, opp0 := 211880022097, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10912882702, opp0 := 211880022097, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1008 : DagTree := DagTree.split p20_ent_1006 282041200302 p20_ent_1007

private noncomputable def p20_ent_1009 : DagTree :=
  DagTree.entry 2322948758 207585056073 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912883350, opp0 := 211880023369, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10912883350, opp0 := 211880023369, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1010 : DagTree :=
  DagTree.entry 2322948762 207585056069 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912883354, opp0 := 211880023365, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10912883354, opp0 := 211880023365, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1011 : DagTree := DagTree.split p20_ent_1009 282041215670 p20_ent_1010

private noncomputable def p20_sub_1012 : DagTree := DagTree.split p20_sub_1008 282041213102 p20_sub_1011

private noncomputable def p20_ent_1013 : DagTree :=
  DagTree.entry 2333393116 207570350339 279714005536 [(2, .toTable 1), (3, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_1014 : DagTree :=
  DagTree.entry 2333393628 207570415875 279714071584 [(1, .toTable 3)]

private noncomputable def p20_sub_1015 : DagTree := DagTree.split p20_ent_1013 282047398652 p20_ent_1014

private noncomputable def p20_ent_1016 : DagTree :=
  DagTree.entry 2333459148 207570350355 279714071584 [(1, .toTable 3)]

private noncomputable def p20_ent_1017 : DagTree :=
  DagTree.entry 2333458652 207574544643 279718265376 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_1018 : DagTree :=
  DagTree.entry 2335524046 207572480785 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10925458638, opp0 := 211867448081, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10925458638, opp0 := 211867448081, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1019 : DagTree := DagTree.split p20_ent_1017 282051724028 p20_ent_1018

private noncomputable def p20_sub_1020 : DagTree := DagTree.split p20_ent_1016 282047530732 p20_sub_1019

private noncomputable def p20_sub_1021 : DagTree := DagTree.split p20_sub_1015 282047465212 p20_sub_1020

private noncomputable def p20_sub_1022 : DagTree := DagTree.split p20_sub_1012 282041215674 p20_sub_1021

noncomputable def p20_chunk_1023 : DagTree := p20_sub_1022

private noncomputable def p20_ent_1024 : DagTree :=
  DagTree.entry 2335524058 207572480773 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10925458650, opp0 := 211867448069, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10925458650, opp0 := 211867448069, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1025 : DagTree :=
  DagTree.entry 2335524288 207572480513 279718266882 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10925458880, opp0 := 211867447809, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10925458880, opp0 := 211867447809, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_1026 : DagTree := DagTree.split p20_ent_1024 282053790970 p20_ent_1025

private noncomputable def p20_ent_1027 : DagTree :=
  DagTree.entry 2335555798 207572449033 279718266912 [(6, .toTable 6)]

private noncomputable def p20_ent_1028 : DagTree :=
  DagTree.entry 2335555802 207572449029 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_1029 : DagTree := DagTree.split p20_ent_1027 282053822710 p20_ent_1028

private noncomputable def p20_sub_1030 : DagTree := DagTree.split p20_sub_1026 282053791170 p20_sub_1029

private noncomputable def p20_ent_1031 : DagTree :=
  DagTree.entry 2335556034 207572448773 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_ent_1032 : DagTree :=
  DagTree.entry 2335556050 207572448781 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_1033 : DagTree := DagTree.split p20_ent_1031 282053822922 p20_ent_1032

private noncomputable def p20_ent_1034 : DagTree :=
  DagTree.entry 2337554652 207570350339 279718167072 [(1, .toTable 1), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927489244, opp0 := 211865317635, next0 := 292603068960, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927489244, opp0 := 211865317635, next0 := 292603068960, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1035 : DagTree :=
  DagTree.entry 2337555676 207570350851 279718168608 []

private noncomputable def p20_ent_1036 : DagTree :=
  DagTree.entry 2337587932 207570416899 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927522524, opp0 := 211865384195, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927522524, opp0 := 211865384195, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1037 : DagTree := DagTree.split p20_ent_1035 282055724284 p20_ent_1036

private noncomputable def p20_sub_1038 : DagTree := DagTree.split p20_ent_1034 282055721724 p20_sub_1037

private noncomputable def p20_sub_1039 : DagTree := DagTree.split p20_sub_1033 282053822962 p20_sub_1038

private noncomputable def p20_sub_1040 : DagTree := DagTree.split p20_sub_1030 282053822714 p20_sub_1039

noncomputable def p20_chunk_1041 : DagTree := p20_sub_1040

noncomputable def p20_node_1042 : DagTree := DagTree.split p20_chunk_1023 282053790958 p20_chunk_1041

noncomputable def p20_node_1043 : DagTree := DagTree.split p20_node_1005 282037022390 p20_node_1042

noncomputable def p20_node_1044 : DagTree := DagTree.split p20_node_968 281904927478 p20_node_1043

private noncomputable def p20_ent_1045 : DagTree :=
  DagTree.entry 2337620188 207570383107 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927554780, opp0 := 211865350403, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927554780, opp0 := 211865350403, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1046 : DagTree :=
  DagTree.entry 2337621440 207570383361 279718266882 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927556032, opp0 := 211865350657, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927556032, opp0 := 211865350657, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_1047 : DagTree := DagTree.split p20_ent_1045 282055885564 p20_ent_1046

private noncomputable def p20_ent_1048 : DagTree :=
  DagTree.entry 2337653452 207570351379 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927588044, opp0 := 211865318675, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927588044, opp0 := 211865318675, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1049 : DagTree :=
  DagTree.entry 2339635394 207568253185 279718150660 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 2), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_sub_1050 : DagTree := DagTree.split p20_ent_1048 282055920364 p20_ent_1049

private noncomputable def p20_sub_1051 : DagTree := DagTree.split p20_sub_1047 282055888322 p20_sub_1050

private noncomputable def p20_ent_1052 : DagTree :=
  DagTree.entry 2339635906 207568253189 279718151176 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277217542850, opp0 := 207568254213, next0 := 554596059144, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 277217542850, opp0 := 207568254213, next0 := 554596059144, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_ent_1053 : DagTree :=
  DagTree.entry 2339635922 207568253197 279718151200 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277217542866, opp0 := 207568254221, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 277217542866, opp0 := 207568254221, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p20_sub_1054 : DagTree := DagTree.split p20_ent_1052 282057787082 p20_ent_1053

private noncomputable def p20_ent_1055 : DagTree :=
  DagTree.entry 2339636418 207568253697 279718152196 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277217543362, opp0 := 207568253701, next0 := 554596059144, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 277217543362, opp0 := 207568253701, next0 := 554596059144, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p20_ent_1056 : DagTree :=
  DagTree.entry 2339668162 207568269569 279718199812 []

private noncomputable def p20_sub_1057 : DagTree := DagTree.split p20_ent_1055 282057788614 p20_ent_1056

private noncomputable def p20_sub_1058 : DagTree := DagTree.split p20_sub_1054 282057787122 p20_sub_1057

private noncomputable def p20_sub_1059 : DagTree := DagTree.split p20_sub_1051 282057786054 p20_sub_1058

noncomputable def p20_chunk_1060 : DagTree := p20_sub_1059

private noncomputable def p20_ent_1061 : DagTree :=
  DagTree.entry 2339652822 207568352009 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587414, opp0 := 211863319305, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929587414, opp0 := 211863319305, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1062 : DagTree :=
  DagTree.entry 2339652826 207568352005 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587418, opp0 := 211863319301, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929587418, opp0 := 211863319301, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1063 : DagTree := DagTree.split p20_ent_1061 282057919734 p20_ent_1062

private noncomputable def p20_ent_1064 : DagTree :=
  DagTree.entry 2339653066 207568351765 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587658, opp0 := 211863319061, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929587658, opp0 := 211863319061, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1065 : DagTree :=
  DagTree.entry 2339653074 207568351757 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587666, opp0 := 211863319053, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929587666, opp0 := 211863319053, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1066 : DagTree := DagTree.split p20_ent_1064 282057919978 p20_ent_1065

private noncomputable def p20_sub_1067 : DagTree := DagTree.split p20_sub_1063 282057919738 p20_sub_1066

private noncomputable def p20_ent_1068 : DagTree :=
  DagTree.entry 2339684558 207568320273 279718266912 [(6, .toTable 6)]

private noncomputable def p20_ent_1069 : DagTree :=
  DagTree.entry 2339684572 207568320259 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_1070 : DagTree := DagTree.split p20_ent_1068 282057951470 p20_ent_1069

private noncomputable def p20_ent_1071 : DagTree :=
  DagTree.entry 2339718338 207568286469 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929652930, opp0 := 211863253765, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929652930, opp0 := 211863253765, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_1072 : DagTree :=
  DagTree.entry 2440356416 207467647360 279718265857 [(0, .toMirror 6), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277318263360, opp0 := 207467648384, next0 := 554596173825, footprint := 33, threats := ⟨3221225475, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 277318263360, opp0 := 207467648384, next0 := 554596173825, footprint := 94, threats := ⟨206209560768, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_ent_1073 : DagTree :=
  DagTree.entry 2440356418 207467647361 279718265860 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277318263362, opp0 := 207467648385, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 277318263362, opp0 := 207467648385, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_sub_1074 : DagTree := DagTree.split p20_ent_1072 282158622273 p20_ent_1073

private noncomputable def p20_sub_1075 : DagTree := DagTree.split p20_ent_1071 282057985226 p20_sub_1074

private noncomputable def p20_sub_1076 : DagTree := DagTree.split p20_sub_1070 282057951484 p20_sub_1075

private noncomputable def p20_sub_1077 : DagTree := DagTree.split p20_sub_1067 282057919986 p20_sub_1076

noncomputable def p20_chunk_1078 : DagTree := p20_sub_1077

noncomputable def p20_node_1079 : DagTree := DagTree.split p20_chunk_1060 282057867974 p20_chunk_1078

private noncomputable def p20_ent_1080 : DagTree :=
  DagTree.entry 2454999063 207452905544 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044933655, opp0 := 211747872840, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044933655, opp0 := 211747872840, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1081 : DagTree :=
  DagTree.entry 2455000782 207453004049 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044935374, opp0 := 211747971345, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044935374, opp0 := 211747971345, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1082 : DagTree := DagTree.split p20_ent_1080 282173165751 p20_ent_1081

private noncomputable def p20_ent_1083 : DagTree :=
  DagTree.entry 2455000790 207453004041 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044935382, opp0 := 211747971337, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044935382, opp0 := 211747971337, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1084 : DagTree :=
  DagTree.entry 2455032014 207452971281 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044966606, opp0 := 211747938577, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044966606, opp0 := 211747938577, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_1085 : DagTree := DagTree.split p20_ent_1083 282173267702 p20_ent_1084

private noncomputable def p20_sub_1086 : DagTree := DagTree.split p20_sub_1082 282173267694 p20_sub_1085

private noncomputable def p20_ent_1087 : DagTree :=
  DagTree.entry 2455032022 207452971273 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044966614, opp0 := 211747938569, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044966614, opp0 := 211747938569, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1088 : DagTree :=
  DagTree.entry 2455032026 207452971269 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044966618, opp0 := 211747938565, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044966618, opp0 := 211747938565, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_1089 : DagTree := DagTree.split p20_ent_1087 282173297398 p20_ent_1088

private noncomputable def p20_ent_1090 : DagTree :=
  DagTree.entry 2455032526 207452972305 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967118, opp0 := 211747939601, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044967118, opp0 := 211747939601, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1091 : DagTree :=
  DagTree.entry 2455032534 207452972297 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967126, opp0 := 211747939593, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044967126, opp0 := 211747939593, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1092 : DagTree :=
  DagTree.entry 2455032538 207452972293 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044967130, opp0 := 211747939589, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044967130, opp0 := 211747939589, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_1093 : DagTree := DagTree.split p20_ent_1091 282173299446 p20_ent_1092

private noncomputable def p20_sub_1094 : DagTree := DagTree.split p20_ent_1090 282173299438 p20_sub_1093

private noncomputable def p20_sub_1095 : DagTree := DagTree.split p20_sub_1089 282173297402 p20_sub_1094

private noncomputable def p20_sub_1096 : DagTree := DagTree.split p20_sub_1086 282173297390 p20_sub_1095

noncomputable def p20_chunk_1097 : DagTree := p20_sub_1096

private noncomputable def p20_ent_1098 : DagTree :=
  DagTree.entry 2455064599 207452938312 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044999191, opp0 := 211747905608, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11044999191, opp0 := 211747905608, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1099 : DagTree :=
  DagTree.entry 2455081091 207452921920 279718265092 [(1, .toTable 1)]

private noncomputable def p20_sub_1100 : DagTree := DagTree.split p20_ent_1098 282173329591 p20_ent_1099

private noncomputable def p20_ent_1101 : DagTree :=
  DagTree.entry 2455081099 207452921924 279718265104 [(1, .toTable 1)]

private noncomputable def p20_ent_1102 : DagTree :=
  DagTree.entry 2455081603 207452922176 279718265860 [(1, .toTable 0)]

private noncomputable def p20_sub_1103 : DagTree := DagTree.split p20_ent_1101 282173346203 p20_ent_1102

private noncomputable def p20_sub_1104 : DagTree := DagTree.split p20_sub_1100 282173346183 p20_sub_1103

private noncomputable def p20_ent_1105 : DagTree :=
  DagTree.entry 2455081611 207452922180 279718265872 [(1, .toTable 5)]

private noncomputable def p20_ent_1106 : DagTree :=
  DagTree.entry 2455081607 207452923200 279718266888 [(0, .toTable 5)]

private noncomputable def p20_sub_1107 : DagTree := DagTree.split p20_ent_1105 282173347483 p20_ent_1106

private noncomputable def p20_ent_1108 : DagTree :=
  DagTree.entry 2455097434 207452905861 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045032026, opp0 := 211747873157, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11045032026, opp0 := 211747873157, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1109 : DagTree :=
  DagTree.entry 2455097479 207452905816 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045032071, opp0 := 211747873112, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11045032071, opp0 := 211747873112, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1110 : DagTree :=
  DagTree.entry 2455098050 207452906757 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045032642, opp0 := 211747874053, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11045032642, opp0 := 211747874053, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_sub_1111 : DagTree := DagTree.split p20_ent_1109 282173362855 p20_ent_1110

private noncomputable def p20_sub_1112 : DagTree := DagTree.split p20_ent_1108 282173362810 p20_sub_1111

private noncomputable def p20_sub_1113 : DagTree := DagTree.split p20_sub_1107 282173348495 p20_sub_1112

private noncomputable def p20_sub_1114 : DagTree := DagTree.split p20_sub_1104 282173347463 p20_sub_1113

noncomputable def p20_chunk_1115 : DagTree := p20_sub_1114

noncomputable def p20_node_1116 : DagTree := DagTree.split p20_chunk_1097 282173299450 p20_chunk_1115

noncomputable def p20_node_1117 : DagTree := DagTree.split p20_node_1079 282158622278 p20_node_1116

private noncomputable def p20_ent_1118 : DagTree :=
  DagTree.entry 2455098066 207452906765 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045032658, opp0 := 211747874061, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11045032658, opp0 := 211747874061, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p20_ent_1119 : DagTree :=
  DagTree.entry 2471789271 207436215560 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723863, opp0 := 211731182856, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11061723863, opp0 := 211731182856, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1120 : DagTree := DagTree.split p20_ent_1118 282173364978 p20_ent_1119

private noncomputable def p20_ent_1121 : DagTree :=
  DagTree.entry 2471789277 207436215554 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723869, opp0 := 211731182850, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11061723869, opp0 := 211731182850, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1122 : DagTree :=
  DagTree.entry 2473877582 207434125713 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11063812174, opp0 := 211729093009, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11063812174, opp0 := 211729093009, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1123 : DagTree := DagTree.split p20_ent_1121 282190056189 p20_ent_1122

private noncomputable def p20_sub_1124 : DagTree := DagTree.split p20_sub_1120 282190056183 p20_sub_1123

private noncomputable def p20_ent_1125 : DagTree :=
  DagTree.entry 2473878606 207434126225 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11063813198, opp0 := 211729093521, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11063813198, opp0 := 211729093521, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1126 : DagTree :=
  DagTree.entry 2587173531 207320831300 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177108123, opp0 := 211615798596, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11177108123, opp0 := 211615798596, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1127 : DagTree := DagTree.split p20_ent_1125 282192145518 p20_ent_1126

private noncomputable def p20_ent_1128 : DagTree :=
  DagTree.entry 2587174542 207320830289 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177109134, opp0 := 211615797585, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11177109134, opp0 := 211615797585, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1129 : DagTree :=
  DagTree.entry 2587174554 207320830277 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177109146, opp0 := 211615797573, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11177109146, opp0 := 211615797573, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1130 : DagTree :=
  DagTree.entry 2591303322 207316701509 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11181237914, opp0 := 211611668805, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11181237914, opp0 := 211611668805, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1131 : DagTree := DagTree.split p20_ent_1129 282305441466 p20_ent_1130

private noncomputable def p20_sub_1132 : DagTree := DagTree.split p20_ent_1128 282305441454 p20_sub_1131

private noncomputable def p20_sub_1133 : DagTree := DagTree.split p20_sub_1127 282305440443 p20_sub_1132

private noncomputable def p20_sub_1134 : DagTree := DagTree.split p20_sub_1124 282192142958 p20_sub_1133

noncomputable def p20_chunk_1135 : DagTree := p20_sub_1134

private noncomputable def p20_ent_1136 : DagTree :=
  DagTree.entry 2591367822 207316637009 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11181302414, opp0 := 211611604305, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11181302414, opp0 := 211611604305, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1137 : DagTree :=
  DagTree.entry 2591367830 207316637001 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11181302422, opp0 := 211611604297, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11181302422, opp0 := 211611604297, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1138 : DagTree := DagTree.split p20_ent_1136 282309634734 p20_ent_1137

private noncomputable def p20_ent_1139 : DagTree :=
  DagTree.entry 2591367834 207316636997 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11181302426, opp0 := 211611604293, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11181302426, opp0 := 211611604293, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1140 : DagTree :=
  DagTree.entry 2601797056 207301947905 279714007042 [(2, .toTable 3), (3, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p20_sub_1141 : DagTree := DagTree.split p20_ent_1139 282309634746 p20_ent_1140

private noncomputable def p20_sub_1142 : DagTree := DagTree.split p20_sub_1138 282309634742 p20_sub_1141

private noncomputable def p20_ent_1143 : DagTree :=
  DagTree.entry 2601828556 207301914899 279714005536 [(2, .toTable 1), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toTable 6)]

private noncomputable def p20_ent_1144 : DagTree :=
  DagTree.entry 2601829068 207301980435 279714071584 [(1, .toTable 3)]

private noncomputable def p20_sub_1145 : DagTree := DagTree.split p20_ent_1143 282315834092 p20_ent_1144

private noncomputable def p20_ent_1146 : DagTree :=
  DagTree.entry 2601797056 207306109441 279718168578 [(2, .toTable 2)]

private noncomputable def p20_ent_1147 : DagTree :=
  DagTree.entry 2601829068 207306109203 279718200352 [(1, .toTable 2)]

private noncomputable def p20_ent_1148 : DagTree :=
  DagTree.entry 2601828572 207306174723 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1149 : DagTree := DagTree.split p20_ent_1147 282320029420 p20_ent_1148

private noncomputable def p20_sub_1150 : DagTree := DagTree.split p20_ent_1146 282319965634 p20_sub_1149

private noncomputable def p20_sub_1151 : DagTree := DagTree.split p20_sub_1145 282315900652 p20_sub_1150

private noncomputable def p20_sub_1152 : DagTree := DagTree.split p20_sub_1142 282315804098 p20_sub_1151

noncomputable def p20_chunk_1153 : DagTree := p20_sub_1152

noncomputable def p20_node_1154 : DagTree := DagTree.split p20_chunk_1135 282309570234 p20_chunk_1153

private noncomputable def p20_ent_1155 : DagTree :=
  DagTree.entry 2601862592 207306142209 279718266882 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191797184, opp0 := 211601109505, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191797184, opp0 := 211601109505, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_1156 : DagTree :=
  DagTree.entry 2601894604 207306110227 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191829196, opp0 := 211601077523, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191829196, opp0 := 211601077523, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1157 : DagTree := DagTree.split p20_ent_1155 282320129474 p20_ent_1156

private noncomputable def p20_ent_1158 : DagTree :=
  DagTree.entry 2603974854 207304029953 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p20_ent_1159 : DagTree :=
  DagTree.entry 2603974870 207304029961 279718266912 [(6, .toTable 6)]

private noncomputable def p20_sub_1160 : DagTree := DagTree.split p20_ent_1158 282322241742 p20_ent_1159

private noncomputable def p20_sub_1161 : DagTree := DagTree.split p20_sub_1157 282320161516 p20_sub_1160

private noncomputable def p20_ent_1162 : DagTree :=
  DagTree.entry 2605990108 207301916419 279718168608 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195924700, opp0 := 211596883715, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195924700, opp0 := 211596883715, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1163 : DagTree :=
  DagTree.entry 2605991360 207302013441 279718266882 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195925952, opp0 := 211596980737, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195925952, opp0 := 211596980737, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_1164 : DagTree := DagTree.split p20_ent_1162 282324158716 p20_ent_1163

private noncomputable def p20_ent_1165 : DagTree :=
  DagTree.entry 2606006977 207301997824 279718266882 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941569, opp0 := 211596965120, next0 := 292603168770, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195941569, opp0 := 211596965120, next0 := 292603168770, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_1166 : DagTree :=
  DagTree.entry 2606006979 207301997828 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941571, opp0 := 211596965124, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195941571, opp0 := 211596965124, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_ent_1167 : DagTree :=
  DagTree.entry 2606006981 207301997826 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941573, opp0 := 211596965122, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195941573, opp0 := 211596965122, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p20_sub_1168 : DagTree := DagTree.split p20_ent_1166 282324273867 p20_ent_1167

private noncomputable def p20_sub_1169 : DagTree := DagTree.split p20_ent_1165 282324273859 p20_sub_1168

private noncomputable def p20_sub_1170 : DagTree := DagTree.split p20_sub_1164 282324258242 p20_sub_1169

private noncomputable def p20_sub_1171 : DagTree := DagTree.split p20_sub_1161 282322241782 p20_sub_1170

noncomputable def p20_chunk_1172 : DagTree := p20_sub_1171

private noncomputable def p20_ent_1173 : DagTree :=
  DagTree.entry 2606006995 207301997836 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941587, opp0 := 211596965132, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195941587, opp0 := 211596965132, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1174 : DagTree :=
  DagTree.entry 2606006997 207301997834 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941589, opp0 := 211596965130, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195941589, opp0 := 211596965130, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1175 : DagTree := DagTree.split p20_ent_1173 282324273907 p20_ent_1174

private noncomputable def p20_ent_1176 : DagTree :=
  DagTree.entry 2606023372 207301981459 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195957964, opp0 := 211596948755, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195957964, opp0 := 211596948755, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1177 : DagTree :=
  DagTree.entry 2606055628 207301947667 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195990220, opp0 := 211596914963, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195990220, opp0 := 211596914963, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1178 : DagTree := DagTree.split p20_ent_1176 282324290284 p20_ent_1177

private noncomputable def p20_sub_1179 : DagTree := DagTree.split p20_sub_1175 282324273909 p20_sub_1178

private noncomputable def p20_ent_1180 : DagTree :=
  DagTree.entry 2606055644 207301949187 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195990236, opp0 := 211596916483, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11195990236, opp0 := 211596916483, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_ent_1181 : DagTree :=
  DagTree.entry 3226788365 206161122754 279198173200 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3243565581, opp0 := 206161122770, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3243565581, opp0 := 206161122770, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226788381, opp0 := 210456090050, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3226788381, opp0 := 210456090050, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p20_sub_1182 : DagTree := DagTree.split p20_ent_1180 282324322556 p20_ent_1181

private noncomputable def p20_ent_1183 : DagTree :=
  DagTree.entry 3223147722 206210900757 279244310560 [(3, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p20_ent_1184 : DagTree :=
  DagTree.entry 3239354689 206194626690 279244243460 [(1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p20_ent_1185 : DagTree :=
  DagTree.entry 3239355713 206194627202 279244244996 [(2, .toTable 3), (3, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p20_sub_1186 : DagTree := DagTree.split p20_ent_1184 282483598149 p20_ent_1185

private noncomputable def p20_sub_1187 : DagTree := DagTree.split p20_ent_1183 282467458282 p20_sub_1186

private noncomputable def p20_sub_1188 : DagTree := DagTree.split p20_sub_1182 282424961565 p20_sub_1187

private noncomputable def p20_sub_1189 : DagTree := DagTree.split p20_sub_1179 282324321004 p20_sub_1188

noncomputable def p20_chunk_1190 : DagTree := p20_sub_1189

noncomputable def p20_node_1191 : DagTree := DagTree.split p20_chunk_1172 282324273869 p20_chunk_1190

noncomputable def p20_node_1192 : DagTree := DagTree.split p20_node_1154 282320093948 p20_node_1191

noncomputable def p20_node_1193 : DagTree := DagTree.split p20_node_1117 282173364938 p20_node_1192

noncomputable def p20_node_1194 : DagTree := DagTree.split p20_node_1044 282055854844 p20_node_1193

noncomputable def p20_node_1195 : DagTree := DagTree.split p20_node_895 281680437319 p20_node_1194

noncomputable def p20_node_1196 : DagTree := DagTree.split p20_node_596 280363414004 p20_node_1195

noncomputable def part_20 : DagTree := p20_node_1196

end LeanC4PL.Exports.B7x5Draw1
