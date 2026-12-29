import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p7_ent_0 : DagTree :=
  DagTree.entry 3390337558 90736073 73291335712 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658773014, opp0 := 90801609, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658773014, opp0 := 90801609, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 359171529, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 359171529, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 4385703369, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 4385703369, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 68810212809, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2654208, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 68810212809, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5601247, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1 : DagTree :=
  DagTree.entry 3390337542 90800577 73291400200 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 90801601, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 90801601, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 359236033, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 359236033, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 4385767873, next0 := 77586368520, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 4385767873, next0 := 77586368520, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 68810277313, next0 := 142010877960, footprint := 48, threats := ⟨3271557120, 2719744, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 68810277313, next0 := 142010877960, footprint := 79, threats := ⟨206159229123, 5535711, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_2 : DagTree := DagTree.split p7_ent_0 76681673270 p7_ent_1

private noncomputable def p7_ent_3 : DagTree :=
  DagTree.entry 3390337558 90800585 73291400224 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658773014, opp0 := 90801609, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 0, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3658773014, opp0 := 90801609, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 8255455, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 359236041, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 359236041, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 4385767881, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 4385767881, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 68810277321, next0 := 142010877984, footprint := 48, threats := ⟨3271557120, 2719744, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 68810277321, next0 := 142010877984, footprint := 79, threats := ⟨206159229123, 5535711, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_4 : DagTree :=
  DagTree.entry 3256094855 489168968 73555525904 [(0, .toTable 2), (1, .toTable 5), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_sub_5 : DagTree := DagTree.split p7_ent_3 76681737782 p7_ent_4

private noncomputable def p7_sub_6 : DagTree := DagTree.split p7_sub_2 76681737742 p7_sub_5

private noncomputable def p7_ent_7 : DagTree :=
  DagTree.entry 3256111239 489168984 73555542304 []

private noncomputable def p7_ent_8 : DagTree :=
  DagTree.entry 3256111239 493363272 73559736592 []

private noncomputable def p7_sub_9 : DagTree := DagTree.split p7_ent_7 76811653543 p7_ent_8

private noncomputable def p7_ent_10 : DagTree :=
  DagTree.entry 3260314112 489161152 73559737345 [(2, .toTable 0)]

private noncomputable def p7_ent_11 : DagTree :=
  DagTree.entry 3260314113 489162176 73559738370 [(2, .toTable 0)]

private noncomputable def p7_sub_12 : DagTree := DagTree.split p7_ent_10 76820051457 p7_ent_11

private noncomputable def p7_sub_13 : DagTree := DagTree.split p7_sub_9 76815847831 p7_sub_12

private noncomputable def p7_sub_14 : DagTree := DagTree.split p7_sub_6 76811620759 p7_sub_13

noncomputable def p7_chunk_15 : DagTree := p7_sub_14

private noncomputable def p7_ent_16 : DagTree :=
  DagTree.entry 3260313601 489193664 73559769346 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p7_ent_17 : DagTree :=
  DagTree.entry 3260313605 489193666 73559769352 [(1, .toTable 1)]

private noncomputable def p7_sub_18 : DagTree := DagTree.split p7_ent_16 76820082947 p7_ent_17

private noncomputable def p7_ent_19 : DagTree :=
  DagTree.entry 3260314113 489193920 73559770114 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_20 : DagTree :=
  DagTree.entry 3260314117 489193922 73559770120 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p7_sub_21 : DagTree := DagTree.split p7_ent_19 76820084227 p7_ent_20

private noncomputable def p7_sub_22 : DagTree := DagTree.split p7_sub_18 76820082957 p7_sub_21

private noncomputable def p7_ent_23 : DagTree :=
  DagTree.entry 3260314115 489194944 73559771140 [(0, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_24 : DagTree :=
  DagTree.entry 3260314123 489194948 73559771152 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_sub_25 : DagTree := DagTree.split p7_ent_23 76820085255 p7_ent_24

private noncomputable def p7_ent_26 : DagTree :=
  DagTree.entry 3260313603 489259200 73559834884 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p7_ent_27 : DagTree :=
  DagTree.entry 3260313611 489259204 73559834896 [(1, .toTable 1)]

private noncomputable def p7_ent_28 : DagTree :=
  DagTree.entry 3260314115 489259456 73559835652 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_sub_29 : DagTree := DagTree.split p7_ent_27 76820148507 p7_ent_28

private noncomputable def p7_sub_30 : DagTree := DagTree.split p7_ent_26 76820148487 p7_sub_29

private noncomputable def p7_sub_31 : DagTree := DagTree.split p7_sub_25 76820085275 p7_sub_30

private noncomputable def p7_sub_32 : DagTree := DagTree.split p7_sub_22 76820084237 p7_sub_31

noncomputable def p7_chunk_33 : DagTree := p7_sub_32

noncomputable def p7_node_34 : DagTree := DagTree.split p7_chunk_15 76820052483 p7_chunk_33

private noncomputable def p7_ent_35 : DagTree :=
  DagTree.entry 3260314123 489259460 73559835664 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_36 : DagTree :=
  DagTree.entry 3260314119 489260480 73559836680 [(0, .toTable 0)]

private noncomputable def p7_sub_37 : DagTree := DagTree.split p7_ent_35 76820149787 p7_ent_36

private noncomputable def p7_ent_38 : DagTree :=
  DagTree.entry 3260314135 489260488 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 4784227784, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850248727, opp0 := 4784227784, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_39 : DagTree :=
  DagTree.entry 3260314139 489260484 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 4784227780, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850248731, opp0 := 4784227780, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_40 : DagTree := DagTree.split p7_ent_38 76820150839 p7_ent_39

private noncomputable def p7_sub_41 : DagTree := DagTree.split p7_sub_37 76820150799 p7_sub_40

private noncomputable def p7_ent_42 : DagTree :=
  DagTree.entry 3260315141 489259458 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249733, opp0 := 4784226754, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850249733, opp0 := 4784226754, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_43 : DagTree :=
  DagTree.entry 3260315147 489259476 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249739, opp0 := 4784226772, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850249739, opp0 := 4784226772, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_44 : DagTree := DagTree.split p7_ent_42 76820151821 p7_ent_43

private noncomputable def p7_ent_45 : DagTree :=
  DagTree.entry 3260315157 489259466 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850249749, opp0 := 4784226762, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850249749, opp0 := 4784226762, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_46 : DagTree :=
  DagTree.entry 3260379653 489193930 73559835664 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p7_ent_47 : DagTree :=
  DagTree.entry 3260379653 489194946 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 4784162242, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 4784162242, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_48 : DagTree := DagTree.split p7_ent_46 76820215317 p7_ent_47

private noncomputable def p7_sub_49 : DagTree := DagTree.split p7_ent_45 76820151861 p7_sub_48

private noncomputable def p7_sub_50 : DagTree := DagTree.split p7_sub_44 76820151851 p7_sub_49

private noncomputable def p7_sub_51 : DagTree := DagTree.split p7_sub_41 76820150843 p7_sub_50

noncomputable def p7_chunk_52 : DagTree := p7_sub_51

private noncomputable def p7_ent_53 : DagTree :=
  DagTree.entry 3260379659 489194964 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314251, opp0 := 4784162260, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850314251, opp0 := 4784162260, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_54 : DagTree :=
  DagTree.entry 3260379669 489194954 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314261, opp0 := 4784162250, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850314261, opp0 := 4784162250, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_55 : DagTree := DagTree.split p7_ent_53 76820216363 p7_ent_54

private noncomputable def p7_ent_56 : DagTree :=
  DagTree.entry 3260380672 489193921 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315264, opp0 := 4784161217, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850315264, opp0 := 4784161217, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_ent_57 : DagTree :=
  DagTree.entry 3260380676 489193923 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315268, opp0 := 4784161219, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850315268, opp0 := 4784161219, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_sub_58 : DagTree := DagTree.split p7_ent_56 76820217346 p7_ent_57

private noncomputable def p7_sub_59 : DagTree := DagTree.split p7_sub_55 76820216373 p7_sub_58

private noncomputable def p7_ent_60 : DagTree :=
  DagTree.entry 3260380677 489193946 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850315269, opp0 := 4784161242, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850315269, opp0 := 4784161242, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_61 : DagTree :=
  DagTree.entry 3325313025 419999746 73555574852 []

private noncomputable def p7_sub_62 : DagTree := DagTree.split p7_ent_60 76820217381 p7_ent_61

private noncomputable def p7_ent_63 : DagTree :=
  DagTree.entry 3356758670 388505921 73555526672 [(0, .toTable 1)]

private noncomputable def p7_ent_64 : DagTree :=
  DagTree.entry 3356759694 388505937 73555527712 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360953998, opp0 := 388522321, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360953998, opp0 := 388522321, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 392700241, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 392700241, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4683473233, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4683473233, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 69107982673, next0 := 142275020832, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 69107982673, next0 := 142275020832, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_65 : DagTree :=
  DagTree.entry 3356759702 388505929 73555527712 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954006, opp0 := 388522313, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360954006, opp0 := 388522313, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 392700233, next0 := 73559738400, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 392700233, next0 := 73559738400, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4683473225, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4683473225, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 69107982665, next0 := 142275020832, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129928⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 69107982665, next0 := 142275020832, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261392⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_66 : DagTree := DagTree.split p7_ent_64 76912287406 p7_ent_65

private noncomputable def p7_sub_67 : DagTree := DagTree.split p7_ent_63 76912285342 p7_sub_66

private noncomputable def p7_sub_68 : DagTree := DagTree.split p7_sub_62 76880887877 p7_sub_67

private noncomputable def p7_sub_69 : DagTree := DagTree.split p7_sub_59 76820217356 p7_sub_68

noncomputable def p7_chunk_70 : DagTree := p7_sub_69

noncomputable def p7_node_71 : DagTree := DagTree.split p7_chunk_52 76820216333 p7_chunk_70

noncomputable def p7_node_72 : DagTree := DagTree.split p7_node_34 76820149767 p7_node_71

private noncomputable def p7_ent_73 : DagTree :=
  DagTree.entry 3356774784 388505664 73555542529 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 388505665, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 388505665, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 392699968, next0 := 73559736834, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 392699968, next0 := 73559736834, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4683472960, next0 := 77850509826, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4683472960, next0 := 77850509826, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 69107982400, next0 := 142275019266, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 69107982400, next0 := 142275019266, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_74 : DagTree :=
  DagTree.entry 3356774785 388538432 73555575298 [(1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969089, opp0 := 388603968, next0 := 73559835138, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969089, opp0 := 388603968, next0 := 73559835138, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 392732736, next0 := 73559835138, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 392732736, next0 := 73559835138, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 4683505728, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 4683505728, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 69108015168, next0 := 142275117570, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356840321, opp0 := 69108015168, next0 := 142275117570, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_75 : DagTree := DagTree.split p7_ent_73 76912317313 p7_ent_74

private noncomputable def p7_ent_76 : DagTree :=
  DagTree.entry 3356774787 388538944 73555575812 [(0, .toTable 0)]

private noncomputable def p7_ent_77 : DagTree :=
  DagTree.entry 3356774795 388538948 73555575824 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p7_sub_78 : DagTree := DagTree.split p7_ent_76 76912350599 p7_ent_77

private noncomputable def p7_sub_79 : DagTree := DagTree.split p7_sub_75 76912350083 p7_sub_78

private noncomputable def p7_ent_80 : DagTree :=
  DagTree.entry 3356774811 388539972 73555576864 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 69108016708, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 69108016708, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_81 : DagTree :=
  DagTree.entry 3356775322 388539461 73555576864 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 388604997, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 388604997, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 392733765, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 392733765, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4683506757, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4683506757, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 69108016197, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2130944⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 69108016197, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4260376⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_82 : DagTree := DagTree.split p7_ent_80 76912351675 p7_ent_81

private noncomputable def p7_ent_83 : DagTree :=
  DagTree.entry 3356775819 388538964 73555576864 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 388604500, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 388604500, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 392733268, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 392733268, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4683506260, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4683506260, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 69108015700, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 69108015700, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_84 : DagTree :=
  DagTree.entry 3356774811 388604484 73555641376 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 532480, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 388605508, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 7722975, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4792320, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3463135, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 69108081220, next0 := 142275119136, footprint := 40, threats := ⟨3222011904, 860160, 262144, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 69108081220, next0 := 142275119136, footprint := 87, threats := ⟨206208774339, 7395295, 536771, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_85 : DagTree :=
  DagTree.entry 3356774811 392733252 73559770144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 392734276, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4792320, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 392798788, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3463135, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 69112209988, next0 := 142279247904, footprint := 36, threats := ⟨3221237760, 598016, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 69112209988, next0 := 142279247904, footprint := 91, threats := ⟨206209548483, 7657439, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_86 : DagTree := DagTree.split p7_ent_84 76912416187 p7_ent_85

private noncomputable def p7_sub_87 : DagTree := DagTree.split p7_ent_83 76912352683 p7_sub_86

private noncomputable def p7_sub_88 : DagTree := DagTree.split p7_sub_82 76912352186 p7_sub_87

private noncomputable def p7_sub_89 : DagTree := DagTree.split p7_sub_79 76912350619 p7_sub_88

noncomputable def p7_chunk_90 : DagTree := p7_sub_89

private noncomputable def p7_ent_91 : DagTree :=
  DagTree.entry 3363046016 386404672 73559712769 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p7_ent_92 : DagTree :=
  DagTree.entry 3363046017 386405696 73559713794 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952980609, opp0 := 4681372992, next0 := 86444615682, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952980609, opp0 := 4681372992, next0 := 86444615682, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363054209, opp0 := 69105882432, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363054209, opp0 := 69105882432, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_93 : DagTree := DagTree.split p7_ent_91 76922758785 p7_ent_92

private noncomputable def p7_ent_94 : DagTree :=
  DagTree.entry 3363046021 386405698 73559713800 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952980613, opp0 := 4681372994, next0 := 86444615688, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952980613, opp0 := 4681372994, next0 := 86444615688, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363054213, opp0 := 69105882434, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363054213, opp0 := 69105882434, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_95 : DagTree :=
  DagTree.entry 3363046037 386405706 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952980629, opp0 := 4681373002, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952980629, opp0 := 4681373002, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363054229, opp0 := 69105882442, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363054229, opp0 := 69105882442, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_96 : DagTree := DagTree.split p7_ent_94 76922759821 p7_ent_95

private noncomputable def p7_sub_97 : DagTree := DagTree.split p7_sub_93 76922759811 p7_sub_96

private noncomputable def p7_ent_98 : DagTree :=
  DagTree.entry 3363047040 386404673 73559713794 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72082523776, opp0 := 386412865, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 72082523776, opp0 := 386412865, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952981632, opp0 := 4681371969, next0 := 86444615682, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952981632, opp0 := 4681371969, next0 := 86444615682, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363055232, opp0 := 69105881409, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363055232, opp0 := 69105881409, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_99 : DagTree :=
  DagTree.entry 3363047044 386404675 73559713800 [(0, .toTable 0), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72082523780, opp0 := 386412867, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 72082523780, opp0 := 386412867, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952981636, opp0 := 4681371971, next0 := 86444615688, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952981636, opp0 := 4681371971, next0 := 86444615688, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363055236, opp0 := 69105881411, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363055236, opp0 := 69105881411, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_100 : DagTree := DagTree.split p7_ent_98 76922760834 p7_ent_99

private noncomputable def p7_ent_101 : DagTree :=
  DagTree.entry 3363047060 386404683 73559713824 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72082523796, opp0 := 386412875, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 72082523796, opp0 := 386412875, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11952981652, opp0 := 4681371979, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11952981652, opp0 := 4681371979, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363055252, opp0 := 69105881419, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3363055252, opp0 := 69105881419, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_102 : DagTree :=
  DagTree.entry 3363053952 386404419 73559720452 [(1, .toTable 2), (2, .toTable 1), (5, .toMirror 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3363070336, opp0 := 69105881155, next0 := 142279213572, footprint := 33, threats := ⟨3221225475, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 3363070336, opp0 := 69105881155, next0 := 142279213572, footprint := 94, threats := ⟨206209560768, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_103 : DagTree :=
  DagTree.entry 3363054208 386421056 73559737345 [(2, .toTable 2)]

private noncomputable def p7_sub_104 : DagTree := DagTree.split p7_ent_102 76922774404 p7_ent_103

private noncomputable def p7_sub_105 : DagTree := DagTree.split p7_ent_101 76922760884 p7_sub_104

private noncomputable def p7_sub_106 : DagTree := DagTree.split p7_sub_100 76922760844 p7_sub_105

private noncomputable def p7_sub_107 : DagTree := DagTree.split p7_sub_97 76922759861 p7_sub_106

noncomputable def p7_chunk_108 : DagTree := p7_sub_107

noncomputable def p7_node_109 : DagTree := DagTree.split p7_chunk_90 76916544955 p7_chunk_108

private noncomputable def p7_ent_110 : DagTree :=
  DagTree.entry 3363054464 386420803 73559737348 []

private noncomputable def p7_ent_111 : DagTree :=
  DagTree.entry 3363062400 386412864 73559737345 []

private noncomputable def p7_sub_112 : DagTree := DagTree.split p7_ent_110 76922791812 p7_ent_111

private noncomputable def p7_ent_113 : DagTree :=
  DagTree.entry 3363070336 386404931 73559737348 []

private noncomputable def p7_ent_114 : DagTree :=
  DagTree.entry 3363103872 386470721 73559836674 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p7_sub_115 : DagTree := DagTree.split p7_ent_113 76922807684 p7_ent_114

private noncomputable def p7_sub_116 : DagTree := DagTree.split p7_sub_112 76922799745 p7_sub_115

private noncomputable def p7_ent_117 : DagTree :=
  DagTree.entry 3363103876 386470723 73559836680 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p7_ent_118 : DagTree :=
  DagTree.entry 3363103892 386470731 73559836704 [(6, .toTable 6)]

private noncomputable def p7_sub_119 : DagTree := DagTree.split p7_ent_117 76922940556 p7_ent_118

private noncomputable def p7_ent_120 : DagTree :=
  DagTree.entry 3363119744 386453824 73559835649 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p7_ent_121 : DagTree :=
  DagTree.entry 3363119745 386454848 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953054337, opp0 := 4681422144, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953054337, opp0 := 4681422144, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p7_ent_122 : DagTree :=
  DagTree.entry 3363119749 386454850 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953054341, opp0 := 4681422146, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953054341, opp0 := 4681422146, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_123 : DagTree := DagTree.split p7_ent_121 76922956419 p7_ent_122

private noncomputable def p7_sub_124 : DagTree := DagTree.split p7_ent_120 76922955393 p7_sub_123

private noncomputable def p7_sub_125 : DagTree := DagTree.split p7_sub_119 76922940596 p7_sub_124

private noncomputable def p7_sub_126 : DagTree := DagTree.split p7_sub_116 76922940546 p7_sub_125

noncomputable def p7_chunk_127 : DagTree := p7_sub_126

private noncomputable def p7_ent_128 : DagTree :=
  DagTree.entry 3363119765 386454858 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953054357, opp0 := 4681422154, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953054357, opp0 := 4681422154, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_129 : DagTree :=
  DagTree.entry 3363120768 386453825 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953055360, opp0 := 4681421121, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953055360, opp0 := 4681421121, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p7_sub_130 : DagTree := DagTree.split p7_ent_128 76922956469 p7_ent_129

private noncomputable def p7_ent_131 : DagTree :=
  DagTree.entry 3363120772 386453827 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953055364, opp0 := 4681421123, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953055364, opp0 := 4681421123, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_132 : DagTree :=
  DagTree.entry 3363135620 386437443 73559835144 [(0, .toTable 0), (1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953070212, opp0 := 4681404739, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953070212, opp0 := 4681404739, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_133 : DagTree := DagTree.split p7_ent_131 76922957452 p7_ent_132

private noncomputable def p7_sub_134 : DagTree := DagTree.split p7_sub_130 76922957442 p7_sub_133

private noncomputable def p7_ent_135 : DagTree :=
  DagTree.entry 3363135636 386437451 73559835168 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953070228, opp0 := 4681404747, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953070228, opp0 := 4681404747, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p7_ent_136 : DagTree :=
  DagTree.entry 3363136640 386437953 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953071232, opp0 := 4681405249, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953071232, opp0 := 4681405249, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p7_sub_137 : DagTree := DagTree.split p7_ent_135 76922970804 p7_ent_136

private noncomputable def p7_ent_138 : DagTree :=
  DagTree.entry 3363136644 386437955 73559836680 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11953071236, opp0 := 4681405251, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11953071236, opp0 := 4681405251, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_ent_139 : DagTree :=
  DagTree.entry 3390313152 359145729 73559720962 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_140 : DagTree :=
  DagTree.entry 3390328839 359178312 73559769232 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 359178328, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390394375, opp0 := 359178328, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 359243848, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 359243848, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 4654145608, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 0, 528512, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 4654145608, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255455, 270403, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 69078655048, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 65536, 4224, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390328855, opp0 := 69078655048, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8189919, 794691, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_141 : DagTree := DagTree.split p7_ent_139 76950034114 p7_ent_140

private noncomputable def p7_sub_142 : DagTree := DagTree.split p7_ent_138 76922973324 p7_sub_141

private noncomputable def p7_sub_143 : DagTree := DagTree.split p7_sub_137 76922973314 p7_sub_142

private noncomputable def p7_sub_144 : DagTree := DagTree.split p7_sub_134 76922970764 p7_sub_143

noncomputable def p7_chunk_145 : DagTree := p7_sub_144

noncomputable def p7_node_146 : DagTree := DagTree.split p7_chunk_127 76922956429 p7_chunk_145

noncomputable def p7_node_147 : DagTree := DagTree.split p7_node_109 76922791553 p7_node_146

noncomputable def p7_node_148 : DagTree := DagTree.split p7_node_72 76912287414 p7_node_147

private noncomputable def p7_ent_149 : DagTree :=
  DagTree.entry 3390337542 359170497 73559770120 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 359171521, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390403078, opp0 := 359171521, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 359236033, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 359236033, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 4654137793, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 4654137793, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 69078647233, next0 := 142279247880, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390338566, opp0 := 69078647233, next0 := 142279247880, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_150 : DagTree :=
  DagTree.entry 3390337558 359170505 73559770144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 359171529, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390403094, opp0 := 359171529, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 359236041, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 359236041, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3995615, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 4654137801, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 4654137801, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 69078647241, next0 := 142279247904, footprint := 36, threats := ⟨3221237760, 65536, 4225, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 3390338582, opp0 := 69078647241, next0 := 142279247904, footprint := 91, threats := ⟨206209548483, 8189919, 794690, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_151 : DagTree := DagTree.split p7_ent_149 76950107662 p7_ent_150

private noncomputable def p7_ent_152 : DagTree :=
  DagTree.entry 3456893185 288363200 73555518466 [(2, .toTable 2)]

private noncomputable def p7_ent_153 : DagTree :=
  DagTree.entry 3456894208 288363200 73555519489 [(2, .toTable 2)]

private noncomputable def p7_sub_154 : DagTree := DagTree.split p7_ent_152 77012411651 p7_ent_153

private noncomputable def p7_sub_155 : DagTree := DagTree.split p7_sub_151 76950107702 p7_sub_154

private noncomputable def p7_ent_156 : DagTree :=
  DagTree.entry 3456909569 288371392 73555543042 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 6), (3, .toTable 2), (5, .toTable 2)]

private noncomputable def p7_ent_157 : DagTree :=
  DagTree.entry 3456910592 288371392 73555544065 [(0, .toTable 2), (2, .toMirror 6), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7751877888, opp0 := 292565696, next0 := 77854705665, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7751877888, opp0 := 292565696, next0 := 77854705665, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p7_sub_158 : DagTree := DagTree.split p7_ent_156 77012452611 p7_ent_157

private noncomputable def p7_ent_159 : DagTree :=
  DagTree.entry 3456942337 288371394 73555575812 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p7_ent_160 : DagTree :=
  DagTree.entry 3456942337 288372416 73555576834 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461136641, opp0 := 288437952, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3461136641, opp0 := 288437952, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 292566720, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 292566720, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 4583339712, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 66, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 4583339712, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 8255389, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_161 : DagTree := DagTree.split p7_ent_159 77012518149 p7_ent_160

private noncomputable def p7_sub_162 : DagTree := DagTree.split p7_sub_158 77012454657 p7_sub_161

private noncomputable def p7_sub_163 : DagTree := DagTree.split p7_sub_155 77012413697 p7_sub_162

noncomputable def p7_chunk_164 : DagTree := p7_sub_163

private noncomputable def p7_ent_165 : DagTree :=
  DagTree.entry 3456943360 288371393 73555576834 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461137664, opp0 := 288436929, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3461137664, opp0 := 288436929, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457008896, opp0 := 292565697, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457008896, opp0 := 292565697, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p7_ent_166 : DagTree :=
  DagTree.entry 3456942337 292565696 73559770114 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 292566720, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 292566720, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 292631232, next0 := 73559836674, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 292631232, next0 := 73559836674, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4587532992, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 8, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4587532992, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255447, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_167 : DagTree := DagTree.split p7_ent_165 77012520194 p7_ent_166

private noncomputable def p7_ent_168 : DagTree :=
  DagTree.entry 3456942341 292565698 73559770120 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007877, opp0 := 292566722, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457007877, opp0 := 292566722, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943365, opp0 := 292631234, next0 := 73559836680, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3456943365, opp0 := 292631234, next0 := 73559836680, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943365, opp0 := 4587532994, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 8, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3456943365, opp0 := 4587532994, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255447, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_169 : DagTree :=
  DagTree.entry 3456942357 292565706 73559770144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007893, opp0 := 292566730, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3457007893, opp0 := 292566730, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943381, opp0 := 292631242, next0 := 73559836704, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3456943381, opp0 := 292631242, next0 := 73559836704, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943381, opp0 := 4587533002, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 8, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3456943381, opp0 := 4587533002, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255447, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_170 : DagTree := DagTree.split p7_ent_168 77016712461 p7_ent_169

private noncomputable def p7_sub_171 : DagTree := DagTree.split p7_sub_167 77016712451 p7_sub_170

private noncomputable def p7_ent_172 : DagTree :=
  DagTree.entry 3456962694 292610121 73559834896 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7751929990, opp0 := 292610137, next0 := 77854802208, footprint := 66, threats := ⟨206158430400, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 7751929990, opp0 := 292610137, next0 := 77854802208, footprint := 61, threats := ⟨3272355843, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p7_ent_173 : DagTree :=
  DagTree.entry 3459534856 289972247 73559769184 []

private noncomputable def p7_sub_174 : DagTree := DagTree.split p7_ent_172 77016797590 p7_ent_173

private noncomputable def p7_ent_175 : DagTree :=
  DagTree.entry 3528749568 220758465 73559770114 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p7_ent_176 : DagTree :=
  DagTree.entry 3528749570 220759489 73559771140 [(0, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p7_ent_177 : DagTree :=
  DagTree.entry 3528749578 220759493 73559771152 [(0, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p7_sub_178 : DagTree := DagTree.split p7_ent_176 77088520710 p7_ent_177

private noncomputable def p7_sub_179 : DagTree := DagTree.split p7_ent_175 77088519682 p7_sub_178

private noncomputable def p7_sub_180 : DagTree := DagTree.split p7_sub_174 77019304040 p7_sub_179

private noncomputable def p7_sub_181 : DagTree := DagTree.split p7_sub_171 77016712501 p7_sub_180

noncomputable def p7_chunk_182 : DagTree := p7_sub_181

noncomputable def p7_node_183 : DagTree := DagTree.split p7_chunk_164 77012519171 p7_chunk_182

private noncomputable def p7_ent_184 : DagTree :=
  DagTree.entry 3528749058 220823745 73559834884 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p7_ent_185 : DagTree :=
  DagTree.entry 3528749066 220823749 73559834896 [(1, .toTable 1)]

private noncomputable def p7_sub_186 : DagTree := DagTree.split p7_ent_184 77088583942 p7_ent_185

private noncomputable def p7_ent_187 : DagTree :=
  DagTree.entry 3528749570 220824001 73559835652 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_188 : DagTree :=
  DagTree.entry 3528749578 220824005 73559835664 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p7_sub_189 : DagTree := DagTree.split p7_ent_187 77088585222 p7_ent_188

private noncomputable def p7_sub_190 : DagTree := DagTree.split p7_sub_186 77088583962 p7_sub_189

private noncomputable def p7_ent_191 : DagTree :=
  DagTree.entry 3528749574 220825025 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 4515792321, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 4515792321, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_ent_192 : DagTree :=
  DagTree.entry 3528749590 220825033 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684182, opp0 := 4515792329, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118684182, opp0 := 4515792329, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_193 : DagTree := DagTree.split p7_ent_191 77088586254 p7_ent_192

private noncomputable def p7_ent_194 : DagTree :=
  DagTree.entry 3528749594 220825029 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684186, opp0 := 4515792325, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118684186, opp0 := 4515792325, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_195 : DagTree :=
  DagTree.entry 3528750592 220824001 73559836674 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685184, opp0 := 4515791297, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118685184, opp0 := 4515791297, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p7_ent_196 : DagTree :=
  DagTree.entry 3528750596 220824003 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685188, opp0 := 4515791299, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118685188, opp0 := 4515791299, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_197 : DagTree := DagTree.split p7_ent_195 77088587266 p7_ent_196

private noncomputable def p7_sub_198 : DagTree := DagTree.split p7_ent_194 77088586298 p7_sub_197

private noncomputable def p7_sub_199 : DagTree := DagTree.split p7_sub_193 77088586294 p7_sub_198

private noncomputable def p7_sub_200 : DagTree := DagTree.split p7_sub_190 77088585242 p7_sub_199

noncomputable def p7_chunk_201 : DagTree := p7_sub_200

private noncomputable def p7_ent_202 : DagTree :=
  DagTree.entry 3528750602 220824021 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685194, opp0 := 4515791317, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118685194, opp0 := 4515791317, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_203 : DagTree :=
  DagTree.entry 3528750612 220824011 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118685204, opp0 := 4515791307, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118685204, opp0 := 4515791307, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_204 : DagTree := DagTree.split p7_ent_202 77088587306 p7_ent_203

private noncomputable def p7_ent_205 : DagTree :=
  DagTree.entry 3528814600 220758215 73559834896 [(1, .toTable 1)]

private noncomputable def p7_ent_206 : DagTree :=
  DagTree.entry 3528815104 220758467 73559835652 [(1, .toMirror 6)]

private noncomputable def p7_sub_207 : DagTree := DagTree.split p7_ent_205 77088649496 p7_ent_206

private noncomputable def p7_sub_208 : DagTree := DagTree.split p7_sub_204 77088587316 p7_sub_207

private noncomputable def p7_ent_209 : DagTree :=
  DagTree.entry 3528815112 220758471 73559835664 [(1, .toTable 6)]

private noncomputable def p7_ent_210 : DagTree :=
  DagTree.entry 3528815114 220759509 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 4515726805, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12118749706, opp0 := 4515726805, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_211 : DagTree := DagTree.split p7_ent_209 77088650776 p7_ent_210

private noncomputable def p7_ent_212 : DagTree :=
  DagTree.entry 3627287168 117969217 73555518466 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p7_ent_213 : DagTree :=
  DagTree.entry 3627287172 117969219 73555518472 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p7_ent_214 : DagTree :=
  DagTree.entry 3627287188 117969227 73555518496 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 1)]

private noncomputable def p7_sub_215 : DagTree := DagTree.split p7_ent_213 77182805644 p7_ent_214

private noncomputable def p7_sub_216 : DagTree := DagTree.split p7_ent_212 77182805634 p7_sub_215

private noncomputable def p7_sub_217 : DagTree := DagTree.split p7_sub_211 77088651818 p7_sub_216

private noncomputable def p7_sub_218 : DagTree := DagTree.split p7_sub_208 77088650756 p7_sub_217

noncomputable def p7_chunk_219 : DagTree := p7_sub_218

noncomputable def p7_node_220 : DagTree := DagTree.split p7_chunk_201 77088587276 p7_chunk_219

noncomputable def p7_node_221 : DagTree := DagTree.split p7_node_183 77088520730 p7_node_220

private noncomputable def p7_ent_222 : DagTree :=
  DagTree.entry 3627287168 117970240 73555519489 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_223 : DagTree :=
  DagTree.entry 3627287170 117970241 73555519492 [(0, .toTable 0), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_sub_224 : DagTree := DagTree.split p7_ent_222 77182806657 p7_ent_223

private noncomputable def p7_ent_225 : DagTree :=
  DagTree.entry 3627287178 117970245 73555519504 [(0, .toTable 2), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_226 : DagTree :=
  DagTree.entry 3627287180 117970243 73555519504 [(0, .toTable 2), (3, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p7_sub_227 : DagTree := DagTree.split p7_ent_225 77182806682 p7_ent_226

private noncomputable def p7_sub_228 : DagTree := DagTree.split p7_sub_224 77182806662 p7_sub_227

private noncomputable def p7_ent_229 : DagTree :=
  DagTree.entry 3627295370 117970261 73555527712 []

private noncomputable def p7_ent_230 : DagTree :=
  DagTree.entry 3627295372 117970259 73555527712 []

private noncomputable def p7_sub_231 : DagTree := DagTree.split p7_ent_229 77182823082 p7_ent_230

private noncomputable def p7_ent_232 : DagTree :=
  DagTree.entry 3627295380 117970251 73555527712 []

private noncomputable def p7_ent_233 : DagTree :=
  DagTree.entry 3627287168 122163520 73559712769 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_234 : DagTree :=
  DagTree.entry 3627287170 122163521 73559712772 [(0, .toTable 0), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_sub_235 : DagTree := DagTree.split p7_ent_233 77186999937 p7_ent_234

private noncomputable def p7_sub_236 : DagTree := DagTree.split p7_ent_232 77182823092 p7_sub_235

private noncomputable def p7_sub_237 : DagTree := DagTree.split p7_sub_231 77182823084 p7_sub_236

private noncomputable def p7_sub_238 : DagTree := DagTree.split p7_sub_228 77182806684 p7_sub_237

noncomputable def p7_chunk_239 : DagTree := p7_sub_238

private noncomputable def p7_ent_240 : DagTree :=
  DagTree.entry 3627287178 122163525 73559712784 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p7_ent_241 : DagTree :=
  DagTree.entry 3627287180 122163523 73559712784 [(0, .toTable 1), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p7_sub_242 : DagTree := DagTree.split p7_ent_240 77186999962 p7_ent_241

private noncomputable def p7_ent_243 : DagTree :=
  DagTree.entry 3627287169 122164544 73559713794 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 4417131840, next0 := 86444615682, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221761, opp0 := 4417131840, next0 := 86444615682, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_ent_244 : DagTree :=
  DagTree.entry 3627287173 122164546 73559713800 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 4417131842, next0 := 86444615688, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221765, opp0 := 4417131842, next0 := 86444615688, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p7_sub_245 : DagTree := DagTree.split p7_ent_243 77187000963 p7_ent_244

private noncomputable def p7_sub_246 : DagTree := DagTree.split p7_sub_242 77186999964 p7_sub_245

private noncomputable def p7_ent_247 : DagTree :=
  DagTree.entry 3627287174 122164545 73559713800 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 4417131841, next0 := 86444615688, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221766, opp0 := 4417131841, next0 := 86444615688, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295366, opp0 := 68841641281, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_248 : DagTree :=
  DagTree.entry 3627287189 122164554 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 4417131850, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221781, opp0 := 4417131850, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p7_sub_249 : DagTree := DagTree.split p7_ent_247 77187000974 p7_ent_248

private noncomputable def p7_ent_250 : DagTree :=
  DagTree.entry 3627287190 122164553 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 4417131849, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221782, opp0 := 4417131849, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295382, opp0 := 68841641289, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_251 : DagTree :=
  DagTree.entry 3627287194 122164549 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 4417131845, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221786, opp0 := 4417131845, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627295386, opp0 := 68841641285, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_252 : DagTree :=
  DagTree.entry 3627287196 122164547 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 4417131843, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217221788, opp0 := 4417131843, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p7_sub_253 : DagTree := DagTree.split p7_ent_251 77187001018 p7_ent_252

private noncomputable def p7_sub_254 : DagTree := DagTree.split p7_ent_250 77187001014 p7_sub_253

private noncomputable def p7_sub_255 : DagTree := DagTree.split p7_sub_249 77187001013 p7_sub_254

private noncomputable def p7_sub_256 : DagTree := DagTree.split p7_sub_246 77187000973 p7_sub_255

noncomputable def p7_chunk_257 : DagTree := p7_sub_256

noncomputable def p7_node_258 : DagTree := DagTree.split p7_chunk_239 77186999942 p7_chunk_257

private noncomputable def p7_ent_259 : DagTree :=
  DagTree.entry 3627288202 122163541 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222794, opp0 := 4417130837, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217222794, opp0 := 4417130837, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3627296394, opp0 := 68841640277, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3627296394, opp0 := 68841640277, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_260 : DagTree :=
  DagTree.entry 3627288204 122163539 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222796, opp0 := 4417130835, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217222796, opp0 := 4417130835, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p7_sub_261 : DagTree := DagTree.split p7_ent_259 77187002026 p7_ent_260

private noncomputable def p7_ent_262 : DagTree :=
  DagTree.entry 3627288212 122163531 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12217222804, opp0 := 4417130827, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12217222804, opp0 := 4417130827, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p7_ent_263 : DagTree :=
  DagTree.entry 3631480968 117968967 73559712016 [(0, .toTable 2), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 2)]

private noncomputable def p7_sub_264 : DagTree := DagTree.split p7_ent_262 77187002036 p7_ent_263

private noncomputable def p7_sub_265 : DagTree := DagTree.split p7_sub_261 77187002028 p7_sub_264

private noncomputable def p7_ent_266 : DagTree :=
  DagTree.entry 3631480984 117969223 73559712288 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12221415576, opp0 := 4412936519, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12221415576, opp0 := 4412936519, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p7_ent_267 : DagTree :=
  DagTree.entry 3631482008 117969735 73559713824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12221416600, opp0 := 4412937031, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 532480, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12221416600, opp0 := 4412937031, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 7722975, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_268 : DagTree := DagTree.split p7_ent_266 77191193272 p7_ent_267

private noncomputable def p7_ent_269 : DagTree :=
  DagTree.entry 3631489160 117968983 73559720224 []

private noncomputable def p7_ent_270 : DagTree :=
  DagTree.entry 3631489664 117985603 73559737348 [(2, .toTable 2)]

private noncomputable def p7_ent_271 : DagTree :=
  DagTree.entry 3631555200 118018371 73559835652 [(1, .toTable 0)]

private noncomputable def p7_sub_272 : DagTree := DagTree.split p7_ent_270 77191227012 p7_ent_271

private noncomputable def p7_sub_273 : DagTree := DagTree.split p7_ent_269 77191209384 p7_sub_272

private noncomputable def p7_sub_274 : DagTree := DagTree.split p7_sub_268 77191195832 p7_sub_273

private noncomputable def p7_sub_275 : DagTree := DagTree.split p7_sub_265 77191192984 p7_sub_274

noncomputable def p7_chunk_276 : DagTree := p7_sub_275

private noncomputable def p7_ent_277 : DagTree :=
  DagTree.entry 3631555204 118019395 73559836680 [(0, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12221489796, opp0 := 4412986691, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12221489796, opp0 := 4412986691, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_ent_278 : DagTree :=
  DagTree.entry 3631555220 118019403 73559836704 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12221489812, opp0 := 4412986699, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12221489812, opp0 := 4412986699, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p7_sub_279 : DagTree := DagTree.split p7_ent_277 77191391884 p7_ent_278

private noncomputable def p7_ent_280 : DagTree :=
  DagTree.entry 1075077639 6445076928 77330416648 [(0, .toTable 2)]

private noncomputable def p7_ent_281 : DagTree :=
  DagTree.entry 1075110407 6445076936 77330449424 [(2, .toTable 4)]

private noncomputable def p7_sub_282 : DagTree := DagTree.split p7_ent_280 78405494287 p7_ent_281

private noncomputable def p7_sub_283 : DagTree := DagTree.split p7_sub_279 77191391924 p7_sub_282

private noncomputable def p7_ent_284 : DagTree :=
  DagTree.entry 1075110411 6445076932 77330449424 [(2, .toTable 4)]

private noncomputable def p7_ent_285 : DagTree :=
  DagTree.entry 1075110423 6445077960 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079304727, opp0 := 6445143496, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079304727, opp0 := 6445143496, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_286 : DagTree := DagTree.split p7_ent_284 78405559835 p7_ent_285

private noncomputable def p7_ent_287 : DagTree :=
  DagTree.entry 1075110427 6445077956 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079304731, opp0 := 6445143492, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079304731, opp0 := 6445143492, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_288 : DagTree :=
  DagTree.entry 1075111435 6445076948 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079305739, opp0 := 6445142484, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079305739, opp0 := 6445142484, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_289 : DagTree :=
  DagTree.entry 1075111445 6445076938 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1079305749, opp0 := 6445142474, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1079305749, opp0 := 6445142474, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_290 : DagTree := DagTree.split p7_ent_288 78405561899 p7_ent_289

private noncomputable def p7_sub_291 : DagTree := DagTree.split p7_ent_287 78405560891 p7_sub_290

private noncomputable def p7_sub_292 : DagTree := DagTree.split p7_sub_286 78405560887 p7_sub_291

private noncomputable def p7_sub_293 : DagTree := DagTree.split p7_sub_283 78405559831 p7_sub_292

noncomputable def p7_chunk_294 : DagTree := p7_sub_293

noncomputable def p7_node_295 : DagTree := DagTree.split p7_chunk_276 77191390852 p7_chunk_294

noncomputable def p7_node_296 : DagTree := DagTree.split p7_node_258 77187001020 p7_node_295

noncomputable def p7_node_297 : DagTree := DagTree.split p7_node_221 77182805684 p7_node_296

noncomputable def p7_node_298 : DagTree := DagTree.split p7_node_148 76950098071 p7_node_297

private noncomputable def p7_ent_299 : DagTree :=
  DagTree.entry 1075110423 6449271240 77334643744 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075111447, opp0 := 6449336776, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075111447, opp0 := 6449336776, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_300 : DagTree :=
  DagTree.entry 1075110427 6449271236 77334643744 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075111451, opp0 := 6449336772, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075111451, opp0 := 6449336772, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_301 : DagTree := DagTree.split p7_ent_299 78409754167 p7_ent_300

private noncomputable def p7_ent_302 : DagTree :=
  DagTree.entry 1075077443 6461886592 77347226116 []

private noncomputable def p7_ent_303 : DagTree :=
  DagTree.entry 1091887623 6445142472 77347292176 []

private noncomputable def p7_sub_304 : DagTree := DagTree.split p7_ent_302 78422303559 p7_ent_303

private noncomputable def p7_sub_305 : DagTree := DagTree.split p7_sub_301 78409754171 p7_sub_304

private noncomputable def p7_ent_306 : DagTree :=
  DagTree.entry 1091887627 6445142468 77347292176 []

private noncomputable def p7_ent_307 : DagTree :=
  DagTree.entry 1110716544 6531055680 77452034305 [(0, .toTable 4), (1, .toTable 2), (4, .toTable 2), (5, .toMirror 5), (6, .toTable 2)]

private noncomputable def p7_sub_308 : DagTree := DagTree.split p7_ent_306 78439179803 p7_ent_307

private noncomputable def p7_ent_309 : DagTree :=
  DagTree.entry 1110716804 6531055683 77452034568 []

private noncomputable def p7_ent_310 : DagTree :=
  DagTree.entry 1110732928 6531055936 77452050945 []

private noncomputable def p7_sub_311 : DagTree := DagTree.split p7_ent_309 78562751372 p7_ent_310

private noncomputable def p7_sub_312 : DagTree := DagTree.split p7_sub_308 78562750849 p7_sub_311

private noncomputable def p7_sub_313 : DagTree := DagTree.split p7_sub_305 78439179799 p7_sub_312

noncomputable def p7_chunk_314 : DagTree := p7_sub_313

private noncomputable def p7_ent_315 : DagTree :=
  DagTree.entry 1142690966 6494880585 77447833632 []

private noncomputable def p7_ent_316 : DagTree :=
  DagTree.entry 1175715968 6459752512 77445730561 [(0, .toTable 4), (1, .toTable 4), (2, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (3, .toTable 4), (4, .toMirror 5), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p7_sub_317 : DagTree := DagTree.split p7_ent_315 78590524598 p7_ent_316

private noncomputable def p7_ent_318 : DagTree :=
  DagTree.entry 1110732928 6665273408 77586268417 []

private noncomputable def p7_ent_319 : DagTree :=
  DagTree.entry 1146885270 6629098313 77586245664 []

private noncomputable def p7_sub_320 : DagTree := DagTree.split p7_ent_318 78697001345 p7_ent_319

private noncomputable def p7_sub_321 : DagTree := DagTree.split p7_sub_317 78621446529 p7_sub_320

private noncomputable def p7_ent_322 : DagTree :=
  DagTree.entry 1244934272 6531055681 77586252034 [(0, .toTable 2), (1, .toTable 2), (4, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_323 : DagTree :=
  DagTree.entry 1244934788 6531055939 77586252808 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p7_sub_324 : DagTree := DagTree.split p7_ent_322 78831186306 p7_ent_323

private noncomputable def p7_ent_325 : DagTree :=
  DagTree.entry 1244950656 6531055683 77586268420 []

private noncomputable def p7_ent_326 : DagTree :=
  DagTree.entry 1244950656 6531055937 77586268674 []

private noncomputable def p7_ent_327 : DagTree :=
  DagTree.entry 1244942342 6531096577 77586301000 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1245007878, opp0 := 6531096641, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1245007878, opp0 := 6531096641, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 6531162113, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 6531162113, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 6799532033, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 6799532033, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 75250573313, next0 := 146305777800, footprint := 20, threats := ⟨50343936, 532608, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1244942406, opp0 := 75250573313, next0 := 146305777800, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_328 : DagTree := DagTree.split p7_ent_326 78831219330 p7_ent_327

private noncomputable def p7_sub_329 : DagTree := DagTree.split p7_ent_325 78831219076 p7_sub_328

private noncomputable def p7_sub_330 : DagTree := DagTree.split p7_sub_324 78831187596 p7_sub_329

private noncomputable def p7_sub_331 : DagTree := DagTree.split p7_sub_321 78733130934 p7_sub_330

noncomputable def p7_chunk_332 : DagTree := p7_sub_331

noncomputable def p7_node_333 : DagTree := DagTree.split p7_chunk_314 78562783873 p7_chunk_332

private noncomputable def p7_ent_334 : DagTree :=
  DagTree.entry 1244942358 6531096585 77586301024 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1245007894, opp0 := 6531096649, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1245007894, opp0 := 6531096649, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 6531162121, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 6531162121, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 6799532041, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 6799532041, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 75250573321, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532608, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1244942422, opp0 := 75250573321, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_335 : DagTree :=
  DagTree.entry 1309933696 6459752513 77579948290 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933952, opp0 := 6728187969, next0 := 77848384002, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309933952, opp0 := 6728187969, next0 := 77848384002, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_336 : DagTree := DagTree.split p7_ent_334 78831243382 p7_ent_335

private noncomputable def p7_ent_337 : DagTree :=
  DagTree.entry 1309933696 6459752768 77579948545 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_ent_338 : DagTree :=
  DagTree.entry 1309933696 6461849664 77582045441 [(4, .toTable 1)]

private noncomputable def p7_sub_339 : DagTree := DagTree.split p7_ent_337 78889882241 p7_ent_338

private noncomputable def p7_sub_340 : DagTree := DagTree.split p7_sub_336 78889881986 p7_sub_339

private noncomputable def p7_ent_341 : DagTree :=
  DagTree.entry 1309937792 6461849665 77582049538 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p7_ent_342 : DagTree :=
  DagTree.entry 1309946368 6461850048 77582058497 [(4, .toTable 2)]

private noncomputable def p7_sub_343 : DagTree := DagTree.split p7_ent_341 78891987330 p7_ent_342

private noncomputable def p7_ent_344 : DagTree :=
  DagTree.entry 1309962752 6461882816 77582107649 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_ent_345 : DagTree :=
  DagTree.entry 1309937792 6466043968 77586243841 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 6734479424, next0 := 77854679553, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 6734479424, next0 := 77854679553, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_346 : DagTree :=
  DagTree.entry 1244950656 6799491137 77854703874 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244950912, opp0 := 6799523905, next0 := 77854736898, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1244950912, opp0 := 6799523905, next0 := 77854736898, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_347 : DagTree := DagTree.split p7_ent_345 78896181633 p7_ent_346

private noncomputable def p7_sub_348 : DagTree := DagTree.split p7_ent_344 78892070401 p7_sub_347

private noncomputable def p7_sub_349 : DagTree := DagTree.split p7_sub_343 78892004865 p7_sub_348

private noncomputable def p7_sub_350 : DagTree := DagTree.split p7_sub_340 78891979137 p7_sub_349

noncomputable def p7_chunk_351 : DagTree := p7_sub_350

private noncomputable def p7_ent_352 : DagTree :=
  DagTree.entry 1309933952 6730285120 77850481153 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 6730285121, next0 := 77850485250, footprint := 72, threats := ⟨206159216640, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309938048, opp0 := 6730285121, next0 := 77850485250, footprint := 55, threats := ⟨3271569603, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 6730289216, next0 := 77850485250, footprint := 72, threats := ⟨206159216640, 64, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 6730289216, next0 := 77850485250, footprint := 55, threats := ⟨3271569603, 8255391, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 6734479424, next0 := 77854675458, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 6734479424, next0 := 77854675458, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 75449761856, next0 := 146569957890, footprint := 12, threats := ⟨798720, 72, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1309933953, opp0 := 75449761856, next0 := 146569957890, footprint := 115, threats := ⟨209429987523, 8255383, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_353 : DagTree :=
  DagTree.entry 1309962752 6730285504 77850510337 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_354 : DagTree := DagTree.split p7_ent_352 79160415105 p7_ent_353

private noncomputable def p7_ent_355 : DagTree :=
  DagTree.entry 1379143808 6661079104 77850484993 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 6661079105, next0 := 77854679298, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 6661079105, next0 := 77854679298, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 6661079360, next0 := 77854679553, footprint := 65, threats := ⟨206158430211, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 6661079360, next0 := 77854679553, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (5, .toMirror 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 75380555840, next0 := 146574156033, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1383338112, opp0 := 75380555840, next0 := 146574156033, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_356 : DagTree :=
  DagTree.entry 1379143809 6665273408 77854679298 [(0, .toTable 5), (1, .toTable 1), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097281, opp0 := 75384750144, next0 := 284013109506, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138818097281, opp0 := 75384750144, next0 := 284013109506, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_357 : DagTree := DagTree.split p7_ent_355 79229628801 p7_ent_356

private noncomputable def p7_sub_358 : DagTree := DagTree.split p7_sub_354 79160473089 p7_sub_357

private noncomputable def p7_ent_359 : DagTree :=
  DagTree.entry 1379144321 6665273664 77854680066 [(0, .toTable 0), (1, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097793, opp0 := 75384750400, next0 := 284013110274, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138818097793, opp0 := 75384750400, next0 := 284013110274, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_360 : DagTree :=
  DagTree.entry 1379144325 6665273666 77854680072 [(0, .toTable 0), (1, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097797, opp0 := 75384750402, next0 := 284013110280, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138818097797, opp0 := 75384750402, next0 := 284013110280, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_361 : DagTree := DagTree.split p7_ent_359 79233824387 p7_ent_360

private noncomputable def p7_ent_362 : DagTree :=
  DagTree.entry 1379144341 6665273674 77854680096 [(1, .toTable 2), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097813, opp0 := 75384750410, next0 := 284013110304, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 138818097813, opp0 := 75384750410, next0 := 284013110304, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_363 : DagTree :=
  DagTree.entry 1379144323 6665274688 77854681092 [(0, .toTable 0), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097795, opp0 := 75384751424, next0 := 284013111300, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 138818097795, opp0 := 75384751424, next0 := 284013111300, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_364 : DagTree :=
  DagTree.entry 1379144331 6665274692 77854681104 [(0, .toTable 2), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097803, opp0 := 75384751428, next0 := 284013111312, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 138818097803, opp0 := 75384751428, next0 := 284013111312, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_365 : DagTree := DagTree.split p7_ent_363 79233825415 p7_ent_364

private noncomputable def p7_sub_366 : DagTree := DagTree.split p7_ent_362 79233824437 p7_sub_365

private noncomputable def p7_sub_367 : DagTree := DagTree.split p7_sub_361 79233824397 p7_sub_366

private noncomputable def p7_sub_368 : DagTree := DagTree.split p7_sub_358 79233823107 p7_sub_367

noncomputable def p7_chunk_369 : DagTree := p7_sub_368

noncomputable def p7_node_370 : DagTree := DagTree.split p7_chunk_351 79099654530 p7_chunk_369

noncomputable def p7_node_371 : DagTree := DagTree.split p7_node_333 78831243342 p7_node_370

private noncomputable def p7_ent_372 : DagTree :=
  DagTree.entry 1379144333 6665274690 77854681104 [(0, .toTable 2), (5, .toTable 5), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138818097805, opp0 := 75384751426, next0 := 284013111312, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 138818097805, opp0 := 75384751426, next0 := 284013111312, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_373 : DagTree :=
  DagTree.entry 1379152523 6665274708 77854689312 []

private noncomputable def p7_sub_374 : DagTree := DagTree.split p7_ent_372 79233825437 p7_ent_373

private noncomputable def p7_ent_375 : DagTree :=
  DagTree.entry 1379152525 6665274706 77854689312 []

private noncomputable def p7_ent_376 : DagTree :=
  DagTree.entry 1379152533 6665274698 77854689312 []

private noncomputable def p7_sub_377 : DagTree := DagTree.split p7_ent_375 79233841837 p7_ent_376

private noncomputable def p7_sub_378 : DagTree := DagTree.split p7_sub_374 79233841835 p7_sub_377

private noncomputable def p7_ent_379 : DagTree :=
  DagTree.entry 2148794560 5369237504 77328294145 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 12))), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 3), (6, .toExpr 5 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p7_ent_380 : DagTree :=
  DagTree.entry 2148794816 5369245696 77328302593 [(1, .toTable 2)]

private noncomputable def p7_sub_381 : DagTree := DagTree.split p7_ent_379 79477088705 p7_ent_380

private noncomputable def p7_ent_382 : DagTree :=
  DagTree.entry 2148811200 5369246208 77328319489 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148812224, opp0 := 5369246209, next0 := 77328320514, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2148812224, opp0 := 5369246209, next0 := 77328320514, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 5369247232, next0 := 77328320514, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 5369247232, next0 := 77328320514, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 5386023424, next0 := 77345096706, footprint := 66, threats := ⟨206158430400, 130, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 5386023424, next0 := 77345096706, footprint := 61, threats := ⟨3272355843, 8255325, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 74088722944, next0 := 146047796226, footprint := 18, threats := ⟨50331840, 2130562, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2148811201, opp0 := 74088722944, next0 := 146047796226, footprint := 109, threats := ⟨209380454403, 6124893, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_383 : DagTree :=
  DagTree.entry 2148852800 5369238400 77328353281 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852801, opp0 := 5369303936, next0 := 77328418818, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852801, opp0 := 5369303936, next0 := 77328418818, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_384 : DagTree :=
  DagTree.entry 2148852802 5369238401 77328353284 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852806, opp0 := 5369303937, next0 := 77328418824, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852806, opp0 := 5369303937, next0 := 77328418824, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_385 : DagTree := DagTree.split p7_ent_383 79477206081 p7_ent_384

private noncomputable def p7_sub_386 : DagTree := DagTree.split p7_ent_382 79477130689 p7_sub_385

private noncomputable def p7_sub_387 : DagTree := DagTree.split p7_sub_381 79477097409 p7_sub_386

private noncomputable def p7_sub_388 : DagTree := DagTree.split p7_sub_378 79233841845 p7_sub_387

noncomputable def p7_chunk_389 : DagTree := p7_sub_388

private noncomputable def p7_ent_390 : DagTree :=
  DagTree.entry 2148852810 5369238405 77328353296 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852826, opp0 := 5369303941, next0 := 77328418848, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852826, opp0 := 5369303941, next0 := 77328418848, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_391 : DagTree :=
  DagTree.entry 2148794816 5371334656 77330391553 [(1, .toMirror 5)]

private noncomputable def p7_sub_392 : DagTree := DagTree.split p7_ent_390 79477206106 p7_ent_391

private noncomputable def p7_ent_393 : DagTree :=
  DagTree.entry 2148852801 5371335552 77330450434 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047105, opp0 := 5371401088, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047105, opp0 := 5371401088, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_394 : DagTree :=
  DagTree.entry 2148852806 5371335553 77330450440 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047110, opp0 := 5371401089, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047110, opp0 := 5371401089, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_395 : DagTree := DagTree.split p7_ent_393 79479303235 p7_ent_394

private noncomputable def p7_sub_396 : DagTree := DagTree.split p7_sub_392 79479186369 p7_sub_395

private noncomputable def p7_ent_397 : DagTree :=
  DagTree.entry 2148852826 5371335557 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047130, opp0 := 5371401093, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2153047130, opp0 := 5371401093, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_398 : DagTree :=
  DagTree.entry 2150891712 5369237760 77330391553 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 5369237761, next0 := 77334585858, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 5369237761, next0 := 77334585858, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 74088714496, next0 := 146054062593, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2155086016, opp0 := 74088714496, next0 := 146054062593, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_399 : DagTree := DagTree.split p7_ent_397 79479303290 p7_ent_398

private noncomputable def p7_ent_400 : DagTree :=
  DagTree.entry 2150908096 5369245952 77330416129 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 5369245953, next0 := 77334610434, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 5369245953, next0 := 77334610434, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_401 : DagTree :=
  DagTree.entry 2150982720 5369271168 77330515969 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5369271169, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5369271169, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 5), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5386048384, next0 := 77351487489, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 5386048384, next0 := 77351487489, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 74088747904, next0 := 146054187009, footprint := 17, threats := ⟨50331651, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2155177024, opp0 := 74088747904, next0 := 146054187009, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_402 : DagTree :=
  DagTree.entry 2150982722 5369271169 77330515972 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 5369271173, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 5369271173, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5373465473, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5373465473, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5386048385, next0 := 77347293192, footprint := 72, threats := ⟨206159216640, 266248, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 5386048385, next0 := 77347293192, footprint := 55, threats := ⟨3271569603, 7989207, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 24, threats := ⟨51118080, 2396680, 266240, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 103, threats := ⟨209379668163, 5858775, 532675, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_403 : DagTree := DagTree.split p7_ent_401 79481498689 p7_ent_402

private noncomputable def p7_sub_404 : DagTree := DagTree.split p7_ent_400 79481324225 p7_sub_403

private noncomputable def p7_sub_405 : DagTree := DagTree.split p7_sub_399 79481283265 p7_sub_404

private noncomputable def p7_sub_406 : DagTree := DagTree.split p7_sub_396 79479303246 p7_sub_405

noncomputable def p7_chunk_407 : DagTree := p7_sub_406

noncomputable def p7_node_408 : DagTree := DagTree.split p7_chunk_389 79477206086 p7_chunk_407

private noncomputable def p7_ent_409 : DagTree :=
  DagTree.entry 2148852803 5375529856 77334644740 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852807, opp0 := 5375595392, next0 := 77334710280, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852807, opp0 := 5375595392, next0 := 77334710280, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_410 : DagTree :=
  DagTree.entry 2148852811 5375529860 77334644752 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852827, opp0 := 5375595396, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 2148852827, opp0 := 5375595396, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_411 : DagTree := DagTree.split p7_ent_409 79483497543 p7_ent_410

private noncomputable def p7_ent_412 : DagTree :=
  DagTree.entry 2153517331 5370808012 77334587424 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p7_ent_413 : DagTree :=
  DagTree.entry 2155094592 5369254272 77334610945 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 5369254273, next0 := 77334611970, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 5369254273, next0 := 77334611970, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5369255296, next0 := 77334611970, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5369255296, next0 := 77334611970, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5386031488, next0 := 77351388162, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 5386031488, next0 := 77351388162, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 74088731008, next0 := 146054087682, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 74088731008, next0 := 146054087682, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_414 : DagTree := DagTree.split p7_ent_412 79488104755 p7_ent_413

private noncomputable def p7_sub_415 : DagTree := DagTree.split p7_sub_411 79483497563 p7_sub_414

private noncomputable def p7_ent_416 : DagTree :=
  DagTree.entry 2153522451 5387588300 77351372832 [(4, .toTable 4)]

private noncomputable def p7_ent_417 : DagTree :=
  DagTree.entry 2153525523 5387585228 77351372832 [(4, .toTable 4)]

private noncomputable def p7_sub_418 : DagTree := DagTree.split p7_ent_416 79504895283 p7_ent_417

private noncomputable def p7_ent_419 : DagTree :=
  DagTree.entry 2155126850 5386031233 77351420164 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_ent_420 : DagTree :=
  DagTree.entry 2155159622 5386064001 77351485704 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155160134, opp0 := 5386064257, next0 := 77351486472, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2155160134, opp0 := 5386064257, next0 := 77351486472, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_421 : DagTree :=
  DagTree.entry 2165604544 5369262080 77345128705 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 17))), (1, .toMirror 5), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 3), (6, .toMirror 5)]

private noncomputable def p7_sub_422 : DagTree := DagTree.split p7_ent_420 79506645326 p7_ent_421

private noncomputable def p7_sub_423 : DagTree := DagTree.split p7_ent_419 79506547014 p7_sub_422

private noncomputable def p7_sub_424 : DagTree := DagTree.split p7_sub_418 79504898355 p7_sub_423

private noncomputable def p7_sub_425 : DagTree := DagTree.split p7_sub_415 79489705537 p7_sub_424

noncomputable def p7_chunk_426 : DagTree := p7_sub_425

private noncomputable def p7_ent_427 : DagTree :=
  DagTree.entry 2165604800 5369327616 77345194497 [(1, .toTable 4)]

private noncomputable def p7_ent_428 : DagTree :=
  DagTree.entry 2165604800 5371359232 77347226113 [(1, .toTable 4)]

private noncomputable def p7_sub_429 : DagTree := DagTree.split p7_ent_427 79510799297 p7_ent_428

private noncomputable def p7_ent_430 : DagTree :=
  DagTree.entry 2166096147 5370806988 77347165216 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p7_ent_431 : DagTree :=
  DagTree.entry 2166097171 5370811084 77347170336 [(2, .toTable 3), (3, .toTable 4), (4, .toTable 4), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p7_sub_432 : DagTree := DagTree.split p7_ent_430 79513261363 p7_ent_431

private noncomputable def p7_sub_433 : DagTree := DagTree.split p7_sub_429 79512830913 p7_sub_432

private noncomputable def p7_ent_434 : DagTree :=
  DagTree.entry 2165580224 5375529472 77351371777 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 5375529473, next0 := 77351388162, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 5375529473, next0 := 77351388162, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 5375530496, next0 := 77351389185, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 5375530496, next0 := 77351389185, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toMirror 5), (4, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 74095006208, next0 := 146070864897, footprint := 3, threats := ⟨195, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2165596608, opp0 := 74095006208, next0 := 146070864897, footprint := 124, threats := ⟨209430786048, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_435 : DagTree :=
  DagTree.entry 2169806913 5371416704 77351485698 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2169807169, opp0 := 5371416706, next0 := 77351485956, footprint := 65, threats := ⟨206158430211, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2169807169, opp0 := 5371416706, next0 := 77351485956, footprint := 62, threats := ⟨3272356032, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759741505, opp0 := 5371416960, next0 := 85941420546, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10759741505, opp0 := 5371416960, next0 := 85941420546, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759741505, opp0 := 74090893440, next0 := 154660897026, footprint := 34, threats := ⟨3221225664, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10759741505, opp0 := 74090893440, next0 := 154660897026, footprint := 93, threats := ⟨206209560579, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_436 : DagTree := DagTree.split p7_ent_434 79516952001 p7_ent_435

private noncomputable def p7_ent_437 : DagTree :=
  DagTree.entry 2170291475 5370819276 77351372832 [(4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_ent_438 : DagTree :=
  DagTree.entry 2170294547 5370816204 77351372832 [(4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_ent_439 : DagTree :=
  DagTree.entry 2169873477 5404906370 77385041928 [(5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 74124383106, next0 := 154694453256, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 74124383106, next0 := 154694453256, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_440 : DagTree := DagTree.split p7_ent_438 79521667379 p7_ent_439

private noncomputable def p7_sub_441 : DagTree := DagTree.split p7_ent_437 79521664307 p7_sub_440

private noncomputable def p7_sub_442 : DagTree := DagTree.split p7_sub_436 79521292611 p7_sub_441

private noncomputable def p7_sub_443 : DagTree := DagTree.split p7_sub_433 79513267507 p7_sub_442

noncomputable def p7_chunk_444 : DagTree := p7_sub_443

noncomputable def p7_node_445 : DagTree := DagTree.split p7_chunk_426 79510733249 p7_chunk_444

noncomputable def p7_node_446 : DagTree := DagTree.split p7_node_408 79481498694 p7_node_445

noncomputable def p7_node_447 : DagTree := DagTree.split p7_node_371 79233825435 p7_node_446

private noncomputable def p7_ent_448 : DagTree :=
  DagTree.entry 2188673216 5386104832 77385040129 [(0, .toTable 0), (1, .toTable 1), (4, .toMirror 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_ent_449 : DagTree :=
  DagTree.entry 2188673218 5386104833 77385040132 [(1, .toTable 1)]

private noncomputable def p7_sub_450 : DagTree := DagTree.split p7_ent_448 79573713345 p7_ent_449

private noncomputable def p7_ent_451 : DagTree :=
  DagTree.entry 2188673728 5386105088 77385040897 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255782592, opp0 := 5386106112, next0 := 77452150785, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 2255782592, opp0 := 5386106112, next0 := 77452150785, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_452 : DagTree :=
  DagTree.entry 2188673730 5386105089 77385040900 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2255782594, opp0 := 5386106113, next0 := 77452150788, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 2255782594, opp0 := 5386106113, next0 := 77452150788, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_453 : DagTree := DagTree.split p7_ent_451 79573714625 p7_ent_452

private noncomputable def p7_sub_454 : DagTree := DagTree.split p7_sub_450 79573713350 p7_sub_453

private noncomputable def p7_ent_455 : DagTree :=
  DagTree.entry 2188714054 5386064009 77385040144 []

private noncomputable def p7_ent_456 : DagTree :=
  DagTree.entry 2199159232 5369328128 77378749441 [(1, .toTable 4)]

private noncomputable def p7_sub_457 : DagTree := DagTree.split p7_ent_455 79573754198 p7_ent_456

private noncomputable def p7_ent_458 : DagTree :=
  DagTree.entry 2199159232 5371359744 77380781057 [(1, .toTable 3)]

private noncomputable def p7_ent_459 : DagTree :=
  DagTree.entry 2199158977 5371424768 77380845826 [(0, .toTable 0), (1, .toTable 5), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p7_sub_460 : DagTree := DagTree.split p7_ent_458 79579940289 p7_ent_459

private noncomputable def p7_sub_461 : DagTree := DagTree.split p7_sub_457 79577908673 p7_sub_460

private noncomputable def p7_sub_462 : DagTree := DagTree.split p7_sub_454 79573714630 p7_sub_461

noncomputable def p7_chunk_463 : DagTree := p7_sub_462

private noncomputable def p7_ent_464 : DagTree :=
  DagTree.entry 2199158981 5371424770 77380845832 [(0, .toTable 0), (1, .toTable 5), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p7_ent_465 : DagTree :=
  DagTree.entry 2199158997 5371424778 77380845856 [(1, .toTable 5), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p7_sub_466 : DagTree := DagTree.split p7_ent_464 79580004813 p7_ent_465

private noncomputable def p7_ent_467 : DagTree :=
  DagTree.entry 2199159234 5371424769 77380846084 []

private noncomputable def p7_ent_468 : DagTree :=
  DagTree.entry 2199159233 5375619072 77385040386 []

private noncomputable def p7_sub_469 : DagTree := DagTree.split p7_ent_467 79580005318 p7_ent_468

private noncomputable def p7_sub_470 : DagTree := DagTree.split p7_sub_466 79580004853 p7_sub_469

private noncomputable def p7_ent_471 : DagTree :=
  DagTree.entry 2199159237 5375619074 77385040392 []

private noncomputable def p7_ent_472 : DagTree :=
  DagTree.entry 2199159238 5375619073 77385040392 []

private noncomputable def p7_sub_473 : DagTree := DagTree.split p7_ent_471 79584199629 p7_ent_472

private noncomputable def p7_ent_474 : DagTree :=
  DagTree.entry 2199159253 5375619082 77385040416 []

private noncomputable def p7_ent_475 : DagTree :=
  DagTree.entry 2199159254 5375619081 77385040416 []

private noncomputable def p7_ent_476 : DagTree :=
  DagTree.entry 2199651603 5375005388 77384919072 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p7_sub_477 : DagTree := DagTree.split p7_ent_475 79584199670 p7_ent_476

private noncomputable def p7_sub_478 : DagTree := DagTree.split p7_ent_474 79584199669 p7_sub_477

private noncomputable def p7_sub_479 : DagTree := DagTree.split p7_sub_473 79584199630 p7_sub_478

private noncomputable def p7_sub_480 : DagTree := DagTree.split p7_sub_470 79584199619 p7_sub_479

noncomputable def p7_chunk_481 : DagTree := p7_sub_480

noncomputable def p7_node_482 : DagTree := DagTree.split p7_chunk_463 79580004803 p7_chunk_481

private noncomputable def p7_ent_483 : DagTree :=
  DagTree.entry 2203353536 5371360768 77384976385 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2270462400, opp0 := 5371426304, next0 := 77452150785, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2270462400, opp0 := 5371426304, next0 := 77452150785, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_ent_484 : DagTree :=
  DagTree.entry 2186563591 5455224904 77452050576 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 5455224920, next0 := 77586268320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 5455224920, next0 := 77586268320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 74174701640, next0 := 146305745040, footprint := 17, threats := ⟨50331651, 2130050, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2320781319, opp0 := 74174701640, next0 := 146305745040, footprint := 110, threats := ⟨209380454592, 6125405, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_485 : DagTree := DagTree.split p7_ent_483 79588329921 p7_ent_484

private noncomputable def p7_ent_486 : DagTree :=
  DagTree.entry 2220631315 5421142732 77452036128 []

private noncomputable def p7_ent_487 : DagTree :=
  DagTree.entry 2220634387 5421139660 77452036128 []

private noncomputable def p7_sub_488 : DagTree := DagTree.split p7_ent_486 79672667443 p7_ent_487

private noncomputable def p7_sub_489 : DagTree := DagTree.split p7_sub_485 79638614167 p7_sub_488

private noncomputable def p7_ent_490 : DagTree :=
  DagTree.entry 2232713408 5402816512 77445792001 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (1, .toTable 0), (2, .toTable 3), (3, .toTable 3), (4, .toTable 3), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p7_ent_491 : DagTree :=
  DagTree.entry 2232713409 5402816768 77445792258 [(0, .toTable 3), (1, .toExpr 3 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 35))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 35))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122293504, next0 := 146299486722, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2366931137, opp0 := 74122293504, next0 := 146299486722, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_492 : DagTree := DagTree.split p7_ent_490 79678505409 p7_ent_491

private noncomputable def p7_ent_493 : DagTree :=
  DagTree.entry 2233205011 5404361420 77447828512 [(1, .toTable 3), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 2), (4, .toTable 5), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p7_ent_494 : DagTree :=
  DagTree.entry 2233206035 5404365516 77447833632 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 5408559820, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 5408559820, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 3), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 74123842252, next0 := 146301528096, footprint := 24, threats := ⟨51118080, 2363584, 266304, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2367423763, opp0 := 74123842252, next0 := 146301528096, footprint := 103, threats := ⟨209379668163, 5891871, 532611, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_495 : DagTree :=
  DagTree.entry 2234810561 5402816770 77447889412 []

private noncomputable def p7_sub_496 : DagTree := DagTree.split p7_ent_494 79681039667 p7_ent_495

private noncomputable def p7_sub_497 : DagTree := DagTree.split p7_ent_493 79681033523 p7_sub_496

private noncomputable def p7_sub_498 : DagTree := DagTree.split p7_sub_492 79678505667 p7_sub_497

private noncomputable def p7_sub_499 : DagTree := DagTree.split p7_sub_489 79672670515 p7_sub_498

noncomputable def p7_chunk_500 : DagTree := p7_sub_499

private noncomputable def p7_ent_501 : DagTree :=
  DagTree.entry 2234810560 5402882048 77447954689 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2239004864, opp0 := 74122358784, next0 := 146171625729, footprint := 3, threats := ⟨195, 130, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 2239004864, opp0 := 74122358784, next0 := 146171625729, footprint := 124, threats := ⟨209430786048, 8255325, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_502 : DagTree :=
  DagTree.entry 2233209107 5408555724 77452026912 [(5, .toTable 4)]

private noncomputable def p7_sub_503 : DagTree := DagTree.split p7_ent_501 79682765249 p7_ent_502

private noncomputable def p7_ent_504 : DagTree :=
  DagTree.entry 2236907712 5404913664 77452083457 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (1, .toTable 0), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2236907968, opp0 := 5404979200, next0 := 77452149249, footprint := 65, threats := ⟨206158430211, 2097152, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 2236907968, opp0 := 5404979200, next0 := 77452149249, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p7_ent_505 : DagTree :=
  DagTree.entry 2236907713 5404913920 77452083714 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125441, opp0 := 5404979456, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371125441, opp0 := 5404979456, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125441, opp0 := 74124390656, next0 := 146305778178, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125441, opp0 := 74124390656, next0 := 146305778178, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_506 : DagTree := DagTree.split p7_ent_504 79688991169 p7_ent_505

private noncomputable def p7_sub_507 : DagTree := DagTree.split p7_sub_503 79685236019 p7_sub_506

private noncomputable def p7_ent_508 : DagTree :=
  DagTree.entry 2236907717 5404913922 77452083720 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125445, opp0 := 5404979458, next0 := 77586366984, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371125445, opp0 := 5404979458, next0 := 77586366984, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125445, opp0 := 74124390658, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125445, opp0 := 74124390658, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_509 : DagTree :=
  DagTree.entry 2236907733 5404913930 77452083744 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125461, opp0 := 5404979466, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371125461, opp0 := 5404979466, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371125461, opp0 := 74124390666, next0 := 146305778208, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371125461, opp0 := 74124390666, next0 := 146305778208, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_510 : DagTree := DagTree.split p7_ent_508 79688991437 p7_ent_509

private noncomputable def p7_ent_511 : DagTree :=
  DagTree.entry 2237399315 5404362444 77452023840 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371617043, opp0 := 5404366540, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371617043, opp0 := 5404366540, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371617043, opp0 := 74123839180, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2130440, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2371617043, opp0 := 74123839180, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125015, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_512 : DagTree :=
  DagTree.entry 2237400339 5404373708 77452036128 []

private noncomputable def p7_ent_513 : DagTree :=
  DagTree.entry 2237403411 5404370636 77452036128 []

private noncomputable def p7_sub_514 : DagTree := DagTree.split p7_ent_512 79689436467 p7_ent_513

private noncomputable def p7_sub_515 : DagTree := DagTree.split p7_ent_511 79689423155 p7_sub_514

private noncomputable def p7_sub_516 : DagTree := DagTree.split p7_sub_510 79688991477 p7_sub_515

private noncomputable def p7_sub_517 : DagTree := DagTree.split p7_sub_507 79688991427 p7_sub_516

noncomputable def p7_chunk_518 : DagTree := p7_sub_517

noncomputable def p7_node_519 : DagTree := DagTree.split p7_chunk_500 79682699973 p7_chunk_518

noncomputable def p7_node_520 : DagTree := DagTree.split p7_node_482 79584570675 p7_node_519

private noncomputable def p7_ent_521 : DagTree :=
  DagTree.entry 2251563584 5386031488 77447857153 []

private noncomputable def p7_ent_522 : DagTree :=
  DagTree.entry 2251587776 5386039297 77447889154 []

private noncomputable def p7_sub_523 : DagTree := DagTree.split p7_ent_521 79699420737 p7_ent_522

private noncomputable def p7_ent_524 : DagTree :=
  DagTree.entry 2251587776 5390233600 77452083457 []

private noncomputable def p7_ent_525 : DagTree :=
  DagTree.entry 2266268096 5369329152 77445859329 [(4, .toTable 0)]

private noncomputable def p7_sub_526 : DagTree := DagTree.split p7_ent_524 79703671233 p7_ent_525

private noncomputable def p7_sub_527 : DagTree := DagTree.split p7_sub_523 79699476930 p7_sub_526

private noncomputable def p7_ent_528 : DagTree :=
  DagTree.entry 2266775683 5370916940 77447954704 []

private noncomputable def p7_ent_529 : DagTree :=
  DagTree.entry 2266775683 5375045708 77452083472 []

private noncomputable def p7_sub_530 : DagTree := DagTree.split p7_ent_528 79714730387 p7_ent_529

private noncomputable def p7_ent_531 : DagTree :=
  DagTree.entry 2270969922 5370916877 77452148880 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p7_ent_532 : DagTree :=
  DagTree.entry 2186645635 5589459008 77586366724 [(1, .toTable 1)]

private noncomputable def p7_ent_533 : DagTree :=
  DagTree.entry 2186646147 5589459264 77586367492 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_534 : DagTree := DagTree.split p7_ent_532 79773012359 p7_ent_533

private noncomputable def p7_sub_535 : DagTree := DagTree.split p7_ent_531 79723118802 p7_sub_534

private noncomputable def p7_sub_536 : DagTree := DagTree.split p7_sub_530 79718859155 p7_sub_535

private noncomputable def p7_sub_537 : DagTree := DagTree.split p7_sub_527 79712127425 p7_sub_536

noncomputable def p7_chunk_538 : DagTree := p7_sub_537

private noncomputable def p7_ent_539 : DagTree :=
  DagTree.entry 2234810560 5537034240 77582106881 []

private noncomputable def p7_ent_540 : DagTree :=
  DagTree.entry 2236907713 5539131392 77586301186 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p7_sub_541 : DagTree := DagTree.split p7_ent_539 79816917441 p7_ent_540

private noncomputable def p7_ent_542 : DagTree :=
  DagTree.entry 2236907969 5539131394 77586301444 [(1, .toTable 5)]

private noncomputable def p7_ent_543 : DagTree :=
  DagTree.entry 2237400339 5538583244 77586245664 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10827334931, opp0 := 5807018700, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10827334931, opp0 := 5807018700, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10827334931, opp0 := 74258059980, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10827334931, opp0 := 74258059980, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_544 : DagTree := DagTree.split p7_ent_542 79823209413 p7_ent_543

private noncomputable def p7_sub_545 : DagTree := DagTree.split p7_sub_541 79823208899 p7_sub_544

private noncomputable def p7_ent_546 : DagTree :=
  DagTree.entry 2237403411 5538580172 77586245664 [(5, .toTable 2)]

private noncomputable def p7_ent_547 : DagTree :=
  DagTree.entry 2266268097 5503546880 77580077058 [(0, .toTable 3), (3, .toTable 3), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10856202689, opp0 := 5771982336, next0 := 86438447106, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10856202689, opp0 := 5771982336, next0 := 86438447106, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10856202689, opp0 := 74223023616, next0 := 154889488386, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10856202689, opp0 := 74223023616, next0 := 154889488386, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_548 : DagTree := DagTree.split p7_ent_546 79823649075 p7_ent_547

private noncomputable def p7_ent_549 : DagTree :=
  DagTree.entry 2268365249 5503546882 77582174212 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2272559553, opp0 := 74223023618, next0 := 146305845252, footprint := 17, threats := ⟨50331651, 0, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2272559553, opp0 := 74223023618, next0 := 146305845252, footprint := 110, threats := ⟨209380454592, 8255455, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_550 : DagTree :=
  DagTree.entry 2270462401 5505644032 77586368514 [(0, .toTable 5)]

private noncomputable def p7_ent_551 : DagTree :=
  DagTree.entry 2383691968 5656555520 77850509569 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p7_sub_552 : DagTree := DagTree.split p7_ent_550 79856830915 p7_ent_551

private noncomputable def p7_sub_553 : DagTree := DagTree.split p7_ent_549 79850539461 p7_sub_552

private noncomputable def p7_sub_554 : DagTree := DagTree.split p7_sub_548 79846345155 p7_sub_553

private noncomputable def p7_sub_555 : DagTree := DagTree.split p7_sub_545 79823646003 p7_sub_554

noncomputable def p7_chunk_556 : DagTree := p7_sub_555

noncomputable def p7_node_557 : DagTree := DagTree.split p7_chunk_538 79773013639 p7_chunk_556

private noncomputable def p7_ent_558 : DagTree :=
  DagTree.entry 2455080971 5589459012 77854802064 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 5589459028, next0 := 86444736672, footprint := 96, threats := ⟨209379655680, 2097152, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 5589459028, next0 := 86444736672, footprint := 31, threats := ⟨51130563, 6158303, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 74308935748, next0 := 155164213392, footprint := 33, threats := ⟨3221225475, 2097154, 1, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 11045015563, opp0 := 74308935748, next0 := 155164213392, footprint := 94, threats := ⟨206209560768, 6158301, 798914, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_559 : DagTree :=
  DagTree.entry 3222536576 4312268865 77345067522 [(0, .toTable 0), (1, .toMirror 5), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 2), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_sub_560 : DagTree := DagTree.split p7_ent_558 80309883035 p7_ent_559

private noncomputable def p7_ent_561 : DagTree :=
  DagTree.entry 3222536580 4312268867 77345067528 [(0, .toTable 1), (1, .toTable 5), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toTable 3), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11812471172, opp0 := 73031745603, next0 := 154654478856, footprint := 36, threats := ⟨3221237760, 2662920, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11812471172, opp0 := 73031745603, next0 := 154654478856, footprint := 91, threats := ⟨206209548483, 5592535, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_562 : DagTree :=
  DagTree.entry 3222537092 4312268875 77345068048 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p7_sub_563 : DagTree := DagTree.split p7_ent_561 80567604108 p7_ent_562

private noncomputable def p7_sub_564 : DagTree := DagTree.split p7_sub_560 80567604098 p7_sub_563

private noncomputable def p7_ent_565 : DagTree :=
  DagTree.entry 3222536576 4314366016 77347164673 [(0, .toTable 2), (1, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_ent_566 : DagTree :=
  DagTree.entry 3222537092 4314366019 77347165192 [(1, .toTable 3)]

private noncomputable def p7_sub_567 : DagTree := DagTree.split p7_ent_565 80569701249 p7_ent_566

private noncomputable def p7_ent_568 : DagTree :=
  DagTree.entry 3222540672 4314366017 77347168770 [(0, .toTable 2), (1, .toTable 3), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222557056, opp0 := 4314374209, next0 := 77347193346, footprint := 72, threats := ⟨206159216640, 0, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3222557056, opp0 := 4314374209, next0 := 77347193346, footprint := 55, threats := ⟨3271569603, 8255455, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p7_ent_569 : DagTree :=
  DagTree.entry 3222548864 4314366019 77347176964 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toTable 1), (3, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_ent_570 : DagTree :=
  DagTree.entry 3222549376 4314382403 77347193860 [(1, .toTable 3)]

private noncomputable def p7_sub_571 : DagTree := DagTree.split p7_ent_569 80569725828 p7_ent_570

private noncomputable def p7_sub_572 : DagTree := DagTree.split p7_ent_568 80569709442 p7_sub_571

private noncomputable def p7_sub_573 : DagTree := DagTree.split p7_sub_567 80569702284 p7_sub_572

private noncomputable def p7_sub_574 : DagTree := DagTree.split p7_sub_564 80567605140 p7_sub_573

noncomputable def p7_chunk_575 : DagTree := p7_sub_574

private noncomputable def p7_ent_576 : DagTree :=
  DagTree.entry 3222537088 4318560320 77351359489 [(1, .toTable 2)]

private noncomputable def p7_ent_577 : DagTree :=
  DagTree.entry 3222541184 4318560321 77351363586 [(1, .toTable 2)]

private noncomputable def p7_sub_578 : DagTree := DagTree.split p7_ent_576 80573896577 p7_ent_577

private noncomputable def p7_ent_579 : DagTree :=
  DagTree.entry 3222541184 4318561344 77351364609 [(0, .toTable 2), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222557568, opp0 := 4318569536, next0 := 77351389185, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3222557568, opp0 := 4318569536, next0 := 77351389185, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_580 : DagTree :=
  DagTree.entry 3222549376 4318561345 77351372802 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 4318561347, next0 := 77351389188, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 4318561347, next0 := 77351389188, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 12908495937, next0 := 85941323778, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p7_sub_581 : DagTree := DagTree.split p7_ent_579 80573905793 p7_ent_580

private noncomputable def p7_sub_582 : DagTree := DagTree.split p7_sub_578 80573904770 p7_sub_581

private noncomputable def p7_ent_583 : DagTree :=
  DagTree.entry 3226730880 4314366528 77351359489 [(0, .toTable 2), (1, .toMirror 5), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_584 : DagTree :=
  DagTree.entry 3226731396 4314367043 77351360520 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665988, opp0 := 4314371139, next0 := 85941299208, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11816665988, opp0 := 4314371139, next0 := 85941299208, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665988, opp0 := 73033843779, next0 := 154660771848, footprint := 36, threats := ⟨3221237760, 2662400, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11816665988, opp0 := 73033843779, next0 := 154660771848, footprint := 91, threats := ⟨206209548483, 5593055, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_585 : DagTree := DagTree.split p7_ent_583 80578090369 p7_ent_584

private noncomputable def p7_ent_586 : DagTree :=
  DagTree.entry 3226730880 4314370112 77351363073 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665472, opp0 := 4314370113, next0 := 85941297666, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11816665472, opp0 := 4314370113, next0 := 85941297666, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226747264, opp0 := 4314378304, next0 := 77351387649, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3226747264, opp0 := 4314378304, next0 := 77351387649, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p7_ent_587 : DagTree :=
  DagTree.entry 3226734976 4314366529 77351363586 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 4314367553, next0 := 85941299202, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 4314367553, next0 := 85941299202, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 4314374721, next0 := 77351388162, footprint := 66, threats := ⟨206158430400, 130, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3226751360, opp0 := 4314374721, next0 := 77351388162, footprint := 61, threats := ⟨3272355843, 8255325, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toMirror 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 34, threats := ⟨3221225664, 2629762, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 11816669568, opp0 := 73033843265, next0 := 154660774914, footprint := 93, threats := ⟨206209560579, 5625693, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_588 : DagTree :=
  DagTree.entry 3226743680 4314383427 77351389188 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3260298112, opp0 := 73033860163, next0 := 146104420356, footprint := 17, threats := ⟨50331651, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3260298112, opp0 := 73033860163, next0 := 146104420356, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_589 : DagTree := DagTree.split p7_ent_587 80578098562 p7_ent_588

private noncomputable def p7_sub_590 : DagTree := DagTree.split p7_ent_586 80578093953 p7_sub_589

private noncomputable def p7_sub_591 : DagTree := DagTree.split p7_sub_585 80578091916 p7_sub_590

private noncomputable def p7_sub_592 : DagTree := DagTree.split p7_sub_582 80573922178 p7_sub_591

noncomputable def p7_chunk_593 : DagTree := p7_sub_592

noncomputable def p7_node_594 : DagTree := DagTree.split p7_chunk_575 80569743236 p7_chunk_593

noncomputable def p7_node_595 : DagTree := DagTree.split p7_node_557 80234201537 p7_node_594

noncomputable def p7_node_596 : DagTree := DagTree.split p7_node_520 79689439539 p7_node_595

noncomputable def p7_node_597 : DagTree := DagTree.split p7_node_447 79554915405 p7_node_596

noncomputable def p7_node_598 : DagTree := DagTree.split p7_node_298 78405561909 p7_node_597

private noncomputable def p7_ent_599 : DagTree :=
  DagTree.entry 3222541184 4347920449 77380723714 [(1, .toTable 2)]

private noncomputable def p7_ent_600 : DagTree :=
  DagTree.entry 3222548868 4347920451 77380731400 []

private noncomputable def p7_sub_601 : DagTree := DagTree.split p7_ent_599 80603264898 p7_ent_600

private noncomputable def p7_ent_602 : DagTree :=
  DagTree.entry 3222549376 4347921473 77380732930 [(0, .toTable 0), (2, .toTable 3), (3, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_603 : DagTree :=
  DagTree.entry 3222549380 4347921475 77380732936 []

private noncomputable def p7_sub_604 : DagTree := DagTree.split p7_ent_602 80603282306 p7_ent_603

private noncomputable def p7_sub_605 : DagTree := DagTree.split p7_sub_601 80603280268 p7_sub_604

private noncomputable def p7_ent_606 : DagTree :=
  DagTree.entry 3222549376 4352115776 77384927233 [(0, .toTable 2), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71942026112, opp0 := 4352132160, next0 := 146104420353, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 71942026112, opp0 := 4352132160, next0 := 146104420353, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 73071592512, next0 := 146104420353, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 73071592512, next0 := 146104420353, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_607 : DagTree :=
  DagTree.entry 3222565760 4352115777 77384943618 []

private noncomputable def p7_sub_608 : DagTree := DagTree.split p7_ent_606 80607476609 p7_ent_607

private noncomputable def p7_ent_609 : DagTree :=
  DagTree.entry 3226743680 4347937857 77384943618 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360961408, opp0 := 4415046721, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360961408, opp0 := 4415046721, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226743682, opp0 := 73067414593, next0 := 146104420356, footprint := 17, threats := ⟨50331651, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3226743682, opp0 := 73067414593, next0 := 146104420356, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_610 : DagTree :=
  DagTree.entry 3256103808 4318577729 77384943618 [(2, .toTable 2)]

private noncomputable def p7_sub_611 : DagTree := DagTree.split p7_ent_609 80611687298 p7_ent_610

private noncomputable def p7_sub_612 : DagTree := DagTree.split p7_sub_608 80607509378 p7_sub_611

private noncomputable def p7_sub_613 : DagTree := DagTree.split p7_sub_605 80603282316 p7_sub_612

noncomputable def p7_chunk_614 : DagTree := p7_sub_613

private noncomputable def p7_ent_615 : DagTree :=
  DagTree.entry 3256169344 4318610497 77385041922 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 71975646080, opp0 := 4318610499, next0 := 146104518660, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 71975646080, opp0 := 4318610499, next0 := 146104518660, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390387072, opp0 := 4385719361, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390387072, opp0 := 4385719361, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toMirror 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3256169346, opp0 := 73038087233, next0 := 146104518660, footprint := 17, threats := ⟨50331651, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3256169346, opp0 := 73038087233, next0 := 146104518660, footprint := 110, threats := ⟨209380454592, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_616 : DagTree :=
  DagTree.entry 3256111111 4381483096 77447856288 [(2, .toTable 3)]

private noncomputable def p7_sub_617 : DagTree := DagTree.split p7_ent_615 80641211266 p7_ent_616

private noncomputable def p7_ent_618 : DagTree :=
  DagTree.entry 3256119808 4381475264 77447857153 [(2, .toTable 3)]

private noncomputable def p7_ent_619 : DagTree :=
  DagTree.entry 3260305415 4381515864 77452083360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 4381581400, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 4381581400, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 73100992600, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 2130048, 4224, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3394523143, opp0 := 73100992600, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 6125407, 794691, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_620 : DagTree := DagTree.split p7_ent_618 80703976961 p7_ent_619

private noncomputable def p7_sub_621 : DagTree := DagTree.split p7_sub_617 80703967399 p7_sub_620

private noncomputable def p7_ent_622 : DagTree :=
  DagTree.entry 3260314112 4381508032 77452084225 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p7_ent_623 : DagTree :=
  DagTree.entry 3289645440 4345823297 77445730818 [(0, .toTable 0), (1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 3), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863168, opp0 := 73065300033, next0 := 146299425282, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863168, opp0 := 73065300033, next0 := 146299425282, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_624 : DagTree := DagTree.split p7_ent_622 80712398337 p7_ent_623

private noncomputable def p7_ent_625 : DagTree :=
  DagTree.entry 3289645444 4345823299 77445730824 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 3), (4, .toTable 0), (5, .toTable 3), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863172, opp0 := 73065300035, next0 := 146299425288, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863172, opp0 := 73065300035, next0 := 146299425288, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_626 : DagTree :=
  DagTree.entry 3289645460 4345823307 77445730848 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 3), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863188, opp0 := 73065300043, next0 := 146299425312, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863188, opp0 := 73065300043, next0 := 146299425312, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_627 : DagTree :=
  DagTree.entry 3289645452 4345823811 77445731344 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 3), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_628 : DagTree := DagTree.split p7_ent_626 80735376308 p7_ent_627

private noncomputable def p7_sub_629 : DagTree := DagTree.split p7_ent_625 80735376268 p7_sub_628

private noncomputable def p7_sub_630 : DagTree := DagTree.split p7_sub_624 80735376258 p7_sub_629

private noncomputable def p7_sub_631 : DagTree := DagTree.split p7_sub_621 80712388775 p7_sub_630

noncomputable def p7_chunk_632 : DagTree := p7_sub_631

noncomputable def p7_node_633 : DagTree := DagTree.split p7_chunk_614 80641047426 p7_chunk_632

private noncomputable def p7_ent_634 : DagTree :=
  DagTree.entry 3289645468 4345824835 77445732384 [(3, .toTable 3), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863196, opp0 := 73065301571, next0 := 146299426848, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863196, opp0 := 73065301571, next0 := 146299426848, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_635 : DagTree :=
  DagTree.entry 3289646476 4345823827 77445732384 [(3, .toTable 3), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864204, opp0 := 73065300563, next0 := 146299426848, footprint := 20, threats := ⟨50343936, 2130432, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864204, opp0 := 73065300563, next0 := 146299426848, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_636 : DagTree := DagTree.split p7_ent_634 80735377852 p7_ent_635

private noncomputable def p7_ent_637 : DagTree :=
  DagTree.entry 3289646484 4345823819 77445732384 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 3), (4, .toTable 3), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864212, opp0 := 73065300555, next0 := 146299426848, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864212, opp0 := 73065300555, next0 := 146299426848, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_638 : DagTree :=
  DagTree.entry 3289649536 4345823809 77445735426 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867264, opp0 := 73065300545, next0 := 146299429890, footprint := 18, threats := ⟨50331840, 2097282, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3423867264, opp0 := 73065300545, next0 := 146299429890, footprint := 109, threats := ⟨209380454403, 6158173, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_639 : DagTree := DagTree.split p7_ent_637 80735378868 p7_ent_638

private noncomputable def p7_sub_640 : DagTree := DagTree.split p7_sub_636 80735378860 p7_sub_639

private noncomputable def p7_ent_641 : DagTree :=
  DagTree.entry 3289645440 4347920448 77447827969 [(0, .toTable 3), (1, .toTable 3), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p7_ent_642 : DagTree :=
  DagTree.entry 3293839744 4347920449 77452022274 [(0, .toTable 0), (1, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 4347924545, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 4347924545, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 5), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067397185, next0 := 146305716738, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057472, opp0 := 73067397185, next0 := 146305716738, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_643 : DagTree := DagTree.split p7_ent_641 80737473409 p7_ent_642

private noncomputable def p7_ent_644 : DagTree :=
  DagTree.entry 3293839748 4347920451 77452022280 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057476, opp0 := 4347924547, next0 := 77586244104, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057476, opp0 := 4347924547, next0 := 77586244104, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057476, opp0 := 73067397187, next0 := 146305716744, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057476, opp0 := 73067397187, next0 := 146305716744, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_645 : DagTree :=
  DagTree.entry 3293839764 4347920459 77452022304 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057492, opp0 := 4347924555, next0 := 77586244128, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057492, opp0 := 4347924555, next0 := 77586244128, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057492, opp0 := 73067397195, next0 := 146305716768, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057492, opp0 := 73067397195, next0 := 146305716768, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_646 : DagTree :=
  DagTree.entry 3293839744 4347920960 77452022785 [(0, .toTable 2), (1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_sub_647 : DagTree := DagTree.split p7_ent_645 80745862068 p7_ent_646

private noncomputable def p7_sub_648 : DagTree := DagTree.split p7_ent_644 80745862028 p7_sub_647

private noncomputable def p7_sub_649 : DagTree := DagTree.split p7_sub_643 80745862018 p7_sub_648

private noncomputable def p7_sub_650 : DagTree := DagTree.split p7_sub_640 80735384962 p7_sub_649

noncomputable def p7_chunk_651 : DagTree := p7_sub_650

private noncomputable def p7_ent_652 : DagTree :=
  DagTree.entry 3293839756 4347920963 77452022800 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_653 : DagTree :=
  DagTree.entry 3293839772 4347921987 77452023840 [(4, .toTable 2), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 73067398723, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 73067398723, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_654 : DagTree := DagTree.split p7_ent_652 80745862556 p7_ent_653

private noncomputable def p7_ent_655 : DagTree :=
  DagTree.entry 3293840780 4347920979 77452023840 [(4, .toTable 2), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058508, opp0 := 73067397715, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2130432, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428058508, opp0 := 73067397715, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_656 : DagTree :=
  DagTree.entry 3293840788 4347920971 77452023840 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058516, opp0 := 4347925067, next0 := 77586245664, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428058516, opp0 := 4347925067, next0 := 77586245664, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058516, opp0 := 73067397707, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428058516, opp0 := 73067397707, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_657 : DagTree := DagTree.split p7_ent_655 80745864620 p7_ent_656

private noncomputable def p7_sub_658 : DagTree := DagTree.split p7_sub_654 80745863612 p7_sub_657

private noncomputable def p7_ent_659 : DagTree :=
  DagTree.entry 3293843840 4347920961 77452026882 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 4347921985, next0 := 77586245634, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 4347921985, next0 := 77586245634, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067397697, next0 := 146305721346, footprint := 18, threats := ⟨50331840, 2097282, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067397697, next0 := 146305721346, footprint := 109, threats := ⟨209380454403, 6158173, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_660 : DagTree :=
  DagTree.entry 3293843840 4347921984 77452027905 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 4347921985, next0 := 77586245634, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 4347921985, next0 := 77586245634, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067398720, next0 := 146305722369, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3428061568, opp0 := 73067398720, next0 := 146305722369, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_661 : DagTree := DagTree.split p7_ent_659 80745870722 p7_ent_660

private noncomputable def p7_ent_662 : DagTree :=
  DagTree.entry 3260314112 4515692992 77586269185 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_ent_663 : DagTree :=
  DagTree.entry 3289645442 4480041025 77579948548 [(0, .toTable 3), (1, .toTable 3), (2, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (3, .toTable 1), (4, .toTable 3), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p7_ent_664 : DagTree :=
  DagTree.entry 3289645452 4480041027 77579948560 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 3), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_665 : DagTree := DagTree.split p7_ent_663 80869593990 p7_ent_664

private noncomputable def p7_sub_666 : DagTree := DagTree.split p7_ent_662 80846583297 p7_sub_665

private noncomputable def p7_sub_667 : DagTree := DagTree.split p7_sub_661 80745871745 p7_sub_666

private noncomputable def p7_sub_668 : DagTree := DagTree.split p7_sub_658 80745864628 p7_sub_667

noncomputable def p7_chunk_669 : DagTree := p7_sub_668

noncomputable def p7_node_670 : DagTree := DagTree.split p7_chunk_651 80745862529 p7_chunk_669

noncomputable def p7_node_671 : DagTree := DagTree.split p7_node_633 80735376796 p7_node_670

private noncomputable def p7_ent_672 : DagTree :=
  DagTree.entry 3289645468 4480041539 77579949088 [(1, .toTable 2), (3, .toTable 3), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_ent_673 : DagTree :=
  DagTree.entry 3289645964 4480041043 77579949088 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p7_sub_674 : DagTree := DagTree.split p7_ent_672 80869594556 p7_ent_673

private noncomputable def p7_ent_675 : DagTree :=
  DagTree.entry 3289645972 4480041035 77579949088 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p7_ent_676 : DagTree :=
  DagTree.entry 3289649564 4480042563 77579954208 []

private noncomputable def p7_sub_677 : DagTree := DagTree.split p7_ent_675 80869595060 p7_ent_676

private noncomputable def p7_sub_678 : DagTree := DagTree.split p7_sub_674 80869595052 p7_sub_677

private noncomputable def p7_ent_679 : DagTree :=
  DagTree.entry 3289650572 4480041555 77579954208 []

private noncomputable def p7_ent_680 : DagTree :=
  DagTree.entry 3289645954 4482138177 77582046212 [(1, .toTable 3)]

private noncomputable def p7_sub_681 : DagTree := DagTree.split p7_ent_679 80869604780 p7_ent_680

private noncomputable def p7_ent_682 : DagTree :=
  DagTree.entry 3291742594 4480041029 77582045704 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 73199517765, next0 := 146305716744, footprint := 20, threats := ⟨50343936, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 73199517765, next0 := 146305716744, footprint := 107, threats := ⟨209380442307, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_683 : DagTree :=
  DagTree.entry 3291742594 4480041537 77582046212 [(6, .toTable 3)]

private noncomputable def p7_ent_684 : DagTree :=
  DagTree.entry 3291743636 4480041547 77582047264 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295937940, opp0 := 73199518283, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3295937940, opp0 := 73199518283, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_685 : DagTree := DagTree.split p7_ent_683 80873788806 p7_ent_684

private noncomputable def p7_sub_686 : DagTree := DagTree.split p7_ent_682 80873788298 p7_sub_685

private noncomputable def p7_sub_687 : DagTree := DagTree.split p7_sub_681 80871692166 p7_sub_686

private noncomputable def p7_sub_688 : DagTree := DagTree.split p7_sub_678 80869603772 p7_sub_687

noncomputable def p7_chunk_689 : DagTree := p7_sub_688

private noncomputable def p7_ent_690 : DagTree :=
  DagTree.entry 3293839744 4482138176 77586240001 [(0, .toMirror 5), (1, .toTable 2), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 1), (5, .toMirror 5), (6, .toMirror 5)]

private noncomputable def p7_ent_691 : DagTree :=
  DagTree.entry 3293839756 4482138179 77586240016 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_692 : DagTree := DagTree.split p7_ent_690 80880079745 p7_ent_691

private noncomputable def p7_ent_693 : DagTree :=
  DagTree.entry 3293839772 4482138691 77586240544 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_ent_694 : DagTree :=
  DagTree.entry 3293840268 4482138195 77586240544 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_695 : DagTree := DagTree.split p7_ent_693 80880080316 p7_ent_694

private noncomputable def p7_sub_696 : DagTree := DagTree.split p7_sub_692 80880079772 p7_sub_695

private noncomputable def p7_ent_697 : DagTree :=
  DagTree.entry 3293840276 4482138187 77586240544 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_ent_698 : DagTree :=
  DagTree.entry 3293840258 4482139201 77586241540 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_699 : DagTree := DagTree.split p7_ent_697 80880080820 p7_ent_698

private noncomputable def p7_ent_700 : DagTree :=
  DagTree.entry 3293843840 4482138688 77586244609 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toMirror 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p7_ent_701 : DagTree :=
  DagTree.entry 3293843868 4482139715 77586245664 []

private noncomputable def p7_ent_702 : DagTree :=
  DagTree.entry 3293844876 4482138707 77586245664 []

private noncomputable def p7_sub_703 : DagTree := DagTree.split p7_ent_701 80880089532 p7_ent_702

private noncomputable def p7_sub_704 : DagTree := DagTree.split p7_ent_700 80880088449 p7_sub_703

private noncomputable def p7_sub_705 : DagTree := DagTree.split p7_sub_699 80880081798 p7_sub_704

private noncomputable def p7_sub_706 : DagTree := DagTree.split p7_sub_696 80880080812 p7_sub_705

noncomputable def p7_chunk_707 : DagTree := p7_sub_706

noncomputable def p7_node_708 : DagTree := DagTree.split p7_chunk_689 80873790900 p7_chunk_707

private noncomputable def p7_ent_709 : DagTree :=
  DagTree.entry 3356758656 4412932416 77579953153 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 4412932417, next0 := 77579954178, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356759680, opp0 := 4412932417, next0 := 77579954178, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 4412933440, next0 := 77579954178, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 4412933440, next0 := 77579954178, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 4681367872, next0 := 77848388610, footprint := 66, threats := ⟨206158430400, 138, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 4681367872, next0 := 77848388610, footprint := 61, threats := ⟨3272355843, 8255317, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 73132409152, next0 := 146299429890, footprint := 18, threats := ⟨50331840, 2130570, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3356758657, opp0 := 73132409152, next0 := 146299429890, footprint := 109, threats := ⟨209380454403, 6124885, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_710 : DagTree :=
  DagTree.entry 3356758400 4415029312 77582049793 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 4415029313, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952704, opp0 := 4415029313, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4419223616, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4419223616, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4683464768, next0 := 77850485250, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 4683464768, next0 := 77850485250, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 73134506048, next0 := 146301526530, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356758401, opp0 := 73134506048, next0 := 146301526530, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_711 : DagTree := DagTree.split p7_ent_709 80936711809 p7_ent_710

private noncomputable def p7_ent_712 : DagTree :=
  DagTree.entry 3356758657 4415029568 77582050306 [(0, .toTable 3), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952961, opp0 := 4415030592, next0 := 77586245634, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952961, opp0 := 4415030592, next0 := 77586245634, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952961, opp0 := 4683465024, next0 := 77854680066, footprint := 66, threats := ⟨206158430400, 138, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3360952961, opp0 := 4683465024, next0 := 77854680066, footprint := 61, threats := ⟨3272355843, 8255317, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p7_ent_713 : DagTree :=
  DagTree.entry 3356758659 4415037760 77582058500 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p7_sub_714 : DagTree := DagTree.split p7_ent_712 80938808963 p7_ent_713

private noncomputable def p7_sub_715 : DagTree := DagTree.split p7_sub_711 80938808193 p7_sub_714

private noncomputable def p7_ent_716 : DagTree :=
  DagTree.entry 3356758667 4415037764 77582058512 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p7_ent_717 : DagTree :=
  DagTree.entry 3356758670 4415037761 77582058512 [(0, .toTable 1)]

private noncomputable def p7_sub_718 : DagTree := DagTree.split p7_ent_716 80938817179 p7_ent_717

private noncomputable def p7_ent_719 : DagTree :=
  DagTree.entry 3356758912 4415037504 77582058497 [(1, .toTable 2)]

private noncomputable def p7_ent_720 : DagTree :=
  DagTree.entry 3356758663 4415038784 77582059528 [(0, .toTable 0)]

private noncomputable def p7_ent_721 : DagTree :=
  DagTree.entry 3356758679 4415038792 77582059552 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952983, opp0 := 4415055176, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952983, opp0 := 4415055176, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4419233096, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4419233096, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4683474248, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4683474248, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 73134515528, next0 := 146301552672, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4195336⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 73134515528, next0 := 146301552672, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2195984⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_722 : DagTree := DagTree.split p7_ent_720 80938818191 p7_ent_721

private noncomputable def p7_sub_723 : DagTree := DagTree.split p7_ent_719 80938817409 p7_sub_722

private noncomputable def p7_sub_724 : DagTree := DagTree.split p7_sub_718 80938817182 p7_sub_723

private noncomputable def p7_sub_725 : DagTree := DagTree.split p7_sub_715 80938817159 p7_sub_724

noncomputable def p7_chunk_726 : DagTree := p7_sub_725

private noncomputable def p7_ent_727 : DagTree :=
  DagTree.entry 3356758683 4415038788 77582059552 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952987, opp0 := 4415055172, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952987, opp0 := 4415055172, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4419233092, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4419233092, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4683474244, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4683474244, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 73134515524, next0 := 146301552672, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 73134515524, next0 := 146301552672, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_728 : DagTree :=
  DagTree.entry 3356759691 4415037780 77582059552 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360953995, opp0 := 4415054164, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360953995, opp0 := 4415054164, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 4419232084, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 4419232084, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 4683473236, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 4683473236, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 73134514516, next0 := 146301552672, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356776075, opp0 := 73134514516, next0 := 146301552672, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_729 : DagTree := DagTree.split p7_ent_727 80938818235 p7_ent_728

private noncomputable def p7_ent_730 : DagTree :=
  DagTree.entry 3356759694 4415037777 77582059552 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360953998, opp0 := 4415054161, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360953998, opp0 := 4415054161, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4419232081, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4419232081, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4683473233, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 4683473233, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 73134514513, next0 := 146301552672, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356776078, opp0 := 73134514513, next0 := 146301552672, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_731 : DagTree :=
  DagTree.entry 3356759702 4415037769 77582059552 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954006, opp0 := 4415054153, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360954006, opp0 := 4415054153, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4419232073, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4419232073, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4683473225, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 4683473225, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 73134514505, next0 := 146301552672, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356776086, opp0 := 73134514505, next0 := 146301552672, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_732 : DagTree := DagTree.split p7_ent_730 80938819246 p7_ent_731

private noncomputable def p7_sub_733 : DagTree := DagTree.split p7_sub_729 80938819243 p7_sub_732

private noncomputable def p7_ent_734 : DagTree :=
  DagTree.entry 3356767104 4415030337 77582059522 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360961408, opp0 := 4415046721, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360961408, opp0 := 4415046721, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4419224641, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4419224641, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4683465793, next0 := 77850511362, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4683465793, next0 := 77850511362, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 73134507073, next0 := 146301552642, footprint := 24, threats := ⟨51118080, 2129920, 262144, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 73134507073, next0 := 146301552642, footprint := 103, threats := ⟨209379668163, 6125535, 536771, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_735 : DagTree :=
  DagTree.entry 3356767108 4415030339 77582059528 []

private noncomputable def p7_sub_736 : DagTree := DagTree.split p7_ent_734 80938826626 p7_ent_735

private noncomputable def p7_ent_737 : DagTree :=
  DagTree.entry 3356774784 4415037504 77582074369 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 4415037505, next0 := 77586268674, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969088, opp0 := 4415037505, next0 := 77586268674, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4419231808, next0 := 77586268674, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4419231808, next0 := 77586268674, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4683472960, next0 := 77850509826, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 4683472960, next0 := 77850509826, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 73134514240, next0 := 146301551106, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356774785, opp0 := 73134514240, next0 := 146301551106, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_738 : DagTree :=
  DagTree.entry 3356775296 4415038528 77582075905 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969600, opp0 := 4415038529, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969600, opp0 := 4415038529, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 4419232832, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 4419232832, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 4683473984, next0 := 77850511362, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 4683473984, next0 := 77850511362, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 73134515264, next0 := 146301552642, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356775297, opp0 := 73134515264, next0 := 146301552642, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_739 : DagTree :=
  DagTree.entry 3356774787 4415070784 77582107652 [(0, .toTable 0)]

private noncomputable def p7_sub_740 : DagTree := DagTree.split p7_ent_738 80938851201 p7_ent_739

private noncomputable def p7_sub_741 : DagTree := DagTree.split p7_ent_737 80938849153 p7_sub_740

private noncomputable def p7_sub_742 : DagTree := DagTree.split p7_sub_736 80938826636 p7_sub_741

private noncomputable def p7_sub_743 : DagTree := DagTree.split p7_sub_733 80938819254 p7_sub_742

noncomputable def p7_chunk_744 : DagTree := p7_sub_743

noncomputable def p7_node_745 : DagTree := DagTree.split p7_chunk_726 80938818231 p7_chunk_744

noncomputable def p7_node_746 : DagTree := DagTree.split p7_node_708 80880090540 p7_node_745

noncomputable def p7_node_747 : DagTree := DagTree.split p7_node_671 80869594012 p7_node_746

private noncomputable def p7_ent_748 : DagTree :=
  DagTree.entry 3356774795 4415070788 77582107664 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p7_ent_749 : DagTree :=
  DagTree.entry 3356774811 4415071812 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 73134548548, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 73134548548, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_750 : DagTree := DagTree.split p7_ent_748 80938882459 p7_ent_749

private noncomputable def p7_ent_751 : DagTree :=
  DagTree.entry 3356775297 4415071296 77582108674 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969601, opp0 := 4415136832, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969601, opp0 := 4415136832, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 4419265600, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 4419265600, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 4683506752, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 4683506752, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 73134548032, next0 := 146301650946, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356840833, opp0 := 73134548032, next0 := 146301650946, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_752 : DagTree :=
  DagTree.entry 3356775322 4415071301 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 4415136837, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969626, opp0 := 4415136837, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4419265605, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4419265605, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4683506757, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 4683506757, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 73134548037, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2129920, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356840858, opp0 := 73134548037, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125535, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_753 : DagTree := DagTree.split p7_ent_751 80938883971 p7_ent_752

private noncomputable def p7_sub_754 : DagTree := DagTree.split p7_sub_750 80938883515 p7_sub_753

private noncomputable def p7_ent_755 : DagTree :=
  DagTree.entry 3356775819 4415070804 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 4415136340, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970123, opp0 := 4415136340, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4419265108, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4419265108, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4683506260, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 4683506260, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 73134547540, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356841355, opp0 := 73134547540, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_756 : DagTree :=
  DagTree.entry 3356774811 4415136324 77582173216 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969115, opp0 := 4415137348, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73134613060, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73134613060, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_757 : DagTree := DagTree.split p7_ent_755 80938884523 p7_ent_756

private noncomputable def p7_ent_758 : DagTree :=
  DagTree.entry 3356758659 4419223872 77586244612 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759683, opp0 := 4419223876, next0 := 77586245640, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356759683, opp0 := 4419223876, next0 := 77586245640, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 4419224896, next0 := 77586245640, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 4419224896, next0 := 77586245640, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 4687659328, next0 := 77854680072, footprint := 66, threats := ⟨206158430400, 136, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 4687659328, next0 := 77854680072, footprint := 61, threats := ⟨3272355843, 8255319, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 73138700608, next0 := 146305721352, footprint := 18, threats := ⟨50331840, 2130568, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3356758663, opp0 := 73138700608, next0 := 146305721352, footprint := 109, threats := ⟨209380454403, 6124887, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_759 : DagTree :=
  DagTree.entry 3356758663 4419232064 77586252808 [(0, .toTable 0)]

private noncomputable def p7_sub_760 : DagTree := DagTree.split p7_ent_758 80943003271 p7_ent_759

private noncomputable def p7_sub_761 : DagTree := DagTree.split p7_sub_757 80938948027 p7_sub_760

private noncomputable def p7_sub_762 : DagTree := DagTree.split p7_sub_754 80938884026 p7_sub_761

noncomputable def p7_chunk_763 : DagTree := p7_sub_762

private noncomputable def p7_ent_764 : DagTree :=
  DagTree.entry 3356758679 4419232072 77586252832 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4419233096, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4419233096, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4419248456, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4419248456, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4687667528, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4687667528, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 73138708808, next0 := 146305730592, footprint := 20, threats := ⟨50343936, 2129920, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 73138708808, next0 := 146305730592, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_765 : DagTree :=
  DagTree.entry 3356758683 4419232068 77586252832 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4419233092, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4419233092, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4419248452, next0 := 77586270240, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4419248452, next0 := 77586270240, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4687667524, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4687667524, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 73138708804, next0 := 146305730592, footprint := 20, threats := ⟨50343936, 2129920, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 73138708804, next0 := 146305730592, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_766 : DagTree := DagTree.split p7_ent_764 80943011511 p7_ent_765

private noncomputable def p7_ent_767 : DagTree :=
  DagTree.entry 3356767104 4419224640 77586253825 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4419224641, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356783488, opp0 := 4419224641, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 4419241024, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 4419241024, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 4687660096, next0 := 77854689282, footprint := 68, threats := ⟨206158442496, 1024, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 4687660096, next0 := 77854689282, footprint := 59, threats := ⟨3272343747, 8254431, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 73138701376, next0 := 146305730562, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3356767105, opp0 := 73138701376, next0 := 146305730562, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_768 : DagTree :=
  DagTree.entry 3356774811 4419265092 77586301984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4419266116, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4419330628, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73138741828, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73138741828, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_769 : DagTree := DagTree.split p7_ent_767 80943020929 p7_ent_768

private noncomputable def p7_sub_770 : DagTree := DagTree.split p7_sub_766 80943011515 p7_sub_769

private noncomputable def p7_ent_771 : DagTree :=
  DagTree.entry 3360952961 4415029570 77586244612 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360953985, opp0 := 4415029574, next0 := 77586245640, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360953985, opp0 := 4415029574, next0 := 77586245640, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 4415030594, next0 := 77586245640, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 4415030594, next0 := 77586245640, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 4683465026, next0 := 77854680072, footprint := 66, threats := ⟨206158430400, 138, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 4683465026, next0 := 77854680072, footprint := 61, threats := ⟨3272355843, 8255317, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 73134506306, next0 := 146305721352, footprint := 18, threats := ⟨50331840, 2130570, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 3360952965, opp0 := 73134506306, next0 := 146305721352, footprint := 109, threats := ⟨209380454403, 6124885, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_772 : DagTree :=
  DagTree.entry 3390313088 4381483328 77582058497 [(0, .toTable 3), (1, .toTable 3), (3, .toTable 1), (4, .toTable 2), (5, .toTable 3), (6, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p7_sub_773 : DagTree := DagTree.split p7_ent_771 80947197573 p7_ent_772

private noncomputable def p7_ent_774 : DagTree :=
  DagTree.entry 3390321152 4381475264 77582058497 [(0, .toTable 2), (1, .toMirror 5), (3, .toTable 4), (4, .toTable 2), (6, .toTable 2)]

private noncomputable def p7_ent_775 : DagTree :=
  DagTree.entry 3390337536 4381475265 77582074882 [(2, .toTable 3)]

private noncomputable def p7_ent_776 : DagTree :=
  DagTree.entry 3390328834 4381515777 77582106692 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (2, .toTable 0), (3, .toTable 1), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p7_sub_777 : DagTree := DagTree.split p7_ent_775 80972412418 p7_ent_776

private noncomputable def p7_sub_778 : DagTree := DagTree.split p7_ent_774 80972379649 p7_sub_777

private noncomputable def p7_sub_779 : DagTree := DagTree.split p7_sub_773 80972371585 p7_sub_778

private noncomputable def p7_sub_780 : DagTree := DagTree.split p7_sub_770 80943076795 p7_sub_779

noncomputable def p7_chunk_781 : DagTree := p7_sub_780

noncomputable def p7_node_782 : DagTree := DagTree.split p7_chunk_763 80943011471 p7_chunk_781

private noncomputable def p7_ent_783 : DagTree :=
  DagTree.entry 3390328842 4381515781 77582106704 [(0, .toTable 1), (1, .toExpr 6 (C4Expr.staticThreat (.steady 98))), (2, .toTable 0), (3, .toTable 1), (4, .toTable 1), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p7_ent_784 : DagTree :=
  DagTree.entry 3390328906 4381515797 77582106784 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523210, opp0 := 4381581333, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523210, opp0 := 4381581333, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4385710101, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4385710101, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4649951253, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4649951253, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 73100992533, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2130560, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 73100992533, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 6124895, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_785 : DagTree := DagTree.split p7_ent_783 80972435546 p7_ent_784

private noncomputable def p7_ent_786 : DagTree :=
  DagTree.entry 3390329162 4381515925 77582107168 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523466, opp0 := 4381581461, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523466, opp0 := 4381581461, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 4385710229, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 4385710229, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 4649951381, next0 := 77850608160, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 4649951381, next0 := 77850608160, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 73100992661, next0 := 146301649440, footprint := 24, threats := ⟨51118080, 2130560, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394698, opp0 := 73100992661, next0 := 146301649440, footprint := 103, threats := ⟨209379668163, 6124895, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_787 : DagTree :=
  DagTree.entry 3390329216 4381515841 77582107138 [(1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523520, opp0 := 4381581377, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523520, opp0 := 4381581377, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4385710145, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4385710145, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4649951297, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4649951297, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 98)))]

private noncomputable def p7_sub_788 : DagTree := DagTree.split p7_ent_786 80972436330 p7_ent_787

private noncomputable def p7_sub_789 : DagTree := DagTree.split p7_sub_785 80972435690 p7_sub_788

private noncomputable def p7_ent_790 : DagTree :=
  DagTree.entry 3390329218 4381516353 77582107652 [(0, .toTable 0)]

private noncomputable def p7_ent_791 : DagTree :=
  DagTree.entry 3390329226 4381516357 77582107664 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 1 (C4Expr.staticThreat (.steady 96)))]

private noncomputable def p7_sub_792 : DagTree := DagTree.split p7_ent_790 80972436870 p7_ent_791

private noncomputable def p7_ent_793 : DagTree :=
  DagTree.entry 3390329242 4381517381 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 4381582917, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 4381582917, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4385711685, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4385711685, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4649952837, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4649952837, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 73100994117, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 73100994117, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_794 : DagTree :=
  DagTree.entry 3390330186 4381516437 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524490, opp0 := 4381581973, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524490, opp0 := 4381581973, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 4385710741, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 4385710741, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 4649951893, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 4649951893, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 73100993173, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130560, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395722, opp0 := 73100993173, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6124895, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_795 : DagTree :=
  DagTree.entry 3390330250 4381516373 77582108704 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524554, opp0 := 4381581909, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524554, opp0 := 4381581909, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 4385710677, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 4385710677, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 4649951829, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 4649951829, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 73100993109, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395786, opp0 := 73100993109, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_796 : DagTree := DagTree.split p7_ent_794 80972438890 p7_ent_795

private noncomputable def p7_sub_797 : DagTree := DagTree.split p7_ent_793 80972437946 p7_sub_796

private noncomputable def p7_sub_798 : DagTree := DagTree.split p7_sub_792 80972436890 p7_sub_797

private noncomputable def p7_sub_799 : DagTree := DagTree.split p7_sub_789 80972436354 p7_sub_798

noncomputable def p7_chunk_800 : DagTree := p7_sub_799

private noncomputable def p7_ent_801 : DagTree :=
  DagTree.entry 3390328838 4381581313 77582172232 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523142, opp0 := 4381581377, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523142, opp0 := 4381581377, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4385775617, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4385775617, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73101058049, next0 := 146301649032, footprint := 24, threats := ⟨51118080, 2130048, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73101058049, next0 := 146301649032, footprint := 103, threats := ⟨209379668163, 6125407, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_802 : DagTree :=
  DagTree.entry 3390328854 4381581321 77582172256 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523158, opp0 := 4381581385, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523158, opp0 := 4381581385, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4385775625, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4385775625, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4650016777, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4650016777, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 73101058057, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2130048, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 73101058057, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 6125407, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_803 : DagTree := DagTree.split p7_ent_801 80972501070 p7_ent_802

private noncomputable def p7_ent_804 : DagTree :=
  DagTree.entry 3390328858 4381581317 77582172256 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523162, opp0 := 4381581381, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523162, opp0 := 4381581381, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4385775621, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4385775621, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4650016773, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4650016773, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73101058053, next0 := 146301649056, footprint := 24, threats := ⟨51118080, 2130560, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73101058053, next0 := 146301649056, footprint := 103, threats := ⟨209379668163, 6124895, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_805 : DagTree :=
  DagTree.entry 3390329242 4381581893 77582173216 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 4381582917, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 4381582917, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4385776197, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4385776197, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4650017349, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4650017349, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73101058629, next0 := 146301650976, footprint := 24, threats := ⟨51118080, 2130432, 262208, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73101058629, next0 := 146301650976, footprint := 103, threats := ⟨209379668163, 6125023, 536707, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_806 : DagTree := DagTree.split p7_ent_804 80972501114 p7_ent_805

private noncomputable def p7_sub_807 : DagTree := DagTree.split p7_sub_803 80972501110 p7_sub_806

private noncomputable def p7_ent_808 : DagTree :=
  DagTree.entry 3390314112 4385677632 77586253825 [(0, .toTable 2), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 72109790848, opp0 := 4654113088, next0 := 146574166017, footprint := 5, threats := ⟨12291, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 72109790848, opp0 := 4654113088, next0 := 146574166017, footprint := 122, threats := ⟨209430773952, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658749568, opp0 := 73105154368, next0 := 146574166017, footprint := 5, threats := ⟨12291, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 3658749568, opp0 := 73105154368, next0 := 146574166017, footprint := 122, threats := ⟨209430773952, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_809 : DagTree :=
  DagTree.entry 3390330496 4385677633 77586270210 [(2, .toTable 0)]

private noncomputable def p7_sub_810 : DagTree := DagTree.split p7_ent_808 80976567937 p7_ent_809

private noncomputable def p7_ent_811 : DagTree :=
  DagTree.entry 3390328898 4385710081 77586301060 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4385775617, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4385775617, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73105186817, next0 := 146305777800, footprint := 20, threats := ⟨50343936, 2130048, 4225, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73105186817, next0 := 146305777800, footprint := 107, threats := ⟨209380442307, 6125407, 794690, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_812 : DagTree :=
  DagTree.entry 3390328906 4385710085 77586301072 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4385710101, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4385710101, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4385775621, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4385775621, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4654145541, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 0, 528513, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4654145541, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73105186821, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 2130560, 4225, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73105186821, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 6124895, 794690, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_813 : DagTree :=
  DagTree.entry 3390328902 4385710209 77586301192 [(1, .toTable 0)]

private noncomputable def p7_sub_814 : DagTree := DagTree.split p7_ent_812 80976629978 p7_ent_813

private noncomputable def p7_sub_815 : DagTree := DagTree.split p7_ent_811 80976629958 p7_sub_814

private noncomputable def p7_sub_816 : DagTree := DagTree.split p7_sub_810 80976600706 p7_sub_815

private noncomputable def p7_sub_817 : DagTree := DagTree.split p7_sub_807 80972502458 p7_sub_816

noncomputable def p7_chunk_818 : DagTree := p7_sub_817

noncomputable def p7_node_819 : DagTree := DagTree.split p7_chunk_800 80972438954 p7_chunk_818

noncomputable def p7_node_820 : DagTree := DagTree.split p7_node_782 80972435526 p7_node_819

private noncomputable def p7_ent_821 : DagTree :=
  DagTree.entry 3390328922 4385710213 77586301216 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 4385710469, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 4385710469, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4385775749, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4385775749, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4654145669, next0 := 77854736928, footprint := 68, threats := ⟨206158442496, 0, 528513, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4654145669, next0 := 77854736928, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 73105186949, next0 := 146305778208, footprint := 20, threats := ⟨50343936, 2130560, 4225, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 73105186949, next0 := 146305778208, footprint := 107, threats := ⟨209380442307, 6124895, 794690, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_822 : DagTree :=
  DagTree.entry 3390328910 4385710465 77586301456 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 4385710481, next0 := 77586367008, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 4385710481, next0 := 77586367008, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_823 : DagTree := DagTree.split p7_ent_821 80976630138 p7_ent_822

private noncomputable def p7_ent_824 : DagTree :=
  DagTree.entry 3390329216 4385710144 77586301441 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4385710145, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4385710145, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4385775680, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4385775680, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4654145600, next0 := 77854736898, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4654145600, next0 := 77854736898, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 73105186880, next0 := 146305778178, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 73105186880, next0 := 146305778178, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_825 : DagTree :=
  DagTree.entry 3390329217 4385710656 77586301954 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 4385711680, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 4385711680, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4385776192, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4385776192, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4654146112, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4654146112, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 73105187392, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 73105187392, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_826 : DagTree := DagTree.split p7_ent_824 80976630657 p7_ent_825

private noncomputable def p7_sub_827 : DagTree := DagTree.split p7_sub_823 80976630366 p7_sub_826

private noncomputable def p7_ent_828 : DagTree :=
  DagTree.entry 3390329242 4385710661 77586301984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4385711685, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4385711685, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4385776197, next0 := 77586368544, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4385776197, next0 := 77586368544, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4654146117, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4654146117, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73105187397, next0 := 146305779744, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73105187397, next0 := 146305779744, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_829 : DagTree :=
  DagTree.entry 3390330498 4385710401 77586302980 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396034, opp0 := 4385710405, next0 := 77586368520, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396034, opp0 := 4385710405, next0 := 77586368520, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 4385775937, next0 := 77586368520, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 4385775937, next0 := 77586368520, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 4654145857, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 4654145857, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 73105187137, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 2129920, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390330502, opp0 := 73105187137, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_830 : DagTree := DagTree.split p7_ent_828 80976631226 p7_ent_829

private noncomputable def p7_ent_831 : DagTree :=
  DagTree.entry 3390337280 4385702080 77586301441 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390402816, opp0 := 4385702081, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390402816, opp0 := 4385702081, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4385767616, next0 := 77586366978, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4385767616, next0 := 77586366978, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4654137536, next0 := 77854736898, footprint := 68, threats := ⟨206158442496, 2, 528512, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4654137536, next0 := 77854736898, footprint := 59, threats := ⟨3272343747, 8255453, 270403, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 73105178816, next0 := 146305778178, footprint := 20, threats := ⟨50343936, 2130562, 4224, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 73105178816, next0 := 146305778178, footprint := 107, threats := ⟨209380442307, 6124893, 794691, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_832 : DagTree :=
  DagTree.entry 3390337281 4385702592 77586301954 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390402817, opp0 := 4385703616, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390402817, opp0 := 4385703616, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4385768128, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4385768128, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4654138048, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2, 528512, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4654138048, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255453, 270403, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 73105179328, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 2130562, 4224, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 73105179328, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 6124893, 794691, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_833 : DagTree :=
  DagTree.entry 3394507392 4381483329 77586252802 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523776, opp0 := 4381484353, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523776, opp0 := 4381484353, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394508416, opp0 := 4649918785, next0 := 77854689282, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394508416, opp0 := 4649918785, next0 := 77854689282, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p7_sub_834 : DagTree := DagTree.split p7_ent_832 80976639235 p7_ent_833

private noncomputable def p7_sub_835 : DagTree := DagTree.split p7_ent_831 80976638721 p7_sub_834

private noncomputable def p7_sub_836 : DagTree := DagTree.split p7_sub_830 80976633478 p7_sub_835

private noncomputable def p7_sub_837 : DagTree := DagTree.split p7_sub_827 80976631171 p7_sub_836

noncomputable def p7_chunk_838 : DagTree := p7_sub_837

private noncomputable def p7_ent_839 : DagTree :=
  DagTree.entry 3394507392 4381484352 77586253825 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523776, opp0 := 4381484353, next0 := 77586270210, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523776, opp0 := 4381484353, next0 := 77586270210, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507393, opp0 := 4649919808, next0 := 77854689282, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394507393, opp0 := 4649919808, next0 := 77854689282, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507393, opp0 := 73100961088, next0 := 146305730562, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3394507393, opp0 := 73100961088, next0 := 146305730562, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_840 : DagTree :=
  DagTree.entry 3394531840 4381508033 77586301954 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394597376, opp0 := 4381509057, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394597376, opp0 := 4381509057, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4381573569, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4381573569, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4649943489, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4649943489, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255453, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p7_sub_841 : DagTree := DagTree.split p7_ent_839 80980761217 p7_ent_840

private noncomputable def p7_ent_842 : DagTree :=
  DagTree.entry 3423863168 4352114752 77586240001 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867264, opp0 := 4352114753, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867264, opp0 := 4352114753, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 4352118848, next0 := 77586244098, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 4352118848, next0 := 77586244098, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 4620550208, next0 := 77854675458, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 4620550208, next0 := 77854675458, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 73071591488, next0 := 146305716738, footprint := 20, threats := ⟨50343936, 2130440, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423863169, opp0 := 73071591488, next0 := 146305716738, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_843 : DagTree :=
  DagTree.entry 3256111239 4784136264 77850509584 []

private noncomputable def p7_sub_844 : DagTree := DagTree.split p7_ent_842 81010103169 p7_ent_843

private noncomputable def p7_sub_845 : DagTree := DagTree.split p7_sub_841 80980833794 p7_sub_844

private noncomputable def p7_ent_846 : DagTree :=
  DagTree.entry 3289645468 4748476483 77848384032 [(1, .toTable 1), (3, .toTable 3), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11879580060, opp0 := 73467953219, next0 := 155157795360, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11879580060, opp0 := 73467953219, next0 := 155157795360, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_847 : DagTree :=
  DagTree.entry 3289646492 4748476995 77848385568 [(3, .toTable 3), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11879581084, opp0 := 73467953731, next0 := 155157796896, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11879581084, opp0 := 73467953731, next0 := 155157796896, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_848 : DagTree := DagTree.split p7_ent_846 81138029500 p7_ent_847

private noncomputable def p7_ent_849 : DagTree :=
  DagTree.entry 3291742594 4748476481 77850481156 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 73467953217, next0 := 146574152196, footprint := 5, threats := ⟨12291, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 73467953217, next0 := 146574152196, footprint := 122, threats := ⟨209430773952, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_850 : DagTree :=
  DagTree.entry 3293839772 4750573635 77854675488 [(1, .toTable 1), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883774364, opp0 := 73470050371, next0 := 155164086816, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11883774364, opp0 := 73470050371, next0 := 155164086816, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_851 : DagTree :=
  DagTree.entry 3293840256 4750573632 77854675969 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_852 : DagTree := DagTree.split p7_ent_850 81148515260 p7_ent_851

private noncomputable def p7_sub_853 : DagTree := DagTree.split p7_ent_849 81142223750 p7_sub_852

private noncomputable def p7_sub_854 : DagTree := DagTree.split p7_sub_848 81138032060 p7_sub_853

private noncomputable def p7_sub_855 : DagTree := DagTree.split p7_sub_845 81106620823 p7_sub_854

noncomputable def p7_chunk_856 : DagTree := p7_sub_855

noncomputable def p7_node_857 : DagTree := DagTree.split p7_chunk_838 80980760194 p7_chunk_856

private noncomputable def p7_ent_858 : DagTree :=
  DagTree.entry 3293840796 4750574147 77854677024 [(5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883775388, opp0 := 73470050883, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11883775388, opp0 := 73470050883, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_859 : DagTree :=
  DagTree.entry 3356758663 4683473216 77850493960 [(0, .toTable 0)]

private noncomputable def p7_sub_860 : DagTree := DagTree.split p7_ent_858 81148517820 p7_ent_859

private noncomputable def p7_ent_861 : DagTree :=
  DagTree.entry 3356758679 4683473224 77850493984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4683474248, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775063, opp0 := 4683474248, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4683489608, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1065216, 786432, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4683489608, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7190239, 12483, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4687667528, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 4687667528, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 73402949960, next0 := 146569971744, footprint := 12, threats := ⟨798720, 16704, 266240, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3356759703, opp0 := 73402949960, next0 := 146569971744, footprint := 115, threats := ⟨209429987523, 8238751, 532675, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_862 : DagTree :=
  DagTree.entry 3356758683 4683473220 77850493984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4683474244, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775067, opp0 := 4683474244, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4683489604, next0 := 77850511392, footprint := 72, threats := ⟨206159216640, 1065220, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4683489604, next0 := 77850511392, footprint := 55, threats := ⟨3271569603, 7190235, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4687667524, next0 := 77854689312, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 4687667524, next0 := 77854689312, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 73402949956, next0 := 146569971744, footprint := 12, threats := ⟨798720, 16708, 266240, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3356759707, opp0 := 73402949956, next0 := 146569971744, footprint := 115, threats := ⟨209429987523, 8238747, 532675, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_863 : DagTree := DagTree.split p7_ent_861 81207252663 p7_ent_862

private noncomputable def p7_sub_864 : DagTree := DagTree.split p7_sub_860 81207252623 p7_sub_863

private noncomputable def p7_ent_865 : DagTree :=
  DagTree.entry 3356774811 4683506244 77850543136 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840347, opp0 := 4683507268, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4683571780, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 4687700548, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73402982980, next0 := 146570020896, footprint := 12, threats := ⟨798720, 16448, 266240, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3356775835, opp0 := 73402982980, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 8239007, 532675, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_866 : DagTree :=
  DagTree.entry 3390329472 4649918784 77850510337 [(2, .toTable 3)]

private noncomputable def p7_sub_867 : DagTree := DagTree.split p7_ent_865 81207317947 p7_ent_866

private noncomputable def p7_ent_868 : DagTree :=
  DagTree.entry 3390337536 4649910720 77850510337 [(2, .toTable 3)]

private noncomputable def p7_ent_869 : DagTree :=
  DagTree.entry 3390328838 4649951233 77850542152 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394374, opp0 := 4649951297, next0 := 77850607752, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394374, opp0 := 4649951297, next0 := 77850607752, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73369427969, next0 := 146570018952, footprint := 12, threats := ⟨798720, 16384, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73369427969, next0 := 146570018952, footprint := 115, threats := ⟨209429987523, 8239071, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_870 : DagTree :=
  DagTree.entry 3390328854 4649951241 77850542176 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394390, opp0 := 4649951305, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394390, opp0 := 4649951305, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4650016777, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4650016777, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4654145545, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 4654145545, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 73369427977, next0 := 146570018976, footprint := 12, threats := ⟨798720, 16384, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390328918, opp0 := 73369427977, next0 := 146570018976, footprint := 115, threats := ⟨209429987523, 8239071, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_871 : DagTree := DagTree.split p7_ent_869 81240870990 p7_ent_870

private noncomputable def p7_sub_872 : DagTree := DagTree.split p7_ent_868 81240847873 p7_sub_871

private noncomputable def p7_sub_873 : DagTree := DagTree.split p7_sub_867 81240839809 p7_sub_872

private noncomputable def p7_sub_874 : DagTree := DagTree.split p7_sub_864 81207252667 p7_sub_873

noncomputable def p7_chunk_875 : DagTree := p7_sub_874

private noncomputable def p7_ent_876 : DagTree :=
  DagTree.entry 3390328898 4649951233 77850542212 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4650016769, next0 := 77850607752, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 4654145537, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73369427969, next0 := 146570018952, footprint := 12, threats := ⟨798720, 16384, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390328902, opp0 := 73369427969, next0 := 146570018952, footprint := 115, threats := ⟨209429987523, 8239071, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_877 : DagTree :=
  DagTree.entry 3390328906 4649951237 77850542224 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4649951253, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394442, opp0 := 4649951253, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4650016773, next0 := 77850607776, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4650016773, next0 := 77850607776, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4654145541, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 0, 528513, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 4654145541, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73369427973, next0 := 146570018976, footprint := 12, threats := ⟨798720, 16384, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390328922, opp0 := 73369427973, next0 := 146570018976, footprint := 115, threats := ⟨209429987523, 8239071, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_878 : DagTree := DagTree.split p7_ent_876 81240871110 p7_ent_877

private noncomputable def p7_ent_879 : DagTree :=
  DagTree.entry 3390328902 4649951361 77850542344 [(1, .toTable 1)]

private noncomputable def p7_ent_880 : DagTree :=
  DagTree.entry 3390328922 4649951365 77850542368 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 4649951621, next0 := 77850608160, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 4649951621, next0 := 77850608160, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4650016901, next0 := 77850608160, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4650016901, next0 := 77850608160, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4654145669, next0 := 77854736928, footprint := 68, threats := ⟨206158442496, 0, 528513, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 4654145669, next0 := 77854736928, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 73369428101, next0 := 146570019360, footprint := 12, threats := ⟨798720, 16384, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390329178, opp0 := 73369428101, next0 := 146570019360, footprint := 115, threats := ⟨209429987523, 8239071, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_881 : DagTree := DagTree.split p7_ent_879 81240871246 p7_ent_880

private noncomputable def p7_sub_882 : DagTree := DagTree.split p7_sub_878 81240871130 p7_sub_881

private noncomputable def p7_ent_883 : DagTree :=
  DagTree.entry 3390329216 4649951296 77850542593 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4649951297, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394752, opp0 := 4649951297, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4650016832, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4650016832, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4654145600, next0 := 77854736898, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 4654145600, next0 := 77854736898, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 73369428032, next0 := 146570019330, footprint := 12, threats := ⟨798720, 16448, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390329217, opp0 := 73369428032, next0 := 146570019330, footprint := 115, threats := ⟨209429987523, 8239007, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_884 : DagTree :=
  DagTree.entry 3390329217 4649951808 77850543106 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 4649952832, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 4649952832, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4650017344, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4650017344, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4654146112, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 4654146112, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 73369428544, next0 := 146570020866, footprint := 12, threats := ⟨798720, 16448, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390330241, opp0 := 73369428544, next0 := 146570020866, footprint := 115, threats := ⟨209429987523, 8239007, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_885 : DagTree := DagTree.split p7_ent_883 81240871809 p7_ent_884

private noncomputable def p7_ent_886 : DagTree :=
  DagTree.entry 3390329242 4649951813 77850543136 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4649952837, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 4649952837, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4650017349, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4650017349, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4654146117, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528384, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 4654146117, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73369428549, next0 := 146570020896, footprint := 12, threats := ⟨798720, 16449, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390330266, opp0 := 73369428549, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 8239006, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_887 : DagTree :=
  DagTree.entry 3390329414 4649951617 77850543112 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394950, opp0 := 4649952641, next0 := 77850609672, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394950, opp0 := 4649952641, next0 := 77850609672, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 4650017153, next0 := 77850609672, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 4650017153, next0 := 77850609672, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 4654145921, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 4654145921, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 73369428353, next0 := 146570020872, footprint := 12, threats := ⟨798720, 16640, 4225, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390330438, opp0 := 73369428353, next0 := 146570020872, footprint := 115, threats := ⟨209429987523, 8238815, 794690, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_888 : DagTree :=
  DagTree.entry 3390329430 4649951625 77850543136 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394966, opp0 := 4649952649, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394966, opp0 := 4649952649, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 4650017161, next0 := 77850609696, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 4650017161, next0 := 77850609696, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 4654145929, next0 := 77854738464, footprint := 68, threats := ⟨206158442496, 0, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 4654145929, next0 := 77854738464, footprint := 59, threats := ⟨3272343747, 8255455, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 73369428361, next0 := 146570020896, footprint := 12, threats := ⟨798720, 16640, 4225, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390330454, opp0 := 73369428361, next0 := 146570020896, footprint := 115, threats := ⟨209429987523, 8238815, 794690, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_889 : DagTree := DagTree.split p7_ent_887 81240872526 p7_ent_888

private noncomputable def p7_sub_890 : DagTree := DagTree.split p7_ent_886 81240872378 p7_sub_889

private noncomputable def p7_sub_891 : DagTree := DagTree.split p7_sub_885 81240872323 p7_sub_890

private noncomputable def p7_sub_892 : DagTree := DagTree.split p7_sub_882 81240871290 p7_sub_891

noncomputable def p7_chunk_893 : DagTree := p7_sub_892

noncomputable def p7_node_894 : DagTree := DagTree.split p7_chunk_875 81240871030 p7_chunk_893

noncomputable def p7_node_895 : DagTree := DagTree.split p7_node_857 81148516225 p7_node_894

noncomputable def p7_node_896 : DagTree := DagTree.split p7_node_820 80976630094 p7_node_895

noncomputable def p7_node_897 : DagTree := DagTree.split p7_node_747 80938882439 p7_node_896

private noncomputable def p7_ent_898 : DagTree :=
  DagTree.entry 3390337280 4649943232 77850542593 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390402816, opp0 := 4649943233, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390402816, opp0 := 4649943233, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4650008768, next0 := 77850608130, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4650008768, next0 := 77850608130, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4654137536, next0 := 77854736898, footprint := 68, threats := ⟨206158442496, 2, 528512, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 4654137536, next0 := 77854736898, footprint := 59, threats := ⟨3272343747, 8255453, 270403, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 73369419968, next0 := 146570019330, footprint := 12, threats := ⟨798720, 16450, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390337281, opp0 := 73369419968, next0 := 146570019330, footprint := 115, threats := ⟨209429987523, 8239005, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_899 : DagTree :=
  DagTree.entry 3390337281 4649943744 77850543106 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390402817, opp0 := 4649944768, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390402817, opp0 := 4649944768, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4650009280, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 1048576, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4650009280, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 7206879, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4654138048, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2, 528512, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 4654138048, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255453, 270403, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 73369420480, next0 := 146570020866, footprint := 12, threats := ⟨798720, 16450, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390338305, opp0 := 73369420480, next0 := 146570020866, footprint := 115, threats := ⟨209429987523, 8239005, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_900 : DagTree := DagTree.split p7_ent_898 81240879873 p7_ent_899

private noncomputable def p7_ent_901 : DagTree :=
  DagTree.entry 3390312896 4654112769 77854687746 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 4654113281, next0 := 77854704642, footprint := 66, threats := ⟨206158430400, 2, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3390329280, opp0 := 4654113281, next0 := 77854704642, footprint := 61, threats := ⟨3272355843, 8255453, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_902 : DagTree :=
  DagTree.entry 3390329536 4654113025 77854704642 [(2, .toTable 0)]

private noncomputable def p7_sub_903 : DagTree := DagTree.split p7_ent_901 81245000642 p7_ent_902

private noncomputable def p7_sub_904 : DagTree := DagTree.split p7_sub_900 81240880387 p7_sub_903

private noncomputable def p7_ent_905 : DagTree :=
  DagTree.entry 3390329538 4654145793 77854737412 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 4654145797, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 4654145797, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 4654146817, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3390395074, opp0 := 4654146817, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 4654211329, next0 := 77854803972, footprint := 65, threats := ⟨206158430211, 0, 524290, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3390330562, opp0 := 4654211329, next0 := 77854803972, footprint := 62, threats := ⟨3272356032, 8255455, 274625, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3390329542, opp0 := 73373622529, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_906 : DagTree :=
  DagTree.entry 3394523776 4649951552 77854737409 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524800, opp0 := 4649951553, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394524800, opp0 := 4649951553, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 4649952576, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 4649952576, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 4650017088, next0 := 77854802946, footprint := 66, threats := ⟨206158430400, 10, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 4650017088, next0 := 77854802946, footprint := 61, threats := ⟨3272355843, 8255445, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 73369428288, next0 := 146574214146, footprint := 6, threats := ⟨12480, 10, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3394523777, opp0 := 73369428288, next0 := 146574214146, footprint := 121, threats := ⟨209430773763, 8255445, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_907 : DagTree := DagTree.split p7_ent_905 81245066950 p7_ent_906

private noncomputable def p7_ent_908 : DagTree :=
  DagTree.entry 3394531840 4649943488 77854737409 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4649943489, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2, 528513, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394532864, opp0 := 4649943489, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255453, 270402, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 4649944512, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 2, 528512, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 4649944512, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255453, 270403, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 4650009024, next0 := 77854802946, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 4650009024, next0 := 77854802946, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 73369420224, next0 := 146574214146, footprint := 6, threats := ⟨12480, 10, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3394531841, opp0 := 73369420224, next0 := 146574214146, footprint := 121, threats := ⟨209430773763, 8255445, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_909 : DagTree :=
  DagTree.entry 3456942337 4583338688 77850543106 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 4583339712, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 66, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3457007873, opp0 := 4583339712, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 8255389, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4583404224, next0 := 77850609666, footprint := 72, threats := ⟨206159216640, 66, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4583404224, next0 := 77850609666, footprint := 55, threats := ⟨3271569603, 8255389, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4587532992, next0 := 77854738434, footprint := 68, threats := ⟨206158442496, 8, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3456943361, opp0 := 4587532992, next0 := 77854738434, footprint := 59, threats := ⟨3272343747, 8255447, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p7_sub_910 : DagTree := DagTree.split p7_ent_908 81249269249 p7_ent_909

private noncomputable def p7_sub_911 : DagTree := DagTree.split p7_sub_907 81249261185 p7_sub_910

private noncomputable def p7_sub_912 : DagTree := DagTree.split p7_sub_904 81245034178 p7_sub_911

noncomputable def p7_chunk_913 : DagTree := p7_sub_912

private noncomputable def p7_ent_914 : DagTree :=
  DagTree.entry 3457437698 4587036673 77854736452 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437762, opp0 := 4587036677, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3457437762, opp0 := 4587036677, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 4587036737, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 4587036737, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 4587102209, next0 := 77854801992, footprint := 66, threats := ⟨206158430400, 1032, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 4587102209, next0 := 77854801992, footprint := 61, threats := ⟨3272355843, 8254423, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73306513409, next0 := 146574213192, footprint := 6, threats := ⟨12480, 1032, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3457437702, opp0 := 73306513409, next0 := 146574213192, footprint := 121, threats := ⟨209430773763, 8254423, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_915 : DagTree :=
  DagTree.entry 3658756608 4385669568 77854688257 [(0, .toTable 2), (1, .toMirror 5), (6, .toTable 1)]

private noncomputable def p7_sub_916 : DagTree := DagTree.split p7_ent_914 81312174150 p7_ent_915

private noncomputable def p7_ent_917 : DagTree :=
  DagTree.entry 3658772992 4385669569 77854704642 [(2, .toTable 0)]

private noncomputable def p7_ent_918 : DagTree :=
  DagTree.entry 3658772994 4385702337 77854737412 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658774018, opp0 := 4385702341, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3658774018, opp0 := 4385702341, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 4385703361, next0 := 77854738440, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 4385703361, next0 := 77854738440, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 4385767873, next0 := 77854802952, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 4385767873, next0 := 77854802952, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 73105179073, next0 := 146574214152, footprint := 6, threats := ⟨12480, 8, 4097, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 3658772998, opp0 := 73105179073, next0 := 146574214152, footprint := 121, threats := ⟨209430773763, 8255447, 794818, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_919 : DagTree := DagTree.split p7_ent_917 81513477634 p7_ent_918

private noncomputable def p7_sub_920 : DagTree := DagTree.split p7_sub_916 81513444865 p7_sub_919

private noncomputable def p7_ent_921 : DagTree :=
  DagTree.entry 4295798940 3222291267 77328352288 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295864476, opp0 := 3222292291, next0 := 77328418848, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295864476, opp0 := 3222292291, next0 := 77328418848, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295799964, opp0 := 3222356803, next0 := 77328418848, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295799964, opp0 := 3222356803, next0 := 77328418848, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toTable 1), (6, .toTable 3)]

private noncomputable def p7_ent_922 : DagTree :=
  DagTree.entry 4295799964 3224388419 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4299994268, opp0 := 3224453955, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4299994268, opp0 := 3224453955, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295865500, opp0 := 3228582723, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295865500, opp0 := 3228582723, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p7_sub_923 : DagTree := DagTree.split p7_ent_921 81624151228 p7_ent_922

private noncomputable def p7_ent_924 : DagTree :=
  DagTree.entry 4296802315 3223322708 77330387104 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_ent_925 : DagTree :=
  DagTree.entry 4296802318 3223322705 77330387104 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_ent_926 : DagTree :=
  DagTree.entry 4296802311 3223322824 77330387216 [(0, .toTable 1), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_sub_927 : DagTree := DagTree.split p7_ent_925 81627189422 p7_ent_926

private noncomputable def p7_sub_928 : DagTree := DagTree.split p7_ent_924 81627189419 p7_sub_927

private noncomputable def p7_sub_929 : DagTree := DagTree.split p7_sub_923 81626250428 p7_sub_928

private noncomputable def p7_sub_930 : DagTree := DagTree.split p7_sub_920 81513510406 p7_sub_929

noncomputable def p7_chunk_931 : DagTree := p7_sub_930

noncomputable def p7_node_932 : DagTree := DagTree.split p7_chunk_913 81307485443 p7_chunk_931

private noncomputable def p7_ent_933 : DagTree :=
  DagTree.entry 4296802315 3223322820 77330387216 [(0, .toTable 1), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_ent_934 : DagTree :=
  DagTree.entry 4296802563 3223322820 77330387464 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 18))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_935 : DagTree := DagTree.split p7_ent_933 81627189531 p7_ent_934

private noncomputable def p7_ent_936 : DagTree :=
  DagTree.entry 4296802567 3223322840 77330387488 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300996871, opp0 := 3223326936, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300996871, opp0 := 3223326936, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806663, opp0 := 3227517144, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806663, opp0 := 3227517144, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942799576, next0 := 146066641440, footprint := 12, threats := ⟨798720, 565896, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942799576, next0 := 146066641440, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_937 : DagTree :=
  DagTree.entry 4296802571 3223322836 77330387488 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_sub_938 : DagTree := DagTree.split p7_ent_936 81627190055 p7_ent_937

private noncomputable def p7_sub_939 : DagTree := DagTree.split p7_sub_935 81627190027 p7_sub_938

private noncomputable def p7_ent_940 : DagTree :=
  DagTree.entry 4296802574 3223322833 77330387488 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806670, opp0 := 3227517137, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806670, opp0 := 3227517137, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579790, opp0 := 71942799569, next0 := 146066641440, footprint := 12, threats := ⟨798720, 565889, 65, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579790, opp0 := 71942799569, next0 := 146066641440, footprint := 115, threats := ⟨209429987523, 7689566, 798850, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_941 : DagTree :=
  DagTree.entry 4296802567 3223323336 77330387984 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_942 : DagTree := DagTree.split p7_ent_940 81627190062 p7_ent_941

private noncomputable def p7_ent_943 : DagTree :=
  DagTree.entry 4296802571 3223323332 77330387984 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_944 : DagTree :=
  DagTree.entry 4296802823 3223323080 77330387984 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_945 : DagTree :=
  DagTree.entry 4296802827 3223323076 77330387984 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_946 : DagTree := DagTree.split p7_ent_944 81627190807 p7_ent_945

private noncomputable def p7_sub_947 : DagTree := DagTree.split p7_ent_943 81627190555 p7_sub_946

private noncomputable def p7_sub_948 : DagTree := DagTree.split p7_sub_942 81627190551 p7_sub_947

private noncomputable def p7_sub_949 : DagTree := DagTree.split p7_sub_939 81627190059 p7_sub_948

noncomputable def p7_chunk_950 : DagTree := p7_sub_949

private noncomputable def p7_ent_951 : DagTree :=
  DagTree.entry 4296803075 3223322828 77330387984 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_952 : DagTree :=
  DagTree.entry 4296803078 3223322825 77330387984 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_sub_953 : DagTree := DagTree.split p7_ent_951 81627191059 p7_ent_952

private noncomputable def p7_ent_954 : DagTree :=
  DagTree.entry 4296802583 3223324360 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300996887, opp0 := 3223328456, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300996887, opp0 := 3223328456, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806679, opp0 := 3227518664, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806679, opp0 := 3227518664, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942801096, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565896, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71942801096, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_955 : DagTree :=
  DagTree.entry 4296802587 3223324356 77330389024 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_sub_956 : DagTree := DagTree.split p7_ent_954 81627191607 p7_ent_955

private noncomputable def p7_sub_957 : DagTree := DagTree.split p7_sub_953 81627191062 p7_sub_956

private noncomputable def p7_ent_958 : DagTree :=
  DagTree.entry 4296802839 3223324104 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997143, opp0 := 3223328200, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997143, opp0 := 3223328200, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806935, opp0 := 3227518408, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806935, opp0 := 3227518408, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942800840, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942800840, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_959 : DagTree :=
  DagTree.entry 4296802843 3223324100 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997147, opp0 := 3223328196, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997147, opp0 := 3223328196, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806939, opp0 := 3227518404, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806939, opp0 := 3227518404, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942800836, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565380, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71942800836, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_960 : DagTree := DagTree.split p7_ent_958 81627191863 p7_ent_959

private noncomputable def p7_ent_961 : DagTree :=
  DagTree.entry 4296803091 3223323852 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997395, opp0 := 3223327948, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997395, opp0 := 3223327948, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807187, opp0 := 3227518156, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807187, opp0 := 3227518156, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942800588, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942800588, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_962 : DagTree :=
  DagTree.entry 4296803094 3223323849 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997398, opp0 := 3223327945, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997398, opp0 := 3223327945, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942800585, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565377, 65, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942800585, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_963 : DagTree :=
  DagTree.entry 4296803591 3223323352 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997895, opp0 := 3223327448, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997895, opp0 := 3223327448, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807687, opp0 := 3227517656, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807687, opp0 := 3227517656, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580807, opp0 := 71942800088, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565896, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580807, opp0 := 71942800088, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_964 : DagTree := DagTree.split p7_ent_962 81627192118 p7_ent_963

private noncomputable def p7_sub_965 : DagTree := DagTree.split p7_ent_961 81627192115 p7_sub_964

private noncomputable def p7_sub_966 : DagTree := DagTree.split p7_sub_960 81627191867 p7_sub_965

private noncomputable def p7_sub_967 : DagTree := DagTree.split p7_sub_957 81627191611 p7_sub_966

noncomputable def p7_chunk_968 : DagTree := p7_sub_967

noncomputable def p7_node_969 : DagTree := DagTree.split p7_chunk_950 81627190811 p7_chunk_968

noncomputable def p7_node_970 : DagTree := DagTree.split p7_node_932 81627189527 p7_node_969

private noncomputable def p7_ent_971 : DagTree :=
  DagTree.entry 4296803595 3223323348 77330389024 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_ent_972 : DagTree :=
  DagTree.entry 4296803598 3223323345 77330389024 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807694, opp0 := 3227517649, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807694, opp0 := 3227517649, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580814, opp0 := 71942800081, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565889, 65, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580814, opp0 := 71942800081, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7689566, 798850, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_973 : DagTree := DagTree.split p7_ent_971 81627192619 p7_ent_972

private noncomputable def p7_ent_974 : DagTree :=
  DagTree.entry 4296803847 3223323096 77330389024 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581063, opp0 := 71942799832, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581063, opp0 := 71942799832, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_975 : DagTree :=
  DagTree.entry 4296803851 3223323092 77330389024 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581067, opp0 := 71942799828, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565380, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581067, opp0 := 71942799828, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_976 : DagTree := DagTree.split p7_ent_974 81627192871 p7_ent_975

private noncomputable def p7_sub_977 : DagTree := DagTree.split p7_sub_973 81627192622 p7_sub_976

private noncomputable def p7_ent_978 : DagTree :=
  DagTree.entry 4296804099 3223322844 77330389024 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581315, opp0 := 71942799580, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565376, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581315, opp0 := 71942799580, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_979 : DagTree :=
  DagTree.entry 4296804102 3223322841 77330389024 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300998406, opp0 := 3223326937, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300998406, opp0 := 3223326937, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808198, opp0 := 3227517145, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296808198, opp0 := 3227517145, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581318, opp0 := 71942799577, next0 := 146066642976, footprint := 12, threats := ⟨798720, 565377, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581318, opp0 := 71942799577, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7690078, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_980 : DagTree := DagTree.split p7_ent_978 81627193123 p7_ent_979

private noncomputable def p7_ent_981 : DagTree :=
  DagTree.entry 4296802327 3223326920 77330391328 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_ent_982 : DagTree :=
  DagTree.entry 4296802567 3223326920 77330391568 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300996871, opp0 := 3223326936, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300996871, opp0 := 3223326936, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942803656, next0 := 146066645520, footprint := 9, threats := ⟨786435, 532611, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71942803656, next0 := 146066645520, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_983 : DagTree :=
  DagTree.entry 4296802571 3223326916 77330391568 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_sub_984 : DagTree := DagTree.split p7_ent_982 81627194135 p7_ent_983

private noncomputable def p7_sub_985 : DagTree := DagTree.split p7_ent_981 81627193655 p7_sub_984

private noncomputable def p7_sub_986 : DagTree := DagTree.split p7_sub_980 81627193126 p7_sub_985

private noncomputable def p7_sub_987 : DagTree := DagTree.split p7_sub_977 81627192875 p7_sub_986

noncomputable def p7_chunk_988 : DagTree := p7_sub_987

private noncomputable def p7_ent_989 : DagTree :=
  DagTree.entry 4296802839 3223327176 77330392096 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997143, opp0 := 3223328200, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997143, opp0 := 3223328200, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 3227521480, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 3227521480, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942803912, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71942803912, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_990 : DagTree :=
  DagTree.entry 4296803091 3223326924 77330392096 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997395, opp0 := 3223327948, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997395, opp0 := 3223327948, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 3227521228, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 3227521228, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942803660, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71942803660, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_991 : DagTree := DagTree.split p7_ent_989 81627194935 p7_ent_990

private noncomputable def p7_ent_992 : DagTree :=
  DagTree.entry 4296803094 3223326921 77330392096 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300997398, opp0 := 3223327945, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300997398, opp0 := 3223327945, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 3227521225, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 3227521225, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942803657, next0 := 146066646048, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71942803657, next0 := 146066646048, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_993 : DagTree :=
  DagTree.entry 4296802331 3223334980 77330399392 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 3227529284, next0 := 77334610080, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 3227529284, next0 := 77334610080, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 71942811716, next0 := 146049892512, footprint := 24, threats := ⟨51118080, 2929344, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818715, opp0 := 71942811716, next0 := 146049892512, footprint := 103, threats := ⟨209379668163, 5326111, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_994 : DagTree := DagTree.split p7_ent_992 81627195190 p7_ent_993

private noncomputable def p7_sub_995 : DagTree := DagTree.split p7_sub_991 81627195187 p7_sub_994

private noncomputable def p7_ent_996 : DagTree :=
  DagTree.entry 4296811035 3223343556 77330416672 [(1, .toTable 2), (2, .toTable 5), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p7_ent_997 : DagTree :=
  DagTree.entry 4296822938 3223331653 77330416672 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301017242, opp0 := 3223332677, next0 := 77334612000, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301017242, opp0 := 3223332677, next0 := 77334612000, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 3227525957, next0 := 77334612000, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 3227525957, next0 := 77334612000, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 3240108869, next0 := 77347194912, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 3240108869, next0 := 77347194912, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 71942808389, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296823962, opp0 := 71942808389, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_998 : DagTree := DagTree.split p7_ent_996 81627227707 p7_ent_997

private noncomputable def p7_ent_999 : DagTree :=
  DagTree.entry 4296818695 3223367688 77330448464 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p7_ent_1000 : DagTree :=
  DagTree.entry 4296818715 3223367748 77330448544 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013019, opp0 := 3223433284, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013019, opp0 := 3223433284, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884251, opp0 := 3227562052, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884251, opp0 := 3227562052, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884251, opp0 := 71942844484, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2929344, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296884251, opp0 := 71942844484, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326111, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1001 : DagTree :=
  DagTree.entry 4296818759 3223367704 77330448544 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013063, opp0 := 3223433240, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013063, opp0 := 3223433240, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 3227562008, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 3227562008, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 3240144920, next0 := 77347291296, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 3240144920, next0 := 77347291296, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 71942844440, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928768, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296884295, opp0 := 71942844440, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326687, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1002 : DagTree := DagTree.split p7_ent_1000 81627267259 p7_ent_1001

private noncomputable def p7_sub_1003 : DagTree := DagTree.split p7_ent_999 81627267159 p7_sub_1002

private noncomputable def p7_sub_1004 : DagTree := DagTree.split p7_sub_998 81627239610 p7_sub_1003

private noncomputable def p7_sub_1005 : DagTree := DagTree.split p7_sub_995 81627201723 p7_sub_1004

noncomputable def p7_chunk_1006 : DagTree := p7_sub_1005

noncomputable def p7_node_1007 : DagTree := DagTree.split p7_chunk_988 81627194139 p7_chunk_1006

private noncomputable def p7_ent_1008 : DagTree :=
  DagTree.entry 4296835099 3223351364 77330448544 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301029403, opp0 := 3223416900, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301029403, opp0 := 3223416900, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296900635, opp0 := 3227545668, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296900635, opp0 := 3227545668, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313612315, opp0 := 71942828100, next0 := 146066702496, footprint := 12, threats := ⟨798720, 565888, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313612315, opp0 := 71942828100, next0 := 146066702496, footprint := 115, threats := ⟨209429987523, 7689567, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1009 : DagTree :=
  DagTree.entry 4296835869 3223352514 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301030173, opp0 := 3223418050, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301030173, opp0 := 3223418050, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296901405, opp0 := 3227546818, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296901405, opp0 := 3227546818, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942829250, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565378, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942829250, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690077, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1010 : DagTree := DagTree.split p7_ent_1008 81627283643 p7_ent_1009

private noncomputable def p7_ent_1011 : DagTree :=
  DagTree.entry 4296835981 3223352402 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301030285, opp0 := 3223417938, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301030285, opp0 := 3223417938, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296901517, opp0 := 3227546706, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296901517, opp0 := 3227546706, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613197, opp0 := 71942829138, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313613197, opp0 := 71942829138, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1012 : DagTree :=
  DagTree.entry 4296835989 3223352394 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301030293, opp0 := 3223417930, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301030293, opp0 := 3223417930, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296901525, opp0 := 3227546698, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296901525, opp0 := 3227546698, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613205, opp0 := 71942829130, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565248, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313613205, opp0 := 71942829130, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690207, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1013 : DagTree := DagTree.split p7_ent_1011 81627286445 p7_ent_1012

private noncomputable def p7_sub_1014 : DagTree := DagTree.split p7_sub_1010 81627286333 p7_sub_1013

private noncomputable def p7_ent_1015 : DagTree :=
  DagTree.entry 4296839830 3223348553 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301034134, opp0 := 3223414089, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301034134, opp0 := 3223414089, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296905366, opp0 := 3227542857, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296905366, opp0 := 3227542857, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942825289, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565249, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942825289, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690206, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1016 : DagTree :=
  DagTree.entry 4296843803 3223344580 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301038107, opp0 := 3223410116, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301038107, opp0 := 3223410116, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296909339, opp0 := 3227538884, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296909339, opp0 := 3227538884, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313621019, opp0 := 71942821316, next0 := 146066704416, footprint := 12, threats := ⟨798720, 565380, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313621019, opp0 := 71942821316, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1017 : DagTree := DagTree.split p7_ent_1015 81627290294 p7_ent_1016

private noncomputable def p7_ent_1018 : DagTree :=
  DagTree.entry 4296818711 3223433224 77330514016 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013015, opp0 := 3223433288, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013015, opp0 := 3223433288, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3227627528, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3227627528, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3240210440, next0 := 77347291296, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3240210440, next0 := 77347291296, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928768, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326687, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1019 : DagTree :=
  DagTree.entry 4296818715 3223433220 77330514016 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013019, opp0 := 3223433284, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013019, opp0 := 3223433284, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3227627524, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3227627524, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3240210436, next0 := 77347291296, footprint := 72, threats := ⟨206159216640, 798848, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 3240210436, next0 := 77347291296, footprint := 55, threats := ⟨3271569603, 7456607, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71942909956, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71942909956, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1020 : DagTree :=
  DagTree.entry 4296818717 3223433218 77330514016 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013021, opp0 := 3223433282, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013021, opp0 := 3223433282, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 3227627522, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 3227627522, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 3240210434, next0 := 77347291296, footprint := 72, threats := ⟨206159216640, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 3240210434, next0 := 77347291296, footprint := 55, threats := ⟨3271569603, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71942909954, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928770, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71942909954, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326685, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1021 : DagTree := DagTree.split p7_ent_1019 81627332731 p7_ent_1020

private noncomputable def p7_sub_1022 : DagTree := DagTree.split p7_ent_1018 81627332727 p7_sub_1021

private noncomputable def p7_sub_1023 : DagTree := DagTree.split p7_sub_1017 81627294267 p7_sub_1022

private noncomputable def p7_sub_1024 : DagTree := DagTree.split p7_sub_1014 81627286453 p7_sub_1023

noncomputable def p7_chunk_1025 : DagTree := p7_sub_1024

private noncomputable def p7_ent_1026 : DagTree :=
  DagTree.entry 4296819147 3223433748 77330514976 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301013451, opp0 := 3223434772, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301013451, opp0 := 3223434772, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3227628052, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3227628052, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3240210964, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3240210964, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71942910484, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71942910484, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1027 : DagTree :=
  DagTree.entry 4296835869 3223417026 77330514976 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301030173, opp0 := 3223418050, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301030173, opp0 := 3223418050, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 3227611330, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 3227611330, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942893762, next0 := 146066768928, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71942893762, next0 := 146066768928, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1028 : DagTree := DagTree.split p7_ent_1026 81627334123 p7_ent_1027

private noncomputable def p7_ent_1029 : DagTree :=
  DagTree.entry 4296839830 3223413065 77330514976 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4301034134, opp0 := 3223414089, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4301034134, opp0 := 3223414089, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 3227607369, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 3227607369, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942889801, next0 := 146066768928, footprint := 10, threats := ⟨786624, 532608, 65, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71942889801, next0 := 146066768928, footprint := 117, threats := ⟨209429999619, 7722847, 798850, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1030 : DagTree :=
  DagTree.entry 4296802311 3227517000 77334581392 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_sub_1031 : DagTree := DagTree.split p7_ent_1029 81627354806 p7_ent_1030

private noncomputable def p7_sub_1032 : DagTree := DagTree.split p7_sub_1028 81627350845 p7_sub_1031

private noncomputable def p7_ent_1033 : DagTree :=
  DagTree.entry 4296802315 3227516996 77334581392 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_ent_1034 : DagTree :=
  DagTree.entry 4296802446 3227517009 77334581536 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73016279182, opp0 := 3227517265, next0 := 146054058528, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 73016279182, opp0 := 3227517265, next0 := 146054058528, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p7_sub_1035 : DagTree := DagTree.split p7_ent_1033 81631383707 p7_ent_1034

private noncomputable def p7_ent_1036 : DagTree :=
  DagTree.entry 4296802458 3227516997 77334581536 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73016279194, opp0 := 3227517253, next0 := 146054058528, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 73016279194, opp0 := 3227517253, next0 := 146054058528, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_ent_1037 : DagTree :=
  DagTree.entry 4296802567 3227517128 77334581776 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806663, opp0 := 3227517144, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806663, opp0 := 3227517144, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296802583, opp0 := 3227521224, next0 := 77334585888, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71946993864, next0 := 146070835728, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 4313579783, opp0 := 71946993864, next0 := 146070835728, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1038 : DagTree :=
  DagTree.entry 4296802571 3227517124 77334581776 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (1, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p7_sub_1039 : DagTree := DagTree.split p7_ent_1037 81631384343 p7_ent_1038

private noncomputable def p7_sub_1040 : DagTree := DagTree.split p7_ent_1036 81631383994 p7_sub_1039

private noncomputable def p7_sub_1041 : DagTree := DagTree.split p7_sub_1035 81631383982 p7_sub_1040

private noncomputable def p7_sub_1042 : DagTree := DagTree.split p7_sub_1032 81631383703 p7_sub_1041

noncomputable def p7_chunk_1043 : DagTree := p7_sub_1042

noncomputable def p7_node_1044 : DagTree := DagTree.split p7_chunk_1025 81627332733 p7_chunk_1043

noncomputable def p7_node_1045 : DagTree := DagTree.split p7_node_1007 81627267303 p7_node_1044

noncomputable def p7_node_1046 : DagTree := DagTree.split p7_node_970 81627192615 p7_node_1045

private noncomputable def p7_ent_1047 : DagTree :=
  DagTree.entry 4296802583 3227517640 77334582304 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806679, opp0 := 3227518664, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806679, opp0 := 3227518664, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803607, opp0 := 3227521736, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296803607, opp0 := 3227521736, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71946994376, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313579799, opp0 := 71946994376, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1048 : DagTree :=
  DagTree.entry 4296802587 3227517636 77334582304 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p7_sub_1049 : DagTree := DagTree.split p7_ent_1047 81631384887 p7_ent_1048

private noncomputable def p7_ent_1050 : DagTree :=
  DagTree.entry 4296802839 3227517384 77334582304 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806935, opp0 := 3227518408, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806935, opp0 := 3227518408, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 3227521480, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296803863, opp0 := 3227521480, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71946994120, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580055, opp0 := 71946994120, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1051 : DagTree :=
  DagTree.entry 4296802843 3227517380 77334582304 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806939, opp0 := 3227518404, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806939, opp0 := 3227518404, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296803867, opp0 := 3227521476, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296803867, opp0 := 3227521476, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71946994116, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580059, opp0 := 71946994116, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1052 : DagTree := DagTree.split p7_ent_1050 81631385143 p7_ent_1051

private noncomputable def p7_sub_1053 : DagTree := DagTree.split p7_sub_1049 81631384891 p7_sub_1052

private noncomputable def p7_ent_1054 : DagTree :=
  DagTree.entry 4296803091 3227517132 77334582304 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807187, opp0 := 3227518156, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807187, opp0 := 3227518156, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 3227521228, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296804115, opp0 := 3227521228, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71946993868, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580307, opp0 := 71946993868, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1055 : DagTree :=
  DagTree.entry 4296803094 3227517129 77334582304 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807190, opp0 := 3227518153, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 3227521225, next0 := 77334587424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 3227521225, next0 := 77334587424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71946993865, next0 := 146070836256, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313580310, opp0 := 71946993865, next0 := 146070836256, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1056 : DagTree := DagTree.split p7_ent_1054 81631385395 p7_ent_1055

private noncomputable def p7_ent_1057 : DagTree :=
  DagTree.entry 4296812059 3227537860 77334612000 [(2, .toTable 5), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886746651, opp0 := 71947014596, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 12886746651, opp0 := 71947014596, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1058 : DagTree :=
  DagTree.entry 4296818695 3227529224 77334610000 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818759, opp0 := 3227529240, next0 := 77334610080, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818759, opp0 := 3227529240, next0 := 77334610080, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3227529288, next0 := 77334610080, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3227529288, next0 := 77334610080, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3244306440, next0 := 77351387232, footprint := 66, threats := ⟨206158430400, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 3244306440, next0 := 77351387232, footprint := 61, threats := ⟨3272355843, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 71947005960, next0 := 146054086752, footprint := 18, threats := ⟨50331840, 2130440, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296818711, opp0 := 71947005960, next0 := 146054086752, footprint := 109, threats := ⟨209380454403, 6125015, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1059 : DagTree := DagTree.split p7_ent_1057 81631424059 p7_ent_1058

private noncomputable def p7_sub_1060 : DagTree := DagTree.split p7_sub_1056 81631385398 p7_sub_1059

private noncomputable def p7_sub_1061 : DagTree := DagTree.split p7_sub_1053 81631385147 p7_sub_1060

noncomputable def p7_chunk_1062 : DagTree := p7_sub_1061

private noncomputable def p7_ent_1063 : DagTree :=
  DagTree.entry 4296818711 3227561992 77334642784 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884247, opp0 := 3227562056, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884247, opp0 := 3227562056, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3227627528, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3227627528, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3244339208, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 3244339208, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1064 : DagTree :=
  DagTree.entry 4296819147 3227562516 77334643744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296884683, opp0 := 3227563540, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296884683, opp0 := 3227563540, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3227628052, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3227628052, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3244339732, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 3244339732, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71947039252, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296820171, opp0 := 71947039252, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1065 : DagTree := DagTree.split p7_ent_1063 81631461495 p7_ent_1064

private noncomputable def p7_ent_1066 : DagTree :=
  DagTree.entry 4296835869 3227545794 77334643744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296901405, opp0 := 3227546818, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296901405, opp0 := 3227546818, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 3227611330, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296836893, opp0 := 3227611330, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71947022530, next0 := 146070897696, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313613085, opp0 := 71947022530, next0 := 146070897696, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1067 : DagTree :=
  DagTree.entry 4296839830 3227541833 77334643744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296905366, opp0 := 3227542857, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296905366, opp0 := 3227542857, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 3227607369, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296840854, opp0 := 3227607369, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71947018569, next0 := 146070897696, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4313617046, opp0 := 71947018569, next0 := 146070897696, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1068 : DagTree := DagTree.split p7_ent_1066 81631479613 p7_ent_1067

private noncomputable def p7_sub_1069 : DagTree := DagTree.split p7_sub_1065 81631462891 p7_sub_1068

private noncomputable def p7_ent_1070 : DagTree :=
  DagTree.entry 4296851467 3227529236 77334642784 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917003, opp0 := 3227529300, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917003, opp0 := 3227529300, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3227594772, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3227594772, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3244306452, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3244306452, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 71947005972, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 71947005972, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1071 : DagTree :=
  DagTree.entry 4296851470 3227529233 77334642784 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917006, opp0 := 3227529297, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917006, opp0 := 3227529297, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 3227594769, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 3227594769, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 3244306449, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 3244306449, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 71947005969, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851534, opp0 := 71947005969, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1072 : DagTree := DagTree.split p7_ent_1070 81631494251 p7_ent_1071

private noncomputable def p7_ent_1073 : DagTree :=
  DagTree.entry 4296851467 3227529284 77334642832 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296917003, opp0 := 3227529300, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296917003, opp0 := 3227529300, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3227594820, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3227594820, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244306500, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244306500, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947006020, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947006020, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1074 : DagTree :=
  DagTree.entry 4296851483 3227529412 77334642976 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 3227594948, next0 := 77334708768, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 3227594948, next0 := 77334708768, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 3244306628, next0 := 77351420448, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 3244306628, next0 := 77351420448, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 71947006148, next0 := 146054119968, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296851739, opp0 := 71947006148, next0 := 146054119968, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1075 : DagTree :=
  DagTree.entry 4296851467 3227594756 77334708304 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3227594772, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3227594772, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3227594820, next0 := 77334708384, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3227594820, next0 := 77334708384, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244371972, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244371972, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947071492, next0 := 146054185056, footprint := 18, threats := ⟨50331840, 2098176, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71947071492, next0 := 146054185056, footprint := 109, threats := ⟨209380454403, 6157279, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1076 : DagTree := DagTree.split p7_ent_1074 81631494459 p7_ent_1075

private noncomputable def p7_sub_1077 : DagTree := DagTree.split p7_ent_1073 81631494299 p7_sub_1076

private noncomputable def p7_sub_1078 : DagTree := DagTree.split p7_sub_1072 81631494254 p7_sub_1077

private noncomputable def p7_sub_1079 : DagTree := DagTree.split p7_sub_1069 81631483574 p7_sub_1078

noncomputable def p7_chunk_1080 : DagTree := p7_sub_1079

noncomputable def p7_node_1081 : DagTree := DagTree.split p7_chunk_1062 81631428695 p7_chunk_1080

private noncomputable def p7_ent_1082 : DagTree :=
  DagTree.entry 4296803094 3240100041 77347165216 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1083 : DagTree :=
  DagTree.entry 4296851467 3244306436 77351419984 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3244306452, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851531, opp0 := 3244306452, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244306500, next0 := 77351420064, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244306500, next0 := 77351420064, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244371972, next0 := 77351485536, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 3244371972, next0 := 77351485536, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71963783172, next0 := 146070896736, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4296851483, opp0 := 71963783172, next0 := 146070896736, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1084 : DagTree := DagTree.split p7_ent_1082 81643968310 p7_ent_1083

private noncomputable def p7_ent_1085 : DagTree :=
  DagTree.entry 4301006099 3240104652 77351372832 [(4, .toTable 4), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p7_ent_1086 : DagTree :=
  DagTree.entry 4313596107 3223368468 77347226656 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313661643, opp0 := 3223369492, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 532480, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4313661643, opp0 := 3223369492, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 3223434004, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 3223434004, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 3227562772, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 3227562772, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 71942845204, next0 := 146066704416, footprint := 12, threats := ⟨798720, 532484, 0, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313597131, opp0 := 71942845204, next0 := 146066704416, footprint := 115, threats := ⟨209429987523, 7722971, 798915, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1087 : DagTree := DagTree.split p7_ent_1085 81652378931 p7_ent_1086

private noncomputable def p7_sub_1088 : DagTree := DagTree.split p7_sub_1084 81648271451 p7_sub_1087

private noncomputable def p7_ent_1089 : DagTree :=
  DagTree.entry 4313589011 3227521740 77351372832 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (4, .toTable 4), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p7_ent_1090 : DagTree :=
  DagTree.entry 4329852935 3240632392 77380747408 [(4, .toTable 6)]

private noncomputable def p7_sub_1091 : DagTree := DagTree.split p7_ent_1089 81664961843 p7_ent_1090

private noncomputable def p7_ent_1092 : DagTree :=
  DagTree.entry 4346651201 3223868800 77380782082 [(0, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 3223934336, next0 := 77447956482, footprint := 72, threats := ⟨206159216640, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 3223934336, next0 := 77447956482, footprint := 55, threats := ⟨3271569603, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 3228063104, next0 := 77452085250, footprint := 68, threats := ⟨206158442496, 2129922, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 3228063104, next0 := 77452085250, footprint := 59, threats := ⟨3272343747, 6125533, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 71943345536, next0 := 146167367682, footprint := 12, threats := ⟨798720, 32770, 2, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4413760065, opp0 := 71943345536, next0 := 146167367682, footprint := 115, threats := ⟨209429987523, 8222685, 798913, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1093 : DagTree :=
  DagTree.entry 4346716737 3223868802 77380847620 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 3223868806, next0 := 77447956488, footprint := 72, threats := ⟨206159216640, 2097156, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 3223868806, next0 := 77447956488, footprint := 55, threats := ⟨3271569603, 6158299, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 3228063106, next0 := 77452150788, footprint := 65, threats := ⟨206158430211, 2097152, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 3228063106, next0 := 77452150788, footprint := 62, threats := ⟨3272356032, 6158303, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 71943345538, next0 := 146167433220, footprint := 9, threats := ⟨786435, 4, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 4413825601, opp0 := 71943345538, next0 := 146167433220, footprint := 118, threats := ⟨209429999808, 8255451, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1094 : DagTree :=
  DagTree.entry 4346650689 3228061824 77384974594 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 3228062080, next0 := 77452083714, footprint := 68, threats := ⟨206158442496, 2130442, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 3228062080, next0 := 77452083714, footprint := 59, threats := ⟨3272343747, 6125013, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 3228127360, next0 := 77452148994, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 3228127360, next0 := 77452148994, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 71947538560, next0 := 146171560194, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4413759553, opp0 := 71947538560, next0 := 146171560194, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1095 : DagTree := DagTree.split p7_ent_1093 81727564357 p7_ent_1094

private noncomputable def p7_sub_1096 : DagTree := DagTree.split p7_ent_1092 81727433283 p7_sub_1095

private noncomputable def p7_sub_1097 : DagTree := DagTree.split p7_sub_1091 81710600343 p7_sub_1096

private noncomputable def p7_sub_1098 : DagTree := DagTree.split p7_sub_1088 81660822763 p7_sub_1097

noncomputable def p7_chunk_1099 : DagTree := p7_sub_1098

private noncomputable def p7_ent_1100 : DagTree :=
  DagTree.entry 4346650945 3228061826 77384974852 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759809, opp0 := 71947538562, next0 := 146171560452, footprint := 5, threats := ⟨12291, 33290, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 4413759809, opp0 := 71947538562, next0 := 146171560452, footprint := 122, threats := ⟨209430773952, 8222165, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1101 : DagTree :=
  DagTree.entry 4348710914 3288866881 77447839876 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 1))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 3288883265, next0 := 77447856264, footprint := 72, threats := ⟨206159216640, 2130440, 524353, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 3288883265, next0 := 77447856264, footprint := 55, threats := ⟨3271569603, 6125015, 274562, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 3293061185, next0 := 77452034184, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 3293061185, next0 := 77452034184, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 35))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 72008343617, next0 := 146167316616, footprint := 12, threats := ⟨798720, 2130441, 4161, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4348710918, opp0 := 72008343617, next0 := 146167316616, footprint := 115, threats := ⟨209429987523, 6125014, 794754, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1102 : DagTree := DagTree.split p7_ent_1100 81731625797 p7_ent_1101

private noncomputable def p7_ent_1103 : DagTree :=
  DagTree.entry 4363911958 3273654473 77447828512 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4363916054, opp0 := 3273655497, next0 := 77447833632, footprint := 72, threats := ⟨206159216640, 2891904, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4363916054, opp0 := 3273655497, next0 := 77447833632, footprint := 55, threats := ⟨3271569603, 5363551, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 3273658569, next0 := 77447833632, footprint := 72, threats := ⟨206159216640, 2896065, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 3273658569, next0 := 77447833632, footprint := 55, threats := ⟨3271569603, 5359390, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 3277848777, next0 := 77452023840, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 3277848777, next0 := 77452023840, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 71993131209, next0 := 146167306272, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4363912982, opp0 := 71993131209, next0 := 146167306272, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1104 : DagTree :=
  DagTree.entry 4368114963 3273659084 77452036128 []

private noncomputable def p7_sub_1105 : DagTree := DagTree.split p7_ent_1103 81811740470 p7_ent_1104

private noncomputable def p7_sub_1106 : DagTree := DagTree.split p7_sub_1102 81796550790 p7_sub_1105

private noncomputable def p7_ent_1107 : DagTree :=
  DagTree.entry 4380697875 3261076172 77452036128 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4380730643, opp0 := 3261092556, next0 := 77452085280, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4380730643, opp0 := 3261092556, next0 := 77452085280, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1108 : DagTree :=
  DagTree.entry 4331958300 3444080643 77586301024 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4332023836, opp0 := 3444080707, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4332023836, opp0 := 3444080707, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 3444146179, next0 := 77586366624, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 3444146179, next0 := 77586366624, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 3712516099, next0 := 77854736544, footprint := 68, threats := ⟨206158442496, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 3712516099, next0 := 77854736544, footprint := 59, threats := ⟨3272343747, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 72163557379, next0 := 146305777824, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4331958364, opp0 := 72163557379, next0 := 146305777824, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1109 : DagTree := DagTree.split p7_ent_1107 81832734003 p7_ent_1108

private noncomputable def p7_ent_1110 : DagTree :=
  DagTree.entry 4399079425 3372765248 77582106754 [(0, .toMirror 6), (1, .toMirror 6), (2, .toMirror 6), (3, .toMirror 6), (4, .toMirror 6), (5, .toMirror 6), (6, .toTable 0)]

private noncomputable def p7_ent_1111 : DagTree :=
  DagTree.entry 4413759682 3362279681 77586301444 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825218, opp0 := 3362279685, next0 := 77586366984, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4413825218, opp0 := 3362279685, next0 := 77586366984, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 3362345217, next0 := 77586366984, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 3362345217, next0 := 77586366984, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 3630715137, next0 := 77854736904, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 3630715137, next0 := 77854736904, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 72081756417, next0 := 146305778184, footprint := 20, threats := ⟨50343936, 565768, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4413759686, opp0 := 72081756417, next0 := 146305778184, footprint := 107, threats := ⟨209380442307, 7689687, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1112 : DagTree :=
  DagTree.entry 4413759936 3362280960 77586302977 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413825472, opp0 := 3362280961, next0 := 77586368514, footprint := 80, threats := ⟨206208761856, 2621440, 528384, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4413825472, opp0 := 3362280961, next0 := 77586368514, footprint := 47, threats := ⟨3222024387, 5634015, 270531, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 65))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759937, opp0 := 72081757696, next0 := 146305779714, footprint := 20, threats := ⟨50343936, 566792, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4413759937, opp0 := 72081757696, next0 := 146305779714, footprint := 107, threats := ⟨209380442307, 7688663, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1113 : DagTree := DagTree.split p7_ent_1111 82000061126 p7_ent_1112

private noncomputable def p7_sub_1114 : DagTree := DagTree.split p7_ent_1110 81981186179 p7_sub_1113

private noncomputable def p7_sub_1115 : DagTree := DagTree.split p7_sub_1109 81918259324 p7_sub_1114

private noncomputable def p7_sub_1116 : DagTree := DagTree.split p7_sub_1106 81820151091 p7_sub_1115

noncomputable def p7_chunk_1117 : DagTree := p7_sub_1116

noncomputable def p7_node_1118 : DagTree := DagTree.split p7_chunk_1099 81731625283 p7_chunk_1117

noncomputable def p7_node_1119 : DagTree := DagTree.split p7_node_1081 81631559771 p7_node_1118

private noncomputable def p7_ent_1120 : DagTree :=
  DagTree.entry 4413759938 3362280961 77586302980 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 65))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4413759942, opp0 := 72081757697, next0 := 146305779720, footprint := 20, threats := ⟨50343936, 566792, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4413759942, opp0 := 72081757697, next0 := 146305779720, footprint := 107, threats := ⟨209380442307, 7688663, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1121 : DagTree :=
  DagTree.entry 4530655235 3509624896 77850542212 [(5, .toTable 0)]

private noncomputable def p7_sub_1122 : DagTree := DagTree.split p7_ent_1120 82000062918 p7_ent_1121

private noncomputable def p7_ent_1123 : DagTree :=
  DagTree.entry 4531159425 3509060160 77850481666 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4531163521, opp0 := 3509061184, next0 := 77850486786, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 4531163521, opp0 := 3509061184, next0 := 77850486786, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4531160449, opp0 := 3513254464, next0 := 77854676994, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4531160449, opp0 := 3513254464, next0 := 77854676994, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4531160449, opp0 := 72228536896, next0 := 146569959426, footprint := 12, threats := ⟨798720, 266312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4531160449, opp0 := 72228536896, next0 := 146569959426, footprint := 115, threats := ⟨209429987523, 7989143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1124 : DagTree :=
  DagTree.entry 4533260312 3506970631 77850493024 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p7_sub_1125 : DagTree := DagTree.split p7_ent_1123 82381641091 p7_ent_1124

private noncomputable def p7_sub_1126 : DagTree := DagTree.split p7_sub_1122 82381197447 p7_sub_1125

private noncomputable def p7_ent_1127 : DagTree :=
  DagTree.entry 4682195009 3362279554 77854736644 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195265, opp0 := 3362279558, next0 := 77854736904, footprint := 68, threats := ⟨206158442496, 2130442, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4682195265, opp0 := 3362279558, next0 := 77854736904, footprint := 59, threats := ⟨3272343747, 6125013, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 3362279810, next0 := 77854736904, footprint := 68, threats := ⟨206158442496, 2130442, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 3362279810, next0 := 77854736904, footprint := 59, threats := ⟨3272343747, 6125013, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 3362345090, next0 := 77854802184, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 3362345090, next0 := 77854802184, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 72081756290, next0 := 146574213384, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4682195013, opp0 := 72081756290, next0 := 146574213384, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1128 : DagTree :=
  DagTree.entry 5374820434 2166403213 77351485728 [(5, .toTable 5), (6, .toTable 6)]

private noncomputable def p7_sub_1129 : DagTree := DagTree.split p7_ent_1127 82536931653 p7_ent_1128

private noncomputable def p7_ent_1130 : DagTree :=
  DagTree.entry 5405691910 2236129289 77452083280 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2236129305, next0 := 77452083360, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2236129305, next0 := 77452083360, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 2236129353, next0 := 77452083360, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 2236129353, next0 := 77452083360, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 2236194825, next0 := 77452148832, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 2236194825, next0 := 77452148832, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 70955606025, next0 := 146171560032, footprint := 6, threats := ⟨12480, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5405691926, opp0 := 70955606025, next0 := 146171560032, footprint := 121, threats := ⟨209430773763, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1131 : DagTree :=
  DagTree.entry 5405691910 2370347009 77586301000 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2370412545, next0 := 77586366600, footprint := 80, threats := ⟨206208761856, 532608, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2370412545, next0 := 77586366600, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2638782465, next0 := 77854736520, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 2638782465, next0 := 77854736520, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 71089823745, next0 := 146305777800, footprint := 20, threats := ⟨50343936, 532608, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5405691974, opp0 := 71089823745, next0 := 146305777800, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1132 : DagTree :=
  DagTree.entry 5437658262 2334139209 77582059552 []

private noncomputable def p7_sub_1133 : DagTree := DagTree.split p7_ent_1131 82991992910 p7_ent_1132

private noncomputable def p7_sub_1134 : DagTree := DagTree.split p7_ent_1130 82857775190 p7_sub_1133

private noncomputable def p7_sub_1135 : DagTree := DagTree.split p7_sub_1129 82726306162 p7_sub_1134

private noncomputable def p7_sub_1136 : DagTree := DagTree.split p7_sub_1126 82383753336 p7_sub_1135

noncomputable def p7_chunk_1137 : DagTree := p7_sub_1136

private noncomputable def p7_ent_1138 : DagTree :=
  DagTree.entry 5604380929 2435843776 77850486786 [(5, .toTable 3)]

private noncomputable def p7_ent_1139 : DagTree :=
  DagTree.entry 5604381952 2435842753 77850486786 [(5, .toTable 3)]

private noncomputable def p7_sub_1140 : DagTree := DagTree.split p7_ent_1138 83454867715 p7_ent_1139

private noncomputable def p7_ent_1141 : DagTree :=
  DagTree.entry 5604397313 2435851968 77850511362 [(5, .toTable 3)]

private noncomputable def p7_ent_1142 : DagTree :=
  DagTree.entry 5608591617 2435883714 77854737412 [(5, .toTable 5)]

private noncomputable def p7_sub_1143 : DagTree := DagTree.split p7_ent_1141 83454908675 p7_ent_1142

private noncomputable def p7_sub_1144 : DagTree := DagTree.split p7_sub_1140 83454868738 p7_sub_1143

private noncomputable def p7_ent_1145 : DagTree :=
  DagTree.entry 5608591617 2435884736 77854738434 [(5, .toMirror 6)]

private noncomputable def p7_ent_1146 : DagTree :=
  DagTree.entry 6443787338 1074303877 77328353296 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852874, opp0 := 1074303893, next0 := 77328418848, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443852874, opp0 := 1074303893, next0 := 77328418848, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1074369413, next0 := 77328418848, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1074369413, next0 := 77328418848, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1091081093, next0 := 77345130528, footprint := 68, threats := ⟨206158442496, 128, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 1091081093, next0 := 77345130528, footprint := 59, threats := ⟨3272343747, 8255327, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 69793780613, next0 := 146047830048, footprint := 20, threats := ⟨50343936, 2130560, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6443787354, opp0 := 69793780613, next0 := 146047830048, footprint := 107, threats := ⟨209380442307, 6124895, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1147 : DagTree := DagTree.split p7_ent_1145 83463330051 p7_ent_1146

private noncomputable def p7_ent_1148 : DagTree :=
  DagTree.entry 6443762112 1076367873 77330392066 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6460539328, opp0 := 69795844609, next0 := 146066646018, footprint := 10, threats := ⟨786624, 131, 66, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 6460539328, opp0 := 69795844609, next0 := 146066646018, footprint := 117, threats := ⟨209429999619, 8255324, 798849, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1149 : DagTree :=
  DagTree.entry 6443787329 1076401024 77330450434 [(0, .toTable 3), (2, .toTable 3), (3, .toTable 0), (4, .toTable 3), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p7_ent_1150 : DagTree :=
  DagTree.entry 6443787342 1076401041 77330450464 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981646, opp0 := 1076466577, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6447981646, opp0 := 1076466577, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 1080595345, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 1080595345, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 1093178257, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 266240, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 1093178257, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 7989215, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 69795877777, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443852878, opp0 := 69795877777, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1151 : DagTree := DagTree.split p7_ent_1149 83774237763 p7_ent_1150

private noncomputable def p7_sub_1152 : DagTree := DagTree.split p7_ent_1148 83774154178 p7_sub_1151

private noncomputable def p7_sub_1153 : DagTree := DagTree.split p7_sub_1147 83772140634 p7_sub_1152

private noncomputable def p7_sub_1154 : DagTree := DagTree.split p7_sub_1144 83463329029 p7_sub_1153

noncomputable def p7_chunk_1155 : DagTree := p7_sub_1154

noncomputable def p7_node_1156 : DagTree := DagTree.split p7_chunk_1137 83019717814 p7_chunk_1155

private noncomputable def p7_ent_1157 : DagTree :=
  DagTree.entry 6443820096 1076433792 77330515969 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448014400, opp0 := 1076433793, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6448014400, opp0 := 1076433793, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820097, opp0 := 1080628096, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443820097, opp0 := 1080628096, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820097, opp0 := 69795910528, next0 := 146049992706, footprint := 24, threats := ⟨51118080, 2363392, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443820097, opp0 := 69795910528, next0 := 146049992706, footprint := 103, threats := ⟨209379668163, 5892063, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1158 : DagTree :=
  DagTree.entry 6443852866 1076401025 77330515972 [(0, .toTable 0), (3, .toTable 5), (4, .toTable 3), (5, .toTable 3), (6, .toTable 5)]

private noncomputable def p7_sub_1159 : DagTree := DagTree.split p7_ent_1157 83774336065 p7_ent_1158

private noncomputable def p7_ent_1160 : DagTree :=
  DagTree.entry 6443852874 1076401029 77330515984 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448047178, opp0 := 1076401045, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6448047178, opp0 := 1076401045, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 1080595333, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 1080595333, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 1093178245, next0 := 77347293216, footprint := 72, threats := ⟨206159216640, 266240, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 1093178245, next0 := 77347293216, footprint := 55, threats := ⟨3271569603, 7989215, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 69795877765, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443852890, opp0 := 69795877765, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1161 : DagTree :=
  DagTree.entry 6443787331 1080595328 77334644740 [(0, .toTable 0), (2, .toTable 5), (4, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p7_sub_1162 : DagTree := DagTree.split p7_ent_1160 83774368858 p7_ent_1161

private noncomputable def p7_sub_1163 : DagTree := DagTree.split p7_sub_1159 83774368838 p7_sub_1162

private noncomputable def p7_ent_1164 : DagTree :=
  DagTree.entry 6443787339 1080595332 77334644752 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 1080595348, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 1080595348, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 1080660868, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 1080660868, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 1097372548, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 128, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 1097372548, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255327, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69800072068, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130560, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6443787355, opp0 := 69800072068, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6124895, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1165 : DagTree :=
  DagTree.entry 6444294419 1080038092 77334594592 [(1, .toTable 4), (2, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_sub_1166 : DagTree := DagTree.split p7_ent_1164 83778432091 p7_ent_1165

private noncomputable def p7_ent_1167 : DagTree :=
  DagTree.entry 6444327187 1080054476 77334643744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6444392723, opp0 := 1080055500, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6444392723, opp0 := 1080055500, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6444328211, opp0 := 1080120012, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2097152, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6444328211, opp0 := 1080120012, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6461104403, opp0 := 69799531212, next0 := 146070897696, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 6461104403, opp0 := 69799531212, next0 := 146070897696, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1168 : DagTree :=
  DagTree.entry 6447973056 1076408577 77334643714 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448038592, opp0 := 1076409601, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 2129920, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6448038592, opp0 := 1076409601, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 6125535, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 1076474113, next0 := 77334710274, footprint := 80, threats := ⟨206208761856, 2129920, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 1076474113, next0 := 77334710274, footprint := 47, threats := ⟨3222024387, 6125535, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 69795885313, next0 := 146054121474, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6447974080, opp0 := 69795885313, next0 := 146054121474, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_ent_1169 : DagTree :=
  DagTree.entry 6447973568 1076409088 77334644737 [(0, .toTable 4), (2, .toTable 4), (4, .toTable 5), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p7_sub_1170 : DagTree := DagTree.split p7_ent_1168 83782616770 p7_ent_1169

private noncomputable def p7_sub_1171 : DagTree := DagTree.split p7_ent_1167 83778970931 p7_sub_1170

private noncomputable def p7_sub_1172 : DagTree := DagTree.split p7_sub_1166 83778889011 p7_sub_1171

private noncomputable def p7_sub_1173 : DagTree := DagTree.split p7_sub_1163 83778432071 p7_sub_1172

noncomputable def p7_chunk_1174 : DagTree := p7_sub_1173

private noncomputable def p7_ent_1175 : DagTree :=
  DagTree.entry 6447981633 1076401026 77334644740 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p7_ent_1176 : DagTree :=
  DagTree.entry 6447981641 1076401030 77334644752 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448047177, opp0 := 1076401046, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6448047177, opp0 := 1076401046, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 1076466566, next0 := 77334710304, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 1076466566, next0 := 77334710304, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 1093178246, next0 := 77351421984, footprint := 68, threats := ⟨206158442496, 130, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 1093178246, next0 := 77351421984, footprint := 59, threats := ⟨3272343747, 8255325, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 69795877766, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130562, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 6447981657, opp0 := 69795877766, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6124893, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p7_sub_1177 : DagTree := DagTree.split p7_ent_1175 83782626373 p7_ent_1176

private noncomputable def p7_ent_1178 : DagTree :=
  DagTree.entry 6447981633 1076466560 77334710274 [(0, .toTable 4), (4, .toTable 0), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p7_ent_1179 : DagTree :=
  DagTree.entry 6443852867 1097372544 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 1097372548, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6443852875, opp0 := 1097372548, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p7_sub_1180 : DagTree := DagTree.split p7_ent_1178 83782691907 p7_ent_1179

private noncomputable def p7_sub_1181 : DagTree := DagTree.split p7_sub_1177 83782626393 p7_sub_1180

private noncomputable def p7_ent_1182 : DagTree :=
  DagTree.entry 6447981633 1093178240 77351421954 [(0, .toTable 2), (2, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p7_ent_1183 : DagTree :=
  DagTree.entry 6447981635 1093243776 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6447981643, opp0 := 1093243780, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6447981643, opp0 := 1093243780, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p7_sub_1184 : DagTree := DagTree.split p7_ent_1182 83799403587 p7_ent_1183

private noncomputable def p7_ent_1185 : DagTree :=
  DagTree.entry 6448047169 1093178242 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448047177, opp0 := 1093178246, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6448047177, opp0 := 1093178246, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p7_ent_1186 : DagTree :=
  DagTree.entry 6448047170 1093178241 77351487492 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6448047178, opp0 := 1093178245, next0 := 77351487504, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6448047178, opp0 := 1093178245, next0 := 77351487504, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p7_ent_1187 : DagTree :=
  DagTree.entry 6461071635 1080039116 77351372832 [(4, .toTable 4)]

private noncomputable def p7_sub_1188 : DagTree := DagTree.split p7_ent_1186 83799534662 p7_ent_1187

private noncomputable def p7_sub_1189 : DagTree := DagTree.split p7_ent_1185 83799534661 p7_sub_1188

private noncomputable def p7_sub_1190 : DagTree := DagTree.split p7_sub_1184 83799469127 p7_sub_1189

private noncomputable def p7_sub_1191 : DagTree := DagTree.split p7_sub_1181 83795340359 p7_sub_1190

noncomputable def p7_chunk_1192 : DagTree := p7_sub_1191

noncomputable def p7_node_1193 : DagTree := DagTree.split p7_chunk_1174 83782618305 p7_chunk_1192

noncomputable def p7_node_1194 : DagTree := DagTree.split p7_node_1156 83774237806 p7_node_1193

noncomputable def p7_node_1195 : DagTree := DagTree.split p7_node_1119 82000062913 p7_node_1194

noncomputable def p7_node_1196 : DagTree := DagTree.split p7_node_1046 81631384347 p7_node_1195

noncomputable def p7_node_1197 : DagTree := DagTree.split p7_node_897 81240872566 p7_node_1196

noncomputable def p7_node_1198 : DagTree := DagTree.split p7_node_598 80578132868 p7_node_1197

noncomputable def part_7 : DagTree := p7_node_1198

end LeanC4PL.Exports.B7x5Draw1
