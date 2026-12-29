import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p21_ent_0 : DagTree :=
  DagTree.entry 3239354693 206194692226 279244309000 [(0, .toTable 3)]

private noncomputable def p21_ent_1 : DagTree :=
  DagTree.entry 3239354562 206198820865 279248437508 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 0), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p21_sub_2 : DagTree := DagTree.split p21_ent_0 282483663693 p21_ent_1

private noncomputable def p21_ent_3 : DagTree :=
  DagTree.entry 3239354693 206198820994 279248437768 [(0, .toTable 5)]

private noncomputable def p21_ent_4 : DagTree :=
  DagTree.entry 3239354818 206198820869 279248437768 []

private noncomputable def p21_sub_5 : DagTree := DagTree.split p21_ent_3 282487792461 p21_ent_4

private noncomputable def p21_sub_6 : DagTree := DagTree.split p21_sub_2 282487792070 p21_sub_5

private noncomputable def p21_ent_7 : DagTree :=
  DagTree.entry 3239354561 206198886400 279248503042 [(0, .toTable 0), (1, .toTable 4), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p21_ent_8 : DagTree :=
  DagTree.entry 3239354565 206198886402 279248503048 [(0, .toTable 4), (1, .toTable 4), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p21_sub_9 : DagTree := DagTree.split p21_ent_7 282487857603 p21_ent_8

private noncomputable def p21_ent_10 : DagTree :=
  DagTree.entry 3239354566 206198886401 279248503048 [(0, .toTable 4), (1, .toTable 4), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_ent_11 : DagTree :=
  DagTree.entry 3239421249 206198821506 279248504836 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p21_sub_12 : DagTree := DagTree.split p21_ent_10 282487857614 p21_ent_11

private noncomputable def p21_sub_13 : DagTree := DagTree.split p21_sub_9 282487857613 p21_sub_12

private noncomputable def p21_sub_14 : DagTree := DagTree.split p21_sub_6 282487792586 p21_sub_13

noncomputable def p21_chunk_15 : DagTree := p21_sub_14

private noncomputable def p21_ent_16 : DagTree :=
  DagTree.entry 3243548737 206194626944 279248437762 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310657601, opp0 := 206194692480, next0 := 279315612162, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310657601, opp0 := 206194692480, next0 := 279315612162, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toMirror 6)]

private noncomputable def p21_ent_17 : DagTree :=
  DagTree.entry 3243548741 206194626946 279248437768 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310657605, opp0 := 206194692482, next0 := 279315612168, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310657605, opp0 := 206194692482, next0 := 279315612168, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toMirror 6)]

private noncomputable def p21_sub_18 : DagTree := DagTree.split p21_ent_16 282491986499 p21_ent_17

private noncomputable def p21_ent_19 : DagTree :=
  DagTree.entry 3243548757 206194626954 279248437792 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310657621, opp0 := 206194692490, next0 := 279315612192, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310657621, opp0 := 206194692490, next0 := 279315612192, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_20 : DagTree :=
  DagTree.entry 3243549761 206194627456 279248439298 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310658625, opp0 := 206194692992, next0 := 279315613698, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310658625, opp0 := 206194692992, next0 := 279315613698, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toMirror 6)]

private noncomputable def p21_sub_21 : DagTree := DagTree.split p21_ent_19 282491986549 p21_ent_20

private noncomputable def p21_sub_22 : DagTree := DagTree.split p21_sub_18 282491986509 p21_sub_21

private noncomputable def p21_ent_23 : DagTree :=
  DagTree.entry 3243549765 206194627458 279248439304 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310658629, opp0 := 206194692994, next0 := 279315613704, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310658629, opp0 := 206194692994, next0 := 279315613704, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toMirror 6)]

private noncomputable def p21_ent_24 : DagTree :=
  DagTree.entry 3243549781 206194627466 279248439328 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310658645, opp0 := 206194693002, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310658645, opp0 := 206194693002, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_25 : DagTree := DagTree.split p21_ent_23 282491989069 p21_ent_24

private noncomputable def p21_ent_26 : DagTree :=
  DagTree.entry 3243548997 206194692234 279248503312 [(0, .toTable 1), (1, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p21_ent_27 : DagTree :=
  DagTree.entry 3243549013 206194692746 279248503840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310657877, opp0 := 206194693770, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310657877, opp0 := 206194693770, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_28 : DagTree :=
  DagTree.entry 3243549509 206194692250 279248503840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310658373, opp0 := 206194693274, next0 := 279315613728, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3310658373, opp0 := 206194693274, next0 := 279315613728, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_sub_29 : DagTree := DagTree.split p21_ent_27 282492052853 p21_ent_28

private noncomputable def p21_sub_30 : DagTree := DagTree.split p21_ent_26 282492052309 p21_sub_29

private noncomputable def p21_sub_31 : DagTree := DagTree.split p21_sub_25 282491989109 p21_sub_30

private noncomputable def p21_sub_32 : DagTree := DagTree.split p21_sub_22 282491989059 p21_sub_31

noncomputable def p21_chunk_33 : DagTree := p21_sub_32

noncomputable def p21_node_34 : DagTree := DagTree.split p21_chunk_15 282487926085 p21_chunk_33

private noncomputable def p21_ent_35 : DagTree :=
  DagTree.entry 3243550017 206194692738 279248504836 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3310658881, opp0 := 210489660034, next0 := 283610580996, footprint := 65, threats := ⟨206158430211, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3310658881, opp0 := 210489660034, next0 := 283610580996, footprint := 62, threats := ⟨3272356032, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_36 : DagTree :=
  DagTree.entry 3306463426 206198821121 279315546628 [(4, .toTable 5)]

private noncomputable def p21_sub_37 : DagTree := DagTree.split p21_ent_35 282492054853 p21_ent_36

private noncomputable def p21_ent_38 : DagTree :=
  DagTree.entry 3306463429 206198886410 279315611920 [(4, .toTable 5)]

private noncomputable def p21_ent_39 : DagTree :=
  DagTree.entry 3306463430 206198886409 279315611920 [(4, .toTable 5)]

private noncomputable def p21_sub_40 : DagTree := DagTree.split p21_ent_38 282622075349 p21_ent_39

private noncomputable def p21_sub_41 : DagTree := DagTree.split p21_sub_37 282622010054 p21_sub_40

private noncomputable def p21_ent_42 : DagTree :=
  DagTree.entry 3306463425 206198886656 279315612162 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p21_ent_43 : DagTree :=
  DagTree.entry 3306463429 206198886658 279315612168 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p21_sub_44 : DagTree := DagTree.split p21_ent_42 282622075587 p21_ent_43

private noncomputable def p21_ent_45 : DagTree :=
  DagTree.entry 3306463430 206198886657 279315612168 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 35)))]

private noncomputable def p21_ent_46 : DagTree :=
  DagTree.entry 3325318656 206309990848 279445571585 []

private noncomputable def p21_ent_47 : DagTree :=
  DagTree.entry 3357365450 206278009621 279445637152 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3625800906, opp0 := 206282203925, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3625800906, opp0 := 206282203925, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361559754, opp0 := 206546445077, next0 := 279718266912, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 3361559754, opp0 := 206546445077, next0 := 279718266912, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3361559754, opp0 := 210572976917, next0 := 283744798752, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3361559754, opp0 := 210572976917, next0 := 283744798752, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p21_sub_48 : DagTree := DagTree.split p21_ent_46 282770890241 p21_ent_47

private noncomputable def p21_sub_49 : DagTree := DagTree.split p21_ent_45 282622075598 p21_sub_48

private noncomputable def p21_sub_50 : DagTree := DagTree.split p21_sub_44 282622075597 p21_sub_49

private noncomputable def p21_sub_51 : DagTree := DagTree.split p21_sub_41 282622075350 p21_sub_50

noncomputable def p21_chunk_52 : DagTree := p21_sub_51

private noncomputable def p21_ent_53 : DagTree :=
  DagTree.entry 3390321153 206244938176 279445521410 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p21_ent_54 : DagTree :=
  DagTree.entry 3390321157 206244938178 279445521416 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 5), (4, .toTable 2), (5, .toTable 3), (6, .toMirror 6)]

private noncomputable def p21_sub_55 : DagTree := DagTree.split p21_ent_53 282835842563 p21_ent_54

private noncomputable def p21_ent_56 : DagTree :=
  DagTree.entry 3390321173 206244938186 279445521440 [(1, .toTable 2), (3, .toTable 5), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_ent_57 : DagTree :=
  DagTree.entry 3390321155 206244939200 279445522436 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_58 : DagTree := DagTree.split p21_ent_56 282835842613 p21_ent_57

private noncomputable def p21_sub_59 : DagTree := DagTree.split p21_sub_55 282835842573 p21_sub_58

private noncomputable def p21_ent_60 : DagTree :=
  DagTree.entry 3390321165 206244939202 279445522448 [(0, .toTable 2), (3, .toTable 5), (4, .toTable 2), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_ent_61 : DagTree :=
  DagTree.entry 3390337549 206244939218 279445538848 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_62 : DagTree := DagTree.split p21_ent_60 282835843613 p21_ent_61

private noncomputable def p21_ent_63 : DagTree :=
  DagTree.entry 3390337557 206244939210 279445538848 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_64 : DagTree :=
  DagTree.entry 3390321155 206249132480 279449715716 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (1, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_ent_65 : DagTree :=
  DagTree.entry 3390321159 206249133504 279449716744 [(0, .toTable 0)]

private noncomputable def p21_sub_66 : DagTree := DagTree.split p21_ent_64 282840036871 p21_ent_65

private noncomputable def p21_sub_67 : DagTree := DagTree.split p21_ent_63 282835876405 p21_sub_66

private noncomputable def p21_sub_68 : DagTree := DagTree.split p21_sub_62 282835876397 p21_sub_67

private noncomputable def p21_sub_69 : DagTree := DagTree.split p21_sub_59 282835843591 p21_sub_68

noncomputable def p21_chunk_70 : DagTree := p21_sub_69

noncomputable def p21_node_71 : DagTree := DagTree.split p21_chunk_52 282803002602 p21_chunk_70

noncomputable def p21_node_72 : DagTree := DagTree.split p21_node_34 282492053349 p21_node_71

private noncomputable def p21_ent_73 : DagTree :=
  DagTree.entry 3390321175 206249133512 279449716768 [(4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268228119, opp0 := 210544100808, next0 := 558622591008, footprint := 20, threats := ⟨50343936, 2131072, 4224, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268228119, opp0 := 210544100808, next0 := 558622591008, footprint := 107, threats := ⟨209380442307, 6124383, 794691, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_74 : DagTree :=
  DagTree.entry 3390328839 206249140296 279449731216 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p21_sub_75 : DagTree := DagTree.split p21_ent_73 282840037943 p21_ent_74

private noncomputable def p21_ent_76 : DagTree :=
  DagTree.entry 3390329280 206249172993 279449764354 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p21_ent_77 : DagTree :=
  DagTree.entry 3390329542 206249174273 279449765896 [(0, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (4, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544141569, next0 := 558622640136, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544141569, next0 := 558622640136, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_78 : DagTree := DagTree.split p21_ent_76 282840093634 p21_ent_77

private noncomputable def p21_sub_79 : DagTree := DagTree.split p21_sub_75 282840060055 p21_sub_78

private noncomputable def p21_ent_80 : DagTree :=
  DagTree.entry 3260313607 206647623872 279718199560 []

private noncomputable def p21_ent_81 : DagTree :=
  DagTree.entry 3260314119 206647624128 279718200328 [(0, .toTable 0)]

private noncomputable def p21_sub_82 : DagTree := DagTree.split p21_ent_80 282978513167 p21_ent_81

private noncomputable def p21_ent_83 : DagTree :=
  DagTree.entry 3260314135 206647624136 279718200352 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_84 : DagTree :=
  DagTree.entry 3260314139 206647624132 279718200352 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_85 : DagTree :=
  DagTree.entry 3260315159 206647689672 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249751, opp0 := 210942656968, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850249751, opp0 := 210942656968, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_86 : DagTree := DagTree.split p21_ent_84 282978514491 p21_ent_85

private noncomputable def p21_sub_87 : DagTree := DagTree.split p21_ent_83 282978514487 p21_sub_86

private noncomputable def p21_sub_88 : DagTree := DagTree.split p21_sub_82 282978514447 p21_sub_87

private noncomputable def p21_sub_89 : DagTree := DagTree.split p21_sub_79 282840095438 p21_sub_88

noncomputable def p21_chunk_90 : DagTree := p21_sub_89

private noncomputable def p21_ent_91 : DagTree :=
  DagTree.entry 3260315163 206647689668 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249755, opp0 := 210942656964, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850249755, opp0 := 210942656964, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_92 : DagTree :=
  DagTree.entry 3260379671 206647625160 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314263, opp0 := 210942592456, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850314263, opp0 := 210942592456, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_93 : DagTree := DagTree.split p21_ent_91 282978582075 p21_ent_92

private noncomputable def p21_ent_94 : DagTree :=
  DagTree.entry 3260379675 206647625156 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314267, opp0 := 210942592452, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850314267, opp0 := 210942592452, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_95 : DagTree :=
  DagTree.entry 3260380677 206647624130 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315269, opp0 := 210942591426, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850315269, opp0 := 210942591426, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_96 : DagTree := DagTree.split p21_ent_94 282978646587 p21_ent_95

private noncomputable def p21_sub_97 : DagTree := DagTree.split p21_sub_93 282978646583 p21_sub_96

private noncomputable def p21_ent_98 : DagTree :=
  DagTree.entry 3260380678 206647624129 279718266888 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315270, opp0 := 210942591425, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850315270, opp0 := 210942591425, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_99 : DagTree :=
  DagTree.entry 3260380683 206647624148 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315275, opp0 := 210942591444, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11850315275, opp0 := 210942591444, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_100 : DagTree := DagTree.split p21_ent_98 282978647566 p21_ent_99

private noncomputable def p21_ent_101 : DagTree :=
  DagTree.entry 3279249480 206628753431 279718264992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11869184072, opp0 := 210923720727, next0 := 292603166880, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11869184072, opp0 := 210923720727, next0 := 292603166880, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_102 : DagTree :=
  DagTree.entry 3279249484 206628753811 279718265376 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11869184076, opp0 := 210923721107, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11869184076, opp0 := 210923721107, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_103 : DagTree :=
  DagTree.entry 3279250508 206628754323 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11869185100, opp0 := 210923721619, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11869185100, opp0 := 210923721619, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_104 : DagTree := DagTree.split p21_ent_102 282997514860 p21_ent_103

private noncomputable def p21_sub_105 : DagTree := DagTree.split p21_ent_101 282997514472 p21_sub_104

private noncomputable def p21_sub_106 : DagTree := DagTree.split p21_sub_100 282978647595 p21_sub_105

private noncomputable def p21_sub_107 : DagTree := DagTree.split p21_sub_97 282978647565 p21_sub_106

noncomputable def p21_chunk_108 : DagTree := p21_sub_107

noncomputable def p21_node_109 : DagTree := DagTree.split p21_chunk_90 282978582071 p21_chunk_108

private noncomputable def p21_ent_110 : DagTree :=
  DagTree.entry 3390337537 206513373632 279713973250 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_111 : DagTree :=
  DagTree.entry 3390337541 206513373634 279713973256 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_112 : DagTree := DagTree.split p21_ent_110 283104310787 p21_ent_111

private noncomputable def p21_ent_113 : DagTree :=
  DagTree.entry 3390337557 206513373642 279713973280 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_114 : DagTree :=
  DagTree.entry 3390337539 206513374656 279713974276 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_115 : DagTree := DagTree.split p21_ent_113 283104310837 p21_ent_114

private noncomputable def p21_sub_116 : DagTree := DagTree.split p21_sub_112 283104310797 p21_sub_115

private noncomputable def p21_ent_117 : DagTree :=
  DagTree.entry 3390337549 206513374658 279713974288 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_118 : DagTree :=
  DagTree.entry 3390337539 206517567936 279718167556 [(2, .toTable 0)]

private noncomputable def p21_sub_119 : DagTree := DagTree.split p21_ent_117 283104311837 p21_ent_118

private noncomputable def p21_ent_120 : DagTree :=
  DagTree.entry 3390337559 206517568968 279718168608 [(2, .toTable 2)]

private noncomputable def p21_ent_121 : DagTree :=
  DagTree.entry 3390329542 206517608705 279718200328 [(0, .toTable 6), (1, .toTable 2), (2, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210812576001, next0 := 558891074568, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210812576001, next0 := 558891074568, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_122 : DagTree :=
  DagTree.entry 3390337543 206517600704 279718200328 [(0, .toTable 0)]

private noncomputable def p21_sub_123 : DagTree := DagTree.split p21_ent_121 283108529870 p21_ent_122

private noncomputable def p21_sub_124 : DagTree := DagTree.split p21_ent_120 283108506167 p21_sub_123

private noncomputable def p21_sub_125 : DagTree := DagTree.split p21_sub_119 283108505095 p21_sub_124

private noncomputable def p21_sub_126 : DagTree := DagTree.split p21_sub_116 283104311815 p21_sub_125

noncomputable def p21_chunk_127 : DagTree := p21_sub_126

private noncomputable def p21_ent_128 : DagTree :=
  DagTree.entry 3390337559 206517600712 279718200352 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268244503, opp0 := 210812568008, next0 := 558891074592, footprint := 6, threats := ⟨12480, 1032, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 278268244503, opp0 := 210812568008, next0 := 558891074592, footprint := 121, threats := ⟨209430773763, 8254423, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_129 : DagTree :=
  DagTree.entry 3390330566 206517674241 279718266888 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685297862, opp0 := 206517674249, next0 := 284013234192, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7685297862, opp0 := 206517674249, next0 := 284013234192, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p21_sub_130 : DagTree := DagTree.split p21_ent_128 283108537911 p21_ent_129

private noncomputable def p21_ent_131 : DagTree :=
  DagTree.entry 3390338583 206517666248 279718266912 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p21_ent_132 : DagTree :=
  DagTree.entry 3390395078 206517609729 279718266888 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685362374, opp0 := 206517609737, next0 := 284013234192, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7685362374, opp0 := 206517609737, next0 := 284013234192, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toMirror 6)]

private noncomputable def p21_sub_133 : DagTree := DagTree.split p21_ent_131 283108605495 p21_ent_132

private noncomputable def p21_sub_134 : DagTree := DagTree.split p21_sub_130 283108597454 p21_sub_133

private noncomputable def p21_ent_135 : DagTree :=
  DagTree.entry 3390403095 206517601736 279718266912 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p21_ent_136 : DagTree :=
  DagTree.entry 3392496151 206515508680 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11982430743, opp0 := 210810475976, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11982430743, opp0 := 210810475976, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_137 : DagTree := DagTree.split p21_ent_135 283108670007 p21_ent_136

private noncomputable def p21_ent_138 : DagTree :=
  DagTree.entry 3396690062 206511314769 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11986624654, opp0 := 210806282065, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11986624654, opp0 := 210806282065, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_139 : DagTree :=
  DagTree.entry 3456893187 206446789312 279713944580 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_ent_140 : DagTree :=
  DagTree.entry 3461087495 206446790344 279718139920 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_141 : DagTree := DagTree.split p21_ent_139 283170837767 p21_ent_140

private noncomputable def p21_sub_142 : DagTree := DagTree.split p21_ent_138 283114956974 p21_sub_141

private noncomputable def p21_sub_143 : DagTree := DagTree.split p21_sub_137 283110763063 p21_sub_142

private noncomputable def p21_sub_144 : DagTree := DagTree.split p21_sub_134 283108661966 p21_sub_143

noncomputable def p21_chunk_145 : DagTree := p21_sub_144

noncomputable def p21_node_146 : DagTree := DagTree.split p21_chunk_127 283108537871 p21_chunk_145

noncomputable def p21_node_147 : DagTree := DagTree.split p21_node_109 282997517420 p21_node_146

noncomputable def p21_node_148 : DagTree := DagTree.split p21_node_72 282840037903 p21_node_147

private noncomputable def p21_ent_149 : DagTree :=
  DagTree.entry 3461088512 206446789312 279718139905 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278338995456, opp0 := 210741756608, next0 := 558891014145, footprint := 5, threats := ⟨12291, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 278338995456, opp0 := 210741756608, next0 := 558891014145, footprint := 122, threats := ⟨209430773952, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_150 : DagTree :=
  DagTree.entry 3461088514 206446789313 279718139908 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278338995458, opp0 := 210741756609, next0 := 558891014148, footprint := 5, threats := ⟨12291, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 278338995458, opp0 := 210741756609, next0 := 558891014148, footprint := 122, threats := ⟨209430773952, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_151 : DagTree := DagTree.split p21_ent_149 283179228417 p21_ent_150

private noncomputable def p21_ent_152 : DagTree :=
  DagTree.entry 3528750598 206379254209 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685190, opp0 := 210674221505, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118685190, opp0 := 210674221505, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_153 : DagTree :=
  DagTree.entry 3528750614 206379254217 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685206, opp0 := 210674221513, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118685206, opp0 := 210674221513, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_154 : DagTree := DagTree.split p21_ent_152 283247017486 p21_ent_153

private noncomputable def p21_sub_155 : DagTree := DagTree.split p21_sub_151 283179228422 p21_sub_154

private noncomputable def p21_ent_156 : DagTree :=
  DagTree.entry 3528750618 206379254213 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685210, opp0 := 210674221509, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118685210, opp0 := 210674221509, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_157 : DagTree :=
  DagTree.entry 3528814594 206379188417 279718265092 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p21_sub_158 : DagTree := DagTree.split p21_ent_156 283247017530 p21_ent_157

private noncomputable def p21_ent_159 : DagTree :=
  DagTree.entry 3528814602 206379188421 279718265104 [(1, .toTable 1)]

private noncomputable def p21_ent_160 : DagTree :=
  DagTree.entry 3528815106 206379188673 279718265860 [(1, .toTable 0)]

private noncomputable def p21_sub_161 : DagTree := DagTree.split p21_ent_159 283247079706 p21_ent_160

private noncomputable def p21_sub_162 : DagTree := DagTree.split p21_sub_158 283247079686 p21_sub_161

private noncomputable def p21_sub_163 : DagTree := DagTree.split p21_sub_155 283247017526 p21_sub_162

noncomputable def p21_chunk_164 : DagTree := p21_sub_163

private noncomputable def p21_ent_165 : DagTree :=
  DagTree.entry 3528815114 206379188677 279718265872 [(1, .toTable 0)]

private noncomputable def p21_ent_166 : DagTree :=
  DagTree.entry 3528815110 206379189697 279718266888 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749702, opp0 := 210674156993, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118749702, opp0 := 210674156993, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_167 : DagTree := DagTree.split p21_ent_165 283247080986 p21_ent_166

private noncomputable def p21_ent_168 : DagTree :=
  DagTree.entry 3528815126 206379189705 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749718, opp0 := 210674157001, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118749718, opp0 := 210674157001, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_169 : DagTree :=
  DagTree.entry 3528815130 206379189701 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749722, opp0 := 210674156997, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118749722, opp0 := 210674156997, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_170 : DagTree := DagTree.split p21_ent_168 283247082038 p21_ent_169

private noncomputable def p21_sub_171 : DagTree := DagTree.split p21_sub_167 283247081998 p21_sub_170

private noncomputable def p21_ent_172 : DagTree :=
  DagTree.entry 3528815132 206379189699 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749724, opp0 := 210674156995, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12118749724, opp0 := 210674156995, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_173 : DagTree :=
  DagTree.entry 3627287169 206276399424 279713948674 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_sub_174 : DagTree := DagTree.split p21_ent_172 283247082044 p21_ent_173

private noncomputable def p21_ent_175 : DagTree :=
  DagTree.entry 3627287173 206276399426 279713948680 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_ent_176 : DagTree :=
  DagTree.entry 3627287174 206276399425 279713948680 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_ent_177 : DagTree :=
  DagTree.entry 3627287189 206276399434 279713948704 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_sub_178 : DagTree := DagTree.split p21_ent_176 283341235854 p21_ent_177

private noncomputable def p21_sub_179 : DagTree := DagTree.split p21_ent_175 283341235853 p21_sub_178

private noncomputable def p21_sub_180 : DagTree := DagTree.split p21_sub_174 283341235843 p21_sub_179

private noncomputable def p21_sub_181 : DagTree := DagTree.split p21_sub_171 283247082042 p21_sub_180

noncomputable def p21_chunk_182 : DagTree := p21_sub_181

noncomputable def p21_node_183 : DagTree := DagTree.split p21_chunk_164 283247080966 p21_chunk_182

private noncomputable def p21_ent_184 : DagTree :=
  DagTree.entry 3627287190 206276399433 279713948704 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_185 : DagTree :=
  DagTree.entry 3627287194 206276399429 279713948704 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_sub_186 : DagTree := DagTree.split p21_ent_184 283341235894 p21_ent_185

private noncomputable def p21_ent_187 : DagTree :=
  DagTree.entry 3627287196 206276399427 279713948704 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p21_ent_188 : DagTree :=
  DagTree.entry 3627287171 206276400448 279713949700 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_sub_189 : DagTree := DagTree.split p21_ent_187 283341235900 p21_ent_188

private noncomputable def p21_sub_190 : DagTree := DagTree.split p21_sub_186 283341235898 p21_sub_189

private noncomputable def p21_ent_191 : DagTree :=
  DagTree.entry 3627287179 206276400452 279713949712 [(0, .toTable 2), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_192 : DagTree :=
  DagTree.entry 3627287181 206276400450 279713949712 [(0, .toTable 2), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_sub_193 : DagTree := DagTree.split p21_ent_191 283341236891 p21_ent_192

private noncomputable def p21_ent_194 : DagTree :=
  DagTree.entry 3627287182 206276400449 279713949712 [(0, .toTable 2)]

private noncomputable def p21_ent_195 : DagTree :=
  DagTree.entry 3627295371 206276400468 279713957920 []

private noncomputable def p21_ent_196 : DagTree :=
  DagTree.entry 3627295373 206276400466 279713957920 []

private noncomputable def p21_sub_197 : DagTree := DagTree.split p21_ent_195 283341253291 p21_ent_196

private noncomputable def p21_sub_198 : DagTree := DagTree.split p21_ent_194 283341236894 p21_sub_197

private noncomputable def p21_sub_199 : DagTree := DagTree.split p21_sub_193 283341236893 p21_sub_198

private noncomputable def p21_sub_200 : DagTree := DagTree.split p21_sub_190 283341236871 p21_sub_199

noncomputable def p21_chunk_201 : DagTree := p21_sub_200

private noncomputable def p21_ent_202 : DagTree :=
  DagTree.entry 3627295374 206276400465 279713957920 []

private noncomputable def p21_ent_203 : DagTree :=
  DagTree.entry 3627295381 206276400458 279713957920 []

private noncomputable def p21_sub_204 : DagTree := DagTree.split p21_ent_202 283341253294 p21_ent_203

private noncomputable def p21_ent_205 : DagTree :=
  DagTree.entry 3627295382 206276400457 279713957920 []

private noncomputable def p21_ent_206 : DagTree :=
  DagTree.entry 3627295386 206276400453 279713957920 []

private noncomputable def p21_sub_207 : DagTree := DagTree.split p21_ent_205 283341253302 p21_ent_206

private noncomputable def p21_sub_208 : DagTree := DagTree.split p21_sub_204 283341253301 p21_sub_207

private noncomputable def p21_ent_209 : DagTree :=
  DagTree.entry 3627295388 206276400451 279713957920 []

private noncomputable def p21_ent_210 : DagTree :=
  DagTree.entry 3627296394 206276399445 279713957920 []

private noncomputable def p21_sub_211 : DagTree := DagTree.split p21_ent_209 283341253308 p21_ent_210

private noncomputable def p21_ent_212 : DagTree :=
  DagTree.entry 3627296396 206276399443 279713957920 []

private noncomputable def p21_ent_213 : DagTree :=
  DagTree.entry 3627296404 206276399435 279713957920 []

private noncomputable def p21_ent_214 : DagTree :=
  DagTree.entry 3627287171 206280593728 279718142980 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_sub_215 : DagTree := DagTree.split p21_ent_213 283341254324 p21_ent_214

private noncomputable def p21_sub_216 : DagTree := DagTree.split p21_ent_212 283341254316 p21_sub_215

private noncomputable def p21_sub_217 : DagTree := DagTree.split p21_sub_211 283341254314 p21_sub_216

private noncomputable def p21_sub_218 : DagTree := DagTree.split p21_sub_208 283341253306 p21_sub_217

noncomputable def p21_chunk_219 : DagTree := p21_sub_218

noncomputable def p21_node_220 : DagTree := DagTree.split p21_chunk_201 283341253293 p21_chunk_219

noncomputable def p21_node_221 : DagTree := DagTree.split p21_node_183 283341235893 p21_node_220

private noncomputable def p21_ent_222 : DagTree :=
  DagTree.entry 3627287179 206280593732 279718142992 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_223 : DagTree :=
  DagTree.entry 3627287181 206280593730 279718142992 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_sub_224 : DagTree := DagTree.split p21_ent_222 283345430171 p21_ent_223

private noncomputable def p21_ent_225 : DagTree :=
  DagTree.entry 3627287182 206280593729 279718142992 [(0, .toTable 1)]

private noncomputable def p21_ent_226 : DagTree :=
  DagTree.entry 3627287175 206280594752 279718144008 [(0, .toTable 0)]

private noncomputable def p21_sub_227 : DagTree := DagTree.split p21_ent_225 283345430174 p21_ent_226

private noncomputable def p21_sub_228 : DagTree := DagTree.split p21_sub_224 283345430173 p21_sub_227

private noncomputable def p21_ent_229 : DagTree :=
  DagTree.entry 3627287191 206280594760 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221783, opp0 := 210575562056, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217221783, opp0 := 210575562056, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_230 : DagTree :=
  DagTree.entry 3627287195 206280594756 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221787, opp0 := 210575562052, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217221787, opp0 := 210575562052, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_231 : DagTree := DagTree.split p21_ent_229 283345431223 p21_ent_230

private noncomputable def p21_ent_232 : DagTree :=
  DagTree.entry 3627287197 206280594754 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221789, opp0 := 210575562050, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217221789, opp0 := 210575562050, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_233 : DagTree :=
  DagTree.entry 3627288203 206280593748 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222795, opp0 := 210575561044, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222795, opp0 := 210575561044, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_234 : DagTree :=
  DagTree.entry 3627288205 206280593746 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222797, opp0 := 210575561042, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222797, opp0 := 210575561042, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_235 : DagTree := DagTree.split p21_ent_233 283345432235 p21_ent_234

private noncomputable def p21_sub_236 : DagTree := DagTree.split p21_ent_232 283345431229 p21_sub_235

private noncomputable def p21_sub_237 : DagTree := DagTree.split p21_sub_231 283345431227 p21_sub_236

private noncomputable def p21_sub_238 : DagTree := DagTree.split p21_sub_228 283345431183 p21_sub_237

noncomputable def p21_chunk_239 : DagTree := p21_sub_238

private noncomputable def p21_ent_240 : DagTree :=
  DagTree.entry 3627288206 206280593745 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222798, opp0 := 210575561041, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222798, opp0 := 210575561041, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_241 : DagTree :=
  DagTree.entry 3627288213 206280593738 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222805, opp0 := 210575561034, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222805, opp0 := 210575561034, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_242 : DagTree := DagTree.split p21_ent_240 283345432238 p21_ent_241

private noncomputable def p21_ent_243 : DagTree :=
  DagTree.entry 3627288214 206280593737 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222806, opp0 := 210575561033, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222806, opp0 := 210575561033, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_244 : DagTree :=
  DagTree.entry 3627288218 206280593733 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222810, opp0 := 210575561029, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222810, opp0 := 210575561029, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_245 : DagTree := DagTree.split p21_ent_243 283345432246 p21_ent_244

private noncomputable def p21_sub_246 : DagTree := DagTree.split p21_sub_242 283345432245 p21_sub_245

private noncomputable def p21_ent_247 : DagTree :=
  DagTree.entry 3627288220 206280593731 279718144032 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222812, opp0 := 210575561027, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12217222812, opp0 := 210575561027, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_248 : DagTree :=
  DagTree.entry 3660866071 206247138760 279718266912 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12250800663, opp0 := 210542106056, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12250800663, opp0 := 210542106056, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_249 : DagTree := DagTree.split p21_ent_247 283345432252 p21_ent_248

private noncomputable def p21_ent_250 : DagTree :=
  DagTree.entry 1081401474 212601475137 283493138692 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p21_ent_251 : DagTree :=
  DagTree.entry 1093459980 212635488259 283539210320 [(2, .toTable 6)]

private noncomputable def p21_ent_252 : DagTree :=
  DagTree.entry 1114910796 212618231811 283543404688 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1182019660, opp0 := 212618231827, next0 := 283610513568, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1182019660, opp0 := 212618231827, next0 := 283610513568, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1182019660, opp0 := 212618297347, next0 := 283610579088, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 1182019660, opp0 := 212618297347, next0 := 283610579088, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_sub_253 : DagTree := DagTree.split p21_ent_251 284632670300 p21_ent_252

private noncomputable def p21_sub_254 : DagTree := DagTree.split p21_ent_250 284574540166 p21_sub_253

private noncomputable def p21_sub_255 : DagTree := DagTree.split p21_sub_249 283379132983 p21_sub_254

private noncomputable def p21_sub_256 : DagTree := DagTree.split p21_sub_246 283345432250 p21_sub_255

noncomputable def p21_chunk_257 : DagTree := p21_sub_256

noncomputable def p21_node_258 : DagTree := DagTree.split p21_chunk_239 283345432237 p21_chunk_257

private noncomputable def p21_ent_259 : DagTree :=
  DagTree.entry 1114976340 212618231819 283543470240 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275992883284, opp0 := 212618231947, next0 := 558421377312, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275992883284, opp0 := 212618231947, next0 := 558421377312, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_ent_260 : DagTree :=
  DagTree.entry 1160519708 212635488259 283606270048 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 212635488323, next0 := 283610464416, footprint := 68, threats := ⟨206158442496, 0, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 212635488323, next0 := 283610464416, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_sub_261 : DagTree := DagTree.split p21_ent_259 284658446580 p21_ent_260

private noncomputable def p21_ent_262 : DagTree :=
  DagTree.entry 1182085196 212752449667 283744796944 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_263 : DagTree :=
  DagTree.entry 1294737436 212635504643 283740504160 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212639698947, next0 := 283744698528, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212639698947, next0 := 283744698528, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212903940099, next0 := 284008939680, footprint := 72, threats := ⟨206159216640, 524288, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212903940099, next0 := 284008939680, footprint := 55, threats := ⟨3271569603, 7731167, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_sub_264 : DagTree := DagTree.split p21_ent_262 284926882140 p21_ent_263

private noncomputable def p21_sub_265 : DagTree := DagTree.split p21_sub_261 284766789756 p21_sub_264

private noncomputable def p21_ent_266 : DagTree :=
  DagTree.entry 1294737436 212639682563 283744682080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294753820, opp0 := 212639682627, next0 := 283744698528, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1294753820, opp0 := 212639682627, next0 := 283744698528, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212639698947, next0 := 283744698528, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212639698947, next0 := 283744698528, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212908118019, next0 := 284013117600, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1294737500, opp0 := 212908118019, next0 := 284013117600, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_ent_267 : DagTree :=
  DagTree.entry 2148852803 211527668608 283486783492 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852807, opp0 := 211527734144, next0 := 283486849032, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852807, opp0 := 211527734144, next0 := 283486849032, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_268 : DagTree := DagTree.split p21_ent_266 285039419516 p21_ent_267

private noncomputable def p21_ent_269 : DagTree :=
  DagTree.entry 2148852811 211527668612 283486783504 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852827, opp0 := 211527734148, next0 := 283486849056, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852827, opp0 := 211527734148, next0 := 283486849056, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_270 : DagTree :=
  DagTree.entry 2148852827 211529765764 283488880672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047131, opp0 := 211529831300, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047131, opp0 := 211529831300, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_271 : DagTree :=
  DagTree.entry 2166108435 211529237196 283505607712 [(4, .toTable 4)]

private noncomputable def p21_sub_272 : DagTree := DagTree.split p21_ent_270 285637733499 p21_ent_271

private noncomputable def p21_sub_273 : DagTree := DagTree.split p21_ent_269 285635636315 p21_sub_272

private noncomputable def p21_sub_274 : DagTree := DagTree.split p21_sub_268 285635636295 p21_sub_273

private noncomputable def p21_sub_275 : DagTree := DagTree.split p21_sub_265 285035241596 p21_sub_274

noncomputable def p21_chunk_276 : DagTree := p21_sub_275

private noncomputable def p21_ent_277 : DagTree :=
  DagTree.entry 2184454727 211544461696 283539178504 [(0, .toTable 0)]

private noncomputable def p21_ent_278 : DagTree :=
  DagTree.entry 2184454743 211544461704 283539178528 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 1), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p21_sub_279 : DagTree := DagTree.split p21_ent_277 285723633231 p21_ent_278

private noncomputable def p21_ent_280 : DagTree :=
  DagTree.entry 2184455767 211548656008 283543373856 [(2, .toTable 2)]

private noncomputable def p21_ent_281 : DagTree :=
  DagTree.entry 2184521303 211548688776 283543472160 []

private noncomputable def p21_sub_282 : DagTree := DagTree.split p21_ent_280 285727829623 p21_ent_281

private noncomputable def p21_sub_283 : DagTree := DagTree.split p21_sub_279 285723633271 p21_sub_282

private noncomputable def p21_ent_284 : DagTree :=
  DagTree.entry 2184553047 211548657032 283543472160 []

private noncomputable def p21_ent_285 : DagTree :=
  DagTree.entry 2188738752 211544469504 283543470337 [(4, .toMirror 5)]

private noncomputable def p21_sub_286 : DagTree := DagTree.split p21_ent_284 285728025207 p21_ent_285

private noncomputable def p21_ent_287 : DagTree :=
  DagTree.entry 2199159235 211529854976 283539276292 []

private noncomputable def p21_ent_288 : DagTree :=
  DagTree.entry 2199159245 211529854978 283539276304 []

private noncomputable def p21_ent_289 : DagTree :=
  DagTree.entry 2199159255 211534049288 283543470624 []

private noncomputable def p21_sub_290 : DagTree := DagTree.split p21_ent_288 285738435549 p21_ent_289

private noncomputable def p21_sub_291 : DagTree := DagTree.split p21_ent_287 285738435527 p21_sub_290

private noncomputable def p21_sub_292 : DagTree := DagTree.split p21_sub_286 285732209089 p21_sub_291

private noncomputable def p21_sub_293 : DagTree := DagTree.split p21_sub_283 285727993463 p21_sub_292

noncomputable def p21_chunk_294 : DagTree := p21_sub_293

noncomputable def p21_node_295 : DagTree := DagTree.split p21_chunk_276 285671716147 p21_chunk_294

noncomputable def p21_node_296 : DagTree := DagTree.split p21_node_258 284658315484 p21_node_295

noncomputable def p21_node_297 : DagTree := DagTree.split p21_node_221 283345430151 p21_node_296

noncomputable def p21_node_298 : DagTree := DagTree.split p21_node_148 283179227415 p21_node_297

private noncomputable def p21_ent_299 : DagTree :=
  DagTree.entry 2199159261 211534049282 283543470624 []

private noncomputable def p21_ent_300 : DagTree :=
  DagTree.entry 2182369754 211613655045 283606286880 [(1, .toTable 2)]

private noncomputable def p21_sub_301 : DagTree := DagTree.split p21_ent_299 285742629885 p21_ent_300

private noncomputable def p21_ent_302 : DagTree :=
  DagTree.entry 2182402522 211613655557 283606320160 []

private noncomputable def p21_ent_303 : DagTree :=
  DagTree.entry 2182402766 211613655313 283606320160 [(1, .toTable 4)]

private noncomputable def p21_sub_304 : DagTree := DagTree.split p21_ent_302 285788722682 p21_ent_303

private noncomputable def p21_sub_305 : DagTree := DagTree.split p21_sub_301 285788656634 p21_sub_304

private noncomputable def p21_ent_306 : DagTree :=
  DagTree.entry 2182402774 211613655305 283606320160 [(1, .toTable 5)]

private noncomputable def p21_ent_307 : DagTree :=
  DagTree.entry 2182402778 211613655301 283606320160 [(1, .toTable 5)]

private noncomputable def p21_sub_308 : DagTree := DagTree.split p21_ent_306 285788722934 p21_ent_307

private noncomputable def p21_ent_309 : DagTree :=
  DagTree.entry 2182402766 211613656321 283606321168 [(0, .toTable 4)]

private noncomputable def p21_ent_310 : DagTree :=
  DagTree.entry 2232713667 211563343872 283606319620 []

private noncomputable def p21_sub_311 : DagTree := DagTree.split p21_ent_309 285788723934 p21_ent_310

private noncomputable def p21_sub_312 : DagTree := DagTree.split p21_sub_308 285788722938 p21_sub_311

private noncomputable def p21_sub_313 : DagTree := DagTree.split p21_sub_305 285788722926 p21_sub_312

noncomputable def p21_chunk_314 : DagTree := p21_sub_313

private noncomputable def p21_ent_315 : DagTree :=
  DagTree.entry 2233217299 211562791628 283606271008 []

private noncomputable def p21_ent_316 : DagTree :=
  DagTree.entry 2236907719 211563344128 283610513928 [(0, .toExpr 6 (C4Expr.staticThreat (.safePairs 32932)))]

private noncomputable def p21_sub_317 : DagTree := DagTree.split p21_ent_315 285839488307 p21_ent_316

private noncomputable def p21_ent_318 : DagTree :=
  DagTree.entry 2251563607 211544462728 283606288416 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757911, opp0 := 211678680456, next0 := 283744700448, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2255757911, opp0 := 211678680456, next0 := 283744700448, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_319 : DagTree :=
  DagTree.entry 2251563607 211544494472 283606320160 []

private noncomputable def p21_sub_320 : DagTree := DagTree.split p21_ent_318 285857852023 p21_ent_319

private noncomputable def p21_sub_321 : DagTree := DagTree.split p21_sub_317 285847421647 p21_sub_320

private noncomputable def p21_ent_322 : DagTree :=
  DagTree.entry 2266763539 211529245388 283606271008 []

private noncomputable def p21_ent_323 : DagTree :=
  DagTree.entry 2266775699 211529281612 283606319392 []

private noncomputable def p21_sub_324 : DagTree := DagTree.split p21_ent_322 285873034547 p21_ent_323

private noncomputable def p21_ent_325 : DagTree :=
  DagTree.entry 2270954771 211529249484 283610466336 []

private noncomputable def p21_ent_326 : DagTree :=
  DagTree.entry 2270957843 211529246412 283610466336 []

private noncomputable def p21_ent_327 : DagTree :=
  DagTree.entry 2270970003 211529347148 283610579232 []

private noncomputable def p21_sub_328 : DagTree := DagTree.split p21_ent_326 285881424179 p21_ent_327

private noncomputable def p21_sub_329 : DagTree := DagTree.split p21_ent_325 285881421107 p21_sub_328

private noncomputable def p21_sub_330 : DagTree := DagTree.split p21_sub_324 285873095091 p21_sub_329

private noncomputable def p21_sub_331 : DagTree := DagTree.split p21_sub_321 285857883767 p21_sub_330

noncomputable def p21_chunk_332 : DagTree := p21_sub_331

noncomputable def p21_node_333 : DagTree := DagTree.split p21_chunk_314 285839033287 p21_chunk_332

private noncomputable def p21_ent_334 : DagTree :=
  DagTree.entry 2270970066 211529347085 283610579232 []

private noncomputable def p21_ent_335 : DagTree :=
  DagTree.entry 2271035474 211529281677 283610579232 []

private noncomputable def p21_sub_336 : DagTree := DagTree.split p21_ent_334 285881549298 p21_ent_335

private noncomputable def p21_ent_337 : DagTree :=
  DagTree.entry 2316587482 211613687813 283740537376 [(1, .toTable 6)]

private noncomputable def p21_ent_338 : DagTree :=
  DagTree.entry 2316620494 211613656337 283740538912 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194527438, opp0 := 211882091793, next0 := 558886881312, footprint := 12, threats := ⟨798720, 283920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 277194527438, opp0 := 211882091793, next0 := 558886881312, footprint := 115, threats := ⟨209429987523, 7971535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p21_sub_339 : DagTree := DagTree.split p21_ent_337 286057124858 p21_ent_338

private noncomputable def p21_sub_340 : DagTree := DagTree.split p21_sub_336 285881614706 p21_sub_339

private noncomputable def p21_ent_341 : DagTree :=
  DagTree.entry 2316686030 211617850641 283744798752 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220207785233, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220207785233, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_342 : DagTree :=
  DagTree.entry 2320814798 211613721873 283744798752 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10910749390, opp0 := 211882157329, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10910749390, opp0 := 211882157329, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277198721742, opp0 := 220203656465, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277198721742, opp0 := 220203656465, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p21_sub_343 : DagTree := DagTree.split p21_ent_341 286061484782 p21_ent_342

private noncomputable def p21_ent_344 : DagTree :=
  DagTree.entry 2366931143 211567538176 283744731400 [(0, .toTable 0)]

private noncomputable def p21_ent_345 : DagTree :=
  DagTree.entry 2366931159 211567538184 283744731424 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366996695, opp0 := 211567538440, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2366996695, opp0 := 211567538440, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 211567603720, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 211567603720, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 211835973640, next0 := 284013167136, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 2366931415, opp0 := 211835973640, next0 := 284013167136, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_ent_346 : DagTree :=
  DagTree.entry 2389999808 211544535040 283744796929 []

private noncomputable def p21_sub_347 : DagTree := DagTree.split p21_ent_345 286111662583 p21_ent_346

private noncomputable def p21_sub_348 : DagTree := DagTree.split p21_ent_344 286111662543 p21_sub_347

private noncomputable def p21_sub_349 : DagTree := DagTree.split p21_sub_343 286065613550 p21_sub_348

private noncomputable def p21_sub_350 : DagTree := DagTree.split p21_sub_340 286057159406 p21_sub_349

noncomputable def p21_chunk_351 : DagTree := p21_sub_350

private noncomputable def p21_ent_352 : DagTree :=
  DagTree.entry 2255757341 211947114498 284013133920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255790109, opp0 := 211947114562, next0 := 284013166752, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 2255790109, opp0 := 211947114562, next0 := 284013166752, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255757405, opp0 := 220537049090, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 2255757405, opp0 := 220537049090, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 552011571229, opp0 := 486825021442, next0 := 1108646854752, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 552011571229, opp0 := 486825021442, next0 := 1108646854752, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_353 : DagTree :=
  DagTree.entry 3239354818 210493788161 283543405060 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p21_sub_354 : DagTree := DagTree.split p21_ent_352 286268891261 p21_ent_353

private noncomputable def p21_ent_355 : DagTree :=
  DagTree.entry 3239354574 210493853697 283543470352 []

private noncomputable def p21_ent_356 : DagTree :=
  DagTree.entry 3239354817 210493853696 283543470594 [(1, .toTable 5)]

private noncomputable def p21_sub_357 : DagTree := DagTree.split p21_ent_355 286782824926 p21_ent_356

private noncomputable def p21_sub_358 : DagTree := DagTree.split p21_sub_354 286782759878 p21_sub_357

private noncomputable def p21_ent_359 : DagTree :=
  DagTree.entry 3239354821 210493853698 283543470600 []

private noncomputable def p21_ent_360 : DagTree :=
  DagTree.entry 3289646492 210504254019 283604162592 [(3, .toTable 3), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553045460380, opp0 := 485382160963, next0 := 1108237883424, footprint := 68, threats := ⟨206158442496, 2130432, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 553045460380, opp0 := 485382160963, next0 := 1108237883424, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_361 : DagTree := DagTree.split p21_ent_359 286782825421 p21_ent_360

private noncomputable def p21_ent_362 : DagTree :=
  DagTree.entry 3293839745 210506350656 283610452482 [(0, .toTable 1), (1, .toMirror 6), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 210506354752, next0 := 283744674306, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 210506354752, next0 := 283744674306, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553049653633, opp0 := 485384257600, next0 := 1108244173314, footprint := 68, threats := ⟨206158442496, 2130440, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 553049653633, opp0 := 485384257600, next0 := 1108244173314, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_363 : DagTree :=
  DagTree.entry 3293840257 210506350658 283610452996 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_364 : DagTree :=
  DagTree.entry 3293840796 210506351171 283610454048 [(4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553049654684, opp0 := 485384258115, next0 := 1108244174880, footprint := 68, threats := ⟨206158442496, 2130432, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 553049654684, opp0 := 485384258115, next0 := 1108244174880, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_365 : DagTree := DagTree.split p21_ent_363 286904293253 p21_ent_364

private noncomputable def p21_sub_366 : DagTree := DagTree.split p21_ent_362 286904292227 p21_sub_365

private noncomputable def p21_sub_367 : DagTree := DagTree.split p21_sub_361 286893809084 p21_sub_366

private noncomputable def p21_sub_368 : DagTree := DagTree.split p21_sub_358 286782825411 p21_sub_367

noncomputable def p21_chunk_369 : DagTree := p21_sub_368

noncomputable def p21_node_370 : DagTree := DagTree.split p21_chunk_351 286134796737 p21_chunk_369

noncomputable def p21_node_371 : DagTree := DagTree.split p21_node_333 285881549235 p21_node_370

private noncomputable def p21_ent_372 : DagTree :=
  DagTree.entry 3289645980 210638471235 283738379296 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p21_ent_373 : DagTree :=
  DagTree.entry 3289650588 210638471747 283738384416 []

private noncomputable def p21_sub_374 : DagTree := DagTree.split p21_ent_372 287028025276 p21_ent_373

private noncomputable def p21_ent_375 : DagTree :=
  DagTree.entry 3293840257 210640568384 283744670722 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_376 : DagTree :=
  DagTree.entry 3293840284 210640568387 283744670752 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_377 : DagTree := DagTree.split p21_ent_375 287038510979 p21_ent_376

private noncomputable def p21_sub_378 : DagTree := DagTree.split p21_sub_374 287028035004 p21_sub_377

private noncomputable def p21_ent_379 : DagTree :=
  DagTree.entry 3293844892 210640568899 283744675872 []

private noncomputable def p21_ent_380 : DagTree :=
  DagTree.entry 3390328835 210539913280 283740504196 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p21_sub_381 : DagTree := DagTree.split p21_ent_379 287038520764 p21_ent_380

private noncomputable def p21_ent_382 : DagTree :=
  DagTree.entry 3390337539 210539906496 283740506116 [(2, .toTable 5)]

private noncomputable def p21_ent_383 : DagTree :=
  DagTree.entry 3390337539 210544099776 283744699396 [(2, .toTable 5)]

private noncomputable def p21_ent_384 : DagTree :=
  DagTree.entry 3390329542 210544140545 283744732168 [(0, .toTable 6), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544141569, next0 := 558622640136, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544141569, next0 := 558622640136, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544206081, next0 := 558622704648, footprint := 18, threats := ⟨50331840, 2131592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210544206081, next0 := 558622704648, footprint := 109, threats := ⟨209380454403, 6123863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210812576001, next0 := 558891074568, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 278268236486, opp0 := 210812576001, next0 := 558891074568, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_sub_385 : DagTree := DagTree.split p21_ent_383 287135036935 p21_ent_384

private noncomputable def p21_sub_386 : DagTree := DagTree.split p21_ent_382 287130843655 p21_sub_385

private noncomputable def p21_sub_387 : DagTree := DagTree.split p21_sub_381 287130833031 p21_sub_386

private noncomputable def p21_sub_388 : DagTree := DagTree.split p21_sub_378 287038511036 p21_sub_387

noncomputable def p21_chunk_389 : DagTree := p21_sub_388

private noncomputable def p21_ent_390 : DagTree :=
  DagTree.entry 3394515461 210539905474 283744683016 [(0, .toTable 2), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278272422405, opp0 := 210539906498, next0 := 558622590984, footprint := 20, threats := ⟨50343936, 2130050, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278272422405, opp0 := 210539906498, next0 := 558622590984, footprint := 107, threats := ⟨209380442307, 6125405, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p21_ent_391 : DagTree :=
  DagTree.entry 3394531845 210539905482 283744699408 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_392 : DagTree := DagTree.split p21_ent_390 287139198477 p21_ent_391

private noncomputable def p21_ent_393 : DagTree :=
  DagTree.entry 3394531845 210808340930 284013134856 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_394 : DagTree :=
  DagTree.entry 3456897283 210741756608 284008915972 []

private noncomputable def p21_sub_395 : DagTree := DagTree.split p21_ent_393 287407666701 p21_ent_394

private noncomputable def p21_sub_396 : DagTree := DagTree.split p21_sub_392 287139231253 p21_sub_395

private noncomputable def p21_ent_397 : DagTree :=
  DagTree.entry 3461091591 210741757640 284013111312 []

private noncomputable def p21_ent_398 : DagTree :=
  DagTree.entry 4296802702 209381752913 283488817696 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p21_sub_399 : DagTree := DagTree.split p21_ent_397 287474202903 p21_ent_398

private noncomputable def p21_ent_400 : DagTree :=
  DagTree.entry 4296803726 209381753425 283488819232 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p21_ent_401 : DagTree :=
  DagTree.entry 4296803982 209381753169 283488819232 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p21_ent_402 : DagTree :=
  DagTree.entry 4296804118 209381753033 283488819232 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174711062, opp0 := 209385947337, next0 := 558370920480, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p21_sub_403 : DagTree := DagTree.split p21_ent_401 287785623214 p21_ent_402

private noncomputable def p21_sub_404 : DagTree := DagTree.split p21_ent_400 287785622958 p21_sub_403

private noncomputable def p21_sub_405 : DagTree := DagTree.split p21_sub_399 287785620398 p21_sub_404

private noncomputable def p21_sub_406 : DagTree := DagTree.split p21_sub_396 287465813255 p21_sub_405

noncomputable def p21_chunk_407 : DagTree := p21_sub_406

noncomputable def p21_node_408 : DagTree := DagTree.split p21_chunk_389 287135061710 p21_chunk_407

private noncomputable def p21_ent_409 : DagTree :=
  DagTree.entry 4296818779 209381797892 283488878752 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313595995, opp0 := 209381863428, next0 := 283505721504, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 4313595995, opp0 := 209381863428, next0 := 283505721504, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313595995, opp0 := 209385992196, next0 := 283509850272, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 4313595995, opp0 := 209385992196, next0 := 283509850272, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p21_ent_410 : DagTree :=
  DagTree.entry 4296820171 209381798420 283488880672 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 209381863956, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 209381863956, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 209385992724, next0 := 283509852192, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 4313597387, opp0 := 209385992724, next0 := 283509852192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 209398575636, next0 := 283505723424, footprint := 72, threats := ⟨206159216640, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 4296885707, opp0 := 209398575636, next0 := 283505723424, footprint := 55, threats := ⟨3271569603, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p21_sub_411 : DagTree := DagTree.split p21_ent_409 287785697531 p21_ent_410

private noncomputable def p21_ent_412 : DagTree :=
  DagTree.entry 4317783315 209381757644 283509803040 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p21_ent_413 : DagTree :=
  DagTree.entry 4362908380 209433149699 283606320160 [(5, .toTable 6)]

private noncomputable def p21_sub_414 : DagTree := DagTree.split p21_ent_412 287827586355 p21_ent_413

private noncomputable def p21_sub_415 : DagTree := DagTree.split p21_sub_411 287785700843 p21_sub_414

private noncomputable def p21_ent_416 : DagTree :=
  DagTree.entry 4384892179 209415312076 283610466336 []

private noncomputable def p21_ent_417 : DagTree :=
  DagTree.entry 4399145109 209531195466 283740602656 []

private noncomputable def p21_sub_418 : DagTree := DagTree.split p21_ent_416 287995358515 p21_ent_417

private noncomputable def p21_ent_419 : DagTree :=
  DagTree.entry 4399050966 209535418377 283744731424 []

private noncomputable def p21_ent_420 : DagTree :=
  DagTree.entry 4399083586 209535385601 283744731268 []

private noncomputable def p21_ent_421 : DagTree :=
  DagTree.entry 4399083606 209535385737 283744731424 []

private noncomputable def p21_sub_422 : DagTree := DagTree.split p21_ent_420 288143814854 p21_ent_421

private noncomputable def p21_sub_423 : DagTree := DagTree.split p21_ent_419 288143782390 p21_sub_422

private noncomputable def p21_sub_424 : DagTree := DagTree.split p21_sub_418 288139747765 p21_sub_423

private noncomputable def p21_sub_425 : DagTree := DagTree.split p21_sub_415 287969228540 p21_sub_424

noncomputable def p21_chunk_426 : DagTree := p21_sub_425

private noncomputable def p21_ent_427 : DagTree :=
  DagTree.entry 4399083732 209535385611 283744731424 []

private noncomputable def p21_ent_428 : DagTree :=
  DagTree.entry 4399083714 209535451137 283744796932 []

private noncomputable def p21_sub_429 : DagTree := DagTree.split p21_ent_427 288143815156 p21_ent_428

private noncomputable def p21_ent_430 : DagTree :=
  DagTree.entry 4399144983 209535389768 283744796832 []

private noncomputable def p21_ent_431 : DagTree :=
  DagTree.entry 5388378140 208340537347 283539177568 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208344731651, next0 := 283543371936, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208344731651, next0 := 283543371936, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208407646211, next0 := 283606286496, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208407646211, next0 := 283606286496, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p21_sub_432 : DagTree := DagTree.split p21_ent_430 288143941815 p21_ent_431

private noncomputable def p21_sub_433 : DagTree := DagTree.split p21_sub_429 288143880646 p21_sub_432

private noncomputable def p21_ent_434 : DagTree :=
  DagTree.entry 5388378140 208344715267 283543355488 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388394524, opp0 := 208344715331, next0 := 283543371936, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5388394524, opp0 := 208344715331, next0 := 283543371936, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208344731651, next0 := 283543371936, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208344731651, next0 := 283543371936, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208411824131, next0 := 283610464416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208411824131, next0 := 283610464416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p21_ent_435 : DagTree :=
  DagTree.entry 5405176065 208323774144 283539212290 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5409370369, opp0 := 208323839680, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5409370369, opp0 := 208323839680, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405241601, opp0 := 208327968448, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5405241601, opp0 := 208327968448, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 81))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_436 : DagTree := DagTree.split p21_ent_434 288931733628 p21_ent_435

private noncomputable def p21_ent_437 : DagTree :=
  DagTree.entry 5405176065 208323838656 283539276802 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5409370369, opp0 := 208323839680, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5409370369, opp0 := 208323839680, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405177089, opp0 := 208328032960, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5405177089, opp0 := 208328032960, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 81))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_438 : DagTree :=
  DagTree.entry 5405176065 208327967424 283543405570 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405241601, opp0 := 208327968448, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5405241601, opp0 := 208327968448, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405177089, opp0 := 208328032960, next0 := 283543472130, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5405177089, opp0 := 208328032960, next0 := 283543472130, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 81))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p21_ent_439 : DagTree :=
  DagTree.entry 5388378140 208407629827 283606270048 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388394524, opp0 := 208407629891, next0 := 283606286496, footprint := 72, threats := ⟨206159216640, 2654209, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5388394524, opp0 := 208407629891, next0 := 283606286496, footprint := 55, threats := ⟨3271569603, 5601246, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208407646211, next0 := 283606286496, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208407646211, next0 := 283606286496, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208411824131, next0 := 283610464416, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5388378204, opp0 := 208411824131, next0 := 283610464416, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p21_sub_440 : DagTree := DagTree.split p21_ent_438 288948581635 p21_ent_439

private noncomputable def p21_sub_441 : DagTree := DagTree.split p21_ent_437 288944452867 p21_sub_440

private noncomputable def p21_sub_442 : DagTree := DagTree.split p21_sub_436 288944388355 p21_sub_441

private noncomputable def p21_sub_443 : DagTree := DagTree.split p21_sub_433 288927555708 p21_sub_442

noncomputable def p21_chunk_444 : DagTree := p21_sub_443

noncomputable def p21_node_445 : DagTree := DagTree.split p21_chunk_426 288143815030 p21_chunk_444

noncomputable def p21_node_446 : DagTree := DagTree.split p21_node_408 287785623350 p21_node_445

noncomputable def p21_node_447 : DagTree := DagTree.split p21_node_371 286904294844 p21_node_446

private noncomputable def p21_ent_448 : DagTree :=
  DagTree.entry 5472858196 208461676555 283744796832 []

private noncomputable def p21_ent_449 : DagTree :=
  DagTree.entry 5477052484 208457482379 283744796944 []

private noncomputable def p21_sub_450 : DagTree := DagTree.split p21_ent_448 289217655028 p21_ent_449

private noncomputable def p21_ent_451 : DagTree :=
  DagTree.entry 5604376839 208594272960 284008911880 [(0, .toTable 5)]

private noncomputable def p21_ent_452 : DagTree :=
  DagTree.entry 5656813596 208541847555 284008923232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5656829980, opp0 := 208541847619, next0 := 284008939680, footprint := 72, threats := ⟨206159216640, 2654209, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5656829980, opp0 := 208541847619, next0 := 284008939680, footprint := 55, threats := ⟨3271569603, 5601246, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5656813660, opp0 := 208541863939, next0 := 284008939680, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 5656813660, opp0 := 208541863939, next0 := 284008939680, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5656813660, opp0 := 208546041859, next0 := 284013117600, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 5656813660, opp0 := 208546041859, next0 := 284013117600, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toTable 6)]

private noncomputable def p21_sub_453 : DagTree := DagTree.split p21_ent_451 289613288719 p21_ent_452

private noncomputable def p21_sub_454 : DagTree := DagTree.split p21_sub_450 289221849428 p21_sub_453

private noncomputable def p21_ent_455 : DagTree :=
  DagTree.entry 5710288022 208492569417 284013119520 []

private noncomputable def p21_ent_456 : DagTree :=
  DagTree.entry 6443787331 207232734080 283486783492 [(0, .toTable 0), (2, .toTable 5), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_sub_457 : DagTree := DagTree.split p21_ent_455 289723407542 p21_ent_456

private noncomputable def p21_ent_458 : DagTree :=
  DagTree.entry 6443787339 207232734084 283486783504 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460564555, opp0 := 207232734100, next0 := 283503560736, footprint := 68, threats := ⟨206158442496, 128, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6460564555, opp0 := 207232734100, next0 := 283503560736, footprint := 59, threats := ⟨3272343747, 8255327, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460564555, opp0 := 207232799620, next0 := 283503626256, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6460564555, opp0 := 207232799620, next0 := 283503626256, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 207249511300, next0 := 283503560736, footprint := 68, threats := ⟨206158442496, 128, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 207249511300, next0 := 283503560736, footprint := 59, threats := ⟨3272343747, 8255327, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p21_ent_459 : DagTree :=
  DagTree.entry 6447981659 207234896772 283493140512 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15037916251, opp0 := 207251673988, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15037916251, opp0 := 207251673988, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464758875, opp0 := 215824831364, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6464758875, opp0 := 215824831364, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 556203795547, opp0 := 482112803716, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 556203795547, opp0 := 482112803716, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_460 : DagTree := DagTree.split p21_ent_458 289930570843 p21_ent_459

private noncomputable def p21_sub_461 : DagTree := DagTree.split p21_sub_457 289930570823 p21_sub_460

private noncomputable def p21_sub_462 : DagTree := DagTree.split p21_sub_454 289665736828 p21_sub_461

noncomputable def p21_chunk_463 : DagTree := p21_sub_462

private noncomputable def p21_ent_464 : DagTree :=
  DagTree.entry 6448047171 207251608448 283509917700 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448047179, opp0 := 207251608452, next0 := 283509917712, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6448047179, opp0 := 207251608452, next0 := 283509917712, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p21_ent_465 : DagTree :=
  DagTree.entry 6461079699 207234314316 283505656096 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 98))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 98))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p21_sub_466 : DagTree := DagTree.split p21_ent_464 289957964871 p21_ent_465

private noncomputable def p21_ent_467 : DagTree :=
  DagTree.entry 6461145235 207238508620 283509915936 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (6, .toTable 6)]

private noncomputable def p21_ent_468 : DagTree :=
  DagTree.entry 6465273938 207234314253 283509850272 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (2, .toTable 1), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p21_sub_469 : DagTree := DagTree.split p21_ent_467 289971061171 p21_ent_468

private noncomputable def p21_sub_470 : DagTree := DagTree.split p21_sub_466 289966735795 p21_sub_469

private noncomputable def p21_ent_471 : DagTree :=
  DagTree.entry 6465274003 207234379852 283509915936 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (6, .toTable 6)]

private noncomputable def p21_ent_472 : DagTree :=
  DagTree.entry 6465274066 207234379789 283509915936 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (6, .toTable 6)]

private noncomputable def p21_sub_473 : DagTree := DagTree.split p21_ent_471 289975189939 p21_ent_472

private noncomputable def p21_ent_474 : DagTree :=
  DagTree.entry 6479454807 207253755272 283543472160 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6546563671, opp0 := 215843689864, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6546563671, opp0 := 215843689864, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_475 : DagTree :=
  DagTree.entry 6483641024 207249568000 283543471105 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_ent_476 : DagTree :=
  DagTree.entry 6494126807 207239083272 283543472160 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15084061399, opp0 := 207306192136, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15084061399, opp0 := 207306192136, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p21_sub_477 : DagTree := DagTree.split p21_ent_475 290027112129 p21_ent_476

private noncomputable def p21_sub_478 : DagTree := DagTree.split p21_ent_474 290022926967 p21_sub_477

private noncomputable def p21_sub_479 : DagTree := DagTree.split p21_sub_473 289975190002 p21_sub_478

private noncomputable def p21_sub_480 : DagTree := DagTree.split p21_sub_470 289975124210 p21_sub_479

noncomputable def p21_chunk_481 : DagTree := p21_sub_480

noncomputable def p21_node_482 : DagTree := DagTree.split p21_chunk_463 289941122171 p21_chunk_481

private noncomputable def p21_ent_483 : DagTree :=
  DagTree.entry 6494126813 207239083266 283543472160 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15084061405, opp0 := 207306192130, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15084061405, opp0 := 207306192130, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p21_ent_484 : DagTree :=
  DagTree.entry 6477369550 207318753553 283606385184 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611587278, opp0 := 207322947857, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611587278, opp0 := 207322947857, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p21_sub_485 : DagTree := DagTree.split p21_ent_483 290037598973 p21_ent_484

private noncomputable def p21_ent_486 : DagTree :=
  DagTree.entry 6477369550 207322882321 283610513952 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611587278, opp0 := 207322947857, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611587278, opp0 := 207322947857, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p21_ent_487 : DagTree :=
  DagTree.entry 6477369558 207322882313 283610513952 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611587286, opp0 := 207322947849, next0 := 283744797216, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611587286, opp0 := 207322947849, next0 := 283744797216, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 4)]

private noncomputable def p21_sub_488 : DagTree := DagTree.split p21_ent_486 290087883502 p21_ent_487

private noncomputable def p21_sub_489 : DagTree := DagTree.split p21_sub_485 290083754734 p21_sub_488

private noncomputable def p21_ent_490 : DagTree :=
  DagTree.entry 6477369818 207322883589 283610515488 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067304410, opp0 := 207322949125, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15067304410, opp0 := 207322949125, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 274627, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4)]

private noncomputable def p21_ent_491 : DagTree :=
  DagTree.entry 6477370054 207322883329 283610515464 [(0, .toTable 5), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067304646, opp0 := 207322948865, next0 := 292200515592, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15067304646, opp0 := 207322948865, next0 := 292200515592, footprint := 31, threats := ⟨51130563, 6158303, 274627, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 4)]

private noncomputable def p21_sub_492 : DagTree := DagTree.split p21_ent_490 290087885306 p21_ent_491

private noncomputable def p21_ent_493 : DagTree :=
  DagTree.entry 6498893906 207301423245 283610579232 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_494 : DagTree :=
  DagTree.entry 6529778112 207266345472 283606385665 [(6, .toMirror 6)]

private noncomputable def p21_ent_495 : DagTree :=
  DagTree.entry 6477370070 207457100041 283744732192 [(1, .toTable 5)]

private noncomputable def p21_sub_496 : DagTree := DagTree.split p21_ent_494 290136163777 p21_ent_495

private noncomputable def p21_sub_497 : DagTree := DagTree.split p21_ent_493 290109473138 p21_sub_496

private noncomputable def p21_sub_498 : DagTree := DagTree.split p21_sub_492 290087885518 p21_sub_497

private noncomputable def p21_sub_499 : DagTree := DagTree.split p21_sub_489 290087883510 p21_sub_498

noncomputable def p21_chunk_500 : DagTree := p21_sub_499

private noncomputable def p21_ent_501 : DagTree :=
  DagTree.entry 6561235149 207369105426 283740602656 []

private noncomputable def p21_ent_502 : DagTree :=
  DagTree.entry 6661898689 207268377090 283740537860 [(6, .toMirror 6)]

private noncomputable def p21_sub_503 : DagTree := DagTree.split p21_ent_501 290301837805 p21_ent_502

private noncomputable def p21_ent_504 : DagTree :=
  DagTree.entry 6546530333 207656341506 284013133920 []

private noncomputable def p21_ent_505 : DagTree :=
  DagTree.entry 6750048903 207452923208 284013234192 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15339983495, opp0 := 207452923224, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15339983495, opp0 := 207452923224, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_506 : DagTree := DagTree.split p21_ent_504 290559664253 p21_ent_505

private noncomputable def p21_sub_507 : DagTree := DagTree.split p21_sub_503 290402436549 p21_sub_506

private noncomputable def p21_ent_508 : DagTree :=
  DagTree.entry 6750048907 207452923204 284013234192 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15339983499, opp0 := 207452923220, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 15339983499, opp0 := 207452923220, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_509 : DagTree :=
  DagTree.entry 7518115018 206215095061 283543472160 []

private noncomputable def p21_sub_510 : DagTree := DagTree.split p21_ent_508 290763283099 p21_ent_509

private noncomputable def p21_ent_511 : DagTree :=
  DagTree.entry 7534321989 206198821002 283543405072 [(5, .toTable 4)]

private noncomputable def p21_ent_512 : DagTree :=
  DagTree.entry 7551062023 206244945992 283606270096 [(5, .toTable 3)]

private noncomputable def p21_ent_513 : DagTree :=
  DagTree.entry 7555858514 206244458637 283610579232 [(5, .toExpr 4 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_sub_514 : DagTree := DagTree.split p21_ent_512 291157332119 p21_ent_513

private noncomputable def p21_sub_515 : DagTree := DagTree.split p21_ent_511 291077727061 p21_sub_514

private noncomputable def p21_sub_516 : DagTree := DagTree.split p21_sub_510 291061587178 p21_sub_515

private noncomputable def p21_sub_517 : DagTree := DagTree.split p21_sub_507 290763283095 p21_sub_516

noncomputable def p21_chunk_518 : DagTree := p21_sub_517

noncomputable def p21_node_519 : DagTree := DagTree.split p21_chunk_500 290222102262 p21_chunk_518

noncomputable def p21_node_520 : DagTree := DagTree.split p21_node_482 290037598967 p21_node_519

private noncomputable def p21_ent_521 : DagTree :=
  DagTree.entry 7568375939 206227681372 283606319392 [(5, .toTable 4)]

private noncomputable def p21_ent_522 : DagTree :=
  DagTree.entry 7572570178 206227681309 283610513568 [(5, .toTable 4)]

private noncomputable def p21_sub_523 : DagTree := DagTree.split p21_ent_521 291174695331 p21_ent_522

private noncomputable def p21_ent_524 : DagTree :=
  DagTree.entry 7572570178 206227746829 283610579088 [(5, .toTable 4)]

private noncomputable def p21_ent_525 : DagTree :=
  DagTree.entry 7601430722 206333038849 283744731652 []

private noncomputable def p21_sub_526 : DagTree := DagTree.split p21_ent_524 291183149266 p21_ent_525

private noncomputable def p21_sub_527 : DagTree := DagTree.split p21_sub_523 291183083746 p21_sub_526

private noncomputable def p21_ent_528 : DagTree :=
  DagTree.entry 7601430725 206333104138 283744796944 []

private noncomputable def p21_ent_529 : DagTree :=
  DagTree.entry 7601430726 206333104137 283744796944 []

private noncomputable def p21_sub_530 : DagTree := DagTree.split p21_ent_528 291346227669 p21_ent_529

private noncomputable def p21_ent_531 : DagTree :=
  DagTree.entry 7685288453 206249132482 283744683016 []

private noncomputable def p21_ent_532 : DagTree :=
  DagTree.entry 7685288469 206249132490 283744683040 []

private noncomputable def p21_ent_533 : DagTree :=
  DagTree.entry 7685288461 206249133506 283744684048 []

private noncomputable def p21_sub_534 : DagTree := DagTree.split p21_ent_532 291429971509 p21_ent_533

private noncomputable def p21_sub_535 : DagTree := DagTree.split p21_ent_531 291429971469 p21_sub_534

private noncomputable def p21_sub_536 : DagTree := DagTree.split p21_sub_530 291346227670 p21_sub_535

private noncomputable def p21_sub_537 : DagTree := DagTree.split p21_sub_527 291346162374 p21_sub_536

noncomputable def p21_chunk_538 : DagTree := p21_sub_537

private noncomputable def p21_ent_539 : DagTree :=
  DagTree.entry 7685296838 206249174281 283744733200 [(5, .toTable 2)]

private noncomputable def p21_ent_540 : DagTree :=
  DagTree.entry 7823700480 206379155904 284013118465 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_541 : DagTree := DagTree.split p21_ent_539 291430030038 p21_ent_540

private noncomputable def p21_ent_542 : DagTree :=
  DagTree.entry 7857766550 206345078601 284013107232 []

private noncomputable def p21_ent_543 : DagTree :=
  DagTree.entry 2251563607 220134396296 292196221984 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_544 : DagTree := DagTree.split p21_ent_542 291870873782 p21_ent_543

private noncomputable def p21_sub_545 : DagTree := DagTree.split p21_sub_541 291836818945 p21_sub_544

private noncomputable def p21_ent_546 : DagTree :=
  DagTree.entry 3260298132 219062731851 292133292064 []

private noncomputable def p21_ent_547 : DagTree :=
  DagTree.entry 3289650588 219094188611 292194101280 []

private noncomputable def p21_sub_548 : DagTree := DagTree.split p21_ent_546 295393590196 p21_ent_547

private noncomputable def p21_ent_549 : DagTree :=
  DagTree.entry 3293840257 219096285248 292200387586 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_550 : DagTree :=
  DagTree.entry 3293840284 219096285251 292200387616 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_551 : DagTree :=
  DagTree.entry 3293844892 219096285763 292200392736 []

private noncomputable def p21_sub_552 : DagTree := DagTree.split p21_ent_550 295494227900 p21_ent_551

private noncomputable def p21_sub_553 : DagTree := DagTree.split p21_ent_549 295494227843 p21_sub_552

private noncomputable def p21_sub_554 : DagTree := DagTree.split p21_sub_548 295483751868 p21_sub_553

private noncomputable def p21_sub_555 : DagTree := DagTree.split p21_sub_545 294447785591 p21_sub_554

noncomputable def p21_chunk_556 : DagTree := p21_sub_555

noncomputable def p21_node_557 : DagTree := DagTree.split p21_chunk_538 291429972509 p21_chunk_556

private noncomputable def p21_ent_558 : DagTree :=
  DagTree.entry 3293844366 219230504001 292334610448 []

private noncomputable def p21_ent_559 : DagTree :=
  DagTree.entry 3293852566 219230504009 292334618656 []

private noncomputable def p21_sub_560 : DagTree := DagTree.split p21_ent_558 295628454814 p21_ent_559

private noncomputable def p21_ent_561 : DagTree :=
  DagTree.entry 3390329550 219134075137 292334666768 [(0, .toTable 6)]

private noncomputable def p21_ent_562 : DagTree :=
  DagTree.entry 4296808206 217971687633 292078757920 []

private noncomputable def p21_sub_563 : DagTree := DagTree.split p21_ent_561 295724996318 p21_ent_562

private noncomputable def p21_sub_564 : DagTree := DagTree.split p21_sub_560 295628471222 p21_sub_563

private noncomputable def p21_ent_565 : DagTree :=
  DagTree.entry 6450078785 215822668672 292083009538 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6466856001, opp0 := 215822734208, next0 := 292099852290, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6466856001, opp0 := 215822734208, next0 := 292099852290, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6466856001, opp0 := 233002537856, next0 := 309279655938, footprint := 68, threats := ⟨206158442496, 130, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6466856001, opp0 := 233002537856, next0 := 309279655938, footprint := 59, threats := ⟨3272343747, 8255325, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_566 : DagTree :=
  DagTree.entry 6460564547 215822668672 292093495300 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toTable 5), (5, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (6, .toMirror 6)]

private noncomputable def p21_sub_567 : DagTree := DagTree.split p21_ent_565 298533088323 p21_ent_566

private noncomputable def p21_ent_568 : DagTree :=
  DagTree.entry 6464742592 215824732928 292099737601 [(0, .toMirror 5), (2, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_ent_569 : DagTree :=
  DagTree.entry 6464775360 215824749312 292099786753 [(4, .toTable 4)]

private noncomputable def p21_ent_570 : DagTree :=
  DagTree.entry 6494634131 215824248908 292129145120 [(4, .toTable 4)]

private noncomputable def p21_sub_571 : DagTree := DagTree.split p21_ent_569 298564562113 p21_ent_570

private noncomputable def p21_sub_572 : DagTree := DagTree.split p21_ent_568 298564480193 p21_sub_571

private noncomputable def p21_sub_573 : DagTree := DagTree.split p21_sub_567 298554059847 p21_sub_572

private noncomputable def p21_sub_574 : DagTree := DagTree.split p21_sub_564 296375566126 p21_sub_573

noncomputable def p21_chunk_575 : DagTree := p21_sub_574

private noncomputable def p21_ent_576 : DagTree :=
  DagTree.entry 6498828370 215824248845 292133339296 [(4, .toTable 4)]

private noncomputable def p21_ent_577 : DagTree :=
  DagTree.entry 6531851456 215858287360 292200400897 []

private noncomputable def p21_sub_578 : DagTree := DagTree.split p21_ent_576 298632167666 p21_ent_577

private noncomputable def p21_ent_579 : DagTree :=
  DagTree.entry 6531884224 215858303744 292200450049 []

private noncomputable def p21_ent_580 : DagTree :=
  DagTree.entry 6611587278 215908688145 292330537504 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880022734, opp0 := 215912882449, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880022734, opp0 := 215912882449, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6615781582, opp0 := 216177123601, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6615781582, opp0 := 216177123601, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6615781582, opp0 := 233088557329, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6615781582, opp0 := 233088557329, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_581 : DagTree := DagTree.split p21_ent_579 298732334273 p21_ent_580

private noncomputable def p21_sub_582 : DagTree := DagTree.split p21_sub_578 298732252353 p21_sub_581

private noncomputable def p21_ent_583 : DagTree :=
  DagTree.entry 6611587278 215912816913 292334666272 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880022734, opp0 := 215912882449, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880022734, opp0 := 215912882449, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611652814, opp0 := 216181252369, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6611652814, opp0 := 216181252369, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611652814, opp0 := 233092686097, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611652814, opp0 := 233092686097, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_584 : DagTree :=
  DagTree.entry 6611587286 215912816905 292334666272 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880022742, opp0 := 215912882441, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880022742, opp0 := 215912882441, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611652822, opp0 := 216181252361, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6611652822, opp0 := 216181252361, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611652822, opp0 := 233092686089, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611652822, opp0 := 233092686089, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_585 : DagTree := DagTree.split p21_ent_583 298946253550 p21_ent_584

private noncomputable def p21_ent_586 : DagTree :=
  DagTree.entry 6611587546 215912818181 292334667808 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880023002, opp0 := 215912883717, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880023002, opp0 := 215912883717, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653082, opp0 := 216181253637, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6611653082, opp0 := 216181253637, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653082, opp0 := 233092687365, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611653082, opp0 := 233092687365, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_587 : DagTree :=
  DagTree.entry 6611587782 215912817921 292334667784 [(0, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880023238, opp0 := 215912883457, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880023238, opp0 := 215912883457, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653318, opp0 := 216181253377, next0 := 292603168776, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6611653318, opp0 := 216181253377, next0 := 292603168776, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653318, opp0 := 233092687105, next0 := 309514602504, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611653318, opp0 := 233092687105, next0 := 309514602504, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_588 : DagTree :=
  DagTree.entry 6611653318 215912817929 292334733328 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6880088774, opp0 := 215912817945, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6880088774, opp0 := 215912817945, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653334, opp0 := 216181253385, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6611653334, opp0 := 216181253385, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6611653334, opp0 := 233092687113, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6611653334, opp0 := 233092687113, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_589 : DagTree := DagTree.split p21_ent_587 298946255566 p21_ent_588

private noncomputable def p21_sub_590 : DagTree := DagTree.split p21_ent_586 298946255354 p21_sub_589

private noncomputable def p21_sub_591 : DagTree := DagTree.split p21_sub_585 298946253558 p21_sub_590

private noncomputable def p21_sub_592 : DagTree := DagTree.split p21_sub_582 298942124782 p21_sub_591

noncomputable def p21_chunk_593 : DagTree := p21_sub_592

noncomputable def p21_node_594 : DagTree := DagTree.split p21_chunk_575 298623779251 p21_chunk_593

noncomputable def p21_node_595 : DagTree := DagTree.split p21_node_557 295494237628 p21_node_594

noncomputable def p21_node_596 : DagTree := DagTree.split p21_node_520 291166437746 p21_node_595

noncomputable def p21_node_597 : DagTree := DagTree.split p21_node_447 288994648188 p21_node_596

noncomputable def p21_node_598 : DagTree := DagTree.split p21_node_298 285742629879 p21_node_597

private noncomputable def p21_ent_599 : DagTree :=
  DagTree.entry 6628851859 215891357772 292330471712 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_600 : DagTree :=
  DagTree.entry 6633046098 215891357709 292334665888 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_sub_601 : DagTree := DagTree.split p21_ent_599 298959323571 p21_ent_600

private noncomputable def p21_ent_602 : DagTree :=
  DagTree.entry 7555256327 214834880584 292200398992 [(0, .toTable 2), (1, .toTable 2), (4, .toTable 5), (5, .toTable 0)]

private noncomputable def p21_ent_603 : DagTree :=
  DagTree.entry 7555272711 214834880600 292200415392 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_604 : DagTree := DagTree.split p21_ent_602 299755655319 p21_ent_603

private noncomputable def p21_sub_605 : DagTree := DagTree.split p21_sub_601 298967711986 p21_sub_604

private noncomputable def p21_ent_606 : DagTree :=
  DagTree.entry 7555272711 214834880712 292200415504 []

private noncomputable def p21_ent_607 : DagTree :=
  DagTree.entry 7601430853 214788755594 292200448528 []

private noncomputable def p21_sub_608 : DagTree := DagTree.split p21_ent_606 299755688215 p21_ent_607

private noncomputable def p21_ent_609 : DagTree :=
  DagTree.entry 7685362374 214839108873 292334733328 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953797830, opp0 := 214839108889, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 7953797830, opp0 := 214839108889, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685362390, opp0 := 215107544329, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 7685362390, opp0 := 215107544329, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685362390, opp0 := 232018978057, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 7685362390, opp0 := 232018978057, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_610 : DagTree :=
  DagTree.entry 7702593667 214817615964 292330471712 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_sub_611 : DagTree := DagTree.split p21_ent_609 300020095702 p21_ent_610

private noncomputable def p21_sub_612 : DagTree := DagTree.split p21_sub_608 299801879381 p21_sub_611

private noncomputable def p21_sub_613 : DagTree := DagTree.split p21_sub_605 299755688103 p21_sub_612

noncomputable def p21_chunk_614 : DagTree := p21_sub_613

private noncomputable def p21_ent_615 : DagTree :=
  DagTree.entry 7706787906 214817615901 292334665888 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_616 : DagTree :=
  DagTree.entry 7706787906 214817681421 292334731408 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_sub_617 : DagTree := DagTree.split p21_ent_615 300041453794 p21_ent_616

private noncomputable def p21_ent_618 : DagTree :=
  DagTree.entry 7689474177 215103316032 292603052290 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689490561, opp0 := 232283185216, next0 := 309782937858, footprint := 66, threats := ⟨206158430400, 10, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 7689490561, opp0 := 232283185216, next0 := 309782937858, footprint := 61, threats := ⟨3272355843, 8255445, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_619 : DagTree :=
  DagTree.entry 7823699969 214969090240 292603052290 [(0, .toTable 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (5, .toTable 0)]

private noncomputable def p21_sub_620 : DagTree := DagTree.split p21_ent_618 300292526467 p21_ent_619

private noncomputable def p21_sub_621 : DagTree := DagTree.split p21_sub_617 300041519314 p21_sub_620

private noncomputable def p21_ent_622 : DagTree :=
  DagTree.entry 8590733404 213675671555 292076667040 [(4, .toTable 1)]

private noncomputable def p21_ent_623 : DagTree :=
  DagTree.entry 8591770518 213676720201 292078752800 [(1, .toTable 2)]

private noncomputable def p21_sub_624 : DagTree := DagTree.split p21_ent_622 300667400444 p21_ent_623

private noncomputable def p21_ent_625 : DagTree :=
  DagTree.entry 8591774614 213676721225 292078757920 []

private noncomputable def p21_ent_626 : DagTree :=
  DagTree.entry 8591775005 213676720834 292078757920 []

private noncomputable def p21_ent_627 : DagTree :=
  DagTree.entry 8591775126 213676720713 292078757920 []

private noncomputable def p21_sub_628 : DagTree := DagTree.split p21_ent_626 300670532925 p21_ent_627

private noncomputable def p21_sub_629 : DagTree := DagTree.split p21_ent_625 300670532534 p21_sub_628

private noncomputable def p21_sub_630 : DagTree := DagTree.split p21_sub_624 300670523318 p21_sub_629

private noncomputable def p21_sub_631 : DagTree := DagTree.split p21_sub_621 300426752259 p21_sub_630

noncomputable def p21_chunk_632 : DagTree := p21_sub_631

noncomputable def p21_node_633 : DagTree := DagTree.split p21_chunk_614 300033065379 p21_chunk_632

private noncomputable def p21_ent_634 : DagTree :=
  DagTree.entry 8591775502 213676720337 292078757920 []

private noncomputable def p21_ent_635 : DagTree :=
  DagTree.entry 8591775514 213676720325 292078757920 []

private noncomputable def p21_sub_636 : DagTree := DagTree.split p21_ent_634 300670533422 p21_ent_635

private noncomputable def p21_ent_637 : DagTree :=
  DagTree.entry 8591786395 213676732484 292078780960 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p21_ent_638 : DagTree :=
  DagTree.entry 8591786205 213676765186 292078813472 []

private noncomputable def p21_sub_639 : DagTree := DagTree.split p21_ent_637 300670567355 p21_ent_638

private noncomputable def p21_sub_640 : DagTree := DagTree.split p21_sub_636 300670533434 p21_sub_639

private noncomputable def p21_ent_641 : DagTree :=
  DagTree.entry 8591889550 213676729169 292078880800 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608666766, opp0 := 213680923473, next0 := 292099852320, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8608666766, opp0 := 213680923473, next0 := 292099852320, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596083854, opp0 := 230856598353, next0 := 309262944288, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8596083854, opp0 := 230856598353, next0 := 309262944288, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_642 : DagTree :=
  DagTree.entry 8593367069 213675184130 292078813280 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p21_sub_643 : DagTree := DagTree.split p21_ent_641 300670770350 p21_ent_642

private noncomputable def p21_ent_644 : DagTree :=
  DagTree.entry 8595965718 213676720329 292082948128 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612742934, opp0 := 213676724425, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8612742934, opp0 := 213676724425, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969814, opp0 := 213693497545, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8595969814, opp0 := 213693497545, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473872662, opp0 := 230856589513, next0 := 584140724256, footprint := 20, threats := ⟨50343936, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 283473872662, opp0 := 230856589513, next0 := 584140724256, footprint := 107, threats := ⟨209380442307, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_645 : DagTree :=
  DagTree.entry 8595965722 213676720325 292082948128 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969818, opp0 := 213693497541, next0 := 292099729440, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8595969818, opp0 := 213693497541, next0 := 292099729440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612742938, opp0 := 230856589509, next0 := 309279594528, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8612742938, opp0 := 230856589509, next0 := 309279594528, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_646 : DagTree :=
  DagTree.entry 8595980379 213676765188 292083007648 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 213676830724, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 213676830724, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 230856634372, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8612757595, opp0 := 230856634372, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_647 : DagTree := DagTree.split p21_ent_645 300678913850 p21_ent_646

private noncomputable def p21_sub_648 : DagTree := DagTree.split p21_ent_644 300678913846 p21_sub_647

private noncomputable def p21_sub_649 : DagTree := DagTree.split p21_sub_643 300672180349 p21_sub_648

private noncomputable def p21_sub_650 : DagTree := DagTree.split p21_sub_640 300670599677 p21_sub_649

noncomputable def p21_chunk_651 : DagTree := p21_sub_650

private noncomputable def p21_ent_652 : DagTree :=
  DagTree.entry 8590733532 213692448771 292093444384 []

private noncomputable def p21_ent_653 : DagTree :=
  DagTree.entry 8624812102 213691924481 292126998664 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_654 : DagTree := DagTree.split p21_ent_652 300684177916 p21_ent_653

private noncomputable def p21_ent_655 : DagTree :=
  DagTree.entry 8624812122 213691924485 292126998688 [(2, .toTable 1), (3, .toTable 4), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p21_ent_656 : DagTree :=
  DagTree.entry 8624812124 213691924483 292126998688 [(2, .toTable 1), (3, .toTable 4), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p21_sub_657 : DagTree := DagTree.split p21_ent_655 300751810810 p21_ent_656

private noncomputable def p21_sub_658 : DagTree := DagTree.split p21_sub_654 300751810766 p21_sub_657

private noncomputable def p21_ent_659 : DagTree :=
  DagTree.entry 8624812110 213691924609 292126998800 []

private noncomputable def p21_ent_660 : DagTree :=
  DagTree.entry 8624812230 213691924489 292126998800 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (3, .toTable 4), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p21_sub_661 : DagTree := DagTree.split p21_ent_659 300751810910 p21_ent_660

private noncomputable def p21_ent_662 : DagTree :=
  DagTree.entry 8624812486 213691924505 292126999072 []

private noncomputable def p21_ent_663 : DagTree :=
  DagTree.entry 8624812742 213691924745 292126999568 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (6, .toMirror 6)]

private noncomputable def p21_ent_664 : DagTree :=
  DagTree.entry 8624812110 213691940865 292127015056 [(0, .toTable 4)]

private noncomputable def p21_sub_665 : DagTree := DagTree.split p21_ent_663 300751812310 p21_ent_664

private noncomputable def p21_sub_666 : DagTree := DagTree.split p21_ent_662 300751811558 p21_sub_665

private noncomputable def p21_sub_667 : DagTree := DagTree.split p21_sub_661 300751811030 p21_sub_666

private noncomputable def p21_sub_668 : DagTree := DagTree.split p21_sub_658 300751810812 p21_sub_667

noncomputable def p21_chunk_669 : DagTree := p21_sub_668

noncomputable def p21_node_670 : DagTree := DagTree.split p21_chunk_651 300678988027 p21_chunk_669

noncomputable def p21_node_671 : DagTree := DagTree.split p21_node_633 300670533046 p21_node_670

private noncomputable def p21_ent_672 : DagTree :=
  DagTree.entry 8624812250 213691940869 292127015200 [(1, .toTable 1)]

private noncomputable def p21_ent_673 : DagTree :=
  DagTree.entry 8624812252 213691940867 292127015200 [(1, .toTable 1)]

private noncomputable def p21_sub_674 : DagTree := DagTree.split p21_ent_672 300751827450 p21_ent_673

private noncomputable def p21_ent_675 : DagTree :=
  DagTree.entry 8624812750 213691941137 292127015968 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921614, opp0 := 213691942161, next0 := 292194125856, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691921614, opp0 := 213691942161, next0 := 292194125856, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921614, opp0 := 230871810321, next0 := 309373994016, footprint := 66, threats := ⟨206158430400, 512, 1, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8691921614, opp0 := 230871810321, next0 := 309373994016, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_676 : DagTree :=
  DagTree.entry 8624812762 213691941125 292127015968 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921626, opp0 := 213691942149, next0 := 292194125856, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691921626, opp0 := 213691942149, next0 := 292194125856, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921626, opp0 := 230871810309, next0 := 309373994016, footprint := 66, threats := ⟨206158430400, 512, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8691921626, opp0 := 230871810309, next0 := 309373994016, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_677 : DagTree := DagTree.split p21_ent_675 300751828718 p21_ent_676

private noncomputable def p21_sub_678 : DagTree := DagTree.split p21_sub_674 300751827452 p21_sub_677

private noncomputable def p21_ent_679 : DagTree :=
  DagTree.entry 8624812764 213691941123 292127015968 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921628, opp0 := 213691942147, next0 := 292194125856, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691921628, opp0 := 213691942147, next0 := 292194125856, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691921628, opp0 := 230871810307, next0 := 309373994016, footprint := 66, threats := ⟨206158430400, 512, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8691921628, opp0 := 230871810307, next0 := 309373994016, footprint := 61, threats := ⟨3272355843, 8254943, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_680 : DagTree :=
  DagTree.entry 8624813774 213691973905 292127049760 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691922638, opp0 := 213692039441, next0 := 292194224160, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691922638, opp0 := 213692039441, next0 := 292194224160, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691922638, opp0 := 230871843089, next0 := 309374027808, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8691922638, opp0 := 230871843089, next0 := 309374027808, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_681 : DagTree := DagTree.split p21_ent_679 300751828732 p21_ent_680

private noncomputable def p21_ent_682 : DagTree :=
  DagTree.entry 8624813786 213691973893 292127049760 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691922650, opp0 := 213692039429, next0 := 292194224160, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691922650, opp0 := 213692039429, next0 := 292194224160, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691922650, opp0 := 230871843077, next0 := 309374027808, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8691922650, opp0 := 230871843077, next0 := 309374027808, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_683 : DagTree :=
  DagTree.entry 8624844998 213691940873 292127047952 [(0, .toTable 6), (1, .toTable 1), (2, .toTable 5), (3, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_ent_684 : DagTree :=
  DagTree.entry 8624845510 213691941129 292127048720 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p21_sub_685 : DagTree := DagTree.split p21_ent_683 300751892950 p21_ent_684

private noncomputable def p21_sub_686 : DagTree := DagTree.split p21_ent_682 300751863546 p21_sub_685

private noncomputable def p21_sub_687 : DagTree := DagTree.split p21_sub_681 300751863534 p21_sub_686

private noncomputable def p21_sub_688 : DagTree := DagTree.split p21_sub_678 300751828730 p21_sub_687

noncomputable def p21_chunk_689 : DagTree := p21_sub_688

private noncomputable def p21_ent_690 : DagTree :=
  DagTree.entry 8624845014 213692006409 292127113504 [(1, .toTable 1), (3, .toTable 4), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p21_ent_691 : DagTree :=
  DagTree.entry 8624845526 213692006665 292127114272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691954390, opp0 := 213692007689, next0 := 292194224160, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8691954390, opp0 := 213692007689, next0 := 292194224160, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_692 : DagTree := DagTree.split p21_ent_690 300751958518 p21_ent_691

private noncomputable def p21_ent_693 : DagTree :=
  DagTree.entry 8624910534 213691940889 292127113504 [(1, .toTable 1), (3, .toTable 4), (5, .toTable 6), (6, .toMirror 6)]

private noncomputable def p21_ent_694 : DagTree :=
  DagTree.entry 8624911046 213691941145 292127114272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8692019910, opp0 := 213691942169, next0 := 292194224160, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8692019910, opp0 := 213691942169, next0 := 292194224160, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_695 : DagTree := DagTree.split p21_ent_693 300752024038 p21_ent_694

private noncomputable def p21_sub_696 : DagTree := DagTree.split p21_sub_692 300751959798 p21_sub_695

private noncomputable def p21_ent_697 : DagTree :=
  DagTree.entry 8626909254 213691940865 292129112200 [(0, .toTable 3), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_ent_698 : DagTree :=
  DagTree.entry 8626909262 213691940993 292129112336 []

private noncomputable def p21_sub_699 : DagTree := DagTree.split p21_ent_697 300756021454 p21_ent_698

private noncomputable def p21_ent_700 : DagTree :=
  DagTree.entry 8626909262 213691973633 292129144976 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p21_ent_701 : DagTree :=
  DagTree.entry 8626921501 213691961346 292129144928 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p21_ent_702 : DagTree :=
  DagTree.entry 8626909262 213696135169 292133306512 [(0, .toTable 2)]

private noncomputable def p21_sub_703 : DagTree := DagTree.split p21_ent_701 300756066429 p21_ent_702

private noncomputable def p21_sub_704 : DagTree := DagTree.split p21_ent_700 300756054238 p21_sub_703

private noncomputable def p21_sub_705 : DagTree := DagTree.split p21_sub_699 300756021598 p21_sub_704

private noncomputable def p21_sub_706 : DagTree := DagTree.split p21_sub_696 300752025318 p21_sub_705

noncomputable def p21_chunk_707 : DagTree := p21_sub_706

noncomputable def p21_node_708 : DagTree := DagTree.split p21_chunk_689 300751894230 p21_chunk_707

private noncomputable def p21_ent_709 : DagTree :=
  DagTree.entry 8626942030 213696135185 292133339296 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p21_ent_710 : DagTree :=
  DagTree.entry 8631103558 213691940873 292133306512 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (1, .toTable 2), (2, .toTable 5), (5, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (6, .toMirror 6)]

private noncomputable def p21_sub_711 : DagTree := DagTree.split p21_ent_709 300760281326 p21_ent_710

private noncomputable def p21_ent_712 : DagTree :=
  DagTree.entry 8631103574 213691941001 292133306656 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509010518, opp0 := 230871810185, next0 := 584191082784, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509010518, opp0 := 230871810185, next0 := 584191082784, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_713 : DagTree :=
  DagTree.entry 8631103700 213691940875 292133306656 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509010644, opp0 := 230871810059, next0 := 584191082784, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509010644, opp0 := 230871810059, next0 := 584191082784, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_714 : DagTree := DagTree.split p21_ent_712 300764410230 p21_ent_713

private noncomputable def p21_sub_715 : DagTree := DagTree.split p21_sub_711 300764410070 p21_sub_714

private noncomputable def p21_ent_716 : DagTree :=
  DagTree.entry 8631103574 213691973641 292133339296 [(1, .toTable 2), (2, .toTable 5), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p21_ent_717 : DagTree :=
  DagTree.entry 8631136326 213691941001 292133339408 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_718 : DagTree := DagTree.split p21_ent_716 300764442870 p21_ent_717

private noncomputable def p21_ent_719 : DagTree :=
  DagTree.entry 8631103702 213692039177 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509010646, opp0 := 230871908361, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509010646, opp0 := 230871908361, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_720 : DagTree :=
  DagTree.entry 8631169110 213691973769 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509076054, opp0 := 230871842953, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509076054, opp0 := 230871842953, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_721 : DagTree :=
  DagTree.entry 8631169236 213691973643 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509076180, opp0 := 230871842827, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509076180, opp0 := 230871842827, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_722 : DagTree := DagTree.split p21_ent_720 300764574070 p21_ent_721

private noncomputable def p21_sub_723 : DagTree := DagTree.split p21_ent_719 300764508662 p21_sub_722

private noncomputable def p21_sub_724 : DagTree := DagTree.split p21_sub_718 300764475734 p21_sub_723

private noncomputable def p21_sub_725 : DagTree := DagTree.split p21_sub_715 300764410356 p21_sub_724

noncomputable def p21_chunk_726 : DagTree := p21_sub_725

private noncomputable def p21_ent_727 : DagTree :=
  DagTree.entry 8631201876 213691941003 292133404960 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509108820, opp0 := 230871810187, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509108820, opp0 := 230871810187, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_728 : DagTree :=
  DagTree.entry 8643674566 213742260737 292196197384 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 213742261761, next0 := 292200392712, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 213742261761, next0 := 292200392712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 230922129921, next0 := 309380260872, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647868870, opp0 := 230922129921, next0 := 309380260872, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_729 : DagTree := DagTree.split p21_ent_727 300764606836 p21_ent_728

private noncomputable def p21_ent_730 : DagTree :=
  DagTree.entry 8643674844 213742260483 292196197408 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869148, opp0 := 213742261507, next0 := 292200392736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647869148, opp0 := 213742261507, next0 := 292200392736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869148, opp0 := 230922129667, next0 := 309380260896, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647869148, opp0 := 230922129667, next0 := 309380260896, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_731 : DagTree :=
  DagTree.entry 8643698694 213742260225 292196221000 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 213742260289, next0 := 292200415368, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 213742260289, next0 := 292200415368, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 230922129409, next0 := 309380284488, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 230922129409, next0 := 309380284488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_732 : DagTree := DagTree.split p21_ent_730 300839872252 p21_ent_731

private noncomputable def p21_sub_733 : DagTree := DagTree.split p21_sub_729 300839871950 p21_sub_732

private noncomputable def p21_ent_734 : DagTree :=
  DagTree.entry 8643698710 213742260233 292196221024 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 213742260297, next0 := 292200415392, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 213742260297, next0 := 292200415392, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 230922129417, next0 := 309380284512, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 230922129417, next0 := 309380284512, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_735 : DagTree :=
  DagTree.entry 8643698714 213742260229 292196221024 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 213742260293, next0 := 292200415392, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 213742260293, next0 := 292200415392, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 230922129413, next0 := 309380284512, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 230922129413, next0 := 309380284512, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_736 : DagTree := DagTree.split p21_ent_734 300839919734 p21_ent_735

private noncomputable def p21_ent_737 : DagTree :=
  DagTree.entry 8643699350 213742260553 292196221984 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893654, opp0 := 213742261577, next0 := 292200417312, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8647893654, opp0 := 213742261577, next0 := 292200417312, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893654, opp0 := 230922129737, next0 := 309380285472, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8647893654, opp0 := 230922129737, next0 := 309380285472, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_738 : DagTree :=
  DagTree.entry 8691921094 213691924745 292194107920 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p21_ent_739 : DagTree :=
  DagTree.entry 8691920974 213691940881 292194123936 [(4, .toTable 1)]

private noncomputable def p21_sub_740 : DagTree := DagTree.split p21_ent_738 300886029014 p21_ent_739

private noncomputable def p21_sub_741 : DagTree := DagTree.split p21_ent_737 300839921334 p21_sub_740

private noncomputable def p21_sub_742 : DagTree := DagTree.split p21_sub_736 300839919738 p21_sub_741

private noncomputable def p21_sub_743 : DagTree := DagTree.split p21_sub_733 300839919694 p21_sub_742

noncomputable def p21_chunk_744 : DagTree := p21_sub_743

noncomputable def p21_node_745 : DagTree := DagTree.split p21_chunk_726 300764574196 p21_chunk_744

noncomputable def p21_node_746 : DagTree := DagTree.split p21_node_708 300760215774 p21_node_745

noncomputable def p21_node_747 : DagTree := DagTree.split p21_node_671 300751827166 p21_node_746

private noncomputable def p21_ent_748 : DagTree :=
  DagTree.entry 8691920966 213694021633 292196204680 [(4, .toTable 3)]

private noncomputable def p21_ent_749 : DagTree :=
  DagTree.entry 8691920986 213694021637 292196204704 [(4, .toTable 3)]

private noncomputable def p21_sub_750 : DagTree := DagTree.split p21_ent_748 300888125646 p21_ent_749

private noncomputable def p21_ent_751 : DagTree :=
  DagTree.entry 8691920988 213694021635 292196204704 [(4, .toTable 3)]

private noncomputable def p21_ent_752 : DagTree :=
  DagTree.entry 8691921094 213694021641 292196204816 [(4, .toTable 3)]

private noncomputable def p21_sub_753 : DagTree := DagTree.split p21_ent_751 300888125692 p21_ent_752

private noncomputable def p21_sub_754 : DagTree := DagTree.split p21_sub_750 300888125690 p21_sub_753

private noncomputable def p21_ent_755 : DagTree :=
  DagTree.entry 8691921606 213694021897 292196205584 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_756 : DagTree :=
  DagTree.entry 8691921614 213694038289 292196221984 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_757 : DagTree := DagTree.split p21_ent_755 300888127190 p21_ent_756

private noncomputable def p21_ent_758 : DagTree :=
  DagTree.entry 8691921626 213694038277 292196221984 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_759 : DagTree :=
  DagTree.entry 8691921628 213694038275 292196221984 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_760 : DagTree := DagTree.split p21_ent_758 300888143610 p21_ent_759

private noncomputable def p21_sub_761 : DagTree := DagTree.split p21_sub_757 300888143598 p21_sub_760

private noncomputable def p21_sub_762 : DagTree := DagTree.split p21_sub_754 300888125910 p21_sub_761

noncomputable def p21_chunk_763 : DagTree := p21_sub_762

private noncomputable def p21_ent_764 : DagTree :=
  DagTree.entry 8691922638 213694071057 292196255776 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_765 : DagTree :=
  DagTree.entry 8691922650 213694071045 292196255776 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_766 : DagTree := DagTree.split p21_ent_764 300888178414 p21_ent_765

private noncomputable def p21_ent_767 : DagTree :=
  DagTree.entry 8691953862 213694038025 292196253968 [(4, .toTable 3)]

private noncomputable def p21_ent_768 : DagTree :=
  DagTree.entry 8691953878 213694103561 292196319520 [(4, .toTable 3)]

private noncomputable def p21_sub_769 : DagTree := DagTree.split p21_ent_767 300888207830 p21_ent_768

private noncomputable def p21_sub_770 : DagTree := DagTree.split p21_sub_766 300888178426 p21_sub_769

private noncomputable def p21_ent_771 : DagTree :=
  DagTree.entry 8692019398 213694038041 292196319520 [(4, .toTable 3)]

private noncomputable def p21_ent_772 : DagTree :=
  DagTree.entry 8691921102 213826158609 292328341792 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p21_sub_773 : DagTree := DagTree.split p21_ent_771 300888338918 p21_ent_772

private noncomputable def p21_ent_774 : DagTree :=
  DagTree.entry 8696115270 213828239361 292334616712 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131654, opp0 := 214096674817, next0 := 292603068552, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8696131654, opp0 := 214096674817, next0 := 292603068552, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131654, opp0 := 231008108545, next0 := 309514502280, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8696131654, opp0 := 231008108545, next0 := 309514502280, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_775 : DagTree :=
  DagTree.entry 8696115290 213828239365 292334616736 [(2, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131674, opp0 := 214096674821, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8696131674, opp0 := 214096674821, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131674, opp0 := 231008108549, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8696131674, opp0 := 231008108549, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_776 : DagTree :=
  DagTree.entry 8696115292 213828239363 292334616736 [(2, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131676, opp0 := 214096674819, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8696131676, opp0 := 214096674819, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8696131676, opp0 := 231008108547, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8696131676, opp0 := 231008108547, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_777 : DagTree := DagTree.split p21_ent_775 301030732026 p21_ent_776

private noncomputable def p21_sub_778 : DagTree := DagTree.split p21_ent_774 301030731982 p21_sub_777

private noncomputable def p21_sub_779 : DagTree := DagTree.split p21_sub_773 301020262894 p21_sub_778

private noncomputable def p21_sub_780 : DagTree := DagTree.split p21_sub_770 300888273398 p21_sub_779

noncomputable def p21_chunk_781 : DagTree := p21_sub_780

noncomputable def p21_node_782 : DagTree := DagTree.split p21_chunk_763 300888143612 p21_chunk_781

private noncomputable def p21_ent_783 : DagTree :=
  DagTree.entry 8696115398 213828239369 292334616848 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_ent_784 : DagTree :=
  DagTree.entry 8696115398 213828255745 292334633224 [(0, .toTable 2), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_sub_785 : DagTree := DagTree.split p21_ent_783 301030732246 p21_ent_784

private noncomputable def p21_ent_786 : DagTree :=
  DagTree.entry 8696115418 213828255749 292334633248 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_787 : DagTree :=
  DagTree.entry 8696115420 213828255747 292334633248 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_788 : DagTree := DagTree.split p21_ent_786 301030748666 p21_ent_787

private noncomputable def p21_sub_789 : DagTree := DagTree.split p21_sub_785 301030748622 p21_sub_788

private noncomputable def p21_ent_790 : DagTree :=
  DagTree.entry 8696115406 213828288513 292334666000 []

private noncomputable def p21_ent_791 : DagTree :=
  DagTree.entry 8696148166 213828255753 292334666000 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_sub_792 : DagTree := DagTree.split p21_ent_790 301030781406 p21_ent_791

private noncomputable def p21_ent_793 : DagTree :=
  DagTree.entry 8696148182 213828321289 292334731552 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_794 : DagTree :=
  DagTree.entry 8696213702 213828255769 292334731552 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_795 : DagTree :=
  DagTree.entry 8698208285 213826162690 292334633056 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 214094598146, next0 := 292603068576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 214094598146, next0 := 292603068576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 231006031874, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8698208349, opp0 := 231006031874, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_796 : DagTree := DagTree.split p21_ent_794 301030945254 p21_ent_795

private noncomputable def p21_sub_797 : DagTree := DagTree.split p21_ent_793 301030879734 p21_sub_796

private noncomputable def p21_sub_798 : DagTree := DagTree.split p21_sub_792 301030814166 p21_sub_797

private noncomputable def p21_sub_799 : DagTree := DagTree.split p21_sub_789 301030748668 p21_sub_798

noncomputable def p21_chunk_800 : DagTree := p21_sub_799

private noncomputable def p21_ent_801 : DagTree :=
  DagTree.entry 8761126940 213759033347 292330422368 []

private noncomputable def p21_ent_802 : DagTree :=
  DagTree.entry 8777892572 213746454787 292334609440 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_803 : DagTree := DagTree.split p21_ent_801 301091549308 p21_ent_802

private noncomputable def p21_ent_804 : DagTree :=
  DagTree.entry 8777918102 213746487625 292334667808 []

private noncomputable def p21_ent_805 : DagTree :=
  DagTree.entry 8826732573 213697736706 292334731360 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283704639517, opp0 := 213966172162, next0 := 567481073760, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 283704639517, opp0 := 213966172162, next0 := 567481073760, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_806 : DagTree := DagTree.split p21_ent_804 301112585910 p21_ent_805

private noncomputable def p21_sub_807 : DagTree := DagTree.split p21_sub_803 301112502012 p21_sub_806

private noncomputable def p21_ent_808 : DagTree :=
  DagTree.entry 8826765323 213697703956 292334731360 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26006634507, opp0 := 213966139412, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26006634507, opp0 := 213966139412, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_809 : DagTree :=
  DagTree.entry 8696115406 214096691201 292603068688 []

private noncomputable def p21_sub_810 : DagTree := DagTree.split p21_ent_808 301161496683 p21_ent_809

private noncomputable def p21_ent_811 : DagTree :=
  DagTree.entry 10757660738 211565481985 292133404804 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (5, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p21_ent_812 : DagTree :=
  DagTree.entry 10757660746 211565481989 292133404816 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p21_ent_813 : DagTree :=
  DagTree.entry 10791233088 211531911552 292133406721 []

private noncomputable def p21_sub_814 : DagTree := DagTree.split p21_ent_812 302891065562 p21_ent_813

private noncomputable def p21_sub_815 : DagTree := DagTree.split p21_ent_811 302891065542 p21_sub_814

private noncomputable def p21_sub_816 : DagTree := DagTree.split p21_sub_810 301299184094 p21_sub_815

private noncomputable def p21_sub_817 : DagTree := DagTree.split p21_sub_807 301161463933 p21_sub_816

noncomputable def p21_chunk_818 : DagTree := p21_sub_817

noncomputable def p21_node_819 : DagTree := DagTree.split p21_chunk_800 301032841341 p21_chunk_818

noncomputable def p21_node_820 : DagTree := DagTree.split p21_node_782 301030732028 p21_node_819

private noncomputable def p21_ent_821 : DagTree :=
  DagTree.entry 10791248960 211531895680 292133406721 []

private noncomputable def p21_ent_822 : DagTree :=
  DagTree.entry 10772337366 211613656329 292196255776 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 211613721865, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 211613721865, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 228793525513, next0 := 309380319264, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 10776531670, opp0 := 228793525513, next0 := 309380319264, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_823 : DagTree := DagTree.split p21_ent_821 302924655681 p21_ent_822

private noncomputable def p21_ent_824 : DagTree :=
  DagTree.entry 10772337370 211613656325 292196255776 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 211613721861, next0 := 292200515616, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 211613721861, next0 := 292200515616, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 228793525509, next0 := 309380319264, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 10776531674, opp0 := 228793525509, next0 := 309380319264, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_825 : DagTree :=
  DagTree.entry 10789061068 211596873731 292196196880 []

private noncomputable def p21_sub_826 : DagTree := DagTree.split p21_ent_824 302968593146 p21_ent_825

private noncomputable def p21_sub_827 : DagTree := DagTree.split p21_sub_823 302968593142 p21_sub_826

private noncomputable def p21_ent_828 : DagTree :=
  DagTree.entry 10789093597 211596963842 292196319520 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287901, opp0 := 211596964098, next0 := 292200514080, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10793287901, opp0 := 211596964098, next0 := 292200514080, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287901, opp0 := 228776833026, next0 := 309380383008, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 10793287901, opp0 := 228776833026, next0 := 309380383008, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_829 : DagTree :=
  DagTree.entry 10789093827 211596963840 292196319748 []

private noncomputable def p21_sub_830 : DagTree := DagTree.split p21_ent_828 302985413117 p21_ent_829

private noncomputable def p21_ent_831 : DagTree :=
  DagTree.entry 10856710275 211529281612 292196253968 []

private noncomputable def p21_ent_832 : DagTree :=
  DagTree.entry 10856710291 211529347148 292196319520 []

private noncomputable def p21_ent_833 : DagTree :=
  DagTree.entry 10793264576 211731091969 292334618626 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 5))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 5))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 5))), (6, .toMirror 6)]

private noncomputable def p21_sub_834 : DagTree := DagTree.split p21_ent_832 303053029811 p21_ent_833

private noncomputable def p21_sub_835 : DagTree := DagTree.split p21_ent_831 303052964243 p21_sub_834

private noncomputable def p21_sub_836 : DagTree := DagTree.split p21_sub_830 302985413575 p21_sub_835

private noncomputable def p21_sub_837 : DagTree := DagTree.split p21_sub_827 302985257948 p21_sub_836

noncomputable def p21_chunk_838 : DagTree := p21_sub_837

private noncomputable def p21_ent_839 : DagTree :=
  DagTree.entry 10906555094 211617850633 292334667808 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11174990550, opp0 := 211617916169, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11174990550, opp0 := 211617916169, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11174990550, opp0 := 228797719817, next0 := 309782972448, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 11174990550, opp0 := 228797719817, next0 := 309782972448, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p21_ent_840 : DagTree :=
  DagTree.entry 10906555098 211617850629 292334667808 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11174990554, opp0 := 211617916165, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11174990554, opp0 := 211617916165, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11174990554, opp0 := 228797719813, next0 := 309782972448, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 11174990554, opp0 := 228797719813, next0 := 309782972448, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p21_sub_841 : DagTree := DagTree.split p21_ent_839 303241222902 p21_ent_840

private noncomputable def p21_ent_842 : DagTree :=
  DagTree.entry 10923327692 211596882179 292330471952 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 100516)))]

private noncomputable def p21_ent_843 : DagTree :=
  DagTree.entry 10923327708 211596947715 292330537504 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 211865383171, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 211865383171, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 228776816899, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 228776816899, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p21_sub_844 : DagTree := DagTree.split p21_ent_842 303253799644 p21_ent_843

private noncomputable def p21_sub_845 : DagTree := DagTree.split p21_sub_841 303241222906 p21_sub_844

private noncomputable def p21_ent_846 : DagTree :=
  DagTree.entry 10923327708 211601076483 292334666272 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 211601142019, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28103196892, opp0 := 211869511939, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 28103196892, opp0 := 211869511939, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 228780945667, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 11191763164, opp0 := 228780945667, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p21_ent_847 : DagTree :=
  DagTree.entry 10923311319 211601158152 292334731552 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746775, opp0 := 211601158408, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191746775, opp0 := 211601158408, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746775, opp0 := 228781027336, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 11191746775, opp0 := 228781027336, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_848 : DagTree := DagTree.split p21_ent_846 303257993980 p21_ent_847

private noncomputable def p21_ent_849 : DagTree :=
  DagTree.entry 10923311325 211601158146 292334731552 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746781, opp0 := 211601158402, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11191746781, opp0 := 211601158402, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746781, opp0 := 228781027330, next0 := 309783036192, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 11191746781, opp0 := 228781027330, next0 := 309783036192, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_850 : DagTree :=
  DagTree.entry 10906620630 211886286089 292603168800 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p21_ent_851 : DagTree :=
  DagTree.entry 10906620634 211886286085 292603168800 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p21_sub_852 : DagTree := DagTree.split p21_ent_850 303509789430 p21_ent_851

private noncomputable def p21_sub_853 : DagTree := DagTree.split p21_ent_849 303258042877 p21_sub_852

private noncomputable def p21_sub_854 : DagTree := DagTree.split p21_sub_848 303258042871 p21_sub_853

private noncomputable def p21_sub_855 : DagTree := DagTree.split p21_sub_845 303253865212 p21_sub_854

noncomputable def p21_chunk_856 : DagTree := p21_sub_855

noncomputable def p21_node_857 : DagTree := DagTree.split p21_chunk_838 303127883202 p21_chunk_856

private noncomputable def p21_ent_858 : DagTree :=
  DagTree.entry 10923327708 211865317635 292598907424 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 211865383171, next0 := 292603167264, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 211865383171, next0 := 292603167264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28103196892, opp0 := 211869511939, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 28103196892, opp0 := 211869511939, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 229045186819, next0 := 309782970912, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 10927522012, opp0 := 229045186819, next0 := 309782970912, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 100549)))]

private noncomputable def p21_ent_859 : DagTree :=
  DagTree.entry 10923393244 211869511939 292603167264 [(5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 197)))]

private noncomputable def p21_sub_860 : DagTree := DagTree.split p21_ent_858 303522235132 p21_ent_859

private noncomputable def p21_ent_861 : DagTree :=
  DagTree.entry 10929569986 211863220481 292603052548 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_ent_862 : DagTree :=
  DagTree.entry 10929571010 211863220993 292603054084 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10929587394, opp0 := 211863220997, next0 := 292603070472, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 10929587394, opp0 := 211863220997, next0 := 292603070472, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_sub_863 : DagTree := DagTree.split p21_ent_861 303532622534 p21_ent_862

private noncomputable def p21_sub_864 : DagTree := DagTree.split p21_sub_860 303526560508 p21_sub_863

private noncomputable def p21_ent_865 : DagTree :=
  DagTree.entry 11812472220 210472796739 292095531040 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p21_ent_866 : DagTree :=
  DagTree.entry 11812476316 210476991043 292099729440 []

private noncomputable def p21_sub_867 : DagTree := DagTree.split p21_ent_865 303908003260 p21_ent_866

private noncomputable def p21_ent_868 : DagTree :=
  DagTree.entry 11812476316 210506351171 292129089568 []

private noncomputable def p21_ent_869 : DagTree :=
  DagTree.entry 11813082314 210505868053 292129212448 [(4, .toTable 4)]

private noncomputable def p21_ent_870 : DagTree :=
  DagTree.entry 11829289409 210493854208 292133405698 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p21_sub_871 : DagTree := DagTree.split p21_ent_869 303942294762 p21_ent_870

private noncomputable def p21_sub_872 : DagTree := DagTree.split p21_ent_868 303941565884 p21_sub_871

private noncomputable def p21_sub_873 : DagTree := DagTree.split p21_sub_867 303912205756 p21_sub_872

private noncomputable def p21_sub_874 : DagTree := DagTree.split p21_sub_864 303532625094 p21_sub_873

noncomputable def p21_chunk_875 : DagTree := p21_sub_874

private noncomputable def p21_ent_876 : DagTree :=
  DagTree.entry 11833483589 210489659530 292133405200 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11833483605, opp0 := 227669528714, next0 := 309313274400, footprint := 80, threats := ⟨206208761856, 0, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 11833483605, opp0 := 227669528714, next0 := 309313274400, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_877 : DagTree :=
  DagTree.entry 11946694044 210573460035 292330416160 []

private noncomputable def p21_sub_878 : DagTree := DagTree.split p21_ent_876 303966888789 p21_ent_877

private noncomputable def p21_ent_879 : DagTree :=
  DagTree.entry 11947300042 210572976917 292330539040 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12215735498, opp0 := 210577171221, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 12215735498, opp0 := 210577171221, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11951494346, opp0 := 210841412373, next0 := 292603168800, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 11951494346, opp0 := 210841412373, next0 := 292603168800, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11951494346, opp0 := 227752846101, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 11951494346, opp0 := 227752846101, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p21_ent_880 : DagTree :=
  DagTree.entry 11980255745 210539905472 292330423298 [(5, .toTable 3)]

private noncomputable def p21_sub_881 : DagTree := DagTree.split p21_ent_879 304277839082 p21_ent_880

private noncomputable def p21_sub_882 : DagTree := DagTree.split p21_sub_878 304277110204 p21_sub_881

private noncomputable def p21_ent_883 : DagTree :=
  DagTree.entry 11980255765 210539905482 292330423328 [(5, .toTable 3)]

private noncomputable def p21_ent_884 : DagTree :=
  DagTree.entry 11980255757 210539906498 292330424336 [(5, .toTable 3)]

private noncomputable def p21_sub_885 : DagTree := DagTree.split p21_ent_883 304310679093 p21_ent_884

private noncomputable def p21_ent_886 : DagTree :=
  DagTree.entry 11980272131 210539939264 292330473476 [(5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_887 : DagTree :=
  DagTree.entry 11980272131 210544132544 292334666756 [(5, .toTable 0)]

private noncomputable def p21_ent_888 : DagTree :=
  DagTree.entry 11850248199 210942591168 292603101448 []

private noncomputable def p21_sub_889 : DagTree := DagTree.split p21_ent_887 304314938887 p21_ent_888

private noncomputable def p21_sub_890 : DagTree := DagTree.split p21_ent_886 304310745607 p21_sub_889

private noncomputable def p21_sub_891 : DagTree := DagTree.split p21_sub_885 304310680093 p21_sub_890

private noncomputable def p21_sub_892 : DagTree := DagTree.split p21_sub_882 304310679043 p21_sub_891

noncomputable def p21_chunk_893 : DagTree := p21_sub_892

noncomputable def p21_node_894 : DagTree := DagTree.split p21_chunk_875 303962695107 p21_chunk_893

noncomputable def p21_node_895 : DagTree := DagTree.split p21_node_857 303509789434 p21_node_894

noncomputable def p21_node_896 : DagTree := DagTree.split p21_node_820 302924639809 p21_node_895

noncomputable def p21_node_897 : DagTree := DagTree.split p21_node_747 300886044910 p21_node_896

private noncomputable def p21_ent_898 : DagTree :=
  DagTree.entry 12118749186 210674155713 292603166980 [(5, .toTable 0)]

private noncomputable def p21_ent_899 : DagTree :=
  DagTree.entry 12248692224 210544099776 292603054081 [(5, .toMirror 6)]

private noncomputable def p21_sub_900 : DagTree := DagTree.split p21_ent_898 304721916166 p21_ent_899

private noncomputable def p21_ent_901 : DagTree :=
  DagTree.entry 12903519507 209385947852 292099729440 [(2, .toTable 5), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p21_ent_902 : DagTree :=
  DagTree.entry 14194311431 208594272968 292598846480 [(2, .toTable 6)]

private noncomputable def p21_sub_903 : DagTree := DagTree.split p21_ent_901 305003248947 p21_ent_902

private noncomputable def p21_sub_904 : DagTree := DagTree.split p21_sub_900 304851746305 p21_sub_903

private noncomputable def p21_ent_905 : DagTree :=
  DagTree.entry 14198505735 208594273992 292603041808 [(2, .toTable 6)]

private noncomputable def p21_ent_906 : DagTree :=
  DagTree.entry 15033721923 207232799616 292076783620 [(5, .toTable 4)]

private noncomputable def p21_sub_907 : DagTree := DagTree.split p21_ent_905 306801547543 p21_ent_906

private noncomputable def p21_ent_908 : DagTree :=
  DagTree.entry 15033721923 207234831232 292078815236 [(5, .toTable 4)]

private noncomputable def p21_ent_909 : DagTree :=
  DagTree.entry 15054685376 207234839296 292099786753 [(5, .toTable 2)]

private noncomputable def p21_sub_910 : DagTree := DagTree.split p21_ent_908 307112537159 p21_ent_909

private noncomputable def p21_sub_911 : DagTree := DagTree.split p21_sub_907 307110505543 p21_sub_910

private noncomputable def p21_sub_912 : DagTree := DagTree.split p21_sub_904 306793157911 p21_sub_911

noncomputable def p21_chunk_913 : DagTree := p21_sub_912

private noncomputable def p21_ent_914 : DagTree :=
  DagTree.entry 15054750912 207234839297 292099852290 [(5, .toTable 4)]

private noncomputable def p21_ent_915 : DagTree :=
  DagTree.entry 15067304646 207322883337 292200450064 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067304662, opp0 := 224502752521, next0 := 309380319264, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 15067304662, opp0 := 224502752521, next0 := 309380319264, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_916 : DagTree := DagTree.split p21_ent_914 307154603202 p21_ent_915

private noncomputable def p21_ent_917 : DagTree :=
  DagTree.entry 15067304142 207452971281 292330537504 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15071498446, opp0 := 224632840465, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15071498446, opp0 := 224632840465, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_918 : DagTree :=
  DagTree.entry 15067304142 207457100049 292334666272 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067369678, opp0 := 224636969233, next0 := 309514600992, footprint := 80, threats := ⟨206208761856, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15067369678, opp0 := 224636969233, next0 := 309514600992, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_919 : DagTree := DagTree.split p21_ent_917 307397841646 p21_ent_918

private noncomputable def p21_sub_920 : DagTree := DagTree.split p21_sub_916 307267754710 p21_sub_919

private noncomputable def p21_ent_921 : DagTree :=
  DagTree.entry 15067304410 207457101317 292334667808 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067369946, opp0 := 224636970501, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15067369946, opp0 := 224636970501, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_922 : DagTree :=
  DagTree.entry 15067304662 207457101065 292334667808 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15067370198, opp0 := 224636970249, next0 := 309514602528, footprint := 80, threats := ⟨206208761856, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15067370198, opp0 := 224636970249, next0 := 309514602528, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_923 : DagTree := DagTree.split p21_ent_921 307401972218 p21_ent_922

private noncomputable def p21_ent_924 : DagTree :=
  DagTree.entry 3327399296 236242600512 309380261889 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 236242600513, next0 := 309514479618, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 236242600513, next0 := 309514479618, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553083213184, opp0 := 511120507456, next0 := 1134013982721, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 553083213184, opp0 := 511120507456, next0 := 1134013982721, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_925 : DagTree :=
  DagTree.entry 3595834752 236376818240 309782915073 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553351648640, opp0 := 511254725184, next0 := 1134416635905, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 553351648640, opp0 := 511254725184, next0 := 1134416635905, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_926 : DagTree :=
  DagTree.entry 3595834754 236376818241 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 553351648642, opp0 := 511254725185, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 553351648642, opp0 := 511254725185, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_927 : DagTree := DagTree.split p21_ent_925 313378749825 p21_ent_926

private noncomputable def p21_sub_928 : DagTree := DagTree.split p21_ent_924 312707661185 p21_sub_927

private noncomputable def p21_sub_929 : DagTree := DagTree.split p21_sub_923 307401972470 p21_sub_928

private noncomputable def p21_sub_930 : DagTree := DagTree.split p21_sub_920 307401970414 p21_sub_929

noncomputable def p21_chunk_931 : DagTree := p21_sub_930

noncomputable def p21_node_932 : DagTree := DagTree.split p21_chunk_913 307154472129 p21_chunk_931

private noncomputable def p21_ent_933 : DagTree :=
  DagTree.entry 3595834762 236376818245 309782915088 []

private noncomputable def p21_ent_934 : DagTree :=
  DagTree.entry 6464758976 233004602112 309279623169 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 233004602113, next0 := 309279655938, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 233004602113, next0 := 309279655938, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_935 : DagTree := DagTree.split p21_ent_933 313378749850 p21_ent_934

private noncomputable def p21_ent_936 : DagTree :=
  DagTree.entry 6464816323 233004643072 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464816331, opp0 := 233004643076, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6464816331, opp0 := 233004643076, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_937 : DagTree :=
  DagTree.entry 6464824512 233004634880 309279721473 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_sub_938 : DagTree := DagTree.split p21_ent_936 315744537799 p21_ent_937

private noncomputable def p21_sub_939 : DagTree := DagTree.split p21_sub_935 315744382145 p21_sub_938

private noncomputable def p21_ent_940 : DagTree :=
  DagTree.entry 6464824514 233004634881 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824522, opp0 := 233004634885, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 6464824522, opp0 := 233004634885, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_941 : DagTree :=
  DagTree.entry 7555256343 232014749768 309380268192 [(1, .toTable 2), (4, .toTable 4)]

private noncomputable def p21_sub_942 : DagTree := DagTree.split p21_ent_940 315744545990 p21_ent_941

private noncomputable def p21_ent_943 : DagTree :=
  DagTree.entry 7555272727 232014749896 309380284704 []

private noncomputable def p21_ent_944 : DagTree :=
  DagTree.entry 7555256727 232417402952 309782921760 []

private noncomputable def p21_ent_945 : DagTree :=
  DagTree.entry 7819497879 232153161800 309782921760 []

private noncomputable def p21_sub_946 : DagTree := DagTree.split p21_ent_944 317338178487 p21_ent_945

private noncomputable def p21_sub_947 : DagTree := DagTree.split p21_ent_943 316935557431 p21_sub_946

private noncomputable def p21_sub_948 : DagTree := DagTree.split p21_sub_942 316935524535 p21_sub_947

private noncomputable def p21_sub_949 : DagTree := DagTree.split p21_sub_939 315744545985 p21_sub_948

noncomputable def p21_chunk_950 : DagTree := p21_sub_949

private noncomputable def p21_ent_951 : DagTree :=
  DagTree.entry 7823691799 232148967496 309782921376 [(1, .toTable 1)]

private noncomputable def p21_ent_952 : DagTree :=
  DagTree.entry 7823692055 232148967624 309782921760 []

private noncomputable def p21_sub_953 : DagTree := DagTree.split p21_ent_951 317606613175 p21_ent_952

private noncomputable def p21_ent_954 : DagTree :=
  DagTree.entry 7823699971 232148959424 309782921476 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_ent_955 : DagTree :=
  DagTree.entry 7823699979 232148959428 309782921488 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_956 : DagTree := DagTree.split p21_ent_954 317606621447 p21_ent_955

private noncomputable def p21_sub_957 : DagTree := DagTree.split p21_sub_953 317606613815 p21_sub_956

private noncomputable def p21_ent_958 : DagTree :=
  DagTree.entry 8593367133 230855053314 309258682528 []

private noncomputable def p21_ent_959 : DagTree :=
  DagTree.entry 8624812486 230871793673 309306868240 []

private noncomputable def p21_sub_960 : DagTree := DagTree.split p21_ent_958 317852049661 p21_ent_959

private noncomputable def p21_ent_961 : DagTree :=
  DagTree.entry 8624828486 230871793665 309306884232 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691937350, opp0 := 230871826433, next0 := 309374025864, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8691937350, opp0 := 230871826433, next0 := 309374025864, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_962 : DagTree :=
  DagTree.entry 8624828506 230871793669 309306884256 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691937370, opp0 := 230871826437, next0 := 309374025888, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8691937370, opp0 := 230871826437, next0 := 309374025888, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_963 : DagTree :=
  DagTree.entry 8624828508 230871793667 309306884256 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8691937372, opp0 := 230871826435, next0 := 309374025888, footprint := 68, threats := ⟨206158442496, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 8691937372, opp0 := 230871826435, next0 := 309374025888, footprint := 59, threats := ⟨3272343747, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_964 : DagTree := DagTree.split p21_ent_962 317931712762 p21_ent_963

private noncomputable def p21_sub_965 : DagTree := DagTree.split p21_ent_961 317931712718 p21_sub_964

private noncomputable def p21_sub_966 : DagTree := DagTree.split p21_sub_960 317931680726 p21_sub_965

private noncomputable def p21_sub_967 : DagTree := DagTree.split p21_sub_957 317606621467 p21_sub_966

noncomputable def p21_chunk_968 : DagTree := p21_sub_967

noncomputable def p21_node_969 : DagTree := DagTree.split p21_chunk_950 317602419639 p21_chunk_968

noncomputable def p21_node_970 : DagTree := DagTree.split p21_node_932 313378749830 p21_node_969

private noncomputable def p21_ent_971 : DagTree :=
  DagTree.entry 8624910534 230871810057 309306982672 [(0, .toTable 6), (1, .toTable 1), (3, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_ent_972 : DagTree :=
  DagTree.entry 8624911046 230871810313 309306983440 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8692019910, opp0 := 230871811337, next0 := 309374093328, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8692019910, opp0 := 230871811337, next0 := 309374093328, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_973 : DagTree := DagTree.split p21_ent_971 317931893206 p21_ent_972

private noncomputable def p21_ent_974 : DagTree :=
  DagTree.entry 8626909262 230871810049 309308981392 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103566, opp0 := 230871810065, next0 := 309313175712, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8631103566, opp0 := 230871810065, next0 := 309313175712, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_975 : DagTree :=
  DagTree.entry 8631169110 230871842825 309313274016 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283509076054, opp0 := 230871842953, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 283509076054, opp0 := 230871842953, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_976 : DagTree := DagTree.split p21_ent_974 317935890654 p21_ent_975

private noncomputable def p21_sub_977 : DagTree := DagTree.split p21_sub_973 317931894486 p21_sub_976

private noncomputable def p21_ent_978 : DagTree :=
  DagTree.entry 8692019398 230873907209 309376188688 [(4, .toTable 3)]

private noncomputable def p21_ent_979 : DagTree :=
  DagTree.entry 8696115406 231008124929 309514502416 []

private noncomputable def p21_sub_980 : DagTree := DagTree.split p21_ent_978 318068208086 p21_ent_979

private noncomputable def p21_ent_981 : DagTree :=
  DagTree.entry 8696213702 231008124937 309514600720 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_982 : DagTree :=
  DagTree.entry 8826732637 230877605890 309514600608 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_ent_983 : DagTree :=
  DagTree.entry 8826765387 230877573140 309514600608 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_sub_984 : DagTree := DagTree.split p21_ent_982 318341333245 p21_ent_983

private noncomputable def p21_sub_985 : DagTree := DagTree.split p21_ent_981 318210814422 p21_sub_984

private noncomputable def p21_sub_986 : DagTree := DagTree.split p21_sub_980 318210617822 p21_sub_985

private noncomputable def p21_sub_987 : DagTree := DagTree.split p21_sub_977 317944443126 p21_sub_986

noncomputable def p21_chunk_988 : DagTree := p21_sub_987

private noncomputable def p21_ent_989 : DagTree :=
  DagTree.entry 8981389505 230991384576 309783036162 [(0, .toMirror 6), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981390017, opp0 := 230991384832, next0 := 309783036930, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8981390017, opp0 := 230991384832, next0 := 309783036930, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_990 : DagTree :=
  DagTree.entry 10860970066 228709150861 309380383008 []

private noncomputable def p21_sub_991 : DagTree := DagTree.split p21_ent_989 318764425667 p21_ent_990

private noncomputable def p21_ent_992 : DagTree :=
  DagTree.entry 11812476316 227652665923 309275404320 []

private noncomputable def p21_ent_993 : DagTree :=
  DagTree.entry 11980272135 227724001728 309514535944 [(0, .toTable 6)]

private noncomputable def p21_sub_994 : DagTree := DagTree.split p21_ent_992 321087880636 p21_ent_993

private noncomputable def p21_sub_995 : DagTree := DagTree.split p21_sub_991 320241353074 p21_sub_994

private noncomputable def p21_ent_996 : DagTree :=
  DagTree.entry 11984450049 227719774656 309514486786 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466433, opp0 := 227719775680, next0 := 309514504194, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 11984466433, opp0 := 227719775680, next0 := 309514504194, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466433, opp0 := 227988210112, next0 := 309782938626, footprint := 66, threats := ⟨206158430400, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 11984466433, opp0 := 227988210112, next0 := 309782938626, footprint := 61, threats := ⟨3272355843, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_997 : DagTree :=
  DagTree.entry 11984450069 227719774666 309514486816 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466453, opp0 := 227719775690, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 11984466453, opp0 := 227719775690, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466453, opp0 := 227988210122, next0 := 309782938656, footprint := 66, threats := ⟨206158430400, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 11984466453, opp0 := 227988210122, next0 := 309782938656, footprint := 61, threats := ⟨3272355843, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 130)))]

private noncomputable def p21_sub_998 : DagTree := DagTree.split p21_ent_996 321498936835 p21_ent_997

private noncomputable def p21_ent_999 : DagTree :=
  DagTree.entry 11984450061 227719775682 309514487824 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466445, opp0 := 227719775698, next0 := 309514504224, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 11984466445, opp0 := 227719775698, next0 := 309514504224, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11984466445, opp0 := 227988211138, next0 := 309782939664, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 11984466445, opp0 := 227988211138, next0 := 309782939664, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 130)))]

private noncomputable def p21_ent_1000 : DagTree :=
  DagTree.entry 11850313735 228122460352 309783036168 []

private noncomputable def p21_ent_1001 : DagTree :=
  DagTree.entry 12118749190 227854024897 309783036168 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749702, opp0 := 227854025153, next0 := 309783036936, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 12118749702, opp0 := 227854025153, next0 := 309783036936, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1002 : DagTree := DagTree.split p21_ent_1000 321633349903 p21_ent_1001

private noncomputable def p21_sub_1003 : DagTree := DagTree.split p21_ent_999 321498937885 p21_sub_1002

private noncomputable def p21_sub_1004 : DagTree := DagTree.split p21_sub_998 321498936885 p21_sub_1003

private noncomputable def p21_sub_1005 : DagTree := DagTree.split p21_sub_995 321494808079 p21_sub_1004

noncomputable def p21_chunk_1006 : DagTree := p21_sub_1005

noncomputable def p21_node_1007 : DagTree := DagTree.split p21_chunk_988 318341365995 p21_chunk_1006

private noncomputable def p21_ent_1008 : DagTree :=
  DagTree.entry 12903527699 226565817036 309279606816 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12903560467, opp0 := 226565833420, next0 := 309279655968, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 12903560467, opp0 := 226565833420, next0 := 309279655968, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_1009 : DagTree :=
  DagTree.entry 15050499139 224412668800 309273430020 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 224412668804, next0 := 309273430032, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 224412668804, next0 := 309273430032, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (6, .toMirror 6)]

private noncomputable def p21_sub_1010 : DagTree := DagTree.split p21_ent_1008 322183134515 p21_ent_1009

private noncomputable def p21_ent_1011 : DagTree :=
  DagTree.entry 15050564673 224412603266 309273430020 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050564681, opp0 := 224412603270, next0 := 309273430032, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15050564681, opp0 := 224412603270, next0 := 309273430032, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (6, .toMirror 6)]

private noncomputable def p21_ent_1012 : DagTree :=
  DagTree.entry 15050499139 224414700416 309275461636 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toTable 3), (3, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_1013 : DagTree := DagTree.split p21_ent_1011 324323994693 p21_ent_1012

private noncomputable def p21_sub_1014 : DagTree := DagTree.split p21_sub_1010 324323929159 p21_sub_1013

private noncomputable def p21_ent_1015 : DagTree :=
  DagTree.entry 15050564675 224418894720 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050564683, opp0 := 224418894724, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15050564683, opp0 := 224418894724, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1016 : DagTree :=
  DagTree.entry 15054685376 224414675712 309279623169 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054718144, opp0 := 224414675713, next0 := 309279655938, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 15054718144, opp0 := 224414675713, next0 := 309279655938, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_1017 : DagTree := DagTree.split p21_ent_1015 324330286151 p21_ent_1016

private noncomputable def p21_ent_1018 : DagTree :=
  DagTree.entry 15054693443 224414765952 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054693451, opp0 := 224414765956, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15054693451, opp0 := 224414765956, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1019 : DagTree :=
  DagTree.entry 15054750912 224414708480 309279721473 [(0, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_ent_1020 : DagTree :=
  DagTree.entry 15054758977 224414700418 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054758985, opp0 := 224414700422, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15054758985, opp0 := 224414700422, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_1021 : DagTree := DagTree.split p21_ent_1019 324334472385 p21_ent_1020

private noncomputable def p21_sub_1022 : DagTree := DagTree.split p21_ent_1018 324334414919 p21_sub_1021

private noncomputable def p21_sub_1023 : DagTree := DagTree.split p21_sub_1017 324334308545 p21_sub_1022

private noncomputable def p21_sub_1024 : DagTree := DagTree.split p21_sub_1014 324325960775 p21_sub_1023

noncomputable def p21_chunk_1025 : DagTree := p21_sub_1024

private noncomputable def p21_ent_1026 : DagTree :=
  DagTree.entry 15054758978 224414700417 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054758986, opp0 := 224414700421, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15054758986, opp0 := 224414700421, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1027 : DagTree :=
  DagTree.entry 15071528129 224431485696 309313275906 [(4, .toTable 4)]

private noncomputable def p21_sub_1028 : DagTree := DagTree.split p21_ent_1026 324334480454 p21_ent_1027

private noncomputable def p21_ent_1029 : DagTree :=
  DagTree.entry 15088223424 224414667521 309313153026 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15155332288, opp0 := 224414667523, next0 := 309380261892, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15155332288, opp0 := 224414667523, next0 := 309380261892, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_ent_1030 : DagTree :=
  DagTree.entry 15088305344 224414708481 309313275906 [(4, .toTable 4)]

private noncomputable def p21_sub_1031 : DagTree := DagTree.split p21_ent_1029 324401376450 p21_ent_1030

private noncomputable def p21_sub_1032 : DagTree := DagTree.split p21_sub_1028 324384804035 p21_sub_1031

private noncomputable def p21_ent_1033 : DagTree :=
  DagTree.entry 15084037314 224481776385 309376075780 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 69)))]

private noncomputable def p21_ent_1034 : DagTree :=
  DagTree.entry 15084037324 224481776387 309376075792 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_1035 : DagTree := DagTree.split p21_ent_1033 324460113094 p21_ent_1034

private noncomputable def p21_ent_1036 : DagTree :=
  DagTree.entry 15205745857 224498594560 309514602498 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15205745859, opp0 := 224767030016, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15205745859, opp0 := 224767030016, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_1037 : DagTree :=
  DagTree.entry 15222441152 224481784576 309514487809 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p21_ent_1038 : DagTree :=
  DagTree.entry 15222523072 224481817345 309514602498 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15222523074, opp0 := 224750252801, next0 := 309783037956, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15222523074, opp0 := 224750252801, next0 := 309783037956, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1039 : DagTree := DagTree.split p21_ent_1037 324736928961 p21_ent_1038

private noncomputable def p21_sub_1040 : DagTree := DagTree.split p21_ent_1036 324720348355 p21_sub_1039

private noncomputable def p21_sub_1041 : DagTree := DagTree.split p21_sub_1035 324460113116 p21_sub_1040

private noncomputable def p21_sub_1042 : DagTree := DagTree.split p21_sub_1032 324401581250 p21_sub_1041

noncomputable def p21_chunk_1043 : DagTree := p21_sub_1042

noncomputable def p21_node_1044 : DagTree := DagTree.split p21_chunk_1025 324334480453 p21_chunk_1043

noncomputable def p21_node_1045 : DagTree := DagTree.split p21_node_1007 321901785358 p21_node_1044

noncomputable def p21_node_1046 : DagTree := DagTree.split p21_node_970 317931712764 p21_node_1045

private noncomputable def p21_ent_1047 : DagTree :=
  DagTree.entry 18273329164 221225422851 309309014096 [(2, .toTable 6)]

private noncomputable def p21_ent_1048 : DagTree :=
  DagTree.entry 18294779980 221208166403 309313208464 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361888844, opp0 := 221208166419, next0 := 309380317344, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18361888844, opp0 := 221208166419, next0 := 309380317344, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361888844, opp0 := 221208231939, next0 := 309380382864, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 18361888844, opp0 := 221208231939, next0 := 309380382864, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_1049 : DagTree := DagTree.split p21_ent_1047 327582343260 p21_ent_1048

private noncomputable def p21_ent_1050 : DagTree :=
  DagTree.entry 18294845524 221208166411 309313274016 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 293172752468, opp0 := 221208166539, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 293172752468, opp0 := 221208166539, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_1051 : DagTree :=
  DagTree.entry 18340388892 221225422851 309376073824 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 221225422915, next0 := 309380268192, footprint := 68, threats := ⟨206158442496, 0, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18344583196, opp0 := 221225422915, next0 := 309380268192, footprint := 59, threats := ⟨3272343747, 8255455, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p21_sub_1052 : DagTree := DagTree.split p21_ent_1050 327608119540 p21_ent_1051

private noncomputable def p21_sub_1053 : DagTree := DagTree.split p21_sub_1049 327607988444 p21_sub_1052

private noncomputable def p21_ent_1054 : DagTree :=
  DagTree.entry 18474606620 221225439235 309510307936 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221229633539, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221229633539, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221493874691, next0 := 309778743456, footprint := 72, threats := ⟨206159216640, 524288, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221493874691, next0 := 309778743456, footprint := 55, threats := ⟨3271569603, 7731167, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_ent_1055 : DagTree :=
  DagTree.entry 18474606620 221229617155 309514485856 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474623004, opp0 := 221229617219, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 18474623004, opp0 := 221229617219, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221229633539, next0 := 309514502304, footprint := 80, threats := ⟨206208761856, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221229633539, next0 := 309514502304, footprint := 47, threats := ⟨3222024387, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221498052611, next0 := 309782921376, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18474606684, opp0 := 221498052611, next0 := 309782921376, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_1056 : DagTree := DagTree.split p21_ent_1054 327984914556 p21_ent_1055

private noncomputable def p21_ent_1057 : DagTree :=
  DagTree.entry 20406605184 219062731328 309279598593 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_ent_1058 : DagTree :=
  DagTree.entry 20406605186 219062731329 309279598596 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_sub_1059 : DagTree := DagTree.split p21_ent_1057 329686203777 p21_ent_1058

private noncomputable def p21_sub_1060 : DagTree := DagTree.split p21_sub_1056 327989092476 p21_sub_1059

private noncomputable def p21_sub_1061 : DagTree := DagTree.split p21_sub_1053 327716462716 p21_sub_1060

noncomputable def p21_chunk_1062 : DagTree := p21_sub_1061

private noncomputable def p21_ent_1063 : DagTree :=
  DagTree.entry 20406605194 219062731333 309279598608 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20406621578, opp0 := 219062739525, next0 := 309279623184, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 20406621578, opp0 := 219062739525, next0 := 309279623184, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_1064 : DagTree :=
  DagTree.entry 20440159620 219062731331 309313153032 [(0, .toTable 0), (4, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570195973508, opp0 := 493940638275, next0 := 1133946873864, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 570195973508, opp0 := 493940638275, next0 := 1133946873864, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1065 : DagTree := DagTree.split p21_ent_1063 329686203802 p21_ent_1064

private noncomputable def p21_ent_1066 : DagTree :=
  DagTree.entry 20440159636 219062731339 309313153056 [(4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570195973524, opp0 := 493940638283, next0 := 1133946873888, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 570195973524, opp0 := 493940638283, next0 := 1133946873888, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_1067 : DagTree :=
  DagTree.entry 20440159628 219129840195 309380261904 []

private noncomputable def p21_sub_1068 : DagTree := DagTree.split p21_ent_1066 329753312692 p21_ent_1067

private noncomputable def p21_sub_1069 : DagTree := DagTree.split p21_sub_1065 329753312652 p21_sub_1068

private noncomputable def p21_ent_1070 : DagTree :=
  DagTree.entry 20473714048 219096285760 309380261889 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20607931776, opp0 := 219096285761, next0 := 309514479618, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 20607931776, opp0 := 219096285761, next0 := 309514479618, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570229527936, opp0 := 493974192704, next0 := 1134013982721, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 570229527936, opp0 := 493974192704, next0 := 1134013982721, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_1071 : DagTree :=
  DagTree.entry 20473714050 219096285761 309380261892 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20607931778, opp0 := 219096285765, next0 := 309514479624, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 20607931778, opp0 := 219096285765, next0 := 309514479624, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570229527938, opp0 := 493974192705, next0 := 1134013982724, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 570229527938, opp0 := 493974192705, next0 := 1134013982724, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1072 : DagTree := DagTree.split p21_ent_1070 329853975937 p21_ent_1071

private noncomputable def p21_ent_1073 : DagTree :=
  DagTree.entry 20574377364 219129840203 309514479648 []

private noncomputable def p21_ent_1074 : DagTree :=
  DagTree.entry 20742149504 219230503488 309782915073 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570497963392, opp0 := 494108410432, next0 := 1134416635905, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 570497963392, opp0 := 494108410432, next0 := 1134416635905, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_ent_1075 : DagTree :=
  DagTree.entry 20742149506 219230503489 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570497963394, opp0 := 494108410433, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 570497963394, opp0 := 494108410433, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1076 : DagTree := DagTree.split p21_ent_1074 330525064577 p21_ent_1075

private noncomputable def p21_sub_1077 : DagTree := DagTree.split p21_ent_1073 330088857012 p21_sub_1076

private noncomputable def p21_sub_1078 : DagTree := DagTree.split p21_sub_1072 329853975942 p21_sub_1077

private noncomputable def p21_sub_1079 : DagTree := DagTree.split p21_sub_1069 329820421532 p21_sub_1078

noncomputable def p21_chunk_1080 : DagTree := p21_sub_1079

noncomputable def p21_node_1081 : DagTree := DagTree.split p21_chunk_1062 329686203782 p21_chunk_1080

private noncomputable def p21_ent_1082 : DagTree :=
  DagTree.entry 20742149514 219230503493 309782915088 []

private noncomputable def p21_ent_1083 : DagTree :=
  DagTree.entry 20775702914 219196950081 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570531516802, opp0 := 494074857025, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 570531516802, opp0 := 494074857025, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1084 : DagTree := DagTree.split p21_ent_1082 330525064602 p21_ent_1083

private noncomputable def p21_ent_1085 : DagTree :=
  DagTree.entry 20775702922 219196950085 309782915088 []

private noncomputable def p21_ent_1086 : DagTree :=
  DagTree.entry 20775703936 219196949059 309782915076 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 570531517824, opp0 := 494074856003, next0 := 1134416635908, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 570531517824, opp0 := 494074856003, next0 := 1134416635908, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1087 : DagTree := DagTree.split p21_ent_1085 330558618010 p21_ent_1086

private noncomputable def p21_sub_1088 : DagTree := DagTree.split p21_sub_1084 330558617990 p21_sub_1087

private noncomputable def p21_ent_1089 : DagTree :=
  DagTree.entry 20775703944 219196949063 309782915088 []

private noncomputable def p21_ent_1090 : DagTree :=
  DagTree.entry 21493462291 217975882444 309279606816 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (6, .toTable 6)]

private noncomputable def p21_sub_1091 : DagTree := DagTree.split p21_ent_1089 330558619032 p21_ent_1090

private noncomputable def p21_ent_1092 : DagTree :=
  DagTree.entry 21497652499 217971692236 309279606816 [(4, .toTable 4), (6, .toTable 6)]

private noncomputable def p21_ent_1093 : DagTree :=
  DagTree.entry 21560571155 218009436876 309380270112 []

private noncomputable def p21_ent_1094 : DagTree :=
  DagTree.entry 21564761363 218005246668 309380270112 []

private noncomputable def p21_sub_1095 : DagTree := DagTree.split p21_ent_1093 330940841267 p21_ent_1094

private noncomputable def p21_sub_1096 : DagTree := DagTree.split p21_ent_1092 330777259315 p21_sub_1095

private noncomputable def p21_sub_1097 : DagTree := DagTree.split p21_sub_1091 330773069107 p21_sub_1096

private noncomputable def p21_sub_1098 : DagTree := DagTree.split p21_sub_1088 330558619012 p21_sub_1097

noncomputable def p21_chunk_1099 : DagTree := p21_sub_1098

private noncomputable def p21_ent_1100 : DagTree :=
  DagTree.entry 22671007746 217301651457 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_1101 : DagTree :=
  DagTree.entry 22671007754 217301651461 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_sub_1102 : DagTree := DagTree.split p21_ent_1100 332453929030 p21_ent_1101

private noncomputable def p21_ent_1103 : DagTree :=
  DagTree.entry 22671007818 217301651477 309782921376 []

private noncomputable def p21_ent_1104 : DagTree :=
  DagTree.entry 22922657794 217049989121 309782908996 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p21_sub_1105 : DagTree := DagTree.split p21_ent_1103 332453929194 p21_ent_1104

private noncomputable def p21_sub_1106 : DagTree := DagTree.split p21_sub_1102 332453929050 p21_sub_1105

private noncomputable def p21_ent_1107 : DagTree :=
  DagTree.entry 22922657802 217049989125 309782909008 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2)]

private noncomputable def p21_ent_1108 : DagTree :=
  DagTree.entry 22922657866 217049989141 309782909088 [(1, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (2, .toTable 2)]

private noncomputable def p21_sub_1109 : DagTree := DagTree.split p21_ent_1107 332705566810 p21_ent_1108

private noncomputable def p21_ent_1110 : DagTree :=
  DagTree.entry 22922665986 217049993217 309782921284 [(0, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_1111 : DagTree :=
  DagTree.entry 22922665994 217049993221 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_1112 : DagTree :=
  DagTree.entry 22922666058 217049993237 309782921376 []

private noncomputable def p21_sub_1113 : DagTree := DagTree.split p21_ent_1111 332705587290 p21_ent_1112

private noncomputable def p21_sub_1114 : DagTree := DagTree.split p21_ent_1110 332705587270 p21_sub_1113

private noncomputable def p21_sub_1115 : DagTree := DagTree.split p21_sub_1109 332705566954 p21_sub_1114

private noncomputable def p21_sub_1116 : DagTree := DagTree.split p21_sub_1106 332705566790 p21_sub_1115

noncomputable def p21_chunk_1117 : DagTree := p21_sub_1116

noncomputable def p21_node_1118 : DagTree := DagTree.split p21_chunk_1099 330945031475 p21_chunk_1117

noncomputable def p21_node_1119 : DagTree := DagTree.split p21_node_1081 330525064582 p21_node_1118

private noncomputable def p21_ent_1120 : DagTree :=
  DagTree.entry 22939443208 217033216007 309782921296 [(0, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p21_ent_1121 : DagTree :=
  DagTree.entry 22939443272 217033216023 309782921376 []

private noncomputable def p21_sub_1122 : DagTree := DagTree.split p21_ent_1120 332722364504 p21_ent_1121

private noncomputable def p21_ent_1123 : DagTree :=
  DagTree.entry 23627916355 215841543040 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627916363, opp0 := 215841543044, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23627916363, opp0 := 215841543044, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1124 : DagTree :=
  DagTree.entry 23640433731 215824765824 309275461636 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (2, .toTable 3), (3, .toTable 2), (6, .toMirror 6)]

private noncomputable def p21_sub_1125 : DagTree := DagTree.split p21_ent_1123 332907637831 p21_ent_1124

private noncomputable def p21_sub_1126 : DagTree := DagTree.split p21_sub_1122 332722364648 p21_sub_1125

private noncomputable def p21_ent_1127 : DagTree :=
  DagTree.entry 23640499267 215828960128 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23640499275, opp0 := 215828960132, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23640499275, opp0 := 215828960132, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1128 : DagTree :=
  DagTree.entry 23644628035 215824831360 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644628043, opp0 := 215824831364, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23644628043, opp0 := 215824831364, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_1129 : DagTree := DagTree.split p21_ent_1127 332920220743 p21_ent_1128

private noncomputable def p21_ent_1130 : DagTree :=
  DagTree.entry 23644685506 215824773889 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644685514, opp0 := 215824773893, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23644685514, opp0 := 215824773893, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1131 : DagTree :=
  DagTree.entry 23644692674 215824766721 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644692682, opp0 := 215824766725, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23644692682, opp0 := 215824766725, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1132 : DagTree :=
  DagTree.entry 23644693569 215824765826 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644693577, opp0 := 215824765830, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23644693577, opp0 := 215824765830, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_sub_1133 : DagTree := DagTree.split p21_ent_1131 332924414150 p21_ent_1132

private noncomputable def p21_sub_1134 : DagTree := DagTree.split p21_ent_1130 332924406982 p21_sub_1133

private noncomputable def p21_sub_1135 : DagTree := DagTree.split p21_sub_1129 332924349511 p21_sub_1134

private noncomputable def p21_sub_1136 : DagTree := DagTree.split p21_sub_1126 332915895367 p21_sub_1135

noncomputable def p21_chunk_1137 : DagTree := p21_sub_1136

private noncomputable def p21_ent_1138 : DagTree :=
  DagTree.entry 23644693570 215824765825 309279721476 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644693578, opp0 := 215824765829, next0 := 309279721488, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 23644693578, opp0 := 215824765829, next0 := 309279721488, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1139 : DagTree :=
  DagTree.entry 24730939393 214765715648 309306917122 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 88))), (2, .toTable 4), (3, .toMirror 6)]

private noncomputable def p21_sub_1140 : DagTree := DagTree.split p21_ent_1138 332924415046 p21_ent_1139

private noncomputable def p21_ent_1141 : DagTree :=
  DagTree.entry 24764526593 214801334464 309376123138 []

private noncomputable def p21_ent_1142 : DagTree :=
  DagTree.entry 24764592129 214801334466 309376188676 []

private noncomputable def p21_sub_1143 : DagTree := DagTree.split p21_ent_1141 334140649731 p21_ent_1142

private noncomputable def p21_sub_1144 : DagTree := DagTree.split p21_sub_1140 334037856515 p21_sub_1143

private noncomputable def p21_ent_1145 : DagTree :=
  DagTree.entry 24764592129 214805528768 309380382978 []

private noncomputable def p21_ent_1146 : DagTree :=
  DagTree.entry 24768720897 214801400000 309380382978 []

private noncomputable def p21_sub_1147 : DagTree := DagTree.split p21_ent_1145 334144975107 p21_ent_1146

private noncomputable def p21_ent_1148 : DagTree :=
  DagTree.entry 24798048257 214765715650 309374025988 []

private noncomputable def p21_ent_1149 : DagTree :=
  DagTree.entry 24798048257 214765781184 309374091522 []

private noncomputable def p21_ent_1150 : DagTree :=
  DagTree.entry 24735125511 214969098312 309514485904 [(0, .toTable 4), (1, .toTable 1), (4, .toTable 1)]

private noncomputable def p21_sub_1151 : DagTree := DagTree.split p21_ent_1149 334172139779 p21_ent_1150

private noncomputable def p21_sub_1152 : DagTree := DagTree.split p21_ent_1148 334172074245 p21_sub_1151

private noncomputable def p21_sub_1153 : DagTree := DagTree.split p21_sub_1147 334149103875 p21_sub_1152

private noncomputable def p21_sub_1154 : DagTree := DagTree.split p21_sub_1144 334140780805 p21_sub_1153

noncomputable def p21_chunk_1155 : DagTree := p21_sub_1154

noncomputable def p21_node_1156 : DagTree := DagTree.split p21_chunk_1137 332924415045 p21_chunk_1155

private noncomputable def p21_ent_1157 : DagTree :=
  DagTree.entry 24735125767 214969098440 309514486288 []

private noncomputable def p21_ent_1158 : DagTree :=
  DagTree.entry 24735125639 215237533768 309782921488 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_1159 : DagTree := DagTree.split p21_ent_1157 334249612055 p21_ent_1158

private noncomputable def p21_ent_1160 : DagTree :=
  DagTree.entry 24735125895 215237533784 309782921760 []

private noncomputable def p21_ent_1161 : DagTree :=
  DagTree.entry 24999366679 214973292616 309782921376 [(1, .toTable 1)]

private noncomputable def p21_sub_1162 : DagTree := DagTree.split p21_ent_1160 334518047655 p21_ent_1161

private noncomputable def p21_sub_1163 : DagTree := DagTree.split p21_sub_1159 334518047127 p21_sub_1162

private noncomputable def p21_ent_1164 : DagTree :=
  DagTree.entry 24999366935 214973292744 309782921760 []

private noncomputable def p21_ent_1165 : DagTree :=
  DagTree.entry 25003560967 214969098328 309782921376 [(1, .toTable 1)]

private noncomputable def p21_sub_1166 : DagTree := DagTree.split p21_ent_1164 334782288695 p21_ent_1165

private noncomputable def p21_ent_1167 : DagTree :=
  DagTree.entry 25003561223 214969098456 309782921760 []

private noncomputable def p21_ent_1168 : DagTree :=
  DagTree.entry 25003569153 214969090242 309782921476 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_ent_1169 : DagTree :=
  DagTree.entry 25003569161 214969090246 309782921488 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p21_sub_1170 : DagTree := DagTree.split p21_ent_1168 334786490629 p21_ent_1169

private noncomputable def p21_sub_1171 : DagTree := DagTree.split p21_ent_1167 334786482983 p21_sub_1170

private noncomputable def p21_sub_1172 : DagTree := DagTree.split p21_sub_1166 334786482343 p21_sub_1171

private noncomputable def p21_sub_1173 : DagTree := DagTree.split p21_sub_1163 334782288055 p21_sub_1172

noncomputable def p21_chunk_1174 : DagTree := p21_sub_1173

private noncomputable def p21_ent_1175 : DagTree :=
  DagTree.entry 25804714182 213692006409 309306982672 [(0, .toTable 6), (1, .toTable 1), (3, .toTable 4), (6, .toMirror 6)]

private noncomputable def p21_ent_1176 : DagTree :=
  DagTree.entry 25804714694 213692006665 309306983440 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25871823558, opp0 := 213692007689, next0 := 309374093328, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25871823558, opp0 := 213692007689, next0 := 309374093328, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1177 : DagTree := DagTree.split p21_ent_1175 335111696854 p21_ent_1176

private noncomputable def p21_ent_1178 : DagTree :=
  DagTree.entry 25810972742 213691973641 309313208464 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 0), (6, .toMirror 6)]

private noncomputable def p21_ent_1179 : DagTree :=
  DagTree.entry 25810972758 213692039177 309313274016 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 300688879702, opp0 := 213692039305, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 300688879702, opp0 := 213692039305, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p21_sub_1180 : DagTree := DagTree.split p21_ent_1178 335124181206 p21_ent_1179

private noncomputable def p21_sub_1181 : DagTree := DagTree.split p21_sub_1177 335111698134 p21_sub_1180

private noncomputable def p21_ent_1182 : DagTree :=
  DagTree.entry 25811038278 213691973657 309313274016 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 300688945222, opp0 := 213691973785, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 300688945222, opp0 := 213691973785, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p21_ent_1183 : DagTree :=
  DagTree.entry 25811038278 213691973769 309313274128 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 300688945222, opp0 := 213691973785, next0 := 584191181088, footprint := 18, threats := ⟨50331840, 524288, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 300688945222, opp0 := 213691973785, next0 := 584191181088, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p21_sub_1184 : DagTree := DagTree.split p21_ent_1182 335124312294 p21_ent_1183

private noncomputable def p21_ent_1185 : DagTree :=
  DagTree.entry 25871823046 213694103561 309376188688 [(4, .toTable 3)]

private noncomputable def p21_ent_1186 : DagTree :=
  DagTree.entry 25876017350 213828321289 309514600720 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p21_ent_1187 : DagTree :=
  DagTree.entry 28103180503 211869593608 309783036192 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 577858994391, opp0 := 486747500552, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 1024, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 577858994391, opp0 := 486747500552, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 8254431, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p21_sub_1188 : DagTree := DagTree.split p21_ent_1186 335390618070 p21_ent_1187

private noncomputable def p21_sub_1189 : DagTree := DagTree.split p21_ent_1185 335248011734 p21_sub_1188

private noncomputable def p21_sub_1190 : DagTree := DagTree.split p21_sub_1184 335124312406 p21_sub_1189

private noncomputable def p21_sub_1191 : DagTree := DagTree.split p21_sub_1181 335124246774 p21_sub_1190

noncomputable def p21_chunk_1192 : DagTree := p21_sub_1191

noncomputable def p21_node_1193 : DagTree := DagTree.split p21_chunk_1174 334786490649 p21_chunk_1192

noncomputable def p21_node_1194 : DagTree := DagTree.split p21_node_1156 334249611415 p21_node_1193

noncomputable def p21_node_1195 : DagTree := DagTree.split p21_node_1119 332705587434 p21_node_1194

noncomputable def p21_node_1196 : DagTree := DagTree.split p21_node_1046 324737125570 p21_node_1195

noncomputable def p21_node_1197 : DagTree := DagTree.split p21_node_897 304453349647 p21_node_1196

noncomputable def p21_node_1198 : DagTree := DagTree.split p21_node_598 298946386646 p21_node_1197

noncomputable def part_21 : DagTree := p21_node_1198

end LeanC4PL.Exports.B7x5Draw1
