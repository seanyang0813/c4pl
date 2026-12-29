import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p6_ent_0 : DagTree :=
  DagTree.entry 456392898 3288871681 73555526660 [(2, .toTable 2)]

private noncomputable def p6_ent_1 : DagTree :=
  DagTree.entry 456425666 3288888065 73555575812 [(1, .toTable 3)]

private noncomputable def p6_sub_2 : DagTree := DagTree.split p6_ent_0 74011919558 p6_ent_1

private noncomputable def p6_ent_3 : DagTree :=
  DagTree.entry 456392908 3293065475 73559720464 [(2, .toTable 2)]

private noncomputable def p6_ent_4 : DagTree :=
  DagTree.entry 456393420 3293065491 73559720992 []

private noncomputable def p6_sub_5 : DagTree := DagTree.split p6_ent_3 74016113372 p6_ent_4

private noncomputable def p6_sub_6 : DagTree := DagTree.split p6_sub_2 74012001478 p6_sub_5

private noncomputable def p6_ent_7 : DagTree :=
  DagTree.entry 456393428 3293065483 73559720992 []

private noncomputable def p6_ent_8 : DagTree :=
  DagTree.entry 456425676 3293081859 73559769616 []

private noncomputable def p6_sub_9 : DagTree := DagTree.split p6_ent_7 74016114420 p6_ent_8

private noncomputable def p6_ent_10 : DagTree :=
  DagTree.entry 456483342 3293091281 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046417934, opp0 := 7588058577, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9046417934, opp0 := 7588058577, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_11 : DagTree :=
  DagTree.entry 456484358 3293090265 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046418950, opp0 := 7588057561, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9046418950, opp0 := 7588057561, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_12 : DagTree := DagTree.split p6_ent_10 74016320046 p6_ent_11

private noncomputable def p6_sub_13 : DagTree := DagTree.split p6_sub_9 74016195292 p6_sub_12

private noncomputable def p6_sub_14 : DagTree := DagTree.split p6_sub_6 74016114412 p6_sub_13

noncomputable def p6_chunk_15 : DagTree := p6_sub_14

private noncomputable def p6_ent_16 : DagTree :=
  DagTree.entry 460619970 3288889089 73559771140 [(0, .toTable 2), (2, .toTable 6), (6, .toTable 0)]

private noncomputable def p6_ent_17 : DagTree :=
  DagTree.entry 460612110 3288962513 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9050546702, opp0 := 7583929809, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9050546702, opp0 := 7583929809, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_18 : DagTree := DagTree.split p6_ent_16 74020391110 p6_ent_17

private noncomputable def p6_ent_19 : DagTree :=
  DagTree.entry 460613126 3288961497 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9050547718, opp0 := 7583928793, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9050547718, opp0 := 7583928793, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_20 : DagTree :=
  DagTree.entry 460685506 3288889093 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p6_sub_21 : DagTree := DagTree.split p6_ent_19 74020449830 p6_ent_20

private noncomputable def p6_sub_22 : DagTree := DagTree.split p6_sub_18 74020448814 p6_sub_21

private noncomputable def p6_ent_23 : DagTree :=
  DagTree.entry 460685522 3288889101 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_24 : DagTree :=
  DagTree.entry 470560988 3278897923 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69190037724, opp0 := 3278898947, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 69190037724, opp0 := 3278898947, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 470562012, opp0 := 71998374659, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 470562012, opp0 := 71998374659, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_25 : DagTree := DagTree.split p6_ent_23 74020522226 p6_ent_24

private noncomputable def p6_ent_26 : DagTree :=
  DagTree.entry 1075077635 2150109632 73035449348 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 6), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p6_ent_27 : DagTree :=
  DagTree.entry 1075077643 2150109636 73035449360 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 6), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_28 : DagTree :=
  DagTree.entry 1075077639 2150110656 73035450376 [(0, .toTable 0)]

private noncomputable def p6_sub_29 : DagTree := DagTree.split p6_ent_27 74110527003 p6_ent_28

private noncomputable def p6_sub_30 : DagTree := DagTree.split p6_ent_26 74110526983 p6_sub_29

private noncomputable def p6_sub_31 : DagTree := DagTree.split p6_sub_25 74030281980 p6_sub_30

private noncomputable def p6_sub_32 : DagTree := DagTree.split p6_sub_22 74020522186 p6_sub_31

noncomputable def p6_chunk_33 : DagTree := p6_sub_32

noncomputable def p6_node_34 : DagTree := DagTree.split p6_chunk_15 74016321062 p6_chunk_33

private noncomputable def p6_ent_35 : DagTree :=
  DagTree.entry 1075077655 2150110664 73035450400 [(2, .toTable 6), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_36 : DagTree :=
  DagTree.entry 1075077659 2150110660 73035450400 [(2, .toTable 6), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_37 : DagTree := DagTree.split p6_ent_35 74110528055 p6_ent_36

private noncomputable def p6_ent_38 : DagTree :=
  DagTree.entry 1075078667 2150109652 73035450400 [(2, .toTable 6), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_39 : DagTree :=
  DagTree.entry 1075078677 2150109642 73035450400 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_40 : DagTree := DagTree.split p6_ent_38 74110529067 p6_ent_39

private noncomputable def p6_sub_41 : DagTree := DagTree.split p6_sub_37 74110528059 p6_sub_40

private noncomputable def p6_ent_42 : DagTree :=
  DagTree.entry 1075110405 2150109634 73035482120 [(2, .toTable 4)]

private noncomputable def p6_ent_43 : DagTree :=
  DagTree.entry 1075110413 2150110658 73035483152 [(2, .toTable 4)]

private noncomputable def p6_sub_44 : DagTree := DagTree.split p6_ent_42 74110592525 p6_ent_43

private noncomputable def p6_ent_45 : DagTree :=
  DagTree.entry 1075077639 2154303936 73039643656 [(0, .toTable 0)]

private noncomputable def p6_ent_46 : DagTree :=
  DagTree.entry 1075077655 2154303944 73039643680 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_47 : DagTree :=
  DagTree.entry 1075077659 2154303940 73039643680 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_48 : DagTree := DagTree.split p6_ent_46 74114721335 p6_ent_47

private noncomputable def p6_sub_49 : DagTree := DagTree.split p6_ent_45 74114721295 p6_sub_48

private noncomputable def p6_sub_50 : DagTree := DagTree.split p6_sub_44 74110593565 p6_sub_49

private noncomputable def p6_sub_51 : DagTree := DagTree.split p6_sub_41 74110529077 p6_sub_50

noncomputable def p6_chunk_52 : DagTree := p6_sub_51

private noncomputable def p6_ent_53 : DagTree :=
  DagTree.entry 1075110423 2154304968 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370077719, opp0 := 2154370504, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2622464, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5370077719, opp0 := 2154370504, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5632991, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_54 : DagTree :=
  DagTree.entry 1075110427 2154304964 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370077723, opp0 := 2154370500, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2622464, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5370077723, opp0 := 2154370500, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5632991, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_55 : DagTree := DagTree.split p6_ent_53 74114787895 p6_ent_54

private noncomputable def p6_ent_56 : DagTree :=
  DagTree.entry 1075111435 2154303956 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370078731, opp0 := 2154369492, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5370078731, opp0 := 2154369492, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_57 : DagTree :=
  DagTree.entry 1075111445 2154303946 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5370078741, opp0 := 2154369482, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5370078741, opp0 := 2154369482, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_58 : DagTree := DagTree.split p6_ent_56 74114788907 p6_ent_57

private noncomputable def p6_sub_59 : DagTree := DagTree.split p6_sub_55 74114787899 p6_sub_58

private noncomputable def p6_ent_60 : DagTree :=
  DagTree.entry 1079272981 2150142410 73039677472 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_ent_61 : DagTree :=
  DagTree.entry 1075077441 2166919296 73052258818 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_62 : DagTree := DagTree.split p6_ent_60 74118950453 p6_ent_61

private noncomputable def p6_ent_63 : DagTree :=
  DagTree.entry 1075077443 2166919808 73052259332 []

private noncomputable def p6_ent_64 : DagTree :=
  DagTree.entry 1075110403 2166886848 73052259332 []

private noncomputable def p6_ent_65 : DagTree :=
  DagTree.entry 1075110411 2166886852 73052259344 []

private noncomputable def p6_sub_66 : DagTree := DagTree.split p6_ent_64 74127369735 p6_ent_65

private noncomputable def p6_sub_67 : DagTree := DagTree.split p6_ent_63 74127336775 p6_sub_66

private noncomputable def p6_sub_68 : DagTree := DagTree.split p6_sub_62 74127336259 p6_sub_67

private noncomputable def p6_sub_69 : DagTree := DagTree.split p6_sub_59 74114788917 p6_sub_68

noncomputable def p6_chunk_70 : DagTree := p6_sub_69

noncomputable def p6_node_71 : DagTree := DagTree.split p6_chunk_52 74114721339 p6_chunk_70

noncomputable def p6_node_72 : DagTree := DagTree.split p6_node_34 74110528015 p6_node_71

private noncomputable def p6_ent_73 : DagTree :=
  DagTree.entry 1075110423 2166887880 73052260384 []

private noncomputable def p6_ent_74 : DagTree :=
  DagTree.entry 1075110427 2166887876 73052260384 []

private noncomputable def p6_sub_75 : DagTree := DagTree.split p6_ent_73 74127370807 p6_ent_74

private noncomputable def p6_ent_76 : DagTree :=
  DagTree.entry 1075111435 2166886868 73052260384 []

private noncomputable def p6_ent_77 : DagTree :=
  DagTree.entry 1075111445 2166886858 73052260384 []

private noncomputable def p6_sub_78 : DagTree := DagTree.split p6_ent_76 74127371819 p6_ent_77

private noncomputable def p6_sub_79 : DagTree := DagTree.split p6_sub_75 74127370811 p6_sub_78

private noncomputable def p6_ent_80 : DagTree :=
  DagTree.entry 1075077443 2166984832 73052324356 []

private noncomputable def p6_ent_81 : DagTree :=
  DagTree.entry 1075077443 2171113600 73056453124 []

private noncomputable def p6_sub_82 : DagTree := DagTree.split p6_ent_80 74127401799 p6_ent_81

private noncomputable def p6_ent_83 : DagTree :=
  DagTree.entry 1075110423 2171081160 73056453664 []

private noncomputable def p6_ent_84 : DagTree :=
  DagTree.entry 1075110427 2171081156 73056453664 []

private noncomputable def p6_sub_85 : DagTree := DagTree.split p6_ent_83 74131564087 p6_ent_84

private noncomputable def p6_sub_86 : DagTree := DagTree.split p6_sub_82 74131530567 p6_sub_85

private noncomputable def p6_sub_87 : DagTree := DagTree.split p6_sub_79 74127371829 p6_sub_86

noncomputable def p6_chunk_88 : DagTree := p6_sub_87

private noncomputable def p6_ent_89 : DagTree :=
  DagTree.entry 1091887621 2150175170 73052324872 []

private noncomputable def p6_ent_90 : DagTree :=
  DagTree.entry 1091887629 2150176194 73052325904 []

private noncomputable def p6_sub_91 : DagTree := DagTree.split p6_ent_89 74144212493 p6_ent_90

private noncomputable def p6_ent_92 : DagTree :=
  DagTree.entry 1079271872 2200473601 73090007554 []

private noncomputable def p6_ent_93 : DagTree :=
  DagTree.entry 1108607104 2164785216 73083654401 [(0, .toTable 4), (1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 12))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p6_sub_94 : DagTree := DagTree.split p6_ent_92 74169279426 p6_ent_93

private noncomputable def p6_sub_95 : DagTree := DagTree.split p6_sub_91 74144213533 p6_sub_94

private noncomputable def p6_ent_96 : DagTree :=
  DagTree.entry 1108636160 2166882752 73085780993 [(2, .toTable 4)]

private noncomputable def p6_ent_97 : DagTree :=
  DagTree.entry 1108631616 2166919168 73085812865 [(0, .toTable 4), (1, .toTable 4), (2, .toMirror 4), (3, .toMirror 4), (5, .toMirror 5), (6, .toMirror 4)]

private noncomputable def p6_sub_98 : DagTree := DagTree.split p6_ent_96 74194417153 p6_ent_97

private noncomputable def p6_ent_99 : DagTree :=
  DagTree.entry 1108627459 2171084864 73089974404 [(2, .toTable 4)]

private noncomputable def p6_ent_100 : DagTree :=
  DagTree.entry 1112830464 2166883776 73089976321 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_101 : DagTree :=
  DagTree.entry 1110704256 2231894080 73152860417 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 3)]

private noncomputable def p6_sub_102 : DagTree := DagTree.split p6_ent_100 74202806785 p6_ent_101

private noncomputable def p6_sub_103 : DagTree := DagTree.split p6_ent_99 74198601863 p6_sub_102

private noncomputable def p6_sub_104 : DagTree := DagTree.split p6_sub_98 74194444481 p6_sub_103

private noncomputable def p6_sub_105 : DagTree := DagTree.split p6_sub_95 74192261505 p6_sub_104

noncomputable def p6_chunk_106 : DagTree := p6_sub_105

noncomputable def p6_node_107 : DagTree := DagTree.split p6_chunk_88 74131564091 p6_chunk_106

private noncomputable def p6_ent_108 : DagTree :=
  DagTree.entry 1110708352 2231894081 73152864514 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 2231894337, next0 := 73157059074, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 2231894337, next0 := 73157059074, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 6526861377, next0 := 77452026114, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 6526861377, next0 := 77452026114, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110708608, opp0 := 70951370817, next0 := 141872341506, footprint := 40, threats := ⟨3222011904, 2392576, 8256, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1110708608, opp0 := 70951370817, next0 := 141872341506, footprint := 87, threats := ⟨206208774339, 5862879, 790659, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_109 : DagTree :=
  DagTree.entry 1110708352 2231894336 73152864769 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 2231894337, next0 := 73157059074, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 2231894337, next0 := 73157059074, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 6526861632, next0 := 77452026369, footprint := 65, threats := ⟨206158430211, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 6526861632, next0 := 77452026369, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110708353, opp0 := 70951371072, next0 := 141872341506, footprint := 40, threats := ⟨3222011904, 2359296, 8256, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1110708353, opp0 := 70951371072, next0 := 141872341506, footprint := 87, threats := ⟨206208774339, 5896159, 790659, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_110 : DagTree := DagTree.split p6_ent_108 74263572866 p6_ent_109

private noncomputable def p6_ent_111 : DagTree :=
  DagTree.entry 1110712448 2231898176 73152872705 [(0, .toTable 4), (1, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 2)]

private noncomputable def p6_ent_112 : DagTree :=
  DagTree.entry 1110724736 2231902273 73152889090 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_113 : DagTree := DagTree.split p6_ent_111 74263585153 p6_ent_112

private noncomputable def p6_sub_114 : DagTree := DagTree.split p6_sub_110 74263573121 p6_sub_113

private noncomputable def p6_ent_115 : DagTree :=
  DagTree.entry 1110724736 2231902528 73152889345 []

private noncomputable def p6_ent_116 : DagTree :=
  DagTree.entry 1110728832 2231898432 73152889345 []

private noncomputable def p6_sub_117 : DagTree := DagTree.split p6_ent_115 74263614081 p6_ent_116

private noncomputable def p6_ent_118 : DagTree :=
  DagTree.entry 1110708352 2236088384 73157058817 [(0, .toTable 2), (1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p6_ent_119 : DagTree :=
  DagTree.entry 1110708231 2236096704 73157067016 [(0, .toTable 2)]

private noncomputable def p6_ent_120 : DagTree :=
  DagTree.entry 1110716544 2236088385 73157067010 [(0, .toTable 0), (1, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p6_sub_121 : DagTree := DagTree.split p6_ent_119 74267775247 p6_ent_120

private noncomputable def p6_sub_122 : DagTree := DagTree.split p6_ent_118 74267767169 p6_sub_121

private noncomputable def p6_sub_123 : DagTree := DagTree.split p6_sub_117 74263618177 p6_sub_122

private noncomputable def p6_sub_124 : DagTree := DagTree.split p6_sub_114 74263613826 p6_sub_123

noncomputable def p6_chunk_125 : DagTree := p6_sub_124

private noncomputable def p6_ent_126 : DagTree :=
  DagTree.entry 1110716548 2236088387 73157067016 [(0, .toTable 2), (1, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_ent_127 : DagTree :=
  DagTree.entry 1110717060 2236088643 73157067784 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p6_sub_128 : DagTree := DagTree.split p6_ent_126 74267783564 p6_ent_127

private noncomputable def p6_ent_129 : DagTree :=
  DagTree.entry 1110724615 2236096712 73157083408 []

private noncomputable def p6_ent_130 : DagTree :=
  DagTree.entry 1110724736 2236096576 73157083393 []

private noncomputable def p6_sub_131 : DagTree := DagTree.split p6_ent_129 74267808023 p6_ent_130

private noncomputable def p6_sub_132 : DagTree := DagTree.split p6_sub_128 74267784844 p6_sub_131

private noncomputable def p6_ent_133 : DagTree :=
  DagTree.entry 1110728832 2236092480 73157083393 []

private noncomputable def p6_ent_134 : DagTree :=
  DagTree.entry 1110732932 2236088395 73157083408 []

private noncomputable def p6_sub_135 : DagTree := DagTree.split p6_ent_133 74267812225 p6_ent_134

private noncomputable def p6_ent_136 : DagTree :=
  DagTree.entry 1110724614 2236129281 73157115976 [(0, .toTable 5), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 2236129345, next0 := 77452083336, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 2236129345, next0 := 77452083336, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 2236194817, next0 := 77452148808, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 2236194817, next0 := 77452148808, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 70955606017, next0 := 146171560008, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5405691910, opp0 := 70955606017, next0 := 146171560008, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_137 : DagTree :=
  DagTree.entry 1142686870 2199913289 73152862240 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 2204107593, next0 := 77452023840, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 2204107593, next0 := 77452023840, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 70919390025, next0 := 146167306272, footprint := 12, threats := ⟨798720, 565833, 64, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 5437654166, opp0 := 70919390025, next0 := 146167306272, footprint := 115, threats := ⟨209429987523, 7689622, 798851, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_138 : DagTree :=
  DagTree.entry 1146380352 2200473600 73157116033 []

private noncomputable def p6_sub_139 : DagTree := DagTree.split p6_ent_137 74295549110 p6_ent_138

private noncomputable def p6_sub_140 : DagTree := DagTree.split p6_ent_136 74267840590 p6_sub_139

private noncomputable def p6_sub_141 : DagTree := DagTree.split p6_sub_135 74267816340 p6_sub_140

private noncomputable def p6_sub_142 : DagTree := DagTree.split p6_sub_132 74267808129 p6_sub_141

noncomputable def p6_chunk_143 : DagTree := p6_sub_142

noncomputable def p6_node_144 : DagTree := DagTree.split p6_chunk_125 74267783554 p6_chunk_143

noncomputable def p6_node_145 : DagTree := DagTree.split p6_node_107 74263564673 p6_node_144

noncomputable def p6_node_146 : DagTree := DagTree.split p6_node_72 74127369755 p6_node_145

private noncomputable def p6_ent_147 : DagTree :=
  DagTree.entry 1175715968 2164785217 73150763266 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toTable 4), (6, .toExpr 2 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p6_ent_148 : DagTree :=
  DagTree.entry 1175715968 2164785472 73150763521 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (1, .toTable 4), (2, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (4, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (5, .toTable 4), (6, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p6_sub_149 : DagTree := DagTree.split p6_ent_147 74326479234 p6_ent_148

private noncomputable def p6_ent_150 : DagTree :=
  DagTree.entry 1175715968 2166882368 73152860417 [(0, .toTable 2), (1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toMirror 5), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p6_ent_151 : DagTree :=
  DagTree.entry 1175720064 2166882369 73152864514 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2166882625, next0 := 77447832066, footprint := 72, threats := ⟨206159216640, 2097152, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2166882625, next0 := 77447832066, footprint := 55, threats := ⟨3271569603, 6158303, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076673, next0 := 77452026114, footprint := 66, threats := ⟨206158430400, 2097154, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076673, next0 := 77452026114, footprint := 61, threats := ⟨3272355843, 6158301, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toTable 4), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p6_sub_152 : DagTree := DagTree.split p6_ent_150 74328576385 p6_ent_151

private noncomputable def p6_sub_153 : DagTree := DagTree.split p6_sub_149 74326479489 p6_sub_152

private noncomputable def p6_ent_154 : DagTree :=
  DagTree.entry 1175728640 2166882752 73152873473 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p6_ent_155 : DagTree :=
  DagTree.entry 1175736448 2166890561 73152889090 []

private noncomputable def p6_sub_156 : DagTree := DagTree.split p6_ent_154 74328602113 p6_ent_155

private noncomputable def p6_ent_157 : DagTree :=
  DagTree.entry 1175745024 2166882753 73152889858 []

private noncomputable def p6_ent_158 : DagTree :=
  DagTree.entry 1175745024 2166883776 73152890881 []

private noncomputable def p6_sub_159 : DagTree := DagTree.split p6_ent_157 74328634882 p6_ent_158

private noncomputable def p6_sub_160 : DagTree := DagTree.split p6_sub_156 74328625538 p6_sub_159

private noncomputable def p6_sub_161 : DagTree := DagTree.split p6_sub_153 74328584578 p6_sub_160

noncomputable def p6_chunk_162 : DagTree := p6_sub_161

private noncomputable def p6_ent_163 : DagTree :=
  DagTree.entry 1175740480 2166919169 73152921730 []

private noncomputable def p6_ent_164 : DagTree :=
  DagTree.entry 1175740480 2166919296 73152921857 []

private noncomputable def p6_sub_165 : DagTree := DagTree.split p6_ent_163 74328662210 p6_ent_164

private noncomputable def p6_ent_166 : DagTree :=
  DagTree.entry 1175745024 2166915520 73152922625 [(5, .toTable 4)]

private noncomputable def p6_ent_167 : DagTree :=
  DagTree.entry 1175720064 2171076672 73157058817 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076673, next0 := 77452026114, footprint := 66, threats := ⟨206158430400, 2097154, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076673, next0 := 77452026114, footprint := 61, threats := ⟨3272355843, 6158301, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076928, next0 := 77452026369, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 2171076928, next0 := 77452026369, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70890553408, next0 := 146171502849, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70890553408, next0 := 146171502849, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_168 : DagTree := DagTree.split p6_ent_166 74328667649 p6_ent_167

private noncomputable def p6_sub_169 : DagTree := DagTree.split p6_sub_165 74328662337 p6_sub_168

private noncomputable def p6_ent_170 : DagTree :=
  DagTree.entry 1175736448 2171084864 73157083393 []

private noncomputable def p6_ent_171 : DagTree :=
  DagTree.entry 1175745024 2171077056 73157084161 []

private noncomputable def p6_sub_172 : DagTree := DagTree.split p6_ent_170 74332819841 p6_ent_171

private noncomputable def p6_ent_173 : DagTree :=
  DagTree.entry 1175736323 2171117632 73157116036 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_ent_174 : DagTree :=
  DagTree.entry 1110708352 2366111808 73287082241 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toTable 4), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p6_ent_175 : DagTree :=
  DagTree.entry 1110724736 2366120000 73287106817 []

private noncomputable def p6_sub_176 : DagTree := DagTree.split p6_ent_174 74397790593 p6_ent_175

private noncomputable def p6_sub_177 : DagTree := DagTree.split p6_ent_173 74332852359 p6_sub_176

private noncomputable def p6_sub_178 : DagTree := DagTree.split p6_sub_172 74332829185 p6_sub_177

private noncomputable def p6_sub_179 : DagTree := DagTree.split p6_sub_169 74332778881 p6_sub_178

noncomputable def p6_chunk_180 : DagTree := p6_sub_179

noncomputable def p6_node_181 : DagTree := DagTree.split p6_chunk_162 74328635905 p6_chunk_180

private noncomputable def p6_ent_182 : DagTree :=
  DagTree.entry 1110728832 2366115904 73287106817 []

private noncomputable def p6_ent_183 : DagTree :=
  DagTree.entry 1110712405 2370310154 73291284640 [(1, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p6_sub_184 : DagTree := DagTree.split p6_ent_182 74397835649 p6_ent_183

private noncomputable def p6_ent_185 : DagTree :=
  DagTree.entry 1110716804 2370306115 73291285000 []

private noncomputable def p6_ent_186 : DagTree :=
  DagTree.entry 1110728789 2370310282 73291301152 []

private noncomputable def p6_sub_187 : DagTree := DagTree.split p6_ent_185 74402001804 p6_ent_186

private noncomputable def p6_sub_188 : DagTree := DagTree.split p6_sub_184 74401997045 p6_sub_187

private noncomputable def p6_ent_189 : DagTree :=
  DagTree.entry 1110732928 2370306113 73291301122 []

private noncomputable def p6_ent_190 : DagTree :=
  DagTree.entry 1142690966 2334131017 73287084064 [(2, .toTable 5)]

private noncomputable def p6_sub_191 : DagTree := DagTree.split p6_ent_189 74402034050 p6_ent_190

private noncomputable def p6_ent_192 : DagTree :=
  DagTree.entry 1146881174 2334131017 73291274272 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 2602566473, next0 := 77854677024, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 2602566473, next0 := 77854677024, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 71053607753, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5441848470, opp0 := 71053607753, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_193 : DagTree :=
  DagTree.entry 1175191680 2299527232 73284980993 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toMirror 5), (6, .toMirror 5)]

private noncomputable def p6_ent_194 : DagTree :=
  DagTree.entry 1175732225 2299015168 73285009474 []

private noncomputable def p6_sub_195 : DagTree := DagTree.split p6_ent_193 74460172673 p6_ent_194

private noncomputable def p6_sub_196 : DagTree := DagTree.split p6_ent_192 74438155446 p6_sub_195

private noncomputable def p6_sub_197 : DagTree := DagTree.split p6_sub_191 74429775030 p6_sub_196

private noncomputable def p6_sub_198 : DagTree := DagTree.split p6_sub_188 74402029941 p6_sub_197

noncomputable def p6_chunk_199 : DagTree := p6_sub_198

private noncomputable def p6_ent_200 : DagTree :=
  DagTree.entry 1175740992 2301104512 73287107585 []

private noncomputable def p6_ent_201 : DagTree :=
  DagTree.entry 1175745024 2301100480 73287107585 []

private noncomputable def p6_sub_202 : DagTree := DagTree.split p6_ent_200 74462848577 p6_ent_201

private noncomputable def p6_ent_203 : DagTree :=
  DagTree.entry 1244930176 2231898177 73287090434 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toMirror 5), (6, .toTable 2)]

private noncomputable def p6_ent_204 : DagTree :=
  DagTree.entry 1244946560 2231898179 73287106820 []

private noncomputable def p6_sub_205 : DagTree := DagTree.split p6_ent_203 74532020610 p6_ent_204

private noncomputable def p6_sub_206 : DagTree := DagTree.split p6_sub_202 74462852609 p6_sub_205

private noncomputable def p6_ent_207 : DagTree :=
  DagTree.entry 1244946560 2231898433 73287107074 []

private noncomputable def p6_ent_208 : DagTree :=
  DagTree.entry 1244934272 2236088641 73291284994 [(0, .toTable 1), (1, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_209 : DagTree := DagTree.split p6_ent_207 74532053634 p6_ent_208

private noncomputable def p6_ent_210 : DagTree :=
  DagTree.entry 1244934784 2236088643 73291285508 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p6_ent_211 : DagTree :=
  DagTree.entry 1244934792 2236088647 73291285520 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p6_ent_212 : DagTree :=
  DagTree.entry 1244946560 2236092481 73291301122 []

private noncomputable def p6_sub_213 : DagTree := DagTree.split p6_ent_211 74536220312 p6_ent_212

private noncomputable def p6_sub_214 : DagTree := DagTree.split p6_ent_210 74536220292 p6_sub_213

private noncomputable def p6_sub_215 : DagTree := DagTree.split p6_sub_209 74536219266 p6_sub_214

private noncomputable def p6_sub_216 : DagTree := DagTree.split p6_sub_206 74532053380 p6_sub_215

noncomputable def p6_chunk_217 : DagTree := p6_sub_216

noncomputable def p6_node_218 : DagTree := DagTree.split p6_chunk_199 74460741699 p6_chunk_217

noncomputable def p6_node_219 : DagTree := DagTree.split p6_node_181 74397831553 p6_node_218

private noncomputable def p6_ent_220 : DagTree :=
  DagTree.entry 1244950656 2236089153 73291301890 []

private noncomputable def p6_ent_221 : DagTree :=
  DagTree.entry 1309933696 2164785984 73284981761 [(4, .toTable 3)]

private noncomputable def p6_sub_222 : DagTree := DagTree.split p6_ent_220 74536252546 p6_ent_221

private noncomputable def p6_ent_223 : DagTree :=
  DagTree.entry 1309933696 2166882624 73287078401 [(4, .toTable 3)]

private noncomputable def p6_ent_224 : DagTree :=
  DagTree.entry 1110728789 2638745610 73559736480 []

private noncomputable def p6_sub_225 : DagTree := DagTree.split p6_ent_223 74597012097 p6_ent_224

private noncomputable def p6_sub_226 : DagTree := DagTree.split p6_sub_222 74594915457 p6_sub_225

private noncomputable def p6_ent_227 : DagTree :=
  DagTree.entry 1244930432 2500333633 73555526146 [(0, .toTable 0), (1, .toTable 2), (3, .toTable 0), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p6_ent_228 : DagTree :=
  DagTree.entry 1244930436 2500333635 73555526152 []

private noncomputable def p6_sub_229 : DagTree := DagTree.split p6_ent_227 74800456578 p6_ent_228

private noncomputable def p6_ent_230 : DagTree :=
  DagTree.entry 1244946816 2500334145 73555543042 [(2, .toTable 0)]

private noncomputable def p6_ent_231 : DagTree :=
  DagTree.entry 1244946818 2500366913 73555575812 []

private noncomputable def p6_ent_232 : DagTree :=
  DagTree.entry 1244930434 2504527937 73559720452 [(1, .toTable 2), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244946818, opp0 := 71224004673, next0 := 142279213572, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1244946818, opp0 := 71224004673, next0 := 142279213572, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_233 : DagTree := DagTree.split p6_ent_231 74800522630 p6_ent_232

private noncomputable def p6_sub_234 : DagTree := DagTree.split p6_ent_230 74800489858 p6_sub_233

private noncomputable def p6_sub_235 : DagTree := DagTree.split p6_sub_229 74800456588 p6_sub_234

private noncomputable def p6_sub_236 : DagTree := DagTree.split p6_sub_226 74670465269 p6_sub_235

noncomputable def p6_chunk_237 : DagTree := p6_sub_236

private noncomputable def p6_ent_238 : DagTree :=
  DagTree.entry 1244946818 2504528449 73559737348 []

private noncomputable def p6_ent_239 : DagTree :=
  DagTree.entry 1244950656 2504524097 73559736834 [(2, .toTable 0)]

private noncomputable def p6_sub_240 : DagTree := DagTree.split p6_ent_238 74804684166 p6_ent_239

private noncomputable def p6_ent_241 : DagTree :=
  DagTree.entry 1244946818 2504560705 73559769604 []

private noncomputable def p6_ent_242 : DagTree :=
  DagTree.entry 1244950658 2504556865 73559769604 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1245016194, opp0 := 2504556869, next0 := 73559835144, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1245016194, opp0 := 2504556869, next0 := 73559835144, footprint := 31, threats := ⟨51130563, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 2504622401, next0 := 73559835144, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 2504622401, next0 := 73559835144, footprint := 31, threats := ⟨51130563, 3995615, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 6799524161, next0 := 77854736904, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 6799524161, next0 := 77854736904, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 71224033601, next0 := 142279246344, footprint := 36, threats := ⟨3221237760, 65536, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1244950662, opp0 := 71224033601, next0 := 142279246344, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_243 : DagTree := DagTree.split p6_ent_241 74804716422 p6_ent_242

private noncomputable def p6_sub_244 : DagTree := DagTree.split p6_sub_240 74804687490 p6_sub_243

private noncomputable def p6_ent_245 : DagTree :=
  DagTree.entry 1309413633 2435842752 73555518466 [(0, .toTable 3), (1, .toTable 5), (2, .toTable 2), (3, .toTable 1), (6, .toTable 5)]

private noncomputable def p6_ent_246 : DagTree :=
  DagTree.entry 1309414656 2435842752 73555519489 [(0, .toTable 5), (2, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604381952, opp0 := 2440037056, next0 := 77854681089, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604381952, opp0 := 2440037056, next0 := 77854681089, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313608960, opp0 := 71155319488, next0 := 142279190529, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313608960, opp0 := 71155319488, next0 := 142279190529, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_247 : DagTree := DagTree.split p6_ent_245 74864932099 p6_ent_246

private noncomputable def p6_ent_248 : DagTree :=
  DagTree.entry 1309430017 2435850944 73555543042 [(0, .toTable 2), (1, .toTable 5), (2, .toTable 3), (3, .toTable 1), (6, .toTable 2)]

private noncomputable def p6_ent_249 : DagTree :=
  DagTree.entry 1309431040 2435850944 73555544065 [(0, .toTable 2), (2, .toTable 3), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604398336, opp0 := 2440045248, next0 := 77854705665, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604398336, opp0 := 2440045248, next0 := 77854705665, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313625344, opp0 := 71155327680, next0 := 142279215105, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313625344, opp0 := 71155327680, next0 := 142279215105, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_250 : DagTree :=
  DagTree.entry 1309462785 2435850946 73555575812 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_sub_251 : DagTree := DagTree.split p6_ent_249 74864975105 p6_ent_250

private noncomputable def p6_sub_252 : DagTree := DagTree.split p6_ent_248 74864973059 p6_sub_251

private noncomputable def p6_sub_253 : DagTree := DagTree.split p6_sub_247 74864934145 p6_sub_252

private noncomputable def p6_sub_254 : DagTree := DagTree.split p6_sub_244 74804720262 p6_sub_253

noncomputable def p6_chunk_255 : DagTree := p6_sub_254

noncomputable def p6_node_256 : DagTree := DagTree.split p6_chunk_237 74804650886 p6_chunk_255

private noncomputable def p6_ent_257 : DagTree :=
  DagTree.entry 1309463808 2435850945 73555576834 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313658112, opp0 := 2435916481, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1313658112, opp0 := 2435916481, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309529344, opp0 := 2440045249, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309529344, opp0 := 2440045249, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309529344, opp0 := 71155327681, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1309529344, opp0 := 71155327681, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_258 : DagTree :=
  DagTree.entry 1309933972 2435317835 73555513888 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314128276, opp0 := 2435321931, next0 := 73559712288, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1314128276, opp0 := 2435321931, next0 := 73559712288, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 2439512139, next0 := 73559712288, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 2439512139, next0 := 73559712288, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 6730285131, next0 := 77850485280, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 6730285131, next0 := 77850485280, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 71154794571, next0 := 142274994720, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1309938068, opp0 := 71154794571, next0 := 142274994720, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_259 : DagTree := DagTree.split p6_ent_257 74865040642 p6_ent_258

private noncomputable def p6_ent_260 : DagTree :=
  DagTree.entry 1309934996 2435318347 73555515424 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1314129300, opp0 := 2435322443, next0 := 73559713824, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1314129300, opp0 := 2435322443, next0 := 73559713824, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 2439512651, next0 := 73559713824, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 2439512651, next0 := 73559713824, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 6730285643, next0 := 77850486816, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 6730285643, next0 := 77850486816, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 71154795083, next0 := 142274996256, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1309939092, opp0 := 71154795083, next0 := 142274996256, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_261 : DagTree :=
  DagTree.entry 1309962248 2435317831 73555542160 []

private noncomputable def p6_sub_262 : DagTree := DagTree.split p6_ent_260 74865450420 p6_ent_261

private noncomputable def p6_sub_263 : DagTree := DagTree.split p6_sub_259 74865447860 p6_sub_262

private noncomputable def p6_ent_264 : DagTree :=
  DagTree.entry 1312030848 2433221440 73555514369 [(0, .toTable 3), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p6_ent_265 : DagTree :=
  DagTree.entry 1312051208 2433228823 73555542112 []

private noncomputable def p6_sub_266 : DagTree := DagTree.split p6_ent_264 74867545217 p6_ent_265

private noncomputable def p6_ent_267 : DagTree :=
  DagTree.entry 1312051336 2433228887 73555542304 []

private noncomputable def p6_ent_268 : DagTree :=
  DagTree.entry 1312051328 2433229123 73555542532 []

private noncomputable def p6_ent_269 : DagTree :=
  DagTree.entry 1312051336 2433229127 73555542544 []

private noncomputable def p6_sub_270 : DagTree := DagTree.split p6_ent_268 74867593860 p6_ent_269

private noncomputable def p6_sub_271 : DagTree := DagTree.split p6_ent_267 74867593640 p6_sub_270

private noncomputable def p6_sub_272 : DagTree := DagTree.split p6_sub_266 74867593320 p6_sub_271

private noncomputable def p6_sub_273 : DagTree := DagTree.split p6_sub_263 74865504408 p6_sub_272

noncomputable def p6_chunk_274 : DagTree := p6_sub_273

private noncomputable def p6_ent_275 : DagTree :=
  DagTree.entry 1309414657 2440037056 73559713794 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604381953, opp0 := 2440037058, next0 := 77854681092, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604381953, opp0 := 2440037058, next0 := 77854681092, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309414659, opp0 := 71159513792, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1309414659, opp0 := 71159513792, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_276 : DagTree :=
  DagTree.entry 1309413510 2440044609 73559720200 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440044865, next0 := 77854687752, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440044865, next0 := 77854687752, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440060993, next0 := 77854703880, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5604380806, opp0 := 2440060993, next0 := 77854703880, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413766, opp0 := 71159521345, next0 := 142279197192, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1309413766, opp0 := 71159521345, next0 := 142279197192, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_277 : DagTree := DagTree.split p6_ent_275 74869128451 p6_ent_276

private noncomputable def p6_ent_278 : DagTree :=
  DagTree.entry 1309413526 2440044617 73559720224 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440044873, next0 := 77854687776, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440044873, next0 := 77854687776, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440061001, next0 := 77854703904, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5604380822, opp0 := 2440061001, next0 := 77854703904, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413782, opp0 := 71159521353, next0 := 142279197216, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1309413782, opp0 := 71159521353, next0 := 142279197216, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_279 : DagTree :=
  DagTree.entry 1309413530 2440044613 73559720224 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309429914, opp0 := 2440044869, next0 := 73559736864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309429914, opp0 := 2440044869, next0 := 73559736864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413786, opp0 := 2440060997, next0 := 73559736864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309413786, opp0 := 2440060997, next0 := 73559736864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309413786, opp0 := 71159521349, next0 := 142279197216, footprint := 36, threats := ⟨3221237760, 65536, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1309413786, opp0 := 71159521349, next0 := 142279197216, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_280 : DagTree := DagTree.split p6_ent_278 74869133750 p6_ent_279

private noncomputable def p6_sub_281 : DagTree := DagTree.split p6_sub_277 74869133710 p6_sub_280

private noncomputable def p6_ent_282 : DagTree :=
  DagTree.entry 1309431041 2440045248 73559738370 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604398337, opp0 := 2440045250, next0 := 77854705668, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604398337, opp0 := 2440045250, next0 := 77854705668, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309431043, opp0 := 71159521984, next0 := 142279215108, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1309431043, opp0 := 71159521984, next0 := 142279215108, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_283 : DagTree :=
  DagTree.entry 1309429761 2440077312 73559769154 [(1, .toTable 0)]

private noncomputable def p6_sub_284 : DagTree := DagTree.split p6_ent_282 74869169411 p6_ent_283

private noncomputable def p6_ent_285 : DagTree :=
  DagTree.entry 1309429763 2440077376 73559769220 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604397059, opp0 := 2440142912, next0 := 77854802052, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604397059, opp0 := 2440142912, next0 := 77854802052, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309495299, opp0 := 71159554112, next0 := 142279311492, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1309495299, opp0 := 71159554112, next0 := 142279311492, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_286 : DagTree :=
  DagTree.entry 1309429771 2440077380 73559769232 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309495307, opp0 := 2440077396, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309495307, opp0 := 2440077396, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309429787, opp0 := 2440142916, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309429787, opp0 := 2440142916, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309429787, opp0 := 71159554116, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1309429787, opp0 := 71159554116, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_287 : DagTree :=
  DagTree.entry 1309429767 2440077504 73559769352 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_sub_288 : DagTree := DagTree.split p6_ent_286 74869199003 p6_ent_287

private noncomputable def p6_sub_289 : DagTree := DagTree.split p6_ent_285 74869198983 p6_sub_288

private noncomputable def p6_sub_290 : DagTree := DagTree.split p6_sub_284 74869198915 p6_sub_289

private noncomputable def p6_sub_291 : DagTree := DagTree.split p6_sub_281 74869133754 p6_sub_290

noncomputable def p6_chunk_292 : DagTree := p6_sub_291

noncomputable def p6_node_293 : DagTree := DagTree.split p6_chunk_274 74867593880 p6_chunk_292

noncomputable def p6_node_294 : DagTree := DagTree.split p6_node_256 74865038597 p6_node_293

noncomputable def p6_node_295 : DagTree := DagTree.split p6_node_219 74536247682 p6_node_294

noncomputable def p6_node_296 : DagTree := DagTree.split p6_node_146 74303496385 p6_node_295

private noncomputable def p6_ent_297 : DagTree :=
  DagTree.entry 1309446294 2440061001 73559769376 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309511830, opp0 := 2440061257, next0 := 73559835168, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309511830, opp0 := 2440061257, next0 := 73559835168, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446550, opp0 := 2440126537, next0 := 73559835168, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309446550, opp0 := 2440126537, next0 := 73559835168, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309446550, opp0 := 71159537737, next0 := 142279246368, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1309446550, opp0 := 71159537737, next0 := 142279246368, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_298 : DagTree :=
  DagTree.entry 1309463809 2440045250 73559771140 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309529345, opp0 := 2440045254, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309529345, opp0 := 2440045254, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309463813, opp0 := 2440110786, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1309463813, opp0 := 2440110786, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309463813, opp0 := 71159521986, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 65544, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1309463813, opp0 := 71159521986, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 8189911, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_299 : DagTree := DagTree.split p6_ent_297 74869215670 p6_ent_298

private noncomputable def p6_ent_300 : DagTree :=
  DagTree.entry 1309496577 2440078016 73559836674 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5604463873, opp0 := 2440078018, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5604463873, opp0 := 2440078018, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309496579, opp0 := 71159554752, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1309496579, opp0 := 71159554752, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_301 : DagTree :=
  DagTree.entry 1312051208 2437423111 73559736400 []

private noncomputable def p6_sub_302 : DagTree := DagTree.split p6_ent_300 74869333251 p6_ent_301

private noncomputable def p6_sub_303 : DagTree := DagTree.split p6_sub_299 74869234949 p6_sub_302

private noncomputable def p6_ent_304 : DagTree :=
  DagTree.entry 1312051328 2437423171 73559736580 []

private noncomputable def p6_ent_305 : DagTree :=
  DagTree.entry 1312051336 2437423175 73559736592 []

private noncomputable def p6_sub_306 : DagTree := DagTree.split p6_ent_304 74871787908 p6_ent_305

private noncomputable def p6_ent_307 : DagTree :=
  DagTree.entry 1313607937 2435842754 73559712772 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608575233, opp0 := 2435843778, next0 := 77854681092, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608575233, opp0 := 2435843778, next0 := 77854681092, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313608961, opp0 := 71155319490, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313608961, opp0 := 71155319490, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_308 : DagTree :=
  DagTree.entry 1313624321 2435850946 73559737348 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313625345, opp0 := 71155327682, next0 := 142279215108, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313625345, opp0 := 71155327682, next0 := 142279215108, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_309 : DagTree := DagTree.split p6_ent_307 74873320709 p6_ent_308

private noncomputable def p6_sub_310 : DagTree := DagTree.split p6_sub_306 74871787928 p6_sub_309

private noncomputable def p6_sub_311 : DagTree := DagTree.split p6_sub_303 74871787608 p6_sub_310

noncomputable def p6_chunk_312 : DagTree := p6_sub_311

private noncomputable def p6_ent_313 : DagTree :=
  DagTree.entry 1313624321 2435883712 73559770114 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 1), (6, .toTable 5)]

private noncomputable def p6_ent_314 : DagTree :=
  DagTree.entry 1313625344 2435883712 73559771137 [(0, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608592640, opp0 := 2435949248, next0 := 77854803969, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608592640, opp0 := 2435949248, next0 := 77854803969, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313690880, opp0 := 71155360448, next0 := 142279313409, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313690880, opp0 := 71155360448, next0 := 142279313409, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_315 : DagTree := DagTree.split p6_ent_313 74873394435 p6_ent_314

private noncomputable def p6_ent_316 : DagTree :=
  DagTree.entry 1313625345 2435949248 73559836674 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608592641, opp0 := 2435949250, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608592641, opp0 := 2435949250, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313625347, opp0 := 71155425984, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313625347, opp0 := 71155425984, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_317 : DagTree :=
  DagTree.entry 1313690880 2435883713 73559836674 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5608658176, opp0 := 2435883715, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 5608658176, opp0 := 2435883715, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313690882, opp0 := 71155360449, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313690882, opp0 := 71155360449, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_318 : DagTree := DagTree.split p6_ent_316 74873462019 p6_ent_317

private noncomputable def p6_sub_319 : DagTree := DagTree.split p6_sub_315 74873396481 p6_sub_318

private noncomputable def p6_ent_320 : DagTree :=
  DagTree.entry 1314128000 2435318080 73559708161 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toMirror 5), (2, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_321 : DagTree :=
  DagTree.entry 1314148360 2435325959 73559736400 []

private noncomputable def p6_sub_322 : DagTree := DagTree.split p6_ent_320 74873836161 p6_ent_321

private noncomputable def p6_ent_323 : DagTree :=
  DagTree.entry 1316225152 2433221441 73559708674 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316229248, opp0 := 2433222465, next0 := 73559713794, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 1316229248, opp0 := 2433222465, next0 := 73559713794, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316226176, opp0 := 6728188737, next0 := 77854676994, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1316226176, opp0 := 6728188737, next0 := 77854676994, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316226176, opp0 := 71152698177, next0 := 142279186434, footprint := 36, threats := ⟨3221237760, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1316226176, opp0 := 71152698177, next0 := 142279186434, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_324 : DagTree :=
  DagTree.entry 1316294664 2433277959 73559834704 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611261960, opp0 := 2433277975, next0 := 77854802016, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611261960, opp0 := 2433277975, next0 := 77854802016, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p6_ent_325 : DagTree :=
  DagTree.entry 1316294784 2433278019 73559834884 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 5), (6, .toTable 0)]

private noncomputable def p6_sub_326 : DagTree := DagTree.split p6_ent_324 74876129368 p6_ent_325

private noncomputable def p6_sub_327 : DagTree := DagTree.split p6_ent_323 74875933826 p6_sub_326

private noncomputable def p6_sub_328 : DagTree := DagTree.split p6_sub_322 74873884760 p6_sub_327

private noncomputable def p6_sub_329 : DagTree := DagTree.split p6_sub_319 74873527554 p6_sub_328

noncomputable def p6_chunk_330 : DagTree := p6_sub_329

noncomputable def p6_node_331 : DagTree := DagTree.split p6_chunk_312 74873361669 p6_chunk_330

private noncomputable def p6_ent_332 : DagTree :=
  DagTree.entry 1316294792 2433278023 73559834896 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611262088, opp0 := 2433278039, next0 := 77854802208, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611262088, opp0 := 2433278039, next0 := 77854802208, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p6_ent_333 : DagTree :=
  DagTree.entry 1444176448 2305298816 73559737345 []

private noncomputable def p6_sub_334 : DagTree := DagTree.split p6_ent_332 74876129688 p6_ent_333

private noncomputable def p6_ent_335 : DagTree :=
  DagTree.entry 1444180480 2305294784 73559737345 []

private noncomputable def p6_ent_336 : DagTree :=
  DagTree.entry 2148294976 1074827393 73033384450 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_337 : DagTree := DagTree.split p6_ent_335 75003917825 p6_ent_336

private noncomputable def p6_sub_338 : DagTree := DagTree.split p6_sub_334 75003913793 p6_sub_337

private noncomputable def p6_ent_339 : DagTree :=
  DagTree.entry 2148295232 1074827648 73033384961 []

private noncomputable def p6_ent_340 : DagTree :=
  DagTree.entry 2148299008 1074823361 73033384450 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_341 : DagTree := DagTree.split p6_ent_339 75181680193 p6_ent_340

private noncomputable def p6_ent_342 : DagTree :=
  DagTree.entry 2148299264 1074823616 73033384961 []

private noncomputable def p6_ent_343 : DagTree :=
  DagTree.entry 2148794560 1074270209 73033326850 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (1, .toTable 3), (2, .toExpr 4 (C4Expr.staticThreat (.steady 25))), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 24)))]

private noncomputable def p6_ent_344 : DagTree :=
  DagTree.entry 2148794560 1074278400 73033335041 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 25))), (1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 2)]

private noncomputable def p6_sub_345 : DagTree := DagTree.split p6_ent_343 75182121410 p6_ent_344

private noncomputable def p6_sub_346 : DagTree := DagTree.split p6_ent_342 75181684225 p6_sub_345

private noncomputable def p6_sub_347 : DagTree := DagTree.split p6_sub_341 75181683458 p6_sub_346

private noncomputable def p6_sub_348 : DagTree := DagTree.split p6_sub_338 75181679426 p6_sub_347

noncomputable def p6_chunk_349 : DagTree := p6_sub_348

private noncomputable def p6_ent_350 : DagTree :=
  DagTree.entry 2148810944 1074278656 73033351681 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toMirror 5), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p6_ent_351 : DagTree :=
  DagTree.entry 2148820032 1074271104 73033353217 [(0, .toTable 0), (2, .toTable 3), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p6_sub_352 : DagTree := DagTree.split p6_ent_350 75182162625 p6_ent_351

private noncomputable def p6_ent_353 : DagTree :=
  DagTree.entry 2148820034 1074271105 73033353220 [(0, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p6_ent_354 : DagTree :=
  DagTree.entry 2148820042 1074271109 73033353232 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787338, opp0 := 1074271125, next0 := 77328320544, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787338, opp0 := 1074271125, next0 := 77328320544, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787338, opp0 := 69793747845, next0 := 146047797264, footprint := 17, threats := ⟨50331651, 2130440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6443787338, opp0 := 69793747845, next0 := 146047797264, footprint := 110, threats := ⟨209380454592, 6125015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_355 : DagTree := DagTree.split p6_ent_353 75182173254 p6_ent_354

private noncomputable def p6_sub_356 : DagTree := DagTree.split p6_sub_352 75182173249 p6_sub_355

private noncomputable def p6_ent_357 : DagTree :=
  DagTree.entry 2148819520 1074303360 73033384961 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (3, .toTable 3), (4, .toExpr 0 (C4Expr.staticThreat (.steady 24))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 24)))]

private noncomputable def p6_ent_358 : DagTree :=
  DagTree.entry 2148827328 1074294784 73033384193 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p6_sub_359 : DagTree := DagTree.split p6_ent_357 75182204481 p6_ent_358

private noncomputable def p6_ent_360 : DagTree :=
  DagTree.entry 2148885570 1074303873 73033451524 [(0, .toTable 3), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p6_ent_361 : DagTree :=
  DagTree.entry 2148794560 1076367360 73035424001 [(0, .toTable 1), (1, .toMirror 5), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_ent_362 : DagTree :=
  DagTree.entry 2148794816 1076367361 73035424258 [(1, .toTable 5)]

private noncomputable def p6_sub_363 : DagTree := DagTree.split p6_ent_361 75184218561 p6_ent_362

private noncomputable def p6_sub_364 : DagTree := DagTree.split p6_ent_360 75182337094 p6_sub_363

private noncomputable def p6_sub_365 : DagTree := DagTree.split p6_sub_359 75182211521 p6_sub_364

private noncomputable def p6_sub_366 : DagTree := DagTree.split p6_sub_356 75182173274 p6_sub_365

noncomputable def p6_chunk_367 : DagTree := p6_sub_366

noncomputable def p6_node_368 : DagTree := DagTree.split p6_chunk_349 75182129601 p6_chunk_367

noncomputable def p6_node_369 : DagTree := DagTree.split p6_node_331 74876129668 p6_node_368

private noncomputable def p6_ent_370 : DagTree :=
  DagTree.entry 2148794816 1076375552 73035432449 [(1, .toTable 2)]

private noncomputable def p6_ent_371 : DagTree :=
  DagTree.entry 2148811200 1076376064 73035449345 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_sub_372 : DagTree := DagTree.split p6_ent_370 75184227265 p6_ent_371

private noncomputable def p6_ent_373 : DagTree :=
  DagTree.entry 2148820033 1076368256 73035450370 [(0, .toTable 2), (2, .toTable 5), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p6_ent_374 : DagTree :=
  DagTree.entry 2148820038 1076368257 73035450376 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p6_sub_375 : DagTree := DagTree.split p6_ent_373 75184270403 p6_ent_374

private noncomputable def p6_sub_376 : DagTree := DagTree.split p6_sub_372 75184260545 p6_sub_375

private noncomputable def p6_ent_377 : DagTree :=
  DagTree.entry 2148820058 1076368261 73035450400 [(2, .toTable 3), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1080562565, next0 := 77334612000, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1080562565, next0 := 77334612000, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1093145477, next0 := 77347194912, footprint := 72, threats := ⟨206159216640, 266240, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1093145477, next0 := 77347194912, footprint := 55, threats := ⟨3271569603, 7989215, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 69795844997, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 69795844997, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_378 : DagTree :=
  DagTree.entry 2148811201 1076408832 73035482114 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_379 : DagTree := DagTree.split p6_ent_377 75184270458 p6_ent_378

private noncomputable def p6_ent_380 : DagTree :=
  DagTree.entry 2148819264 1076400256 73035481601 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p6_ent_381 : DagTree :=
  DagTree.entry 2148820046 1076401025 73035483152 [(0, .toTable 5)]

private noncomputable def p6_ent_382 : DagTree :=
  DagTree.entry 2148852801 1076368258 73035483140 [(2, .toTable 0)]

private noncomputable def p6_sub_383 : DagTree := DagTree.split p6_ent_381 75184303198 p6_ent_382

private noncomputable def p6_sub_384 : DagTree := DagTree.split p6_ent_380 75184300865 p6_sub_383

private noncomputable def p6_sub_385 : DagTree := DagTree.split p6_sub_379 75184293315 p6_sub_384

private noncomputable def p6_sub_386 : DagTree := DagTree.split p6_sub_376 75184270414 p6_sub_385

noncomputable def p6_chunk_387 : DagTree := p6_sub_386

private noncomputable def p6_ent_388 : DagTree :=
  DagTree.entry 2148852806 1076368265 73035483152 [(2, .toTable 0)]

private noncomputable def p6_ent_389 : DagTree :=
  DagTree.entry 2148852805 1076433794 73035548680 [(0, .toTable 0), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820101, opp0 := 1080628098, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443820101, opp0 := 1080628098, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047109, opp0 := 5371401090, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047109, opp0 := 5371401090, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047109, opp0 := 69795910530, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153047109, opp0 := 69795910530, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_390 : DagTree := DagTree.split p6_ent_388 75184335958 p6_ent_389

private noncomputable def p6_ent_391 : DagTree :=
  DagTree.entry 2148852821 1076433802 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820117, opp0 := 1080628106, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443820117, opp0 := 1080628106, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047125, opp0 := 5371401098, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047125, opp0 := 5371401098, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047125, opp0 := 69795910538, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153047125, opp0 := 69795910538, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_392 : DagTree :=
  DagTree.entry 2148852822 1076433801 73035548704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820118, opp0 := 1080628105, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443820118, opp0 := 1080628105, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 5371401097, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 5371401097, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 69795910537, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 69795910537, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_393 : DagTree := DagTree.split p6_ent_391 75184401525 p6_ent_392

private noncomputable def p6_sub_394 : DagTree := DagTree.split p6_sub_390 75184401485 p6_sub_393

private noncomputable def p6_ent_395 : DagTree :=
  DagTree.entry 2149318931 1075839692 73035420704 [(1, .toTable 3), (2, .toTable 3), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p6_ent_396 : DagTree :=
  DagTree.entry 2149327123 1075843788 73035432992 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toTable 5), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_sub_397 : DagTree := DagTree.split p6_ent_395 75184739635 p6_ent_396

private noncomputable def p6_ent_398 : DagTree :=
  DagTree.entry 2149359891 1075860172 73035482144 [(3, .toTable 5)]

private noncomputable def p6_ent_399 : DagTree :=
  DagTree.entry 2150891712 1074270465 73035424258 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 5369237761, next0 := 77334585858, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 5369237761, next0 := 77334585858, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 69793747201, next0 := 141759095298, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 69793747201, next0 := 141759095298, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_400 : DagTree :=
  DagTree.entry 2150900288 1074286976 73035449345 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p6_sub_401 : DagTree := DagTree.split p6_ent_399 75186315970 p6_ent_400

private noncomputable def p6_sub_402 : DagTree := DagTree.split p6_ent_398 75184842035 p6_sub_401

private noncomputable def p6_sub_403 : DagTree := DagTree.split p6_sub_397 75184760115 p6_sub_402

private noncomputable def p6_sub_404 : DagTree := DagTree.split p6_sub_394 75184401526 p6_sub_403

noncomputable def p6_chunk_405 : DagTree := p6_sub_404

noncomputable def p6_node_406 : DagTree := DagTree.split p6_chunk_387 75184335941 p6_chunk_405

private noncomputable def p6_ent_407 : DagTree :=
  DagTree.entry 2150908096 1074278657 73035448834 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 5369245953, next0 := 77334610434, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 5369245953, next0 := 77334610434, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 69793755393, next0 := 141759119874, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 69793755393, next0 := 141759119874, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_408 : DagTree :=
  DagTree.entry 2150908096 1074279168 73035449345 [(0, .toTable 3)]

private noncomputable def p6_sub_409 : DagTree := DagTree.split p6_ent_407 75186356930 p6_ent_408

private noncomputable def p6_ent_410 : DagTree :=
  DagTree.entry 2150908096 1074311424 73035481601 [(0, .toTable 3)]

private noncomputable def p6_ent_411 : DagTree :=
  DagTree.entry 2150917184 1074303872 73035483137 [(0, .toTable 3), (2, .toMirror 6), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 3)]

private noncomputable def p6_sub_412 : DagTree := DagTree.split p6_ent_410 75186389697 p6_ent_411

private noncomputable def p6_sub_413 : DagTree := DagTree.split p6_sub_409 75186357441 p6_sub_412

private noncomputable def p6_ent_414 : DagTree :=
  DagTree.entry 2150982722 1074303877 73035548680 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 1078498181, next0 := 73056520200, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 1078498181, next0 := 73056520200, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 5369271173, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 5369271173, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 69793780613, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 69793780613, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_415 : DagTree :=
  DagTree.entry 2148794816 1080561664 73039618561 [(1, .toTable 4)]

private noncomputable def p6_sub_416 : DagTree := DagTree.split p6_ent_414 75186531402 p6_ent_415

private noncomputable def p6_ent_417 : DagTree :=
  DagTree.entry 2148820035 1080562560 73039644676 [(0, .toTable 0), (2, .toTable 5), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p6_ent_418 : DagTree :=
  DagTree.entry 2148820043 1080562564 73039644688 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 1080562580, next0 := 77334612000, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 1080562580, next0 := 77334612000, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 1097339780, next0 := 77351389200, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 1097339780, next0 := 77351389200, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69800039300, next0 := 146054088720, footprint := 17, threats := ⟨50331651, 2130440, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69800039300, next0 := 146054088720, footprint := 110, threats := ⟨209380454592, 6125015, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_419 : DagTree :=
  DagTree.entry 2148820046 1080562561 73039644688 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787342, opp0 := 1080562577, next0 := 77334612000, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787342, opp0 := 1080562577, next0 := 77334612000, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_420 : DagTree := DagTree.split p6_ent_418 75188464731 p6_ent_419

private noncomputable def p6_sub_421 : DagTree := DagTree.split p6_ent_417 75188464711 p6_sub_420

private noncomputable def p6_sub_422 : DagTree := DagTree.split p6_sub_416 75188413377 p6_sub_421

private noncomputable def p6_sub_423 : DagTree := DagTree.split p6_sub_413 75186400321 p6_sub_422

noncomputable def p6_chunk_424 : DagTree := p6_sub_423

private noncomputable def p6_ent_425 : DagTree :=
  DagTree.entry 2150891714 1078464769 73039618564 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445859010, opp0 := 69797941505, next0 := 146054062596, footprint := 17, threats := ⟨50331651, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6445859010, opp0 := 69797941505, next0 := 146054062596, footprint := 110, threats := ⟨209380454592, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_426 : DagTree :=
  DagTree.entry 2150901312 1078481280 73039644673 [(0, .toTable 2), (2, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_427 : DagTree := DagTree.split p6_ent_425 75190510278 p6_ent_426

private noncomputable def p6_ent_428 : DagTree :=
  DagTree.entry 2150908098 1078472961 73039643140 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6445875394, opp0 := 69797949697, next0 := 146054087172, footprint := 17, threats := ⟨50331651, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6445875394, opp0 := 69797949697, next0 := 146054087172, footprint := 110, threats := ⟨209380454592, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_429 : DagTree :=
  DagTree.entry 2150934080 1078481281 73039677442 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_430 : DagTree := DagTree.split p6_ent_428 75190551238 p6_ent_429

private noncomputable def p6_sub_431 : DagTree := DagTree.split p6_sub_427 75190545985 p6_sub_430

private noncomputable def p6_ent_432 : DagTree :=
  DagTree.entry 2150966848 1078514048 73039742977 [(0, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p6_ent_433 : DagTree :=
  DagTree.entry 2150966850 1078514049 73039742980 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167744066, opp0 := 1078514053, next0 := 73056520200, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2167744066, opp0 := 1078514053, next0 := 73056520200, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 1095291265, next0 := 73056520200, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 1095291265, next0 := 73056520200, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 5373481345, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 5373481345, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 69797990785, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2150966854, opp0 := 69797990785, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_434 : DagTree := DagTree.split p6_ent_432 75190709825 p6_ent_433

private noncomputable def p6_ent_435 : DagTree :=
  DagTree.entry 2150982720 1078498176 73039742977 [(0, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p6_ent_436 : DagTree :=
  DagTree.entry 2150982722 1078498177 73039742980 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 1078498181, next0 := 73056520200, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2167759938, opp0 := 1078498181, next0 := 73056520200, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 1095275393, next0 := 73056520200, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 1095275393, next0 := 73056520200, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5373465473, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5373465473, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_437 : DagTree :=
  DagTree.entry 2152489281 1076990592 73039741954 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_438 : DagTree := DagTree.split p6_ent_436 75190725702 p6_ent_437

private noncomputable def p6_sub_439 : DagTree := DagTree.split p6_ent_435 75190725697 p6_sub_438

private noncomputable def p6_sub_440 : DagTree := DagTree.split p6_sub_434 75190709830 p6_sub_439

private noncomputable def p6_sub_441 : DagTree := DagTree.split p6_sub_431 75190611522 p6_sub_440

noncomputable def p6_chunk_442 : DagTree := p6_sub_441

noncomputable def p6_node_443 : DagTree := DagTree.split p6_chunk_424 75188464734 p6_chunk_442

noncomputable def p6_node_444 : DagTree := DagTree.split p6_node_406 75186349633 p6_node_443

noncomputable def p6_node_445 : DagTree := DagTree.split p6_node_369 75184219074 p6_node_444

private noncomputable def p6_ent_446 : DagTree :=
  DagTree.entry 2152554816 1076925057 73039741954 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_ent_447 : DagTree :=
  DagTree.entry 2153013824 1076400512 73039676417 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_sub_448 : DagTree := DagTree.split p6_ent_446 75192296770 p6_ent_447

private noncomputable def p6_ent_449 : DagTree :=
  DagTree.entry 2153014362 1076401029 73039677472 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981658, opp0 := 1076466565, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6447981658, opp0 := 1076466565, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_450 : DagTree :=
  DagTree.entry 2153513235 1075840716 73039616032 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_sub_451 : DagTree := DagTree.split p6_ent_449 75192691834 p6_ent_450

private noncomputable def p6_sub_452 : DagTree := DagTree.split p6_sub_448 75192690241 p6_sub_451

private noncomputable def p6_ent_453 : DagTree :=
  DagTree.entry 2153513235 1075843788 73039619104 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_ent_454 : DagTree :=
  DagTree.entry 2153514259 1075851980 73039628320 [(4, .toTable 4), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_sub_455 : DagTree := DagTree.split p6_ent_453 75193132339 p6_ent_454

private noncomputable def p6_ent_456 : DagTree :=
  DagTree.entry 2153594962 1075884173 73039741216 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (5, .toTable 5), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p6_ent_457 : DagTree :=
  DagTree.entry 2155086016 1074270467 73039618564 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 1091047683, next0 := 73056395784, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 1091047683, next0 := 73056395784, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 5369237763, next0 := 77334585864, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 5369237763, next0 := 77334585864, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 69793747203, next0 := 141759095304, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086020, opp0 := 69793747203, next0 := 141759095304, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_458 : DagTree := DagTree.split p6_ent_456 75193336178 p6_ent_457

private noncomputable def p6_sub_459 : DagTree := DagTree.split p6_sub_455 75193142579 p6_sub_458

private noncomputable def p6_sub_460 : DagTree := DagTree.split p6_sub_452 75193129267 p6_sub_459

noncomputable def p6_chunk_461 : DagTree := p6_sub_460

private noncomputable def p6_ent_462 : DagTree :=
  DagTree.entry 2155086024 1074270471 73039618576 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171863240, opp0 := 1074270487, next0 := 73056395808, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171863240, opp0 := 1074270487, next0 := 73056395808, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 1091047687, next0 := 73056395808, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 1091047687, next0 := 73056395808, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 5369237767, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 5369237767, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 69793747207, next0 := 141759095328, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155086040, opp0 := 69793747207, next0 := 141759095328, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_463 : DagTree :=
  DagTree.entry 2155086016 1074270977 73039619074 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171863232, opp0 := 1074272001, next0 := 73056397314, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171863232, opp0 := 1074272001, next0 := 73056397314, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155087040, opp0 := 5369238273, next0 := 77334587394, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155087040, opp0 := 5369238273, next0 := 77334587394, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155087040, opp0 := 69793747713, next0 := 141759096834, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155087040, opp0 := 69793747713, next0 := 141759096834, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_464 : DagTree := DagTree.split p6_ent_462 75194704600 p6_ent_463

private noncomputable def p6_ent_465 : DagTree :=
  DagTree.entry 2155094592 1074286977 73039643650 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171871808, opp0 := 1074288001, next0 := 73056421890, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171871808, opp0 := 1074288001, next0 := 73056421890, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 5369254273, next0 := 77334611970, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 5369254273, next0 := 77334611970, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 69793763713, next0 := 141759121410, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 69793763713, next0 := 141759121410, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_466 : DagTree :=
  DagTree.entry 2155094592 1074288000 73039644673 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171871808, opp0 := 1074288001, next0 := 73056421890, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171871808, opp0 := 1074288001, next0 := 73056421890, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 1091065216, next0 := 73056421890, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 1091065216, next0 := 73056421890, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5369255296, next0 := 77334611970, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5369255296, next0 := 77334611970, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69793764736, next0 := 141759121410, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69793764736, next0 := 141759121410, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_467 : DagTree := DagTree.split p6_ent_465 75194738242 p6_ent_466

private noncomputable def p6_sub_468 : DagTree := DagTree.split p6_sub_464 75194705090 p6_sub_467

private noncomputable def p6_ent_469 : DagTree :=
  DagTree.entry 2155102400 1074278659 73039643140 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 1091055875, next0 := 73056420360, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 1091055875, next0 := 73056420360, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 5369245955, next0 := 77334610440, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 5369245955, next0 := 77334610440, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 69793755395, next0 := 141759119880, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155102404, opp0 := 69793755395, next0 := 141759119880, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_470 : DagTree :=
  DagTree.entry 2155102408 1074278663 73039643152 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171879624, opp0 := 1074278679, next0 := 73056420384, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171879624, opp0 := 1074278679, next0 := 73056420384, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 1091055879, next0 := 73056420384, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 1091055879, next0 := 73056420384, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 5369245959, next0 := 77334610464, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 5369245959, next0 := 77334610464, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 69793755399, next0 := 141759119904, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155102424, opp0 := 69793755399, next0 := 141759119904, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_471 : DagTree := DagTree.split p6_ent_469 75194745540 p6_ent_470

private noncomputable def p6_ent_472 : DagTree :=
  DagTree.entry 2155102400 1074279169 73039643650 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 1074280193, next0 := 73056421890, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 1074280193, next0 := 73056421890, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155103424, opp0 := 5369246465, next0 := 77334611970, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155103424, opp0 := 5369246465, next0 := 77334611970, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155103424, opp0 := 69793755905, next0 := 141759121410, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155103424, opp0 := 69793755905, next0 := 141759121410, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_473 : DagTree :=
  DagTree.entry 2155094592 1074319744 73039676417 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_ent_474 : DagTree :=
  DagTree.entry 2155102400 1074311425 73039675906 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 1074376961, next0 := 73056518658, footprint := 96, threats := ⟨209379655680, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171879616, opp0 := 1074376961, next0 := 73056518658, footprint := 31, threats := ⟨51130563, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155167936, opp0 := 5369278721, next0 := 77334708738, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155167936, opp0 := 5369278721, next0 := 77334708738, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155167936, opp0 := 69793788161, next0 := 141759218178, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155167936, opp0 := 69793788161, next0 := 141759218178, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_475 : DagTree := DagTree.split p6_ent_473 75194771009 p6_ent_474

private noncomputable def p6_sub_476 : DagTree := DagTree.split p6_ent_472 75194746050 p6_sub_475

private noncomputable def p6_sub_477 : DagTree := DagTree.split p6_sub_471 75194745560 p6_sub_476

private noncomputable def p6_sub_478 : DagTree := DagTree.split p6_sub_468 75194739265 p6_sub_477

noncomputable def p6_chunk_479 : DagTree := p6_sub_478

noncomputable def p6_node_480 : DagTree := DagTree.split p6_chunk_461 75194704580 p6_chunk_479

private noncomputable def p6_ent_481 : DagTree :=
  DagTree.entry 2155111488 1074303873 73039677442 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171888704, opp0 := 1074369409, next0 := 73056520194, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171888704, opp0 := 1074369409, next0 := 73056520194, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5369271169, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5369271169, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 69793780609, next0 := 141759219714, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 69793780609, next0 := 141759219714, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_482 : DagTree :=
  DagTree.entry 2148328014 1093734801 73052324896 [(4, .toTable 1)]

private noncomputable def p6_sub_483 : DagTree := DagTree.split p6_ent_481 75194788930 p6_ent_482

private noncomputable def p6_ent_484 : DagTree :=
  DagTree.entry 2148852801 1093145472 73052260354 []

private noncomputable def p6_ent_485 : DagTree :=
  DagTree.entry 2148852806 1093145473 73052260360 []

private noncomputable def p6_sub_486 : DagTree := DagTree.split p6_ent_484 75201113155 p6_ent_485

private noncomputable def p6_sub_487 : DagTree := DagTree.split p6_sub_483 75200652910 p6_sub_486

private noncomputable def p6_ent_488 : DagTree :=
  DagTree.entry 2150924480 1091072000 73052258561 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (2, .toTable 4), (3, .toTable 4), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 2)]

private noncomputable def p6_ent_489 : DagTree :=
  DagTree.entry 2148852803 1097339776 73056454660 []

private noncomputable def p6_sub_490 : DagTree := DagTree.split p6_ent_488 75203183041 p6_ent_489

private noncomputable def p6_ent_491 : DagTree :=
  DagTree.entry 2149405850 1096852293 73056520224 [(4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2182960282, opp0 := 5391819589, next0 := 77385041952, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2182960282, opp0 := 5391819589, next0 := 77385041952, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p6_ent_492 : DagTree :=
  DagTree.entry 2153514259 1092621004 73056397344 [(2, .toTable 4), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2220623123, opp0 := 1126175436, next0 := 73157060640, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2220623123, opp0 := 1126175436, next0 := 73157060640, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p6_ent_493 : DagTree :=
  DagTree.entry 2155094082 1091063937 73056420100 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_494 : DagTree := DagTree.split p6_ent_492 75209911603 p6_ent_493

private noncomputable def p6_sub_495 : DagTree := DagTree.split p6_ent_491 75205926074 p6_sub_494

private noncomputable def p6_sub_496 : DagTree := DagTree.split p6_sub_490 75205307463 p6_sub_495

private noncomputable def p6_sub_497 : DagTree := DagTree.split p6_sub_487 75201113166 p6_sub_496

noncomputable def p6_chunk_498 : DagTree := p6_sub_497

private noncomputable def p6_ent_499 : DagTree :=
  DagTree.entry 2155094090 1091063941 73056420112 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_ent_500 : DagTree :=
  DagTree.entry 2155159618 1091096705 73056518404 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p6_sub_501 : DagTree := DagTree.split p6_ent_499 75211514202 p6_ent_500

private noncomputable def p6_ent_502 : DagTree :=
  DagTree.entry 2155159626 1091096709 73056518416 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_ent_503 : DagTree :=
  DagTree.entry 2165604544 1074295040 73050161665 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165604545, opp0 := 1074360576, next0 := 73050227202, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165604545, opp0 := 1074360576, next0 := 73050227202, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toMirror 5), (4, .toTable 4), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.staticThreat (.steady 25)))]

private noncomputable def p6_sub_504 : DagTree := DagTree.split p6_ent_502 75211678042 p6_ent_503

private noncomputable def p6_sub_505 : DagTree := DagTree.split p6_sub_501 75211678022 p6_sub_504

private noncomputable def p6_ent_506 : DagTree :=
  DagTree.entry 2165604544 1074360320 73050226945 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165604800, opp0 := 1074360321, next0 := 73050227202, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165604800, opp0 := 1074360321, next0 := 73050227202, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165604545, opp0 := 1074360576, next0 := 73050227202, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2165604545, opp0 := 1074360576, next0 := 73050227202, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 1), (6, .toExpr 0 (C4Expr.staticThreat (.steady 25)))]

private noncomputable def p6_ent_507 : DagTree :=
  DagTree.entry 2165596480 1076400768 73052259329 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p6_sub_508 : DagTree := DagTree.split p6_ent_506 75215831489 p6_ent_507

private noncomputable def p6_ent_509 : DagTree :=
  DagTree.entry 2165604544 1076391936 73052258561 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 17))), (1, .toMirror 5), (2, .toTable 4), (3, .toMirror 5), (4, .toMirror 5), (5, .toTable 1), (6, .toMirror 5)]

private noncomputable def p6_ent_510 : DagTree :=
  DagTree.entry 2165612609 1076449408 73052324098 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169806913, opp0 := 1076449664, next0 := 73056518658, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2169806913, opp0 := 1076449664, next0 := 73056518658, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (4, .toTable 5), (5, .toTable 3), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p6_ent_511 : DagTree :=
  DagTree.entry 2166112387 1075884108 73052258576 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p6_sub_512 : DagTree := DagTree.split p6_ent_510 75217936707 p6_ent_511

private noncomputable def p6_sub_513 : DagTree := DagTree.split p6_ent_509 75217863105 p6_sub_512

private noncomputable def p6_sub_514 : DagTree := DagTree.split p6_sub_508 75217855809 p6_sub_513

private noncomputable def p6_sub_515 : DagTree := DagTree.split p6_sub_505 75215766209 p6_sub_514

noncomputable def p6_chunk_516 : DagTree := p6_sub_515

noncomputable def p6_node_517 : DagTree := DagTree.split p6_chunk_498 75211514182 p6_chunk_516

noncomputable def p6_node_518 : DagTree := DagTree.split p6_node_480 75194778306 p6_node_517

private noncomputable def p6_ent_519 : DagTree :=
  DagTree.entry 2166117514 1075880789 73052260384 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 1075946325, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 1075946325, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 1080075093, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 1080075093, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 69795357525, next0 := 146066704416, footprint := 12, threats := ⟨798720, 5, 0, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 6461084810, opp0 := 69795357525, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 8255450, 798915, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_520 : DagTree :=
  DagTree.entry 2167743552 1074320256 73052325889 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 1074320257, next0 := 73056520194, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 1074320257, next0 := 73056520194, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toMirror 6), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 5369287552, next0 := 77351487489, footprint := 65, threats := ⟨206158430211, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 5369287552, next0 := 77351487489, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 69793796992, next0 := 141775996929, footprint := 33, threats := ⟨3221225475, 524288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2171937856, opp0 := 69793796992, next0 := 141775996929, footprint := 94, threats := ⟨206209560768, 7731167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_521 : DagTree := DagTree.split p6_ent_519 75218377898 p6_ent_520

private noncomputable def p6_ent_522 : DagTree :=
  DagTree.entry 2165572032 1080562176 73056396289 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p6_ent_523 : DagTree :=
  DagTree.entry 2166096147 1080033996 73056392224 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 6)]

private noncomputable def p6_sub_524 : DagTree := DagTree.split p6_ent_522 75221968321 p6_ent_523

private noncomputable def p6_sub_525 : DagTree := DagTree.split p6_sub_521 75220069441 p6_sub_524

private noncomputable def p6_ent_526 : DagTree :=
  DagTree.entry 2166097171 1080038092 73056397344 [(2, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p6_ent_527 : DagTree :=
  DagTree.entry 2170306626 1075884045 73056452752 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (2, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p6_sub_528 : DagTree := DagTree.split p6_ent_526 75222494515 p6_ent_527

private noncomputable def p6_ent_529 : DagTree :=
  DagTree.entry 2148329038 1127289233 73085880352 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443296334, opp0 := 1131483537, next0 := 77385041952, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6443296334, opp0 := 1131483537, next0 := 77385041952, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152523342, opp0 := 69846765969, next0 := 141809551392, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152523342, opp0 := 69846765969, next0 := 141809551392, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_530 : DagTree :=
  DagTree.entry 2150990016 1124626432 73085878529 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_ent_531 : DagTree :=
  DagTree.entry 2165612736 1109938432 73085813249 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p6_sub_532 : DagTree := DagTree.split p6_ent_530 75236868545 p6_ent_531

private noncomputable def p6_sub_533 : DagTree := DagTree.split p6_ent_529 75234209390 p6_sub_532

private noncomputable def p6_sub_534 : DagTree := DagTree.split p6_sub_528 75226759378 p6_sub_533

private noncomputable def p6_sub_535 : DagTree := DagTree.split p6_sub_525 75222488371 p6_sub_534

noncomputable def p6_chunk_536 : DagTree := p6_sub_535

private noncomputable def p6_ent_537 : DagTree :=
  DagTree.entry 2167701696 1107914752 73085878529 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (1, .toTable 0), (3, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p6_ent_538 : DagTree :=
  DagTree.entry 2167701697 1107915008 73085878786 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234810561, opp0 := 69827391744, next0 := 141872464386, footprint := 40, threats := ⟨3222011904, 2629632, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234810561, opp0 := 69827391744, next0 := 141872464386, footprint := 87, threats := ⟨206208774339, 5625823, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_539 : DagTree := DagTree.split p6_ent_537 75253580225 p6_ent_538

private noncomputable def p6_ent_540 : DagTree :=
  DagTree.entry 2167701701 1107915010 73085878792 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234810565, opp0 := 69827391746, next0 := 141872464392, footprint := 40, threats := ⟨3222011904, 2629632, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234810565, opp0 := 69827391746, next0 := 141872464392, footprint := 87, threats := ⟨206208774339, 5625823, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_541 : DagTree :=
  DagTree.entry 2165612992 1114132992 73090008065 [(0, .toTable 4), (1, .toTable 5), (2, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 4)]

private noncomputable def p6_sub_542 : DagTree := DagTree.split p6_ent_540 75253580493 p6_ent_541

private noncomputable def p6_sub_543 : DagTree := DagTree.split p6_sub_539 75253580483 p6_sub_542

private noncomputable def p6_ent_544 : DagTree :=
  DagTree.entry 2167701952 1112109056 73090073089 [(1, .toTable 4)]

private noncomputable def p6_ent_545 : DagTree :=
  DagTree.entry 2169806913 1109938560 73090007554 [(0, .toTable 2), (1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236915777, opp0 := 1110004096, next0 := 73157181954, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2236915777, opp0 := 1110004096, next0 := 73157181954, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872449, opp0 := 69829415296, next0 := 141809549826, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872449, opp0 := 69829415296, next0 := 141809549826, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_546 : DagTree := DagTree.split p6_ent_544 75257775041 p6_ent_545

private noncomputable def p6_ent_547 : DagTree :=
  DagTree.entry 2169807937 1109939072 73090009090 [(0, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236916801, opp0 := 1110004608, next0 := 73157183490, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2236916801, opp0 := 1110004608, next0 := 73157183490, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169873473, opp0 := 69829415808, next0 := 141809551362, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169873473, opp0 := 69829415808, next0 := 141809551362, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_548 : DagTree :=
  DagTree.entry 2169872449 1109938562 73090073092 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236981313, opp0 := 1109938566, next0 := 73157181960, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2236981313, opp0 := 1109938566, next0 := 73157181960, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169872453, opp0 := 69829415298, next0 := 141809549832, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169872453, opp0 := 69829415298, next0 := 141809549832, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_549 : DagTree :=
  DagTree.entry 2169873473 1109939074 73090074628 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236982337, opp0 := 1109939078, next0 := 73157183496, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2236982337, opp0 := 1109939078, next0 := 73157183496, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169873477, opp0 := 69829415810, next0 := 141809551368, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2169873477, opp0 := 69829415810, next0 := 141809551368, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_550 : DagTree := DagTree.split p6_ent_548 75259945541 p6_ent_549

private noncomputable def p6_sub_551 : DagTree := DagTree.split p6_ent_547 75259817027 p6_sub_550

private noncomputable def p6_sub_552 : DagTree := DagTree.split p6_sub_546 75259814467 p6_sub_551

private noncomputable def p6_sub_553 : DagTree := DagTree.split p6_sub_543 75255621057 p6_sub_552

noncomputable def p6_chunk_554 : DagTree := p6_sub_553

noncomputable def p6_node_555 : DagTree := DagTree.split p6_chunk_536 75251425985 p6_chunk_554

private noncomputable def p6_ent_556 : DagTree :=
  DagTree.entry 2184454720 1091064192 73085780993 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p6_ent_557 : DagTree :=
  DagTree.entry 2184478912 1091072001 73085812994 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 0), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p6_sub_558 : DagTree := DagTree.split p6_ent_556 75270235713 p6_ent_557

private noncomputable def p6_ent_559 : DagTree :=
  DagTree.entry 2184479424 1091072257 73085813762 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_560 : DagTree :=
  DagTree.entry 2184478912 1091137536 73085878529 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p6_sub_561 : DagTree := DagTree.split p6_ent_559 75270293186 p6_ent_560

private noncomputable def p6_sub_562 : DagTree := DagTree.split p6_sub_558 75270291906 p6_sub_561

private noncomputable def p6_ent_563 : DagTree :=
  DagTree.entry 2184478914 1091137537 73085878532 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p6_ent_564 : DagTree :=
  DagTree.entry 2184478922 1091137541 73085878544 [(0, .toTable 3), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 0)]

private noncomputable def p6_sub_565 : DagTree := DagTree.split p6_ent_563 75270357446 p6_ent_564

private noncomputable def p6_ent_566 : DagTree :=
  DagTree.entry 2184479424 1091137792 73085879297 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_567 : DagTree :=
  DagTree.entry 2184479426 1091137793 73085879300 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_568 : DagTree :=
  DagTree.entry 2184478912 1095266304 73090007297 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p6_sub_569 : DagTree := DagTree.split p6_ent_567 75270358726 p6_ent_568

private noncomputable def p6_sub_570 : DagTree := DagTree.split p6_ent_566 75270358721 p6_sub_569

private noncomputable def p6_sub_571 : DagTree := DagTree.split p6_sub_565 75270357466 p6_sub_570

private noncomputable def p6_sub_572 : DagTree := DagTree.split p6_sub_562 75270357441 p6_sub_571

noncomputable def p6_chunk_573 : DagTree := p6_sub_572

private noncomputable def p6_ent_574 : DagTree :=
  DagTree.entry 2184479424 1095266560 73090008065 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_575 : DagTree :=
  DagTree.entry 2184521280 1095291264 73090074625 []

private noncomputable def p6_sub_576 : DagTree := DagTree.split p6_ent_574 75274487489 p6_ent_575

private noncomputable def p6_ent_577 : DagTree :=
  DagTree.entry 2184537152 1095275392 73090074625 []

private noncomputable def p6_ent_578 : DagTree :=
  DagTree.entry 2187068691 1092629196 73089959968 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p6_sub_579 : DagTree := DagTree.split p6_ent_577 75274611777 p6_ent_578

private noncomputable def p6_sub_580 : DagTree := DagTree.split p6_sub_576 75274595905 p6_sub_579

private noncomputable def p6_ent_581 : DagTree :=
  DagTree.entry 2188673226 1091137557 73090072864 []

private noncomputable def p6_ent_582 : DagTree :=
  DagTree.entry 2199158976 1076457472 73085878529 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p6_sub_583 : DagTree := DagTree.split p6_ent_581 75278746090 p6_ent_582

private noncomputable def p6_ent_584 : DagTree :=
  DagTree.entry 2199158978 1076457473 73085878532 [(0, .toTable 1), (1, .toTable 4), (3, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_ent_585 : DagTree :=
  DagTree.entry 2199159234 1076457477 73085878792 []

private noncomputable def p6_ent_586 : DagTree :=
  DagTree.entry 2199159488 1076457728 73085879297 [(1, .toTable 4)]

private noncomputable def p6_sub_587 : DagTree := DagTree.split p6_ent_585 75285038026 p6_ent_586

private noncomputable def p6_sub_588 : DagTree := DagTree.split p6_ent_584 75285037510 p6_sub_587

private noncomputable def p6_sub_589 : DagTree := DagTree.split p6_sub_583 75285037505 p6_sub_588

private noncomputable def p6_sub_590 : DagTree := DagTree.split p6_sub_580 75277028659 p6_sub_589

noncomputable def p6_chunk_591 : DagTree := p6_sub_590

noncomputable def p6_node_592 : DagTree := DagTree.split p6_chunk_573 75274486209 p6_chunk_591

noncomputable def p6_node_593 : DagTree := DagTree.split p6_node_555 75259948101 p6_node_592

noncomputable def p6_node_594 : DagTree := DagTree.split p6_node_518 75218370963 p6_node_593

noncomputable def p6_node_595 : DagTree := DagTree.split p6_node_445 75192231235 p6_node_594

noncomputable def p6_node_596 : DagTree := DagTree.split p6_node_296 74869199119 p6_node_595

private noncomputable def p6_ent_597 : DagTree :=
  DagTree.entry 2199666819 1075884124 73085813024 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toTable 4), (5, .toTable 5)]

private noncomputable def p6_ent_598 : DagTree :=
  DagTree.entry 2199666819 1075949644 73085878544 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 82))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p6_sub_599 : DagTree := DagTree.split p6_ent_597 75285479843 p6_ent_598

private noncomputable def p6_ent_600 : DagTree :=
  DagTree.entry 2199158977 1080651776 73090072834 [(0, .toTable 0), (1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p6_ent_601 : DagTree :=
  DagTree.entry 2199158981 1080651778 73090072840 [(0, .toTable 0), (1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_sub_602 : DagTree := DagTree.split p6_ent_600 75289231811 p6_ent_601

private noncomputable def p6_sub_603 : DagTree := DagTree.split p6_sub_599 75285545363 p6_sub_602

private noncomputable def p6_ent_604 : DagTree :=
  DagTree.entry 2199158982 1080651777 73090072840 [(0, .toTable 0), (1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_ent_605 : DagTree :=
  DagTree.entry 2199158997 1080651786 73090072864 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_sub_606 : DagTree := DagTree.split p6_ent_604 75289231822 p6_ent_605

private noncomputable def p6_ent_607 : DagTree :=
  DagTree.entry 2199158998 1080651785 73090072864 [(1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p6_ent_608 : DagTree :=
  DagTree.entry 2199651603 1080046284 73089959968 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p6_sub_609 : DagTree := DagTree.split p6_ent_607 75289231862 p6_ent_608

private noncomputable def p6_sub_610 : DagTree := DagTree.split p6_sub_606 75289231861 p6_sub_609

private noncomputable def p6_sub_611 : DagTree := DagTree.split p6_sub_603 75289231821 p6_sub_610

noncomputable def p6_chunk_612 : DagTree := p6_sub_611

private noncomputable def p6_ent_613 : DagTree :=
  DagTree.entry 2199666819 1080078412 73090007312 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 82))), (4, .toTable 4), (5, .toTable 4)]

private noncomputable def p6_ent_614 : DagTree :=
  DagTree.entry 2201232448 1078481792 73089976321 [(2, .toTable 4)]

private noncomputable def p6_sub_615 : DagTree := DagTree.split p6_ent_613 75289674131 p6_ent_614

private noncomputable def p6_ent_616 : DagTree :=
  DagTree.entry 2203861058 1075884061 73090007200 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toTable 4), (5, .toTable 5)]

private noncomputable def p6_ent_617 : DagTree :=
  DagTree.entry 2203861058 1075949581 73090072720 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 66))), (4, .toTable 4), (5, .toTable 4)]

private noncomputable def p6_sub_618 : DagTree := DagTree.split p6_ent_616 75293868258 p6_ent_617

private noncomputable def p6_sub_619 : DagTree := DagTree.split p6_sub_615 75291208769 p6_sub_618

private noncomputable def p6_ent_620 : DagTree :=
  DagTree.entry 2167702213 1175023874 73152988168 []

private noncomputable def p6_ent_621 : DagTree :=
  DagTree.entry 2182369287 1160257608 73152888976 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 3), (6, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_622 : DagTree := DagTree.split p6_ent_620 75320690381 p6_ent_621

private noncomputable def p6_ent_623 : DagTree :=
  DagTree.entry 2186579971 1160273984 73157116036 [(0, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 1)]

private noncomputable def p6_ent_624 : DagTree :=
  DagTree.entry 2186580099 1160273988 73157116168 [(1, .toTable 1)]

private noncomputable def p6_ent_625 : DagTree :=
  DagTree.entry 2186580611 1160274244 73157116936 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_626 : DagTree := DagTree.split p6_ent_624 75343696267 p6_ent_625

private noncomputable def p6_sub_627 : DagTree := DagTree.split p6_ent_623 75343696007 p6_sub_626

private noncomputable def p6_sub_628 : DagTree := DagTree.split p6_sub_622 75335258263 p6_sub_627

private noncomputable def p6_sub_629 : DagTree := DagTree.split p6_sub_619 75293933778 p6_sub_628

noncomputable def p6_chunk_630 : DagTree := p6_sub_629

noncomputable def p6_node_631 : DagTree := DagTree.split p6_chunk_612 75289611571 p6_chunk_630

private noncomputable def p6_ent_632 : DagTree :=
  DagTree.entry 2186580099 1160339520 73157181700 [(1, .toTable 1)]

private noncomputable def p6_ent_633 : DagTree :=
  DagTree.entry 2186580611 1160339776 73157182468 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_634 : DagTree := DagTree.split p6_ent_632 75343761799 p6_ent_633

private noncomputable def p6_ent_635 : DagTree :=
  DagTree.entry 2188664858 1158254661 73157181600 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778599450, opp0 := 5453221957, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10778599450, opp0 := 5453221957, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p6_ent_636 : DagTree :=
  DagTree.entry 2199158977 1143566336 73152987394 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p6_sub_637 : DagTree := DagTree.split p6_ent_635 75345846458 p6_ent_636

private noncomputable def p6_sub_638 : DagTree := DagTree.split p6_sub_634 75343763079 p6_sub_637

private noncomputable def p6_ent_639 : DagTree :=
  DagTree.entry 2199158981 1143566338 73152987400 [(0, .toTable 0), (1, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p6_ent_640 : DagTree :=
  DagTree.entry 2199158997 1143566346 73152987424 [(1, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p6_sub_641 : DagTree := DagTree.split p6_ent_639 75352146381 p6_ent_640

private noncomputable def p6_ent_642 : DagTree :=
  DagTree.entry 2199159234 1143566337 73152987652 []

private noncomputable def p6_ent_643 : DagTree :=
  DagTree.entry 2199159489 1143566592 73152988162 [(1, .toTable 3)]

private noncomputable def p6_ent_644 : DagTree :=
  DagTree.entry 2199159233 1147760640 73157181954 []

private noncomputable def p6_sub_645 : DagTree := DagTree.split p6_ent_643 75352147651 p6_ent_644

private noncomputable def p6_sub_646 : DagTree := DagTree.split p6_ent_642 75352146886 p6_sub_645

private noncomputable def p6_sub_647 : DagTree := DagTree.split p6_sub_641 75352146421 p6_sub_646

private noncomputable def p6_sub_648 : DagTree := DagTree.split p6_sub_638 75352146371 p6_sub_647

noncomputable def p6_chunk_649 : DagTree := p6_sub_648

private noncomputable def p6_ent_650 : DagTree :=
  DagTree.entry 2199159237 1147760642 73157181960 []

private noncomputable def p6_ent_651 : DagTree :=
  DagTree.entry 2199159238 1147760641 73157181960 []

private noncomputable def p6_sub_652 : DagTree := DagTree.split p6_ent_650 75356341197 p6_ent_651

private noncomputable def p6_ent_653 : DagTree :=
  DagTree.entry 2199159253 1147760650 73157181984 []

private noncomputable def p6_ent_654 : DagTree :=
  DagTree.entry 2199159254 1147760649 73157181984 []

private noncomputable def p6_sub_655 : DagTree := DagTree.split p6_ent_653 75356341237 p6_ent_654

private noncomputable def p6_sub_656 : DagTree := DagTree.split p6_sub_652 75356341198 p6_sub_655

private noncomputable def p6_ent_657 : DagTree :=
  DagTree.entry 2203353285 1143566594 73157181960 [(0, .toTable 0), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p6_ent_658 : DagTree :=
  DagTree.entry 2203353301 1143566602 73157181984 [(4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_659 : DagTree := DagTree.split p6_ent_657 75360535245 p6_ent_658

private noncomputable def p6_ent_660 : DagTree :=
  DagTree.entry 2203353793 1143567616 73157183490 [(0, .toTable 4), (4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288385, opp0 := 5438534912, next0 := 86042085378, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793288385, opp0 := 5438534912, next0 := 86042085378, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p6_ent_661 : DagTree :=
  DagTree.entry 2222202946 1124618369 73157083396 []

private noncomputable def p6_ent_662 : DagTree :=
  DagTree.entry 2232713408 1107849472 73150824961 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 9))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2232713409, opp0 := 1107915008, next0 := 73150890498, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2232713409, opp0 := 1107915008, next0 := 73150890498, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toMirror 5), (4, .toExpr 0 (C4Expr.staticThreat (.steady 9))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 9)))]

private noncomputable def p6_sub_663 : DagTree := DagTree.split p6_ent_661 75379286342 p6_ent_662

private noncomputable def p6_sub_664 : DagTree := DagTree.split p6_ent_660 75360537283 p6_sub_663

private noncomputable def p6_sub_665 : DagTree := DagTree.split p6_sub_659 75360535285 p6_sub_664

private noncomputable def p6_sub_666 : DagTree := DagTree.split p6_sub_656 75356341238 p6_sub_665

noncomputable def p6_chunk_667 : DagTree := p6_sub_666

noncomputable def p6_node_668 : DagTree := DagTree.split p6_chunk_649 75356341187 p6_chunk_667

noncomputable def p6_node_669 : DagTree := DagTree.split p6_node_631 75343697547 p6_node_668

private noncomputable def p6_ent_670 : DagTree :=
  DagTree.entry 2232721600 1109938433 73152922114 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p6_ent_671 : DagTree :=
  DagTree.entry 2232721600 1109938944 73152922625 [(4, .toMirror 5)]

private noncomputable def p6_sub_672 : DagTree := DagTree.split p6_ent_670 75385643714 p6_ent_671

private noncomputable def p6_ent_673 : DagTree :=
  DagTree.entry 2232721600 1110003968 73152987649 [(4, .toMirror 5)]

private noncomputable def p6_ent_674 : DagTree :=
  DagTree.entry 2233221251 1109438540 73152921872 []

private noncomputable def p6_sub_675 : DagTree := DagTree.split p6_ent_673 75385709249 p6_ent_674

private noncomputable def p6_sub_676 : DagTree := DagTree.split p6_sub_672 75385644225 p6_sub_675

private noncomputable def p6_ent_677 : DagTree :=
  DagTree.entry 2234810565 1107915018 73152987664 [(6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2234810581, opp0 := 69827391754, next0 := 141872464416, footprint := 40, threats := ⟨3222011904, 2629632, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2234810581, opp0 := 69827391754, next0 := 141872464416, footprint := 87, threats := ⟨206208774339, 5625823, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_678 : DagTree :=
  DagTree.entry 2232680896 1114116608 73157059585 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527648192, opp0 := 1114116609, next0 := 77452026882, footprint := 66, threats := ⟨206158430400, 2097282, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 6527648192, opp0 := 1114116609, next0 := 77452026882, footprint := 61, threats := ⟨3272355843, 6158173, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6527648192, opp0 := 1114117632, next0 := 77452027905, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6527648192, opp0 := 1114117632, next0 := 77452027905, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_679 : DagTree := DagTree.split p6_ent_677 75387798229 p6_ent_678

private noncomputable def p6_ent_680 : DagTree :=
  DagTree.entry 2232721600 1114132736 73157116417 [(4, .toMirror 5)]

private noncomputable def p6_ent_681 : DagTree :=
  DagTree.entry 2232721856 1114132993 73157116930 [(4, .toTable 5)]

private noncomputable def p6_ent_682 : DagTree :=
  DagTree.entry 2232721856 1114198528 73157182465 [(4, .toTable 5)]

private noncomputable def p6_sub_683 : DagTree := DagTree.split p6_ent_681 75389838786 p6_ent_682

private noncomputable def p6_sub_684 : DagTree := DagTree.split p6_ent_680 75389838017 p6_sub_683

private noncomputable def p6_sub_685 : DagTree := DagTree.split p6_sub_679 75389740481 p6_sub_684

private noncomputable def p6_sub_686 : DagTree := DagTree.split p6_sub_676 75386143123 p6_sub_685

noncomputable def p6_chunk_687 : DagTree := p6_sub_686

private noncomputable def p6_ent_688 : DagTree :=
  DagTree.entry 2233205011 1113588428 73157055520 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2233209107, opp0 := 1113589452, next0 := 73157060640, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2233209107, opp0 := 1113589452, next0 := 73157060640, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528172307, opp0 := 1113592524, next0 := 77452026912, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 6528172307, opp0 := 1113592524, next0 := 77452026912, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528172307, opp0 := 69833065164, next0 := 146171499552, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6528172307, opp0 := 69833065164, next0 := 146171499552, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_689 : DagTree :=
  DagTree.entry 2233206035 1113592524 73157060640 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1247810252, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6528173331, opp0 := 1247810252, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 5408559820, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 5408559820, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 69833069260, next0 := 142010755104, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 69833069260, next0 := 142010755104, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_690 : DagTree := DagTree.split p6_ent_688 75390260531 p6_ent_689

private noncomputable def p6_ent_691 : DagTree :=
  DagTree.entry 2234810816 1112109568 73157182465 [(6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6529778112, opp0 := 69831586304, next0 := 146171626497, footprint := 3, threats := ⟨195, 146, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6529778112, opp0 := 69831586304, next0 := 146171626497, footprint := 124, threats := ⟨209430786048, 8255309, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_692 : DagTree :=
  DagTree.entry 2251563584 1091064193 73152889858 []

private noncomputable def p6_sub_693 : DagTree := DagTree.split p6_ent_691 75391993281 p6_ent_692

private noncomputable def p6_sub_694 : DagTree := DagTree.split p6_sub_690 75390266675 p6_sub_693

private noncomputable def p6_ent_695 : DagTree :=
  DagTree.entry 2251563584 1091065216 73152890881 []

private noncomputable def p6_ent_696 : DagTree :=
  DagTree.entry 2251563584 1091096960 73152922625 []

private noncomputable def p6_sub_697 : DagTree := DagTree.split p6_ent_695 75404454465 p6_ent_696

private noncomputable def p6_ent_698 : DagTree :=
  DagTree.entry 2251587776 1091072003 73152921860 []

private noncomputable def p6_ent_699 : DagTree :=
  DagTree.entry 2251591812 1091067979 73152921872 []

private noncomputable def p6_ent_700 : DagTree :=
  DagTree.entry 2251563584 1095258496 73157084161 []

private noncomputable def p6_sub_701 : DagTree := DagTree.split p6_ent_699 75404513684 p6_ent_700

private noncomputable def p6_sub_702 : DagTree := DagTree.split p6_ent_698 75404509636 p6_sub_701

private noncomputable def p6_sub_703 : DagTree := DagTree.split p6_sub_697 75404486209 p6_sub_702

private noncomputable def p6_sub_704 : DagTree := DagTree.split p6_sub_694 75404453442 p6_sub_703

noncomputable def p6_chunk_705 : DagTree := p6_sub_704

noncomputable def p6_node_706 : DagTree := DagTree.split p6_chunk_687 75389904321 p6_chunk_705

private noncomputable def p6_ent_707 : DagTree :=
  DagTree.entry 2251575320 1095278599 73157116000 []

private noncomputable def p6_ent_708 : DagTree :=
  DagTree.entry 2251587776 1095266305 73157116162 []

private noncomputable def p6_sub_709 : DagTree := DagTree.split p6_ent_707 75408691320 p6_ent_708

private noncomputable def p6_ent_710 : DagTree :=
  DagTree.entry 2251591704 1095262215 73157116000 []

private noncomputable def p6_ent_711 : DagTree :=
  DagTree.entry 2251591812 1095262275 73157116168 []

private noncomputable def p6_sub_712 : DagTree := DagTree.split p6_ent_710 75408707704 p6_ent_711

private noncomputable def p6_sub_713 : DagTree := DagTree.split p6_sub_709 75408703938 p6_sub_712

private noncomputable def p6_ent_714 : DagTree :=
  DagTree.entry 2251591828 1095262283 73157116192 []

private noncomputable def p6_ent_715 : DagTree :=
  DagTree.entry 2251591832 1095262279 73157116192 []

private noncomputable def p6_sub_716 : DagTree := DagTree.split p6_ent_714 75408708020 p6_ent_715

private noncomputable def p6_ent_717 : DagTree :=
  DagTree.entry 2251587776 1095331840 73157181697 [(6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_ent_718 : DagTree :=
  DagTree.entry 2251587778 1095331841 73157181700 [(6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_ent_719 : DagTree :=
  DagTree.entry 2251587786 1095331845 73157181712 [(6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p6_sub_720 : DagTree := DagTree.split p6_ent_718 75408769478 p6_ent_719

private noncomputable def p6_sub_721 : DagTree := DagTree.split p6_ent_717 75408769473 p6_sub_720

private noncomputable def p6_sub_722 : DagTree := DagTree.split p6_sub_716 75408708024 p6_sub_721

private noncomputable def p6_sub_723 : DagTree := DagTree.split p6_sub_713 75408707980 p6_sub_722

noncomputable def p6_chunk_724 : DagTree := p6_sub_723

private noncomputable def p6_ent_725 : DagTree :=
  DagTree.entry 2266267842 1076457729 73152987652 [(4, .toTable 1)]

private noncomputable def p6_ent_726 : DagTree :=
  DagTree.entry 2266268352 1076458752 73152989185 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_727 : DagTree := DagTree.split p6_ent_725 75419255494 p6_ent_726

private noncomputable def p6_ent_728 : DagTree :=
  DagTree.entry 2266267841 1080652032 73157181954 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235137, opp0 := 1214869760, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6561235137, opp0 := 1214869760, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_729 : DagTree :=
  DagTree.entry 2266267845 1080652034 73157181960 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235141, opp0 := 1214869762, next0 := 77586366984, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6561235141, opp0 := 1214869762, next0 := 77586366984, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_730 : DagTree := DagTree.split p6_ent_728 75423449795 p6_ent_729

private noncomputable def p6_sub_731 : DagTree := DagTree.split p6_sub_727 75419257537 p6_sub_730

private noncomputable def p6_ent_732 : DagTree :=
  DagTree.entry 2266267846 1080652033 73157181960 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235142, opp0 := 1214869761, next0 := 77586366984, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6561235142, opp0 := 1214869761, next0 := 77586366984, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_733 : DagTree :=
  DagTree.entry 2266267861 1080652042 73157181984 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235157, opp0 := 1214869770, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6561235157, opp0 := 1214869770, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_734 : DagTree := DagTree.split p6_ent_732 75423449806 p6_ent_733

private noncomputable def p6_ent_735 : DagTree :=
  DagTree.entry 2266267862 1080652041 73157181984 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6561235158, opp0 := 1214869769, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6561235158, opp0 := 1214869769, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_736 : DagTree :=
  DagTree.entry 2268341312 1078514560 73157117953 []

private noncomputable def p6_ent_737 : DagTree :=
  DagTree.entry 2186563591 1294475336 73291301008 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toTable 0)]

private noncomputable def p6_sub_738 : DagTree := DagTree.split p6_ent_736 75425459265 p6_ent_737

private noncomputable def p6_sub_739 : DagTree := DagTree.split p6_ent_735 75423449846 p6_sub_738

private noncomputable def p6_sub_740 : DagTree := DagTree.split p6_sub_734 75423449845 p6_sub_739

private noncomputable def p6_sub_741 : DagTree := DagTree.split p6_sub_731 75423449805 p6_sub_740

noncomputable def p6_chunk_742 : DagTree := p6_sub_741

noncomputable def p6_node_743 : DagTree := DagTree.split p6_chunk_724 75408769498 p6_chunk_742

noncomputable def p6_node_744 : DagTree := DagTree.split p6_node_706 75408647745 p6_node_743

noncomputable def p6_node_745 : DagTree := DagTree.split p6_node_669 75383538369 p6_node_744

private noncomputable def p6_ent_746 : DagTree :=
  DagTree.entry 2186563607 1294508104 73291333792 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toTable 2)]

private noncomputable def p6_ent_747 : DagTree :=
  DagTree.entry 2186596359 1294475352 73291333792 [(2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p6_sub_748 : DagTree := DagTree.split p6_ent_746 75477897399 p6_ent_747

private noncomputable def p6_ent_749 : DagTree :=
  DagTree.entry 2186596487 1294540888 73291399456 [(1, .toTable 4)]

private noncomputable def p6_ent_750 : DagTree :=
  DagTree.entry 2186645507 1294491712 73291399300 [(0, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p6_sub_751 : DagTree := DagTree.split p6_ent_749 75477995943 p6_ent_750

private noncomputable def p6_sub_752 : DagTree := DagTree.split p6_sub_748 75477930151 p6_sub_751

private noncomputable def p6_ent_753 : DagTree :=
  DagTree.entry 2186645515 1294491716 73291399312 [(0, .toTable 4), (4, .toTable 1), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p6_ent_754 : DagTree :=
  DagTree.entry 2188664986 1292472389 73291399456 []

private noncomputable def p6_sub_755 : DagTree := DagTree.split p6_ent_753 75478044827 p6_ent_754

private noncomputable def p6_ent_756 : DagTree :=
  DagTree.entry 2199158979 1277784064 73287205124 [(0, .toTable 1), (1, .toTable 1), (3, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p6_ent_757 : DagTree :=
  DagTree.entry 2199159235 1277784068 73287205384 []

private noncomputable def p6_sub_758 : DagTree := DagTree.split p6_ent_756 75486364103 p6_ent_757

private noncomputable def p6_sub_759 : DagTree := DagTree.split p6_sub_755 75480064442 p6_sub_758

private noncomputable def p6_sub_760 : DagTree := DagTree.split p6_sub_752 75478044807 p6_sub_759

noncomputable def p6_chunk_761 : DagTree := p6_sub_760

private noncomputable def p6_ent_762 : DagTree :=
  DagTree.entry 2199159237 1277784066 73287205384 []

private noncomputable def p6_ent_763 : DagTree :=
  DagTree.entry 2199159253 1277784074 73287205408 []

private noncomputable def p6_sub_764 : DagTree := DagTree.split p6_ent_762 75486364621 p6_ent_763

private noncomputable def p6_ent_765 : DagTree :=
  DagTree.entry 2199159491 1277784320 73287205892 [(1, .toTable 0)]

private noncomputable def p6_ent_766 : DagTree :=
  DagTree.entry 2199159495 1277785344 73287206920 [(0, .toTable 3)]

private noncomputable def p6_sub_767 : DagTree := DagTree.split p6_ent_765 75486365383 p6_ent_766

private noncomputable def p6_sub_768 : DagTree := DagTree.split p6_sub_764 75486364661 p6_sub_767

private noncomputable def p6_ent_769 : DagTree :=
  DagTree.entry 2199135680 1281888769 73291286530 [(0, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p6_ent_770 : DagTree :=
  DagTree.entry 2199135684 1281888771 73291286536 []

private noncomputable def p6_sub_771 : DagTree := DagTree.split p6_ent_769 75490422210 p6_ent_770

private noncomputable def p6_ent_772 : DagTree :=
  DagTree.entry 2199158983 1281978368 73291399432 [(0, .toTable 1)]

private noncomputable def p6_ent_773 : DagTree :=
  DagTree.entry 2199159239 1281978376 73291399696 []

private noncomputable def p6_ent_774 : DagTree :=
  DagTree.entry 2203353797 1277784322 73291400200 [(1, .toTable 4)]

private noncomputable def p6_sub_775 : DagTree := DagTree.split p6_ent_773 75490558935 p6_ent_774

private noncomputable def p6_sub_776 : DagTree := DagTree.split p6_ent_772 75490558415 p6_sub_775

private noncomputable def p6_sub_777 : DagTree := DagTree.split p6_sub_771 75490422220 p6_sub_776

private noncomputable def p6_sub_778 : DagTree := DagTree.split p6_sub_768 75486366415 p6_sub_777

noncomputable def p6_chunk_779 : DagTree := p6_sub_778

noncomputable def p6_node_780 : DagTree := DagTree.split p6_chunk_761 75486364619 p6_chunk_779

private noncomputable def p6_ent_781 : DagTree :=
  DagTree.entry 2203353813 1277784330 73291400224 [(1, .toTable 4)]

private noncomputable def p6_ent_782 : DagTree :=
  DagTree.entry 2203353799 1277785352 73291401232 [(0, .toTable 4), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p6_sub_783 : DagTree := DagTree.split p6_ent_781 75494754037 p6_ent_782

private noncomputable def p6_ent_784 : DagTree :=
  DagTree.entry 2251558936 1225269255 73287090272 [(6, .toTable 5)]

private noncomputable def p6_ent_785 : DagTree :=
  DagTree.entry 2251563009 1225281538 73287106628 [(6, .toTable 2)]

private noncomputable def p6_sub_786 : DagTree := DagTree.split p6_ent_784 75538649208 p6_ent_785

private noncomputable def p6_sub_787 : DagTree := DagTree.split p6_sub_783 75494755031 p6_sub_786

private noncomputable def p6_ent_788 : DagTree :=
  DagTree.entry 2251563029 1225281610 73287106720 [(6, .toTable 2)]

private noncomputable def p6_ent_789 : DagTree :=
  DagTree.entry 2251575304 1225269255 73287106640 []

private noncomputable def p6_sub_790 : DagTree := DagTree.split p6_ent_788 75538669749 p6_ent_789

private noncomputable def p6_ent_791 : DagTree :=
  DagTree.entry 2251591704 1225285639 73287139424 []

private noncomputable def p6_ent_792 : DagTree :=
  DagTree.entry 2251591812 1225285699 73287139592 []

private noncomputable def p6_ent_793 : DagTree :=
  DagTree.entry 2251591828 1225285707 73287139616 []

private noncomputable def p6_sub_794 : DagTree := DagTree.split p6_ent_792 75538731404 p6_ent_793

private noncomputable def p6_sub_795 : DagTree := DagTree.split p6_ent_791 75538731128 p6_sub_794

private noncomputable def p6_sub_796 : DagTree := DagTree.split p6_sub_790 75538681944 p6_sub_795

private noncomputable def p6_sub_797 : DagTree := DagTree.split p6_sub_787 75538669637 p6_sub_796

noncomputable def p6_chunk_798 : DagTree := p6_sub_797

private noncomputable def p6_ent_799 : DagTree :=
  DagTree.entry 2251591832 1225285703 73287139616 []

private noncomputable def p6_ent_800 : DagTree :=
  DagTree.entry 2251595797 1225281738 73287139616 []

private noncomputable def p6_sub_801 : DagTree := DagTree.split p6_ent_799 75538731448 p6_ent_800

private noncomputable def p6_ent_802 : DagTree :=
  DagTree.entry 2251608072 1225269271 73287139424 []

private noncomputable def p6_ent_803 : DagTree :=
  DagTree.entry 2251591820 1225351235 73287205136 [(6, .toTable 5)]

private noncomputable def p6_sub_804 : DagTree := DagTree.split p6_ent_802 75538747496 p6_ent_803

private noncomputable def p6_sub_805 : DagTree := DagTree.split p6_sub_801 75538735413 p6_sub_804

private noncomputable def p6_ent_806 : DagTree :=
  DagTree.entry 2251595797 1225347146 73287205024 [(6, .toTable 5)]

private noncomputable def p6_ent_807 : DagTree :=
  DagTree.entry 2251575320 1229463559 73291300960 []

private noncomputable def p6_sub_808 : DagTree := DagTree.split p6_ent_806 75538800821 p6_ent_807

private noncomputable def p6_ent_809 : DagTree :=
  DagTree.entry 2251595781 1229475850 73291333712 []

private noncomputable def p6_ent_810 : DagTree :=
  DagTree.entry 2251595797 1229475914 73291333792 []

private noncomputable def p6_ent_811 : DagTree :=
  DagTree.entry 2251595799 1229541576 73291399456 [(6, .toTable 5)]

private noncomputable def p6_sub_812 : DagTree := DagTree.split p6_ent_810 75542929589 p6_ent_811

private noncomputable def p6_sub_813 : DagTree := DagTree.split p6_ent_809 75542929493 p6_sub_812

private noncomputable def p6_sub_814 : DagTree := DagTree.split p6_sub_808 75542876280 p6_sub_813

private noncomputable def p6_sub_815 : DagTree := DagTree.split p6_sub_805 75538796956 p6_sub_814

noncomputable def p6_chunk_816 : DagTree := p6_sub_815

noncomputable def p6_node_817 : DagTree := DagTree.split p6_chunk_798 75538731444 p6_chunk_816

noncomputable def p6_node_818 : DagTree := DagTree.split p6_node_780 75494753997 p6_node_817

private noncomputable def p6_ent_819 : DagTree :=
  DagTree.entry 2251595925 1229541450 73291399456 [(6, .toTable 5)]

private noncomputable def p6_ent_820 : DagTree :=
  DagTree.entry 2255757333 1225314378 73291333792 []

private noncomputable def p6_sub_821 : DagTree := DagTree.split p6_ent_819 75542995381 p6_ent_820

private noncomputable def p6_ent_822 : DagTree :=
  DagTree.entry 2255786008 1225351175 73291399264 [(6, .toTable 5)]

private noncomputable def p6_ent_823 : DagTree :=
  DagTree.entry 2255786124 1225351251 73291399456 [(6, .toTable 5)]

private noncomputable def p6_sub_824 : DagTree := DagTree.split p6_ent_822 75547185272 p6_ent_823

private noncomputable def p6_sub_825 : DagTree := DagTree.split p6_sub_821 75547091125 p6_sub_824

private noncomputable def p6_ent_826 : DagTree :=
  DagTree.entry 2255786136 1225351239 73291399456 [(6, .toTable 5)]

private noncomputable def p6_ent_827 : DagTree :=
  DagTree.entry 2255790101 1225347274 73291399456 [(6, .toTable 5)]

private noncomputable def p6_sub_828 : DagTree := DagTree.split p6_ent_826 75547185592 p6_ent_827

private noncomputable def p6_ent_829 : DagTree :=
  DagTree.entry 2266268354 1210675457 73287205892 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_830 : DagTree :=
  DagTree.entry 2282546766 1194398097 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2550982222, opp0 := 1198592401, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 1048576, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2550982222, opp0 := 1198592401, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7206879, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 1462833553, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 1048576, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 1462833553, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7206879, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 5489365393, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 3145728, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 5489365393, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 5109727, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 69913874833, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2286741070, opp0 := 69913874833, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_831 : DagTree :=
  DagTree.entry 2283552859 1197518852 73291333792 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551988315, opp0 := 1197584388, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2551988315, opp0 := 1197584388, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 1465954308, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 1465954308, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 5492486148, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 5492486148, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 69916995588, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 69916995588, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_832 : DagTree := DagTree.split p6_ent_830 75569753710 p6_ent_831

private noncomputable def p6_sub_833 : DagTree := DagTree.split p6_ent_829 75553474246 p6_sub_832

private noncomputable def p6_sub_834 : DagTree := DagTree.split p6_sub_828 75547189557 p6_sub_833

private noncomputable def p6_sub_835 : DagTree := DagTree.split p6_sub_825 75547185580 p6_sub_834

noncomputable def p6_chunk_836 : DagTree := p6_sub_835

private noncomputable def p6_ent_837 : DagTree :=
  DagTree.entry 2283585619 1197486092 73291333792 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 1197551628, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 1197551628, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 1465921548, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 1465921548, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 5492453388, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 5492453388, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 69916962828, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 69916962828, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_838 : DagTree :=
  DagTree.entry 2283585626 1197486085 73291333792 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2552021082, opp0 := 1197551621, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2552021082, opp0 := 1197551621, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 1465921541, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 1465921541, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 5492453381, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 5492453381, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 69916962821, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 69916962821, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_839 : DagTree := DagTree.split p6_ent_837 75574919411 p6_ent_838

private noncomputable def p6_ent_840 : DagTree :=
  DagTree.entry 2287730945 1193279680 73291272706 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 1461715136, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 1461715136, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 5488246976, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 5488246976, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 69912756416, next0 := 142010753538, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287735041, opp0 := 69912756416, next0 := 142010753538, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_841 : DagTree :=
  DagTree.entry 2301919425 1175023872 73287205378 [(1, .toTable 3)]

private noncomputable def p6_sub_842 : DagTree := DagTree.split p6_ent_840 75579003651 p6_ent_841

private noncomputable def p6_sub_843 : DagTree := DagTree.split p6_sub_839 75574919418 p6_sub_842

private noncomputable def p6_ent_844 : DagTree :=
  DagTree.entry 2306113729 1175024384 73291400194 [(0, .toTable 4), (1, .toTable 4), (4, .toTable 1), (6, .toMirror 6)]

private noncomputable def p6_ent_845 : DagTree :=
  DagTree.entry 2316587015 1160257624 73287106720 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2585022471, opp0 := 1164451928, next0 := 73559736480, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2585022471, opp0 := 1164451928, next0 := 73559736480, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 1428693080, next0 := 73559736480, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 1428693080, next0 := 73559736480, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 5455224920, next0 := 77586268320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 5455224920, next0 := 77586268320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_846 : DagTree := DagTree.split p6_ent_844 75597513923 p6_ent_845

private noncomputable def p6_ent_847 : DagTree :=
  DagTree.entry 2316587015 1160290376 73287139472 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_ent_848 : DagTree :=
  DagTree.entry 2316587015 1164451912 73291301008 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2585022471, opp0 := 1164451928, next0 := 73559736480, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2585022471, opp0 := 1164451928, next0 := 73559736480, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 1432887368, next0 := 73559736480, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 1432887368, next0 := 73559736480, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 5459419208, next0 := 77586268320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 5459419208, next0 := 77586268320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 69883928648, next0 := 142010777760, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2316587031, opp0 := 69883928648, next0 := 142010777760, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_849 : DagTree :=
  DagTree.entry 2333884547 1142992988 73287139616 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p6_sub_850 : DagTree := DagTree.split p6_ent_848 75607888023 p6_ent_849

private noncomputable def p6_sub_851 : DagTree := DagTree.split p6_ent_847 75603726487 p6_sub_850

private noncomputable def p6_sub_852 : DagTree := DagTree.split p6_sub_846 75603693735 p6_sub_851

private noncomputable def p6_sub_853 : DagTree := DagTree.split p6_sub_843 75589124803 p6_sub_852

noncomputable def p6_chunk_854 : DagTree := p6_sub_853

noncomputable def p6_node_855 : DagTree := DagTree.split p6_chunk_836 75574886651 p6_chunk_854

private noncomputable def p6_ent_856 : DagTree :=
  DagTree.entry 2333884547 1147187276 73291333904 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p6_ent_857 : DagTree :=
  DagTree.entry 2337571521 1143567618 73291401220 [(0, .toTable 4), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p6_sub_858 : DagTree := DagTree.split p6_ent_856 75625218451 p6_ent_857

private noncomputable def p6_ent_859 : DagTree :=
  DagTree.entry 2338078786 1142992925 73291333792 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p6_ent_860 : DagTree :=
  DagTree.entry 2338078786 1143058445 73291399312 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p6_sub_861 : DagTree := DagTree.split p6_ent_859 75629412578 p6_ent_860

private noncomputable def p6_sub_862 : DagTree := DagTree.split p6_sub_858 75628972741 p6_sub_861

private noncomputable def p6_ent_863 : DagTree :=
  DagTree.entry 2186563607 1562910792 73559736480 [(2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776498199, opp0 := 5857878088, next0 := 86444638368, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10776498199, opp0 := 5857878088, next0 := 86444638368, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_864 : DagTree :=
  DagTree.entry 2186629143 1562943560 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776563735, opp0 := 5857910856, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10776563735, opp0 := 5857910856, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_865 : DagTree := DagTree.split p6_ent_863 75746300087 p6_ent_864

private noncomputable def p6_ent_866 : DagTree :=
  DagTree.entry 2186645635 1562927168 73559834884 [(1, .toTable 1)]

private noncomputable def p6_ent_867 : DagTree :=
  DagTree.entry 2186645643 1562927172 73559834896 [(1, .toTable 1)]

private noncomputable def p6_ent_868 : DagTree :=
  DagTree.entry 2186646147 1562927424 73559835652 [(1, .toTable 0)]

private noncomputable def p6_sub_869 : DagTree := DagTree.split p6_ent_867 75746480539 p6_ent_868

private noncomputable def p6_sub_870 : DagTree := DagTree.split p6_ent_866 75746480519 p6_sub_869

private noncomputable def p6_sub_871 : DagTree := DagTree.split p6_sub_865 75746463927 p6_sub_870

private noncomputable def p6_sub_872 : DagTree := DagTree.split p6_sub_862 75629478098 p6_sub_871

noncomputable def p6_chunk_873 : DagTree := p6_sub_872

private noncomputable def p6_ent_874 : DagTree :=
  DagTree.entry 2186646155 1562927428 73559835664 [(1, .toTable 0)]

private noncomputable def p6_ent_875 : DagTree :=
  DagTree.entry 2186646151 1562928448 73559836680 [(0, .toTable 0)]

private noncomputable def p6_sub_876 : DagTree := DagTree.split p6_ent_874 75746481819 p6_ent_875

private noncomputable def p6_ent_877 : DagTree :=
  DagTree.entry 2186646167 1562928456 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776580759, opp0 := 5857895752, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10776580759, opp0 := 5857895752, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_878 : DagTree :=
  DagTree.entry 2186646171 1562928452 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776580763, opp0 := 5857895748, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10776580763, opp0 := 5857895748, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_879 : DagTree := DagTree.split p6_ent_877 75746482871 p6_ent_878

private noncomputable def p6_sub_880 : DagTree := DagTree.split p6_sub_876 75746482831 p6_sub_879

private noncomputable def p6_ent_881 : DagTree :=
  DagTree.entry 2186661895 1562910808 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776596487, opp0 := 5857878104, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10776596487, opp0 := 5857878104, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p6_ent_882 : DagTree :=
  DagTree.entry 2188682113 1560826946 73559771140 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 70908158849, opp0 := 1560892482, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 70908158849, opp0 := 1560892482, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2188747649, opp0 := 70280303682, next0 := 142279313412, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 2188747649, opp0 := 70280303682, next0 := 142279313412, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_883 : DagTree := DagTree.split p6_ent_881 75746496679 p6_ent_882

private noncomputable def p6_ent_884 : DagTree :=
  DagTree.entry 2188664910 1560907793 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778599502, opp0 := 5855875089, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10778599502, opp0 := 5855875089, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_885 : DagTree :=
  DagTree.entry 2188664918 1560907785 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778599510, opp0 := 5855875081, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10778599510, opp0 := 5855875081, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_886 : DagTree :=
  DagTree.entry 2188664922 1560907781 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10778599514, opp0 := 5855875077, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10778599514, opp0 := 5855875077, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_887 : DagTree := DagTree.split p6_ent_885 75748499702 p6_ent_886

private noncomputable def p6_sub_888 : DagTree := DagTree.split p6_ent_884 75748499694 p6_sub_887

private noncomputable def p6_sub_889 : DagTree := DagTree.split p6_sub_883 75748453253 p6_sub_888

private noncomputable def p6_sub_890 : DagTree := DagTree.split p6_sub_880 75746482875 p6_sub_889

noncomputable def p6_chunk_891 : DagTree := p6_sub_890

noncomputable def p6_node_892 : DagTree := DagTree.split p6_chunk_873 75746481799 p6_chunk_891

noncomputable def p6_node_893 : DagTree := DagTree.split p6_node_855 75621024163 p6_node_892

noncomputable def p6_node_894 : DagTree := DagTree.split p6_node_818 75542995255 p6_node_893

noncomputable def p6_node_895 : DagTree := DagTree.split p6_node_745 75477864599 p6_node_894

private noncomputable def p6_ent_896 : DagTree :=
  DagTree.entry 2199159235 1546219520 73555640836 []

private noncomputable def p6_ent_897 : DagTree :=
  DagTree.entry 2199135682 1550324225 73559721988 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p6_sub_898 : DagTree := DagTree.split p6_ent_896 75754800071 p6_ent_897

private noncomputable def p6_ent_899 : DagTree :=
  DagTree.entry 2203353815 1546220808 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793288407, opp0 := 5841188104, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793288407, opp0 := 5841188104, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_900 : DagTree :=
  DagTree.entry 2215424732 1534083331 73559770144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2215490268, opp0 := 1534084355, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2215490268, opp0 := 1534084355, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2215425756, opp0 := 1534148867, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2215425756, opp0 := 1534148867, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_901 : DagTree := DagTree.split p6_ent_899 75763190519 p6_ent_900

private noncomputable def p6_sub_902 : DagTree := DagTree.split p6_sub_898 75758857670 p6_sub_901

private noncomputable def p6_ent_903 : DagTree :=
  DagTree.entry 2251563013 1493716994 73555542088 [(6, .toTable 0)]

private noncomputable def p6_ent_904 : DagTree :=
  DagTree.entry 2251563029 1493717002 73555542112 [(6, .toTable 2)]

private noncomputable def p6_sub_905 : DagTree := DagTree.split p6_ent_903 75807105101 p6_ent_904

private noncomputable def p6_ent_906 : DagTree :=
  DagTree.entry 2251563157 1493717066 73555542304 [(6, .toTable 2)]

private noncomputable def p6_ent_907 : DagTree :=
  DagTree.entry 2251575320 1493704711 73555542112 []

private noncomputable def p6_sub_908 : DagTree := DagTree.split p6_ent_906 75807105461 p6_ent_907

private noncomputable def p6_sub_909 : DagTree := DagTree.split p6_sub_905 75807105141 p6_sub_908

private noncomputable def p6_sub_910 : DagTree := DagTree.split p6_sub_902 75775194876 p6_sub_909

noncomputable def p6_chunk_911 : DagTree := p6_sub_910

private noncomputable def p6_ent_912 : DagTree :=
  DagTree.entry 2251559580 1497899331 73559720992 [(6, .toTable 5)]

private noncomputable def p6_ent_913 : DagTree :=
  DagTree.entry 2251595797 1497911306 73559769184 []

private noncomputable def p6_sub_914 : DagTree := DagTree.split p6_ent_912 75811280572 p6_ent_913

private noncomputable def p6_ent_915 : DagTree :=
  DagTree.entry 2251595925 1497911370 73559769376 []

private noncomputable def p6_ent_916 : DagTree :=
  DagTree.entry 2251608088 1497899015 73559769184 []

private noncomputable def p6_sub_917 : DagTree := DagTree.split p6_ent_915 75811365301 p6_ent_916

private noncomputable def p6_sub_918 : DagTree := DagTree.split p6_sub_914 75811364981 p6_sub_917

private noncomputable def p6_ent_919 : DagTree :=
  DagTree.entry 2255757461 1493749834 73559769376 []

private noncomputable def p6_ent_920 : DagTree :=
  DagTree.entry 2306114753 1443459840 73559836674 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p6_sub_921 : DagTree := DagTree.split p6_ent_919 75815526837 p6_ent_920

private noncomputable def p6_ent_922 : DagTree :=
  DagTree.entry 2306114757 1443459842 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p6_ent_923 : DagTree :=
  DagTree.entry 2306114773 1443459850 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_924 : DagTree :=
  DagTree.entry 2318672526 1430786385 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71038149262, opp0 := 1430787409, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66576, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 71038149262, opp0 := 1430787409, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188879, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2318673550, opp0 := 70150263121, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2318673550, opp0 := 70150263121, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_925 : DagTree := DagTree.split p6_ent_923 75865951477 p6_ent_924

private noncomputable def p6_sub_926 : DagTree := DagTree.split p6_ent_922 75865951437 p6_sub_925

private noncomputable def p6_sub_927 : DagTree := DagTree.split p6_sub_921 75865951427 p6_sub_926

private noncomputable def p6_sub_928 : DagTree := DagTree.split p6_sub_918 75811377272 p6_sub_927

noncomputable def p6_chunk_929 : DagTree := p6_sub_928

noncomputable def p6_node_930 : DagTree := DagTree.split p6_chunk_911 75807117432 p6_chunk_929

private noncomputable def p6_ent_931 : DagTree :=
  DagTree.entry 2318672538 1430786373 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71038149274, opp0 := 1430787397, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 71038149274, opp0 := 1430787397, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2318673562, opp0 := 70150263109, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2318673562, opp0 := 70150263109, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_932 : DagTree :=
  DagTree.entry 2318739086 1430835537 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10908673678, opp0 := 5725802833, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10908673678, opp0 := 5725802833, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_933 : DagTree := DagTree.split p6_ent_931 75878393530 p6_ent_932

private noncomputable def p6_ent_934 : DagTree :=
  DagTree.entry 2318753806 1430818897 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10908688398, opp0 := 5725786193, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10908688398, opp0 := 5725786193, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_935 : DagTree :=
  DagTree.entry 2318754454 1430820169 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10908689046, opp0 := 5725787465, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10908689046, opp0 := 5725787465, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_936 : DagTree := DagTree.split p6_ent_934 75878588590 p6_ent_935

private noncomputable def p6_sub_937 : DagTree := DagTree.split p6_sub_933 75878575790 p6_sub_936

private noncomputable def p6_ent_938 : DagTree :=
  DagTree.entry 2322867866 1426706757 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912802458, opp0 := 5721674053, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912802458, opp0 := 5721674053, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_939 : DagTree :=
  DagTree.entry 2322883222 1426691401 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912817814, opp0 := 5721658697, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912817814, opp0 := 5721658697, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_940 : DagTree := DagTree.split p6_ent_938 75882704570 p6_ent_939

private noncomputable def p6_ent_941 : DagTree :=
  DagTree.entry 2322948738 1426625861 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912883330, opp0 := 5721593157, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912883330, opp0 := 5721593157, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_942 : DagTree :=
  DagTree.entry 2322948754 1426625869 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912883346, opp0 := 5721593165, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912883346, opp0 := 5721593165, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_943 : DagTree :=
  DagTree.entry 2322949762 1426624861 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912884354, opp0 := 5721592157, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912884354, opp0 := 5721592157, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_944 : DagTree := DagTree.split p6_ent_942 75882785458 p6_ent_943

private noncomputable def p6_sub_945 : DagTree := DagTree.split p6_ent_941 75882785418 p6_sub_944

private noncomputable def p6_sub_946 : DagTree := DagTree.split p6_sub_940 75882719926 p6_sub_945

private noncomputable def p6_sub_947 : DagTree := DagTree.split p6_sub_937 75878591158 p6_sub_946

noncomputable def p6_chunk_948 : DagTree := p6_sub_947

private noncomputable def p6_ent_949 : DagTree :=
  DagTree.entry 2322949764 1426624859 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10912884356, opp0 := 5721592155, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10912884356, opp0 := 5721592155, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_950 : DagTree :=
  DagTree.entry 2333427136 1416147457 73559836674 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923361728, opp0 := 5711114753, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10923361728, opp0 := 5711114753, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 4061151, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p6_sub_951 : DagTree := DagTree.split p6_ent_949 75882786468 p6_ent_950

private noncomputable def p6_ent_952 : DagTree :=
  DagTree.entry 2335441610 1414017301 73559720992 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71054918346, opp0 := 1414018325, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 66576, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 71054918346, opp0 := 1414018325, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8188879, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2335442634, opp0 := 70133494037, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 2335442634, opp0 := 70133494037, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_953 : DagTree :=
  DagTree.entry 2335555786 1414018837 73559836704 [(6, .toTable 6)]

private noncomputable def p6_sub_954 : DagTree := DagTree.split p6_ent_952 75895162602 p6_ent_953

private noncomputable def p6_sub_955 : DagTree := DagTree.split p6_sub_951 75893263810 p6_sub_954

private noncomputable def p6_ent_956 : DagTree :=
  DagTree.entry 2339652800 1409921793 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587392, opp0 := 5704889089, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10929587392, opp0 := 5704889089, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p6_ent_957 : DagTree :=
  DagTree.entry 2339652804 1409921795 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587396, opp0 := 5704889091, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10929587396, opp0 := 5704889091, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_958 : DagTree := DagTree.split p6_ent_956 75899489474 p6_ent_957

private noncomputable def p6_ent_959 : DagTree :=
  DagTree.entry 2339652820 1409921803 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587412, opp0 := 5704889099, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10929587412, opp0 := 5704889099, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_960 : DagTree :=
  DagTree.entry 2339684548 1409890051 73559836680 [(0, .toTable 0), (6, .toTable 0)]

private noncomputable def p6_ent_961 : DagTree :=
  DagTree.entry 2339684564 1409890059 73559836704 [(6, .toTable 6)]

private noncomputable def p6_sub_962 : DagTree := DagTree.split p6_ent_960 75899521228 p6_ent_961

private noncomputable def p6_sub_963 : DagTree := DagTree.split p6_ent_959 75899489524 p6_sub_962

private noncomputable def p6_sub_964 : DagTree := DagTree.split p6_sub_958 75899489484 p6_sub_963

private noncomputable def p6_sub_965 : DagTree := DagTree.split p6_sub_955 75895392490 p6_sub_964

noncomputable def p6_chunk_966 : DagTree := p6_sub_965

noncomputable def p6_node_967 : DagTree := DagTree.split p6_chunk_948 75882786466 p6_chunk_966

noncomputable def p6_node_968 : DagTree := DagTree.split p6_node_930 75878393518 p6_node_967

private noncomputable def p6_ent_969 : DagTree :=
  DagTree.entry 2339718344 1409856279 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929652936, opp0 := 5704823575, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10929652936, opp0 := 5704823575, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_970 : DagTree :=
  DagTree.entry 2339750084 1409824539 73559836704 [(6, .toTable 6)]

private noncomputable def p6_sub_971 : DagTree := DagTree.split p6_ent_969 75899555048 p6_ent_970

private noncomputable def p6_ent_972 : DagTree :=
  DagTree.entry 2383171587 1362206784 73555640452 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 98))), (1, .toTable 5), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6678138883, opp0 := 1366401088, next0 := 77854802052, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6678138883, opp0 := 1366401088, next0 := 77854802052, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_973 : DagTree :=
  DagTree.entry 2383171587 1366335552 73559769220 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 98))), (1, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6678138883, opp0 := 1366401088, next0 := 77854802052, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6678138883, opp0 := 1366401088, next0 := 77854802052, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_974 : DagTree := DagTree.split p6_ent_972 75938812039 p6_ent_973

private noncomputable def p6_sub_975 : DagTree := DagTree.split p6_sub_971 75899586788 p6_sub_974

private noncomputable def p6_ent_976 : DagTree :=
  DagTree.entry 2383237123 1366335680 73559834884 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 96))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p6_ent_977 : DagTree :=
  DagTree.entry 2387349654 1362109257 73559720992 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6682316950, opp0 := 1362110281, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6682316950, opp0 := 1362110281, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_978 : DagTree := DagTree.split p6_ent_976 75943072007 p6_ent_977

private noncomputable def p6_ent_979 : DagTree :=
  DagTree.entry 2387415174 1362157641 73559834896 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6682382470, opp0 := 1362157657, next0 := 77854802208, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 6682382470, opp0 := 1362157657, next0 := 77854802208, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_980 : DagTree :=
  DagTree.entry 2454999063 1294573640 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044933655, opp0 := 5589540936, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11044933655, opp0 := 5589540936, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_981 : DagTree :=
  DagTree.entry 2455031943 1294541144 73559835168 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11044966535, opp0 := 5589508440, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11044966535, opp0 := 5589508440, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_982 : DagTree := DagTree.split p6_ent_980 76014833847 p6_ent_981

private noncomputable def p6_sub_983 : DagTree := DagTree.split p6_ent_979 75947250070 p6_sub_982

private noncomputable def p6_sub_984 : DagTree := DagTree.split p6_sub_978 75947070646 p6_sub_983

private noncomputable def p6_sub_985 : DagTree := DagTree.split p6_sub_975 75942940807 p6_sub_984

noncomputable def p6_chunk_986 : DagTree := p6_sub_985

private noncomputable def p6_ent_987 : DagTree :=
  DagTree.entry 2455080971 1294491732 73559834784 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 5589459028, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 5589459028, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p6_ent_988 : DagTree :=
  DagTree.entry 2471789249 1277785344 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723841, opp0 := 5572752640, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11061723841, opp0 := 5572752640, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p6_sub_989 : DagTree := DagTree.split p6_ent_987 76014915755 p6_ent_988

private noncomputable def p6_ent_990 : DagTree :=
  DagTree.entry 2471789253 1277785346 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723845, opp0 := 5572752642, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11061723845, opp0 := 5572752642, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_991 : DagTree :=
  DagTree.entry 2471789255 1277785368 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723847, opp0 := 5572752664, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11061723847, opp0 := 5572752664, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_992 : DagTree := DagTree.split p6_ent_990 76031625933 p6_ent_991

private noncomputable def p6_sub_993 : DagTree := DagTree.split p6_sub_989 76031625923 p6_sub_992

private noncomputable def p6_ent_994 : DagTree :=
  DagTree.entry 2471789269 1277785354 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11061723861, opp0 := 5572752650, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11061723861, opp0 := 5572752650, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_995 : DagTree :=
  DagTree.entry 2505351233 1244156290 73559769604 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2505351237, opp0 := 1244221826, next0 := 73559835144, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2505351237, opp0 := 1244221826, next0 := 73559835144, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p6_sub_996 : DagTree := DagTree.split p6_ent_994 76031625973 p6_ent_995

private noncomputable def p6_ent_997 : DagTree :=
  DagTree.entry 2505352257 1244156802 73559771140 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2505352261, opp0 := 1244222338, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2505352261, opp0 := 1244222338, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_998 : DagTree :=
  DagTree.entry 2520010776 1229496327 73559769184 []

private noncomputable def p6_ent_999 : DagTree :=
  DagTree.entry 2574549185 1175024386 73559835652 [(0, .toTable 1), (1, .toTable 0), (6, .toMirror 6)]

private noncomputable def p6_sub_1000 : DagTree := DagTree.split p6_ent_998 76079779960 p6_ent_999

private noncomputable def p6_sub_1001 : DagTree := DagTree.split p6_ent_997 76065123397 p6_sub_1000

private noncomputable def p6_sub_1002 : DagTree := DagTree.split p6_sub_996 76065120837 p6_sub_1001

private noncomputable def p6_sub_1003 : DagTree := DagTree.split p6_sub_993 76031625959 p6_sub_1002

noncomputable def p6_chunk_1004 : DagTree := p6_sub_1003

noncomputable def p6_node_1005 : DagTree := DagTree.split p6_chunk_986 76014867111 p6_chunk_1004

private noncomputable def p6_ent_1006 : DagTree :=
  DagTree.entry 2574549185 1175025408 73559836674 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p6_ent_1007 : DagTree :=
  DagTree.entry 2574549189 1175025410 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p6_sub_1008 : DagTree := DagTree.split p6_ent_1006 76134385859 p6_ent_1007

private noncomputable def p6_ent_1009 : DagTree :=
  DagTree.entry 2574549205 1175025418 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_1010 : DagTree :=
  DagTree.entry 2574550209 1175024390 73559836680 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p6_sub_1011 : DagTree := DagTree.split p6_ent_1009 76134385909 p6_ent_1010

private noncomputable def p6_sub_1012 : DagTree := DagTree.split p6_sub_1008 76134385869 p6_sub_1011

private noncomputable def p6_ent_1013 : DagTree :=
  DagTree.entry 2574550225 1175024398 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_1014 : DagTree :=
  DagTree.entry 2587109018 1162465605 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177043610, opp0 := 5457432901, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11177043610, opp0 := 5457432901, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_sub_1015 : DagTree := DagTree.split p6_ent_1013 76134386929 p6_ent_1014

private noncomputable def p6_ent_1016 : DagTree :=
  DagTree.entry 2587173518 1162401105 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11177108110, opp0 := 5457368401, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11177108110, opp0 := 5457368401, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_1017 : DagTree :=
  DagTree.entry 2603909314 1145599745 73559771140 [(0, .toTable 2), (2, .toTable 0), (6, .toTable 2)]

private noncomputable def p6_ent_1018 : DagTree :=
  DagTree.entry 2603909318 1145665281 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p6_sub_1019 : DagTree := DagTree.split p6_ent_1017 76163680454 p6_ent_1018

private noncomputable def p6_sub_1020 : DagTree := DagTree.split p6_ent_1016 76147010222 p6_sub_1019

private noncomputable def p6_sub_1021 : DagTree := DagTree.split p6_sub_1015 76146945722 p6_sub_1020

private noncomputable def p6_sub_1022 : DagTree := DagTree.split p6_sub_1012 76134386889 p6_sub_1021

noncomputable def p6_chunk_1023 : DagTree := p6_sub_1022

private noncomputable def p6_ent_1024 : DagTree :=
  DagTree.entry 2603909334 1145665289 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_1025 : DagTree :=
  DagTree.entry 2603974850 1145599749 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p6_sub_1026 : DagTree := DagTree.split p6_ent_1024 76163746038 p6_ent_1025

private noncomputable def p6_ent_1027 : DagTree :=
  DagTree.entry 2603974866 1145599757 73559836704 [(6, .toTable 6)]

private noncomputable def p6_ent_1028 : DagTree :=
  DagTree.entry 2606006977 1143567622 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941569, opp0 := 5438534918, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11195941569, opp0 := 5438534918, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p6_sub_1029 : DagTree := DagTree.split p6_ent_1027 76163811570 p6_ent_1028

private noncomputable def p6_sub_1030 : DagTree := DagTree.split p6_sub_1026 76163811530 p6_sub_1029

private noncomputable def p6_ent_1031 : DagTree :=
  DagTree.entry 2606006993 1143567630 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11195941585, opp0 := 5438534926, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11195941585, opp0 := 5438534926, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p6_ent_1032 : DagTree :=
  DagTree.entry 3223082126 23176017 73056520224 [(4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3256636558, opp0 := 4318143313, next0 := 77385041952, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3256636558, opp0 := 4318143313, next0 := 77385041952, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p6_sub_1033 : DagTree := DagTree.split p6_ent_1031 76165843697 p6_ent_1032

private noncomputable def p6_ent_1034 : DagTree :=
  DagTree.entry 3223082186 23175957 73056520224 [(4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3256636618, opp0 := 4318143253, next0 := 77385041952, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3256636618, opp0 := 4318143253, next0 := 77385041952, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p6_ent_1035 : DagTree :=
  DagTree.entry 3223082126 56664913 73090009120 [(2, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p6_ent_1036 : DagTree :=
  DagTree.entry 3223082186 56664853 73090009120 [(2, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p6_sub_1037 : DagTree := DagTree.split p6_ent_1035 76313091246 p6_ent_1036

private noncomputable def p6_sub_1038 : DagTree := DagTree.split p6_ent_1034 76279602410 p6_sub_1037

private noncomputable def p6_sub_1039 : DagTree := DagTree.split p6_sub_1033 76279602350 p6_sub_1038

private noncomputable def p6_sub_1040 : DagTree := DagTree.split p6_sub_1030 76165843657 p6_sub_1039

noncomputable def p6_chunk_1041 : DagTree := p6_sub_1040

noncomputable def p6_node_1042 : DagTree := DagTree.split p6_chunk_1023 76163745998 p6_chunk_1041

noncomputable def p6_node_1043 : DagTree := DagTree.split p6_node_1005 76134384837 p6_node_1042

noncomputable def p6_node_1044 : DagTree := DagTree.split p6_node_968 75899521268 p6_node_1043

private noncomputable def p6_ent_1045 : DagTree :=
  DagTree.entry 3256119808 19431873 73085813762 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toTable 3), (5, .toMirror 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_1046 : DagTree :=
  DagTree.entry 3256119810 23626177 73090008068 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p6_sub_1047 : DagTree := DagTree.split p6_ent_1045 76341933570 p6_ent_1046

private noncomputable def p6_ent_1048 : DagTree :=
  DagTree.entry 3256094727 86515800 73152872608 [(1, .toTable 2), (3, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_1049 : DagTree :=
  DagTree.entry 3256103424 86507968 73152873473 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 5), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_sub_1050 : DagTree := DagTree.split p6_ent_1048 76408967335 p6_ent_1049

private noncomputable def p6_sub_1051 : DagTree := DagTree.split p6_sub_1047 76346127878 p6_sub_1050

private noncomputable def p6_ent_1052 : DagTree :=
  DagTree.entry 3256111111 86515928 73152889120 []

private noncomputable def p6_ent_1053 : DagTree :=
  DagTree.entry 3256119808 86507969 73152889858 [(2, .toTable 3)]

private noncomputable def p6_sub_1054 : DagTree := DagTree.split p6_ent_1052 76409000231 p6_ent_1053

private noncomputable def p6_ent_1055 : DagTree :=
  DagTree.entry 3256119808 86508992 73152890881 [(2, .toTable 5)]

private noncomputable def p6_ent_1056 : DagTree :=
  DagTree.entry 3256111111 90710104 73157083296 [(2, .toTable 4)]

private noncomputable def p6_sub_1057 : DagTree := DagTree.split p6_ent_1055 76409010689 p6_ent_1056

private noncomputable def p6_sub_1058 : DagTree := DagTree.split p6_sub_1054 76409009666 p6_sub_1057

private noncomputable def p6_sub_1059 : DagTree := DagTree.split p6_sub_1051 76408976897 p6_sub_1058

noncomputable def p6_chunk_1060 : DagTree := p6_sub_1059

private noncomputable def p6_ent_1061 : DagTree :=
  DagTree.entry 3260297728 86508992 73157068801 [(0, .toTable 2), (4, .toTable 0), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3260297729, opp0 := 68805985728, next0 := 141876545538, footprint := 36, threats := ⟨3221237760, 2129922, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3260297729, opp0 := 68805985728, next0 := 141876545538, footprint := 91, threats := ⟨206209548483, 6125533, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1062 : DagTree :=
  DagTree.entry 3260314112 86508993 73157085186 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_1063 : DagTree := DagTree.split p6_ent_1061 76417366529 p6_ent_1062

private noncomputable def p6_ent_1064 : DagTree :=
  DagTree.entry 3260314112 86540737 73157116930 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_ent_1065 : DagTree :=
  DagTree.entry 3256094727 220733512 73287090320 [(0, .toTable 5), (1, .toTable 2), (3, .toTable 5), (4, .toTable 1), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p6_sub_1066 : DagTree := DagTree.split p6_ent_1064 76417431042 p6_ent_1065

private noncomputable def p6_sub_1067 : DagTree := DagTree.split p6_sub_1063 76417399298 p6_sub_1066

private noncomputable def p6_ent_1068 : DagTree :=
  DagTree.entry 3256111111 220733640 73287106832 []

private noncomputable def p6_ent_1069 : DagTree :=
  DagTree.entry 3260297728 220725696 73291285505 [(0, .toTable 2), (1, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p6_sub_1070 : DagTree := DagTree.split p6_ent_1068 76543217943 p6_ent_1069

private noncomputable def p6_ent_1071 : DagTree :=
  DagTree.entry 3260297729 220726720 73291286530 [(0, .toTable 5), (4, .toTable 2), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3528733185, opp0 := 68940203456, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 2129922, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3528733185, opp0 := 68940203456, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 6125533, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1072 : DagTree :=
  DagTree.entry 3260314112 220725697 73291301890 [(2, .toTable 1)]

private noncomputable def p6_ent_1073 : DagTree :=
  DagTree.entry 3260315136 220758465 73291335682 [(0, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p6_sub_1074 : DagTree := DagTree.split p6_ent_1072 76551616002 p6_ent_1073

private noncomputable def p6_sub_1075 : DagTree := DagTree.split p6_ent_1071 76551584259 p6_sub_1074

private noncomputable def p6_sub_1076 : DagTree := DagTree.split p6_sub_1070 76551583233 p6_sub_1075

private noncomputable def p6_sub_1077 : DagTree := DagTree.split p6_sub_1067 76543185047 p6_sub_1076

noncomputable def p6_chunk_1078 : DagTree := p6_sub_1077

noncomputable def p6_node_1079 : DagTree := DagTree.split p6_chunk_1060 76413194407 p6_chunk_1078

private noncomputable def p6_ent_1080 : DagTree :=
  DagTree.entry 3260380672 220758467 73291401220 [(4, .toTable 0)]

private noncomputable def p6_ent_1081 : DagTree :=
  DagTree.entry 3325313025 151564294 73287139400 []

private noncomputable def p6_sub_1082 : DagTree := DagTree.split p6_ent_1080 76551781892 p6_ent_1081

private noncomputable def p6_ent_1083 : DagTree :=
  DagTree.entry 3325313025 151629826 73287204932 []

private noncomputable def p6_ent_1084 : DagTree :=
  DagTree.entry 3325313025 155758594 73291333700 []

private noncomputable def p6_sub_1085 : DagTree := DagTree.split p6_ent_1083 76612517957 p6_ent_1084

private noncomputable def p6_sub_1086 : DagTree := DagTree.split p6_sub_1082 76612452425 p6_sub_1085

private noncomputable def p6_ent_1087 : DagTree :=
  DagTree.entry 3356758656 117965121 73284985858 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 72))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625194112, opp0 := 117966145, next0 := 73553422338, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625194112, opp0 := 117966145, next0 := 73553422338, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 72))), (3, .toTable 0), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 386400577, next0 := 73553422338, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 386400577, next0 := 73553422338, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 4412932417, next0 := 77579954178, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 4412932417, next0 := 77579954178, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_ent_1088 : DagTree :=
  DagTree.entry 3356758400 120062017 73287082498 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625193856, opp0 := 124256321, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625193856, opp0 := 124256321, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 388497473, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 388497473, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 4415029313, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 4415029313, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_1089 : DagTree := DagTree.split p6_ent_1087 76641744514 p6_ent_1088

private noncomputable def p6_ent_1090 : DagTree :=
  DagTree.entry 3356758658 120062273 73287083012 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_ent_1091 : DagTree :=
  DagTree.entry 3356758400 120070208 73287090689 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_ent_1092 : DagTree :=
  DagTree.entry 3356758662 120070465 73287091208 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_1093 : DagTree := DagTree.split p6_ent_1091 76643849089 p6_ent_1092

private noncomputable def p6_sub_1094 : DagTree := DagTree.split p6_ent_1090 76643841670 p6_sub_1093

private noncomputable def p6_sub_1095 : DagTree := DagTree.split p6_sub_1089 76643840898 p6_sub_1094

private noncomputable def p6_sub_1096 : DagTree := DagTree.split p6_sub_1086 76616646725 p6_sub_1095

noncomputable def p6_chunk_1097 : DagTree := p6_sub_1096

private noncomputable def p6_ent_1098 : DagTree :=
  DagTree.entry 3356758678 120070473 73287091232 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_ent_1099 : DagTree :=
  DagTree.entry 3356758670 120071489 73287092240 [(0, .toTable 2)]

private noncomputable def p6_sub_1100 : DagTree := DagTree.split p6_ent_1098 76643849910 p6_ent_1099

private noncomputable def p6_ent_1101 : DagTree :=
  DagTree.entry 3356758912 120086592 73287107585 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_ent_1102 : DagTree :=
  DagTree.entry 3356774784 120070209 73287107074 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210240, opp0 := 124264513, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210240, opp0 := 124264513, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 388505665, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 388505665, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 4415037505, next0 := 77586268674, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 4415037505, next0 := 77586268674, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_sub_1103 : DagTree := DagTree.split p6_ent_1101 76643866497 p6_ent_1102

private noncomputable def p6_sub_1104 : DagTree := DagTree.split p6_sub_1100 76643850910 p6_sub_1103

private noncomputable def p6_ent_1105 : DagTree :=
  DagTree.entry 3356774784 120070720 73287107585 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p6_ent_1106 : DagTree :=
  DagTree.entry 3356775054 120071505 73287108640 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210510, opp0 := 124265809, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210510, opp0 := 124265809, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 388506961, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 388506961, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 4415038801, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 4415038801, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 68839548241, next0 := 142010779680, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969358, opp0 := 68839548241, next0 := 142010779680, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1107 : DagTree := DagTree.split p6_ent_1105 76643882369 p6_ent_1106

private noncomputable def p6_ent_1108 : DagTree :=
  DagTree.entry 3356775062 120071497 73287108640 [(2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210518, opp0 := 124265801, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210518, opp0 := 124265801, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 388506953, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 388506953, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 4415038793, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 4415038793, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 68839548233, next0 := 142010779680, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969366, opp0 := 68839548233, next0 := 142010779680, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1109 : DagTree :=
  DagTree.entry 3356774786 120102977 73287139844 [(0, .toTable 1)]

private noncomputable def p6_ent_1110 : DagTree :=
  DagTree.entry 3356774785 120103488 73287140354 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_sub_1111 : DagTree := DagTree.split p6_ent_1109 76643914630 p6_ent_1110

private noncomputable def p6_sub_1112 : DagTree := DagTree.split p6_ent_1108 76643883702 p6_sub_1111

private noncomputable def p6_sub_1113 : DagTree := DagTree.split p6_sub_1107 76643883694 p6_sub_1112

private noncomputable def p6_sub_1114 : DagTree := DagTree.split p6_sub_1104 76643881858 p6_sub_1113

noncomputable def p6_chunk_1115 : DagTree := p6_sub_1114

noncomputable def p6_node_1116 : DagTree := DagTree.split p6_chunk_1097 76643849870 p6_chunk_1115

noncomputable def p6_node_1117 : DagTree := DagTree.split p6_node_1079 76551650818 p6_node_1116

private noncomputable def p6_ent_1118 : DagTree :=
  DagTree.entry 3356775298 120102981 73287140360 [(1, .toTable 0)]

private noncomputable def p6_ent_1119 : DagTree :=
  DagTree.entry 3356774787 120104512 73287141380 [(0, .toTable 0)]

private noncomputable def p6_sub_1120 : DagTree := DagTree.split p6_ent_1118 76643915658 p6_ent_1119

private noncomputable def p6_ent_1121 : DagTree :=
  DagTree.entry 3356774795 120104516 73287141392 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_ent_1122 : DagTree :=
  DagTree.entry 3356775306 120104005 73287141392 [(0, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_sub_1123 : DagTree := DagTree.split p6_ent_1121 76643916187 p6_ent_1122

private noncomputable def p6_sub_1124 : DagTree := DagTree.split p6_sub_1120 76643916167 p6_sub_1123

private noncomputable def p6_ent_1125 : DagTree :=
  DagTree.entry 3356774787 120169024 73287205892 [(0, .toTable 0)]

private noncomputable def p6_ent_1126 : DagTree :=
  DagTree.entry 3356774795 120169028 73287205904 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_sub_1127 : DagTree := DagTree.split p6_ent_1125 76643980679 p6_ent_1126

private noncomputable def p6_ent_1128 : DagTree :=
  DagTree.entry 3356774811 120170052 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 68839646788, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 68839646788, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1129 : DagTree :=
  DagTree.entry 3356775322 120169541 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210778, opp0 := 124363845, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210778, opp0 := 124363845, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 388604997, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 388604997, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 4415136837, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 4415136837, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 68839646277, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 68839646277, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1130 : DagTree :=
  DagTree.entry 3356775819 120169044 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211275, opp0 := 124363348, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211275, opp0 := 124363348, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 388604500, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 388604500, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 4415136340, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 4415136340, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 68839645780, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 68839645780, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1131 : DagTree := DagTree.split p6_ent_1129 76643982266 p6_ent_1130

private noncomputable def p6_sub_1132 : DagTree := DagTree.split p6_ent_1128 76643981755 p6_sub_1131

private noncomputable def p6_sub_1133 : DagTree := DagTree.split p6_sub_1127 76643980699 p6_sub_1132

private noncomputable def p6_sub_1134 : DagTree := DagTree.split p6_sub_1124 76643916698 p6_sub_1133

noncomputable def p6_chunk_1135 : DagTree := p6_sub_1134

private noncomputable def p6_ent_1136 : DagTree :=
  DagTree.entry 3356840331 120104532 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625275787, opp0 := 124298836, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625275787, opp0 := 124298836, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 388539988, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 388539988, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 4415071828, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 4415071828, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 68839581268, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662912, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034635, opp0 := 68839581268, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1137 : DagTree :=
  DagTree.entry 3356840590 120104273 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276046, opp0 := 124298577, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276046, opp0 := 124298577, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 388539729, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 388539729, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 4415071569, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 4415071569, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 68839581009, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034894, opp0 := 68839581009, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1138 : DagTree := DagTree.split p6_ent_1136 76644047275 p6_ent_1137

private noncomputable def p6_ent_1139 : DagTree :=
  DagTree.entry 3356840598 120104265 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276054, opp0 := 124298569, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276054, opp0 := 124298569, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 388539721, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 388539721, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 4415071561, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 4415071561, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 68839581001, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361034902, opp0 := 68839581001, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1140 : DagTree :=
  DagTree.entry 3356840842 120104021 73287206944 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625276298, opp0 := 124298325, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625276298, opp0 := 124298325, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 388539477, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 388539477, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 4415071317, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 4415071317, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 68839580757, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3361035146, opp0 := 68839580757, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1141 : DagTree := DagTree.split p6_ent_1139 76644047542 p6_ent_1140

private noncomputable def p6_sub_1142 : DagTree := DagTree.split p6_sub_1138 76644047534 p6_sub_1141

private noncomputable def p6_ent_1143 : DagTree :=
  DagTree.entry 3358851712 117969216 73287083009 [(0, .toTable 4), (1, .toTable 4), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p6_ent_1144 : DagTree :=
  DagTree.entry 3358868096 117977408 73287107585 []

private noncomputable def p6_sub_1145 : DagTree := DagTree.split p6_ent_1143 76645934721 p6_ent_1144

private noncomputable def p6_ent_1146 : DagTree :=
  DagTree.entry 3356758400 124256320 73291276801 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625193856, opp0 := 124256321, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625193856, opp0 := 124256321, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 392691776, next0 := 73559712258, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 392691776, next0 := 73559712258, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4419223616, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4419223616, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 68843733056, next0 := 142010753538, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 68843733056, next0 := 142010753538, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1147 : DagTree :=
  DagTree.entry 3356758670 124264769 73291285520 [(0, .toTable 1)]

private noncomputable def p6_ent_1148 : DagTree :=
  DagTree.entry 3356759694 124264785 73291286560 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625195150, opp0 := 124281169, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625195150, opp0 := 124281169, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 392700241, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 392700241, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4419232081, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4419232081, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 68843741521, next0 := 142010779680, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 68843741521, next0 := 142010779680, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1149 : DagTree := DagTree.split p6_ent_1147 76648044190 p6_ent_1148

private noncomputable def p6_sub_1150 : DagTree := DagTree.split p6_ent_1146 76648035201 p6_sub_1149

private noncomputable def p6_sub_1151 : DagTree := DagTree.split p6_sub_1145 76645975681 p6_sub_1150

private noncomputable def p6_sub_1152 : DagTree := DagTree.split p6_sub_1142 76644047786 p6_sub_1151

noncomputable def p6_chunk_1153 : DagTree := p6_sub_1152

noncomputable def p6_node_1154 : DagTree := DagTree.split p6_chunk_1135 76643982763 p6_chunk_1153

private noncomputable def p6_ent_1155 : DagTree :=
  DagTree.entry 3356759702 124264777 73291286560 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625195158, opp0 := 124281161, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625195158, opp0 := 124281161, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 392700233, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 392700233, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4419232073, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4419232073, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 68843741513, next0 := 142010779680, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 68843741513, next0 := 142010779680, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1156 : DagTree :=
  DagTree.entry 3356774784 124264512 73291301377 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210240, opp0 := 124264513, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210240, opp0 := 124264513, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 392699968, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 392699968, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4419231808, next0 := 77586268674, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4419231808, next0 := 77586268674, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 68843741248, next0 := 142010778114, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 68843741248, next0 := 142010778114, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1157 : DagTree := DagTree.split p6_ent_1155 76648046262 p6_ent_1156

private noncomputable def p6_ent_1158 : DagTree :=
  DagTree.entry 3356774785 124297280 73291334146 [(1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210241, opp0 := 124362816, next0 := 73559835138, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210241, opp0 := 124362816, next0 := 73559835138, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 392732736, next0 := 73559835138, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 392732736, next0 := 73559835138, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 4419264576, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 4419264576, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 68843774016, next0 := 142010876418, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 68843774016, next0 := 142010876418, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1159 : DagTree :=
  DagTree.entry 3356774787 124297792 73291334660 [(0, .toTable 0)]

private noncomputable def p6_sub_1160 : DagTree := DagTree.split p6_ent_1158 76648108931 p6_ent_1159

private noncomputable def p6_sub_1161 : DagTree := DagTree.split p6_sub_1157 76648076161 p6_sub_1160

private noncomputable def p6_ent_1162 : DagTree :=
  DagTree.entry 3356774795 124297796 73291334672 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_ent_1163 : DagTree :=
  DagTree.entry 3356774811 124298820 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 68843775556, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 68843775556, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1164 : DagTree := DagTree.split p6_ent_1162 76648109467 p6_ent_1163

private noncomputable def p6_ent_1165 : DagTree :=
  DagTree.entry 3356775322 124298309 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210778, opp0 := 124363845, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210778, opp0 := 124363845, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 392733765, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 392733765, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4419265605, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4419265605, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 68843775045, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 68843775045, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1166 : DagTree :=
  DagTree.entry 3356775819 124297812 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625211275, opp0 := 124363348, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625211275, opp0 := 124363348, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 392733268, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 392733268, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4419265108, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4419265108, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 68843774548, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2662912, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 68843774548, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5592543, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1167 : DagTree :=
  DagTree.entry 3356774811 124363332 73291400224 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625210267, opp0 := 124364356, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4792320, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3463135, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 68843840068, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2728448, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 68843840068, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5527007, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1168 : DagTree := DagTree.split p6_ent_1166 76648111531 p6_ent_1167

private noncomputable def p6_sub_1169 : DagTree := DagTree.split p6_ent_1165 76648111034 p6_sub_1168

private noncomputable def p6_sub_1170 : DagTree := DagTree.split p6_sub_1164 76648110523 p6_sub_1169

private noncomputable def p6_sub_1171 : DagTree := DagTree.split p6_sub_1161 76648109447 p6_sub_1170

noncomputable def p6_chunk_1172 : DagTree := p6_sub_1171

private noncomputable def p6_ent_1173 : DagTree :=
  DagTree.entry 3357299854 123773777 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625735310, opp0 := 123839313, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625735310, opp0 := 123839313, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 392209233, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 392209233, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 4418741073, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 4418741073, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 68843250513, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365390, opp0 := 68843250513, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1174 : DagTree :=
  DagTree.entry 3357299914 123773717 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625735370, opp0 := 123839253, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3625735370, opp0 := 123839253, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 392209173, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 392209173, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 4418741013, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 4418741013, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 68843250453, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3357365450, opp0 := 68843250453, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1175 : DagTree := DagTree.split p6_ent_1173 76648635566 p6_ent_1174

private noncomputable def p6_ent_1176 : DagTree :=
  DagTree.entry 3390312960 86507968 73287083009 [(0, .toTable 5), (1, .toTable 5), (2, .toTable 2), (3, .toTable 5), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p6_ent_1177 : DagTree :=
  DagTree.entry 3390329344 86516160 73287107585 [(2, .toTable 5)]

private noncomputable def p6_sub_1178 : DagTree := DagTree.split p6_ent_1176 76677395969 p6_ent_1177

private noncomputable def p6_sub_1179 : DagTree := DagTree.split p6_sub_1175 76648635626 p6_sub_1178

private noncomputable def p6_ent_1180 : DagTree :=
  DagTree.entry 3390337032 86540359 73287139472 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p6_ent_1181 : DagTree :=
  DagTree.entry 3390337536 86540737 73287140354 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toTable 3), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p6_sub_1182 : DagTree := DagTree.split p6_ent_1180 76677476504 p6_ent_1181

private noncomputable def p6_ent_1183 : DagTree :=
  DagTree.entry 3390328839 90742872 73291333792 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764295, opp0 := 90808408, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658764295, opp0 := 90808408, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 359178328, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 359178328, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 4385710168, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 4385710168, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 68810219608, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 68810219608, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_ent_1184 : DagTree :=
  DagTree.entry 3390337538 90735041 73291334660 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p6_ent_1185 : DagTree :=
  DagTree.entry 3390337542 90736065 73291335688 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 90801601, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 90801601, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 359171521, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 359171521, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 4385703361, next0 := 77586368520, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 4385703361, next0 := 77586368520, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 68810212801, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2654208, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 68810212801, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5601247, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p6_sub_1186 : DagTree := DagTree.split p6_ent_1184 76681672198 p6_ent_1185

private noncomputable def p6_sub_1187 : DagTree := DagTree.split p6_ent_1183 76681662631 p6_sub_1186

private noncomputable def p6_sub_1188 : DagTree := DagTree.split p6_sub_1182 76677477890 p6_sub_1187

private noncomputable def p6_sub_1189 : DagTree := DagTree.split p6_sub_1179 76677436929 p6_sub_1188

noncomputable def p6_chunk_1190 : DagTree := p6_sub_1189

noncomputable def p6_node_1191 : DagTree := DagTree.split p6_chunk_1172 76648175035 p6_chunk_1190

noncomputable def p6_node_1192 : DagTree := DagTree.split p6_node_1154 76648046254 p6_node_1191

noncomputable def p6_node_1193 : DagTree := DagTree.split p6_node_1117 76643915139 p6_node_1192

noncomputable def p6_node_1194 : DagTree := DagTree.split p6_node_1044 76313091306 p6_node_1193

noncomputable def p6_node_1195 : DagTree := DagTree.split p6_node_895 75748499706 p6_node_1194

noncomputable def p6_node_1196 : DagTree := DagTree.split p6_node_596 75285038785 p6_node_1195

noncomputable def part_6 : DagTree := p6_node_1196

end LeanC4PL.Exports.B7x5Draw1
