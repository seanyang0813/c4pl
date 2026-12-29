import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p23_ent_0 : DagTree :=
  DagTree.entry 137627000982 72281002313 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216935574, opp0 := 76575969609, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216935574, opp0 := 76575969609, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_1 : DagTree :=
  DagTree.entry 137627001498 72281003333 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216936090, opp0 := 76575970629, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216936090, opp0 := 76575970629, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_2 : DagTree := DagTree.split p23_ent_0 417345266358 p23_ent_1

private noncomputable def p23_ent_3 : DagTree :=
  DagTree.entry 137627002006 72281002825 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216936598, opp0 := 76575970121, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216936598, opp0 := 76575970121, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_4 : DagTree :=
  DagTree.entry 137627002010 72281002821 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216936602, opp0 := 76575970117, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216936602, opp0 := 76575970117, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_5 : DagTree := DagTree.split p23_ent_3 417345268918 p23_ent_4

private noncomputable def p23_sub_6 : DagTree := DagTree.split p23_sub_2 417345268410 p23_sub_5

private noncomputable def p23_ent_7 : DagTree :=
  DagTree.entry 137627002382 72281002449 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216936974, opp0 := 76575969745, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216936974, opp0 := 76575969745, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_8 : DagTree :=
  DagTree.entry 137627002390 72281002441 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146216936982, opp0 := 76575969737, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146216936982, opp0 := 76575969737, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_9 : DagTree := DagTree.split p23_ent_7 417345269294 p23_ent_8

private noncomputable def p23_ent_10 : DagTree :=
  DagTree.entry 137627025622 72280979209 279718266912 [(6, .toTable 6)]

private noncomputable def p23_ent_11 : DagTree :=
  DagTree.entry 137627025626 72280979205 279718266912 [(6, .toTable 6)]

private noncomputable def p23_sub_12 : DagTree := DagTree.split p23_ent_10 417345292534 p23_ent_11

private noncomputable def p23_sub_13 : DagTree := DagTree.split p23_sub_9 417345269302 p23_sub_12

private noncomputable def p23_sub_14 : DagTree := DagTree.split p23_sub_6 417345268922 p23_sub_13

noncomputable def p23_chunk_15 : DagTree := p23_sub_14

private noncomputable def p23_ent_16 : DagTree :=
  DagTree.entry 137627025866 72280978965 279718266912 [(6, .toTable 6)]

private noncomputable def p23_ent_17 : DagTree :=
  DagTree.entry 137631105218 72276783361 279718150660 [(5, .toMirror 5)]

private noncomputable def p23_sub_18 : DagTree := DagTree.split p23_ent_16 417345292778 p23_ent_17

private noncomputable def p23_ent_19 : DagTree :=
  DagTree.entry 137631105238 72276783881 279718151200 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_20 : DagTree :=
  DagTree.entry 137631105242 72276783877 279718151200 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_21 : DagTree := DagTree.split p23_ent_19 417349256438 p23_ent_20

private noncomputable def p23_sub_22 : DagTree := DagTree.split p23_sub_18 417349255878 p23_sub_21

private noncomputable def p23_ent_23 : DagTree :=
  DagTree.entry 137631121626 72276784901 279718168608 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_24 : DagTree :=
  DagTree.entry 137631121610 72276816133 279718199824 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_25 : DagTree := DagTree.split p23_ent_23 417349290234 p23_ent_24

private noncomputable def p23_ent_26 : DagTree :=
  DagTree.entry 137631121858 72276816389 279718200328 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_27 : DagTree :=
  DagTree.entry 137631121866 72276816405 279718200352 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_28 : DagTree :=
  DagTree.entry 137631122122 72276816149 279718200352 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_29 : DagTree := DagTree.split p23_ent_27 417349322218 p23_ent_28

private noncomputable def p23_sub_30 : DagTree := DagTree.split p23_ent_26 417349322186 p23_sub_29

private noncomputable def p23_sub_31 : DagTree := DagTree.split p23_sub_25 417349321434 p23_sub_30

private noncomputable def p23_sub_32 : DagTree := DagTree.split p23_sub_22 417349256442 p23_sub_31

noncomputable def p23_chunk_33 : DagTree := p23_sub_32

noncomputable def p23_node_34 : DagTree := DagTree.split p23_chunk_15 417345292538 p23_chunk_33

private noncomputable def p23_ent_35 : DagTree :=
  DagTree.entry 137631122124 72276816147 279718200352 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_36 : DagTree :=
  DagTree.entry 137631121866 72276817413 279718201360 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_37 : DagTree := DagTree.split p23_ent_35 417349322476 p23_ent_36

private noncomputable def p23_ent_38 : DagTree :=
  DagTree.entry 137631122626 72276816641 279718201348 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_39 : DagTree :=
  DagTree.entry 137631129734 72276808009 279718199824 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_40 : DagTree := DagTree.split p23_ent_38 417349323974 p23_ent_39

private noncomputable def p23_sub_41 : DagTree := DagTree.split p23_sub_37 417349323226 p23_sub_40

private noncomputable def p23_ent_42 : DagTree :=
  DagTree.entry 137631130126 72276808145 279718200352 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_43 : DagTree :=
  DagTree.entry 137631130498 72276808781 279718201360 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_44 : DagTree := DagTree.split p23_ent_42 417349330478 p23_ent_43

private noncomputable def p23_ent_45 : DagTree :=
  DagTree.entry 137631121628 72276881667 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_46 : DagTree :=
  DagTree.entry 137631121866 72276881925 279718265872 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_47 : DagTree :=
  DagTree.entry 137631122646 72276882185 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_48 : DagTree := DagTree.split p23_ent_46 417349387738 p23_ent_47

private noncomputable def p23_sub_49 : DagTree := DagTree.split p23_ent_45 417349387004 p23_sub_48

private noncomputable def p23_sub_50 : DagTree := DagTree.split p23_sub_44 417349331858 p23_sub_49

private noncomputable def p23_sub_51 : DagTree := DagTree.split p23_sub_41 417349329558 p23_sub_50

noncomputable def p23_chunk_52 : DagTree := p23_sub_51

private noncomputable def p23_ent_53 : DagTree :=
  DagTree.entry 137631122650 72276882181 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_54 : DagTree :=
  DagTree.entry 137631122652 72276882179 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_55 : DagTree := DagTree.split p23_ent_53 417349389562 p23_ent_54

private noncomputable def p23_ent_56 : DagTree :=
  DagTree.entry 137631122882 72276881925 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_57 : DagTree :=
  DagTree.entry 137631123148 72276881683 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_58 : DagTree := DagTree.split p23_ent_56 417349389770 p23_ent_57

private noncomputable def p23_sub_59 : DagTree := DagTree.split p23_sub_55 417349389564 p23_sub_58

private noncomputable def p23_ent_60 : DagTree :=
  DagTree.entry 137631129742 72276873553 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_61 : DagTree :=
  DagTree.entry 137631129750 72276873545 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_62 : DagTree := DagTree.split p23_ent_60 417349395118 p23_ent_61

private noncomputable def p23_ent_63 : DagTree :=
  DagTree.entry 137631129754 72276873541 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_64 : DagTree :=
  DagTree.entry 137631130514 72276874317 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_65 : DagTree :=
  DagTree.entry 137631130766 72276874065 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_66 : DagTree := DagTree.split p23_ent_64 417349397426 p23_ent_65

private noncomputable def p23_sub_67 : DagTree := DagTree.split p23_ent_63 417349395130 p23_sub_66

private noncomputable def p23_sub_68 : DagTree := DagTree.split p23_sub_62 417349395126 p23_sub_67

private noncomputable def p23_sub_69 : DagTree := DagTree.split p23_sub_59 417349390060 p23_sub_68

noncomputable def p23_chunk_70 : DagTree := p23_sub_69

noncomputable def p23_node_71 : DagTree := DagTree.split p23_chunk_52 417349389558 p23_chunk_70

noncomputable def p23_node_72 : DagTree := DagTree.split p23_node_34 417349322474 p23_node_71

private noncomputable def p23_ent_73 : DagTree :=
  DagTree.entry 137631131150 72276873681 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_74 : DagTree :=
  DagTree.entry 137631131158 72276873673 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_75 : DagTree := DagTree.split p23_ent_73 417349398062 p23_ent_74

private noncomputable def p23_ent_76 : DagTree :=
  DagTree.entry 137631154382 72276850449 279718266912 []

private noncomputable def p23_ent_77 : DagTree :=
  DagTree.entry 137631154396 72276850435 279718266912 []

private noncomputable def p23_sub_78 : DagTree := DagTree.split p23_ent_76 417349421294 p23_ent_77

private noncomputable def p23_sub_79 : DagTree := DagTree.split p23_sub_75 417349398070 p23_sub_78

private noncomputable def p23_ent_80 : DagTree :=
  DagTree.entry 137631187164 72276817667 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_81 : DagTree :=
  DagTree.entry 137631187650 72276817157 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_82 : DagTree := DagTree.split p23_ent_80 417349454076 p23_ent_81

private noncomputable def p23_ent_83 : DagTree :=
  DagTree.entry 137631187660 72276817171 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_84 : DagTree :=
  DagTree.entry 137631187666 72276817165 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_85 : DagTree :=
  DagTree.entry 137631187668 72276817163 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_86 : DagTree := DagTree.split p23_ent_84 417349454578 p23_ent_85

private noncomputable def p23_sub_87 : DagTree := DagTree.split p23_ent_83 417349454572 p23_sub_86

private noncomputable def p23_sub_88 : DagTree := DagTree.split p23_sub_82 417349454538 p23_sub_87

private noncomputable def p23_sub_89 : DagTree := DagTree.split p23_sub_79 417349421308 p23_sub_88

noncomputable def p23_chunk_90 : DagTree := p23_sub_89

private noncomputable def p23_ent_91 : DagTree :=
  DagTree.entry 137631188162 72276816645 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_92 : DagTree :=
  DagTree.entry 137631188172 72276816659 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_93 : DagTree := DagTree.split p23_ent_91 417349455050 p23_ent_92

private noncomputable def p23_ent_94 : DagTree :=
  DagTree.entry 137631195270 72276808025 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_95 : DagTree :=
  DagTree.entry 137631195662 72276809169 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_96 : DagTree := DagTree.split p23_ent_94 417349460646 p23_ent_95

private noncomputable def p23_sub_97 : DagTree := DagTree.split p23_sub_93 417349455084 p23_sub_96

private noncomputable def p23_ent_98 : DagTree :=
  DagTree.entry 137631196034 72276808797 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_99 : DagTree :=
  DagTree.entry 137631196678 72276808153 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_100 : DagTree := DagTree.split p23_ent_98 417349462946 p23_ent_99

private noncomputable def p23_ent_101 : DagTree :=
  DagTree.entry 137631219916 72276784915 279718266912 []

private noncomputable def p23_ent_102 : DagTree :=
  DagTree.entry 137631219924 72276784907 279718266912 []

private noncomputable def p23_ent_103 : DagTree :=
  DagTree.entry 137744425051 72163577860 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334359643, opp0 := 76458545156, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146334359643, opp0 := 76458545156, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_104 : DagTree := DagTree.split p23_ent_102 417349486836 p23_ent_103

private noncomputable def p23_sub_105 : DagTree := DagTree.split p23_ent_101 417349486828 p23_sub_104

private noncomputable def p23_sub_106 : DagTree := DagTree.split p23_sub_100 417349463590 p23_sub_105

private noncomputable def p23_sub_107 : DagTree := DagTree.split p23_sub_97 417349462574 p23_sub_106

noncomputable def p23_chunk_108 : DagTree := p23_sub_107

noncomputable def p23_node_109 : DagTree := DagTree.split p23_chunk_90 417349454580 p23_chunk_108

private noncomputable def p23_ent_110 : DagTree :=
  DagTree.entry 137744425053 72163577858 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334359645, opp0 := 76458545154, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146334359645, opp0 := 76458545154, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_111 : DagTree :=
  DagTree.entry 137744426651 72163578180 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_112 : DagTree := DagTree.split p23_ent_110 417462690045 p23_ent_111

private noncomputable def p23_ent_113 : DagTree :=
  DagTree.entry 137761185858 72142622733 279714070672 [(1, .toTable 3)]

private noncomputable def p23_ent_114 : DagTree :=
  DagTree.entry 137761128918 72146753033 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351063510, opp0 := 76441720329, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351063510, opp0 := 76441720329, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p23_sub_115 : DagTree := DagTree.split p23_ent_113 417475256530 p23_ent_114

private noncomputable def p23_sub_116 : DagTree := DagTree.split p23_sub_112 417462693563 p23_sub_115

private noncomputable def p23_ent_117 : DagTree :=
  DagTree.entry 137761153038 72146784273 279718199392 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412639059982, opp0 := 72146849809, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412639059982, opp0 := 72146849809, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761218574, opp0 := 347024691217, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761218574, opp0 := 347024691217, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_118 : DagTree :=
  DagTree.entry 137761153046 72146784265 279718199392 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412639059990, opp0 := 72146849801, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412639059990, opp0 := 72146849801, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761218582, opp0 := 347024691209, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 137761218582, opp0 := 347024691209, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_119 : DagTree := DagTree.split p23_ent_117 417479352430 p23_ent_118

private noncomputable def p23_ent_120 : DagTree :=
  DagTree.entry 137761169858 72146769409 279718201348 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412639076802, opp0 := 72146834945, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 16, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 412639076802, opp0 := 72146834945, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255439, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137761235394, opp0 := 347024676353, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 137761235394, opp0 := 347024676353, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_121 : DagTree :=
  DagTree.entry 137765322972 72142558979 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146355257564, opp0 := 76437526275, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146355257564, opp0 := 76437526275, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p23_ent_122 : DagTree :=
  DagTree.entry 137765380162 72142622861 279718265104 [(1, .toTable 1)]

private noncomputable def p23_sub_123 : DagTree := DagTree.split p23_ent_121 417483467004 p23_ent_122

private noncomputable def p23_sub_124 : DagTree := DagTree.split p23_ent_120 417479371206 p23_sub_123

private noncomputable def p23_sub_125 : DagTree := DagTree.split p23_sub_119 417479352438 p23_sub_124

private noncomputable def p23_sub_126 : DagTree := DagTree.split p23_sub_116 417479272950 p23_sub_125

noncomputable def p23_chunk_127 : DagTree := p23_sub_126

private noncomputable def p23_ent_128 : DagTree :=
  DagTree.entry 137765380674 72142623117 279718265872 [(1, .toTable 0)]

private noncomputable def p23_ent_129 : DagTree :=
  DagTree.entry 137765380690 72142624141 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_130 : DagTree := DagTree.split p23_ent_128 417483646546 p23_ent_129

private noncomputable def p23_ent_131 : DagTree :=
  DagTree.entry 137775330012 72132608259 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137775395548, opp0 := 72132609283, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137775395548, opp0 := 72132609283, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137775331036, opp0 := 72132673795, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137775331036, opp0 := 72132673795, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_132 : DagTree :=
  DagTree.entry 137830408392 72077594631 279718265104 [(1, .toTable 1)]

private noncomputable def p23_sub_133 : DagTree := DagTree.split p23_ent_131 417493530364 p23_ent_132

private noncomputable def p23_sub_134 : DagTree := DagTree.split p23_sub_130 417483647602 p23_sub_133

private noncomputable def p23_ent_135 : DagTree :=
  DagTree.entry 137830408904 72077594887 279718265872 [(1, .toTable 6)]

private noncomputable def p23_ent_136 : DagTree :=
  DagTree.entry 137878643355 72029361476 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_137 : DagTree := DagTree.split p23_ent_135 417548674776 p23_ent_136

private noncomputable def p23_ent_138 : DagTree :=
  DagTree.entry 137878644366 72029360465 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_139 : DagTree :=
  DagTree.entry 137878644378 72029360453 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_140 : DagTree :=
  DagTree.entry 137882773146 72025231685 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_141 : DagTree := DagTree.split p23_ent_139 417596911290 p23_ent_140

private noncomputable def p23_sub_142 : DagTree := DagTree.split p23_ent_138 417596911278 p23_sub_141

private noncomputable def p23_sub_143 : DagTree := DagTree.split p23_sub_137 417596910267 p23_sub_142

private noncomputable def p23_sub_144 : DagTree := DagTree.split p23_sub_134 417548673496 p23_sub_143

noncomputable def p23_chunk_145 : DagTree := p23_sub_144

noncomputable def p23_node_146 : DagTree := DagTree.split p23_chunk_127 417483645266 p23_chunk_145

noncomputable def p23_node_147 : DagTree := DagTree.split p23_node_109 417462690043 p23_node_146

noncomputable def p23_node_148 : DagTree := DagTree.split p23_node_72 417349397678 p23_node_147

private noncomputable def p23_ent_149 : DagTree :=
  DagTree.entry 137882837646 72025167185 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_150 : DagTree :=
  DagTree.entry 137882837654 72025167177 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_151 : DagTree := DagTree.split p23_ent_149 417601104558 p23_ent_150

private noncomputable def p23_ent_152 : DagTree :=
  DagTree.entry 137895436814 72012568017 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_153 : DagTree :=
  DagTree.entry 137895437830 72012567001 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_sub_154 : DagTree := DagTree.split p23_ent_152 417613703726 p23_ent_153

private noncomputable def p23_sub_155 : DagTree := DagTree.split p23_sub_151 417601104566 p23_sub_154

private noncomputable def p23_ent_156 : DagTree :=
  DagTree.entry 137899565582 72008439249 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_157 : DagTree :=
  DagTree.entry 137899566598 72008438233 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_158 : DagTree := DagTree.split p23_ent_156 417617832494 p23_ent_157

private noncomputable def p23_ent_159 : DagTree :=
  DagTree.entry 137899573446 72008431361 279718266888 []

private noncomputable def p23_ent_160 : DagTree :=
  DagTree.entry 137899573462 72008431369 279718266912 []

private noncomputable def p23_sub_161 : DagTree := DagTree.split p23_ent_159 417617840334 p23_ent_160

private noncomputable def p23_sub_162 : DagTree := DagTree.split p23_sub_158 417617833510 p23_sub_161

private noncomputable def p23_sub_163 : DagTree := DagTree.split p23_sub_155 417613704742 p23_sub_162

noncomputable def p23_chunk_164 : DagTree := p23_sub_163

private noncomputable def p23_ent_165 : DagTree :=
  DagTree.entry 137899638978 72008365829 279718266888 []

private noncomputable def p23_ent_166 : DagTree :=
  DagTree.entry 137899638994 72008365837 279718266912 []

private noncomputable def p23_sub_167 : DagTree := DagTree.split p23_ent_165 417617905866 p23_ent_166

private noncomputable def p23_ent_168 : DagTree :=
  DagTree.entry 138514063879 70869651912 279193977872 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p23_ent_169 : DagTree :=
  DagTree.entry 138514063883 70869651908 279193977872 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p23_sub_170 : DagTree := DagTree.split p23_ent_168 417708041751 p23_ent_169

private noncomputable def p23_sub_171 : DagTree := DagTree.split p23_sub_167 417617905906 p23_sub_170

private noncomputable def p23_ent_172 : DagTree :=
  DagTree.entry 138514063879 70869652928 279193978888 [(0, .toTable 0)]

private noncomputable def p23_ent_173 : DagTree :=
  DagTree.entry 138514063895 70869652936 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841111, opp0 := 70873847240, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530841111, opp0 := 70873847240, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258199, opp0 := 75164620232, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258199, opp0 := 75164620232, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258199, opp0 := 345747559880, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138518258199, opp0 := 345747559880, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_174 : DagTree := DagTree.split p23_ent_172 417708042767 p23_ent_173

private noncomputable def p23_ent_175 : DagTree :=
  DagTree.entry 138514063899 70869652932 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841115, opp0 := 70873847236, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530841115, opp0 := 70873847236, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258203, opp0 := 75164620228, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258203, opp0 := 75164620228, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258203, opp0 := 345747559876, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138518258203, opp0 := 345747559876, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_176 : DagTree :=
  DagTree.entry 138514064907 70869651924 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530842123, opp0 := 70873846228, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530842123, opp0 := 70873846228, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518259211, opp0 := 75164619220, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518259211, opp0 := 75164619220, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518259211, opp0 := 345747558868, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138518259211, opp0 := 345747558868, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_177 : DagTree :=
  DagTree.entry 138514064917 70869651914 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530842133, opp0 := 70873846218, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530842133, opp0 := 70873846218, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518259221, opp0 := 75164619210, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518259221, opp0 := 75164619210, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518259221, opp0 := 345747558858, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138518259221, opp0 := 345747558858, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_178 : DagTree := DagTree.split p23_ent_176 417708043819 p23_ent_177

private noncomputable def p23_sub_179 : DagTree := DagTree.split p23_ent_175 417708042811 p23_sub_178

private noncomputable def p23_sub_180 : DagTree := DagTree.split p23_sub_174 417708042807 p23_sub_179

private noncomputable def p23_sub_181 : DagTree := DagTree.split p23_sub_171 417708041755 p23_sub_180

noncomputable def p23_chunk_182 : DagTree := p23_sub_181

noncomputable def p23_node_183 : DagTree := DagTree.split p23_chunk_164 417617840374 p23_chunk_182

private noncomputable def p23_ent_184 : DagTree :=
  DagTree.entry 138514063879 70873846208 279198172168 [(0, .toTable 0)]

private noncomputable def p23_ent_185 : DagTree :=
  DagTree.entry 138514063895 70873846216 279198172192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841111, opp0 := 70873847240, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530841111, opp0 := 70873847240, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064919, opp0 := 75168813512, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514064919, opp0 := 75168813512, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064919, opp0 := 345751753160, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138514064919, opp0 := 345751753160, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_186 : DagTree := DagTree.split p23_ent_184 417712236047 p23_ent_185

private noncomputable def p23_ent_187 : DagTree :=
  DagTree.entry 138514063899 70873846212 279198172192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138530841115, opp0 := 70873847236, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138530841115, opp0 := 70873847236, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064923, opp0 := 75168813508, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138514064923, opp0 := 75168813508, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138514064923, opp0 := 345751753156, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138514064923, opp0 := 345751753156, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_188 : DagTree :=
  DagTree.entry 138518258189 70869652930 279198173200 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138535035405, opp0 := 70869652946, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138535035405, opp0 := 70869652946, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258205, opp0 := 75164620226, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 138518258205, opp0 := 75164620226, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138518258205, opp0 := 345747559874, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 138518258205, opp0 := 345747559874, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_189 : DagTree := DagTree.split p23_ent_187 417712236091 p23_ent_188

private noncomputable def p23_sub_190 : DagTree := DagTree.split p23_sub_186 417712236087 p23_sub_189

private noncomputable def p23_ent_191 : DagTree :=
  DagTree.entry 138530841095 70869651928 279210755104 [(4, .toTable 4)]

private noncomputable def p23_ent_192 : DagTree :=
  DagTree.entry 138530841095 70869652936 279210756112 [(4, .toTable 4)]

private noncomputable def p23_sub_193 : DagTree := DagTree.split p23_ent_191 417741596199 p23_ent_192

private noncomputable def p23_ent_194 : DagTree :=
  DagTree.entry 138530841095 70873846216 279214949392 [(4, .toTable 4)]

private noncomputable def p23_ent_195 : DagTree :=
  DagTree.entry 138564345864 70867488775 279242096720 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p23_ent_196 : DagTree :=
  DagTree.entry 138564345880 70867488839 279242096800 [(3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p23_sub_197 : DagTree := DagTree.split p23_ent_195 417806442584 p23_ent_196

private noncomputable def p23_sub_198 : DagTree := DagTree.split p23_ent_194 417745790487 p23_sub_197

private noncomputable def p23_sub_199 : DagTree := DagTree.split p23_sub_193 417741597207 p23_sub_198

private noncomputable def p23_sub_200 : DagTree := DagTree.split p23_sub_190 417716431389 p23_sub_199

noncomputable def p23_chunk_201 : DagTree := p23_sub_200

private noncomputable def p23_ent_202 : DagTree :=
  DagTree.entry 138564345928 70867488791 279242096800 [(3, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p23_ent_203 : DagTree :=
  DagTree.entry 138549748247 70955603400 279315613728 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147139682839, opp0 := 75250570696, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147139682839, opp0 := 75250570696, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_204 : DagTree := DagTree.split p23_ent_202 417806442728 p23_ent_203

private noncomputable def p23_ent_205 : DagTree :=
  DagTree.entry 138566443016 70934597639 279311302736 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p23_ent_206 : DagTree :=
  DagTree.entry 138566443032 70934597703 279311302816 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637336, opp0 := 345812504647, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_207 : DagTree := DagTree.split p23_ent_205 417877745752 p23_ent_206

private noncomputable def p23_sub_208 : DagTree := DagTree.split p23_sub_204 417865361975 p23_sub_207

private noncomputable def p23_ent_209 : DagTree :=
  DagTree.entry 138566443080 70934597655 279311302816 [(4, .toTable 1)]

private noncomputable def p23_ent_210 : DagTree :=
  DagTree.entry 138566443032 70938791943 279315497056 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138566443096, opp0 := 345816698887, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138566443096, opp0 := 345816698887, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_211 : DagTree := DagTree.split p23_ent_209 417877745896 p23_ent_210

private noncomputable def p23_ent_212 : DagTree :=
  DagTree.entry 138597949959 70903206360 279311418400 [(5, .toTable 4)]

private noncomputable def p23_ent_213 : DagTree :=
  DagTree.entry 138597949959 70903207368 279311419408 [(5, .toTable 5)]

private noncomputable def p23_ent_214 : DagTree :=
  DagTree.entry 138597949959 70907400648 279315612688 [(5, .toTable 5)]

private noncomputable def p23_sub_215 : DagTree := DagTree.split p23_ent_213 417909369367 p23_ent_214

private noncomputable def p23_sub_216 : DagTree := DagTree.split p23_ent_212 417909368359 p23_sub_215

private noncomputable def p23_sub_217 : DagTree := DagTree.split p23_sub_211 417881940088 p23_sub_216

private noncomputable def p23_sub_218 : DagTree := DagTree.split p23_sub_208 417877745848 p23_sub_217

noncomputable def p23_chunk_219 : DagTree := p23_sub_218

noncomputable def p23_node_220 : DagTree := DagTree.split p23_chunk_201 417806442680 p23_chunk_219

noncomputable def p23_node_221 : DagTree := DagTree.split p23_node_183 417708043829 p23_node_220

private noncomputable def p23_ent_222 : DagTree :=
  DagTree.entry 138631454728 70869585927 279311302736 [(4, .toTable 2)]

private noncomputable def p23_ent_223 : DagTree :=
  DagTree.entry 138631454744 70869585991 279311302816 [(4, .toTable 2)]

private noncomputable def p23_sub_224 : DagTree := DagTree.split p23_ent_222 417942757464 p23_ent_223

private noncomputable def p23_ent_225 : DagTree :=
  DagTree.entry 138631454792 70869585943 279311302816 [(4, .toTable 2)]

private noncomputable def p23_ent_226 : DagTree :=
  DagTree.entry 138549667351 71089787336 279449716768 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413427574295, opp0 := 71358222792, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413427574295, opp0 := 71358222792, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 164))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818102807, opp0 := 345967694280, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138818102807, opp0 := 345967694280, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_227 : DagTree := DagTree.split p23_ent_225 417942757608 p23_ent_226

private noncomputable def p23_sub_228 : DagTree := DagTree.split p23_sub_224 417942757560 p23_sub_227

private noncomputable def p23_ent_229 : DagTree :=
  DagTree.entry 138566443032 71068815367 279445520480 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p23_ent_230 : DagTree :=
  DagTree.entry 138566443018 71068815429 279445520528 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 3), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p23_sub_231 : DagTree := DagTree.split p23_ent_229 418011963512 p23_ent_230

private noncomputable def p23_ent_232 : DagTree :=
  DagTree.entry 138566443146 71068815445 279445520672 [(1, .toTable 2)]

private noncomputable def p23_ent_233 : DagTree :=
  DagTree.entry 138566443160 71068815431 279445520672 [(1, .toTable 2)]

private noncomputable def p23_ent_234 : DagTree :=
  DagTree.entry 138566443208 71068815383 279445520672 [(1, .toTable 2)]

private noncomputable def p23_sub_235 : DagTree := DagTree.split p23_ent_233 418011963832 p23_ent_234

private noncomputable def p23_sub_236 : DagTree := DagTree.split p23_ent_232 418011963818 p23_sub_235

private noncomputable def p23_sub_237 : DagTree := DagTree.split p23_sub_231 418011963546 p23_sub_236

private noncomputable def p23_sub_238 : DagTree := DagTree.split p23_sub_228 417999384119 p23_sub_237

noncomputable def p23_chunk_239 : DagTree := p23_sub_238

private noncomputable def p23_ent_240 : DagTree :=
  DagTree.entry 138566459530 71068815701 279445537312 []

private noncomputable def p23_ent_241 : DagTree :=
  DagTree.entry 138566459544 71068815687 279445537312 []

private noncomputable def p23_sub_242 : DagTree := DagTree.split p23_ent_240 418011996842 p23_ent_241

private noncomputable def p23_ent_243 : DagTree :=
  DagTree.entry 138566459592 71068815639 279445537312 []

private noncomputable def p23_ent_244 : DagTree :=
  DagTree.entry 138566443034 71073009733 279449714848 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444349978, opp0 := 71341445189, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444349978, opp0 := 71341445189, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834878490, opp0 := 345950916677, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138834878490, opp0 := 345950916677, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_245 : DagTree := DagTree.split p23_ent_243 418011996904 p23_ent_244

private noncomputable def p23_sub_246 : DagTree := DagTree.split p23_sub_242 418011996856 p23_sub_245

private noncomputable def p23_ent_247 : DagTree :=
  DagTree.entry 138597409157 71037898826 279445570064 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 100516))), (6, .toTable 1)]

private noncomputable def p23_ent_248 : DagTree :=
  DagTree.entry 138597409669 71037898842 279445570592 [(1, .toTable 4)]

private noncomputable def p23_sub_249 : DagTree := DagTree.split p23_ent_247 418042979221 p23_ent_248

private noncomputable def p23_ent_250 : DagTree :=
  DagTree.entry 138597409669 71037964362 279445636112 [(1, .toTable 4)]

private noncomputable def p23_ent_251 : DagTree :=
  DagTree.entry 138616778776 71018528775 279445569632 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p23_ent_252 : DagTree :=
  DagTree.entry 138616778840 71018594311 279445635232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138885214296, opp0 := 71022788615, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138885214296, opp0 := 71022788615, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 71287029767, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 71287029767, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 75313561607, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 75313561607, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 345896501255, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 345896501255, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_253 : DagTree := DagTree.split p23_ent_251 418062348408 p23_ent_252

private noncomputable def p23_sub_254 : DagTree := DagTree.split p23_ent_250 418043045781 p23_sub_253

private noncomputable def p23_sub_255 : DagTree := DagTree.split p23_sub_249 418042980261 p23_sub_254

private noncomputable def p23_sub_256 : DagTree := DagTree.split p23_sub_246 418016157882 p23_sub_255

noncomputable def p23_chunk_257 : DagTree := p23_sub_256

noncomputable def p23_node_258 : DagTree := DagTree.split p23_chunk_239 418011963880 p23_chunk_257

private noncomputable def p23_ent_259 : DagTree :=
  DagTree.entry 138616778840 71022723079 279449764000 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138885214296, opp0 := 71022788615, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138885214296, opp0 := 71022788615, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 71291158535, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 71291158535, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 75317690375, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 524288, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 75317690375, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 345900630023, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 345900630023, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_260 : DagTree :=
  DagTree.entry 138631471112 71003803655 279445536848 []

private noncomputable def p23_sub_261 : DagTree := DagTree.split p23_ent_259 418066542840 p23_ent_260

private noncomputable def p23_ent_262 : DagTree :=
  DagTree.entry 138631471128 71003803719 279445536928 []

private noncomputable def p23_ent_263 : DagTree :=
  DagTree.entry 138631471176 71003803671 279445536928 []

private noncomputable def p23_sub_264 : DagTree := DagTree.split p23_ent_262 418077008056 p23_ent_263

private noncomputable def p23_sub_265 : DagTree := DagTree.split p23_sub_261 418077007960 p23_sub_264

private noncomputable def p23_ent_266 : DagTree :=
  DagTree.entry 138700660760 70938792007 279449714848 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138969096216, opp0 := 345816698951, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138969096216, opp0 := 345816698951, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_267 : DagTree :=
  DagTree.entry 138570637336 71337250823 279718150240 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 71337250887, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 71337250887, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637400, opp0 := 346215157767, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637400, opp0 := 346215157767, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_268 : DagTree := DagTree.split p23_ent_266 418150375608 p23_ent_267

private noncomputable def p23_ent_269 : DagTree :=
  DagTree.entry 138570637322 71337250885 279718150288 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544266, opp0 := 71337250901, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544266, opp0 := 71337250901, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570637338, opp0 := 346215157829, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570637338, opp0 := 346215157829, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_270 : DagTree :=
  DagTree.entry 138585838742 71322043209 279718144032 [(2, .toTable 5)]

private noncomputable def p23_ent_271 : DagTree :=
  DagTree.entry 138597409669 71306334282 279714006032 [(1, .toTable 0)]

private noncomputable def p23_sub_272 : DagTree := DagTree.split p23_ent_270 418303982774 p23_ent_271

private noncomputable def p23_sub_273 : DagTree := DagTree.split p23_ent_269 418288787610 p23_sub_272

private noncomputable def p23_sub_274 : DagTree := DagTree.split p23_sub_268 418288787576 p23_sub_273

private noncomputable def p23_sub_275 : DagTree := DagTree.split p23_sub_265 418077008104 p23_sub_274

noncomputable def p23_chunk_276 : DagTree := p23_sub_275

private noncomputable def p23_ent_277 : DagTree :=
  DagTree.entry 138597409685 71306335306 279714007072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138601603989, opp0 := 71306400842, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138601603989, opp0 := 71306400842, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_ent_278 : DagTree :=
  DagTree.entry 138597475221 71310529610 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 75605496906, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 75605496906, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 688353289109, opp0 := 346188436554, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 688353289109, opp0 := 346188436554, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_279 : DagTree := DagTree.split p23_ent_277 418311416757 p23_ent_278

private noncomputable def p23_ent_280 : DagTree :=
  DagTree.entry 138616778840 71286964231 279714005152 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 71287029767, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138620973144, opp0 := 71287029767, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 71291158535, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 71291158535, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 75581931527, next0 := 284009037984, footprint := 72, threats := ⟨206159216640, 2129920, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 75581931527, next0 := 284009037984, footprint := 55, threats := ⟨3271569603, 6125535, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 346164871175, next0 := 554591977632, footprint := 40, threats := ⟨3222011904, 2392064, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 138616844376, opp0 := 346164871175, next0 := 554591977632, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_281 : DagTree :=
  DagTree.entry 138751004680 71156899847 279718166608 []

private noncomputable def p23_sub_282 : DagTree := DagTree.split p23_ent_280 418330783992 p23_ent_281

private noncomputable def p23_sub_283 : DagTree := DagTree.split p23_sub_279 418315742133 p23_sub_282

private noncomputable def p23_ent_284 : DagTree :=
  DagTree.entry 138751004808 71156899911 279718166800 []

private noncomputable def p23_ent_285 : DagTree :=
  DagTree.entry 138818183703 71089821128 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_286 : DagTree := DagTree.split p23_ent_284 418469171608 p23_ent_285

private noncomputable def p23_ent_287 : DagTree :=
  DagTree.entry 138834894856 71068848135 279714005072 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p23_ent_288 : DagTree :=
  DagTree.entry 138834894920 71068848151 279714005152 []

private noncomputable def p23_ent_289 : DagTree :=
  DagTree.entry 138834894872 71068913671 279714070624 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138839089176, opp0 := 345946820615, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_290 : DagTree := DagTree.split p23_ent_288 418548900072 p23_ent_289

private noncomputable def p23_sub_291 : DagTree := DagTree.split p23_ent_287 418548899928 p23_sub_290

private noncomputable def p23_sub_292 : DagTree := DagTree.split p23_sub_286 418536450615 p23_sub_291

private noncomputable def p23_sub_293 : DagTree := DagTree.split p23_sub_283 418469171288 p23_sub_292

noncomputable def p23_chunk_294 : DagTree := p23_sub_293

noncomputable def p23_node_295 : DagTree := DagTree.split p23_chunk_276 418311415701 p23_chunk_294

noncomputable def p23_node_296 : DagTree := DagTree.split p23_node_258 418062414072 p23_node_295

noncomputable def p23_node_297 : DagTree := DagTree.split p23_node_221 417913562647 p23_node_296

noncomputable def p23_node_298 : DagTree := DagTree.split p23_node_148 417601040058 p23_node_297

private noncomputable def p23_ent_299 : DagTree :=
  DagTree.entry 138834878488 71073009671 279718150240 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712785432, opp0 := 71073009735, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413712785432, opp0 := 71073009735, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834878552, opp0 := 345950916615, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138834878552, opp0 := 345950916615, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_300 : DagTree :=
  DagTree.entry 138834894872 71073042439 279718199392 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 138834960408, opp0 := 345950949383, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_301 : DagTree := DagTree.split p23_ent_299 418553028728 p23_ent_300

private noncomputable def p23_ent_302 : DagTree :=
  DagTree.entry 138850079894 71057802057 279718144032 [(2, .toTable 5)]

private noncomputable def p23_ent_303 : DagTree :=
  DagTree.entry 138865844613 71037899338 279714006032 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 32))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 32965)))]

private noncomputable def p23_sub_304 : DagTree := DagTree.split p23_ent_302 418568223926 p23_ent_303

private noncomputable def p23_sub_305 : DagTree := DagTree.split p23_sub_301 418553094264 p23_sub_304

private noncomputable def p23_ent_306 : DagTree :=
  DagTree.entry 138865844629 71037900362 279714007072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870038933, opp0 := 71037965898, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870038933, opp0 := 71037965898, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865910165, opp0 := 71042094666, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865910165, opp0 := 71042094666, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_307 : DagTree :=
  DagTree.entry 138865845125 71037899866 279714007072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870039429, opp0 := 71037965402, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870039429, opp0 := 71037965402, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865910661, opp0 := 71042094170, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865910661, opp0 := 71042094170, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 98))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 100549)))]

private noncomputable def p23_sub_308 : DagTree := DagTree.split p23_ent_306 418579851701 p23_ent_307

private noncomputable def p23_ent_309 : DagTree :=
  DagTree.entry 138865845637 71037899354 279714007072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870039941, opp0 := 71037964890, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870039941, opp0 := 71037964890, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865911173, opp0 := 71042093658, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865911173, opp0 := 71042093658, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_310 : DagTree :=
  DagTree.entry 138865844629 71037964874 279714071584 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870038933, opp0 := 71037965898, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870038933, opp0 := 71037965898, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865845653, opp0 := 71042159178, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865845653, opp0 := 71042159178, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_311 : DagTree := DagTree.split p23_ent_309 418579852709 p23_ent_310

private noncomputable def p23_sub_312 : DagTree := DagTree.split p23_sub_308 418579852197 p23_sub_311

private noncomputable def p23_sub_313 : DagTree := DagTree.split p23_sub_305 418579850645 p23_sub_312

noncomputable def p23_chunk_314 : DagTree := p23_sub_313

private noncomputable def p23_ent_315 : DagTree :=
  DagTree.entry 138865845125 71037965386 279714072592 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870039429, opp0 := 71037965402, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870039429, opp0 := 71037965402, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865845141, opp0 := 71042159690, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865845141, opp0 := 71042159690, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 96))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 98501)))]

private noncomputable def p23_ent_316 : DagTree :=
  DagTree.entry 138865909893 71037898842 279714070816 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138870104197, opp0 := 71037899098, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138870104197, opp0 := 71037899098, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865910149, opp0 := 71042093146, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865910149, opp0 := 71042093146, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_317 : DagTree := DagTree.split p23_ent_315 418579917717 p23_ent_316

private noncomputable def p23_ent_318 : DagTree :=
  DagTree.entry 138865844613 71042093130 279718199824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865910149, opp0 := 71042093146, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865910149, opp0 := 71042093146, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865844629, opp0 := 71042158666, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865844629, opp0 := 71042158666, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 64))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 65733)))]

private noncomputable def p23_ent_319 : DagTree :=
  DagTree.entry 138865844629 71042093642 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865910165, opp0 := 71042094666, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865910165, opp0 := 71042094666, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138865845653, opp0 := 71042159178, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 138865845653, opp0 := 71042159178, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_320 : DagTree := DagTree.split p23_ent_318 418584044437 p23_ent_319

private noncomputable def p23_sub_321 : DagTree := DagTree.split p23_sub_317 418579980709 p23_sub_320

private noncomputable def p23_ent_322 : DagTree :=
  DagTree.entry 139587268764 69796381507 279193912352 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p23_ent_323 : DagTree :=
  DagTree.entry 139587334300 69796382531 279193978912 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139604111516, opp0 := 69800576835, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139604111516, opp0 := 69800576835, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 74091349827, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 74091349827, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 344674289475, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 344674289475, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_324 : DagTree := DagTree.split p23_ent_322 418781181116 p23_ent_323

private noncomputable def p23_ent_325 : DagTree :=
  DagTree.entry 139588272403 69795316428 279193850912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (2, .toTable 3), (3, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p23_ent_326 : DagTree :=
  DagTree.entry 139587334300 69800575811 279198172192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139604111516, opp0 := 69800576835, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139604111516, opp0 := 69800576835, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 74095543107, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 74095543107, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 344678482755, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 344678482755, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_327 : DagTree :=
  DagTree.entry 139588293774 69799551825 279198107680 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143883261070, opp0 := 69799617361, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 143883261070, opp0 := 69799617361, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143883261070, opp0 := 344677458769, next0 := 558370981920, footprint := 20, threats := ⟨50343936, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 143883261070, opp0 := 344677458769, next0 := 558370981920, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_328 : DagTree := DagTree.split p23_ent_326 418785506492 p23_ent_327

private noncomputable def p23_sub_329 : DagTree := DagTree.split p23_ent_325 418782123315 p23_sub_328

private noncomputable def p23_sub_330 : DagTree := DagTree.split p23_sub_324 418781313212 p23_sub_329

private noncomputable def p23_sub_331 : DagTree := DagTree.split p23_sub_321 418584044981 p23_sub_330

noncomputable def p23_chunk_332 : DagTree := p23_sub_331

noncomputable def p23_node_333 : DagTree := DagTree.split p23_chunk_314 418579916213 p23_chunk_332

private noncomputable def p23_ent_334 : DagTree :=
  DagTree.entry 139591463052 69796381507 279198106640 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_335 : DagTree :=
  DagTree.entry 139591463068 69796382531 279198107680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139608240284, opp0 := 69796448067, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139608240284, opp0 := 69796448067, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 74091349827, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 74091349827, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 344674289475, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139591528604, opp0 := 344674289475, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_336 : DagTree := DagTree.split p23_ent_334 418789569692 p23_ent_335

private noncomputable def p23_ent_337 : DagTree :=
  DagTree.entry 139591464076 69796381523 279198107680 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139608241292, opp0 := 69796447059, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139608241292, opp0 := 69796447059, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591529612, opp0 := 74091348819, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139591529612, opp0 := 74091348819, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591529612, opp0 := 344674288467, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139591529612, opp0 := 344674288467, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_338 : DagTree :=
  DagTree.entry 139591463068 69796447043 279198172192 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139608240284, opp0 := 69796448067, next0 := 279214950432, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139608240284, opp0 := 69796448067, next0 := 279214950432, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 74091414339, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 74091414339, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 344674353987, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 344674353987, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_339 : DagTree := DagTree.split p23_ent_337 418789571756 p23_ent_338

private noncomputable def p23_sub_340 : DagTree := DagTree.split p23_sub_336 418789570748 p23_sub_339

private noncomputable def p23_ent_341 : DagTree :=
  DagTree.entry 139592466707 69795320524 279198049312 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p23_ent_342 : DagTree :=
  DagTree.entry 139588293774 69812134737 279210690592 [(4, .toTable 5)]

private noncomputable def p23_sub_343 : DagTree := DagTree.split p23_ent_341 418790516019 p23_ent_342

private noncomputable def p23_ent_344 : DagTree :=
  DagTree.entry 139592488078 69812200273 279214950432 [(4, .toTable 5)]

private noncomputable def p23_ent_345 : DagTree :=
  DagTree.entry 139592488090 69812200261 279214950432 [(4, .toTable 5)]

private noncomputable def p23_ent_346 : DagTree :=
  DagTree.entry 139605049619 69799510732 279214822432 [(4, .toTable 4)]

private noncomputable def p23_sub_347 : DagTree := DagTree.split p23_ent_345 418807438522 p23_ent_346

private noncomputable def p23_sub_348 : DagTree := DagTree.split p23_ent_344 418807438510 p23_sub_347

private noncomputable def p23_sub_349 : DagTree := DagTree.split p23_sub_343 418798984366 p23_sub_348

private noncomputable def p23_sub_350 : DagTree := DagTree.split p23_sub_340 418789635260 p23_sub_349

noncomputable def p23_chunk_351 : DagTree := p23_sub_350

private noncomputable def p23_ent_352 : DagTree :=
  DagTree.entry 139623432410 69814808581 279248503072 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 5)]

private noncomputable def p23_ent_353 : DagTree :=
  DagTree.entry 139638112471 69867237640 279315612192 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047063, opp0 := 74162204936, next0 := 292200514080, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148228047063, opp0 := 74162204936, next0 := 292200514080, footprint := 31, threats := ⟨51130563, 6158303, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_sub_354 : DagTree := DagTree.split p23_ent_352 418871935482 p23_ent_353

private noncomputable def p23_ent_355 : DagTree :=
  DagTree.entry 139642306773 69863043338 279315612192 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 4)]

private noncomputable def p23_ent_356 : DagTree :=
  DagTree.entry 139672158483 69833065164 279315485728 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139672162579, opp0 := 69833066188, next0 := 279315490848, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139672162579, opp0 := 69833066188, next0 := 279315490848, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139672159507, opp0 := 69833069260, next0 := 279315490848, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139672159507, opp0 := 69833069260, next0 := 279315490848, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p23_sub_357 : DagTree := DagTree.split p23_ent_355 418957918965 p23_ent_356

private noncomputable def p23_sub_358 : DagTree := DagTree.split p23_sub_354 418953724663 p23_sub_357

private noncomputable def p23_ent_359 : DagTree :=
  DagTree.entry 139621355714 70013952257 279445570052 [(0, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 100516))), (6, .toMirror 5)]

private noncomputable def p23_ent_360 : DagTree :=
  DagTree.entry 139621355738 70018146565 279449764384 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p23_sub_361 : DagTree := DagTree.split p23_ent_359 419066925766 p23_ent_360

private noncomputable def p23_ent_362 : DagTree :=
  DagTree.entry 139621421250 70018146561 279449829892 [(0, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 164))), (6, .toMirror 5)]

private noncomputable def p23_ent_363 : DagTree :=
  DagTree.entry 139625550018 70013952261 279449764360 [(0, .toTable 4), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_364 : DagTree :=
  DagTree.entry 139625550018 70014017793 279449829892 [(0, .toTable 4), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_365 : DagTree := DagTree.split p23_ent_363 419075314378 p23_ent_364

private noncomputable def p23_sub_366 : DagTree := DagTree.split p23_ent_362 419071251142 p23_sub_365

private noncomputable def p23_sub_367 : DagTree := DagTree.split p23_sub_361 419071120122 p23_sub_366

private noncomputable def p23_sub_368 : DagTree := DagTree.split p23_sub_358 418987644211 p23_sub_367

noncomputable def p23_chunk_369 : DagTree := p23_sub_368

noncomputable def p23_node_370 : DagTree := DagTree.split p23_chunk_351 418819872051 p23_chunk_369

noncomputable def p23_node_371 : DagTree := DagTree.split p23_node_333 418786401454 p23_node_370

private noncomputable def p23_ent_372 : DagTree :=
  DagTree.entry 139625550534 70014018825 279449831440 [(0, .toTable 4), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_373 : DagTree :=
  DagTree.entry 139638089156 70001365507 279449716744 []

private noncomputable def p23_sub_374 : DagTree := DagTree.split p23_ent_372 419075381974 p23_ent_373

private noncomputable def p23_ent_375 : DagTree :=
  DagTree.entry 139642307285 69997261066 279449830432 [(1, .toTable 4)]

private noncomputable def p23_ent_376 : DagTree :=
  DagTree.entry 139672159507 69967282892 279449704480 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139940594963, opp0 := 69967286988, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139940594963, opp0 := 69967286988, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139672163603, opp0 := 70235718348, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139672163603, opp0 := 70235718348, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_sub_377 : DagTree := DagTree.split p23_ent_375 419092137717 p23_ent_376

private noncomputable def p23_sub_378 : DagTree := DagTree.split p23_sub_374 419087805900 p23_sub_377

private noncomputable def p23_ent_379 : DagTree :=
  DagTree.entry 139776508108 69862962947 279449733136 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_380 : DagTree :=
  DagTree.entry 139776508108 69862994195 279449764384 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_381 : DagTree := DagTree.split p23_ent_379 419226241244 p23_ent_380

private noncomputable def p23_ent_382 : DagTree :=
  DagTree.entry 139776508108 69862994691 279449764880 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_383 : DagTree :=
  DagTree.entry 139776540876 69862962963 279449765920 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_384 : DagTree :=
  DagTree.entry 139776508108 69863059715 279449829904 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_385 : DagTree := DagTree.split p23_ent_383 419226306796 p23_ent_384

private noncomputable def p23_sub_386 : DagTree := DagTree.split p23_ent_382 419226272988 p23_sub_385

private noncomputable def p23_sub_387 : DagTree := DagTree.split p23_sub_381 419226272492 p23_sub_386

private noncomputable def p23_sub_388 : DagTree := DagTree.split p23_sub_378 419121863987 p23_sub_387

noncomputable def p23_chunk_389 : DagTree := p23_sub_388

private noncomputable def p23_ent_390 : DagTree :=
  DagTree.entry 139776524995 69863044364 279449831440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_391 : DagTree :=
  DagTree.entry 139776524997 69863044362 279449831440 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_392 : DagTree := DagTree.split p23_ent_390 419226356435 p23_ent_391

private noncomputable def p23_ent_393 : DagTree :=
  DagTree.entry 139621421274 70286582021 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148211355866, opp0 := 74581549317, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148211355866, opp0 := 74581549317, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_ent_394 : DagTree :=
  DagTree.entry 139621421762 70286582017 279718265860 [(1, .toTable 0)]

private noncomputable def p23_sub_395 : DagTree := DagTree.split p23_ent_393 419339686650 p23_ent_394

private noncomputable def p23_sub_396 : DagTree := DagTree.split p23_sub_392 419226356437 p23_sub_395

private noncomputable def p23_ent_397 : DagTree :=
  DagTree.entry 139621421766 70286583041 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148211356358, opp0 := 74581550337, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 6291456, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148211356358, opp0 := 74581550337, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 1963999, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p23_ent_398 : DagTree :=
  DagTree.entry 139621421782 70286583049 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148211356374, opp0 := 74581550345, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148211356374, opp0 := 74581550345, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p23_sub_399 : DagTree := DagTree.split p23_ent_397 419339688654 p23_ent_398

private noncomputable def p23_ent_400 : DagTree :=
  DagTree.entry 139623473243 70284529668 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148213407835, opp0 := 74579496964, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148213407835, opp0 := 74579496964, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_401 : DagTree :=
  DagTree.entry 139623473245 70284529666 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148213407837, opp0 := 74579496962, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148213407837, opp0 := 74579496962, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_402 : DagTree :=
  DagTree.entry 139623474843 70284529988 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148213409435, opp0 := 74579497284, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148213409435, opp0 := 74579497284, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_403 : DagTree := DagTree.split p23_ent_401 419341738237 p23_ent_402

private noncomputable def p23_sub_404 : DagTree := DagTree.split p23_ent_400 419341738235 p23_sub_403

private noncomputable def p23_sub_405 : DagTree := DagTree.split p23_sub_399 419339688694 p23_sub_404

private noncomputable def p23_sub_406 : DagTree := DagTree.split p23_sub_396 419339687622 p23_sub_405

noncomputable def p23_chunk_407 : DagTree := p23_sub_406

noncomputable def p23_node_408 : DagTree := DagTree.split p23_chunk_389 419226338012 p23_chunk_407

private noncomputable def p23_ent_409 : DagTree :=
  DagTree.entry 139625517079 70282387528 279718166688 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148215451671, opp0 := 74577354824, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148215451671, opp0 := 74577354824, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_ent_410 : DagTree :=
  DagTree.entry 139625550018 70282387713 279718199812 [(0, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_411 : DagTree := DagTree.split p23_ent_409 419343683767 p23_ent_410

private noncomputable def p23_ent_412 : DagTree :=
  DagTree.entry 139625550530 70282388737 279718201348 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_413 : DagTree :=
  DagTree.entry 139625518798 70282486033 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_414 : DagTree := DagTree.split p23_ent_412 419343751878 p23_ent_413

private noncomputable def p23_sub_415 : DagTree := DagTree.split p23_sub_411 419343749830 p23_sub_414

private noncomputable def p23_ent_416 : DagTree :=
  DagTree.entry 139625518806 70282486025 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_417 : DagTree :=
  DagTree.entry 139625550530 70282453249 279718265860 [(1, .toTable 0)]

private noncomputable def p23_sub_418 : DagTree := DagTree.split p23_ent_416 419343785718 p23_ent_417

private noncomputable def p23_ent_419 : DagTree :=
  DagTree.entry 139625550534 70282454273 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_420 : DagTree :=
  DagTree.entry 139625550550 70282454281 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_421 : DagTree :=
  DagTree.entry 139625550554 70282454277 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_422 : DagTree := DagTree.split p23_ent_420 419343817462 p23_ent_421

private noncomputable def p23_sub_423 : DagTree := DagTree.split p23_ent_419 419343817422 p23_sub_422

private noncomputable def p23_sub_424 : DagTree := DagTree.split p23_sub_418 419343816390 p23_sub_423

private noncomputable def p23_sub_425 : DagTree := DagTree.split p23_sub_415 419343785710 p23_sub_424

noncomputable def p23_chunk_426 : DagTree := p23_sub_425

private noncomputable def p23_ent_427 : DagTree :=
  DagTree.entry 139625582615 70282420296 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148215517207, opp0 := 74577387592, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148215517207, opp0 := 74577387592, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_ent_428 : DagTree :=
  DagTree.entry 139625584330 70282420501 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_429 : DagTree := DagTree.split p23_ent_427 419343847607 p23_ent_428

private noncomputable def p23_ent_430 : DagTree :=
  DagTree.entry 139625599639 70282405192 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_431 : DagTree :=
  DagTree.entry 139625599643 70282405188 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_432 : DagTree := DagTree.split p23_ent_430 419343866551 p23_ent_431

private noncomputable def p23_sub_433 : DagTree := DagTree.split p23_sub_429 419343851242 p23_sub_432

private noncomputable def p23_ent_434 : DagTree :=
  DagTree.entry 139625615554 70282387717 279718265352 [(0, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_435 : DagTree :=
  DagTree.entry 139625616066 70282387725 279718265872 [(1, .toTable 0)]

private noncomputable def p23_sub_436 : DagTree := DagTree.split p23_ent_434 419343880906 p23_ent_435

private noncomputable def p23_ent_437 : DagTree :=
  DagTree.entry 139625615962 70282388869 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_438 : DagTree :=
  DagTree.entry 139625616007 70282388824 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_439 : DagTree :=
  DagTree.entry 139625616066 70282388741 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_440 : DagTree := DagTree.split p23_ent_438 419343882919 p23_ent_439

private noncomputable def p23_sub_441 : DagTree := DagTree.split p23_ent_437 419343882874 p23_sub_440

private noncomputable def p23_sub_442 : DagTree := DagTree.split p23_sub_436 419343881938 p23_sub_441

private noncomputable def p23_sub_443 : DagTree := DagTree.split p23_sub_433 419343866555 p23_sub_442

noncomputable def p23_chunk_444 : DagTree := p23_sub_443

noncomputable def p23_node_445 : DagTree := DagTree.split p23_chunk_426 419343817466 p23_chunk_444

noncomputable def p23_node_446 : DagTree := DagTree.split p23_node_408 419341741755 p23_node_445

noncomputable def p23_node_447 : DagTree := DagTree.split p23_node_371 419075379910 p23_node_446

private noncomputable def p23_ent_448 : DagTree :=
  DagTree.entry 139625616082 70282388749 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_449 : DagTree :=
  DagTree.entry 139627618382 70280384529 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148217552974, opp0 := 74575351825, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148217552974, opp0 := 74575351825, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_sub_450 : DagTree := DagTree.split p23_ent_448 419343882994 p23_ent_449

private noncomputable def p23_ent_451 : DagTree :=
  DagTree.entry 139627618390 70280384521 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148217552982, opp0 := 74575351817, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148217552982, opp0 := 74575351817, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_ent_452 : DagTree :=
  DagTree.entry 139627618394 70280384517 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148217552986, opp0 := 74575351813, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148217552986, opp0 := 74575351813, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_sub_453 : DagTree := DagTree.split p23_ent_451 419345883382 p23_ent_452

private noncomputable def p23_sub_454 : DagTree := DagTree.split p23_sub_450 419345883374 p23_sub_453

private noncomputable def p23_ent_455 : DagTree :=
  DagTree.entry 139638089154 70269800961 279718152196 [(5, .toTable 5), (6, .toTable 0)]

private noncomputable def p23_ent_456 : DagTree :=
  DagTree.entry 139642307287 70265697544 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_457 : DagTree := DagTree.split p23_ent_455 419356241350 p23_ent_456

private noncomputable def p23_ent_458 : DagTree :=
  DagTree.entry 139654378204 70253560067 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139654443740, opp0 := 70253561091, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139654443740, opp0 := 70253561091, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139654379228, opp0 := 70253625603, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 139654379228, opp0 := 70253625603, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_459 : DagTree :=
  DagTree.entry 139745068229 70162936578 279718266888 []

private noncomputable def p23_sub_460 : DagTree := DagTree.split p23_ent_458 419372578556 p23_ent_459

private noncomputable def p23_sub_461 : DagTree := DagTree.split p23_sub_457 419360574199 p23_sub_460

private noncomputable def p23_sub_462 : DagTree := DagTree.split p23_sub_454 419345883386 p23_sub_461

noncomputable def p23_chunk_463 : DagTree := p23_sub_462

private noncomputable def p23_ent_464 : DagTree :=
  DagTree.entry 139745068245 70162936586 279718266912 []

private noncomputable def p23_ent_465 : DagTree :=
  DagTree.entry 139757691547 70150313284 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148347626139, opp0 := 74445280580, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148347626139, opp0 := 74445280580, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_466 : DagTree := DagTree.split p23_ent_464 419463335157 p23_ent_465

private noncomputable def p23_ent_467 : DagTree :=
  DagTree.entry 139757692558 70150312273 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148347627150, opp0 := 74445279569, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148347627150, opp0 := 74445279569, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_468 : DagTree :=
  DagTree.entry 139757707278 70150295633 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148347641870, opp0 := 74445262929, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148347641870, opp0 := 74445262929, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_sub_469 : DagTree := DagTree.split p23_ent_467 419475959470 p23_ent_468

private noncomputable def p23_sub_470 : DagTree := DagTree.split p23_sub_466 419475958459 p23_sub_469

private noncomputable def p23_ent_471 : DagTree :=
  DagTree.entry 139757707926 70150296905 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148347642518, opp0 := 74445264201, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148347642518, opp0 := 74445264201, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_472 : DagTree :=
  DagTree.entry 139761821338 70146183493 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_473 : DagTree := DagTree.split p23_ent_471 419475974838 p23_ent_472

private noncomputable def p23_ent_474 : DagTree :=
  DagTree.entry 139761836186 70146167109 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_475 : DagTree :=
  DagTree.entry 139761836694 70146168137 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_476 : DagTree :=
  DagTree.entry 139761902210 70146102597 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_477 : DagTree := DagTree.split p23_ent_475 419480103606 p23_ent_476

private noncomputable def p23_sub_478 : DagTree := DagTree.split p23_ent_474 419480101562 p23_sub_477

private noncomputable def p23_sub_479 : DagTree := DagTree.split p23_sub_473 419480088250 p23_sub_478

private noncomputable def p23_sub_480 : DagTree := DagTree.split p23_sub_470 419475972270 p23_sub_479

noncomputable def p23_chunk_481 : DagTree := p23_sub_480

noncomputable def p23_node_482 : DagTree := DagTree.split p23_chunk_463 419463335117 p23_chunk_481

private noncomputable def p23_ent_483 : DagTree :=
  DagTree.entry 139761902226 70146102605 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_484 : DagTree :=
  DagTree.entry 139761903234 70146101597 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_485 : DagTree := DagTree.split p23_ent_483 419480169138 p23_ent_484

private noncomputable def p23_ent_486 : DagTree :=
  DagTree.entry 139761903236 70146101595 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_487 : DagTree :=
  DagTree.entry 139772412108 70135591187 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148362346700, opp0 := 74430558483, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148362346700, opp0 := 74430558483, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 4061151, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p23_sub_488 : DagTree := DagTree.split p23_ent_486 419480170148 p23_ent_487

private noncomputable def p23_sub_489 : DagTree := DagTree.split p23_sub_485 419480170146 p23_sub_488

private noncomputable def p23_ent_490 : DagTree :=
  DagTree.entry 139774509258 70133495573 279718266912 [(6, .toTable 6)]

private noncomputable def p23_ent_491 : DagTree :=
  DagTree.entry 139774509506 70133495325 279718266912 [(6, .toMirror 6)]

private noncomputable def p23_sub_492 : DagTree := DagTree.split p23_ent_490 419492776170 p23_ent_491

private noncomputable def p23_ent_493 : DagTree :=
  DagTree.entry 139776508108 70131396883 279718167072 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_494 : DagTree :=
  DagTree.entry 139776508108 70131429635 279718199824 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_495 : DagTree :=
  DagTree.entry 139776540876 70131398403 279718201360 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_496 : DagTree := DagTree.split p23_ent_494 419494707932 p23_ent_495

private noncomputable def p23_sub_497 : DagTree := DagTree.split p23_ent_493 419494675180 p23_sub_496

private noncomputable def p23_sub_498 : DagTree := DagTree.split p23_sub_492 419492776418 p23_sub_497

private noncomputable def p23_sub_499 : DagTree := DagTree.split p23_sub_489 419490677484 p23_sub_498

noncomputable def p23_chunk_500 : DagTree := p23_sub_499

private noncomputable def p23_ent_501 : DagTree :=
  DagTree.entry 139776524995 70131479812 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_502 : DagTree :=
  DagTree.entry 139776524997 70131479810 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_503 : DagTree := DagTree.split p23_ent_501 419494791883 p23_ent_502

private noncomputable def p23_ent_504 : DagTree :=
  DagTree.entry 139778606276 70129398531 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_505 : DagTree :=
  DagTree.entry 139778606292 70129398539 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_506 : DagTree := DagTree.split p23_ent_504 419496873164 p23_ent_505

private noncomputable def p23_sub_507 : DagTree := DagTree.split p23_sub_503 419494791885 p23_sub_506

private noncomputable def p23_ent_508 : DagTree :=
  DagTree.entry 139778638028 70129366803 279718266912 []

private noncomputable def p23_ent_509 : DagTree :=
  DagTree.entry 139778638036 70129366795 279718266912 []

private noncomputable def p23_sub_510 : DagTree := DagTree.split p23_ent_508 419496904940 p23_ent_509

private noncomputable def p23_ent_511 : DagTree :=
  DagTree.entry 139778671816 70129333015 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_512 : DagTree :=
  DagTree.entry 139778703556 70129301275 279718266912 []

private noncomputable def p23_ent_513 : DagTree :=
  DagTree.entry 139824746504 70078996487 279714005072 []

private noncomputable def p23_sub_514 : DagTree := DagTree.split p23_ent_512 419496970468 p23_ent_513

private noncomputable def p23_sub_515 : DagTree := DagTree.split p23_ent_511 419496938728 p23_sub_514

private noncomputable def p23_sub_516 : DagTree := DagTree.split p23_sub_510 419496904948 p23_sub_515

private noncomputable def p23_sub_517 : DagTree := DagTree.split p23_sub_507 419496873204 p23_sub_516

noncomputable def p23_chunk_518 : DagTree := p23_sub_517

noncomputable def p23_node_519 : DagTree := DagTree.split p23_chunk_500 419494742236 p23_chunk_518

noncomputable def p23_node_520 : DagTree := DagTree.split p23_node_482 419480169098 p23_node_519

private noncomputable def p23_ent_521 : DagTree :=
  DagTree.entry 139828932614 70079070409 279718265104 [(5, .toTable 5)]

private noncomputable def p23_ent_522 : DagTree :=
  DagTree.entry 139889791194 70018212101 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_523 : DagTree := DagTree.split p23_ent_521 419547197718 p23_ent_522

private noncomputable def p23_ent_524 : DagTree :=
  DagTree.entry 139889856706 70018146565 279718265352 [(0, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_525 : DagTree :=
  DagTree.entry 139889857218 70018146573 279718265872 [(1, .toTable 0)]

private noncomputable def p23_sub_526 : DagTree := DagTree.split p23_ent_524 419608122058 p23_ent_525

private noncomputable def p23_sub_527 : DagTree := DagTree.split p23_sub_523 419608056570 p23_sub_526

private noncomputable def p23_ent_528 : DagTree :=
  DagTree.entry 139889857234 70018147597 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_529 : DagTree :=
  DagTree.entry 139891843163 70016159748 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148481777755, opp0 := 74311127044, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148481777755, opp0 := 74311127044, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_sub_530 : DagTree := DagTree.split p23_ent_528 419608124146 p23_ent_529

private noncomputable def p23_ent_531 : DagTree :=
  DagTree.entry 139891843165 70016159746 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148481777757, opp0 := 74311127042, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148481777757, opp0 := 74311127042, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_532 : DagTree :=
  DagTree.entry 139891909275 70016095556 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_533 : DagTree :=
  DagTree.entry 139893985474 70013952269 279718199824 [(0, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_534 : DagTree := DagTree.split p23_ent_532 419610176187 p23_ent_533

private noncomputable def p23_sub_535 : DagTree := DagTree.split p23_ent_531 419610108157 p23_sub_534

private noncomputable def p23_sub_536 : DagTree := DagTree.split p23_sub_530 419610108155 p23_sub_535

private noncomputable def p23_sub_537 : DagTree := DagTree.split p23_sub_527 419608123090 p23_sub_536

noncomputable def p23_chunk_538 : DagTree := p23_sub_537

private noncomputable def p23_ent_539 : DagTree :=
  DagTree.entry 139893952535 70014050376 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148483887127, opp0 := 74309017672, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148483887127, opp0 := 74309017672, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_540 : DagTree :=
  DagTree.entry 139893985415 70014017880 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_541 : DagTree := DagTree.split p23_ent_539 419612217527 p23_ent_540

private noncomputable def p23_ent_542 : DagTree :=
  DagTree.entry 139893985474 70014017797 279718265352 [(0, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_543 : DagTree :=
  DagTree.entry 139893985986 70014017805 279718265872 [(1, .toTable 0)]

private noncomputable def p23_sub_544 : DagTree := DagTree.split p23_ent_542 419612250826 p23_ent_543

private noncomputable def p23_sub_545 : DagTree := DagTree.split p23_sub_541 419612250791 p23_sub_544

private noncomputable def p23_ent_546 : DagTree :=
  DagTree.entry 139893985990 70014018841 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_547 : DagTree :=
  DagTree.entry 139893985994 70014018837 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_548 : DagTree := DagTree.split p23_ent_546 419612252902 p23_ent_547

private noncomputable def p23_ent_549 : DagTree :=
  DagTree.entry 139893986002 70014018829 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_550 : DagTree :=
  DagTree.entry 139894051010 70013952285 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_551 : DagTree :=
  DagTree.entry 139906547927 70001455368 279718265376 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 1)]

private noncomputable def p23_sub_552 : DagTree := DagTree.split p23_ent_550 419612316386 p23_ent_551

private noncomputable def p23_sub_553 : DagTree := DagTree.split p23_ent_549 419612252914 p23_sub_552

private noncomputable def p23_sub_554 : DagTree := DagTree.split p23_sub_548 419612252906 p23_sub_553

private noncomputable def p23_sub_555 : DagTree := DagTree.split p23_sub_545 419612251858 p23_sub_554

noncomputable def p23_chunk_556 : DagTree := p23_sub_555

noncomputable def p23_node_557 : DagTree := DagTree.split p23_chunk_538 419612185298 p23_chunk_556

private noncomputable def p23_ent_558 : DagTree :=
  DagTree.entry 139908612550 69999269401 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148498547142, opp0 := 74294236697, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148498547142, opp0 := 74294236697, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p23_ent_559 : DagTree :=
  DagTree.entry 139910742725 69997262082 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_sub_560 : DagTree := DagTree.split p23_ent_558 419626756582 p23_ent_559

private noncomputable def p23_ent_561 : DagTree :=
  DagTree.entry 139910742727 69997262104 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_ent_562 : DagTree :=
  DagTree.entry 139910742741 69997262090 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_563 : DagTree := DagTree.split p23_ent_561 419629009639 p23_ent_562

private noncomputable def p23_sub_564 : DagTree := DagTree.split p23_sub_560 419629009613 p23_sub_563

private noncomputable def p23_ent_565 : DagTree :=
  DagTree.entry 140013502661 69894502146 279718266888 []

private noncomputable def p23_ent_566 : DagTree :=
  DagTree.entry 140013502677 69894502154 279718266912 []

private noncomputable def p23_sub_567 : DagTree := DagTree.split p23_ent_565 419731769549 p23_ent_566

private noncomputable def p23_ent_568 : DagTree :=
  DagTree.entry 140013503697 69894501134 279718266912 []

private noncomputable def p23_ent_569 : DagTree :=
  DagTree.entry 140026062490 69881942341 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_570 : DagTree :=
  DagTree.entry 140026126990 69881877841 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_571 : DagTree := DagTree.split p23_ent_569 419744329402 p23_ent_570

private noncomputable def p23_sub_572 : DagTree := DagTree.split p23_ent_568 419731770609 p23_sub_571

private noncomputable def p23_sub_573 : DagTree := DagTree.split p23_sub_567 419731769589 p23_sub_572

private noncomputable def p23_sub_574 : DagTree := DagTree.split p23_sub_564 419629009653 p23_sub_573

noncomputable def p23_chunk_575 : DagTree := p23_sub_574

private noncomputable def p23_ent_576 : DagTree :=
  DagTree.entry 140040782028 69867221267 279718265376 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148630716620, opp0 := 74162188563, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148630716620, opp0 := 74162188563, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_577 : DagTree :=
  DagTree.entry 140042862790 69865142017 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p23_sub_578 : DagTree := DagTree.split p23_ent_576 419759047404 p23_ent_577

private noncomputable def p23_ent_579 : DagTree :=
  DagTree.entry 140042862806 69865142025 279718266912 [(6, .toTable 6)]

private noncomputable def p23_ent_580 : DagTree :=
  DagTree.entry 140042928322 69865076485 279718266888 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p23_sub_581 : DagTree := DagTree.split p23_ent_579 419761129718 p23_ent_580

private noncomputable def p23_sub_582 : DagTree := DagTree.split p23_sub_578 419761129678 p23_sub_581

private noncomputable def p23_ent_583 : DagTree :=
  DagTree.entry 140042928338 69865076493 279718266912 [(6, .toTable 6)]

private noncomputable def p23_ent_584 : DagTree :=
  DagTree.entry 140044960465 69863044366 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_585 : DagTree := DagTree.split p23_ent_583 419761195250 p23_ent_584

private noncomputable def p23_ent_586 : DagTree :=
  DagTree.entry 140662035598 68742652753 279214950432 [(4, .toTable 5)]

private noncomputable def p23_ent_587 : DagTree :=
  DagTree.entry 140662035598 68772012881 279244310560 [(3, .toTable 5), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p23_ent_588 : DagTree :=
  DagTree.entry 140662035598 68776141649 279248439328 [(2, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p23_sub_589 : DagTree := DagTree.split p23_ent_587 419906346158 p23_ent_588

private noncomputable def p23_sub_590 : DagTree := DagTree.split p23_ent_586 419876986030 p23_sub_589

private noncomputable def p23_sub_591 : DagTree := DagTree.split p23_sub_585 419763227377 p23_sub_590

private noncomputable def p23_sub_592 : DagTree := DagTree.split p23_sub_582 419761195210 p23_sub_591

noncomputable def p23_chunk_593 : DagTree := p23_sub_592

noncomputable def p23_node_594 : DagTree := DagTree.split p23_chunk_575 419744393902 p23_chunk_593

noncomputable def p23_node_595 : DagTree := DagTree.split p23_node_557 419624813303 p23_node_594

noncomputable def p23_node_596 : DagTree := DagTree.split p23_node_520 419538751576 p23_node_595

noncomputable def p23_node_597 : DagTree := DagTree.split p23_node_447 419343882954 p23_node_596

noncomputable def p23_node_598 : DagTree := DagTree.split p23_node_298 418548965496 p23_node_597

private noncomputable def p23_ent_599 : DagTree :=
  DagTree.entry 140745383944 68753575943 279309221968 [(0, .toTable 5), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 5), (3, .toTable 5), (4, .toTable 5), (5, .toTable 6), (6, .toMirror 6)]

private noncomputable def p23_ent_600 : DagTree :=
  DagTree.entry 140744892549 68890415434 279445570064 [(0, .toTable 3), (1, .toTable 0), (2, .toTable 0), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 100516))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 100548)))]

private noncomputable def p23_sub_601 : DagTree := DagTree.split p23_ent_599 420054605912 p23_ent_600

private noncomputable def p23_ent_602 : DagTree :=
  DagTree.entry 140744892565 68890415946 279445570592 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341)))]

private noncomputable def p23_ent_603 : DagTree :=
  DagTree.entry 140744892549 68890480714 279445635344 [(0, .toTable 3), (1, .toTable 0), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_sub_604 : DagTree := DagTree.split p23_ent_602 420190463157 p23_ent_603

private noncomputable def p23_sub_605 : DagTree := DagTree.split p23_sub_601 420190462613 p23_sub_604

private noncomputable def p23_ent_606 : DagTree :=
  DagTree.entry 140744892565 68890480970 279445635616 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341)))]

private noncomputable def p23_ent_607 : DagTree :=
  DagTree.entry 140744893589 68890481482 279445637152 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013329045, opp0 := 68894675786, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013329045, opp0 := 68894675786, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749087893, opp0 := 69158916938, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749087893, opp0 := 69158916938, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341)))]

private noncomputable def p23_sub_608 : DagTree := DagTree.split p23_ent_606 420190528181 p23_ent_607

private noncomputable def p23_ent_609 : DagTree :=
  DagTree.entry 140744958101 68890416970 279445637152 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013393557, opp0 := 68894611274, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013393557, opp0 := 68894611274, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749152405, opp0 := 69158852426, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749152405, opp0 := 69158852426, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 134341)))]

private noncomputable def p23_ent_610 : DagTree :=
  DagTree.entry 140749086853 68890415450 279449764384 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_611 : DagTree := DagTree.split p23_ent_609 420190595253 p23_ent_610

private noncomputable def p23_sub_612 : DagTree := DagTree.split p23_sub_608 420190530741 p23_sub_611

private noncomputable def p23_sub_613 : DagTree := DagTree.split p23_sub_605 420190527893 p23_sub_612

noncomputable def p23_chunk_614 : DagTree := p23_sub_613

private noncomputable def p23_ent_615 : DagTree :=
  DagTree.entry 140749087877 68890415962 279449765920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017523333, opp0 := 68890481498, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017523333, opp0 := 68890481498, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749153413, opp0 := 69158851418, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749153413, opp0 := 69158851418, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_616 : DagTree :=
  DagTree.entry 140749086853 68890480730 279449829664 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_617 : DagTree := DagTree.split p23_ent_615 420198853797 p23_ent_616

private noncomputable def p23_ent_618 : DagTree :=
  DagTree.entry 140796253326 68843250513 279449765920 [(2, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 69111685969, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 69111685969, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 73138217809, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 73138217809, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 343721157457, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 140796318862, opp0 := 343721157457, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_619 : DagTree :=
  DagTree.entry 140829266120 68810186759 279449714960 [(0, .toTable 2), (1, .toTable 5), (4, .toTable 2), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p23_sub_620 : DagTree := DagTree.split p23_ent_618 420246019246 p23_ent_619

private noncomputable def p23_sub_621 : DagTree := DagTree.split p23_sub_617 420198916517 p23_sub_620

private noncomputable def p23_ent_622 : DagTree :=
  DagTree.entry 140829282504 68810186775 279449731360 [(2, .toTable 1)]

private noncomputable def p23_ent_623 : DagTree :=
  DagTree.entry 140829282760 68810219543 279449764384 [(1, .toTable 1)]

private noncomputable def p23_sub_624 : DagTree := DagTree.split p23_ent_622 420279013864 p23_ent_623

private noncomputable def p23_ent_625 : DagTree :=
  DagTree.entry 140829283784 68810220055 279449765920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141097719240, opp0 := 68810285591, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 141097719240, opp0 := 68810285591, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 69078655511, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 69078655511, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 73105187351, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 73105187351, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 343688126999, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2138624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 140829349320, opp0 := 343688126999, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6116831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_626 : DagTree :=
  DagTree.entry 140697231895 69210772936 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149287166487, opp0 := 73505740232, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149287166487, opp0 := 73505740232, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p23_ent_627 : DagTree :=
  DagTree.entry 140699267607 69208737224 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_628 : DagTree := DagTree.split p23_ent_626 420415498807 p23_ent_627

private noncomputable def p23_sub_629 : DagTree := DagTree.split p23_ent_625 420279049704 p23_sub_628

private noncomputable def p23_sub_630 : DagTree := DagTree.split p23_sub_624 420279047144 p23_sub_629

private noncomputable def p23_sub_631 : DagTree := DagTree.split p23_sub_621 420278981080 p23_sub_630

noncomputable def p23_chunk_632 : DagTree := p23_sub_631

noncomputable def p23_node_633 : DagTree := DagTree.split p23_chunk_614 420198851237 p23_chunk_632

private noncomputable def p23_ent_634 : DagTree :=
  DagTree.entry 140699267611 69208737220 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_635 : DagTree :=
  DagTree.entry 140699268613 69208736194 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_sub_636 : DagTree := DagTree.split p23_ent_634 420417534523 p23_ent_635

private noncomputable def p23_ent_637 : DagTree :=
  DagTree.entry 140699268619 69208736212 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_638 : DagTree :=
  DagTree.entry 140699268629 69208736202 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_639 : DagTree := DagTree.split p23_ent_637 420417535531 p23_ent_638

private noncomputable def p23_sub_640 : DagTree := DagTree.split p23_sub_636 420417535501 p23_sub_639

private noncomputable def p23_ent_641 : DagTree :=
  DagTree.entry 140699333125 69208671682 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_ent_642 : DagTree :=
  DagTree.entry 140699333131 69208671700 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_643 : DagTree := DagTree.split p23_ent_641 420417600013 p23_ent_642

private noncomputable def p23_ent_644 : DagTree :=
  DagTree.entry 140699333141 69208671690 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_645 : DagTree :=
  DagTree.entry 140699334149 69208670682 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_ent_646 : DagTree :=
  DagTree.entry 140699334154 69208670677 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_647 : DagTree := DagTree.split p23_ent_645 420417601061 p23_ent_646

private noncomputable def p23_sub_648 : DagTree := DagTree.split p23_ent_644 420417600053 p23_sub_647

private noncomputable def p23_sub_649 : DagTree := DagTree.split p23_sub_643 420417600043 p23_sub_648

private noncomputable def p23_sub_650 : DagTree := DagTree.split p23_sub_640 420417535541 p23_sub_649

noncomputable def p23_chunk_651 : DagTree := p23_sub_650

private noncomputable def p23_ent_652 : DagTree :=
  DagTree.entry 140699334156 69208670675 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_653 : DagTree :=
  DagTree.entry 140744892549 69158850634 279714005264 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_sub_654 : DagTree := DagTree.split p23_ent_652 420417601068 p23_ent_653

private noncomputable def p23_ent_655 : DagTree :=
  DagTree.entry 140744958085 69163044938 279718265104 [(0, .toTable 1), (1, .toTable 0), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_ent_656 : DagTree :=
  DagTree.entry 140744958101 69163045194 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690500771989, opp0 := 344040952138, next0 := 1104351986208, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 690500771989, opp0 := 344040952138, next0 := 1104351986208, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_657 : DagTree := DagTree.split p23_ent_655 420463223189 p23_ent_656

private noncomputable def p23_sub_658 : DagTree := DagTree.split p23_sub_654 420458897813 p23_sub_657

private noncomputable def p23_ent_659 : DagTree :=
  DagTree.entry 140744958341 69163044954 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892933, opp0 := 73458012250, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334892933, opp0 := 73458012250, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690500772229, opp0 := 344040951898, next0 := 1104351986208, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 690500772229, opp0 := 344040951898, next0 := 1104351986208, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_660 : DagTree :=
  DagTree.entry 140744959125 69163045706 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334893717, opp0 := 73458013002, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334893717, opp0 := 73458013002, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690500773013, opp0 := 344040952650, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 690500773013, opp0 := 344040952650, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_661 : DagTree := DagTree.split p23_ent_659 420463223717 p23_ent_660

private noncomputable def p23_ent_662 : DagTree :=
  DagTree.entry 140744959365 69163045466 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334893957, opp0 := 73458012762, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334893957, opp0 := 73458012762, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690500773253, opp0 := 344040952410, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 690500773253, opp0 := 344040952410, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_663 : DagTree :=
  DagTree.entry 140749086853 69158850650 279718199584 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_664 : DagTree :=
  DagTree.entry 140749086853 69158850890 279718199824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749152389, opp0 := 69158850906, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_665 : DagTree := DagTree.split p23_ent_663 420467286437 p23_ent_664

private noncomputable def p23_sub_666 : DagTree := DagTree.split p23_ent_662 420463226277 p23_sub_665

private noncomputable def p23_sub_667 : DagTree := DagTree.split p23_sub_661 420463226037 p23_sub_666

private noncomputable def p23_sub_668 : DagTree := DagTree.split p23_sub_658 420463223477 p23_sub_667

noncomputable def p23_chunk_669 : DagTree := p23_sub_668

noncomputable def p23_node_670 : DagTree := DagTree.split p23_chunk_651 420417601066 p23_chunk_669

noncomputable def p23_node_671 : DagTree := DagTree.split p23_node_633 420417534519 p23_node_670

private noncomputable def p23_ent_672 : DagTree :=
  DagTree.entry 140749086869 69158851402 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749152405, opp0 := 69158852426, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749152405, opp0 := 69158852426, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749087893, opp0 := 69158916938, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749087893, opp0 := 69158916938, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_673 : DagTree :=
  DagTree.entry 140749086853 69158916170 279718265104 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749087109, opp0 := 69158916186, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 140749086869, opp0 := 69158916426, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_sub_674 : DagTree := DagTree.split p23_ent_672 420467287221 p23_ent_673

private noncomputable def p23_ent_675 : DagTree :=
  DagTree.entry 140802057348 69105947459 279718266888 []

private noncomputable def p23_ent_676 : DagTree :=
  DagTree.entry 140802057364 69105947467 279718266912 []

private noncomputable def p23_sub_677 : DagTree := DagTree.split p23_ent_675 420520324236 p23_ent_676

private noncomputable def p23_sub_678 : DagTree := DagTree.split p23_sub_674 420467351957 p23_sub_677

private noncomputable def p23_ent_679 : DagTree :=
  DagTree.entry 140802073221 69105931586 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_680 : DagTree :=
  DagTree.entry 140802073237 69105931594 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_681 : DagTree := DagTree.split p23_ent_679 420520340109 p23_ent_680

private noncomputable def p23_ent_682 : DagTree :=
  DagTree.entry 140802074244 69105930563 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_683 : DagTree :=
  DagTree.entry 140802089092 69105914179 279718265352 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_684 : DagTree :=
  DagTree.entry 140802089620 69105915211 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_685 : DagTree := DagTree.split p23_ent_683 420520354444 p23_ent_684

private noncomputable def p23_sub_686 : DagTree := DagTree.split p23_ent_682 420520341132 p23_sub_685

private noncomputable def p23_sub_687 : DagTree := DagTree.split p23_sub_681 420520340149 p23_sub_686

private noncomputable def p23_sub_688 : DagTree := DagTree.split p23_sub_678 420520324276 p23_sub_687

noncomputable def p23_chunk_689 : DagTree := p23_sub_688

private noncomputable def p23_ent_690 : DagTree :=
  DagTree.entry 140802090124 69105914707 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_691 : DagTree :=
  DagTree.entry 140829282504 69078622215 279718166800 [(2, .toTable 1)]

private noncomputable def p23_sub_692 : DagTree := DagTree.split p23_ent_690 420520357036 p23_ent_691

private noncomputable def p23_ent_693 : DagTree :=
  DagTree.entry 140829282760 69078654983 279718199824 [(1, .toTable 0)]

private noncomputable def p23_ent_694 : DagTree :=
  DagTree.entry 140829282776 69078655495 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829348312, opp0 := 69078656519, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140829348312, opp0 := 69078656519, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 69078721031, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 69078721031, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 73373622791, next0 := 284013168672, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 73373622791, next0 := 284013168672, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 343956562439, next0 := 554596108320, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 140829283800, opp0 := 343956562439, next0 := 554596108320, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_695 : DagTree := DagTree.split p23_ent_693 420547482584 p23_ent_694

private noncomputable def p23_sub_696 : DagTree := DagTree.split p23_sub_692 420547449304 p23_sub_695

private noncomputable def p23_ent_697 : DagTree :=
  DagTree.entry 140848144392 69059743815 279718150288 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415726051336, opp0 := 69059743831, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 415726051336, opp0 := 69059743831, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140848144408, opp0 := 343937650759, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140848144408, opp0 := 343937650759, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_698 : DagTree :=
  DagTree.entry 140898488328 69009448983 279718199392 []

private noncomputable def p23_sub_699 : DagTree := DagTree.split p23_ent_697 420566294680 p23_ent_698

private noncomputable def p23_ent_700 : DagTree :=
  DagTree.entry 140967703054 68940301777 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_701 : DagTree :=
  DagTree.entry 140967703062 68940301769 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_702 : DagTree :=
  DagTree.entry 140967703066 68940301765 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_703 : DagTree := DagTree.split p23_ent_701 420685969974 p23_ent_702

private noncomputable def p23_sub_704 : DagTree := DagTree.split p23_ent_700 420685969966 p23_sub_703

private noncomputable def p23_sub_705 : DagTree := DagTree.split p23_sub_699 420616687720 p23_sub_704

private noncomputable def p23_sub_706 : DagTree := DagTree.split p23_sub_696 420547483128 p23_sub_705

noncomputable def p23_chunk_707 : DagTree := p23_sub_706

noncomputable def p23_node_708 : DagTree := DagTree.split p23_chunk_689 420520356532 p23_chunk_707

private noncomputable def p23_ent_709 : DagTree :=
  DagTree.entry 140967704068 68940300739 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_ent_710 : DagTree :=
  DagTree.entry 140967704070 68940300761 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toMirror 6)]

private noncomputable def p23_sub_711 : DagTree := DagTree.split p23_ent_709 420685970956 p23_ent_710

private noncomputable def p23_ent_712 : DagTree :=
  DagTree.entry 140967704074 68940300757 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_713 : DagTree :=
  DagTree.entry 140967704084 68940300747 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_714 : DagTree := DagTree.split p23_ent_712 420685970986 p23_ent_713

private noncomputable def p23_sub_715 : DagTree := DagTree.split p23_sub_711 420685970982 p23_sub_714

private noncomputable def p23_ent_716 : DagTree :=
  DagTree.entry 140967768586 68940236245 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_ent_717 : DagTree :=
  DagTree.entry 140967768588 68940236243 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 6)]

private noncomputable def p23_sub_718 : DagTree := DagTree.split p23_ent_716 420686035498 p23_ent_717

private noncomputable def p23_ent_719 : DagTree :=
  DagTree.entry 141013328005 68890415450 279714005536 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 98))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 100549)))]

private noncomputable def p23_ent_720 : DagTree :=
  DagTree.entry 141013329029 68890415962 279714007072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017523333, opp0 := 68890481498, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017523333, opp0 := 68890481498, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013394565, opp0 := 68894610266, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013394565, opp0 := 68894610266, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_721 : DagTree :=
  DagTree.entry 141013328005 68890480730 279714070816 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141017522309, opp0 := 68890480986, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_sub_722 : DagTree := DagTree.split p23_ent_720 420727336101 p23_ent_721

private noncomputable def p23_sub_723 : DagTree := DagTree.split p23_ent_719 420727333541 p23_sub_722

private noncomputable def p23_sub_724 : DagTree := DagTree.split p23_sub_718 420686035500 p23_sub_723

private noncomputable def p23_sub_725 : DagTree := DagTree.split p23_sub_715 420685970996 p23_sub_724

noncomputable def p23_chunk_726 : DagTree := p23_sub_725

private noncomputable def p23_ent_727 : DagTree :=
  DagTree.entry 141013328005 68894609498 279718199584 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_ent_728 : DagTree :=
  DagTree.entry 141013328005 68894609738 279718199824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013393541, opp0 := 68894609754, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 64))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 65733)))]

private noncomputable def p23_sub_729 : DagTree := DagTree.split p23_ent_727 420731527589 p23_ent_728

private noncomputable def p23_ent_730 : DagTree :=
  DagTree.entry 141013328021 68894610250 279718200352 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013393557, opp0 := 68894611274, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013393557, opp0 := 68894611274, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013329045, opp0 := 68894675786, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013329045, opp0 := 68894675786, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 5 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p23_ent_731 : DagTree :=
  DagTree.entry 141013328005 68894675018 279718265104 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328261, opp0 := 68894675034, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 141013328021, opp0 := 68894675274, next0 := 279718265376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p23_sub_732 : DagTree := DagTree.split p23_ent_730 420731528373 p23_ent_731

private noncomputable def p23_sub_733 : DagTree := DagTree.split p23_sub_729 420731527829 p23_sub_732

private noncomputable def p23_ent_734 : DagTree :=
  DagTree.entry 141070435480 68837446471 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149660370072, opp0 := 73132413767, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149660370072, opp0 := 73132413767, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_735 : DagTree :=
  DagTree.entry 141070508676 68837496131 279718266888 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_736 : DagTree := DagTree.split p23_ent_734 420788579512 p23_ent_735

private noncomputable def p23_ent_737 : DagTree :=
  DagTree.entry 141070508692 68837496139 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_738 : DagTree :=
  DagTree.entry 141070508696 68837496135 279718266912 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_ent_739 : DagTree :=
  DagTree.entry 138564362264 75162456135 283537080480 [(2, .toTable 4)]

private noncomputable def p23_sub_740 : DagTree := DagTree.split p23_ent_738 420788775608 p23_ent_739

private noncomputable def p23_sub_741 : DagTree := DagTree.split p23_ent_737 420788775604 p23_sub_740

private noncomputable def p23_sub_742 : DagTree := DagTree.split p23_sub_736 420788775564 p23_sub_741

private noncomputable def p23_sub_743 : DagTree := DagTree.split p23_sub_733 420731593109 p23_sub_742

noncomputable def p23_chunk_744 : DagTree := p23_sub_743

noncomputable def p23_node_745 : DagTree := DagTree.split p23_chunk_726 420727398821 p23_chunk_744

noncomputable def p23_node_746 : DagTree := DagTree.split p23_node_708 420685969978 p23_node_745

noncomputable def p23_node_747 : DagTree := DagTree.split p23_node_671 420467286677 p23_node_746

private noncomputable def p23_ent_748 : DagTree :=
  DagTree.entry 138564362312 75162456087 283537080480 [(2, .toTable 4)]

private noncomputable def p23_ent_749 : DagTree :=
  DagTree.entry 138631454728 75162456071 283604172880 [(4, .toTable 3)]

private noncomputable def p23_sub_750 : DagTree := DagTree.split p23_ent_748 422101442792 p23_ent_749

private noncomputable def p23_ent_751 : DagTree :=
  DagTree.entry 138631471128 75162488903 283604222112 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p23_ent_752 : DagTree :=
  DagTree.entry 138631471176 75162488855 283604222112 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p23_sub_753 : DagTree := DagTree.split p23_ent_751 422235693240 p23_ent_752

private noncomputable def p23_sub_754 : DagTree := DagTree.split p23_sub_750 422235627608 p23_sub_753

private noncomputable def p23_ent_755 : DagTree :=
  DagTree.entry 138599473180 75334946819 283744682080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138599489564, opp0 := 75334946883, next0 := 283744698528, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138599489564, opp0 := 75334946883, next0 := 283744698528, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 75334963203, next0 := 283744698528, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 75334963203, next0 := 283744698528, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 75603382275, next0 := 284013117600, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 75603382275, next0 := 284013117600, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 350212853763, next0 := 558622589088, footprint := 20, threats := ⟨50343936, 1064960, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 138599473244, opp0 := 350212853763, next0 := 558622589088, footprint := 107, threats := ⟨209380442307, 7190495, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_756 : DagTree :=
  DagTree.entry 138633551880 75296673799 283740487760 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p23_sub_757 : DagTree := DagTree.split p23_ent_755 422344155260 p23_ent_756

private noncomputable def p23_ent_758 : DagTree :=
  DagTree.entry 138732167687 75198173656 283740603424 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 75198174680, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138736361991, opp0 := 75198174680, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 75202367960, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 75202367960, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 75466609112, next0 := 284009039904, footprint := 72, threats := ⟨206159216640, 524288, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 75466609112, next0 := 284009039904, footprint := 55, threats := ⟨3271569603, 7731167, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 350076080600, next0 := 558618511392, footprint := 24, threats := ⟨51118080, 3145792, 266240, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 138732168711, opp0 := 350076080600, next0 := 558618511392, footprint := 103, threats := ⟨209379668163, 5109663, 532675, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_759 : DagTree :=
  DagTree.entry 139587269788 74091348803 283488880672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 74091414339, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139591464092, opp0 := 74091414339, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 74095543107, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 3162368, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 139587335324, opp0 := 74095543107, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p23_sub_760 : DagTree := DagTree.split p23_ent_758 422472771111 p23_ent_759

private noncomputable def p23_sub_761 : DagTree := DagTree.split p23_sub_757 422374039640 p23_sub_760

private noncomputable def p23_sub_762 : DagTree := DagTree.split p23_sub_754 422235693288 p23_sub_761

noncomputable def p23_chunk_763 : DagTree := p23_sub_762

private noncomputable def p23_ent_764 : DagTree :=
  DagTree.entry 139605070990 74094519121 283509852192 [(4, .toTable 5)]

private noncomputable def p23_ent_765 : DagTree :=
  DagTree.entry 139605131411 74094522444 283509915936 [(4, .toTable 4)]

private noncomputable def p23_sub_766 : DagTree := DagTree.split p23_ent_764 423114923182 p23_ent_765

private noncomputable def p23_ent_767 : DagTree :=
  DagTree.entry 139609260114 74090328077 283509850272 [(4, .toTable 4)]

private noncomputable def p23_ent_768 : DagTree :=
  DagTree.entry 139672159507 74128032460 283610454048 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 74128036556, next0 := 283744675872, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 74128036556, next0 := 283744675872, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 349005939404, next0 := 558622578720, footprint := 20, threats := ⟨50343936, 2130440, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 139806377235, opp0 := 349005939404, next0 := 558622578720, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_769 : DagTree := DagTree.split p23_ent_767 423119110386 p23_ent_768

private noncomputable def p23_sub_770 : DagTree := DagTree.split p23_sub_766 423115047347 p23_sub_769

private noncomputable def p23_ent_771 : DagTree :=
  DagTree.entry 139672240275 74128076876 283610579232 []

private noncomputable def p23_ent_772 : DagTree :=
  DagTree.entry 139676368978 74123882509 283610513568 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139810586706, opp0 := 74123948045, next0 := 283744796832, footprint := 80, threats := ⟨206208761856, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139810586706, opp0 := 74123948045, next0 := 283744796832, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139810586706, opp0 := 349001789453, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 139810586706, opp0 := 349001789453, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_773 : DagTree := DagTree.split p23_ent_771 423282819507 p23_ent_772

private noncomputable def p23_ent_774 : DagTree :=
  DagTree.entry 139621356250 74313113861 283744732192 [(1, .toTable 5)]

private noncomputable def p23_ent_775 : DagTree :=
  DagTree.entry 140667826312 73065381959 283543470352 []

private noncomputable def p23_ent_776 : DagTree :=
  DagTree.entry 140667826690 73065382337 283543471108 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140667826694, opp0 := 347943289281, next0 := 558421378056, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 140667826694, opp0 := 347943289281, next0 := 558421378056, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_777 : DagTree := DagTree.split p23_ent_775 424211296664 p23_ent_776

private noncomputable def p23_sub_778 : DagTree := DagTree.split p23_ent_774 423366088442 p23_sub_777

private noncomputable def p23_sub_779 : DagTree := DagTree.split p23_sub_773 423286882546 p23_sub_778

private noncomputable def p23_sub_780 : DagTree := DagTree.split p23_sub_770 423282613555 p23_sub_779

noncomputable def p23_chunk_781 : DagTree := p23_sub_780

noncomputable def p23_node_782 : DagTree := DagTree.split p23_chunk_763 423076150460 p23_chunk_781

private noncomputable def p23_ent_783 : DagTree :=
  DagTree.entry 140829282504 73105154055 283744698640 [(2, .toTable 1)]

private noncomputable def p23_ent_784 : DagTree :=
  DagTree.entry 140829282760 73105186823 283744731664 [(1, .toExpr 5 (C4Expr.staticThreat (.safePairs 66724)))]

private noncomputable def p23_sub_785 : DagTree := DagTree.split p23_ent_783 424573981144 p23_ent_784

private noncomputable def p23_ent_786 : DagTree :=
  DagTree.entry 140879602050 73050673221 283740537352 [(0, .toTable 1)]

private noncomputable def p23_ent_787 : DagTree :=
  DagTree.entry 140879602562 73050673229 283740537872 [(1, .toExpr 0 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p23_sub_788 : DagTree := DagTree.split p23_ent_786 424620139402 p23_ent_787

private noncomputable def p23_sub_789 : DagTree := DagTree.split p23_sub_785 424574014424 p23_sub_788

private noncomputable def p23_ent_790 : DagTree :=
  DagTree.entry 141097726466 73105179073 284013167620 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141097727490, opp0 := 73105179077, next0 := 284013168648, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 141097727490, opp0 := 73105179077, next0 := 284013168648, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 73105180097, next0 := 284013168648, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 73105180097, next0 := 284013168648, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 73105244609, next0 := 284013233160, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 73105244609, next0 := 284013233160, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 347983086017, next0 := 558891074568, footprint := 6, threats := ⟨12480, 8, 4097, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 141097726470, opp0 := 347983086017, next0 := 558891074568, footprint := 121, threats := ⟨209430773763, 8255447, 794818, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_791 : DagTree :=
  DagTree.entry 141148037506 73054867525 284013167112 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 32)))]

private noncomputable def p23_sub_792 : DagTree := DagTree.split p23_ent_790 425110894086 p23_ent_791

private noncomputable def p23_ent_793 : DagTree :=
  DagTree.entry 141735777422 71942841169 283488880672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 71942906705, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 141739971726, opp0 := 71942906705, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 71947035473, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 71947035473, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 71959618385, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 71959618385, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 346820748113, next0 := 558366853152, footprint := 24, threats := ⟨51118080, 2400768, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 141735842958, opp0 := 346820748113, next0 := 558366853152, footprint := 103, threats := ⟨209379668163, 5854687, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_794 : DagTree :=
  DagTree.entry 141739959571 71959581388 283509803040 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p23_ent_795 : DagTree :=
  DagTree.entry 141807068435 71993135820 283610466336 []

private noncomputable def p23_sub_796 : DagTree := DagTree.split p23_ent_794 425249762611 p23_ent_795

private noncomputable def p23_sub_797 : DagTree := DagTree.split p23_ent_793 425224658094 p23_sub_796

private noncomputable def p23_sub_798 : DagTree := DagTree.split p23_sub_792 425161204618 p23_sub_797

private noncomputable def p23_sub_799 : DagTree := DagTree.split p23_sub_789 424620140434 p23_sub_798

noncomputable def p23_chunk_800 : DagTree := p23_sub_799

private noncomputable def p23_ent_801 : DagTree :=
  DagTree.entry 141838069844 72096464907 283744796832 []

private noncomputable def p23_ent_802 : DagTree :=
  DagTree.entry 141838037204 72364933131 284013232416 []

private noncomputable def p23_sub_803 : DagTree := DagTree.split p23_ent_801 425582866676 p23_ent_802

private noncomputable def p23_ent_804 : DagTree :=
  DagTree.entry 142813773906 70885879949 283509915936 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p23_ent_805 : DagTree :=
  DagTree.entry 142826291331 70873296972 283509850384 [(0, .toTable 2), (2, .toTable 0), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p23_sub_806 : DagTree := DagTree.split p23_ent_804 426323689842 p23_ent_805

private noncomputable def p23_sub_807 : DagTree := DagTree.split p23_sub_803 425851269620 p23_sub_806

private noncomputable def p23_ent_808 : DagTree :=
  DagTree.entry 142826291347 70873362508 283509915936 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p23_ent_809 : DagTree :=
  DagTree.entry 142826356867 70873296988 283509915936 [(5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p23_sub_810 : DagTree := DagTree.split p23_ent_808 426336207283 p23_ent_809

private noncomputable def p23_ent_811 : DagTree :=
  DagTree.entry 142880800918 70919391049 283610454048 []

private noncomputable def p23_ent_812 : DagTree :=
  DagTree.entry 142925914120 71008522247 283744698448 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 98))), (2, .toTable 5), (4, .toExpr 2 (C4Expr.staticThreat (.steady 98))), (5, .toTable 2)]

private noncomputable def p23_ent_813 : DagTree :=
  DagTree.entry 142880806038 71322051401 284013119520 []

private noncomputable def p23_sub_814 : DagTree := DagTree.split p23_ent_812 426670612568 p23_ent_813

private noncomputable def p23_sub_815 : DagTree := DagTree.split p23_ent_811 426491254966 p23_sub_814

private noncomputable def p23_sub_816 : DagTree := DagTree.split p23_sub_810 426336272803 p23_sub_815

private noncomputable def p23_sub_817 : DagTree := DagTree.split p23_sub_807 426336141715 p23_sub_816

noncomputable def p23_chunk_818 : DagTree := p23_sub_817

noncomputable def p23_node_819 : DagTree := DagTree.split p23_chunk_800 425417534771 p23_chunk_818

noncomputable def p23_node_820 : DagTree := DagTree.split p23_node_782 424211297798 p23_node_819

private noncomputable def p23_ent_821 : DagTree :=
  DagTree.entry 142925914120 71272763399 284008939600 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 98))), (2, .toTable 5), (3, .toExpr 2 (C4Expr.staticThreat (.steady 98))), (5, .toTable 2)]

private noncomputable def p23_ent_822 : DagTree :=
  DagTree.entry 143043330307 71159513792 284013106180 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143043334403, opp0 := 71159514816, next0 := 284013111300, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 143043334403, opp0 := 71159514816, next0 := 284013111300, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143043331331, opp0 := 71159517888, next0 := 284013111300, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 143043331331, opp0 := 71159517888, next0 := 284013111300, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1)]

private noncomputable def p23_sub_823 : DagTree := DagTree.split p23_ent_821 426934853720 p23_ent_822

private noncomputable def p23_ent_824 : DagTree :=
  DagTree.entry 143043334278 71159521353 284013117712 [(5, .toTable 0)]

private noncomputable def p23_ent_825 : DagTree :=
  DagTree.entry 143145047190 71057810249 284013119520 []

private noncomputable def p23_sub_826 : DagTree := DagTree.split p23_ent_824 427056451990 p23_ent_825

private noncomputable def p23_sub_827 : DagTree := DagTree.split p23_sub_823 427056436487 p23_sub_826

private noncomputable def p23_ent_828 : DagTree :=
  DagTree.entry 143883261070 69845689169 283539212320 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p23_ent_829 : DagTree :=
  DagTree.entry 143887455374 69845754705 283543472160 []

private noncomputable def p23_sub_830 : DagTree := DagTree.split p23_ent_828 427422473390 p23_ent_829

private noncomputable def p23_ent_831 : DagTree :=
  DagTree.entry 143887455386 69845754693 283543472160 []

private noncomputable def p23_ent_832 : DagTree :=
  DagTree.entry 143985516567 70217453768 284013232416 []

private noncomputable def p23_ent_833 : DagTree :=
  DagTree.entry 143985516629 70217453706 284013232416 []

private noncomputable def p23_sub_834 : DagTree := DagTree.split p23_ent_832 427998748983 p23_ent_833

private noncomputable def p23_sub_835 : DagTree := DagTree.split p23_ent_831 427430927546 p23_sub_834

private noncomputable def p23_sub_836 : DagTree := DagTree.split p23_sub_830 427430927534 p23_sub_835

private noncomputable def p23_sub_837 : DagTree := DagTree.split p23_sub_827 427158166710 p23_sub_836

noncomputable def p23_chunk_838 : DagTree := p23_sub_837

private noncomputable def p23_ent_839 : DagTree :=
  DagTree.entry 143985516693 70217453642 284013232416 []

private noncomputable def p23_ent_840 : DagTree :=
  DagTree.entry 144957002894 68776207185 283543472160 []

private noncomputable def p23_sub_841 : DagTree := DagTree.split p23_ent_839 427998749109 p23_ent_840

private noncomputable def p23_ent_842 : DagTree :=
  DagTree.entry 145040351240 68753575959 283604189280 []

private noncomputable def p23_ent_843 : DagTree :=
  DagTree.entry 145040351240 68753608711 283604222032 []

private noncomputable def p23_sub_844 : DagTree := DagTree.split p23_ent_842 428644540520 p23_ent_843

private noncomputable def p23_sub_845 : DagTree := DagTree.split p23_sub_841 428500475054 p23_sub_844

private noncomputable def p23_ent_846 : DagTree :=
  DagTree.entry 145040351240 68755673095 283606286416 []

private noncomputable def p23_ent_847 : DagTree :=
  DagTree.entry 145040351240 68887793671 283738406992 []

private noncomputable def p23_sub_848 : DagTree := DagTree.split p23_ent_846 428646637656 p23_ent_847

private noncomputable def p23_ent_849 : DagTree :=
  DagTree.entry 145124233416 68810187015 283744682512 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p23_ent_850 : DagTree :=
  DagTree.entry 139591464092 82681283395 292083009568 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 156771333276, opp0 := 82681348931, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 3162368, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 156771333276, opp0 := 82681348931, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 5093087, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_851 : DagTree :=
  DagTree.entry 139690517079 82833854856 292334634016 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139690518103, opp0 := 83102290312, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 139690518103, opp0 := 83102290312, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139690518103, opp0 := 100013724040, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139690518103, opp0 := 100013724040, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_sub_852 : DagTree := DagTree.split p23_ent_850 431674473660 p23_ent_851

private noncomputable def p23_sub_853 : DagTree := DagTree.split p23_ent_849 428868915928 p23_sub_852

private noncomputable def p23_sub_854 : DagTree := DagTree.split p23_sub_848 428778758232 p23_sub_853

private noncomputable def p23_sub_855 : DagTree := DagTree.split p23_sub_845 428644573272 p23_sub_854

noncomputable def p23_chunk_856 : DagTree := p23_sub_855

noncomputable def p23_node_857 : DagTree := DagTree.split p23_chunk_838 427998749045 p23_chunk_856

private noncomputable def p23_ent_858 : DagTree :=
  DagTree.entry 139806377235 82717967052 292334606368 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140074812691, opp0 := 82717971148, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140074812691, opp0 := 82717971148, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 82986402508, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 82986402508, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 99897836236, next0 := 309514479648, footprint := 80, threats := ⟨206208761856, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 99897836236, next0 := 309514479648, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 357595873996, next0 := 567212517408, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 357595873996, next0 := 567212517408, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_859 : DagTree :=
  DagTree.entry 142826356867 79463231564 292099850512 [(0, .toTable 5), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p23_sub_860 : DagTree := DagTree.split p23_ent_858 432140983603 p23_ent_859

private noncomputable def p23_ent_861 : DagTree :=
  DagTree.entry 142925946888 79598456839 292334665808 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p23_ent_862 : DagTree :=
  DagTree.entry 142925946888 79862697991 292598906960 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p23_sub_863 : DagTree := DagTree.split p23_ent_861 435260612696 p23_ent_862

private noncomputable def p23_sub_864 : DagTree := DagTree.split p23_sub_860 434926207379 p23_sub_863

private noncomputable def p23_ent_865 : DagTree :=
  DagTree.entry 143043330307 79745254080 292598846468 [(3, .toTable 1)]

private noncomputable def p23_ent_866 : DagTree :=
  DagTree.entry 143043331331 79749448384 292603041796 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 160223200515, opp0 := 79749452480, next0 := 309782915076, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 160223200515, opp0 := 79749452480, next0 := 309782915076, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143043335427, opp0 := 96929317568, next0 := 309782915076, footprint := 65, threats := ⟨206158430211, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 143043335427, opp0 := 96929317568, next0 := 309782915076, footprint := 62, threats := ⟨3272356032, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_867 : DagTree := DagTree.split p23_ent_865 435642176775 p23_ent_866

private noncomputable def p23_ent_868 : DagTree :=
  DagTree.entry 143043334294 79749455945 292603052320 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 160223203478, opp0 := 79749456201, next0 := 309782921760, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 160223203478, opp0 := 79749456201, next0 := 309782921760, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 160223203478, opp0 := 79749472329, next0 := 309782937888, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 160223203478, opp0 := 79749472329, next0 := 309782937888, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p23_ent_869 : DagTree :=
  DagTree.entry 144996315144 77326762183 292133339408 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_870 : DagTree :=
  DagTree.entry 146030739547 76242006020 292083007648 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 76242071556, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 76242071556, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 93421875204, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 93421875204, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 351119912964, next0 := 566977691808, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146047516763, opp0 := 351119912964, next0 := 566977691808, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_871 : DagTree := DagTree.split p23_ent_869 437129654552 p23_ent_870

private noncomputable def p23_sub_872 : DagTree := DagTree.split p23_ent_868 435646386614 p23_sub_871

private noncomputable def p23_sub_873 : DagTree := DagTree.split p23_sub_867 435646373127 p23_sub_872

private noncomputable def p23_sub_874 : DagTree := DagTree.split p23_sub_864 435524853848 p23_sub_873

noncomputable def p23_chunk_875 : DagTree := p23_sub_874

private noncomputable def p23_ent_876 : DagTree :=
  DagTree.entry 146030739549 76242006018 292083007648 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047516765, opp0 := 76242071554, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047516765, opp0 := 76242071554, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 76258783234, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 76258783234, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 351119912962, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 351119912962, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_877 : DagTree :=
  DagTree.entry 146030757661 76241989826 292083009568 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047534877, opp0 := 76242055362, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047534877, opp0 := 76242055362, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030823197, opp0 := 93421859010, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030823197, opp0 := 93421859010, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030823197, opp0 := 351119896770, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030823197, opp0 := 351119896770, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_878 : DagTree := DagTree.split p23_ent_876 438113747197 p23_ent_877

private noncomputable def p23_ent_879 : DagTree :=
  DagTree.entry 146030772235 76241973252 292083007568 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p23_ent_880 : DagTree :=
  DagTree.entry 146030772299 76241973268 292083007648 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 76258750484, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 76258750484, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 351119880212, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 351119880212, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_881 : DagTree := DagTree.split p23_ent_879 438113779803 p23_ent_880

private noncomputable def p23_sub_882 : DagTree := DagTree.split p23_sub_878 438113767229 p23_sub_881

private noncomputable def p23_ent_883 : DagTree :=
  DagTree.entry 146030772307 76241973260 292083007648 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549523, opp0 := 76242038796, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549523, opp0 := 76242038796, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837843, opp0 := 93421842444, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030837843, opp0 := 93421842444, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837843, opp0 := 351119880204, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030837843, opp0 := 351119880204, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_884 : DagTree :=
  DagTree.entry 146030772314 76241973253 292083007648 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549530, opp0 := 76242038789, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549530, opp0 := 76242038789, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837850, opp0 := 93421842437, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030837850, opp0 := 93421842437, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837850, opp0 := 351119880197, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030837850, opp0 := 351119880197, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_885 : DagTree := DagTree.split p23_ent_883 438113779955 p23_ent_884

private noncomputable def p23_ent_886 : DagTree :=
  DagTree.entry 146030772555 76241973396 292083008032 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549771, opp0 := 76242038932, next0 := 292099850784, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549771, opp0 := 76242038932, next0 := 292099850784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 76258750612, next0 := 292099850784, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 76258750612, next0 := 292099850784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 93421842580, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 93421842580, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 351119880340, next0 := 566960980512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030838091, opp0 := 351119880340, next0 := 566960980512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_887 : DagTree :=
  DagTree.entry 146030773579 76241973908 292083009568 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047550795, opp0 := 76242039444, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047550795, opp0 := 76242039444, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030839115, opp0 := 93421843092, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030839115, opp0 := 93421843092, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030839115, opp0 := 351119880852, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030839115, opp0 := 351119880852, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_888 : DagTree :=
  DagTree.entry 146030772299 76242038788 292083073168 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 76258816004, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 76258816004, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351119945732, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2162688, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 351119945732, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_889 : DagTree := DagTree.split p23_ent_887 438113783147 p23_ent_888

private noncomputable def p23_sub_890 : DagTree := DagTree.split p23_ent_886 438113780587 p23_sub_889

private noncomputable def p23_sub_891 : DagTree := DagTree.split p23_sub_885 438113779962 p23_sub_890

private noncomputable def p23_sub_892 : DagTree := DagTree.split p23_sub_882 438113779947 p23_sub_891

noncomputable def p23_chunk_893 : DagTree := p23_sub_892

noncomputable def p23_node_894 : DagTree := DagTree.split p23_chunk_875 438113747195 p23_chunk_893

noncomputable def p23_node_895 : DagTree := DagTree.split p23_node_857 432025151095 p23_node_894

noncomputable def p23_node_896 : DagTree := DagTree.split p23_node_820 426893925558 p23_node_895

noncomputable def p23_node_897 : DagTree := DagTree.split p23_node_747 422101442744 p23_node_896

private noncomputable def p23_ent_898 : DagTree :=
  DagTree.entry 146030772315 76242038916 292083073312 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 76258816132, next0 := 292099850784, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 76258816132, next0 := 292099850784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93421908100, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93421908100, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 351119945860, next0 := 566960980512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 351119945860, next0 := 566960980512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_899 : DagTree :=
  DagTree.entry 146030805021 76242006018 292083073120 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047582237, opp0 := 76242006082, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047582237, opp0 := 76242006082, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 76258783234, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 76258783234, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 351119912962, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 351119912962, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_900 : DagTree := DagTree.split p23_ent_898 438113845627 p23_ent_899

private noncomputable def p23_ent_901 : DagTree :=
  DagTree.entry 146030837771 76241973268 292083073120 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047614987, opp0 := 76241973332, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047614987, opp0 := 76241973332, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 76258750484, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 76258750484, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 351119880212, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 351119880212, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_902 : DagTree :=
  DagTree.entry 146033914012 76238831939 292083008032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146050691228, opp0 := 76238897475, next0 := 292099850784, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146050691228, opp0 := 76238897475, next0 := 292099850784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146033979548, opp0 := 93418701123, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 1065216, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146033979548, opp0 := 93418701123, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 7190239, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146033979548, opp0 := 351116738883, next0 := 566960980512, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146033979548, opp0 := 351116738883, next0 := 566960980512, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_903 : DagTree := DagTree.split p23_ent_901 438113910891 p23_ent_902

private noncomputable def p23_sub_904 : DagTree := DagTree.split p23_sub_900 438113878141 p23_sub_903

private noncomputable def p23_ent_905 : DagTree :=
  DagTree.entry 146032320541 76286562306 292129144928 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_ent_906 : DagTree :=
  DagTree.entry 146065862726 76253020289 292129145096 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p23_sub_907 : DagTree := DagTree.split p23_ent_905 438161465469 p23_ent_906

private noncomputable def p23_ent_908 : DagTree :=
  DagTree.entry 146065862742 76253020297 292129145120 [(1, .toTable 1), (2, .toTable 5), (3, .toTable 2), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p23_ent_909 : DagTree :=
  DagTree.entry 146065863238 76253020545 292129145864 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 163))), (1, .toExpr 2 (C4Expr.staticThreat (.safePairs 163))), (2, .toExpr 1 (C4Expr.staticThreat (.safePairs 163))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 163)))]

private noncomputable def p23_sub_910 : DagTree := DagTree.split p23_ent_908 438195007862 p23_ent_909

private noncomputable def p23_sub_911 : DagTree := DagTree.split p23_sub_907 438195007822 p23_sub_910

private noncomputable def p23_sub_912 : DagTree := DagTree.split p23_sub_904 438116922044 p23_sub_911

noncomputable def p23_chunk_913 : DagTree := p23_sub_912

private noncomputable def p23_ent_914 : DagTree :=
  DagTree.entry 146065863254 76253020553 292129145888 [(1, .toExpr 2 (C4Expr.staticThreat (.safePairs 163))), (2, .toExpr 1 (C4Expr.staticThreat (.safePairs 163))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 163)))]

private noncomputable def p23_ent_915 : DagTree :=
  DagTree.entry 146065862734 76253085825 292129210640 []

private noncomputable def p23_sub_916 : DagTree := DagTree.split p23_ent_914 438195009142 p23_ent_915

private noncomputable def p23_ent_917 : DagTree :=
  DagTree.entry 146065862734 76257214593 292133339408 []

private noncomputable def p23_ent_918 : DagTree :=
  DagTree.entry 146065928278 76257214601 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420943835222, opp0 := 93437083785, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420943835222, opp0 := 93437083785, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163245797462, opp0 := 351135121545, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163245797462, opp0 := 351135121545, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_919 : DagTree := DagTree.split p23_ent_917 438199202142 p23_ent_918

private noncomputable def p23_sub_920 : DagTree := DagTree.split p23_sub_916 438195073374 p23_sub_919

private noncomputable def p23_ent_921 : DagTree :=
  DagTree.entry 146070057044 76253020171 292133339296 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p23_ent_922 : DagTree :=
  DagTree.entry 146070057030 76253085825 292133404936 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420947963974, opp0 := 93432955009, next0 := 584191181064, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420947963974, opp0 := 93432955009, next0 := 584191181064, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926214, opp0 := 351130992769, next0 := 584191181064, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926214, opp0 := 351130992769, next0 := 584191181064, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_923 : DagTree := DagTree.split p23_ent_921 438203396340 p23_ent_922

private noncomputable def p23_ent_924 : DagTree :=
  DagTree.entry 146070057046 76253085833 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420947963990, opp0 := 93432955017, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420947963990, opp0 := 93432955017, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926230, opp0 := 351130992777, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_925 : DagTree :=
  DagTree.entry 146070057172 76253085707 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420947964116, opp0 := 93432954891, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420947964116, opp0 := 93432954891, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249926356, opp0 := 351130992651, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249926356, opp0 := 351130992651, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_926 : DagTree :=
  DagTree.entry 146070122580 76253020299 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420948029524, opp0 := 93432889483, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420948029524, opp0 := 93432889483, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249991764, opp0 := 351130927243, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249991764, opp0 := 351130927243, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_927 : DagTree := DagTree.split p23_ent_925 438203462132 p23_ent_926

private noncomputable def p23_sub_928 : DagTree := DagTree.split p23_ent_924 438203462006 p23_sub_927

private noncomputable def p23_sub_929 : DagTree := DagTree.split p23_sub_923 438203461966 p23_sub_928

private noncomputable def p23_sub_930 : DagTree := DagTree.split p23_sub_920 438199333238 p23_sub_929

noncomputable def p23_chunk_931 : DagTree := p23_sub_930

noncomputable def p23_node_932 : DagTree := DagTree.split p23_chunk_913 438195009102 p23_chunk_931

private noncomputable def p23_ent_933 : DagTree :=
  DagTree.entry 146065874967 76458496008 292334633056 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 76726931464, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 76726931464, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 93638365192, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 93638365192, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 351336402952, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146065875031, opp0 := 351336402952, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_934 : DagTree :=
  DagTree.entry 146065874971 76458496004 292334633056 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 76726931460, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 76726931460, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 93638365188, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 93638365188, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 351336402948, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146065875035, opp0 := 351336402948, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_935 : DagTree := DagTree.split p23_ent_933 438400508023 p23_ent_934

private noncomputable def p23_ent_936 : DagTree :=
  DagTree.entry 146065874973 76458496002 292334633056 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 76726931458, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 76726931458, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 93638365186, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 93638365186, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 351336402946, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146065875037, opp0 := 351336402946, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_937 : DagTree :=
  DagTree.entry 146065891419 76458512388 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334326875, opp0 := 76458577924, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146334326875, opp0 := 76458577924, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 76726947844, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 76726947844, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 93638381572, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 93638381572, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 351336419332, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146065956955, opp0 := 351336419332, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_938 : DagTree := DagTree.split p23_ent_936 438400508029 p23_ent_937

private noncomputable def p23_sub_939 : DagTree := DagTree.split p23_sub_935 438400508027 p23_sub_938

private noncomputable def p23_ent_940 : DagTree :=
  DagTree.entry 146082684934 76437590081 292330537096 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351120390, opp0 := 76441784385, next0 := 292603166856, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351120390, opp0 := 76441784385, next0 := 292603166856, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 76706025537, next0 := 292603166856, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 76706025537, next0 := 292603166856, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 93617459265, next0 := 309514600584, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 93617459265, next0 := 309514600584, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 351315497025, next0 := 567212638344, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146086879238, opp0 := 351315497025, next0 := 567212638344, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_941 : DagTree :=
  DagTree.entry 146082628038 76441719297 292334609416 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351063494, opp0 := 76441720321, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351063494, opp0 := 76441720321, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082629062, opp0 := 76710154753, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082629062, opp0 := 76710154753, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082629062, opp0 := 93621588481, next0 := 309514479624, footprint := 80, threats := ⟨206208761856, 4726784, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082629062, opp0 := 93621588481, next0 := 309514479624, footprint := 47, threats := ⟨3222024387, 3528671, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p23_sub_942 : DagTree := DagTree.split p23_ent_940 438413222030 p23_ent_941

private noncomputable def p23_ent_943 : DagTree :=
  DagTree.entry 146082652166 76441718785 292334633032 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087622, opp0 := 76441718849, next0 := 292603068552, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351087622, opp0 := 76441718849, next0 := 292603068552, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652230, opp0 := 76710154241, next0 := 292603068552, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652230, opp0 := 76710154241, next0 := 292603068552, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652230, opp0 := 93621587969, next0 := 309514502280, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082652230, opp0 := 93621587969, next0 := 309514502280, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p23_ent_944 : DagTree :=
  DagTree.entry 146082652174 76441718801 292334633056 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087630, opp0 := 76441718865, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351087630, opp0 := 76441718865, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 76710154257, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 76710154257, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 93621587985, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 93621587985, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 351319625745, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082652238, opp0 := 351319625745, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_945 : DagTree :=
  DagTree.entry 146082652182 76441718793 292334633056 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087638, opp0 := 76441718857, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351087638, opp0 := 76441718857, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 76710154249, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 76710154249, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 93621587977, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 93621587977, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 351319625737, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082652246, opp0 := 351319625737, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_946 : DagTree := DagTree.split p23_ent_944 438417285230 p23_ent_945

private noncomputable def p23_sub_947 : DagTree := DagTree.split p23_ent_943 438417285198 p23_sub_946

private noncomputable def p23_sub_948 : DagTree := DagTree.split p23_sub_942 438417237454 p23_sub_947

private noncomputable def p23_sub_949 : DagTree := DagTree.split p23_sub_939 438400557307 p23_sub_948

noncomputable def p23_chunk_950 : DagTree := p23_sub_949

private noncomputable def p23_ent_951 : DagTree :=
  DagTree.entry 146082652186 76441718789 292334633056 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087642, opp0 := 76441718853, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351087642, opp0 := 76441718853, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 76710154245, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 76710154245, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 93621587973, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 93621587973, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 351319625733, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082652250, opp0 := 351319625733, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_952 : DagTree :=
  DagTree.entry 146082652163 76441751552 292334665796 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p23_sub_953 : DagTree := DagTree.split p23_ent_951 438417285242 p23_ent_952

private noncomputable def p23_ent_954 : DagTree :=
  DagTree.entry 146082652171 76441751556 292334665808 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p23_ent_955 : DagTree :=
  DagTree.entry 146082652235 76441751572 292334665888 []

private noncomputable def p23_sub_956 : DagTree := DagTree.split p23_ent_954 438417317979 p23_ent_955

private noncomputable def p23_sub_957 : DagTree := DagTree.split p23_sub_953 438417317959 p23_sub_956

private noncomputable def p23_ent_958 : DagTree :=
  DagTree.entry 146082652167 76441817088 292334731336 [(0, .toTable 0)]

private noncomputable def p23_ent_959 : DagTree :=
  DagTree.entry 146082652183 76441817096 292334731360 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163262521367, opp0 := 76710252552, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163262521367, opp0 := 76710252552, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087639, opp0 := 93621686280, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146351087639, opp0 := 93621686280, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 351319724040, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 351319724040, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_960 : DagTree := DagTree.split p23_ent_958 438417383503 p23_ent_959

private noncomputable def p23_ent_961 : DagTree :=
  DagTree.entry 146082652187 76441817092 292334731360 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163262521371, opp0 := 76710252548, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163262521371, opp0 := 76710252548, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087643, opp0 := 93621686276, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146351087643, opp0 := 93621686276, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 351319724036, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 351319724036, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_962 : DagTree :=
  DagTree.entry 146082717722 76441751557 292334731360 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 76710187013, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 76710187013, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 93621620741, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 93621620741, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 351319658501, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146082717786, opp0 := 351319658501, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_963 : DagTree :=
  DagTree.entry 146097881179 76426522628 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146366316635, opp0 := 76426588164, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146366316635, opp0 := 76426588164, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 76694958084, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 76694958084, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 93606391812, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 93606391812, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 351304429572, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146097946715, opp0 := 351304429572, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_964 : DagTree := DagTree.split p23_ent_962 438417449082 p23_ent_963

private noncomputable def p23_sub_965 : DagTree := DagTree.split p23_ent_961 438417383547 p23_sub_964

private noncomputable def p23_sub_966 : DagTree := DagTree.split p23_sub_960 438417383543 p23_sub_965

private noncomputable def p23_sub_967 : DagTree := DagTree.split p23_sub_957 438417318123 p23_sub_966

noncomputable def p23_chunk_968 : DagTree := p23_sub_967

noncomputable def p23_node_969 : DagTree := DagTree.split p23_chunk_950 438417285238 p23_chunk_968

noncomputable def p23_node_970 : DagTree := DagTree.split p23_node_932 438203527540 p23_node_969

private noncomputable def p23_ent_971 : DagTree :=
  DagTree.entry 146114658331 76409745476 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146383093787, opp0 := 76409811012, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146383093787, opp0 := 76409811012, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 76678180932, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 76678180932, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 93589614660, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 93589614660, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 351287652420, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146114723867, opp0 := 351287652420, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_972 : DagTree :=
  DagTree.entry 146131468317 76393000962 292334731360 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146399903773, opp0 := 76393001026, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146399903773, opp0 := 76393001026, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 76661436418, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 76661436418, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 93572870146, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 93572870146, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 351270907906, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146131468381, opp0 := 351270907906, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_973 : DagTree := DagTree.split p23_ent_971 438449324219 p23_ent_972

private noncomputable def p23_ent_974 : DagTree :=
  DagTree.entry 146131501067 76392968212 292334731360 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 76661403668, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 76661403668, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 93572837396, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 93572837396, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 351270875156, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146131501131, opp0 := 351270875156, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_975 : DagTree :=
  DagTree.entry 146132967453 76391403522 292334633056 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401402909, opp0 := 76391403586, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146401402909, opp0 := 76391403586, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 76659838978, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 76659838978, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 93571272706, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 93571272706, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 351269310466, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146132967517, opp0 := 351269310466, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_976 : DagTree := DagTree.split p23_ent_974 438466232427 p23_ent_975

private noncomputable def p23_sub_977 : DagTree := DagTree.split p23_sub_973 438466199677 p23_sub_976

private noncomputable def p23_ent_978 : DagTree :=
  DagTree.entry 146132967517 76391436290 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401402973, opp0 := 76391501826, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146401402973, opp0 := 76391501826, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 76659871746, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 76659871746, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 93571305474, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 93571305474, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 351269343234, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133033053, opp0 := 351269343234, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_979 : DagTree :=
  DagTree.entry 146133000205 76391403522 292334665808 [(0, .toTable 5), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 5), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p23_sub_980 : DagTree := DagTree.split p23_ent_978 438467633405 p23_ent_979

private noncomputable def p23_ent_981 : DagTree :=
  DagTree.entry 146133000221 76391403586 292334665888 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 76391469122, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 76391469122, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 76659839042, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 76659839042, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93571272770, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93571272770, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 351269310530, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 351269310530, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_982 : DagTree :=
  DagTree.entry 146133000221 76391469058 292334731360 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 76391469122, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 76391469122, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351269376002, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 351269376002, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_983 : DagTree :=
  DagTree.entry 146147648194 76376707329 292334617604 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (1, .toTable 4), (2, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_sub_984 : DagTree := DagTree.split p23_ent_982 438467731581 p23_ent_983

private noncomputable def p23_sub_985 : DagTree := DagTree.split p23_ent_981 438467666109 p23_sub_984

private noncomputable def p23_sub_986 : DagTree := DagTree.split p23_sub_980 438467666013 p23_sub_985

private noncomputable def p23_sub_987 : DagTree := DagTree.split p23_sub_977 438467600509 p23_sub_986

noncomputable def p23_chunk_988 : DagTree := p23_sub_987

private noncomputable def p23_ent_989 : DagTree :=
  DagTree.entry 146166538269 76353671170 292330471520 []

private noncomputable def p23_ent_990 : DagTree :=
  DagTree.entry 146082652167 76710187008 292603101256 [(0, .toTable 0)]

private noncomputable def p23_sub_991 : DagTree := DagTree.split p23_ent_989 438497009789 p23_ent_990

private noncomputable def p23_ent_992 : DagTree :=
  DagTree.entry 146082652183 76710187016 292603101280 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163262521367, opp0 := 76710252552, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163262521367, opp0 := 76710252552, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 351588093960, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 351588093960, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_993 : DagTree :=
  DagTree.entry 146082652187 76710187012 292603101280 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163262521371, opp0 := 76710252548, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163262521371, opp0 := 76710252548, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 351588093956, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 351588093956, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_994 : DagTree := DagTree.split p23_ent_992 438685753463 p23_ent_993

private noncomputable def p23_sub_995 : DagTree := DagTree.split p23_sub_991 438685753423 p23_sub_994

private noncomputable def p23_ent_996 : DagTree :=
  DagTree.entry 146147648198 76645142785 292603053064 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147664582, opp0 := 76645143809, next0 := 292603070472, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146147664582, opp0 := 76645143809, next0 := 292603070472, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 76645159169, next0 := 292603070472, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 76645159169, next0 := 292603070472, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93825011969, next0 := 309782923272, footprint := 68, threats := ⟨206158442496, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93825011969, next0 := 309782923272, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 351523049729, next0 := 567480961032, footprint := 36, threats := ⟨3221237760, 2195456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 351523049729, next0 := 567480961032, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_997 : DagTree :=
  DagTree.entry 146147648214 76645142793 292603053088 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147664598, opp0 := 76645143817, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146147664598, opp0 := 76645143817, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 76645159177, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 76645159177, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 93825011977, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 93825011977, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 351523049737, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2195456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146147649238, opp0 := 351523049737, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_998 : DagTree := DagTree.split p23_ent_996 438750701262 p23_ent_997

private noncomputable def p23_ent_999 : DagTree :=
  DagTree.entry 146147665602 76645175553 292603103236 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 76645175557, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 76645175557, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93825044737, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 4194304, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93825044737, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 4061151, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147665606, opp0 := 351523082497, next0 := 567481010184, footprint := 36, threats := ⟨3221237760, 2195456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146147665606, opp0 := 351523082497, next0 := 567481010184, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1000 : DagTree :=
  DagTree.entry 146334314524 76458524675 292603101280 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 76458590211, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 76458590211, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 93638393859, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 93638393859, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 351336431619, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146334314588, opp0 := 351336431619, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1001 : DagTree :=
  DagTree.entry 146351087630 76441751569 292603101280 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 76441817105, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 76441817105, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 93621620753, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 93621620753, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 351319658513, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146351087694, opp0 := 351319658513, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1002 : DagTree := DagTree.split p23_ent_1000 438937415804 p23_ent_1001

private noncomputable def p23_sub_1003 : DagTree := DagTree.split p23_ent_999 438750768838 p23_sub_1002

private noncomputable def p23_sub_1004 : DagTree := DagTree.split p23_sub_998 438750701302 p23_sub_1003

private noncomputable def p23_sub_1005 : DagTree := DagTree.split p23_sub_995 438685753467 p23_sub_1004

noncomputable def p23_chunk_1006 : DagTree := p23_sub_1005

noncomputable def p23_node_1007 : DagTree := DagTree.split p23_chunk_988 438482265798 p23_chunk_1006

private noncomputable def p23_ent_1008 : DagTree :=
  DagTree.entry 146416083650 76376708353 292603054084 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416100034, opp0 := 76376708357, next0 := 292603070472, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146416100034, opp0 := 76376708357, next0 := 292603070472, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 76376724737, next0 := 292603070472, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 76376724737, next0 := 292603070472, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 93556577537, next0 := 309782923272, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 93556577537, next0 := 309782923272, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254615297, next0 := 567480961032, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146416083654, opp0 := 351254615297, next0 := 567480961032, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1009 : DagTree :=
  DagTree.entry 146416083651 76376757504 292603103236 [(0, .toExpr 0 (C4Expr.staticThreat (.safePairs 64))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 76376823040, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 76376823040, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 93556626688, next0 := 309782972424, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 93556626688, next0 := 309782972424, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 351254664448, next0 := 567481010184, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146416083655, opp0 := 351254664448, next0 := 567481010184, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1010 : DagTree := DagTree.split p23_ent_1008 439019137734 p23_ent_1009

private noncomputable def p23_ent_1011 : DagTree :=
  DagTree.entry 146416116035 76376725120 292603103236 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 76376790656, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 76376790656, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 93556594304, next0 := 309782972424, footprint := 68, threats := ⟨206158442496, 520, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 93556594304, next0 := 309782972424, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 351254632064, next0 := 567481010184, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 146416116039, opp0 := 351254632064, next0 := 567481010184, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1012 : DagTree :=
  DagTree.entry 147103998471 75164619208 292078879760 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p23_sub_1013 : DagTree := DagTree.split p23_ent_1011 439019219271 p23_ent_1012

private noncomputable def p23_sub_1014 : DagTree := DagTree.split p23_sub_1010 439019186887 p23_sub_1013

private noncomputable def p23_ent_1015 : DagTree :=
  DagTree.entry 147103998475 75164619204 292078879760 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p23_ent_1016 : DagTree :=
  DagTree.entry 147103998487 75164620232 292078880800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120775703, opp0 := 75168814536, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120775703, opp0 := 75168814536, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 92344489416, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 92344489416, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 350042527176, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 350042527176, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1017 : DagTree := DagTree.split p23_ent_1015 439182878235 p23_ent_1016

private noncomputable def p23_ent_1018 : DagTree :=
  DagTree.entry 147103998491 75164620228 292078880800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120775707, opp0 := 75168814532, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120775707, opp0 := 75168814532, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 92344489412, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 92344489412, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 350042527172, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 350042527172, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1019 : DagTree :=
  DagTree.entry 147103999495 75164619224 292078880800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120776711, opp0 := 75168813528, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120776711, opp0 := 75168813528, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108193799, opp0 := 92344488408, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108193799, opp0 := 92344488408, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108193799, opp0 := 350042526168, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108193799, opp0 := 350042526168, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1020 : DagTree :=
  DagTree.entry 147103999499 75164619220 292078880800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120776715, opp0 := 75168813524, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120776715, opp0 := 75168813524, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108193803, opp0 := 92344488404, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108193803, opp0 := 92344488404, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108193803, opp0 := 350042526164, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2097152, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147108193803, opp0 := 350042526164, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6158303, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1021 : DagTree := DagTree.split p23_ent_1019 439182880295 p23_ent_1020

private noncomputable def p23_sub_1022 : DagTree := DagTree.split p23_ent_1018 439182879291 p23_sub_1021

private noncomputable def p23_sub_1023 : DagTree := DagTree.split p23_sub_1017 439182879287 p23_sub_1022

private noncomputable def p23_sub_1024 : DagTree := DagTree.split p23_sub_1014 439182878231 p23_sub_1023

noncomputable def p23_chunk_1025 : DagTree := p23_sub_1024

private noncomputable def p23_ent_1026 : DagTree :=
  DagTree.entry 147103998487 75168813512 292083074080 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120775703, opp0 := 75168814536, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120775703, opp0 := 75168814536, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 92348682696, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4784128, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 92348682696, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 350046720456, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 350046720456, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1027 : DagTree :=
  DagTree.entry 147103998491 75168813508 292083074080 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147120775707, opp0 := 75168814532, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147120775707, opp0 := 75168814532, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 92348682692, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4784128, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 92348682692, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 350046720452, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 350046720452, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1028 : DagTree := DagTree.split p23_ent_1026 439187072567 p23_ent_1027

private noncomputable def p23_ent_1029 : DagTree :=
  DagTree.entry 147156377608 75229564935 292196204624 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p23_ent_1030 : DagTree :=
  DagTree.entry 147156377624 75233759239 292200398944 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394008, opp0 := 75233759303, next0 := 292200415392, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147156394008, opp0 := 75233759303, next0 := 292200415392, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 92413628423, next0 := 309380268192, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 92413628423, next0 := 309380268192, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 350111666183, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 147156377688, opp0 := 350111666183, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1031 : DagTree := DagTree.split p23_ent_1029 439352582232 p23_ent_1030

private noncomputable def p23_sub_1032 : DagTree := DagTree.split p23_sub_1028 439187072571 p23_sub_1031

private noncomputable def p23_ent_1033 : DagTree :=
  DagTree.entry 147187884551 75198174664 292196321296 [(0, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 75202368968, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 75202368968, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.safePairs 131))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 92378043848, next0 := 309376190496, footprint := 72, threats := ⟨206159216640, 524288, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 92378043848, next0 := 309376190496, footprint := 55, threats := ⟨3271569603, 7731167, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 350076081608, next0 := 567074228256, footprint := 40, threats := ⟨3222011904, 2097152, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 350076081608, next0 := 567074228256, footprint := 87, threats := ⟨206208774339, 6158303, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1034 : DagTree :=
  DagTree.entry 147187884551 75202367944 292200514576 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187885575, opp0 := 75202367960, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147187885575, opp0 := 75202367960, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 75202368968, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2621440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 75202368968, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 5634015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 92382237128, next0 := 309380383776, footprint := 66, threats := ⟨206158430400, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 92382237128, next0 := 309380383776, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 350080274888, next0 := 567078421536, footprint := 34, threats := ⟨3221225664, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 147187884567, opp0 := 350080274888, next0 := 567078421536, footprint := 93, threats := ⟨206209560579, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1035 : DagTree := DagTree.split p23_ent_1033 439384205847 p23_ent_1034

private noncomputable def p23_ent_1036 : DagTree :=
  DagTree.entry 147139600469 75384754186 292334616736 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 75653189642, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 75653189642, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 92564623370, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 92564623370, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 350262661130, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147139616853, opp0 := 350262661130, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1037 : DagTree :=
  DagTree.entry 147139616853 75384754314 292334633248 []

private noncomputable def p23_ent_1038 : DagTree :=
  DagTree.entry 147156377624 75363782663 292330422368 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p23_sub_1039 : DagTree := DagTree.split p23_ent_1037 439474250101 p23_ent_1038

private noncomputable def p23_sub_1040 : DagTree := DagTree.split p23_ent_1036 439474217205 p23_sub_1039

private noncomputable def p23_sub_1041 : DagTree := DagTree.split p23_sub_1035 439388399127 p23_sub_1040

private noncomputable def p23_sub_1042 : DagTree := DagTree.split p23_sub_1032 439356776568 p23_sub_1041

noncomputable def p23_chunk_1043 : DagTree := p23_sub_1042

noncomputable def p23_node_1044 : DagTree := DagTree.split p23_chunk_1025 439182880299 p23_chunk_1043

noncomputable def p23_node_1045 : DagTree := DagTree.split p23_node_1007 438954188910 p23_node_1044

noncomputable def p23_node_1046 : DagTree := DagTree.split p23_node_970 438432547067 p23_node_1045

private noncomputable def p23_ent_1047 : DagTree :=
  DagTree.entry 147156377610 75363782725 292330422416 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p23_ent_1048 : DagTree :=
  DagTree.entry 147156377626 75367977029 292334616736 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 75636412485, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 75636412485, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 92547846213, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 92547846213, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350245883973, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 147156394010, opp0 := 350245883973, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1049 : DagTree := DagTree.split p23_ent_1047 439486800026 p23_ent_1048

private noncomputable def p23_ent_1050 : DagTree :=
  DagTree.entry 147187344277 75601302602 292598908960 [(2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 75605496906, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 75605496906, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 92781171786, next0 := 309778843680, footprint := 72, threats := ⟨206159216640, 4718592, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 147187409813, opp0 := 92781171786, next0 := 309778843680, footprint := 55, threats := ⟨3271569603, 3536863, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 163)))]

private noncomputable def p23_ent_1051 : DagTree :=
  DagTree.entry 147345182728 75447721991 292603166800 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 164525051912, opp0 := 75447722007, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 164525051912, opp0 := 75447722007, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182744, opp0 := 92627591175, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182744, opp0 := 92627591175, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1052 : DagTree := DagTree.split p23_ent_1050 439786253237 p23_ent_1051

private noncomputable def p23_sub_1053 : DagTree := DagTree.split p23_sub_1049 439490994362 p23_sub_1052

private noncomputable def p23_ent_1054 : DagTree :=
  DagTree.entry 147345182856 75447722055 292603166992 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 164525052040, opp0 := 75447722071, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 164525052040, opp0 := 75447722071, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147345182872, opp0 := 92627591239, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 147345182872, opp0 := 92627591239, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1055 : DagTree :=
  DagTree.entry 147424829448 75363815431 292598906960 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p23_sub_1056 : DagTree := DagTree.split p23_ent_1054 439948349848 p23_ent_1055

private noncomputable def p23_ent_1057 : DagTree :=
  DagTree.entry 147424829464 75363880967 292598972512 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 75368075271, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 75368075271, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 92543750151, next0 := 309778841760, footprint := 72, threats := ⟨206159216640, 1048576, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 92543750151, next0 := 309778841760, footprint := 55, threats := ⟨3271569603, 7206879, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350241787911, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 3178496, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350241787911, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 5076959, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1058 : DagTree :=
  DagTree.entry 147424813080 75367976967 292603052128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829464, opp0 := 75367977031, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147424829464, opp0 := 75367977031, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424813144, opp0 := 92547846151, next0 := 309782921376, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 147424813144, opp0 := 92547846151, next0 := 309782921376, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424813144, opp0 := 350245883911, next0 := 567480959136, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 147424813144, opp0 := 350245883911, next0 := 567480959136, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1059 : DagTree := DagTree.split p23_ent_1057 440023801976 p23_ent_1058

private noncomputable def p23_sub_1060 : DagTree := DagTree.split p23_sub_1056 440023736408 p23_sub_1059

private noncomputable def p23_sub_1061 : DagTree := DagTree.split p23_sub_1053 439948349528 p23_sub_1060

noncomputable def p23_chunk_1062 : DagTree := p23_sub_1061

private noncomputable def p23_ent_1063 : DagTree :=
  DagTree.entry 147424829464 75368009735 292603101280 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 75368075271, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 75368075271, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 92547878919, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 92547878919, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350245916679, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 147424829528, opp0 := 350245916679, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1064 : DagTree :=
  DagTree.entry 148195000467 74094522444 292099784992 [(4, .toTable 4)]

private noncomputable def p23_sub_1065 : DagTree := DagTree.split p23_ent_1063 440027930744 p23_ent_1064

private noncomputable def p23_ent_1066 : DagTree :=
  DagTree.entry 148195005582 74128073553 292133341216 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_ent_1067 : DagTree :=
  DagTree.entry 148228047555 74095097088 292133406724 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148295156419, opp0 := 74095097092, next0 := 292200515592, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148295156419, opp0 := 74095097092, next0 := 292200515592, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 74162205952, next0 := 292200515592, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 74162205952, next0 := 292200515592, footprint := 31, threats := ⟨51130563, 6158303, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 91274966272, next0 := 309313275912, footprint := 80, threats := ⟨206208761856, 4260864, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 91274966272, next0 := 309313275912, footprint := 47, threats := ⟨3222024387, 3994591, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 348973004032, next0 := 567011313672, footprint := 48, threats := ⟨3271557120, 2171904, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 148228047559, opp0 := 348973004032, next0 := 567011313672, footprint := 79, threats := ⟨206159229123, 6083551, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1068 : DagTree := DagTree.split p23_ent_1066 440328346798 p23_ent_1067

private noncomputable def p23_sub_1069 : DagTree := DagTree.split p23_sub_1065 440294785459 p23_sub_1068

private noncomputable def p23_ent_1070 : DagTree :=
  DagTree.entry 148262109331 74128076876 292200448288 []

private noncomputable def p23_ent_1071 : DagTree :=
  DagTree.entry 148211290842 74313114885 292334667808 [(2, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148211356378, opp0 := 74581550341, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 6291456, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148211356378, opp0 := 74581550341, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 1963999, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148211356378, opp0 := 91492984069, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 148211356378, opp0 := 91492984069, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_sub_1072 : DagTree := DagTree.split p23_ent_1070 440462557619 p23_ent_1071

private noncomputable def p23_ent_1073 : DagTree :=
  DagTree.entry 148228047063 74296422408 292334731552 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 165407916247, opp0 := 74564857864, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 1024, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 165407916247, opp0 := 74564857864, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8254431, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148228047319, opp0 := 349174329352, next0 := 567212638752, footprint := 48, threats := ⟨3271557120, 2170880, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 148228047319, opp0 := 349174329352, next0 := 567212638752, footprint := 79, threats := ⟨206159229123, 6084575, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1074 : DagTree :=
  DagTree.entry 148262094099 74262250188 292334606368 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148530529555, opp0 := 74262254284, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 148530529555, opp0 := 74262254284, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1075 : DagTree :=
  DagTree.entry 148228023746 74564768257 292603054084 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p23_sub_1076 : DagTree := DagTree.split p23_ent_1074 440596700467 p23_ent_1075

private noncomputable def p23_sub_1077 : DagTree := DagTree.split p23_ent_1073 440562778615 p23_sub_1076

private noncomputable def p23_sub_1078 : DagTree := DagTree.split p23_sub_1072 440545958650 p23_sub_1077

private noncomputable def p23_sub_1079 : DagTree := DagTree.split p23_sub_1069 440361454279 p23_sub_1078

noncomputable def p23_chunk_1080 : DagTree := p23_sub_1079

noncomputable def p23_node_1081 : DagTree := DagTree.split p23_chunk_1062 440027865208 p23_chunk_1080

private noncomputable def p23_ent_1082 : DagTree :=
  DagTree.entry 148418867206 74374037705 292603166992 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 148418867222, opp0 := 91553906889, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 148418867222, opp0 := 91553906889, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1083 : DagTree :=
  DagTree.entry 149251970190 73066980177 292129212448 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p23_sub_1084 : DagTree := DagTree.split p23_ent_1082 441022034198 p23_ent_1083

private noncomputable def p23_ent_1085 : DagTree :=
  DagTree.entry 149251970190 73071108945 292133341216 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_ent_1086 : DagTree :=
  DagTree.entry 149285074434 73038070221 292133406736 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149352183298, opp0 := 73038070237, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149352183298, opp0 := 73038070237, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 73105179085, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 73105179085, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 90217939405, next0 := 309313275936, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 90217939405, next0 := 309313275936, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 347915977165, next0 := 567011313696, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 347915977165, next0 := 567011313696, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1087 : DagTree := DagTree.split p23_ent_1085 441385311406 p23_ent_1086

private noncomputable def p23_sub_1088 : DagTree := DagTree.split p23_sub_1084 441381182638 p23_sub_1087

private noncomputable def p23_ent_1089 : DagTree :=
  DagTree.entry 149284982919 73239371848 292334616848 [(0, .toTable 2), (1, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p23_ent_1090 : DagTree :=
  DagTree.entry 149284983431 73239372104 292334617616 [(0, .toTable 1), (1, .toTable 4), (4, .toTable 5), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p23_sub_1091 : DagTree := DagTree.split p23_ent_1089 441619599767 p23_ent_1090

private noncomputable def p23_ent_1092 : DagTree :=
  DagTree.entry 149284984455 73239372120 292334618656 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 73507807576, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 6324224, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 73507807576, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 1931231, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 90419241304, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 90419241304, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p23_ent_1093 : DagTree :=
  DagTree.entry 149284999303 73239371864 292334633248 []

private noncomputable def p23_ent_1094 : DagTree :=
  DagTree.entry 149334827141 73185448010 292330537232 [(0, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (1, .toExpr 0 (C4Expr.staticThreat (.safePairs 131))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 0 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 0 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p23_sub_1095 : DagTree := DagTree.split p23_ent_1093 441619632551 p23_ent_1094

private noncomputable def p23_sub_1096 : DagTree := DagTree.split p23_ent_1092 441619603111 p23_sub_1095

private noncomputable def p23_sub_1097 : DagTree := DagTree.split p23_sub_1091 441619601047 p23_sub_1096

private noncomputable def p23_sub_1098 : DagTree := DagTree.split p23_sub_1088 441418481170 p23_sub_1097

noncomputable def p23_chunk_1099 : DagTree := p23_sub_1098

private noncomputable def p23_ent_1100 : DagTree :=
  DagTree.entry 149284999303 73507807304 292603068688 []

private noncomputable def p23_ent_1101 : DagTree :=
  DagTree.entry 149334827141 73453817930 292598907152 [(0, .toExpr 2 (C4Expr.staticThreat (.safePairs 163))), (1, .toExpr 2 (C4Expr.staticThreat (.safePairs 163))), (2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 163)))]

private noncomputable def p23_sub_1102 : DagTree := DagTree.split p23_ent_1100 441888067991 p23_ent_1101

private noncomputable def p23_ent_1103 : DagTree :=
  DagTree.entry 149334827157 73458012234 292603101472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 166514696341, opp0 := 73458077770, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 1024, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 166514696341, opp0 := 73458077770, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8254431, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 90637881418, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 90637881418, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334827413, opp0 := 348335919178, next0 := 567481008672, footprint := 36, threats := ⟨3221237760, 2195976, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 149334827413, opp0 := 348335919178, next0 := 567481008672, footprint := 91, threats := ⟨206209548483, 6059479, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1104 : DagTree :=
  DagTree.entry 149334892677 73458012234 292603166992 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892933, opp0 := 73458012250, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334892933, opp0 := 73458012250, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 73458012490, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 90637881418, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 4194304, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 90637881418, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 4061151, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 348335919178, next0 := 567481073952, footprint := 34, threats := ⟨3221225664, 2097152, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 149334892693, opp0 := 348335919178, next0 := 567481073952, footprint := 93, threats := ⟨206209560579, 6158303, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1105 : DagTree := DagTree.split p23_ent_1103 441937928629 p23_ent_1104

private noncomputable def p23_sub_1106 : DagTree := DagTree.split p23_sub_1102 441933734293 p23_sub_1105

private noncomputable def p23_ent_1107 : DagTree :=
  DagTree.entry 149553418887 73239372120 292603053088 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553435271, opp0 := 73239373144, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149553435271, opp0 := 73239373144, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553419911, opp0 := 90419241304, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 149553419911, opp0 := 90419241304, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553419911, opp0 := 348117279064, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 149553419911, opp0 := 348117279064, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1108 : DagTree :=
  DagTree.entry 149553418887 73239373128 292603054096 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553435271, opp0 := 73239373144, next0 := 292603070496, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149553435271, opp0 := 73239373144, next0 := 292603070496, footprint := 31, threats := ⟨51130563, 6125535, 274627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553418903, opp0 := 90419242312, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 149553418903, opp0 := 90419242312, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149553418903, opp0 := 348117280072, next0 := 567480961056, footprint := 36, threats := ⟨3221237760, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 149553418903, opp0 := 348117280072, next0 := 567480961056, footprint := 91, threats := ⟨206209548483, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1109 : DagTree := DagTree.split p23_ent_1107 442156471975 p23_ent_1108

private noncomputable def p23_ent_1110 : DagTree :=
  DagTree.entry 149603262597 73185448026 292598972704 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 97))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 90365317210, next0 := 309778842144, footprint := 72, threats := ⟨206159216640, 0, 262144, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 90365317210, next0 := 309778842144, footprint := 55, threats := ⟨3271569603, 8255455, 536771, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 348063354970, next0 := 567476879904, footprint := 40, threats := ⟨3222011904, 2097152, 262144, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 348063354970, next0 := 567476879904, footprint := 87, threats := ⟨206208774339, 6158303, 536771, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1111 : DagTree :=
  DagTree.entry 149603262597 73189576794 292603101472 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 65))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 90369445978, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 520, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 90369445978, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8254935, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 348067483738, next0 := 567481008672, footprint := 36, threats := ⟨3221237760, 2130440, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 348067483738, next0 := 567481008672, footprint := 91, threats := ⟨206209548483, 6125015, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1112 : DagTree :=
  DagTree.entry 149603262597 73189642314 292603166992 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 149603262853, opp0 := 73189642330, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 0 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 0 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p23_sub_1113 : DagTree := DagTree.split p23_ent_1111 442206364069 p23_ent_1112

private noncomputable def p23_sub_1114 : DagTree := DagTree.split p23_ent_1110 442202235301 p23_sub_1113

private noncomputable def p23_sub_1115 : DagTree := DagTree.split p23_sub_1109 442156472983 p23_sub_1114

private noncomputable def p23_sub_1116 : DagTree := DagTree.split p23_sub_1106 441938059669 p23_sub_1115

noncomputable def p23_chunk_1117 : DagTree := p23_sub_1116

noncomputable def p23_node_1118 : DagTree := DagTree.split p23_chunk_1099 441665364373 p23_chunk_1117

noncomputable def p23_node_1119 : DagTree := DagTree.split p23_node_1081 440831077830 p23_node_1118

private noncomputable def p23_ent_1120 : DagTree :=
  DagTree.entry 151515848712 71008555015 292334665808 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p23_ent_1121 : DagTree :=
  DagTree.entry 151515848712 71272796167 292598906960 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p23_sub_1122 : DagTree := DagTree.split p23_ent_1120 443850514520 p23_ent_1121

private noncomputable def p23_ent_1123 : DagTree :=
  DagTree.entry 141001233794 98971419201 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 690757047682, opp0 := 373849326145, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 690757047682, opp0 := 373849326145, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1124 : DagTree :=
  DagTree.entry 141001233802 98971419205 309782915088 []

private noncomputable def p23_sub_1125 : DagTree := DagTree.split p23_ent_1123 450784148870 p23_ent_1124

private noncomputable def p23_sub_1126 : DagTree := DagTree.split p23_sub_1122 444114755672 p23_sub_1125

private noncomputable def p23_ent_1127 : DagTree :=
  DagTree.entry 141034788232 98937864775 309782915088 []

private noncomputable def p23_ent_1128 : DagTree :=
  DagTree.entry 141752546579 97716798156 309279606816 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p23_sub_1129 : DagTree := DagTree.split p23_ent_1127 450817703320 p23_ent_1128

private noncomputable def p23_ent_1130 : DagTree :=
  DagTree.entry 141819655443 97750352588 309380270112 []

private noncomputable def p23_ent_1131 : DagTree :=
  DagTree.entry 142826356883 96643100748 309279719712 [(6, .toTable 6)]

private noncomputable def p23_ent_1132 : DagTree :=
  DagTree.entry 143181742090 96790904837 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p23_sub_1133 : DagTree := DagTree.split p23_ent_1131 452106076595 p23_ent_1132

private noncomputable def p23_sub_1134 : DagTree := DagTree.split p23_ent_1130 451199925555 p23_sub_1133

private noncomputable def p23_sub_1135 : DagTree := DagTree.split p23_sub_1129 451032153395 p23_sub_1134

private noncomputable def p23_sub_1136 : DagTree := DagTree.split p23_sub_1126 450784148890 p23_sub_1135

noncomputable def p23_chunk_1137 : DagTree := p23_sub_1136

private noncomputable def p23_ent_1138 : DagTree :=
  DagTree.entry 143181742154 96790904853 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p23_ent_1139 : DagTree :=
  DagTree.entry 143181750282 96790908933 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p23_sub_1140 : DagTree := DagTree.split p23_ent_1138 452964651242 p23_ent_1139

private noncomputable def p23_ent_1141 : DagTree :=
  DagTree.entry 143181750346 96790908949 309782921376 []

private noncomputable def p23_ent_1142 : DagTree :=
  DagTree.entry 143903769794 95565689601 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143903769802, opp0 := 95565689605, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 143903769802, opp0 := 95565689605, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p23_sub_1143 : DagTree := DagTree.split p23_ent_1141 452964671722 p23_ent_1142

private noncomputable def p23_sub_1144 : DagTree := DagTree.split p23_sub_1140 452964671578 p23_sub_1143

private noncomputable def p23_ent_1145 : DagTree :=
  DagTree.entry 143903777858 95565681537 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143903777866, opp0 := 95565681541, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 143903777866, opp0 := 95565681541, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p23_ent_1146 : DagTree :=
  DagTree.entry 145126404610 94577934785 309514601476 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145126405634, opp0 := 94577934789, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 145126405634, opp0 := 94577934789, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145126404614, opp0 := 94577935809, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 145126404614, opp0 := 94577935809, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145126404614, opp0 := 94846370241, next0 := 309783036936, footprint := 66, threats := ⟨206158430400, 4194304, 524288, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 145126404614, opp0 := 94846370241, next0 := 309783036936, footprint := 61, threats := ⟨3272355843, 4061151, 274627, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1147 : DagTree := DagTree.split p23_ent_1145 453183499334 p23_ent_1146

private noncomputable def p23_ent_1148 : DagTree :=
  DagTree.entry 145262645255 94710014040 309782921376 [(1, .toTable 1)]

private noncomputable def p23_ent_1149 : DagTree :=
  DagTree.entry 145262645511 94710014168 309782921760 []

private noncomputable def p23_ent_1150 : DagTree :=
  DagTree.entry 145392693762 94580015553 309782971396 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145392694786, opp0 := 94580015557, next0 := 309782972424, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 145392694786, opp0 := 94580015557, next0 := 309782972424, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145392693766, opp0 := 94580016577, next0 := 309782972424, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 145392693766, opp0 := 94580016577, next0 := 309782972424, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145392693766, opp0 := 94580081089, next0 := 309783036936, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 145392693766, opp0 := 94580081089, next0 := 309783036936, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1151 : DagTree := DagTree.split p23_ent_1149 455045567271 p23_ent_1150

private noncomputable def p23_sub_1152 : DagTree := DagTree.split p23_ent_1148 455045566631 p23_sub_1151

private noncomputable def p23_sub_1153 : DagTree := DagTree.split p23_sub_1147 454641006086 p23_sub_1152

private noncomputable def p23_sub_1154 : DagTree := DagTree.split p23_sub_1144 453183491270 p23_sub_1153

noncomputable def p23_chunk_1155 : DagTree := p23_sub_1154

noncomputable def p23_node_1156 : DagTree := DagTree.split p23_chunk_1137 452964651098 p23_chunk_1155

private noncomputable def p23_ent_1157 : DagTree :=
  DagTree.entry 145394774034 94577934413 309782970528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145394839570, opp0 := 94577934541, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 524288, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 145394839570, opp0 := 94577934541, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 145394774162, opp0 := 94577999949, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 524288, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 145394774162, opp0 := 94577999949, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1158 : DagTree :=
  DagTree.entry 146030772299 93421842436 309262876816 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030837835, opp0 := 93421842452, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93438619652, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93438619652, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 368299749380, next0 := 584140783776, footprint := 20, threats := ⟨50343936, 66048, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 368299749380, next0 := 584140783776, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1159 : DagTree := DagTree.split p23_ent_1157 455177744562 p23_ent_1158

private noncomputable def p23_ent_1160 : DagTree :=
  DagTree.entry 146030772315 93421842564 309262876960 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93421908100, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93421908100, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93438619780, next0 := 309279654432, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 93438619780, next0 := 309279654432, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 368299749508, next0 := 584140784160, footprint := 20, threats := ⟨50343936, 66048, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146030772571, opp0 := 368299749508, next0 := 584140784160, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1161 : DagTree :=
  DagTree.entry 146030805083 93421875204 309262942368 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805339, opp0 := 93421875332, next0 := 309262942752, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030805339, opp0 := 93421875332, next0 := 309262942752, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p23_sub_1162 : DagTree := DagTree.split p23_ent_1160 455293649275 p23_ent_1161

private noncomputable def p23_sub_1163 : DagTree := DagTree.split p23_sub_1159 455293649115 p23_sub_1162

private noncomputable def p23_ent_1164 : DagTree :=
  DagTree.entry 146065862734 93432889473 309309014288 []

private noncomputable def p23_ent_1165 : DagTree :=
  DagTree.entry 146070057046 93432889481 309313208608 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420947963990, opp0 := 93432955017, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420947963990, opp0 := 93432955017, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070122582, opp0 := 368310796425, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 146070122582, opp0 := 368310796425, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1166 : DagTree := DagTree.split p23_ent_1164 455374877022 p23_ent_1165

private noncomputable def p23_ent_1167 : DagTree :=
  DagTree.entry 146070122580 93432889355 309313274016 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420948029524, opp0 := 93432889483, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 420948029524, opp0 := 93432889483, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146070122708, opp0 := 368310796299, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 146070122708, opp0 := 368310796299, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1168 : DagTree :=
  DagTree.entry 146082652167 93621620736 309514534984 [(0, .toTable 0)]

private noncomputable def p23_ent_1169 : DagTree :=
  DagTree.entry 146082652183 93621620744 309514535008 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087639, opp0 := 93621686280, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146351087639, opp0 := 93621686280, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 368499527688, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 73856, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146082652247, opp0 := 368499527688, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8181599, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1170 : DagTree := DagTree.split p23_ent_1168 455597187151 p23_ent_1169

private noncomputable def p23_sub_1171 : DagTree := DagTree.split p23_ent_1167 455383396596 p23_sub_1170

private noncomputable def p23_sub_1172 : DagTree := DagTree.split p23_sub_1166 455383265654 p23_sub_1171

private noncomputable def p23_sub_1173 : DagTree := DagTree.split p23_sub_1163 455293747451 p23_sub_1172

noncomputable def p23_chunk_1174 : DagTree := p23_sub_1173

private noncomputable def p23_ent_1175 : DagTree :=
  DagTree.entry 146082652187 93621620740 309514535008 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146351087643, opp0 := 93621686276, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146351087643, opp0 := 93621686276, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 368499527684, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 73856, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146082652251, opp0 := 368499527684, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8181599, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1176 : DagTree :=
  DagTree.entry 146133000221 93571272706 309514535008 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93571272770, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93571272770, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93839708162, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93839708162, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 368449179650, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 73858, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146133000285, opp0 := 368449179650, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8181597, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1177 : DagTree := DagTree.split p23_ent_1175 455597187195 p23_ent_1176

private noncomputable def p23_ent_1178 : DagTree :=
  DagTree.entry 146147648198 93556576513 309514486792 [(0, .toExpr 4 (C4Expr.staticThreat (.safePairs 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147664582, opp0 := 93556577537, next0 := 309514504200, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147664582, opp0 := 93556577537, next0 := 309514504200, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93556592897, next0 := 309514504200, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93556592897, next0 := 309514504200, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93825011969, next0 := 309782923272, footprint := 68, threats := ⟨206158442496, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 93825011969, next0 := 309782923272, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 368434483457, next0 := 584392394760, footprint := 20, threats := ⟨50343936, 73728, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146147649222, opp0 := 368434483457, next0 := 584392394760, footprint := 107, threats := ⟨209380442307, 8181727, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1179 : DagTree :=
  DagTree.entry 146147665602 93556609281 309514536964 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93556609285, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 4718592, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93556609285, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93825044737, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 4194304, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 146147731138, opp0 := 93825044737, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 4061151, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146147665606, opp0 := 368434516225, next0 := 584392443912, footprint := 20, threats := ⟨50343936, 73728, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 146147665606, opp0 := 368434516225, next0 := 584392443912, footprint := 107, threats := ⟨209380442307, 8181727, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1180 : DagTree := DagTree.split p23_ent_1178 455662134990 p23_ent_1179

private noncomputable def p23_sub_1181 : DagTree := DagTree.split p23_sub_1177 455647535229 p23_sub_1180

private noncomputable def p23_ent_1182 : DagTree :=
  DagTree.entry 147103998487 92344488392 309258748960 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 92344489416, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108192791, opp0 := 92344489416, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 92348682696, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4784128, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 92348682696, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 367222395336, next0 := 584136656928, footprint := 24, threats := ⟨51118080, 1114176, 262144, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 147103999511, opp0 := 367222395336, next0 := 584136656928, footprint := 103, threats := ⟨209379668163, 7141279, 536771, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1183 : DagTree :=
  DagTree.entry 147103998491 92344488388 309258748960 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 92344489412, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 524288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147108192795, opp0 := 92344489412, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 92348682692, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 4784128, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 92348682692, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 367222395332, next0 := 584136656928, footprint := 24, threats := ⟨51118080, 1114176, 262144, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 147103999515, opp0 := 367222395332, next0 := 584136656928, footprint := 103, threats := ⟨209379668163, 7141279, 536771, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_sub_1184 : DagTree := DagTree.split p23_ent_1182 456362747447 p23_ent_1183

private noncomputable def p23_ent_1185 : DagTree :=
  DagTree.entry 148228023746 91476201985 309514487812 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p23_ent_1186 : DagTree :=
  DagTree.entry 149284984455 90419241288 309514487824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 90419241304, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285000839, opp0 := 90419241304, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 90687676744, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 90687676744, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 365297148232, next0 := 584392394784, footprint := 20, threats := ⟨50343936, 65536, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 365297148232, next0 := 584392394784, footprint := 107, threats := ⟨209380442307, 8189919, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p23_ent_1187 : DagTree :=
  DagTree.entry 149284999303 90419241032 309514502416 []

private noncomputable def p23_sub_1188 : DagTree := DagTree.split p23_ent_1186 458799472279 p23_ent_1187

private noncomputable def p23_sub_1189 : DagTree := DagTree.split p23_ent_1185 457742511558 p23_sub_1188

private noncomputable def p23_sub_1190 : DagTree := DagTree.split p23_sub_1184 456362747451 p23_sub_1189

private noncomputable def p23_sub_1191 : DagTree := DagTree.split p23_sub_1181 455662202566 p23_sub_1190

noncomputable def p23_chunk_1192 : DagTree := p23_sub_1191

noncomputable def p23_node_1193 : DagTree := DagTree.split p23_chunk_1174 455597187191 p23_chunk_1192

noncomputable def p23_node_1194 : DagTree := DagTree.split p23_node_1156 455175665158 p23_node_1193

noncomputable def p23_node_1195 : DagTree := DagTree.split p23_node_1119 442206429589 p23_node_1194

noncomputable def p23_node_1196 : DagTree := DagTree.split p23_node_1046 439486799992 p23_node_1195

noncomputable def p23_node_1197 : DagTree := DagTree.split p23_node_897 438113845467 p23_node_1196

noncomputable def p23_node_1198 : DagTree := DagTree.split p23_node_598 419910474926 p23_node_1197

noncomputable def part_23 : DagTree := p23_node_1198

end LeanC4PL.Exports.B7x5Draw1
