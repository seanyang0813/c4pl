import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p19_ent_0 : DagTree :=
  DagTree.entry 108343317 206309998794 276228604192 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250261, opp0 := 206578434250, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250261, opp0 := 206578434250, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_1 : DagTree :=
  DagTree.entry 108343364 206309998723 276228604168 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250308, opp0 := 206578434179, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250308, opp0 := 206578434179, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_2 : DagTree := DagTree.split p19_ent_0 276336947509 p19_ent_1

private noncomputable def p19_ent_3 : DagTree :=
  DagTree.entry 108343380 206309998731 276228604192 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250324, opp0 := 206578434187, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250324, opp0 := 206578434187, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_4 : DagTree :=
  DagTree.entry 108343444 206309998667 276228604192 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250388, opp0 := 206578434123, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250388, opp0 := 206578434123, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_sub_5 : DagTree := DagTree.split p19_ent_3 276336947572 p19_ent_4

private noncomputable def p19_sub_6 : DagTree := DagTree.split p19_sub_2 276336947532 p19_sub_5

private noncomputable def p19_ent_7 : DagTree :=
  DagTree.entry 136053654 206277967945 276224283680 [(1, .toTable 2)]

private noncomputable def p19_ent_8 : DagTree :=
  DagTree.entry 136053658 206277967941 276224283680 [(1, .toTable 2)]

private noncomputable def p19_sub_9 : DagTree := DagTree.split p19_ent_7 276360337334 p19_ent_8

private noncomputable def p19_ent_10 : DagTree :=
  DagTree.entry 136057750 206277968969 276224288800 []

private noncomputable def p19_ent_11 : DagTree :=
  DagTree.entry 136057754 206277968965 276224288800 []

private noncomputable def p19_sub_12 : DagTree := DagTree.split p19_ent_10 276360346550 p19_ent_11

private noncomputable def p19_sub_13 : DagTree := DagTree.split p19_sub_9 276360337338 p19_sub_12

private noncomputable def p19_sub_14 : DagTree := DagTree.split p19_sub_6 276336947636 p19_sub_13

noncomputable def p19_chunk_15 : DagTree := p19_sub_14

private noncomputable def p19_ent_16 : DagTree :=
  DagTree.entry 136058262 206277968457 276224288800 []

private noncomputable def p19_ent_17 : DagTree :=
  DagTree.entry 136058638 206277968081 276224288800 []

private noncomputable def p19_sub_18 : DagTree := DagTree.split p19_ent_16 276360347062 p19_ent_17

private noncomputable def p19_ent_19 : DagTree :=
  DagTree.entry 136058650 206277968069 276224288800 []

private noncomputable def p19_ent_20 : DagTree :=
  DagTree.entry 136054222 206282162705 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275013961166, opp0 := 206550598161, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 65536, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275013961166, opp0 := 206550598161, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_sub_21 : DagTree := DagTree.split p19_ent_19 276360347450 p19_ent_20

private noncomputable def p19_sub_22 : DagTree := DagTree.split p19_sub_18 276360347438 p19_sub_21

private noncomputable def p19_ent_23 : DagTree :=
  DagTree.entry 136054606 206282162321 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275013961550, opp0 := 206550597777, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 65536, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275013961550, opp0 := 206550597777, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_24 : DagTree :=
  DagTree.entry 136134875 206282207236 276228604192 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275014041819, opp0 := 206550642692, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275014041819, opp0 := 206550642692, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_sub_25 : DagTree := DagTree.split p19_ent_23 276364533614 p19_ent_24

private noncomputable def p19_ent_26 : DagTree :=
  DagTree.entry 136167642 206282174469 276228604192 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275014074586, opp0 := 206550609925, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275014074586, opp0 := 206550609925, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_27 : DagTree :=
  DagTree.entry 140247126 206277967881 276228477088 [(1, .toTable 1), (4, .toTable 6), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_28 : DagTree :=
  DagTree.entry 140247303 206277968064 276228477448 [(0, .toTable 4)]

private noncomputable def p19_sub_29 : DagTree := DagTree.split p19_ent_27 276368724214 p19_ent_28

private noncomputable def p19_sub_30 : DagTree := DagTree.split p19_ent_26 276364771834 p19_sub_29

private noncomputable def p19_sub_31 : DagTree := DagTree.split p19_sub_25 276364739067 p19_sub_30

private noncomputable def p19_sub_32 : DagTree := DagTree.split p19_sub_22 276364533230 p19_sub_31

noncomputable def p19_chunk_33 : DagTree := p19_sub_32

noncomputable def p19_node_34 : DagTree := DagTree.split p19_chunk_15 276360346554 p19_chunk_33

private noncomputable def p19_ent_35 : DagTree :=
  DagTree.entry 140247382 206277968009 276228477472 [(1, .toTable 1), (4, .toTable 6), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_36 : DagTree :=
  DagTree.entry 140248406 206277968521 276228479008 [(4, .toTable 6), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_sub_37 : DagTree := DagTree.split p19_ent_35 276368724854 p19_ent_36

private noncomputable def p19_ent_38 : DagTree :=
  DagTree.entry 140248858 206277968069 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155802, opp0 := 206546403525, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155802, opp0 := 206546403525, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_39 : DagTree :=
  DagTree.entry 140248906 206277968021 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275018155850, opp0 := 206546403477, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275018155850, opp0 := 206546403477, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_sub_40 : DagTree := DagTree.split p19_ent_38 276368727866 p19_ent_39

private noncomputable def p19_sub_41 : DagTree := DagTree.split p19_sub_37 276368727414 p19_sub_40

private noncomputable def p19_ent_42 : DagTree :=
  DagTree.entry 140247815 206277972160 276228482056 [(0, .toTable 2)]

private noncomputable def p19_ent_43 : DagTree :=
  DagTree.entry 140251403 206277968068 276228481552 [(2, .toTable 0)]

private noncomputable def p19_sub_44 : DagTree := DagTree.split p19_ent_42 276368729871 p19_ent_43

private noncomputable def p19_ent_45 : DagTree :=
  DagTree.entry 140251419 206277976260 276228489760 [(1, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_46 : DagTree :=
  DagTree.entry 140252443 206277976772 276228491296 [(4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_47 : DagTree :=
  DagTree.entry 140256007 206277972168 276228490256 []

private noncomputable def p19_sub_48 : DagTree := DagTree.split p19_ent_46 276368743739 p19_ent_47

private noncomputable def p19_sub_49 : DagTree := DagTree.split p19_ent_45 276368741179 p19_sub_48

private noncomputable def p19_sub_50 : DagTree := DagTree.split p19_sub_44 276368732955 p19_sub_49

private noncomputable def p19_sub_51 : DagTree := DagTree.split p19_sub_41 276368727914 p19_sub_50

noncomputable def p19_chunk_52 : DagTree := p19_sub_51

private noncomputable def p19_ent_53 : DagTree :=
  DagTree.entry 140296219 206277980228 276228538528 [(2, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p19_ent_54 : DagTree :=
  DagTree.entry 140296347 206278045764 276228604192 []

private noncomputable def p19_sub_55 : DagTree := DagTree.split p19_ent_53 276368834747 p19_ent_54

private noncomputable def p19_ent_56 : DagTree :=
  DagTree.entry 168650049 206245499520 276224411650 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p19_ent_57 : DagTree :=
  DagTree.entry 171188358 206242844737 276224295176 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_58 : DagTree := DagTree.split p19_ent_56 276393061699 p19_ent_57

private noncomputable def p19_sub_59 : DagTree := DagTree.split p19_sub_55 276368900539 p19_sub_58

private noncomputable def p19_ent_60 : DagTree :=
  DagTree.entry 171188366 206242844993 276224295440 [(0, .toTable 1)]

private noncomputable def p19_ent_61 : DagTree :=
  DagTree.entry 171188878 206242845009 276224295968 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 6), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_sub_62 : DagTree := DagTree.split p19_ent_60 276395483806 p19_ent_61

private noncomputable def p19_ent_63 : DagTree :=
  DagTree.entry 171188886 206242845001 276224295968 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_ent_64 : DagTree :=
  DagTree.entry 171188890 206242844997 276224295968 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_ent_65 : DagTree :=
  DagTree.entry 171204742 206242844745 276224311568 []

private noncomputable def p19_sub_66 : DagTree := DagTree.split p19_ent_64 276395484858 p19_ent_65

private noncomputable def p19_sub_67 : DagTree := DagTree.split p19_ent_63 276395484854 p19_sub_66

private noncomputable def p19_sub_68 : DagTree := DagTree.split p19_sub_62 276395484846 p19_sub_67

private noncomputable def p19_sub_69 : DagTree := DagTree.split p19_sub_59 276395483534 p19_sub_68

noncomputable def p19_chunk_70 : DagTree := p19_sub_69

noncomputable def p19_node_71 : DagTree := DagTree.split p19_chunk_52 276368746263 p19_chunk_70

noncomputable def p19_node_72 : DagTree := DagTree.split p19_node_34 276368724751 p19_node_71

private noncomputable def p19_ent_73 : DagTree :=
  DagTree.entry 171205262 206242846033 276224313376 []

private noncomputable def p19_ent_74 : DagTree :=
  DagTree.entry 171205270 206242846025 276224313376 []

private noncomputable def p19_sub_75 : DagTree := DagTree.split p19_ent_73 276395518638 p19_ent_74

private noncomputable def p19_ent_76 : DagTree :=
  DagTree.entry 171205274 206242846021 276224313376 []

private noncomputable def p19_ent_77 : DagTree :=
  DagTree.entry 171192348 206242889731 276224344160 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p19_sub_78 : DagTree := DagTree.split p19_ent_76 276395518650 p19_ent_77

private noncomputable def p19_sub_79 : DagTree := DagTree.split p19_sub_75 276395518646 p19_sub_78

private noncomputable def p19_ent_80 : DagTree :=
  DagTree.entry 171188366 206247039041 276228489488 []

private noncomputable def p19_ent_81 : DagTree :=
  DagTree.entry 171205262 206247039313 276228506656 []

private noncomputable def p19_sub_82 : DagTree := DagTree.split p19_ent_80 276399677854 p19_ent_81

private noncomputable def p19_ent_83 : DagTree :=
  DagTree.entry 171205270 206247039305 276228506656 []

private noncomputable def p19_ent_84 : DagTree :=
  DagTree.entry 171205274 206247039301 276228506656 []

private noncomputable def p19_ent_85 : DagTree :=
  DagTree.entry 171200714 206247075845 276228538640 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_sub_86 : DagTree := DagTree.split p19_ent_84 276399711930 p19_ent_85

private noncomputable def p19_sub_87 : DagTree := DagTree.split p19_ent_83 276399711926 p19_sub_86

private noncomputable def p19_sub_88 : DagTree := DagTree.split p19_sub_82 276399711918 p19_sub_87

private noncomputable def p19_sub_89 : DagTree := DagTree.split p19_sub_79 276395536508 p19_sub_88

noncomputable def p19_chunk_90 : DagTree := p19_sub_89

private noncomputable def p19_ent_91 : DagTree :=
  DagTree.entry 171201222 206247076105 276228539408 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_ent_92 : DagTree :=
  DagTree.entry 171254427 206247088452 276228604960 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_sub_93 : DagTree := DagTree.split p19_ent_91 276399740630 p19_ent_92

private noncomputable def p19_ent_94 : DagTree :=
  DagTree.entry 172782912 206245495425 276228540418 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p19_ent_95 : DagTree :=
  DagTree.entry 172843329 206245499520 276228604930 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p19_sub_96 : DagTree := DagTree.split p19_ent_94 276401323330 p19_ent_95

private noncomputable def p19_sub_97 : DagTree := DagTree.split p19_sub_93 276399859387 p19_sub_96

private noncomputable def p19_ent_98 : DagTree :=
  DagTree.entry 175383182 206242894145 276228539408 [(0, .toTable 2)]

private noncomputable def p19_ent_99 : DagTree :=
  DagTree.entry 175448718 206242894161 276228604960 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_sub_100 : DagTree := DagTree.split p19_ent_98 276403922590 p19_ent_99

private noncomputable def p19_ent_101 : DagTree :=
  DagTree.entry 175448726 206242894153 276228604960 [(1, .toTable 4)]

private noncomputable def p19_ent_102 : DagTree :=
  DagTree.entry 175448730 206242894149 276228604960 [(1, .toTable 4)]

private noncomputable def p19_ent_103 : DagTree :=
  DagTree.entry 203161678 206210859153 276224282912 [(1, .toTable 6), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_sub_104 : DagTree := DagTree.split p19_ent_102 276404053690 p19_ent_103

private noncomputable def p19_sub_105 : DagTree := DagTree.split p19_ent_101 276404053686 p19_sub_104

private noncomputable def p19_sub_106 : DagTree := DagTree.split p19_sub_100 276404053678 p19_sub_105

private noncomputable def p19_sub_107 : DagTree := DagTree.split p19_sub_97 276401448259 p19_sub_106

noncomputable def p19_chunk_108 : DagTree := p19_sub_107

noncomputable def p19_node_109 : DagTree := DagTree.split p19_chunk_90 276399739354 p19_chunk_108

private noncomputable def p19_ent_110 : DagTree :=
  DagTree.entry 203165774 206215053457 276228481312 [(2, .toTable 2)]

private noncomputable def p19_ent_111 : DagTree :=
  DagTree.entry 203182158 206215061649 276228505888 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471617614, opp0 := 206215061905, next0 := 276496941600, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 471617614, opp0 := 206215061905, next0 := 276496941600, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_112 : DagTree := DagTree.split p19_ent_110 276431647086 p19_ent_111

private noncomputable def p19_ent_113 : DagTree :=
  DagTree.entry 218947649 206199394432 276228604162 [(0, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1292689473, opp0 := 206467829888, next0 := 277570781442, footprint := 66, threats := ⟨206158430400, 1024, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1292689473, opp0 := 206467829888, next0 := 277570781442, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947905, opp0 := 207273136256, next0 := 277302346242, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 218947905, opp0 := 207273136256, next0 := 277302346242, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_ent_114 : DagTree :=
  DagTree.entry 218947905 206199394434 276228604420 [(1, .toMirror 6)]

private noncomputable def p19_sub_115 : DagTree := DagTree.split p19_ent_113 276447551811 p19_ent_114

private noncomputable def p19_sub_116 : DagTree := DagTree.split p19_sub_112 276431688046 p19_sub_115

private noncomputable def p19_ent_117 : DagTree :=
  DagTree.entry 235696450 206178452097 276224410628 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p19_ent_118 : DagTree :=
  DagTree.entry 236195843 206177837120 276224295044 [(4, .toTable 2)]

private noncomputable def p19_sub_119 : DagTree := DagTree.split p19_ent_117 276460107078 p19_ent_118

private noncomputable def p19_ent_120 : DagTree :=
  DagTree.entry 238293504 206175732160 276224287745 [(4, .toTable 2)]

private noncomputable def p19_ent_121 : DagTree :=
  DagTree.entry 238293132 206175740227 276224295440 [(4, .toTable 1)]

private noncomputable def p19_ent_122 : DagTree :=
  DagTree.entry 235696450 206182580865 276228539396 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p19_sub_123 : DagTree := DagTree.split p19_ent_121 276462588572 p19_ent_122

private noncomputable def p19_sub_124 : DagTree := DagTree.split p19_ent_120 276462581249 p19_sub_123

private noncomputable def p19_sub_125 : DagTree := DagTree.split p19_sub_119 276460490887 p19_sub_124

private noncomputable def p19_sub_126 : DagTree := DagTree.split p19_sub_116 276447552325 p19_sub_125

noncomputable def p19_chunk_127 : DagTree := p19_sub_126

private noncomputable def p19_ent_128 : DagTree :=
  DagTree.entry 238293148 206179934531 276228489760 [(4, .toTable 1)]

private noncomputable def p19_ent_129 : DagTree :=
  DagTree.entry 238293644 206179934531 276228490256 [(4, .toTable 0)]

private noncomputable def p19_sub_130 : DagTree := DagTree.split p19_ent_128 276466782908 p19_ent_129

private noncomputable def p19_ent_131 : DagTree :=
  DagTree.entry 34886106 206645501957 276490650144 [(1, .toTable 2)]

private noncomputable def p19_ent_132 : DagTree :=
  DagTree.entry 34918874 206645502469 276490683424 []

private noncomputable def p19_sub_133 : DagTree := DagTree.split p19_ent_131 276525536250 p19_ent_132

private noncomputable def p19_sub_134 : DagTree := DagTree.split p19_sub_130 276466783900 p19_sub_133

private noncomputable def p19_ent_135 : DagTree :=
  DagTree.entry 34919118 206645502225 276490683424 []

private noncomputable def p19_ent_136 : DagTree :=
  DagTree.entry 34919130 206645502213 276490683424 []

private noncomputable def p19_sub_137 : DagTree := DagTree.split p19_ent_135 276525602542 p19_ent_136

private noncomputable def p19_ent_138 : DagTree :=
  DagTree.entry 36986973 206645530626 276492779680 []

private noncomputable def p19_ent_139 : DagTree :=
  DagTree.entry 37019671 206649692168 276496973920 []

private noncomputable def p19_ent_140 : DagTree :=
  DagTree.entry 37019675 206649692164 276496973920 []

private noncomputable def p19_sub_141 : DagTree := DagTree.split p19_ent_139 276533993591 p19_ent_140

private noncomputable def p19_sub_142 : DagTree := DagTree.split p19_ent_138 276529766653 p19_sub_141

private noncomputable def p19_sub_143 : DagTree := DagTree.split p19_sub_137 276525602554 p19_sub_142

private noncomputable def p19_sub_144 : DagTree := DagTree.split p19_sub_134 276525602298 p19_sub_143

noncomputable def p19_chunk_145 : DagTree := p19_sub_144

noncomputable def p19_node_146 : DagTree := DagTree.split p19_chunk_127 276464235846 p19_chunk_145

noncomputable def p19_node_147 : DagTree := DagTree.split p19_node_109 276427444590 p19_node_146

noncomputable def p19_node_148 : DagTree := DagTree.split p19_node_72 276395516310 p19_node_147

private noncomputable def p19_ent_149 : DagTree :=
  DagTree.entry 37019677 206649692162 276496973920 []

private noncomputable def p19_ent_150 : DagTree :=
  DagTree.entry 53764546 206632947713 276496974340 []

private noncomputable def p19_sub_151 : DagTree := DagTree.split p19_ent_149 276533993597 p19_ent_150

private noncomputable def p19_ent_152 : DagTree :=
  DagTree.entry 57958401 206628753408 276496973890 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865345, opp0 := 206628818944, next0 := 551374946370, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865345, opp0 := 206628818944, next0 := 551374946370, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p19_ent_153 : DagTree :=
  DagTree.entry 57958405 206628753410 276496973896 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865349, opp0 := 206628818946, next0 := 551374946376, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865349, opp0 := 206628818946, next0 := 551374946376, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_154 : DagTree := DagTree.split p19_ent_152 276554932291 p19_ent_153

private noncomputable def p19_sub_155 : DagTree := DagTree.split p19_sub_151 276550738886 p19_sub_154

private noncomputable def p19_ent_156 : DagTree :=
  DagTree.entry 57958421 206628753418 276496973920 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865365, opp0 := 206628818954, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865365, opp0 := 206628818954, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_157 : DagTree :=
  DagTree.entry 57958466 206628753409 276496973956 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_158 : DagTree := DagTree.split p19_ent_156 276554932341 p19_ent_157

private noncomputable def p19_ent_159 : DagTree :=
  DagTree.entry 57958474 206628753413 276496973968 [(0, .toTable 2), (2, .toTable 0), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p19_ent_160 : DagTree :=
  DagTree.entry 57958470 206628753537 276496974088 [(1, .toTable 0)]

private noncomputable def p19_sub_161 : DagTree := DagTree.split p19_ent_159 276554932442 p19_ent_160

private noncomputable def p19_sub_162 : DagTree := DagTree.split p19_sub_158 276554932422 p19_sub_161

private noncomputable def p19_sub_163 : DagTree := DagTree.split p19_sub_155 276554932301 p19_sub_162

noncomputable def p19_chunk_164 : DagTree := p19_sub_163

private noncomputable def p19_ent_165 : DagTree :=
  DagTree.entry 57958478 206628753793 276496974352 [(0, .toTable 2)]

private noncomputable def p19_ent_166 : DagTree :=
  DagTree.entry 57958470 206628818945 276497039496 [(0, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772358, opp0 := 481506725889, next0 := 1101130760328, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813772358, opp0 := 481506725889, next0 := 1101130760328, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_167 : DagTree := DagTree.split p19_ent_165 276554932830 p19_ent_166

private noncomputable def p19_ent_168 : DagTree :=
  DagTree.entry 57958486 206628818953 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772374, opp0 := 481506725897, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813772374, opp0 := 481506725897, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_169 : DagTree :=
  DagTree.entry 57958490 206628818949 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772378, opp0 := 481506725893, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813772378, opp0 := 481506725893, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_170 : DagTree := DagTree.split p19_ent_168 276554998006 p19_ent_169

private noncomputable def p19_sub_171 : DagTree := DagTree.split p19_sub_167 276554997966 p19_sub_170

private noncomputable def p19_ent_172 : DagTree :=
  DagTree.entry 58024010 206628753429 276497039520 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813837898, opp0 := 481506660373, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813837898, opp0 := 481506660373, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_173 : DagTree :=
  DagTree.entry 58024014 206628753809 276497039904 [(1, .toTable 1), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 481506660753, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 481506660753, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_174 : DagTree := DagTree.split p19_ent_172 276555063530 p19_ent_173

private noncomputable def p19_ent_175 : DagTree :=
  DagTree.entry 58025038 206628754321 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 481506661265, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 481506661265, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_176 : DagTree :=
  DagTree.entry 68945691 206613512388 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852635, opp0 := 206617706692, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852635, opp0 := 206617706692, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_ent_177 : DagTree :=
  DagTree.entry 68965070 206613520657 276492747808 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206617714961, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206617714961, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 207687262481, next0 := 277566490656, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 207687262481, next0 := 277566490656, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_sub_178 : DagTree := DagTree.split p19_ent_176 276561665851 p19_ent_177

private noncomputable def p19_sub_179 : DagTree := DagTree.split p19_ent_175 276555066478 p19_sub_178

private noncomputable def p19_sub_180 : DagTree := DagTree.split p19_sub_174 276555063918 p19_sub_179

private noncomputable def p19_sub_181 : DagTree := DagTree.split p19_sub_171 276554998010 p19_sub_180

noncomputable def p19_chunk_182 : DagTree := p19_sub_181

noncomputable def p19_node_183 : DagTree := DagTree.split p19_chunk_164 276554932558 p19_chunk_182

private noncomputable def p19_ent_184 : DagTree :=
  DagTree.entry 87318535 206595264512 276492845128 [(0, .toTable 0)]

private noncomputable def p19_ent_185 : DagTree :=
  DagTree.entry 87318551 206595264520 276492845152 [(3, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_sub_186 : DagTree := DagTree.split p19_ent_184 276580163663 p19_ent_185

private noncomputable def p19_ent_187 : DagTree :=
  DagTree.entry 87318555 206595264516 276492845152 [(3, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_188 : DagTree :=
  DagTree.entry 87318615 206599458824 276497039520 []

private noncomputable def p19_sub_189 : DagTree := DagTree.split p19_ent_187 276580163707 p19_ent_188

private noncomputable def p19_sub_190 : DagTree := DagTree.split p19_sub_186 276580163703 p19_sub_189

private noncomputable def p19_ent_191 : DagTree :=
  DagTree.entry 87318619 206599458820 276497039520 []

private noncomputable def p19_ent_192 : DagTree :=
  DagTree.entry 89498048 206597280256 276497040385 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274967404992, opp0 := 206597281280, next0 := 551374948353, footprint := 33, threats := ⟨3221225475, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 274967404992, opp0 := 206597281280, next0 := 551374948353, footprint := 94, threats := ⟨206209560768, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p19_sub_193 : DagTree := DagTree.split p19_ent_191 276584358139 p19_ent_192

private noncomputable def p19_ent_194 : DagTree :=
  DagTree.entry 101974490 206580482053 276492718624 [(1, .toTable 1)]

private noncomputable def p19_ent_195 : DagTree :=
  DagTree.entry 101975451 206580482628 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882395, opp0 := 206584676932, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882395, opp0 := 206584676932, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_ent_196 : DagTree :=
  DagTree.entry 101975453 206580482626 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882397, opp0 := 206584676930, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882397, opp0 := 206584676930, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_sub_197 : DagTree := DagTree.split p19_ent_195 276594695611 p19_ent_196

private noncomputable def p19_sub_198 : DagTree := DagTree.split p19_ent_194 276594693114 p19_sub_197

private noncomputable def p19_sub_199 : DagTree := DagTree.split p19_sub_193 276586538433 p19_sub_198

private noncomputable def p19_sub_200 : DagTree := DagTree.split p19_sub_190 276584358135 p19_sub_199

noncomputable def p19_chunk_201 : DagTree := p19_sub_200

private noncomputable def p19_ent_202 : DagTree :=
  DagTree.entry 101975514 206580482565 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882458, opp0 := 206584676869, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882458, opp0 := 206584676869, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_ent_203 : DagTree :=
  DagTree.entry 101975886 206580482193 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882830, opp0 := 206584676497, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882830, opp0 := 206584676497, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_sub_204 : DagTree := DagTree.split p19_ent_202 276594695674 p19_ent_203

private noncomputable def p19_ent_205 : DagTree :=
  DagTree.entry 101975898 206580482181 276492720160 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882842, opp0 := 206584676485, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882842, opp0 := 206584676485, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p19_ent_206 : DagTree :=
  DagTree.entry 101995222 206580490505 276492747808 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206584684809, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206584684809, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 207654232329, next0 := 277566490656, footprint := 72, threats := ⟨206159216640, 262144, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 207654232329, next0 := 277566490656, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_sub_207 : DagTree := DagTree.split p19_ent_205 276594696058 p19_ent_206

private noncomputable def p19_sub_208 : DagTree := DagTree.split p19_sub_204 276594696046 p19_sub_207

private noncomputable def p19_ent_209 : DagTree :=
  DagTree.entry 102027462 206580490497 276492780040 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_210 : DagTree :=
  DagTree.entry 102027482 206580490501 276492780064 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102093018, opp0 := 207654232325, next0 := 277566587424, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 102093018, opp0 := 207654232325, next0 := 277566587424, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_211 : DagTree := DagTree.split p19_ent_209 276594807502 p19_ent_210

private noncomputable def p19_ent_212 : DagTree :=
  DagTree.entry 104079389 206578405378 276492746848 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273693, opp0 := 206578405442, next0 := 276496941216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108273693, opp0 := 206578405442, next0 := 276496941216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986333, opp0 := 206582599682, next0 := 551374848096, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274981986333, opp0 := 206582599682, next0 := 551374848096, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 207652147202, next0 := 277566488736, footprint := 72, threats := ⟨206159216640, 2396160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 207652147202, next0 := 277566488736, footprint := 55, threats := ⟨3271569603, 5859295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_213 : DagTree :=
  DagTree.entry 104149058 206578434049 276492845188 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_ent_214 : DagTree :=
  DagTree.entry 104149066 206578434053 276492845200 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343370, opp0 := 206578434069, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108343370, opp0 := 206578434069, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149082, opp0 := 206582628357, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104149082, opp0 := 206582628357, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_sub_215 : DagTree := DagTree.split p19_ent_213 276596994246 p19_ent_214

private noncomputable def p19_sub_216 : DagTree := DagTree.split p19_ent_212 276596826237 p19_sub_215

private noncomputable def p19_sub_217 : DagTree := DagTree.split p19_sub_211 276594807546 p19_sub_216

private noncomputable def p19_sub_218 : DagTree := DagTree.split p19_sub_208 276594743030 p19_sub_217

noncomputable def p19_chunk_219 : DagTree := p19_sub_218

noncomputable def p19_node_220 : DagTree := DagTree.split p19_chunk_201 276594695613 p19_chunk_219

noncomputable def p19_node_221 : DagTree := DagTree.split p19_node_183 276561712878 p19_node_220

private noncomputable def p19_ent_222 : DagTree :=
  DagTree.entry 104149068 206578434051 276492845200 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343372, opp0 := 206578434067, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108343372, opp0 := 206578434067, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149084, opp0 := 206582628355, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104149084, opp0 := 206582628355, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_223 : DagTree :=
  DagTree.entry 104149062 206578434177 276492845320 [(0, .toTable 0), (1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_224 : DagTree := DagTree.split p19_ent_222 276596994268 p19_ent_223

private noncomputable def p19_ent_225 : DagTree :=
  DagTree.entry 104149078 206578434185 276492845344 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_226 : DagTree :=
  DagTree.entry 104149574 206578434433 276492846088 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343878, opp0 := 206578435457, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108343878, opp0 := 206578435457, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104150598, opp0 := 206582628737, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104150598, opp0 := 206582628737, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_227 : DagTree := DagTree.split p19_ent_225 276596994422 p19_ent_226

private noncomputable def p19_sub_228 : DagTree := DagTree.split p19_sub_224 276596994382 p19_sub_227

private noncomputable def p19_ent_229 : DagTree :=
  DagTree.entry 104149590 206578434441 276492846112 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343894, opp0 := 206578435465, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108343894, opp0 := 206578435465, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104150614, opp0 := 206582628745, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104150614, opp0 := 206582628745, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_230 : DagTree :=
  DagTree.entry 104149062 206582628353 276497039496 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_231 : DagTree := DagTree.split p19_ent_229 276596995702 p19_ent_230

private noncomputable def p19_ent_232 : DagTree :=
  DagTree.entry 104149078 206582628361 276497039520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_233 : DagTree :=
  DagTree.entry 108343380 206578434059 276497039520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250324, opp0 := 206578434187, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250324, opp0 := 206578434187, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_234 : DagTree :=
  DagTree.entry 140267803 206546411716 276496941600 []

private noncomputable def p19_sub_235 : DagTree := DagTree.split p19_ent_233 276605382900 p19_ent_234

private noncomputable def p19_sub_236 : DagTree := DagTree.split p19_ent_232 276601188598 p19_sub_235

private noncomputable def p19_sub_237 : DagTree := DagTree.split p19_sub_231 276601188558 p19_sub_236

private noncomputable def p19_sub_238 : DagTree := DagTree.split p19_sub_228 276596995662 p19_sub_237

noncomputable def p19_chunk_239 : DagTree := p19_sub_238

private noncomputable def p19_ent_240 : DagTree :=
  DagTree.entry 140268827 206546412228 276496943136 []

private noncomputable def p19_ent_241 : DagTree :=
  DagTree.entry 140296347 206546415684 276496974112 []

private noncomputable def p19_sub_242 : DagTree := DagTree.split p19_ent_240 276637211963 p19_ent_241

private noncomputable def p19_ent_243 : DagTree :=
  DagTree.entry 171188366 206511280193 276492730640 []

private noncomputable def p19_ent_244 : DagTree :=
  DagTree.entry 171188614 206511280193 276492730888 []

private noncomputable def p19_sub_245 : DagTree := DagTree.split p19_ent_243 276663919006 p19_ent_244

private noncomputable def p19_sub_246 : DagTree := DagTree.split p19_sub_242 276637270459 p19_sub_245

private noncomputable def p19_ent_247 : DagTree :=
  DagTree.entry 171237526 206511280457 276492780064 []

private noncomputable def p19_ent_248 : DagTree :=
  DagTree.entry 171237530 206511280453 276492780064 []

private noncomputable def p19_sub_249 : DagTree := DagTree.split p19_ent_247 276664017590 p19_ent_248

private noncomputable def p19_ent_250 : DagTree :=
  DagTree.entry 171255451 206515523908 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549927069339, opp0 := 481393430852, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549927069339, opp0 := 481393430852, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_251 : DagTree :=
  DagTree.entry 175383190 206511280457 276496925728 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275053290134, opp0 := 206511281481, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275053290134, opp0 := 206511281481, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_ent_252 : DagTree :=
  DagTree.entry 175383194 206511280453 276496925728 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275053290138, opp0 := 206511281477, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275053290138, opp0 := 206511281477, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_sub_253 : DagTree := DagTree.split p19_ent_251 276672308918 p19_ent_252

private noncomputable def p19_sub_254 : DagTree := DagTree.split p19_ent_250 276668296891 p19_sub_253

private noncomputable def p19_sub_255 : DagTree := DagTree.split p19_sub_249 276664017594 p19_sub_254

private noncomputable def p19_sub_256 : DagTree := DagTree.split p19_sub_246 276663919502 p19_sub_255

noncomputable def p19_chunk_257 : DagTree := p19_sub_256

noncomputable def p19_node_258 : DagTree := DagTree.split p19_chunk_239 276637209403 p19_chunk_257

private noncomputable def p19_ent_259 : DagTree :=
  DagTree.entry 175449742 206511329617 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549931263630, opp0 := 481389236561, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549931263630, opp0 := 481389236561, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_260 : DagTree :=
  DagTree.entry 175464598 206511313225 276497039904 [(5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549931278486, opp0 := 481389220169, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549931278486, opp0 := 481389220169, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_261 : DagTree := DagTree.split p19_ent_259 276672491182 p19_ent_260

private noncomputable def p19_ent_262 : DagTree :=
  DagTree.entry 175464602 206511313221 276497039904 [(5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549931278490, opp0 := 481389220165, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549931278490, opp0 := 481389220165, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_263 : DagTree :=
  DagTree.entry 203165774 206479294609 276492722464 [(2, .toTable 2)]

private noncomputable def p19_sub_264 : DagTree := DagTree.split p19_ent_262 276672504506 p19_ent_263

private noncomputable def p19_sub_265 : DagTree := DagTree.split p19_sub_261 276672504502 p19_sub_264

private noncomputable def p19_ent_266 : DagTree :=
  DagTree.entry 203182158 206479302801 276492747040 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207376462, opp0 := 206479303057, next0 := 276496941600, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 207376462, opp0 := 206479303057, next0 := 276496941600, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_267 : DagTree :=
  DagTree.entry 235668227 206446788800 276492719108 [(0, .toMirror 6), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toMirror 6)]

private noncomputable def p19_sub_268 : DagTree := DagTree.split p19_ent_266 276695929198 p19_ent_267

private noncomputable def p19_ent_269 : DagTree :=
  DagTree.entry 235668231 206446789824 276492720136 [(0, .toTable 6)]

private noncomputable def p19_ent_270 : DagTree :=
  DagTree.entry 235671694 206446796865 276492730640 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_ent_271 : DagTree :=
  DagTree.entry 236192640 206446264384 276492719105 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_sub_272 : DagTree := DagTree.split p19_ent_270 276728402334 p19_ent_271

private noncomputable def p19_sub_273 : DagTree := DagTree.split p19_ent_269 276728388367 p19_sub_272

private noncomputable def p19_sub_274 : DagTree := DagTree.split p19_sub_268 276728387335 p19_sub_273

private noncomputable def p19_sub_275 : DagTree := DagTree.split p19_sub_265 276695888238 p19_sub_274

noncomputable def p19_chunk_276 : DagTree := p19_sub_275

private noncomputable def p19_ent_277 : DagTree :=
  DagTree.entry 236195904 206446264320 276492722305 []

private noncomputable def p19_ent_278 : DagTree :=
  DagTree.entry 236212227 206446272576 276492746884 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240406531, opp0 := 206446272580, next0 := 276496941192, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 240406531, opp0 := 206446272580, next0 := 276496941192, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309954051, opp0 := 206450466880, next0 := 277570683012, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 1309954051, opp0 := 206450466880, next0 := 277570683012, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212231, opp0 := 207520014400, next0 := 277566488712, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 236212231, opp0 := 207520014400, next0 := 277566488712, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_279 : DagTree := DagTree.split p19_ent_277 276728918209 p19_ent_278

private noncomputable def p19_ent_280 : DagTree :=
  DagTree.entry 236245056 206446272513 276492779650 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_281 : DagTree :=
  DagTree.entry 238293644 206444175683 276492731408 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_sub_282 : DagTree := DagTree.split p19_ent_280 276729024706 p19_ent_281

private noncomputable def p19_sub_283 : DagTree := DagTree.split p19_sub_279 276728959111 p19_sub_282

private noncomputable def p19_ent_284 : DagTree :=
  DagTree.entry 238301696 206444167616 276492731393 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 5), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_ent_285 : DagTree :=
  DagTree.entry 238374916 206444208131 276492845128 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 5), (6, .toMirror 6)]

private noncomputable def p19_sub_286 : DagTree := DagTree.split p19_ent_284 276731033089 p19_ent_285

private noncomputable def p19_ent_287 : DagTree :=
  DagTree.entry 238374932 206444208139 276492845152 [(1, .toTable 1), (3, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_288 : DagTree :=
  DagTree.entry 238374936 206444208135 276492845152 [(1, .toTable 1), (3, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_289 : DagTree :=
  DagTree.entry 238375044 206444208195 276492845320 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569348, opp0 := 206444208451, next0 := 276497039880, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 242569348, opp0 := 206444208451, next0 := 276497039880, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_290 : DagTree := DagTree.split p19_ent_288 276731220088 p19_ent_289

private noncomputable def p19_sub_291 : DagTree := DagTree.split p19_ent_287 276731220084 p19_sub_290

private noncomputable def p19_sub_292 : DagTree := DagTree.split p19_sub_286 276731220044 p19_sub_291

private noncomputable def p19_sub_293 : DagTree := DagTree.split p19_sub_283 276731025052 p19_sub_292

noncomputable def p19_chunk_294 : DagTree := p19_sub_293

noncomputable def p19_node_295 : DagTree := DagTree.split p19_chunk_276 276728911745 p19_chunk_294

noncomputable def p19_node_296 : DagTree := DagTree.split p19_node_258 276672308922 p19_node_295

noncomputable def p19_node_297 : DagTree := DagTree.split p19_node_221 276596994266 p19_node_296

noncomputable def p19_node_298 : DagTree := DagTree.split p19_node_148 276533993595 p19_node_297

private noncomputable def p19_ent_299 : DagTree :=
  DagTree.entry 238375060 206444208203 276492845344 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569364, opp0 := 206444208459, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 242569364, opp0 := 206444208459, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_300 : DagTree :=
  DagTree.entry 238375064 206444208199 276492845344 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569368, opp0 := 206444208455, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 242569368, opp0 := 206444208455, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_301 : DagTree := DagTree.split p19_ent_299 276731220404 p19_ent_300

private noncomputable def p19_ent_302 : DagTree :=
  DagTree.entry 238376448 206444208576 276492847105 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275116283392, opp0 := 206448402880, next0 := 551374948353, footprint := 33, threats := ⟨3221225475, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275116283392, opp0 := 206448402880, next0 := 551374948353, footprint := 94, threats := ⟨206209560768, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_ent_303 : DagTree :=
  DagTree.entry 235668231 206450983104 276496913416 [(0, .toTable 6)]

private noncomputable def p19_sub_304 : DagTree := DagTree.split p19_ent_302 276731223553 p19_ent_303

private noncomputable def p19_sub_305 : DagTree := DagTree.split p19_sub_301 276731220408 p19_sub_304

private noncomputable def p19_ent_306 : DagTree :=
  DagTree.entry 238293660 206448369987 276496925728 [(1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_ent_307 : DagTree :=
  DagTree.entry 240386114 206446264321 276496912516 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390210, opp0 := 206446264325, next0 := 276496916616, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 240390210, opp0 := 206446264325, next0 := 276496916616, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390210, opp0 := 207520006145, next0 := 277570658436, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 240390210, opp0 := 207520006145, next0 := 277570658436, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_308 : DagTree := DagTree.split p19_ent_306 276735219388 p19_ent_307

private noncomputable def p19_ent_309 : DagTree :=
  DagTree.entry 288645184 206393839616 276492746881 [(1, .toTable 2)]

private noncomputable def p19_ent_310 : DagTree :=
  DagTree.entry 288677952 206393839744 276492779777 [(2, .toTable 3)]

private noncomputable def p19_sub_311 : DagTree := DagTree.split p19_ent_309 276781392065 p19_ent_310

private noncomputable def p19_sub_312 : DagTree := DagTree.split p19_sub_308 276737298630 p19_sub_311

private noncomputable def p19_sub_313 : DagTree := DagTree.split p19_sub_305 276732581647 p19_sub_312

noncomputable def p19_chunk_314 : DagTree := p19_sub_313

private noncomputable def p19_ent_315 : DagTree :=
  DagTree.entry 292872256 206393905280 276497039617 [(0, .toTable 0), (1, .toTable 1), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p19_ent_316 : DagTree :=
  DagTree.entry 292872258 206393905281 276497039620 [(1, .toTable 1)]

private noncomputable def p19_sub_317 : DagTree := DagTree.split p19_ent_315 276789911873 p19_ent_316

private noncomputable def p19_ent_318 : DagTree :=
  DagTree.entry 292872768 206393905536 276497040385 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275170779712, opp0 := 206393906560, next0 := 551374948353, footprint := 33, threats := ⟨3221225475, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275170779712, opp0 := 206393906560, next0 := 551374948353, footprint := 94, threats := ⟨206209560768, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p19_ent_319 : DagTree :=
  DagTree.entry 292872770 206393905537 276497040388 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275170779714, opp0 := 206393906561, next0 := 551374948356, footprint := 33, threats := ⟨3221225475, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275170779714, opp0 := 206393906561, next0 := 551374948356, footprint := 94, threats := ⟨206209560768, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p19_sub_320 : DagTree := DagTree.split p19_ent_318 276789913153 p19_ent_319

private noncomputable def p19_sub_321 : DagTree := DagTree.split p19_sub_317 276789911878 p19_sub_320

private noncomputable def p19_ent_322 : DagTree :=
  DagTree.entry 326393934 206360383889 276497039904 [(1, .toTable 1), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 481238290833, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 481238290833, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_323 : DagTree :=
  DagTree.entry 326394958 206360384401 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082208846, opp0 := 481238291345, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550082208846, opp0 := 481238291345, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_324 : DagTree := DagTree.split p19_ent_322 276823433838 p19_ent_323

private noncomputable def p19_ent_325 : DagTree :=
  DagTree.entry 355786816 206330990593 276497039490 []

private noncomputable def p19_ent_326 : DagTree :=
  DagTree.entry 357359680 206329417856 276497039617 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357359936, opp0 := 206329417857, next0 := 276497039874, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 357359936, opp0 := 206329417857, next0 := 276497039874, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 357359681, opp0 := 207403159680, next0 := 277570781442, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 357359681, opp0 := 207403159680, next0 := 277570781442, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_ent_327 : DagTree :=
  DagTree.entry 357933377 206328844930 276497040388 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275235840321, opp0 := 206328845954, next0 := 551374948356, footprint := 33, threats := ⟨3221225475, 2621440, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275235840321, opp0 := 206328845954, next0 := 551374948356, footprint := 94, threats := ⟨206209560768, 5634015, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_328 : DagTree := DagTree.split p19_ent_326 276854399297 p19_ent_327

private noncomputable def p19_sub_329 : DagTree := DagTree.split p19_ent_325 276852826306 p19_sub_328

private noncomputable def p19_sub_330 : DagTree := DagTree.split p19_sub_324 276823436398 p19_sub_329

private noncomputable def p19_sub_331 : DagTree := DagTree.split p19_sub_321 276789913158 p19_sub_330

noncomputable def p19_chunk_332 : DagTree := p19_sub_331

noncomputable def p19_node_333 : DagTree := DagTree.split p19_chunk_314 276781457729 p19_chunk_332

private noncomputable def p19_ent_334 : DagTree :=
  DagTree.entry 370423424 206316241216 276496926721 [(0, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275248330368, opp0 := 207389983040, next0 := 552448575489, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 275248330368, opp0 := 207389983040, next0 := 552448575489, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_ent_335 : DagTree :=
  DagTree.entry 370439808 206316241217 276496943106 [(2, .toTable 0)]

private noncomputable def p19_sub_336 : DagTree := DagTree.split p19_ent_334 276867350145 p19_ent_335

private noncomputable def p19_ent_337 : DagTree :=
  DagTree.entry 370439810 206316273985 276496975876 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444181634, opp0 := 206316273989, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1444181634, opp0 := 206316273989, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444181634, opp0 := 206316339521, next0 := 277570783236, footprint := 65, threats := ⟨206158430211, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 1444181634, opp0 := 206316339521, next0 := 277570783236, footprint := 62, threats := ⟨3272356032, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370439814, opp0 := 207390015809, next0 := 277570717704, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 370439814, opp0 := 207390015809, next0 := 277570717704, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_ent_338 : DagTree :=
  DagTree.entry 386703623 206300008648 276496974352 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386769159, opp0 := 206300008664, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386769159, opp0 := 206300008664, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386703639, opp0 := 206300074184, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386703639, opp0 := 206300074184, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_339 : DagTree := DagTree.split p19_ent_337 276867415686 p19_ent_338

private noncomputable def p19_sub_340 : DagTree := DagTree.split p19_sub_336 276867382914 p19_sub_339

private noncomputable def p19_ent_341 : DagTree :=
  DagTree.entry 386672407 206300106952 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550142486295, opp0 := 481178013896, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550142486295, opp0 := 481178013896, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_342 : DagTree :=
  DagTree.entry 386736903 206300041416 276497040400 [(0, .toTable 1), (1, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_343 : DagTree := DagTree.split p19_ent_341 276883713847 p19_ent_342

private noncomputable def p19_ent_344 : DagTree :=
  DagTree.entry 386736919 206300042440 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550142550807, opp0 := 481177949384, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550142550807, opp0 := 481177949384, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_345 : DagTree :=
  DagTree.entry 386737927 206300041432 276497041440 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550142551815, opp0 := 481177948376, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550142551815, opp0 := 481177948376, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_346 : DagTree :=
  DagTree.entry 386769159 206300009160 276497040400 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386770183, opp0 := 206300009176, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386770183, opp0 := 206300009176, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386769175, opp0 := 206300010184, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386769175, opp0 := 206300010184, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p19_sub_347 : DagTree := DagTree.split p19_ent_345 276883779367 p19_ent_346

private noncomputable def p19_sub_348 : DagTree := DagTree.split p19_ent_344 276883778359 p19_sub_347

private noncomputable def p19_sub_349 : DagTree := DagTree.split p19_sub_343 276883777303 p19_sub_348

private noncomputable def p19_sub_350 : DagTree := DagTree.split p19_sub_340 276883677975 p19_sub_349

noncomputable def p19_chunk_351 : DagTree := p19_sub_350

private noncomputable def p19_ent_352 : DagTree :=
  DagTree.entry 404537555 206282174476 276496974112 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275282444499, opp0 := 206282240012, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275282444499, opp0 := 206282240012, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p19_ent_353 : DagTree :=
  DagTree.entry 408682759 206277968072 276496912912 [(0, .toTable 6), (1, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p19_sub_354 : DagTree := DagTree.split p19_ent_352 276901511667 p19_ent_353

private noncomputable def p19_ent_355 : DagTree :=
  DagTree.entry 408682775 206277972168 276496917024 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556166423, opp0 := 207351713992, next0 := 279718142496, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2556166423, opp0 := 207351713992, next0 := 279718142496, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_356 : DagTree :=
  DagTree.entry 408683271 206277973184 276496918536 [(0, .toTable 0)]

private noncomputable def p19_sub_357 : DagTree := DagTree.split p19_ent_355 276905599799 p19_ent_356

private noncomputable def p19_sub_358 : DagTree := DagTree.split p19_sub_354 276905595671 p19_sub_357

private noncomputable def p19_ent_359 : DagTree :=
  DagTree.entry 408683287 206277973192 276496918560 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556166935, opp0 := 207351715016, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2556166935, opp0 := 207351715016, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_360 : DagTree :=
  DagTree.entry 408683799 206277972680 276496918560 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556167447, opp0 := 207351714504, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2556167447, opp0 := 207351714504, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_sub_361 : DagTree := DagTree.split p19_ent_359 276905601847 p19_ent_360

private noncomputable def p19_ent_362 : DagTree :=
  DagTree.entry 408686855 206277968584 276496917520 [(0, .toTable 6), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p19_ent_363 : DagTree :=
  DagTree.entry 408686871 206277969608 276496918560 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556170519, opp0 := 207351711432, next0 := 279718144032, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2556170519, opp0 := 207351711432, next0 := 279718144032, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_364 : DagTree :=
  DagTree.entry 408687002 206277976645 276496925728 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286593946, opp0 := 206277977669, next0 := 551374833696, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275286593946, opp0 := 206277977669, next0 := 551374833696, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p19_sub_365 : DagTree := DagTree.split p19_ent_363 276905605431 p19_ent_364

private noncomputable def p19_sub_366 : DagTree := DagTree.split p19_ent_362 276905604375 p19_sub_365

private noncomputable def p19_sub_367 : DagTree := DagTree.split p19_sub_361 276905602359 p19_sub_366

private noncomputable def p19_sub_368 : DagTree := DagTree.split p19_sub_358 276905601807 p19_sub_367

noncomputable def p19_chunk_369 : DagTree := p19_sub_368

noncomputable def p19_node_370 : DagTree := DagTree.split p19_chunk_351 276883809559 p19_chunk_369

noncomputable def p19_node_371 : DagTree := DagTree.split p19_node_333 276854973765 p19_node_370

private noncomputable def p19_ent_372 : DagTree :=
  DagTree.entry 408764443 206278012996 276497039520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275286671387, opp0 := 206278013124, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275286671387, opp0 := 206278013124, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556248091, opp0 := 207351754820, next0 := 279718264992, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2556248091, opp0 := 207351754820, next0 := 279718264992, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_373 : DagTree :=
  DagTree.entry 439689883 206247089476 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550195503771, opp0 := 481124996420, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550195503771, opp0 := 481124996420, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_374 : DagTree := DagTree.split p19_ent_372 276905803963 p19_ent_373

private noncomputable def p19_ent_375 : DagTree :=
  DagTree.entry 443884174 206242895185 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550199698062, opp0 := 481120802129, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550199698062, opp0 := 481120802129, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_376 : DagTree :=
  DagTree.entry 443884182 206242895177 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550199698070, opp0 := 481120802121, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550199698070, opp0 := 481120802121, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_377 : DagTree := DagTree.split p19_ent_375 276940925614 p19_ent_376

private noncomputable def p19_sub_378 : DagTree := DagTree.split p19_sub_374 276936731323 p19_sub_377

private noncomputable def p19_ent_379 : DagTree :=
  DagTree.entry 443884186 206242895173 276497041440 [(5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550199698074, opp0 := 481120802117, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550199698074, opp0 := 481120802117, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_380 : DagTree :=
  DagTree.entry 798748 207233220611 277044281440 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_381 : DagTree := DagTree.split p19_ent_379 276940925626 p19_ent_380

private noncomputable def p19_ent_382 : DagTree :=
  DagTree.entry 798876 207233220675 277044281632 [(1, .toTable 2)]

private noncomputable def p19_ent_383 : DagTree :=
  DagTree.entry 798812 207233236995 277044297888 [(4, .toTable 1)]

private noncomputable def p19_ent_384 : DagTree :=
  DagTree.entry 815260 207233220931 277044298272 []

private noncomputable def p19_sub_385 : DagTree := DagTree.split p19_ent_383 277045096700 p19_ent_384

private noncomputable def p19_sub_386 : DagTree := DagTree.split p19_ent_382 277045080508 p19_sub_385

private noncomputable def p19_sub_387 : DagTree := DagTree.split p19_sub_381 277045080188 p19_sub_386

private noncomputable def p19_sub_388 : DagTree := DagTree.split p19_sub_378 276940925622 p19_sub_387

noncomputable def p19_chunk_389 : DagTree := p19_sub_388

private noncomputable def p19_ent_390 : DagTree :=
  DagTree.entry 798812 207235317763 277046378656 [(4, .toTable 1)]

private noncomputable def p19_ent_391 : DagTree :=
  DagTree.entry 897052 207235334147 277046493280 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_sub_392 : DagTree := DagTree.split p19_ent_390 277047177468 p19_ent_391

private noncomputable def p19_ent_393 : DagTree :=
  DagTree.entry 897180 207235334211 277046493472 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091484, opp0 := 207235334467, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5091484, opp0 := 207235334467, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_394 : DagTree :=
  DagTree.entry 1835790 207234269377 277046367248 [(0, .toTable 1)]

private noncomputable def p19_sub_395 : DagTree := DagTree.split p19_ent_393 277047390652 p19_ent_394

private noncomputable def p19_sub_396 : DagTree := DagTree.split p19_sub_392 277047390332 p19_sub_395

private noncomputable def p19_ent_397 : DagTree :=
  DagTree.entry 1836813 207234269394 277046368288 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 48))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_398 : DagTree :=
  DagTree.entry 1836814 207234269393 277046368288 [(3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_sub_399 : DagTree := DagTree.split p19_ent_397 277048205101 p19_ent_398

private noncomputable def p19_ent_400 : DagTree :=
  DagTree.entry 1836826 207234269381 277046368288 [(3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_401 : DagTree :=
  DagTree.entry 1839246 207234269265 277046370592 [(2, .toTable 2)]

private noncomputable def p19_ent_402 : DagTree :=
  DagTree.entry 1855630 207234277457 277046395168 [(1, .toTable 1)]

private noncomputable def p19_sub_403 : DagTree := DagTree.split p19_ent_401 277048209838 p19_ent_402

private noncomputable def p19_sub_404 : DagTree := DagTree.split p19_ent_400 277048205114 p19_sub_403

private noncomputable def p19_sub_405 : DagTree := DagTree.split p19_sub_399 277048205102 p19_sub_404

private noncomputable def p19_sub_406 : DagTree := DagTree.split p19_sub_396 277048203038 p19_sub_405

noncomputable def p19_chunk_407 : DagTree := p19_sub_406

noncomputable def p19_node_408 : DagTree := DagTree.split p19_chunk_389 277045113532 p19_chunk_407

private noncomputable def p19_ent_409 : DagTree :=
  DagTree.entry 1856142 207234277713 277046395936 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857166, opp0 := 207251054929, next0 := 277063174176, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1857166, opp0 := 207251054929, next0 := 277063174176, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_410 : DagTree :=
  DagTree.entry 1851851 207234314260 277046428192 [(1, .toTable 6)]

private noncomputable def p19_sub_411 : DagTree := DagTree.split p19_ent_409 277048252078 p19_ent_410

private noncomputable def p19_ent_412 : DagTree :=
  DagTree.entry 1889422 207234278225 277046429728 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083726, opp0 := 207234343761, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6083726, opp0 := 207234343761, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954958, opp0 := 207238472529, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1954958, opp0 := 207238472529, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_413 : DagTree :=
  DagTree.entry 1840910 207238463697 277050566688 []

private noncomputable def p19_sub_414 : DagTree := DagTree.split p19_ent_412 277048319150 p19_ent_413

private noncomputable def p19_sub_415 : DagTree := DagTree.split p19_sub_411 277048280043 p19_sub_414

private noncomputable def p19_ent_416 : DagTree :=
  DagTree.entry 1840922 207238463685 277050566688 []

private noncomputable def p19_ent_417 : DagTree :=
  DagTree.entry 6030106 207234269381 277050561568 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_418 : DagTree := DagTree.split p19_ent_416 277052407610 p19_ent_417

private noncomputable def p19_ent_419 : DagTree :=
  DagTree.entry 6034202 207234270405 277050566688 []

private noncomputable def p19_ent_420 : DagTree :=
  DagTree.entry 6034714 207234269893 277050566688 [(2, .toTable 2)]

private noncomputable def p19_ent_421 : DagTree :=
  DagTree.entry 6035210 207234269397 277050566688 [(2, .toTable 2)]

private noncomputable def p19_sub_422 : DagTree := DagTree.split p19_ent_420 277056601402 p19_ent_421

private noncomputable def p19_sub_423 : DagTree := DagTree.split p19_ent_419 277056600890 p19_sub_422

private noncomputable def p19_sub_424 : DagTree := DagTree.split p19_sub_418 277056591674 p19_sub_423

private noncomputable def p19_sub_425 : DagTree := DagTree.split p19_sub_415 277052407598 p19_sub_424

noncomputable def p19_chunk_426 : DagTree := p19_sub_425

private noncomputable def p19_ent_427 : DagTree :=
  DagTree.entry 6050970 207234278213 277050591264 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083738, opp0 := 207251055429, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6083738, opp0 := 207251055429, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_428 : DagTree :=
  DagTree.entry 6051098 207234278085 277050591264 []

private noncomputable def p19_sub_429 : DagTree := DagTree.split p19_ent_427 277056642234 p19_ent_428

private noncomputable def p19_ent_430 : DagTree :=
  DagTree.entry 6051594 207234277589 277050591264 []

private noncomputable def p19_ent_431 : DagTree :=
  DagTree.entry 6050445 207234310482 277050623008 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6051469, opp0 := 207251087698, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6051469, opp0 := 207251087698, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_432 : DagTree := DagTree.split p19_ent_430 277056642858 p19_ent_431

private noncomputable def p19_sub_433 : DagTree := DagTree.split p19_sub_429 277056642362 p19_sub_432

private noncomputable def p19_ent_434 : DagTree :=
  DagTree.entry 798812 207249997827 277061058720 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_435 : DagTree :=
  DagTree.entry 798940 207250014211 277061075232 []

private noncomputable def p19_sub_436 : DagTree := DagTree.split p19_ent_434 277061857532 p19_ent_435

private noncomputable def p19_ent_437 : DagTree :=
  DagTree.entry 798940 207252094979 277063156000 []

private noncomputable def p19_ent_438 : DagTree :=
  DagTree.entry 18129344 207234813952 277063205377 [(1, .toTable 4)]

private noncomputable def p19_ent_439 : DagTree :=
  DagTree.entry 18145344 207234797568 277063204993 [(2, .toTable 4)]

private noncomputable def p19_sub_440 : DagTree := DagTree.split p19_ent_438 277081334721 p19_ent_439

private noncomputable def p19_sub_441 : DagTree := DagTree.split p19_ent_437 277063954940 p19_sub_440

private noncomputable def p19_sub_442 : DagTree := DagTree.split p19_sub_436 277061874172 p19_sub_441

private noncomputable def p19_sub_443 : DagTree := DagTree.split p19_sub_433 277056673453 p19_sub_442

noncomputable def p19_chunk_444 : DagTree := p19_sub_443

noncomputable def p19_node_445 : DagTree := DagTree.split p19_chunk_426 277056601898 p19_chunk_444

noncomputable def p19_node_446 : DagTree := DagTree.split p19_node_408 277048250798 p19_node_445

noncomputable def p19_node_447 : DagTree := DagTree.split p19_node_371 276905612730 p19_node_446

private noncomputable def p19_ent_448 : DagTree :=
  DagTree.entry 17674268 207239528451 277067464800 [(1, .toTable 1)]

private noncomputable def p19_ent_449 : DagTree :=
  DagTree.entry 17674396 207239528515 277067464992 []

private noncomputable def p19_sub_450 : DagTree := DagTree.split p19_ent_448 277085139068 p19_ent_449

private noncomputable def p19_ent_451 : DagTree :=
  DagTree.entry 21803036 207235399683 277067464800 [(1, .toTable 1)]

private noncomputable def p19_ent_452 : DagTree :=
  DagTree.entry 21803164 207235399747 277067464992 []

private noncomputable def p19_sub_453 : DagTree := DagTree.split p19_ent_451 277089267836 p19_ent_452

private noncomputable def p19_sub_454 : DagTree := DagTree.split p19_sub_450 277085139388 p19_sub_453

private noncomputable def p19_ent_455 : DagTree :=
  DagTree.entry 21868556 207235334163 277067464800 [(1, .toTable 1)]

private noncomputable def p19_ent_456 : DagTree :=
  DagTree.entry 21868684 207235334227 277067464992 []

private noncomputable def p19_sub_457 : DagTree := DagTree.split p19_ent_455 277089333356 p19_ent_456

private noncomputable def p19_ent_458 : DagTree :=
  DagTree.entry 22816019 207234273996 277067352096 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p19_ent_459 : DagTree :=
  DagTree.entry 1840974 207288795281 277100898336 []

private noncomputable def p19_sub_460 : DagTree := DagTree.split p19_ent_458 277090168115 p19_ent_459

private noncomputable def p19_sub_461 : DagTree := DagTree.split p19_sub_457 277089333676 p19_sub_460

private noncomputable def p19_sub_462 : DagTree := DagTree.split p19_sub_454 277089268156 p19_sub_461

noncomputable def p19_chunk_463 : DagTree := p19_sub_462

private noncomputable def p19_ent_464 : DagTree :=
  DagTree.entry 6035226 207284601029 277100898336 []

private noncomputable def p19_ent_465 : DagTree :=
  DagTree.entry 34877506 207249473537 277094613124 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 3), (3, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_466 : DagTree := DagTree.split p19_ent_464 277106933562 p19_ent_465

private noncomputable def p19_ent_467 : DagTree :=
  DagTree.entry 34877514 207249473541 277094613136 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (3, .toTable 2), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p19_ent_468 : DagTree :=
  DagTree.entry 34877510 207249473665 277094613256 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_469 : DagTree := DagTree.split p19_ent_467 277129490650 p19_ent_468

private noncomputable def p19_sub_470 : DagTree := DagTree.split p19_sub_466 277129490630 p19_sub_469

private noncomputable def p19_ent_471 : DagTree :=
  DagTree.entry 34893892 207249473539 277094629512 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_472 : DagTree :=
  DagTree.entry 34893908 207249473547 277094629536 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_473 : DagTree := DagTree.split p19_ent_471 277129523404 p19_ent_472

private noncomputable def p19_ent_474 : DagTree :=
  DagTree.entry 34893894 207249473673 277094629648 []

private noncomputable def p19_ent_475 : DagTree :=
  DagTree.entry 34893894 207249473921 277094629896 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_476 : DagTree :=
  DagTree.entry 34451484 207252111363 277096824928 [(5, .toTable 4)]

private noncomputable def p19_sub_477 : DagTree := DagTree.split p19_ent_475 277129523790 p19_ent_476

private noncomputable def p19_sub_478 : DagTree := DagTree.split p19_ent_474 277129523542 p19_sub_477

private noncomputable def p19_sub_479 : DagTree := DagTree.split p19_sub_473 277129523444 p19_sub_478

private noncomputable def p19_sub_480 : DagTree := DagTree.split p19_sub_470 277129490766 p19_sub_479

noncomputable def p19_chunk_481 : DagTree := p19_sub_480

noncomputable def p19_node_482 : DagTree := DagTree.split p19_chunk_463 277102739310 p19_chunk_481

private noncomputable def p19_ent_483 : DagTree :=
  DagTree.entry 34893890 207251570689 277096726660 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_484 : DagTree :=
  DagTree.entry 34893898 207251570693 277096726672 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_485 : DagTree := DagTree.split p19_ent_483 277131620550 p19_ent_484

private noncomputable def p19_ent_486 : DagTree :=
  DagTree.entry 34893894 207251570817 277096726792 []

private noncomputable def p19_ent_487 : DagTree :=
  DagTree.entry 36974658 207249489921 277096726660 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toTable 0), (3, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_sub_488 : DagTree := DagTree.split p19_ent_486 277131620686 p19_ent_487

private noncomputable def p19_sub_489 : DagTree := DagTree.split p19_sub_485 277131620570 p19_sub_488

private noncomputable def p19_ent_490 : DagTree :=
  DagTree.entry 36974662 207249490049 277096726792 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 0), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881606, opp0 := 207253684353, next0 := 551978828040, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914881606, opp0 := 207253684353, next0 := 551978828040, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_ent_491 : DagTree :=
  DagTree.entry 36974678 207249490057 277096726816 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881622, opp0 := 207253684361, next0 := 551978828064, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914881622, opp0 := 207253684361, next0 := 551978828064, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p19_sub_492 : DagTree := DagTree.split p19_ent_490 277133701454 p19_ent_491

private noncomputable def p19_ent_493 : DagTree :=
  DagTree.entry 36974662 207249522689 277096759432 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_ent_494 : DagTree :=
  DagTree.entry 36974678 207249522697 277096759456 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 1), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p19_ent_495 : DagTree :=
  DagTree.entry 36974670 207249522817 277096759568 []

private noncomputable def p19_sub_496 : DagTree := DagTree.split p19_ent_494 277133734134 p19_ent_495

private noncomputable def p19_sub_497 : DagTree := DagTree.split p19_ent_493 277133734094 p19_sub_496

private noncomputable def p19_sub_498 : DagTree := DagTree.split p19_sub_492 277133701494 p19_sub_497

private noncomputable def p19_sub_499 : DagTree := DagTree.split p19_sub_489 277133701318 p19_sub_498

noncomputable def p19_chunk_500 : DagTree := p19_sub_499

private noncomputable def p19_ent_501 : DagTree :=
  DagTree.entry 37040214 207249522825 277096825120 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914947158, opp0 := 207253717129, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914947158, opp0 := 207253717129, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p19_ent_502 : DagTree :=
  DagTree.entry 36974806 207253717001 277100953888 [(1, .toTable 1), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881750, opp0 := 207253782537, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914881750, opp0 := 207253782537, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_sub_503 : DagTree := DagTree.split p19_ent_501 277133865334 p19_ent_502

private noncomputable def p19_ent_504 : DagTree :=
  DagTree.entry 36975318 207253717257 277100954656 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 80))), (6, .toTable 6)]

private noncomputable def p19_ent_505 : DagTree :=
  DagTree.entry 37007426 207253684225 277100953732 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toTable 1), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p19_sub_506 : DagTree := DagTree.split p19_ent_504 277137929974 p19_ent_505

private noncomputable def p19_sub_507 : DagTree := DagTree.split p19_sub_503 277137928694 p19_sub_506

private noncomputable def p19_ent_508 : DagTree :=
  DagTree.entry 37007430 207253684353 277100953864 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (6, .toMirror 6)]

private noncomputable def p19_ent_509 : DagTree :=
  DagTree.entry 37007446 207253684361 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914914390, opp0 := 207253749897, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914914390, opp0 := 207253749897, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_sub_510 : DagTree := DagTree.split p19_ent_508 277137961294 p19_ent_509

private noncomputable def p19_ent_511 : DagTree :=
  DagTree.entry 37007572 207253684235 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914914516, opp0 := 207253749771, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 525312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914914516, opp0 := 207253749771, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7730143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_ent_512 : DagTree :=
  DagTree.entry 37007554 207253749761 277101019396 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p19_ent_513 : DagTree :=
  DagTree.entry 41168980 207249489931 277100920992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274919075924, opp0 := 207249490059, next0 := 551978828064, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274919075924, opp0 := 207249490059, next0 := 551978828064, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_514 : DagTree := DagTree.split p19_ent_512 277138026950 p19_ent_513

private noncomputable def p19_sub_515 : DagTree := DagTree.split p19_ent_511 277137961460 p19_sub_514

private noncomputable def p19_sub_516 : DagTree := DagTree.split p19_sub_510 277137961334 p19_sub_515

private noncomputable def p19_sub_517 : DagTree := DagTree.split p19_sub_507 277137961158 p19_sub_516

noncomputable def p19_chunk_518 : DagTree := p19_sub_517

noncomputable def p19_node_519 : DagTree := DagTree.split p19_chunk_500 277133734238 p19_chunk_518

noncomputable def p19_node_520 : DagTree := DagTree.split p19_node_482 277131276412 p19_node_519

private noncomputable def p19_ent_521 : DagTree :=
  DagTree.entry 41169108 207249522699 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274919076052, opp0 := 207249588235, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274919076052, opp0 := 207249588235, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_522 : DagTree :=
  DagTree.entry 41201748 207249490059 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274919108692, opp0 := 207249555595, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274919108692, opp0 := 207249555595, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_sub_523 : DagTree := DagTree.split p19_ent_521 277142122996 p19_ent_522

private noncomputable def p19_ent_524 : DagTree :=
  DagTree.entry 41168982 207249588233 277101019296 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274919075926, opp0 := 207249588361, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274919075926, opp0 := 207249588361, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_525 : DagTree :=
  DagTree.entry 51683776 207234814464 277096760321 [(1, .toTable 4)]

private noncomputable def p19_sub_526 : DagTree := DagTree.split p19_ent_524 277142188278 p19_ent_525

private noncomputable def p19_sub_527 : DagTree := DagTree.split p19_sub_523 277142155636 p19_sub_526

private noncomputable def p19_ent_528 : DagTree :=
  DagTree.entry 51684032 207234814208 277096760321 [(1, .toTable 4)]

private noncomputable def p19_ent_529 : DagTree :=
  DagTree.entry 51699776 207234863104 277096824961 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 207234863105, next0 := 277163933826, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 207234863105, next0 := 277163933826, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808640, opp0 := 207239057408, next0 := 277168128129, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 118808640, opp0 := 207239057408, next0 := 277168128129, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p19_sub_530 : DagTree := DagTree.split p19_ent_528 277148444353 p19_ent_529

private noncomputable def p19_ent_531 : DagTree :=
  DagTree.entry 52172051 207238464204 277100898336 [(2, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_ent_532 : DagTree :=
  DagTree.entry 36986894 207316586497 277163835472 [(0, .toTable 1)]

private noncomputable def p19_ent_533 : DagTree :=
  DagTree.entry 36986945 207316586496 277163835522 []

private noncomputable def p19_sub_534 : DagTree := DagTree.split p19_ent_532 277200822366 p19_ent_533

private noncomputable def p19_sub_535 : DagTree := DagTree.split p19_ent_531 277153070387 p19_sub_534

private noncomputable def p19_sub_536 : DagTree := DagTree.split p19_sub_530 277148524737 p19_sub_535

private noncomputable def p19_sub_537 : DagTree := DagTree.split p19_sub_527 277148444097 p19_sub_536

noncomputable def p19_chunk_538 : DagTree := p19_sub_537

private noncomputable def p19_ent_539 : DagTree :=
  DagTree.entry 36986958 207316586513 277163835552 [(4, .toTable 1)]

private noncomputable def p19_ent_540 : DagTree :=
  DagTree.entry 36986966 207316586505 277163835552 [(4, .toTable 1)]

private noncomputable def p19_sub_541 : DagTree := DagTree.split p19_ent_539 277200822510 p19_ent_540

private noncomputable def p19_ent_542 : DagTree :=
  DagTree.entry 36986970 207316586501 277163835552 [(4, .toTable 1)]

private noncomputable def p19_ent_543 : DagTree :=
  DagTree.entry 37020310 207316586825 277163869216 []

private noncomputable def p19_sub_544 : DagTree := DagTree.split p19_ent_542 277200822522 p19_ent_543

private noncomputable def p19_sub_545 : DagTree := DagTree.split p19_sub_541 277200822518 p19_sub_544

private noncomputable def p19_ent_546 : DagTree :=
  DagTree.entry 36970583 207320780808 277168013472 [(4, .toTable 2)]

private noncomputable def p19_ent_547 : DagTree :=
  DagTree.entry 36970587 207320780804 277168013472 [(4, .toTable 2)]

private noncomputable def p19_sub_548 : DagTree := DagTree.split p19_ent_546 277204984055 p19_ent_547

private noncomputable def p19_ent_549 : DagTree :=
  DagTree.entry 36970589 207320780802 277168013472 [(4, .toTable 2)]

private noncomputable def p19_ent_550 : DagTree :=
  DagTree.entry 36972189 207320781122 277168015392 []

private noncomputable def p19_ent_551 : DagTree :=
  DagTree.entry 41213966 207316652097 277168128144 [(0, .toTable 1)]

private noncomputable def p19_sub_552 : DagTree := DagTree.split p19_ent_550 277204987581 p19_ent_551

private noncomputable def p19_sub_553 : DagTree := DagTree.split p19_ent_549 277204984061 p19_sub_552

private noncomputable def p19_sub_554 : DagTree := DagTree.split p19_sub_548 277204984059 p19_sub_553

private noncomputable def p19_sub_555 : DagTree := DagTree.split p19_sub_545 277200889526 p19_sub_554

noncomputable def p19_chunk_556 : DagTree := p19_sub_555

noncomputable def p19_node_557 : DagTree := DagTree.split p19_chunk_538 277200822467 p19_chunk_556

private noncomputable def p19_ent_558 : DagTree :=
  DagTree.entry 41214094 207316652113 277168128288 []

private noncomputable def p19_ent_559 : DagTree :=
  DagTree.entry 41214102 207316652105 277168128288 [(1, .toTable 1)]

private noncomputable def p19_sub_560 : DagTree := DagTree.split p19_ent_558 277209342382 p19_ent_559

private noncomputable def p19_ent_561 : DagTree :=
  DagTree.entry 41214106 207316652101 277168128288 []

private noncomputable def p19_ent_562 : DagTree :=
  DagTree.entry 41214614 207316652361 277168129056 []

private noncomputable def p19_sub_563 : DagTree := DagTree.split p19_ent_561 277209342394 p19_ent_562

private noncomputable def p19_sub_564 : DagTree := DagTree.split p19_sub_560 277209342390 p19_sub_563

private noncomputable def p19_ent_565 : DagTree :=
  DagTree.entry 41247382 207316619593 277168129056 [(1, .toTable 4)]

private noncomputable def p19_ent_566 : DagTree :=
  DagTree.entry 41259150 207316607057 277168128288 []

private noncomputable def p19_sub_567 : DagTree := DagTree.split p19_ent_565 277209376438 p19_ent_566

private noncomputable def p19_ent_568 : DagTree :=
  DagTree.entry 41259158 207316607049 277168128288 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_ent_569 : DagTree :=
  DagTree.entry 51642828 207299809283 277161714192 []

private noncomputable def p19_ent_570 : DagTree :=
  DagTree.entry 53739970 207299809793 277163811844 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p19_sub_571 : DagTree := DagTree.split p19_ent_569 277213357020 p19_ent_570

private noncomputable def p19_sub_572 : DagTree := DagTree.split p19_ent_568 277209387446 p19_sub_571

private noncomputable def p19_sub_573 : DagTree := DagTree.split p19_sub_567 277209387438 p19_sub_572

private noncomputable def p19_sub_574 : DagTree := DagTree.split p19_sub_564 277209343670 p19_sub_573

noncomputable def p19_chunk_575 : DagTree := p19_sub_574

private noncomputable def p19_ent_576 : DagTree :=
  DagTree.entry 53739974 207299810817 277163812872 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809553862, opp0 := 482177717761, next0 := 1101797533704, footprint := 72, threats := ⟨206159216640, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549809553862, opp0 := 482177717761, next0 := 1101797533704, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_577 : DagTree :=
  DagTree.entry 53739974 207299817985 277163820040 [(2, .toTable 2)]

private noncomputable def p19_sub_578 : DagTree := DagTree.split p19_ent_576 277217552846 p19_ent_577

private noncomputable def p19_ent_579 : DagTree :=
  DagTree.entry 53748162 207299809797 277163820040 []

private noncomputable def p19_ent_580 : DagTree :=
  DagTree.entry 53748164 207299809795 277163820040 []

private noncomputable def p19_sub_581 : DagTree := DagTree.split p19_ent_579 277217568202 p19_ent_580

private noncomputable def p19_sub_582 : DagTree := DagTree.split p19_sub_578 277217560014 p19_sub_581

private noncomputable def p19_ent_583 : DagTree :=
  DagTree.entry 53748166 207299810825 277163821072 []

private noncomputable def p19_ent_584 : DagTree :=
  DagTree.entry 53756354 207299817985 277163836420 [(0, .toTable 2)]

private noncomputable def p19_sub_585 : DagTree := DagTree.split p19_ent_583 277217569238 p19_ent_584

private noncomputable def p19_ent_586 : DagTree :=
  DagTree.entry 53764097 207299842048 277163868226 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p19_ent_587 : DagTree :=
  DagTree.entry 53764161 207299842050 277163868292 []

private noncomputable def p19_ent_588 : DagTree :=
  DagTree.entry 53764482 207299842113 277163868676 []

private noncomputable def p19_sub_589 : DagTree := DagTree.split p19_ent_587 277217632453 p19_ent_588

private noncomputable def p19_sub_590 : DagTree := DagTree.split p19_ent_586 277217632323 p19_sub_589

private noncomputable def p19_sub_591 : DagTree := DagTree.split p19_sub_585 277217592774 p19_sub_590

private noncomputable def p19_sub_592 : DagTree := DagTree.split p19_sub_582 277217568204 p19_sub_591

noncomputable def p19_chunk_593 : DagTree := p19_sub_592

noncomputable def p19_node_594 : DagTree := DagTree.split p19_chunk_575 277217551814 p19_chunk_593

noncomputable def p19_node_595 : DagTree := DagTree.split p19_node_557 277209342110 p19_node_594

noncomputable def p19_node_596 : DagTree := DagTree.split p19_node_520 277142089972 p19_node_595

noncomputable def p19_node_597 : DagTree := DagTree.split p19_node_447 277081350337 p19_node_596

noncomputable def p19_node_598 : DagTree := DagTree.split p19_node_298 276731220364 p19_node_597

private noncomputable def p19_ent_599 : DagTree :=
  DagTree.entry 53772742 207299834369 277163869192 []

private noncomputable def p19_ent_600 : DagTree :=
  DagTree.entry 53789122 207299817989 277163869192 []

private noncomputable def p19_sub_601 : DagTree := DagTree.split p19_ent_599 277217641934 p19_ent_600

private noncomputable def p19_ent_602 : DagTree :=
  DagTree.entry 53764161 207299907584 277163933826 []

private noncomputable def p19_ent_603 : DagTree :=
  DagTree.entry 53739974 207304004097 277168006152 [(0, .toTable 2), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809553862, opp0 := 482181911041, next0 := 1101801726984, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 549809553862, opp0 := 482181911041, next0 := 1101801726984, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_604 : DagTree := DagTree.split p19_ent_602 277217697987 p19_ent_603

private noncomputable def p19_sub_605 : DagTree := DagTree.split p19_sub_601 277217658314 p19_sub_604

private noncomputable def p19_ent_606 : DagTree :=
  DagTree.entry 53739982 207304005121 277168007184 []

private noncomputable def p19_ent_607 : DagTree :=
  DagTree.entry 53748166 207304004105 277168014352 []

private noncomputable def p19_sub_608 : DagTree := DagTree.split p19_ent_606 277221747166 p19_ent_607

private noncomputable def p19_ent_609 : DagTree :=
  DagTree.entry 53764161 207304036352 277168062594 []

private noncomputable def p19_ent_610 : DagTree :=
  DagTree.entry 57951680 207299850753 277168064514 [(2, .toTable 4), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813765568, opp0 := 482177757697, next0 := 1101801785346, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549813765568, opp0 := 482177757697, next0 := 1101801785346, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_611 : DagTree := DagTree.split p19_ent_609 277221826755 p19_ent_610

private noncomputable def p19_sub_612 : DagTree := DagTree.split p19_sub_608 277221762518 p19_sub_611

private noncomputable def p19_sub_613 : DagTree := DagTree.split p19_sub_605 277221746126 p19_sub_612

noncomputable def p19_chunk_614 : DagTree := p19_sub_613

private noncomputable def p19_ent_615 : DagTree :=
  DagTree.entry 67907676 207283552259 277161722016 [(2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_616 : DagTree :=
  DagTree.entry 67940444 207283568643 277161771168 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70037596, opp0 := 207283634179, next0 := 277163933856, footprint := 72, threats := ⟨206159216640, 2883584, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 70037596, opp0 := 207283634179, next0 := 277163933856, footprint := 55, threats := ⟨3271569603, 5371871, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_617 : DagTree := DagTree.split p19_ent_615 277229629692 p19_ent_616

private noncomputable def p19_ent_618 : DagTree :=
  DagTree.entry 67907804 207285649411 277163819296 [(1, .toTable 1)]

private noncomputable def p19_ent_619 : DagTree :=
  DagTree.entry 67908316 207285649667 277163820064 [(2, .toTable 2)]

private noncomputable def p19_sub_620 : DagTree := DagTree.split p19_ent_618 277231727100 p19_ent_619

private noncomputable def p19_sub_621 : DagTree := DagTree.split p19_sub_617 277229711612 p19_sub_620

private noncomputable def p19_ent_622 : DagTree :=
  DagTree.entry 67940572 207285665795 277163868448 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_623 : DagTree :=
  DagTree.entry 67941084 207285666051 277163869216 [(1, .toTable 6), (2, .toTable 6), (3, .toTable 6), (4, .toTable 3), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p19_sub_624 : DagTree := DagTree.split p19_ent_622 277231809020 p19_ent_623

private noncomputable def p19_ent_625 : DagTree :=
  DagTree.entry 89924883 207267828428 277168015392 []

private noncomputable def p19_ent_626 : DagTree :=
  DagTree.entry 102027328 207249481729 277161771138 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102027330, opp0 := 207249547265, next0 := 277161836676, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 102027330, opp0 := 207249547265, next0 := 277161836676, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (6, .toMirror 6)]

private noncomputable def p19_ent_627 : DagTree :=
  DagTree.entry 104075420 207249481795 277163819296 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_sub_628 : DagTree := DagTree.split p19_ent_626 277263798466 p19_ent_627

private noncomputable def p19_sub_629 : DagTree := DagTree.split p19_ent_625 277257940275 p19_sub_628

private noncomputable def p19_sub_630 : DagTree := DagTree.split p19_sub_624 277231810300 p19_sub_629

private noncomputable def p19_sub_631 : DagTree := DagTree.split p19_sub_621 277231728380 p19_sub_630

noncomputable def p19_chunk_632 : DagTree := p19_sub_631

noncomputable def p19_node_633 : DagTree := DagTree.split p19_chunk_614 277226016194 p19_chunk_632

private noncomputable def p19_ent_634 : DagTree :=
  DagTree.entry 104108188 207249498179 277163868448 [(2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_ent_635 : DagTree :=
  DagTree.entry 104112131 207249494080 277163868292 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306435, opp0 := 207249559616, next0 := 277168128132, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 108306435, opp0 := 207249559616, next0 := 277168128132, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (6, .toMirror 6)]

private noncomputable def p19_sub_636 : DagTree := DagTree.split p19_ent_634 277267976636 p19_ent_635

private noncomputable def p19_ent_637 : DagTree :=
  DagTree.entry 104112135 207249494208 277163868424 [(0, .toTable 0)]

private noncomputable def p19_ent_638 : DagTree :=
  DagTree.entry 104112151 207249494216 277163868448 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_sub_639 : DagTree := DagTree.split p19_ent_637 277267980559 p19_ent_638

private noncomputable def p19_sub_640 : DagTree := DagTree.split p19_sub_636 277267980423 p19_sub_639

private noncomputable def p19_ent_641 : DagTree :=
  DagTree.entry 104112277 207249494090 277163868448 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_ent_642 : DagTree :=
  DagTree.entry 104075676 207253676099 277168013856 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076188, opp0 := 207253692483, next0 := 277168030752, footprint := 66, threats := ⟨206158430400, 2, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 104076188, opp0 := 207253692483, next0 := 277168030752, footprint := 61, threats := ⟨3272355843, 8255453, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_643 : DagTree := DagTree.split p19_ent_641 277267980725 p19_ent_642

private noncomputable def p19_ent_644 : DagTree :=
  DagTree.entry 104112135 207253688384 277168062600 [(0, .toTable 0)]

private noncomputable def p19_ent_645 : DagTree :=
  DagTree.entry 104112151 207253688392 277168062624 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p19_ent_646 : DagTree :=
  DagTree.entry 104173724 207253692483 277168128288 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_647 : DagTree := DagTree.split p19_ent_645 277272174775 p19_ent_646

private noncomputable def p19_sub_648 : DagTree := DagTree.split p19_ent_644 277272174735 p19_sub_647

private noncomputable def p19_sub_649 : DagTree := DagTree.split p19_sub_643 277272089532 p19_sub_648

private noncomputable def p19_sub_650 : DagTree := DagTree.split p19_sub_640 277267980599 p19_sub_649

noncomputable def p19_chunk_651 : DagTree := p19_sub_650

private noncomputable def p19_ent_652 : DagTree :=
  DagTree.entry 104177687 207253688520 277168128288 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_653 : DagTree :=
  DagTree.entry 104177813 207253688394 277168128288 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_654 : DagTree := DagTree.split p19_ent_652 277272305975 p19_ent_653

private noncomputable def p19_ent_655 : DagTree :=
  DagTree.entry 108306455 207249559752 277168128288 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306967, opp0 := 207249560008, next0 := 277168129056, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 108306967, opp0 := 207249560008, next0 := 277168129056, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_656 : DagTree :=
  DagTree.entry 118792256 207234813952 277163868289 [(4, .toTable 1)]

private noncomputable def p19_sub_657 : DagTree := DagTree.split p19_ent_655 277276434743 p19_ent_656

private noncomputable def p19_sub_658 : DagTree := DagTree.split p19_sub_654 277272306101 p19_sub_657

private noncomputable def p19_ent_659 : DagTree :=
  DagTree.entry 118792640 207234815488 277163870209 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_660 : DagTree :=
  DagTree.entry 118792896 207234815232 277163870209 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_661 : DagTree := DagTree.split p19_ent_659 277282662849 p19_ent_660

private noncomputable def p19_ent_662 : DagTree :=
  DagTree.entry 118808640 207234863232 277163933953 []

private noncomputable def p19_ent_663 : DagTree :=
  DagTree.entry 119280915 207238472396 277168015392 []

private noncomputable def p19_ent_664 : DagTree :=
  DagTree.entry 36987078 207450804225 277298053384 []

private noncomputable def p19_sub_665 : DagTree := DagTree.split p19_ent_663 277287296307 p19_ent_664

private noncomputable def p19_sub_666 : DagTree := DagTree.split p19_ent_662 277282742593 p19_sub_665

private noncomputable def p19_sub_667 : DagTree := DagTree.split p19_sub_661 277282663105 p19_sub_666

private noncomputable def p19_sub_668 : DagTree := DagTree.split p19_sub_658 277282660545 p19_sub_667

noncomputable def p19_chunk_669 : DagTree := p19_sub_668

noncomputable def p19_node_670 : DagTree := DagTree.split p19_chunk_651 277272302012 p19_chunk_669

noncomputable def p19_node_671 : DagTree := DagTree.split p19_node_633 277267894716 p19_node_670

private noncomputable def p19_ent_672 : DagTree :=
  DagTree.entry 36987086 207450804241 277298053408 []

private noncomputable def p19_ent_673 : DagTree :=
  DagTree.entry 36987094 207450804233 277298053408 []

private noncomputable def p19_sub_674 : DagTree := DagTree.split p19_ent_672 277335040494 p19_ent_673

private noncomputable def p19_ent_675 : DagTree :=
  DagTree.entry 36987098 207450804229 277298053408 []

private noncomputable def p19_ent_676 : DagTree :=
  DagTree.entry 36986973 207450836994 277298086048 []

private noncomputable def p19_sub_677 : DagTree := DagTree.split p19_ent_675 277335040506 p19_ent_676

private noncomputable def p19_sub_678 : DagTree := DagTree.split p19_sub_674 277335040502 p19_sub_677

private noncomputable def p19_ent_679 : DagTree :=
  DagTree.entry 37019971 207450869888 277298151940 []

private noncomputable def p19_ent_680 : DagTree :=
  DagTree.entry 36986967 207454998536 277302247584 []

private noncomputable def p19_sub_681 : DagTree := DagTree.split p19_ent_679 277335171911 p19_ent_680

private noncomputable def p19_ent_682 : DagTree :=
  DagTree.entry 36986971 207454998532 277302247584 []

private noncomputable def p19_ent_683 : DagTree :=
  DagTree.entry 36986973 207454998530 277302247584 []

private noncomputable def p19_ent_684 : DagTree :=
  DagTree.entry 37003483 207455014916 277302280480 []

private noncomputable def p19_sub_685 : DagTree := DagTree.split p19_ent_683 277339234557 p19_ent_684

private noncomputable def p19_sub_686 : DagTree := DagTree.split p19_ent_682 277339234555 p19_sub_685

private noncomputable def p19_sub_687 : DagTree := DagTree.split p19_sub_681 277339234551 p19_sub_686

private noncomputable def p19_sub_688 : DagTree := DagTree.split p19_sub_678 277335073021 p19_sub_687

noncomputable def p19_chunk_689 : DagTree := p19_sub_688

private noncomputable def p19_ent_690 : DagTree :=
  DagTree.entry 37003485 207455014914 277302280480 []

private noncomputable def p19_ent_691 : DagTree :=
  DagTree.entry 53739982 207434028545 277298030608 []

private noncomputable def p19_sub_692 : DagTree := DagTree.split p19_ent_690 277339283965 p19_ent_691

private noncomputable def p19_ent_693 : DagTree :=
  DagTree.entry 53764166 207434059777 277298086024 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_694 : DagTree :=
  DagTree.entry 53764294 207434059785 277298086160 []

private noncomputable def p19_sub_695 : DagTree := DagTree.split p19_ent_693 277351850190 p19_ent_694

private noncomputable def p19_sub_696 : DagTree := DagTree.split p19_sub_692 277351770590 p19_sub_695

private noncomputable def p19_ent_697 : DagTree :=
  DagTree.entry 53764298 207434059781 277298086160 []

private noncomputable def p19_ent_698 : DagTree :=
  DagTree.entry 53764294 207434125313 277298151688 []

private noncomputable def p19_sub_699 : DagTree := DagTree.split p19_ent_697 277351850458 p19_ent_698

private noncomputable def p19_ent_700 : DagTree :=
  DagTree.entry 53739982 207438221825 277302223888 []

private noncomputable def p19_ent_701 : DagTree :=
  DagTree.entry 53748166 207438221825 277302232072 []

private noncomputable def p19_ent_702 : DagTree :=
  DagTree.entry 53764294 207438254081 277302280456 []

private noncomputable def p19_sub_703 : DagTree := DagTree.split p19_ent_701 277355980238 p19_ent_702

private noncomputable def p19_sub_704 : DagTree := DagTree.split p19_ent_700 277355963870 p19_sub_703

private noncomputable def p19_sub_705 : DagTree := DagTree.split p19_sub_699 277351915982 p19_sub_704

private noncomputable def p19_sub_706 : DagTree := DagTree.split p19_sub_696 277351850454 p19_sub_705

noncomputable def p19_chunk_707 : DagTree := p19_sub_706

noncomputable def p19_node_708 : DagTree := DagTree.split p19_chunk_689 277339283963 p19_chunk_707

private noncomputable def p19_ent_709 : DagTree :=
  DagTree.entry 57934274 207434027521 277302223876 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_710 : DagTree :=
  DagTree.entry 57934282 207434027525 277302223888 [(2, .toTable 2)]

private noncomputable def p19_sub_711 : DagTree := DagTree.split p19_ent_709 277360158150 p19_ent_710

private noncomputable def p19_ent_712 : DagTree :=
  DagTree.entry 57942466 207434028545 277302233092 [(4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_713 : DagTree :=
  DagTree.entry 57950658 207434035713 277302248452 []

private noncomputable def p19_sub_714 : DagTree := DagTree.split p19_ent_712 277360175558 p19_ent_713

private noncomputable def p19_sub_715 : DagTree := DagTree.split p19_sub_711 277360158170 p19_sub_714

private noncomputable def p19_ent_716 : DagTree :=
  DagTree.entry 57950666 207434035717 277302248464 []

private noncomputable def p19_ent_717 : DagTree :=
  DagTree.entry 57958401 207434059776 277302280258 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_718 : DagTree := DagTree.split p19_ent_716 277360199130 p19_ent_717

private noncomputable def p19_ent_719 : DagTree :=
  DagTree.entry 57958405 207434059778 277302280264 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 0), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_720 : DagTree :=
  DagTree.entry 57958421 207434059786 277302280288 [(2, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_721 : DagTree :=
  DagTree.entry 67907804 207417769987 277295939872 [(1, .toTable 1)]

private noncomputable def p19_sub_722 : DagTree := DagTree.split p19_ent_720 277360238709 p19_ent_721

private noncomputable def p19_sub_723 : DagTree := DagTree.split p19_ent_719 277360238669 p19_sub_722

private noncomputable def p19_sub_724 : DagTree := DagTree.split p19_sub_718 277360238659 p19_sub_723

private noncomputable def p19_sub_725 : DagTree := DagTree.split p19_sub_715 277360199110 p19_sub_724

noncomputable def p19_chunk_726 : DagTree := p19_sub_725

private noncomputable def p19_ent_727 : DagTree :=
  DagTree.entry 67908316 207417770243 277295940640 [(2, .toTable 2)]

private noncomputable def p19_ent_728 : DagTree :=
  DagTree.entry 67941084 207417786627 277295989792 [(3, .toTable 3)]

private noncomputable def p19_sub_729 : DagTree := DagTree.split p19_ent_727 277363848956 p19_ent_728

private noncomputable def p19_ent_730 : DagTree :=
  DagTree.entry 72135388 207419883779 277302281248 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_ent_731 : DagTree :=
  DagTree.entry 72200924 207419884803 277302347808 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2219684572, opp0 := 207688320259, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2219684572, opp0 := 207688320259, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 340636380, opp0 := 209567368451, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 340636380, opp0 := 209567368451, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828014812, opp0 := 482297791747, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549828014812, opp0 := 482297791747, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_732 : DagTree := DagTree.split p19_ent_730 277374416636 p19_ent_731

private noncomputable def p19_sub_733 : DagTree := DagTree.split p19_sub_729 277363930876 p19_sub_732

private noncomputable def p19_ent_734 : DagTree :=
  DagTree.entry 104091804 207383699523 277298053408 []

private noncomputable def p19_ent_735 : DagTree :=
  DagTree.entry 104173724 207383715907 277298151712 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p19_sub_736 : DagTree := DagTree.split p19_ent_734 277402145212 p19_ent_735

private noncomputable def p19_ent_737 : DagTree :=
  DagTree.entry 104177687 207383711944 277298151712 [(5, .toTable 3)]

private noncomputable def p19_ent_738 : DagTree :=
  DagTree.entry 104177813 207383711818 277298151712 [(5, .toTable 5)]

private noncomputable def p19_ent_739 : DagTree :=
  DagTree.entry 104177687 207387906120 277302345888 [(5, .toTable 5)]

private noncomputable def p19_sub_740 : DagTree := DagTree.split p19_ent_738 277402329525 p19_ent_739

private noncomputable def p19_sub_741 : DagTree := DagTree.split p19_ent_737 277402329399 p19_sub_740

private noncomputable def p19_sub_742 : DagTree := DagTree.split p19_sub_736 277402325436 p19_sub_741

private noncomputable def p19_sub_743 : DagTree := DagTree.split p19_sub_733 277374548732 p19_sub_742

noncomputable def p19_chunk_744 : DagTree := p19_sub_743

noncomputable def p19_node_745 : DagTree := DagTree.split p19_chunk_726 277363847676 p19_chunk_744

noncomputable def p19_node_746 : DagTree := DagTree.split p19_node_708 277356044750 p19_node_745

noncomputable def p19_node_747 : DagTree := DagTree.split p19_node_671 277335040462 p19_node_746

private noncomputable def p19_ent_748 : DagTree :=
  DagTree.entry 118792384 207369031680 277298086145 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 35))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p19_ent_749 : DagTree :=
  DagTree.entry 171188366 207316586561 277298037008 []

private noncomputable def p19_sub_750 : DagTree := DagTree.split p19_ent_748 277416878529 p19_ent_749

private noncomputable def p19_ent_751 : DagTree :=
  DagTree.entry 171205262 207316586833 277298054176 []

private noncomputable def p19_ent_752 : DagTree :=
  DagTree.entry 171205270 207316586825 277298054176 []

private noncomputable def p19_sub_753 : DagTree := DagTree.split p19_ent_751 277469259438 p19_ent_752

private noncomputable def p19_sub_754 : DagTree := DagTree.split p19_sub_750 277469225374 p19_sub_753

private noncomputable def p19_ent_755 : DagTree :=
  DagTree.entry 171205274 207316586821 277298054176 []

private noncomputable def p19_ent_756 : DagTree :=
  DagTree.entry 171217047 207320801352 277302280480 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_sub_757 : DagTree := DagTree.split p19_ent_755 277469259450 p19_ent_756

private noncomputable def p19_ent_758 : DagTree :=
  DagTree.entry 171221015 207320797192 277302280288 [(1, .toTable 1)]

private noncomputable def p19_ent_759 : DagTree :=
  DagTree.entry 171221143 207320797256 277302280480 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_sub_760 : DagTree := DagTree.split p19_ent_758 277473501303 p19_ent_759

private noncomputable def p19_sub_761 : DagTree := DagTree.split p19_sub_757 277473497527 p19_sub_760

private noncomputable def p19_sub_762 : DagTree := DagTree.split p19_sub_754 277469259446 p19_sub_761

noncomputable def p19_chunk_763 : DagTree := p19_sub_762

private noncomputable def p19_ent_764 : DagTree :=
  DagTree.entry 171221149 207320797250 277302280480 []

private noncomputable def p19_ent_765 : DagTree :=
  DagTree.entry 175465110 207316620617 277302347808 [(4, .toTable 5)]

private noncomputable def p19_sub_766 : DagTree := DagTree.split p19_ent_764 277473501629 p19_ent_765

private noncomputable def p19_ent_767 : DagTree :=
  DagTree.entry 187957446 207299817729 277298037256 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p19_ent_768 : DagTree :=
  DagTree.entry 187957462 207299817737 277298037280 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_769 : DagTree := DagTree.split p19_ent_767 277485994702 p19_ent_768

private noncomputable def p19_sub_770 : DagTree := DagTree.split p19_sub_766 277477812918 p19_sub_769

private noncomputable def p19_ent_771 : DagTree :=
  DagTree.entry 187957466 207299817733 277298037280 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_772 : DagTree :=
  DagTree.entry 187957468 207299817731 277298037280 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_773 : DagTree := DagTree.split p19_ent_771 277485994746 p19_ent_772

private noncomputable def p19_ent_774 : DagTree :=
  DagTree.entry 187973830 207299818241 277298054152 [(4, .toTable 2)]

private noncomputable def p19_ent_775 : DagTree :=
  DagTree.entry 187973846 207299818249 277298054176 [(4, .toTable 1)]

private noncomputable def p19_ent_776 : DagTree :=
  DagTree.entry 187973850 207299818245 277298054176 [(4, .toTable 1)]

private noncomputable def p19_sub_777 : DagTree := DagTree.split p19_ent_775 277486028022 p19_ent_776

private noncomputable def p19_sub_778 : DagTree := DagTree.split p19_ent_774 277486027982 p19_sub_777

private noncomputable def p19_sub_779 : DagTree := DagTree.split p19_sub_773 277485994748 p19_sub_778

private noncomputable def p19_sub_780 : DagTree := DagTree.split p19_sub_770 277485994742 p19_sub_779

noncomputable def p19_chunk_781 : DagTree := p19_sub_780

noncomputable def p19_node_782 : DagTree := DagTree.split p19_chunk_763 277473501623 p19_chunk_781

private noncomputable def p19_ent_783 : DagTree :=
  DagTree.entry 187973852 207299818243 277298054176 [(4, .toTable 2)]

private noncomputable def p19_ent_784 : DagTree :=
  DagTree.entry 187974346 207299817749 277298054176 []

private noncomputable def p19_sub_785 : DagTree := DagTree.split p19_ent_783 277486028028 p19_ent_784

private noncomputable def p19_ent_786 : DagTree :=
  DagTree.entry 187974348 207299817747 277298054176 []

private noncomputable def p19_ent_787 : DagTree :=
  DagTree.entry 187974356 207299817739 277298054176 []

private noncomputable def p19_sub_788 : DagTree := DagTree.split p19_ent_786 277486028524 p19_ent_787

private noncomputable def p19_sub_789 : DagTree := DagTree.split p19_sub_785 277486028522 p19_sub_788

private noncomputable def p19_ent_790 : DagTree :=
  DagTree.entry 187990214 207299834113 277298086408 []

private noncomputable def p19_ent_791 : DagTree :=
  DagTree.entry 187990230 207299834121 277298086432 []

private noncomputable def p19_sub_792 : DagTree := DagTree.split p19_ent_790 277486076622 p19_ent_791

private noncomputable def p19_ent_793 : DagTree :=
  DagTree.entry 187990234 207299834117 277298086432 []

private noncomputable def p19_ent_794 : DagTree :=
  DagTree.entry 187990236 207299834115 277298086432 []

private noncomputable def p19_ent_795 : DagTree :=
  DagTree.entry 187998336 207299825728 277298086145 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_796 : DagTree := DagTree.split p19_ent_794 277486076668 p19_ent_795

private noncomputable def p19_sub_797 : DagTree := DagTree.split p19_ent_793 277486076666 p19_sub_796

private noncomputable def p19_sub_798 : DagTree := DagTree.split p19_sub_792 277486076662 p19_sub_797

private noncomputable def p19_sub_799 : DagTree := DagTree.split p19_sub_789 277486028532 p19_sub_798

noncomputable def p19_chunk_800 : DagTree := p19_sub_799

private noncomputable def p19_ent_801 : DagTree :=
  DagTree.entry 187957454 207304012033 277302231568 [(0, .toTable 1)]

private noncomputable def p19_ent_802 : DagTree :=
  DagTree.entry 187957966 207304012049 277302232096 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_803 : DagTree := DagTree.split p19_ent_801 277490189022 p19_ent_802

private noncomputable def p19_ent_804 : DagTree :=
  DagTree.entry 187957974 207304012041 277302232096 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_805 : DagTree :=
  DagTree.entry 187957978 207304012037 277302232096 [(1, .toTable 2), (4, .toTable 6), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_806 : DagTree := DagTree.split p19_ent_804 277490190070 p19_ent_805

private noncomputable def p19_sub_807 : DagTree := DagTree.split p19_sub_803 277490190062 p19_sub_806

private noncomputable def p19_ent_808 : DagTree :=
  DagTree.entry 187974350 207304013073 277302249504 []

private noncomputable def p19_ent_809 : DagTree :=
  DagTree.entry 187974358 207304013065 277302249504 []

private noncomputable def p19_sub_810 : DagTree := DagTree.split p19_ent_808 277490223854 p19_ent_809

private noncomputable def p19_ent_811 : DagTree :=
  DagTree.entry 187974362 207304013061 277302249504 []

private noncomputable def p19_ent_812 : DagTree :=
  DagTree.entry 188040640 207304045057 277302347778 [(4, .toTable 5)]

private noncomputable def p19_ent_813 : DagTree :=
  DagTree.entry 188072386 207304013317 277302347784 [(4, .toTable 5)]

private noncomputable def p19_sub_814 : DagTree := DagTree.split p19_ent_812 277490388418 p19_ent_813

private noncomputable def p19_sub_815 : DagTree := DagTree.split p19_ent_811 277490223866 p19_sub_814

private noncomputable def p19_sub_816 : DagTree := DagTree.split p19_sub_810 277490223862 p19_sub_815

private noncomputable def p19_sub_817 : DagTree := DagTree.split p19_sub_807 277490190074 p19_sub_816

noncomputable def p19_chunk_818 : DagTree := p19_sub_817

noncomputable def p19_node_819 : DagTree := DagTree.split p19_chunk_800 277486084481 p19_chunk_818

noncomputable def p19_node_820 : DagTree := DagTree.split p19_node_782 277486028026 p19_node_819

private noncomputable def p19_ent_821 : DagTree :=
  DagTree.entry 192169408 207299916289 277302347778 [(4, .toTable 0)]

private noncomputable def p19_ent_822 : DagTree :=
  DagTree.entry 238293148 207249482051 277298037280 [(4, .toTable 1)]

private noncomputable def p19_sub_823 : DagTree := DagTree.split p19_ent_821 277494517186 p19_ent_822

private noncomputable def p19_ent_824 : DagTree :=
  DagTree.entry 238293148 207249498179 277298053408 [(4, .toTable 3)]

private noncomputable def p19_ent_825 : DagTree :=
  DagTree.entry 238325916 207249563715 277298151712 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_826 : DagTree := DagTree.split p19_ent_824 277536346556 p19_ent_825

private noncomputable def p19_sub_827 : DagTree := DagTree.split p19_sub_823 277536330428 p19_sub_826

private noncomputable def p19_ent_828 : DagTree :=
  DagTree.entry 238330005 207249559626 277298151712 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_829 : DagTree :=
  DagTree.entry 238329879 207253753928 277302345888 [(4, .toTable 1)]

private noncomputable def p19_sub_830 : DagTree := DagTree.split p19_ent_828 277536481717 p19_ent_829

private noncomputable def p19_ent_831 : DagTree :=
  DagTree.entry 41214170 207719305221 277570781472 []

private noncomputable def p19_ent_832 : DagTree :=
  DagTree.entry 53749186 207702462977 277566474244 [(3, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_833 : DagTree :=
  DagTree.entry 53749190 207706657281 277570668552 []

private noncomputable def p19_sub_834 : DagTree := DagTree.split p19_ent_832 277620223430 p19_ent_833

private noncomputable def p19_sub_835 : DagTree := DagTree.split p19_ent_831 277611995642 p19_sub_834

private noncomputable def p19_sub_836 : DagTree := DagTree.split p19_sub_830 277540675767 p19_sub_835

private noncomputable def p19_sub_837 : DagTree := DagTree.split p19_sub_827 277536477628 p19_sub_836

noncomputable def p19_chunk_838 : DagTree := p19_sub_837

private noncomputable def p19_ent_839 : DagTree :=
  DagTree.entry 57942466 207702462977 277570667524 [(1, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_840 : DagTree :=
  DagTree.entry 57942470 207702464001 277570668552 []

private noncomputable def p19_sub_841 : DagTree := DagTree.split p19_ent_839 277628609990 p19_ent_840

private noncomputable def p19_ent_842 : DagTree :=
  DagTree.entry 57958413 207702495234 277570715728 [(0, .toTable 1), (2, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_843 : DagTree :=
  DagTree.entry 57958465 207702495232 277570715778 [(1, .toTable 1)]

private noncomputable def p19_sub_844 : DagTree := DagTree.split p19_ent_842 277628674141 p19_ent_843

private noncomputable def p19_sub_845 : DagTree := DagTree.split p19_sub_841 277628611022 p19_sub_844

private noncomputable def p19_ent_846 : DagTree :=
  DagTree.entry 57958470 207702495233 277570715784 [(0, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772358, opp0 := 482580402177, next0 := 1102204436616, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549813772358, opp0 := 482580402177, next0 := 1102204436616, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_847 : DagTree :=
  DagTree.entry 57958477 207702495250 277570715808 []

private noncomputable def p19_sub_848 : DagTree := DagTree.split p19_ent_846 277628674254 p19_ent_847

private noncomputable def p19_ent_849 : DagTree :=
  DagTree.entry 57958485 207702495242 277570715808 []

private noncomputable def p19_ent_850 : DagTree :=
  DagTree.entry 57958486 207702495241 277570715808 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772374, opp0 := 482580402185, next0 := 1102204436640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549813772374, opp0 := 482580402185, next0 := 1102204436640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_851 : DagTree :=
  DagTree.entry 57958490 207702495237 277570715808 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772378, opp0 := 482580402181, next0 := 1102204436640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549813772378, opp0 := 482580402181, next0 := 1102204436640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_852 : DagTree := DagTree.split p19_ent_850 277628674294 p19_ent_851

private noncomputable def p19_sub_853 : DagTree := DagTree.split p19_ent_849 277628674293 p19_sub_852

private noncomputable def p19_sub_854 : DagTree := DagTree.split p19_sub_848 277628674285 p19_sub_853

private noncomputable def p19_sub_855 : DagTree := DagTree.split p19_sub_845 277628674243 p19_sub_854

noncomputable def p19_chunk_856 : DagTree := p19_sub_855

noncomputable def p19_node_857 : DagTree := DagTree.split p19_chunk_838 277624417742 p19_chunk_856

private noncomputable def p19_ent_858 : DagTree :=
  DagTree.entry 57958721 207702495360 277570716162 [(1, .toTable 0), (2, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772609, opp0 := 482580402304, next0 := 1102204436994, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549813772609, opp0 := 482580402304, next0 := 1102204436994, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_859 : DagTree :=
  DagTree.entry 57958723 207702495872 277570716676 []

private noncomputable def p19_sub_860 : DagTree := DagTree.split p19_ent_858 277628674883 p19_ent_859

private noncomputable def p19_ent_861 : DagTree :=
  DagTree.entry 57958429 207702560770 277570781280 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865373, opp0 := 209850044418, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865373, opp0 := 209850044418, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772317, opp0 := 482580467714, next0 := 1102204502112, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 549813772317, opp0 := 482580467714, next0 := 1102204502112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_862 : DagTree :=
  DagTree.entry 57958478 207702560769 277570781328 [(0, .toTable 5)]

private noncomputable def p19_sub_863 : DagTree := DagTree.split p19_ent_861 277628739709 p19_ent_862

private noncomputable def p19_sub_864 : DagTree := DagTree.split p19_sub_860 277628675399 p19_sub_863

private noncomputable def p19_ent_865 : DagTree :=
  DagTree.entry 57958723 207702560896 277570781700 []

private noncomputable def p19_ent_866 : DagTree :=
  DagTree.entry 72200924 207688319235 277570782240 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2219684572, opp0 := 207688320259, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2219684572, opp0 := 207688320259, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_867 : DagTree := DagTree.split p19_ent_865 277628740423 p19_ent_866

private noncomputable def p19_ent_868 : DagTree :=
  DagTree.entry 171206294 207585022281 277566490656 [(2, .toTable 2)]

private noncomputable def p19_ent_869 : DagTree :=
  DagTree.entry 171271830 207585055049 277566588960 [(3, .toTable 5)]

private noncomputable def p19_ent_870 : DagTree :=
  DagTree.entry 175384206 207585022289 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275053291150, opp0 := 209732505937, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275053291150, opp0 := 209732505937, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549931198094, opp0 := 482462929233, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549931198094, opp0 := 482462929233, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_871 : DagTree := DagTree.split p19_ent_869 277737860790 p19_ent_870

private noncomputable def p19_sub_872 : DagTree := DagTree.split p19_ent_868 277737696950 p19_sub_871

private noncomputable def p19_sub_873 : DagTree := DagTree.split p19_sub_867 277642983164 p19_sub_872

private noncomputable def p19_sub_874 : DagTree := DagTree.split p19_sub_864 277628739806 p19_sub_873

noncomputable def p19_chunk_875 : DagTree := p19_sub_874

private noncomputable def p19_ent_876 : DagTree :=
  DagTree.entry 175399574 207585022281 277570683936 [(2, .toTable 2)]

private noncomputable def p19_ent_877 : DagTree :=
  DagTree.entry 175399578 207585022277 277570683936 [(2, .toTable 2)]

private noncomputable def p19_sub_878 : DagTree := DagTree.split p19_ent_876 277746083510 p19_ent_877

private noncomputable def p19_ent_879 : DagTree :=
  DagTree.entry 175465110 207585055049 277570782240 [(1, .toTable 5)]

private noncomputable def p19_ent_880 : DagTree :=
  DagTree.entry 175465114 207585055045 277570782240 [(1, .toTable 5)]

private noncomputable def p19_sub_881 : DagTree := DagTree.split p19_ent_879 277746247350 p19_ent_880

private noncomputable def p19_sub_882 : DagTree := DagTree.split p19_sub_878 277746083514 p19_sub_881

private noncomputable def p19_ent_883 : DagTree :=
  DagTree.entry 187957454 207568253185 277566472720 [(0, .toTable 1)]

private noncomputable def p19_ent_884 : DagTree :=
  DagTree.entry 187957966 207568253201 277566473248 [(1, .toTable 3), (3, .toTable 1), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_sub_885 : DagTree := DagTree.split p19_ent_883 277754430174 p19_ent_884

private noncomputable def p19_ent_886 : DagTree :=
  DagTree.entry 187957974 207568253193 277566473248 [(1, .toTable 3), (3, .toTable 1), (5, .toTable 3), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_887 : DagTree :=
  DagTree.entry 187957978 207568253189 277566473248 [(1, .toTable 3), (3, .toTable 6), (5, .toTable 6), (6, .toExpr 6 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p19_ent_888 : DagTree :=
  DagTree.entry 187974870 207568253705 277566490656 [(2, .toTable 3)]

private noncomputable def p19_sub_889 : DagTree := DagTree.split p19_ent_887 277754431226 p19_ent_888

private noncomputable def p19_sub_890 : DagTree := DagTree.split p19_ent_886 277754431222 p19_sub_889

private noncomputable def p19_sub_891 : DagTree := DagTree.split p19_sub_885 277754431214 p19_sub_890

private noncomputable def p19_sub_892 : DagTree := DagTree.split p19_sub_882 277746247354 p19_sub_891

noncomputable def p19_chunk_893 : DagTree := p19_sub_892

noncomputable def p19_node_894 : DagTree := DagTree.split p19_chunk_875 277746052782 p19_chunk_893

noncomputable def p19_node_895 : DagTree := DagTree.split p19_node_857 277628674298 p19_node_894

noncomputable def p19_node_896 : DagTree := DagTree.split p19_node_820 277490420170 p19_node_895

noncomputable def p19_node_897 : DagTree := DagTree.split p19_node_747 277406523575 p19_node_896

private noncomputable def p19_ent_898 : DagTree :=
  DagTree.entry 187974874 207568253701 277566490656 [(2, .toTable 3)]

private noncomputable def p19_ent_899 : DagTree :=
  DagTree.entry 188006598 207568253697 277566522376 [(1, .toTable 0)]

private noncomputable def p19_sub_900 : DagTree := DagTree.split p19_ent_898 277754465530 p19_ent_899

private noncomputable def p19_ent_901 : DagTree :=
  DagTree.entry 188006620 207568253699 277566522400 [(1, .toTable 3)]

private noncomputable def p19_ent_902 : DagTree :=
  DagTree.entry 188006606 207568254721 277566523408 [(0, .toTable 3)]

private noncomputable def p19_sub_903 : DagTree := DagTree.split p19_ent_901 277754529020 p19_ent_902

private noncomputable def p19_sub_904 : DagTree := DagTree.split p19_sub_900 277754528974 p19_sub_903

private noncomputable def p19_ent_905 : DagTree :=
  DagTree.entry 187958990 207572447505 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865934, opp0 := 209719931153, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865934, opp0 := 209719931153, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549943772878, opp0 := 482450354449, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549943772878, opp0 := 482450354449, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_906 : DagTree :=
  DagTree.entry 187958998 207572447497 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275065865942, opp0 := 209719931145, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275065865942, opp0 := 209719931145, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549943772886, opp0 := 482450354441, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549943772886, opp0 := 482450354441, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_907 : DagTree := DagTree.split p19_ent_905 277758627566 p19_ent_906

private noncomputable def p19_ent_908 : DagTree :=
  DagTree.entry 192151772 207568253187 277570667040 [(1, .toTable 1), (2, .toTable 2), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947965660, opp0 := 482446160131, next0 := 1102204387872, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947965660, opp0 := 482446160131, next0 := 1102204387872, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_909 : DagTree :=
  DagTree.entry 192152270 207568254225 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059214, opp0 := 209715737873, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059214, opp0 := 209715737873, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947966158, opp0 := 482446161169, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947966158, opp0 := 482446161169, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_910 : DagTree := DagTree.split p19_ent_908 277762818812 p19_ent_909

private noncomputable def p19_sub_911 : DagTree := DagTree.split p19_sub_907 277758627574 p19_sub_910

private noncomputable def p19_sub_912 : DagTree := DagTree.split p19_sub_904 277754530014 p19_sub_911

noncomputable def p19_chunk_913 : DagTree := p19_sub_912

private noncomputable def p19_ent_914 : DagTree :=
  DagTree.entry 192152278 207568254217 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059222, opp0 := 209715737865, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059222, opp0 := 209715737865, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947966166, opp0 := 482446161161, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947966166, opp0 := 482446161161, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_915 : DagTree :=
  DagTree.entry 192152282 207568254213 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059226, opp0 := 209715737861, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947966170, opp0 := 482446161157, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947966170, opp0 := 482446161157, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_916 : DagTree := DagTree.split p19_ent_914 277762820854 p19_ent_915

private noncomputable def p19_ent_917 : DagTree :=
  DagTree.entry 192152796 207568253699 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059740, opp0 := 209715737347, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059740, opp0 := 209715737347, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947966684, opp0 := 482446160643, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947966684, opp0 := 482446160643, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_918 : DagTree :=
  DagTree.entry 192153290 207568253205 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070060234, opp0 := 209715736853, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070060234, opp0 := 209715736853, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947967178, opp0 := 482446160149, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947967178, opp0 := 482446160149, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_919 : DagTree := DagTree.split p19_ent_917 277762821372 p19_ent_918

private noncomputable def p19_sub_920 : DagTree := DagTree.split p19_sub_916 277762820858 p19_sub_919

private noncomputable def p19_ent_921 : DagTree :=
  DagTree.entry 192153292 207568253203 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070060236, opp0 := 209715736851, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070060236, opp0 := 209715736851, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947967180, opp0 := 482446160147, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947967180, opp0 := 482446160147, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_922 : DagTree :=
  DagTree.entry 192153300 207568253195 277570668576 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070060244, opp0 := 209715736843, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070060244, opp0 := 209715736843, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947967188, opp0 := 482446160139, next0 := 1102204389408, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 549947967188, opp0 := 482446160139, next0 := 1102204389408, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_923 : DagTree := DagTree.split p19_ent_921 277762821868 p19_ent_922

private noncomputable def p19_ent_924 : DagTree :=
  DagTree.entry 192169174 207568286473 277570717728 [(2, .toTable 5)]

private noncomputable def p19_ent_925 : DagTree :=
  DagTree.entry 192169178 207568286469 277570717728 [(2, .toTable 5)]

private noncomputable def p19_ent_926 : DagTree :=
  DagTree.entry 192169410 207568286213 277570717704 [(0, .toTable 0), (2, .toTable 0), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947983298, opp0 := 482446193157, next0 := 1102204438536, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549947983298, opp0 := 482446193157, next0 := 1102204438536, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_927 : DagTree := DagTree.split p19_ent_925 277762886906 p19_ent_926

private noncomputable def p19_sub_928 : DagTree := DagTree.split p19_ent_924 277762886902 p19_sub_927

private noncomputable def p19_sub_929 : DagTree := DagTree.split p19_sub_923 277762821876 p19_sub_928

private noncomputable def p19_sub_930 : DagTree := DagTree.split p19_sub_920 277762821866 p19_sub_929

noncomputable def p19_chunk_931 : DagTree := p19_sub_930

noncomputable def p19_node_932 : DagTree := DagTree.split p19_chunk_913 277762820846 p19_chunk_931

private noncomputable def p19_ent_933 : DagTree :=
  DagTree.entry 192169426 207568286221 277570717728 [(2, .toTable 5)]

private noncomputable def p19_ent_934 : DagTree :=
  DagTree.entry 192184540 207568269571 277570716192 []

private noncomputable def p19_sub_935 : DagTree := DagTree.split p19_ent_933 277762887154 p19_ent_934

private noncomputable def p19_ent_936 : DagTree :=
  DagTree.entry 192200910 207568254737 277570717728 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549948014798, opp0 := 482446161681, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549948014798, opp0 := 482446161681, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_937 : DagTree :=
  DagTree.entry 192200924 207568254723 277570717728 [(2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549948014812, opp0 := 482446161667, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549948014812, opp0 := 482446161667, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_938 : DagTree := DagTree.split p19_ent_936 277762918638 p19_ent_937

private noncomputable def p19_sub_939 : DagTree := DagTree.split p19_sub_935 277762900732 p19_sub_938

private noncomputable def p19_ent_940 : DagTree :=
  DagTree.entry 192169410 207568351745 277570783236 [(0, .toTable 0)]

private noncomputable def p19_ent_941 : DagTree :=
  DagTree.entry 192169418 207568351749 277570783248 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549947983306, opp0 := 482446258693, next0 := 1102204504080, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 549947983306, opp0 := 482446258693, next0 := 1102204504080, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_942 : DagTree := DagTree.split p19_ent_940 277762952646 p19_ent_941

private noncomputable def p19_ent_943 : DagTree :=
  DagTree.entry 192234690 207568286465 277570783236 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549948048578, opp0 := 482446193409, next0 := 1102204504068, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 549948048578, opp0 := 482446193409, next0 := 1102204504068, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_944 : DagTree :=
  DagTree.entry 235688087 207520571464 277566521632 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_ent_945 : DagTree :=
  DagTree.entry 238293660 207517917507 277566473248 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487964, opp0 := 207517918531, next0 := 277570668576, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 242487964, opp0 := 207517918531, next0 := 277570668576, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p19_sub_946 : DagTree := DagTree.split p19_ent_944 277802209719 p19_ent_945

private noncomputable def p19_sub_947 : DagTree := DagTree.split p19_ent_943 277763017926 p19_sub_946

private noncomputable def p19_sub_948 : DagTree := DagTree.split p19_sub_942 277762952666 p19_sub_947

private noncomputable def p19_sub_949 : DagTree := DagTree.split p19_sub_939 277762918652 p19_sub_948

noncomputable def p19_chunk_950 : DagTree := p19_sub_949

private noncomputable def p19_ent_951 : DagTree :=
  DagTree.entry 238342168 207517917191 277566521440 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_ent_952 : DagTree :=
  DagTree.entry 238294684 207522111811 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_sub_953 : DagTree := DagTree.split p19_ent_951 277804863608 p19_ent_952

private noncomputable def p19_ent_954 : DagTree :=
  DagTree.entry 238330007 207522189384 277570781472 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_ent_955 : DagTree :=
  DagTree.entry 242487452 207517933635 277570683168 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487964, opp0 := 207517933891, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 242487964, opp0 := 207517933891, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p19_sub_956 : DagTree := DagTree.split p19_ent_954 277809111479 p19_ent_955

private noncomputable def p19_sub_957 : DagTree := DagTree.split p19_sub_953 277808963260 p19_sub_956

private noncomputable def p19_ent_958 : DagTree :=
  DagTree.entry 242552988 207517966403 277570781472 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4537520284, opp0 := 209665450051, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 4537520284, opp0 := 209665450051, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_959 : DagTree :=
  DagTree.entry 305455118 207450869761 277566586960 [(0, .toTable 1)]

private noncomputable def p19_sub_960 : DagTree := DagTree.split p19_ent_958 277813334460 p19_ent_959

private noncomputable def p19_ent_961 : DagTree :=
  DagTree.entry 305455182 207450869777 277566587040 []

private noncomputable def p19_ent_962 : DagTree :=
  DagTree.entry 305455190 207450869769 277566587040 []

private noncomputable def p19_ent_963 : DagTree :=
  DagTree.entry 305455194 207450869765 277566587040 []

private noncomputable def p19_sub_964 : DagTree := DagTree.split p19_ent_962 277872042230 p19_ent_963

private noncomputable def p19_sub_965 : DagTree := DagTree.split p19_ent_961 277872042222 p19_sub_964

private noncomputable def p19_sub_966 : DagTree := DagTree.split p19_sub_960 277872042078 p19_sub_965

private noncomputable def p19_sub_967 : DagTree := DagTree.split p19_sub_957 277813170620 p19_sub_966

noncomputable def p19_chunk_968 : DagTree := p19_sub_967

noncomputable def p19_node_969 : DagTree := DagTree.split p19_chunk_950 277804766908 p19_chunk_968

noncomputable def p19_node_970 : DagTree := DagTree.split p19_node_932 277762887114 p19_node_969

private noncomputable def p19_ent_971 : DagTree :=
  DagTree.entry 309699457 207450821698 277570783236 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275187606401, opp0 := 209598305346, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275187606401, opp0 := 209598305346, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550065513345, opp0 := 482328728642, next0 := 1102204504068, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 550065513345, opp0 := 482328728642, next0 := 1102204504068, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_972 : DagTree :=
  DagTree.entry 322176448 207434027521 277566466050 [(0, .toTable 0), (3, .toTable 2), (5, .toTable 3), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550077990336, opp0 := 482311934465, next0 := 1102200186882, footprint := 72, threats := ⟨206159216640, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 550077990336, opp0 := 482311934465, next0 := 1102200186882, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_973 : DagTree := DagTree.split p19_ent_971 277880482693 p19_ent_972

private noncomputable def p19_ent_974 : DagTree :=
  DagTree.entry 322176452 207434027523 277566466056 [(0, .toTable 0), (3, .toTable 2), (5, .toTable 3), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550077990340, opp0 := 482311934467, next0 := 1102200186888, footprint := 72, threats := ⟨206159216640, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 550077990340, opp0 := 482311934467, next0 := 1102200186888, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_975 : DagTree :=
  DagTree.entry 322176468 207434027531 277566466080 [(3, .toTable 2), (5, .toTable 3), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550077990356, opp0 := 482311934475, next0 := 1102200186912, footprint := 72, threats := ⟨206159216640, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 550077990356, opp0 := 482311934475, next0 := 1102200186912, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_976 : DagTree := DagTree.split p19_ent_974 277888642508 p19_ent_975

private noncomputable def p19_sub_977 : DagTree := DagTree.split p19_sub_973 277888642498 p19_sub_976

private noncomputable def p19_ent_978 : DagTree :=
  DagTree.entry 322183618 207434028545 277566474244 [(2, .toTable 3)]

private noncomputable def p19_ent_979 : DagTree :=
  DagTree.entry 322175438 207438222849 277570660368 []

private noncomputable def p19_sub_980 : DagTree := DagTree.split p19_ent_978 277888657862 p19_ent_979

private noncomputable def p19_ent_981 : DagTree :=
  DagTree.entry 322184640 207438221825 277570668546 []

private noncomputable def p19_ent_982 : DagTree :=
  DagTree.entry 322184644 207438221827 277570668552 []

private noncomputable def p19_ent_983 : DagTree :=
  DagTree.entry 322184660 207438221835 277570668576 []

private noncomputable def p19_sub_984 : DagTree := DagTree.split p19_ent_982 277892853196 p19_ent_983

private noncomputable def p19_sub_985 : DagTree := DagTree.split p19_ent_981 277892853186 p19_sub_984

private noncomputable def p19_sub_986 : DagTree := DagTree.split p19_sub_980 277892835806 p19_sub_985

private noncomputable def p19_sub_987 : DagTree := DagTree.split p19_sub_977 277888642548 p19_sub_986

noncomputable def p19_chunk_988 : DagTree := p19_sub_987

private noncomputable def p19_ent_989 : DagTree :=
  DagTree.entry 326377922 207434044929 277570684932 [(2, .toTable 2)]

private noncomputable def p19_ent_990 : DagTree :=
  DagTree.entry 326393934 207434060177 277570716192 [(1, .toTable 1), (2, .toTable 5), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 482311967121, next0 := 1102204437024, footprint := 68, threats := ⟨206158442496, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 482311967121, next0 := 1102204437024, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_991 : DagTree := DagTree.split p19_ent_989 277897062854 p19_ent_990

private noncomputable def p19_ent_992 : DagTree :=
  DagTree.entry 326394958 207434060689 277570717728 [(2, .toTable 5)]

private noncomputable def p19_ent_993 : DagTree :=
  DagTree.entry 326393857 207434125312 277570781250 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300801, opp0 := 209581608960, next0 := 554596171842, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300801, opp0 := 209581608960, next0 := 554596171842, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207745, opp0 := 482312032256, next0 := 1102204502082, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082207745, opp0 := 482312032256, next0 := 1102204502082, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_994 : DagTree := DagTree.split p19_ent_992 277897112686 p19_ent_993

private noncomputable def p19_sub_995 : DagTree := DagTree.split p19_sub_991 277897110126 p19_sub_994

private noncomputable def p19_ent_996 : DagTree :=
  DagTree.entry 326393861 207434125314 277570781256 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300805, opp0 := 209581608962, next0 := 554596171848, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300805, opp0 := 209581608962, next0 := 554596171848, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207749, opp0 := 482312032258, next0 := 1102204502088, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082207749, opp0 := 482312032258, next0 := 1102204502088, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_997 : DagTree :=
  DagTree.entry 326393877 207434125322 277570781280 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204300821, opp0 := 209581608970, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204300821, opp0 := 209581608970, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207765, opp0 := 482312032266, next0 := 1102204502112, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082207765, opp0 := 482312032266, next0 := 1102204502112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_998 : DagTree := DagTree.split p19_ent_996 277897175117 p19_ent_997

private noncomputable def p19_ent_999 : DagTree :=
  DagTree.entry 326443458 207434077697 277570783236 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204350402, opp0 := 209581561345, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275204350402, opp0 := 209581561345, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082257346, opp0 := 482311984641, next0 := 1102204504068, footprint := 65, threats := ⟨206158430211, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 550082257346, opp0 := 482311984641, next0 := 1102204504068, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1000 : DagTree :=
  DagTree.entry 326459392 207434059777 277570781250 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204366336, opp0 := 209581543425, next0 := 554596171842, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204366336, opp0 := 209581543425, next0 := 554596171842, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082273280, opp0 := 482311966721, next0 := 1102204502082, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082273280, opp0 := 482311966721, next0 := 1102204502082, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1001 : DagTree :=
  DagTree.entry 326459396 207434059779 277570781256 [(0, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204366340, opp0 := 209581543427, next0 := 554596171848, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204366340, opp0 := 209581543427, next0 := 554596171848, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082273284, opp0 := 482311966723, next0 := 1102204502088, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082273284, opp0 := 482311966723, next0 := 1102204502088, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1002 : DagTree := DagTree.split p19_ent_1000 277897240642 p19_ent_1001

private noncomputable def p19_sub_1003 : DagTree := DagTree.split p19_ent_999 277897226694 p19_sub_1002

private noncomputable def p19_sub_1004 : DagTree := DagTree.split p19_sub_998 277897175157 p19_sub_1003

private noncomputable def p19_sub_1005 : DagTree := DagTree.split p19_sub_995 277897175107 p19_sub_1004

noncomputable def p19_chunk_1006 : DagTree := p19_sub_1005

noncomputable def p19_node_1007 : DagTree := DagTree.split p19_chunk_988 277892853236 p19_chunk_1006

private noncomputable def p19_ent_1008 : DagTree :=
  DagTree.entry 326459412 207434059787 277570781280 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275204366356, opp0 := 209581543435, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 275204366356, opp0 := 209581543435, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082273300, opp0 := 482311966731, next0 := 1102204502112, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550082273300, opp0 := 482311966731, next0 := 1102204502112, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1009 : DagTree :=
  DagTree.entry 340570844 207419949315 277570782240 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2488054492, opp0 := 207419950339, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2488054492, opp0 := 207419950339, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 340571868, opp0 := 209567432963, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 340571868, opp0 := 209567432963, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550096384732, opp0 := 482297856259, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 2097152, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550096384732, opp0 := 482297856259, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 6158303, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1010 : DagTree := DagTree.split p19_ent_1008 277897240692 p19_ent_1009

private noncomputable def p19_ent_1011 : DagTree :=
  DagTree.entry 439689883 207320830276 277570782240 [(1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550195503771, opp0 := 482198737220, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550195503771, opp0 := 482198737220, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1012 : DagTree :=
  DagTree.entry 439690115 207320831040 277570783236 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275317597059, opp0 := 209468314688, next0 := 554596173828, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 275317597059, opp0 := 209468314688, next0 := 554596173828, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550195504003, opp0 := 482198737984, next0 := 1102204504068, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 550195504003, opp0 := 482198737984, next0 := 1102204504068, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1013 : DagTree := DagTree.split p19_ent_1011 278010472123 p19_ent_1012

private noncomputable def p19_sub_1014 : DagTree := DagTree.split p19_sub_1010 277911353084 p19_sub_1013

private noncomputable def p19_ent_1015 : DagTree :=
  DagTree.entry 443884174 207316635985 277570782240 [(1, .toTable 5)]

private noncomputable def p19_ent_1016 : DagTree :=
  DagTree.entry 456392924 207304012035 277570667040 [(2, .toTable 2)]

private noncomputable def p19_sub_1017 : DagTree := DagTree.split p19_ent_1015 278014666414 p19_ent_1016

private noncomputable def p19_ent_1018 : DagTree :=
  DagTree.entry 456425692 207304028419 277570716192 []

private noncomputable def p19_ent_1019 : DagTree :=
  DagTree.entry 1075597313 206160535618 277046395012 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075597317, opp0 := 206177312834, next0 := 277063172232, footprint := 72, threats := ⟨206159216640, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1075597317, opp0 := 206177312834, next0 := 277063172232, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1020 : DagTree :=
  DagTree.entry 1075597314 206160535617 277046395012 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075597318, opp0 := 206177312833, next0 := 277063172232, footprint := 72, threats := ⟨206159216640, 532608, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1075597318, opp0 := 206177312833, next0 := 277063172232, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1021 : DagTree := DagTree.split p19_ent_1019 278121992325 p19_ent_1020

private noncomputable def p19_sub_1022 : DagTree := DagTree.split p19_ent_1018 278027141884 p19_sub_1021

private noncomputable def p19_sub_1023 : DagTree := DagTree.split p19_sub_1017 278027059964 p19_sub_1022

private noncomputable def p19_sub_1024 : DagTree := DagTree.split p19_sub_1014 278010473351 p19_sub_1023

noncomputable def p19_chunk_1025 : DagTree := p19_sub_1024

private noncomputable def p19_ent_1026 : DagTree :=
  DagTree.entry 1075664074 206177346325 277063272480 [(3, .toTable 6), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370631370, opp0 := 208324829973, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5370631370, opp0 := 208324829973, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p19_ent_1027 : DagTree :=
  DagTree.entry 1110208836 206176289419 277096760336 [(5, .toTable 6)]

private noncomputable def p19_sub_1028 : DagTree := DagTree.split p19_ent_1026 278138936554 p19_ent_1027

private noncomputable def p19_ent_1029 : DagTree :=
  DagTree.entry 1110208769 206176290496 277096761346 [(5, .toTable 5)]

private noncomputable def p19_ent_1030 : DagTree :=
  DagTree.entry 1110208790 206176290505 277096761376 [(5, .toTable 6)]

private noncomputable def p19_sub_1031 : DagTree := DagTree.split p19_ent_1029 278206970115 p19_ent_1030

private noncomputable def p19_sub_1032 : DagTree := DagTree.split p19_sub_1028 278206969172 p19_sub_1031

private noncomputable def p19_ent_1033 : DagTree :=
  DagTree.entry 1110208769 206176355008 277096825858 [(5, .toTable 5)]

private noncomputable def p19_ent_1034 : DagTree :=
  DagTree.entry 1110208790 206176355017 277096825888 [(5, .toTable 6)]

private noncomputable def p19_sub_1035 : DagTree := DagTree.split p19_ent_1033 278207034627 p19_ent_1034

private noncomputable def p19_ent_1036 : DagTree :=
  DagTree.entry 1110716484 206175780867 277096759432 [(0, .toTable 0), (1, .toTable 3), (2, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_ent_1037 : DagTree :=
  DagTree.entry 1110716500 206175780875 277096759456 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 4), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_1038 : DagTree :=
  DagTree.entry 1110208769 206180483776 277100954626 [(5, .toTable 5)]

private noncomputable def p19_sub_1039 : DagTree := DagTree.split p19_ent_1037 278207475956 p19_ent_1038

private noncomputable def p19_sub_1040 : DagTree := DagTree.split p19_ent_1036 278207475916 p19_sub_1039

private noncomputable def p19_sub_1041 : DagTree := DagTree.split p19_sub_1035 278207034678 p19_sub_1040

private noncomputable def p19_sub_1042 : DagTree := DagTree.split p19_sub_1032 278206970166 p19_sub_1041

noncomputable def p19_chunk_1043 : DagTree := p19_sub_1042

noncomputable def p19_node_1044 : DagTree := DagTree.split p19_chunk_1025 278121992326 p19_chunk_1043

noncomputable def p19_node_1045 : DagTree := DagTree.split p19_node_1007 277897240652 p19_node_1044

noncomputable def p19_node_1046 : DagTree := DagTree.split p19_node_970 277872042234 p19_node_1045

private noncomputable def p19_ent_1047 : DagTree :=
  DagTree.entry 1114910788 206175780995 277100953864 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992817732, opp0 := 206175846531, next0 := 551978926344, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992817732, opp0 := 206175846531, next0 := 551978926344, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p19_ent_1048 : DagTree :=
  DagTree.entry 1114910804 206175781003 277100953888 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992817748, opp0 := 206175846539, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992817748, opp0 := 206175846539, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_sub_1049 : DagTree := DagTree.split p19_ent_1047 278215864652 p19_ent_1048

private noncomputable def p19_ent_1050 : DagTree :=
  DagTree.entry 1114910804 206175846411 277101019296 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992817748, opp0 := 206175846539, next0 := 551978926368, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992817748, opp0 := 206175846539, next0 := 551978926368, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_1051 : DagTree :=
  DagTree.entry 1125408776 206158958599 277094629456 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p19_sub_1052 : DagTree := DagTree.split p19_ent_1050 278215930100 p19_ent_1051

private noncomputable def p19_sub_1053 : DagTree := DagTree.split p19_sub_1049 278215864692 p19_sub_1052

private noncomputable def p19_ent_1054 : DagTree :=
  DagTree.entry 1125408840 206161055751 277096726672 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_ent_1055 : DagTree :=
  DagTree.entry 1129603144 206161055767 277100920992 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1196712008, opp0 := 206161088535, next0 := 277168062624, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1196712008, opp0 := 206161088535, next0 := 277168062624, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1056 : DagTree := DagTree.split p19_ent_1054 278222135512 p19_ent_1055

private noncomputable def p19_ent_1057 : DagTree :=
  DagTree.entry 1110728727 206247039176 277168029984 []

private noncomputable def p19_ent_1058 : DagTree :=
  DagTree.entry 1110729239 206247039432 277168030752 [(2, .toTable 4)]

private noncomputable def p19_sub_1059 : DagTree := DagTree.split p19_ent_1057 278278758711 p19_ent_1058

private noncomputable def p19_sub_1060 : DagTree := DagTree.split p19_sub_1056 278230524136 p19_sub_1059

private noncomputable def p19_sub_1061 : DagTree := DagTree.split p19_sub_1053 278220038232 p19_sub_1060

noncomputable def p19_chunk_1062 : DagTree := p19_sub_1061

private noncomputable def p19_ent_1063 : DagTree :=
  DagTree.entry 1127489560 206226067463 277163819104 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_ent_1064 : DagTree :=
  DagTree.entry 1127489624 206230261767 277168013472 [(4, .toTable 1)]

private noncomputable def p19_sub_1065 : DagTree := DagTree.split p19_ent_1063 278291308664 p19_ent_1064

private noncomputable def p19_ent_1066 : DagTree :=
  DagTree.entry 1131683864 206226067527 277168013472 [(4, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276009590808, opp0 := 208373551175, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276009590808, opp0 := 208373551175, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550887497752, opp0 := 481103974471, next0 := 1101801734304, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550887497752, opp0 := 481103974471, next0 := 1101801734304, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1067 : DagTree :=
  DagTree.entry 1175745024 206177829312 277163836417 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p19_sub_1068 : DagTree := DagTree.split p19_ent_1066 278299697336 p19_ent_1067

private noncomputable def p19_sub_1069 : DagTree := DagTree.split p19_sub_1065 278295503096 p19_sub_1068

private noncomputable def p19_ent_1070 : DagTree :=
  DagTree.entry 1177818624 206175740352 277163821057 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276055725568, opp0 := 206179934656, next0 := 552045922305, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 276055725568, opp0 := 206179934656, next0 := 552045922305, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p19_ent_1071 : DagTree :=
  DagTree.entry 1177825364 206179975179 277168062624 [(4, .toTable 2)]

private noncomputable def p19_sub_1072 : DagTree := DagTree.split p19_ent_1070 278341639681 p19_ent_1071

private noncomputable def p19_ent_1073 : DagTree :=
  DagTree.entry 1180516434 206177349773 277168128288 []

private noncomputable def p19_ent_1074 : DagTree :=
  DagTree.entry 1110728789 206381256714 277302247584 []

private noncomputable def p19_ent_1075 : DagTree :=
  DagTree.entry 1127505944 206360285191 277298053216 [(2, .toTable 4)]

private noncomputable def p19_sub_1076 : DagTree := DagTree.split p19_ent_1074 278412976373 p19_ent_1075

private noncomputable def p19_sub_1077 : DagTree := DagTree.split p19_ent_1073 278348644722 p19_sub_1076

private noncomputable def p19_sub_1078 : DagTree := DagTree.split p19_sub_1072 278345887988 p19_sub_1077

private noncomputable def p19_sub_1079 : DagTree := DagTree.split p19_sub_1069 278339581441 p19_sub_1078

noncomputable def p19_chunk_1080 : DagTree := p19_sub_1079

noncomputable def p19_node_1081 : DagTree := DagTree.split p19_chunk_1062 278278759991 p19_chunk_1080

private noncomputable def p19_ent_1082 : DagTree :=
  DagTree.entry 1127505984 206360285313 277298053378 [(2, .toTable 1)]

private noncomputable def p19_ent_1083 : DagTree :=
  DagTree.entry 1127506240 206360318081 277298086402 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p19_sub_1084 : DagTree := DagTree.split p19_ent_1082 278425559362 p19_ent_1083

private noncomputable def p19_ent_1085 : DagTree :=
  DagTree.entry 1127506242 206360318593 277298086916 []

private noncomputable def p19_ent_1086 : DagTree :=
  DagTree.entry 1127506242 206360383617 277298151940 []

private noncomputable def p19_sub_1087 : DagTree := DagTree.split p19_ent_1085 278425593158 p19_ent_1086

private noncomputable def p19_sub_1088 : DagTree := DagTree.split p19_sub_1084 278425592642 p19_sub_1087

private noncomputable def p19_ent_1089 : DagTree :=
  DagTree.entry 1127489752 206364479495 277302231328 [(1, .toTable 4)]

private noncomputable def p19_ent_1090 : DagTree :=
  DagTree.entry 1127505984 206364479489 277302247554 [(2, .toTable 1)]

private noncomputable def p19_sub_1091 : DagTree := DagTree.split p19_ent_1089 278429721080 p19_ent_1090

private noncomputable def p19_ent_1092 : DagTree :=
  DagTree.entry 1127506112 206364512257 277302280450 [(4, .toTable 1)]

private noncomputable def p19_ent_1093 : DagTree :=
  DagTree.entry 1127506242 206364512385 277302280708 []

private noncomputable def p19_ent_1094 : DagTree :=
  DagTree.entry 1131683992 206360285255 277302231328 [(1, .toTable 2)]

private noncomputable def p19_sub_1095 : DagTree := DagTree.split p19_ent_1093 278429786950 p19_ent_1094

private noncomputable def p19_sub_1096 : DagTree := DagTree.split p19_ent_1092 278429786562 p19_sub_1095

private noncomputable def p19_sub_1097 : DagTree := DagTree.split p19_sub_1091 278429753538 p19_sub_1096

private noncomputable def p19_sub_1098 : DagTree := DagTree.split p19_sub_1088 278425658182 p19_sub_1097

noncomputable def p19_chunk_1099 : DagTree := p19_sub_1098

private noncomputable def p19_ent_1100 : DagTree :=
  DagTree.entry 1131700376 206360285511 277302247968 []

private noncomputable def p19_ent_1101 : DagTree :=
  DagTree.entry 1177835008 206309958080 277298055169 [(2, .toTable 5)]

private noncomputable def p19_sub_1102 : DagTree := DagTree.split p19_ent_1100 278433948344 p19_ent_1101

private noncomputable def p19_ent_1103 : DagTree :=
  DagTree.entry 1177890900 206314192907 277302345888 [(5, .toTable 5)]

private noncomputable def p19_ent_1104 : DagTree :=
  DagTree.entry 1244946967 206247072200 277302281248 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_sub_1105 : DagTree := DagTree.split p19_ent_1103 278480236788 p19_ent_1104

private noncomputable def p19_sub_1106 : DagTree := DagTree.split p19_sub_1102 278475890177 p19_sub_1105

private noncomputable def p19_ent_1107 : DagTree :=
  DagTree.entry 1245012503 206247073224 277302347808 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551000826391, opp0 := 481124980168, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 551000826391, opp0 := 481124980168, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1108 : DagTree :=
  DagTree.entry 1261707416 206230261831 277302231328 [(1, .toTable 4)]

private noncomputable def p19_sub_1109 : DagTree := DagTree.split p19_ent_1107 278547360311 p19_ent_1108

private noncomputable def p19_ent_1110 : DagTree :=
  DagTree.entry 1127506368 206632947713 277570716162 [(1, .toTable 0)]

private noncomputable def p19_ent_1111 : DagTree :=
  DagTree.entry 1127506370 206632948225 277570716676 []

private noncomputable def p19_ent_1112 : DagTree :=
  DagTree.entry 1131700288 206628720643 277570683012 [(2, .toTable 2)]

private noncomputable def p19_sub_1113 : DagTree := DagTree.split p19_ent_1111 278698223046 p19_ent_1112

private noncomputable def p19_sub_1114 : DagTree := DagTree.split p19_ent_1110 278698222530 p19_sub_1113

private noncomputable def p19_sub_1115 : DagTree := DagTree.split p19_sub_1109 278563938744 p19_sub_1114

private noncomputable def p19_sub_1116 : DagTree := DagTree.split p19_sub_1106 278547228215 p19_sub_1115

noncomputable def p19_chunk_1117 : DagTree := p19_sub_1116

noncomputable def p19_node_1118 : DagTree := DagTree.split p19_chunk_1099 278433915320 p19_chunk_1117

noncomputable def p19_node_1119 : DagTree := DagTree.split p19_node_1081 278425559160 p19_node_1118

private noncomputable def p19_ent_1120 : DagTree :=
  DagTree.entry 1131700288 206628720769 277570683138 [(2, .toTable 1)]

private noncomputable def p19_ent_1121 : DagTree :=
  DagTree.entry 1131700544 206628753537 277570716162 [(1, .toTable 0), (2, .toTable 0), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550887514432, opp0 := 481506660481, next0 := 1102204436994, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550887514432, opp0 := 481506660481, next0 := 1102204436994, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1122 : DagTree := DagTree.split p19_ent_1120 278702383426 p19_ent_1121

private noncomputable def p19_ent_1123 : DagTree :=
  DagTree.entry 1131700546 206628754049 277570716676 []

private noncomputable def p19_ent_1124 : DagTree :=
  DagTree.entry 1131700546 206628819073 277570781700 []

private noncomputable def p19_sub_1125 : DagTree := DagTree.split p19_ent_1123 278702417222 p19_ent_1124

private noncomputable def p19_sub_1126 : DagTree := DagTree.split p19_sub_1122 278702416706 p19_sub_1125

private noncomputable def p19_ent_1127 : DagTree :=
  DagTree.entry 1131765824 206628753411 277570781316 [(0, .toTable 0), (1, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550887579712, opp0 := 481506660355, next0 := 1102204502148, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 550887579712, opp0 := 481506660355, next0 := 1102204502148, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1128 : DagTree :=
  DagTree.entry 1131765832 206628753415 277570781328 [(0, .toTable 5), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550887579720, opp0 := 481506660359, next0 := 1102204502160, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 550887579720, opp0 := 481506660359, next0 := 1102204502160, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1129 : DagTree := DagTree.split p19_ent_1127 278702547140 p19_ent_1128

private noncomputable def p19_ent_1130 : DagTree :=
  DagTree.entry 1131765828 206628753539 277570781448 [(1, .toTable 0)]

private noncomputable def p19_ent_1131 : DagTree :=
  DagTree.entry 1131765836 206628753795 277570781712 [(0, .toTable 5), (1, .toTable 1), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550887579724, opp0 := 481506660739, next0 := 1102204502544, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 550887579724, opp0 := 481506660739, next0 := 1102204502544, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1132 : DagTree :=
  DagTree.entry 1131766860 206628754307 277570783248 [(0, .toTable 5)]

private noncomputable def p19_sub_1133 : DagTree := DagTree.split p19_ent_1131 278702547548 p19_ent_1132

private noncomputable def p19_sub_1134 : DagTree := DagTree.split p19_ent_1130 278702547276 p19_sub_1133

private noncomputable def p19_sub_1135 : DagTree := DagTree.split p19_sub_1129 278702547160 p19_sub_1134

private noncomputable def p19_sub_1136 : DagTree := DagTree.split p19_sub_1126 278702482246 p19_sub_1135

noncomputable def p19_chunk_1137 : DagTree := p19_sub_1136

private noncomputable def p19_ent_1138 : DagTree :=
  DagTree.entry 1245012503 206515507656 277570782240 [(1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551000826391, opp0 := 481393414600, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 551000826391, opp0 := 481393414600, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1139 : DagTree :=
  DagTree.entry 1249124494 206511280465 277570667040 [(1, .toTable 2), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p19_sub_1140 : DagTree := DagTree.split p19_ent_1138 278815794743 p19_ent_1139

private noncomputable def p19_ent_1141 : DagTree :=
  DagTree.entry 1249140878 206511280977 277570683936 [(2, .toTable 2)]

private noncomputable def p19_ent_1142 : DagTree :=
  DagTree.entry 1249206414 206511313745 277570782240 [(1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551005020302, opp0 := 481389220689, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 551005020302, opp0 := 481389220689, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_sub_1143 : DagTree := DagTree.split p19_ent_1141 278819824814 p19_ent_1142

private noncomputable def p19_sub_1144 : DagTree := DagTree.split p19_sub_1140 278819791534 p19_sub_1143

private noncomputable def p19_ent_1145 : DagTree :=
  DagTree.entry 1312035484 206448371011 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_ent_1146 : DagTree :=
  DagTree.entry 1312036484 206448369987 277570668552 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p19_sub_1147 : DagTree := DagTree.split p19_ent_1145 278882704060 p19_ent_1146

private noncomputable def p19_ent_1148 : DagTree :=
  DagTree.entry 1312036492 206448370003 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_ent_1149 : DagTree :=
  DagTree.entry 1312036500 206448369995 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_ent_1150 : DagTree :=
  DagTree.entry 1312036504 206448369991 277570668576 [(5, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p19_sub_1151 : DagTree := DagTree.split p19_ent_1149 278882705076 p19_ent_1150

private noncomputable def p19_sub_1152 : DagTree := DagTree.split p19_ent_1148 278882705068 p19_sub_1151

private noncomputable def p19_sub_1153 : DagTree := DagTree.split p19_sub_1147 278882705036 p19_sub_1152

private noncomputable def p19_sub_1154 : DagTree := DagTree.split p19_sub_1144 278819988654 p19_sub_1153

noncomputable def p19_chunk_1155 : DagTree := p19_sub_1154

noncomputable def p19_node_1156 : DagTree := DagTree.split p19_chunk_1137 278702550108 p19_chunk_1155

private noncomputable def p19_ent_1157 : DagTree :=
  DagTree.entry 1312043520 206448361920 277570667521 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276189950464, opp0 := 206448362944, next0 := 552448575489, footprint := 5, threats := ⟨12291, 1042, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 276189950464, opp0 := 206448362944, next0 := 552448575489, footprint := 122, threats := ⟨209430773952, 8254413, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toMirror 6)]

private noncomputable def p19_ent_1158 : DagTree :=
  DagTree.entry 1312051224 206448369671 277570682976 [(2, .toTable 2)]

private noncomputable def p19_sub_1159 : DagTree := DagTree.split p19_ent_1157 278882711041 p19_ent_1158

private noncomputable def p19_ent_1160 : DagTree :=
  DagTree.entry 1312051352 206448369735 277570683168 []

private noncomputable def p19_ent_1161 : DagTree :=
  DagTree.entry 1312116740 206448402435 277570781256 []

private noncomputable def p19_sub_1162 : DagTree := DagTree.split p19_ent_1160 278882734520 p19_ent_1161

private noncomputable def p19_sub_1163 : DagTree := DagTree.split p19_sub_1159 278882734200 p19_sub_1162

private noncomputable def p19_ent_1164 : DagTree :=
  DagTree.entry 1312116756 206448402443 277570781280 []

private noncomputable def p19_ent_1165 : DagTree :=
  DagTree.entry 1312116760 206448402439 277570781280 []

private noncomputable def p19_sub_1166 : DagTree := DagTree.split p19_ent_1164 278882898036 p19_ent_1165

private noncomputable def p19_ent_1167 : DagTree :=
  DagTree.entry 1316229272 206444175687 277570667040 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316245656, opp0 := 206444176199, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1316245656, opp0 := 206444176199, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p19_ent_1168 : DagTree :=
  DagTree.entry 1395925016 206360285191 277566472288 [(1, .toTable 1), (3, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_1169 : DagTree :=
  DagTree.entry 1395925144 206360285255 277566472480 []

private noncomputable def p19_sub_1170 : DagTree := DagTree.split p19_ent_1168 278962397304 p19_ent_1169

private noncomputable def p19_sub_1171 : DagTree := DagTree.split p19_ent_1167 278886896312 p19_sub_1170

private noncomputable def p19_sub_1172 : DagTree := DagTree.split p19_sub_1166 278882898040 p19_sub_1171

private noncomputable def p19_sub_1173 : DagTree := DagTree.split p19_sub_1163 278882897996 p19_sub_1172

noncomputable def p19_chunk_1174 : DagTree := p19_sub_1173

private noncomputable def p19_ent_1175 : DagTree :=
  DagTree.entry 1395925192 206360285207 277566472480 []

private noncomputable def p19_ent_1176 : DagTree :=
  DagTree.entry 1395941400 206360317959 277566521440 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p19_sub_1177 : DagTree := DagTree.split p19_ent_1175 278962397672 p19_ent_1176

private noncomputable def p19_ent_1178 : DagTree :=
  DagTree.entry 1395941464 206360383495 277566587040 []

private noncomputable def p19_ent_1179 : DagTree :=
  DagTree.entry 1395925208 206364479751 277570667040 []

private noncomputable def p19_sub_1180 : DagTree := DagTree.split p19_ent_1178 278962528504 p19_ent_1179

private noncomputable def p19_sub_1181 : DagTree := DagTree.split p19_sub_1177 278962462840 p19_sub_1180

private noncomputable def p19_ent_1182 : DagTree :=
  DagTree.entry 1395941400 206364479495 277570682976 [(2, .toTable 1)]

private noncomputable def p19_ent_1183 : DagTree :=
  DagTree.entry 1395941464 206364512263 277570715808 []

private noncomputable def p19_sub_1184 : DagTree := DagTree.split p19_ent_1182 278966624376 p19_ent_1183

private noncomputable def p19_ent_1185 : DagTree :=
  DagTree.entry 1415316630 206345077577 277570656288 [(5, .toTable 2), (6, .toTable 6)]

private noncomputable def p19_ent_1186 : DagTree :=
  DagTree.entry 1513382423 206247137736 277570782240 [(1, .toTable 5), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 551269196311, opp0 := 481125044680, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 551269196311, opp0 := 481125044680, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p19_ent_1187 : DagTree :=
  DagTree.entry 1530142872 206230262087 277570667040 []

private noncomputable def p19_sub_1188 : DagTree := DagTree.split p19_ent_1186 279084164663 p19_ent_1187

private noncomputable def p19_sub_1189 : DagTree := DagTree.split p19_ent_1185 278985972918 p19_sub_1188

private noncomputable def p19_sub_1190 : DagTree := DagTree.split p19_sub_1184 278966657272 p19_sub_1189

private noncomputable def p19_sub_1191 : DagTree := DagTree.split p19_sub_1181 278966592248 p19_sub_1190

noncomputable def p19_chunk_1192 : DagTree := p19_sub_1191

noncomputable def p19_node_1193 : DagTree := DagTree.split p19_chunk_1174 278962397624 p19_chunk_1192

noncomputable def p19_node_1194 : DagTree := DagTree.split p19_node_1156 278882705080 p19_node_1193

noncomputable def p19_node_1195 : DagTree := DagTree.split p19_node_1119 278702383300 p19_node_1194

noncomputable def p19_node_1196 : DagTree := DagTree.split p19_node_1046 278211163395 p19_node_1195

noncomputable def p19_node_1197 : DagTree := DagTree.split p19_node_897 277754465526 p19_node_1196

noncomputable def p19_node_1198 : DagTree := DagTree.split p19_node_598 277217633158 p19_node_1197

noncomputable def part_19 : DagTree := p19_node_1198

end LeanC4PL.Exports.B7x5Draw1
