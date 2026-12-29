import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p18_ent_0 : DagTree :=
  DagTree.entry 1851606 206160572425 275972686112 []

private noncomputable def p18_ent_1 : DagTree :=
  DagTree.entry 1852107 206160572692 275972686880 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_sub_2 : DagTree := DagTree.split p18_ent_0 275974537718 p18_ent_1

private noncomputable def p18_ent_3 : DagTree :=
  DagTree.entry 1855501 206160568386 275972685968 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 6)]

private noncomputable def p18_ent_4 : DagTree :=
  DagTree.entry 1855495 206160568512 275972686088 []

private noncomputable def p18_sub_5 : DagTree := DagTree.split p18_ent_3 275974541469 p18_ent_4

private noncomputable def p18_sub_6 : DagTree := DagTree.split p18_sub_2 275974538987 p18_sub_5

private noncomputable def p18_ent_7 : DagTree :=
  DagTree.entry 1855629 206160568402 275972686112 [(1, .toTable 3)]

private noncomputable def p18_ent_8 : DagTree :=
  DagTree.entry 1855637 206160568394 275972686112 []

private noncomputable def p18_sub_9 : DagTree := DagTree.split p18_ent_7 275974541741 p18_ent_8

private noncomputable def p18_ent_10 : DagTree :=
  DagTree.entry 1855638 206160568393 275972686112 []

private noncomputable def p18_ent_11 : DagTree :=
  DagTree.entry 1867931 206160556100 275972686112 [(1, .toTable 6), (2, .toTable 3), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_12 : DagTree := DagTree.split p18_ent_10 275974541750 p18_ent_11

private noncomputable def p18_sub_13 : DagTree := DagTree.split p18_sub_9 275974541749 p18_sub_12

private noncomputable def p18_sub_14 : DagTree := DagTree.split p18_sub_6 275974541583 p18_sub_13

noncomputable def p18_chunk_15 : DagTree := p18_sub_14

private noncomputable def p18_ent_16 : DagTree :=
  DagTree.entry 1868685 206160556114 275972686880 [(1, .toTable 6)]

private noncomputable def p18_ent_17 : DagTree :=
  DagTree.entry 1876247 206160548552 275972686880 [(3, .toTable 6)]

private noncomputable def p18_sub_18 : DagTree := DagTree.split p18_ent_16 275974555565 p18_ent_17

private noncomputable def p18_ent_19 : DagTree :=
  DagTree.entry 1884174 206160539713 275972685968 [(0, .toTable 1)]

private noncomputable def p18_ent_20 : DagTree :=
  DagTree.entry 1884302 206160539729 275972686112 [(1, .toTable 1)]

private noncomputable def p18_sub_21 : DagTree := DagTree.split p18_ent_19 275974570142 p18_ent_20

private noncomputable def p18_sub_22 : DagTree := DagTree.split p18_sub_18 275974563127 p18_sub_21

private noncomputable def p18_ent_23 : DagTree :=
  DagTree.entry 1884310 206160539721 275972686112 []

private noncomputable def p18_ent_24 : DagTree :=
  DagTree.entry 1884314 206160539717 275972686112 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_25 : DagTree := DagTree.split p18_ent_23 275974570422 p18_ent_24

private noncomputable def p18_ent_26 : DagTree :=
  DagTree.entry 1884814 206160539985 275972686880 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_ent_27 : DagTree :=
  DagTree.entry 1851851 206160637972 275972751904 [(1, .toTable 6)]

private noncomputable def p18_ent_28 : DagTree :=
  DagTree.entry 1855495 206160633920 275972751496 [(0, .toTable 0)]

private noncomputable def p18_sub_29 : DagTree := DagTree.split p18_ent_27 275974603755 p18_ent_28

private noncomputable def p18_sub_30 : DagTree := DagTree.split p18_ent_26 275974571694 p18_sub_29

private noncomputable def p18_sub_31 : DagTree := DagTree.split p18_sub_25 275974570426 p18_sub_30

private noncomputable def p18_sub_32 : DagTree := DagTree.split p18_sub_22 275974570414 p18_sub_31

noncomputable def p18_chunk_33 : DagTree := p18_sub_32

noncomputable def p18_node_34 : DagTree := DagTree.split p18_chunk_15 275974554043 p18_chunk_33

private noncomputable def p18_ent_35 : DagTree :=
  DagTree.entry 1855511 206160633928 275972751520 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879762455, opp0 := 206164828232, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879762455, opp0 := 206164828232, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632727, opp0 := 207234375752, next0 := 277063270560, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632727, opp0 := 207234375752, next0 := 277063270560, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_36 : DagTree :=
  DagTree.entry 1855517 206160633922 275972751520 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879762461, opp0 := 206164828226, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879762461, opp0 := 206164828226, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632733, opp0 := 207234375746, next0 := 277063270560, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18632733, opp0 := 207234375746, next0 := 277063270560, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_37 : DagTree := DagTree.split p18_ent_35 275974607031 p18_ent_36

private noncomputable def p18_ent_38 : DagTree :=
  DagTree.entry 1868183 206160621640 275972751904 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610007, opp0 := 206164815944, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610007, opp0 := 206164815944, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_39 : DagTree :=
  DagTree.entry 1868189 206160621634 275972751904 [(1, .toTable 6), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610013, opp0 := 206164815938, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610013, opp0 := 206164815938, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6062493, opp0 := 206177398850, next0 := 275993723424, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6062493, opp0 := 206177398850, next0 := 275993723424, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_40 : DagTree := DagTree.split p18_ent_38 275974620087 p18_ent_39

private noncomputable def p18_sub_41 : DagTree := DagTree.split p18_sub_37 275974607037 p18_sub_40

private noncomputable def p18_ent_42 : DagTree :=
  DagTree.entry 1869463 206160621896 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611287, opp0 := 206164816200, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611287, opp0 := 206164816200, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063767, opp0 := 207234363720, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063767, opp0 := 207234363720, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_43 : DagTree :=
  DagTree.entry 1869467 206160621892 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611291, opp0 := 206164816196, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611291, opp0 := 206164816196, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063771, opp0 := 207234363716, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063771, opp0 := 207234363716, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_44 : DagTree := DagTree.split p18_ent_42 275974622903 p18_ent_43

private noncomputable def p18_ent_45 : DagTree :=
  DagTree.entry 1869469 206160621890 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611293, opp0 := 206164816194, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611293, opp0 := 206164816194, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063773, opp0 := 207234363714, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063773, opp0 := 207234363714, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_46 : DagTree :=
  DagTree.entry 1869597 206160621762 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611421, opp0 := 206164816066, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611421, opp0 := 206164816066, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063901, opp0 := 207234363586, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6063901, opp0 := 207234363586, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_47 : DagTree :=
  DagTree.entry 1917005 206160572434 275972751520 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879823949, opp0 := 206164766738, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879823949, opp0 := 206164766738, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18694221, opp0 := 207234314258, next0 := 277063270560, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18694221, opp0 := 207234314258, next0 := 277063270560, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_48 : DagTree := DagTree.split p18_ent_46 275974623037 p18_ent_47

private noncomputable def p18_sub_49 : DagTree := DagTree.split p18_ent_45 275974622909 p18_sub_48

private noncomputable def p18_sub_50 : DagTree := DagTree.split p18_sub_44 275974622907 p18_sub_49

private noncomputable def p18_sub_51 : DagTree := DagTree.split p18_sub_41 275974620093 p18_sub_50

noncomputable def p18_chunk_52 : DagTree := p18_sub_51

private noncomputable def p18_ent_53 : DagTree :=
  DagTree.entry 1934733 206160556626 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676557, opp0 := 206164750930, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676557, opp0 := 206164750930, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129037, opp0 := 207234298450, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6129037, opp0 := 207234298450, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_54 : DagTree :=
  DagTree.entry 1934871 206160556488 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676695, opp0 := 206164750792, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676695, opp0 := 206164750792, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_55 : DagTree := DagTree.split p18_ent_53 275974688173 p18_ent_54

private noncomputable def p18_ent_56 : DagTree :=
  DagTree.entry 1934875 206160556484 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676699, opp0 := 206164750788, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676699, opp0 := 206164750788, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_57 : DagTree :=
  DagTree.entry 1934877 206160556482 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676701, opp0 := 206164750786, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676701, opp0 := 206164750786, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_58 : DagTree := DagTree.split p18_ent_56 275974688315 p18_ent_57

private noncomputable def p18_sub_59 : DagTree := DagTree.split p18_sub_55 275974688311 p18_sub_58

private noncomputable def p18_ent_60 : DagTree :=
  DagTree.entry 1934987 206160556372 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676811, opp0 := 206164750676, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676811, opp0 := 206164750676, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129291, opp0 := 207234298196, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6129291, opp0 := 207234298196, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_61 : DagTree :=
  DagTree.entry 1934989 206160556370 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676813, opp0 := 206164750674, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676813, opp0 := 206164750674, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6129293, opp0 := 207234298194, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6129293, opp0 := 207234298194, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_62 : DagTree := DagTree.split p18_ent_60 275974688427 p18_ent_61

private noncomputable def p18_ent_63 : DagTree :=
  DagTree.entry 1934997 206160556362 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676821, opp0 := 206164750666, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676821, opp0 := 206164750666, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_64 : DagTree :=
  DagTree.entry 1934998 206160556361 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676822, opp0 := 206164750665, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676822, opp0 := 206164750665, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_65 : DagTree :=
  DagTree.entry 1935002 206160556357 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075676826, opp0 := 206164750661, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075676826, opp0 := 206164750661, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_66 : DagTree := DagTree.split p18_ent_64 275974688438 p18_ent_65

private noncomputable def p18_sub_67 : DagTree := DagTree.split p18_ent_63 275974688437 p18_sub_66

private noncomputable def p18_sub_68 : DagTree := DagTree.split p18_sub_62 275974688429 p18_sub_67

private noncomputable def p18_sub_69 : DagTree := DagTree.split p18_sub_59 275974688317 p18_sub_68

noncomputable def p18_chunk_70 : DagTree := p18_sub_69

noncomputable def p18_node_71 : DagTree := DagTree.split p18_chunk_52 275974668525 p18_chunk_70

noncomputable def p18_node_72 : DagTree := DagTree.split p18_node_34 275974606991 p18_node_71

private noncomputable def p18_ent_73 : DagTree :=
  DagTree.entry 1942039 206160549320 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075683863, opp0 := 206164743624, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075683863, opp0 := 206164743624, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136343, opp0 := 206177326536, next0 := 275993724960, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6136343, opp0 := 206177326536, next0 := 275993724960, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_74 : DagTree :=
  DagTree.entry 1942043 206160549316 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075683867, opp0 := 206164743620, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075683867, opp0 := 206164743620, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136347, opp0 := 206177326532, next0 := 275993724960, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6136347, opp0 := 206177326532, next0 := 275993724960, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_75 : DagTree := DagTree.split p18_ent_73 275974695479 p18_ent_74

private noncomputable def p18_ent_76 : DagTree :=
  DagTree.entry 1942045 206160549314 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075683869, opp0 := 206164743618, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075683869, opp0 := 206164743618, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136349, opp0 := 206177326530, next0 := 275993724960, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6136349, opp0 := 206177326530, next0 := 275993724960, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_77 : DagTree :=
  DagTree.entry 1942293 206160549066 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075684117, opp0 := 206164743370, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075684117, opp0 := 206164743370, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6136597, opp0 := 206177326282, next0 := 275993724960, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6136597, opp0 := 206177326282, next0 := 275993724960, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_78 : DagTree := DagTree.split p18_ent_76 275974695485 p18_ent_77

private noncomputable def p18_sub_79 : DagTree := DagTree.split p18_sub_75 275974695483 p18_sub_78

private noncomputable def p18_ent_80 : DagTree :=
  DagTree.entry 1942805 206160548554 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075684629, opp0 := 206164742858, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075684629, opp0 := 206164742858, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_81 : DagTree :=
  DagTree.entry 1943051 206160548308 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075684875, opp0 := 206164742612, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075684875, opp0 := 206164742612, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6137355, opp0 := 207234290132, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 6137355, opp0 := 207234290132, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_82 : DagTree := DagTree.split p18_ent_80 275974696245 p18_ent_81

private noncomputable def p18_ent_83 : DagTree :=
  DagTree.entry 1945877 206160545482 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075687701, opp0 := 206164739786, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075687701, opp0 := 206164739786, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6140181, opp0 := 206177322698, next0 := 275993724960, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6140181, opp0 := 206177322698, next0 := 275993724960, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_84 : DagTree :=
  DagTree.entry 1950869 206160540490 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075692693, opp0 := 206164734794, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075692693, opp0 := 206164734794, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_85 : DagTree := DagTree.split p18_ent_83 275974699317 p18_ent_84

private noncomputable def p18_sub_86 : DagTree := DagTree.split p18_sub_82 275974696491 p18_sub_85

private noncomputable def p18_sub_87 : DagTree := DagTree.split p18_sub_79 275974695733 p18_sub_86

noncomputable def p18_chunk_88 : DagTree := p18_sub_87

private noncomputable def p18_ent_89 : DagTree :=
  DagTree.entry 1950870 206160540489 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075692694, opp0 := 206164734793, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075692694, opp0 := 206164734793, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_90 : DagTree :=
  DagTree.entry 1950874 206160540485 275972753440 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075692698, opp0 := 206164734789, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075692698, opp0 := 206164734789, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_91 : DagTree := DagTree.split p18_ent_89 275974704310 p18_ent_90

private noncomputable def p18_ent_92 : DagTree :=
  DagTree.entry 1835271 206164721856 275976819208 [(0, .toTable 6)]

private noncomputable def p18_ent_93 : DagTree :=
  DagTree.entry 1835293 206164721858 275976819232 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_94 : DagTree := DagTree.split p18_ent_92 275978654479 p18_ent_93

private noncomputable def p18_sub_95 : DagTree := DagTree.split p18_sub_91 275974704314 p18_sub_94

private noncomputable def p18_ent_96 : DagTree :=
  DagTree.entry 1835790 206164721857 275976819728 [(0, .toTable 1)]

private noncomputable def p18_ent_97 : DagTree :=
  DagTree.entry 1836317 206164722370 275976820768 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_98 : DagTree := DagTree.split p18_ent_96 275978655518 p18_ent_97

private noncomputable def p18_ent_99 : DagTree :=
  DagTree.entry 1836813 206164721874 275976820768 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_100 : DagTree :=
  DagTree.entry 1836814 206164721873 275976820768 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p18_ent_101 : DagTree :=
  DagTree.entry 1836826 206164721861 275976820768 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p18_sub_102 : DagTree := DagTree.split p18_ent_100 275978657582 p18_ent_101

private noncomputable def p18_sub_103 : DagTree := DagTree.split p18_ent_99 275978657581 p18_sub_102

private noncomputable def p18_sub_104 : DagTree := DagTree.split p18_sub_98 275978657085 p18_sub_103

private noncomputable def p18_sub_105 : DagTree := DagTree.split p18_sub_95 275978654525 p18_sub_104

noncomputable def p18_chunk_106 : DagTree := p18_sub_105

noncomputable def p18_node_107 : DagTree := DagTree.split p18_chunk_88 275974704309 p18_chunk_106

private noncomputable def p18_ent_108 : DagTree :=
  DagTree.entry 1835226 206164725765 275976823072 [(2, .toTable 6)]

private noncomputable def p18_ent_109 : DagTree :=
  DagTree.entry 1835783 206164725952 275976823816 [(0, .toTable 2)]

private noncomputable def p18_sub_110 : DagTree := DagTree.split p18_ent_108 275978658298 p18_ent_109

private noncomputable def p18_ent_111 : DagTree :=
  DagTree.entry 1839258 206164721733 275976823072 [(2, .toTable 2)]

private noncomputable def p18_ent_112 : DagTree :=
  DagTree.entry 1839371 206164721860 275976823312 [(2, .toTable 4)]

private noncomputable def p18_sub_113 : DagTree := DagTree.split p18_ent_111 275978662330 p18_ent_112

private noncomputable def p18_sub_114 : DagTree := DagTree.split p18_sub_110 275978659599 p18_sub_113

private noncomputable def p18_ent_115 : DagTree :=
  DagTree.entry 1843975 206164725960 275976832016 [(2, .toTable 6)]

private noncomputable def p18_ent_116 : DagTree :=
  DagTree.entry 1851399 206164733952 275976847432 [(0, .toTable 6)]

private noncomputable def p18_sub_117 : DagTree := DagTree.split p18_ent_115 275978675991 p18_ent_116

private noncomputable def p18_ent_118 : DagTree :=
  DagTree.entry 1855495 206164730048 275976847624 []

private noncomputable def p18_ent_119 : DagTree :=
  DagTree.entry 1855515 206164730052 275976847648 [(2, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855771, opp0 := 206181507268, next0 := 275993625120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1855771, opp0 := 206181507268, next0 := 275993625120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_120 : DagTree :=
  DagTree.entry 1855642 206164729925 275976847648 [(2, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855898, opp0 := 206181507141, next0 := 275993625120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 1855898, opp0 := 206181507141, next0 := 275993625120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_121 : DagTree := DagTree.split p18_ent_119 275978703163 p18_ent_120

private noncomputable def p18_sub_122 : DagTree := DagTree.split p18_ent_118 275978703119 p18_sub_121

private noncomputable def p18_sub_123 : DagTree := DagTree.split p18_sub_117 275978698831 p18_sub_122

private noncomputable def p18_sub_124 : DagTree := DagTree.split p18_sub_114 275978662683 p18_sub_123

noncomputable def p18_chunk_125 : DagTree := p18_sub_124

private noncomputable def p18_ent_126 : DagTree :=
  DagTree.entry 1851483 206164766724 275976880288 [(1, .toTable 1), (2, .toTable 6), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593307, opp0 := 206181543940, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1075593307, opp0 := 206181543940, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628699, opp0 := 207238508548, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18628699, opp0 := 207238508548, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_127 : DagTree :=
  DagTree.entry 1851485 206164766722 275976880288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 206164832258, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879758429, opp0 := 206164832258, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075593309, opp0 := 206181543938, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1075593309, opp0 := 206181543938, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628701, opp0 := 207238508546, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18628701, opp0 := 207238508546, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_128 : DagTree := DagTree.split p18_ent_126 275978731771 p18_ent_127

private noncomputable def p18_ent_129 : DagTree :=
  DagTree.entry 1851739 206164766852 275976880672 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_ent_130 : DagTree :=
  DagTree.entry 1851851 206164766740 275976880672 [(1, .toTable 6)]

private noncomputable def p18_sub_131 : DagTree := DagTree.split p18_ent_129 275978732411 p18_ent_130

private noncomputable def p18_sub_132 : DagTree := DagTree.split p18_sub_128 275978731773 p18_sub_131

private noncomputable def p18_ent_133 : DagTree :=
  DagTree.entry 1855495 206164762688 275976880264 [(0, .toTable 0)]

private noncomputable def p18_ent_134 : DagTree :=
  DagTree.entry 1855511 206164762696 275976880288 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879762455, opp0 := 206164828232, next0 := 550854852768, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879762455, opp0 := 206164828232, next0 := 550854852768, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075597335, opp0 := 206181539912, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1075597335, opp0 := 206181539912, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632727, opp0 := 207238504520, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18632727, opp0 := 207238504520, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_135 : DagTree := DagTree.split p18_ent_133 275978735759 p18_ent_134

private noncomputable def p18_ent_136 : DagTree :=
  DagTree.entry 1868183 206164750408 275976880672 [(1, .toTable 6), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610007, opp0 := 206164815944, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610007, opp0 := 206164815944, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_137 : DagTree :=
  DagTree.entry 1868189 206164750402 275976880672 [(1, .toTable 6), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075610013, opp0 := 206164815938, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075610013, opp0 := 206164815938, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_138 : DagTree :=
  DagTree.entry 1869463 206164750664 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611287, opp0 := 206164816200, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611287, opp0 := 206164816200, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1934999, opp0 := 207238492488, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1934999, opp0 := 207238492488, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_139 : DagTree := DagTree.split p18_ent_137 275978748861 p18_ent_138

private noncomputable def p18_sub_140 : DagTree := DagTree.split p18_ent_136 275978748855 p18_sub_139

private noncomputable def p18_sub_141 : DagTree := DagTree.split p18_sub_135 275978735799 p18_sub_140

private noncomputable def p18_sub_142 : DagTree := DagTree.split p18_sub_132 275978732523 p18_sub_141

noncomputable def p18_chunk_143 : DagTree := p18_sub_142

noncomputable def p18_node_144 : DagTree := DagTree.split p18_chunk_125 275978703290 p18_chunk_143

noncomputable def p18_node_145 : DagTree := DagTree.split p18_node_107 275978657594 p18_node_144

noncomputable def p18_node_146 : DagTree := DagTree.split p18_node_72 275974688442 p18_node_145

private noncomputable def p18_ent_147 : DagTree :=
  DagTree.entry 1869467 206164750660 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611291, opp0 := 206164816196, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611291, opp0 := 206164816196, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935003, opp0 := 207238492484, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935003, opp0 := 207238492484, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_148 : DagTree :=
  DagTree.entry 1869469 206164750658 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611293, opp0 := 206164816194, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611293, opp0 := 206164816194, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935005, opp0 := 207238492482, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935005, opp0 := 207238492482, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_149 : DagTree := DagTree.split p18_ent_147 275978751675 p18_ent_148

private noncomputable def p18_ent_150 : DagTree :=
  DagTree.entry 1869530 206164750597 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611354, opp0 := 206164816133, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611354, opp0 := 206164816133, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935066, opp0 := 207238492421, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935066, opp0 := 207238492421, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_151 : DagTree :=
  DagTree.entry 1869591 206164750536 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611415, opp0 := 206164816072, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611415, opp0 := 206164816072, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935127, opp0 := 207238492360, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935127, opp0 := 207238492360, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_152 : DagTree := DagTree.split p18_ent_150 275978751738 p18_ent_151

private noncomputable def p18_sub_153 : DagTree := DagTree.split p18_sub_149 275978751677 p18_sub_152

private noncomputable def p18_ent_154 : DagTree :=
  DagTree.entry 1869595 206164750532 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611419, opp0 := 206164816068, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611419, opp0 := 206164816068, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935131, opp0 := 207238492356, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935131, opp0 := 207238492356, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_155 : DagTree :=
  DagTree.entry 1869597 206164750530 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075611421, opp0 := 206164816066, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075611421, opp0 := 206164816066, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1935133, opp0 := 207238492354, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1935133, opp0 := 207238492354, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_156 : DagTree := DagTree.split p18_ent_154 275978751803 p18_ent_155

private noncomputable def p18_ent_157 : DagTree :=
  DagTree.entry 1872155 206164746436 275976880672 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075613979, opp0 := 206164811972, next0 := 277050688032, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075613979, opp0 := 206164811972, next0 := 277050688032, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_158 : DagTree :=
  DagTree.entry 1873179 206164746948 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075615003, opp0 := 206164812484, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075615003, opp0 := 206164812484, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1938715, opp0 := 207238488772, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1938715, opp0 := 207238488772, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_159 : DagTree := DagTree.split p18_ent_157 275978752827 p18_ent_158

private noncomputable def p18_sub_160 : DagTree := DagTree.split p18_sub_156 275978751805 p18_sub_159

private noncomputable def p18_sub_161 : DagTree := DagTree.split p18_sub_153 275978751799 p18_sub_160

noncomputable def p18_chunk_162 : DagTree := p18_sub_161

private noncomputable def p18_ent_163 : DagTree :=
  DagTree.entry 1873675 206164746452 275976882208 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075615499, opp0 := 206164811988, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1075615499, opp0 := 206164811988, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1939211, opp0 := 207238488276, next0 := 277050689568, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1939211, opp0 := 207238488276, next0 := 277050689568, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_164 : DagTree :=
  DagTree.entry 1884171 206164733956 275976880208 [(0, .toTable 6), (1, .toTable 6), (2, .toTable 6), (4, .toTable 6), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p18_sub_165 : DagTree := DagTree.split p18_ent_163 275978755883 p18_ent_164

private noncomputable def p18_ent_166 : DagTree :=
  DagTree.entry 1884174 206164733953 275976880208 [(0, .toTable 6)]

private noncomputable def p18_ent_167 : DagTree :=
  DagTree.entry 5006659 206161678976 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p18_sub_168 : DagTree := DagTree.split p18_ent_166 275978764382 p18_ent_167

private noncomputable def p18_sub_169 : DagTree := DagTree.split p18_sub_165 275978764379 p18_sub_168

private noncomputable def p18_ent_170 : DagTree :=
  DagTree.entry 5038144 206161645568 275976945793 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21815360, opp0 := 206161645569, next0 := 275993723010, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 21815360, opp0 := 206161645569, next0 := 275993723010, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5038145, opp0 := 206178422784, next0 := 275993723010, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 5038145, opp0 := 206178422784, next0 := 275993723010, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p18_ent_171 : DagTree :=
  DagTree.entry 5070934 206161612937 275976945952 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 6)]

private noncomputable def p18_sub_172 : DagTree := DagTree.split p18_ent_170 275981983937 p18_ent_171

private noncomputable def p18_ent_173 : DagTree :=
  DagTree.entry 5071169 206161613440 275976946690 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_174 : DagTree :=
  DagTree.entry 5071171 206161614464 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p18_ent_175 : DagTree :=
  DagTree.entry 5072193 206161613442 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p18_sub_176 : DagTree := DagTree.split p18_ent_174 275982018887 p18_ent_175

private noncomputable def p18_sub_177 : DagTree := DagTree.split p18_ent_173 275982017859 p18_sub_176

private noncomputable def p18_sub_178 : DagTree := DagTree.split p18_sub_172 275982016886 p18_sub_177

private noncomputable def p18_sub_179 : DagTree := DagTree.split p18_sub_169 275981954375 p18_sub_178

noncomputable def p18_chunk_180 : DagTree := p18_sub_179

noncomputable def p18_node_181 : DagTree := DagTree.split p18_chunk_162 275978755387 p18_chunk_180

private noncomputable def p18_ent_182 : DagTree :=
  DagTree.entry 5072194 206161613441 275976947716 [(4, .toTable 4), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toMirror 6)]

private noncomputable def p18_ent_183 : DagTree :=
  DagTree.entry 6029594 206160527557 275976819232 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6033690, opp0 := 206177304773, next0 := 275993600544, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6033690, opp0 := 206177304773, next0 := 275993600544, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_sub_184 : DagTree := DagTree.split p18_ent_182 275982019910 p18_ent_183

private noncomputable def p18_ent_185 : DagTree :=
  DagTree.entry 6031114 206160527573 275976820768 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6035210, opp0 := 206177304789, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6035210, opp0 := 206177304789, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p18_ent_186 : DagTree :=
  DagTree.entry 6031122 206160527565 275976820768 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22808338, opp0 := 206160531661, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22808338, opp0 := 206160531661, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6035218, opp0 := 206177304781, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6035218, opp0 := 206177304781, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 6)]

private noncomputable def p18_sub_187 : DagTree := DagTree.split p18_ent_185 275982851882 p18_ent_186

private noncomputable def p18_sub_188 : DagTree := DagTree.split p18_sub_184 275982848826 p18_sub_187

private noncomputable def p18_ent_189 : DagTree :=
  DagTree.entry 6029965 206160531794 275976823840 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807181, opp0 := 206160532818, next0 := 275993602080, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22807181, opp0 := 206160532818, next0 := 275993602080, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p18_ent_190 : DagTree :=
  DagTree.entry 6033690 206160528069 275976823840 [(2, .toTable 2)]

private noncomputable def p18_sub_191 : DagTree := DagTree.split p18_ent_189 275982853805 p18_ent_190

private noncomputable def p18_ent_192 : DagTree :=
  DagTree.entry 6034699 206160536276 275976833056 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6051083, opp0 := 206177313492, next0 := 275993626656, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 6051083, opp0 := 206177313492, next0 := 275993626656, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toTable 6)]

private noncomputable def p18_ent_193 : DagTree :=
  DagTree.entry 6046347 206160539988 275976848416 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_ent_194 : DagTree :=
  DagTree.entry 6046349 206160539986 275976848416 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_sub_195 : DagTree := DagTree.split p18_ent_193 275982894763 p18_ent_194

private noncomputable def p18_sub_196 : DagTree := DagTree.split p18_ent_192 275982867755 p18_sub_195

private noncomputable def p18_sub_197 : DagTree := DagTree.split p18_sub_191 275982857530 p18_sub_196

private noncomputable def p18_sub_198 : DagTree := DagTree.split p18_sub_188 275982851890 p18_sub_197

noncomputable def p18_chunk_199 : DagTree := p18_sub_198

private noncomputable def p18_ent_200 : DagTree :=
  DagTree.entry 6046410 206160539925 275976848416 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_ent_201 : DagTree :=
  DagTree.entry 6050074 206160536261 275976848416 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_sub_202 : DagTree := DagTree.split p18_ent_200 275982894826 p18_ent_201

private noncomputable def p18_ent_203 : DagTree :=
  DagTree.entry 6049933 206160568658 275976880672 [(1, .toTable 4), (2, .toTable 4), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_204 : DagTree :=
  DagTree.entry 6062235 206160621636 275976945952 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22839451, opp0 := 206160621892, next0 := 275993723424, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 22839451, opp0 := 206160621892, next0 := 275993723424, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_205 : DagTree := DagTree.split p18_ent_203 275982930605 p18_ent_204

private noncomputable def p18_sub_206 : DagTree := DagTree.split p18_sub_202 275982898490 p18_sub_205

private noncomputable def p18_ent_207 : DagTree :=
  DagTree.entry 1335367 206177833088 275989430536 []

private noncomputable def p18_ent_208 : DagTree :=
  DagTree.entry 1835022 206177304577 275989401680 [(0, .toTable 6)]

private noncomputable def p18_sub_209 : DagTree := DagTree.split p18_ent_207 275990765903 p18_ent_208

private noncomputable def p18_ent_210 : DagTree :=
  DagTree.entry 1835094 206177304585 275989401760 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 6), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_211 : DagTree :=
  DagTree.entry 1835098 206177304581 275989401760 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 6), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_212 : DagTree :=
  DagTree.entry 1835790 206177304769 275989402640 [(0, .toTable 1)]

private noncomputable def p18_sub_213 : DagTree := DagTree.split p18_ent_211 275991236858 p18_ent_212

private noncomputable def p18_sub_214 : DagTree := DagTree.split p18_ent_210 275991236854 p18_sub_213

private noncomputable def p18_sub_215 : DagTree := DagTree.split p18_sub_209 275991236702 p18_sub_214

private noncomputable def p18_sub_216 : DagTree := DagTree.split p18_sub_206 275983008187 p18_sub_215

noncomputable def p18_chunk_217 : DagTree := p18_sub_216

noncomputable def p18_node_218 : DagTree := DagTree.split p18_chunk_199 275982894765 p18_chunk_217

noncomputable def p18_node_219 : DagTree := DagTree.split p18_node_181 275982019909 p18_node_218

private noncomputable def p18_ent_220 : DagTree :=
  DagTree.entry 1836814 206177304785 275989403680 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p18_ent_221 : DagTree :=
  DagTree.entry 1836826 206177304773 275989403680 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p18_sub_222 : DagTree := DagTree.split p18_ent_220 275991240494 p18_ent_221

private noncomputable def p18_ent_223 : DagTree :=
  DagTree.entry 1836874 206177304725 275989403680 [(3, .toTable 6), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p18_ent_224 : DagTree :=
  DagTree.entry 1856202 206177313045 275989431328 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075598026, opp0 := 206181507349, next0 := 277067367456, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1075598026, opp0 := 206181507349, next0 := 277067367456, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1857226, opp0 := 207251054869, next0 := 277063174176, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1857226, opp0 := 207251054869, next0 := 277063174176, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_225 : DagTree := DagTree.split p18_ent_223 275991240554 p18_ent_224

private noncomputable def p18_sub_226 : DagTree := DagTree.split p18_sub_222 275991240506 p18_sub_225

private noncomputable def p18_ent_227 : DagTree :=
  DagTree.entry 1889482 206177313557 275989465120 [(4, .toTable 4)]

private noncomputable def p18_ent_228 : DagTree :=
  DagTree.entry 1835214 206181498897 275993596192 [(1, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 50))), (6, .toTable 6)]

private noncomputable def p18_sub_229 : DagTree := DagTree.split p18_ent_227 275991354602 p18_ent_228

private noncomputable def p18_ent_230 : DagTree :=
  DagTree.entry 1835726 206181499153 275993596960 [(1, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_231 : DagTree :=
  DagTree.entry 1835854 206181499025 275993596960 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (6, .toTable 6)]

private noncomputable def p18_ent_232 : DagTree :=
  DagTree.entry 1839822 206181500177 275993602080 [(2, .toTable 6)]

private noncomputable def p18_sub_233 : DagTree := DagTree.split p18_ent_231 275995432814 p18_ent_232

private noncomputable def p18_sub_234 : DagTree := DagTree.split p18_ent_230 275995432686 p18_sub_233

private noncomputable def p18_sub_235 : DagTree := DagTree.split p18_sub_229 275995431406 p18_sub_234

private noncomputable def p18_sub_236 : DagTree := DagTree.split p18_sub_226 275991287530 p18_sub_235

noncomputable def p18_chunk_237 : DagTree := p18_sub_236

private noncomputable def p18_ent_238 : DagTree :=
  DagTree.entry 1839950 206181500049 275993602080 []

private noncomputable def p18_ent_239 : DagTree :=
  DagTree.entry 1840910 206181499089 275993602080 []

private noncomputable def p18_sub_240 : DagTree := DagTree.split p18_ent_238 275995442030 p18_ent_239

private noncomputable def p18_ent_241 : DagTree :=
  DagTree.entry 1840922 206181499077 275993602080 []

private noncomputable def p18_ent_242 : DagTree :=
  DagTree.entry 6050970 206177313605 275993626656 [(4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083738, opp0 := 207251055429, next0 := 277067401248, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 6083738, opp0 := 207251055429, next0 := 277067401248, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_243 : DagTree := DagTree.split p18_ent_241 275995443002 p18_ent_242

private noncomputable def p18_sub_244 : DagTree := DagTree.split p18_sub_240 275995442990 p18_sub_243

private noncomputable def p18_ent_245 : DagTree :=
  DagTree.entry 18112512 206158958592 275987333185 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 4), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 5 (C4Expr.staticThreat (.steady 24))), (6, .toMirror 6)]

private noncomputable def p18_ent_246 : DagTree :=
  DagTree.entry 18116608 206158987328 275987366017 [(5, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p18_sub_247 : DagTree := DagTree.split p18_ent_245 276005445697 p18_ent_246

private noncomputable def p18_ent_248 : DagTree :=
  DagTree.entry 18145280 206158958593 275987365954 [(2, .toTable 4)]

private noncomputable def p18_ent_249 : DagTree :=
  DagTree.entry 18145280 206161055744 275989463105 [(2, .toTable 4)]

private noncomputable def p18_ent_250 : DagTree :=
  DagTree.entry 18616326 206160535617 275989414024 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p18_sub_251 : DagTree := DagTree.split p18_ent_249 276007608385 p18_ent_250

private noncomputable def p18_sub_252 : DagTree := DagTree.split p18_ent_248 276005511234 p18_sub_251

private noncomputable def p18_sub_253 : DagTree := DagTree.split p18_sub_247 276005482625 p18_sub_252

private noncomputable def p18_sub_254 : DagTree := DagTree.split p18_sub_244 275999677626 p18_sub_253

noncomputable def p18_chunk_255 : DagTree := p18_sub_254

noncomputable def p18_node_256 : DagTree := DagTree.split p18_chunk_237 275995441902 p18_chunk_255

private noncomputable def p18_ent_257 : DagTree :=
  DagTree.entry 18628747 206160539732 275989430560 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629003, opp0 := 206164734036, next0 := 275993625120, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 18629003, opp0 := 206164734036, next0 := 275993625120, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18629003, opp0 := 207234281556, next0 := 277063172640, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18629003, opp0 := 207234281556, next0 := 277063172640, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_258 : DagTree :=
  DagTree.entry 18632705 206160568384 275989463170 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p18_sub_259 : DagTree := DagTree.split p18_ent_257 276008059307 p18_ent_258

private noncomputable def p18_ent_260 : DagTree :=
  DagTree.entry 18632730 206160568389 275989463200 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p18_ent_261 : DagTree :=
  DagTree.entry 18632715 206160568516 275989463312 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p18_sub_262 : DagTree := DagTree.split p18_ent_260 276008095930 p18_ent_261

private noncomputable def p18_sub_263 : DagTree := DagTree.split p18_sub_259 276008095875 p18_sub_262

private noncomputable def p18_ent_264 : DagTree :=
  DagTree.entry 18666634 206160536405 275989465120 []

private noncomputable def p18_ent_265 : DagTree :=
  DagTree.entry 18632858 206160633925 275989528864 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18633114, opp0 := 207234375749, next0 := 277063270944, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 18633114, opp0 := 207234375749, next0 := 277063270944, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_266 : DagTree := DagTree.split p18_ent_264 276008131754 p18_ent_265

private noncomputable def p18_ent_267 : DagTree :=
  DagTree.entry 18616587 206164730052 275993608720 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p18_ent_268 : DagTree :=
  DagTree.entry 18632705 206164729920 275993624706 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p18_ent_269 : DagTree :=
  DagTree.entry 18632730 206164729925 275993624736 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p18_sub_270 : DagTree := DagTree.split p18_ent_268 276012257411 p18_ent_269

private noncomputable def p18_sub_271 : DagTree := DagTree.split p18_ent_267 276012225307 p18_sub_270

private noncomputable def p18_sub_272 : DagTree := DagTree.split p18_sub_266 276008161722 p18_sub_271

private noncomputable def p18_sub_273 : DagTree := DagTree.split p18_sub_263 276008096027 p18_sub_272

noncomputable def p18_chunk_274 : DagTree := p18_sub_273

private noncomputable def p18_ent_275 : DagTree :=
  DagTree.entry 18632717 206164762690 275993657488 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632733, opp0 := 207238504514, next0 := 277067399328, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18632733, opp0 := 207238504514, next0 := 277067399328, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_276 : DagTree :=
  DagTree.entry 18632731 206164762820 275993657632 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632987, opp0 := 207238504644, next0 := 277067399712, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18632987, opp0 := 207238504644, next0 := 277067399712, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_277 : DagTree := DagTree.split p18_ent_275 276012290205 p18_ent_276

private noncomputable def p18_ent_278 : DagTree :=
  DagTree.entry 18632858 206164762693 275993657632 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18633114, opp0 := 207238504517, next0 := 277067399712, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18633114, opp0 := 207238504517, next0 := 277067399712, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_279 : DagTree :=
  DagTree.entry 21815360 206161645696 275993723137 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21815616, opp0 := 206161645697, next0 := 275993723394, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 21815616, opp0 := 206161645697, next0 := 275993723394, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21815361, opp0 := 207235387520, next0 := 277067464962, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 21815361, opp0 := 207235387520, next0 := 277067464962, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p18_sub_280 : DagTree := DagTree.split p18_ent_278 276012290490 p18_ent_279

private noncomputable def p18_sub_281 : DagTree := DagTree.split p18_sub_277 276012290363 p18_sub_280

private noncomputable def p18_ent_282 : DagTree :=
  DagTree.entry 22814995 206160532172 275993609248 [(1, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_283 : DagTree :=
  DagTree.entry 22827149 206160569170 275993658400 [(5, .toTable 6)]

private noncomputable def p18_sub_284 : DagTree := DagTree.split p18_ent_282 276016424243 p18_ent_283

private noncomputable def p18_ent_285 : DagTree :=
  DagTree.entry 22827149 206160634194 275993723424 []

private noncomputable def p18_ent_286 : DagTree :=
  DagTree.entry 1835926 206210859081 276022957088 [(1, .toTable 2)]

private noncomputable def p18_ent_287 : DagTree :=
  DagTree.entry 1840022 206210860105 276022962208 []

private noncomputable def p18_sub_288 : DagTree := DagTree.split p18_ent_286 276024793014 p18_ent_287

private noncomputable def p18_sub_289 : DagTree := DagTree.split p18_ent_285 276016550573 p18_sub_288

private noncomputable def p18_sub_290 : DagTree := DagTree.split p18_sub_284 276016485549 p18_sub_289

private noncomputable def p18_sub_291 : DagTree := DagTree.split p18_sub_281 276015538497 p18_sub_290

noncomputable def p18_chunk_292 : DagTree := p18_sub_291

noncomputable def p18_node_293 : DagTree := DagTree.split p18_chunk_274 276012257466 p18_chunk_292

noncomputable def p18_node_294 : DagTree := DagTree.split p18_node_256 276008030350 p18_node_293

noncomputable def p18_node_295 : DagTree := DagTree.split p18_node_219 275991238430 p18_node_294

noncomputable def p18_node_296 : DagTree := DagTree.split p18_node_146 275978751671 p18_node_295

private noncomputable def p18_ent_297 : DagTree :=
  DagTree.entry 1840534 206210859593 276022962208 []

private noncomputable def p18_ent_298 : DagTree :=
  DagTree.entry 1840910 206210859217 276022962208 []

private noncomputable def p18_sub_299 : DagTree := DagTree.split p18_ent_297 276024802742 p18_ent_298

private noncomputable def p18_ent_300 : DagTree :=
  DagTree.entry 1840922 206210859205 276022962208 []

private noncomputable def p18_ent_301 : DagTree :=
  DagTree.entry 1835470 206215053329 276027150880 [(1, .toTable 1)]

private noncomputable def p18_sub_302 : DagTree := DagTree.split p18_ent_300 276024803130 p18_ent_301

private noncomputable def p18_sub_303 : DagTree := DagTree.split p18_sub_299 276024803118 p18_sub_302

private noncomputable def p18_ent_304 : DagTree :=
  DagTree.entry 1836494 206215053841 276027152416 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_305 : DagTree :=
  DagTree.entry 1836878 206215053457 276027152416 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p18_sub_306 : DagTree := DagTree.split p18_ent_304 276028988910 p18_ent_305

private noncomputable def p18_ent_307 : DagTree :=
  DagTree.entry 1839822 206215053585 276027155488 [(2, .toTable 4)]

private noncomputable def p18_ent_308 : DagTree :=
  DagTree.entry 6031130 206210859205 276027152416 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p18_sub_309 : DagTree := DagTree.split p18_ent_307 276028995310 p18_ent_308

private noncomputable def p18_sub_310 : DagTree := DagTree.split p18_sub_306 276028989294 p18_sub_309

private noncomputable def p18_sub_311 : DagTree := DagTree.split p18_sub_303 276028986350 p18_sub_310

noncomputable def p18_chunk_312 : DagTree := p18_sub_311

private noncomputable def p18_ent_313 : DagTree :=
  DagTree.entry 6083738 206210868037 276027213856 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192602, opp0 := 206210933573, next0 := 276094388256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73192602, opp0 := 206210933573, next0 := 276094388256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_314 : DagTree :=
  DagTree.entry 18145344 206194610176 276023017601 [(2, .toTable 3)]

private noncomputable def p18_sub_315 : DagTree := DagTree.split p18_ent_313 276033297594 p18_ent_314

private noncomputable def p18_ent_316 : DagTree :=
  DagTree.entry 18629003 206194094164 276022985248 []

private noncomputable def p18_ent_317 : DagTree :=
  DagTree.entry 20209664 206192513024 276022984769 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 4), (3, .toTable 2), (4, .toTable 1), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p18_sub_318 : DagTree := DagTree.split p18_ent_316 276041614251 p18_ent_317

private noncomputable def p18_sub_319 : DagTree := DagTree.split p18_sub_315 276041162945 p18_sub_318

private noncomputable def p18_ent_320 : DagTree :=
  DagTree.entry 20209665 206192513088 276022984834 [(1, .toTable 1)]

private noncomputable def p18_ent_321 : DagTree :=
  DagTree.entry 20209921 206192513216 276022985218 [(4, .toTable 0)]

private noncomputable def p18_sub_322 : DagTree := DagTree.split p18_ent_320 276043194499 p18_ent_321

private noncomputable def p18_ent_323 : DagTree :=
  DagTree.entry 20242432 206192513025 276023017538 [(2, .toTable 4)]

private noncomputable def p18_ent_324 : DagTree :=
  DagTree.entry 20242432 206196707328 276027211841 [(2, .toTable 1)]

private noncomputable def p18_ent_325 : DagTree :=
  DagTree.entry 20242496 206196772864 276027277441 [(0, .toTable 0), (1, .toTable 4), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p18_sub_326 : DagTree := DagTree.split p18_ent_324 276047454273 p18_ent_325

private noncomputable def p18_sub_327 : DagTree := DagTree.split p18_ent_323 276043259970 p18_sub_326

private noncomputable def p18_sub_328 : DagTree := DagTree.split p18_sub_322 276043195139 p18_sub_327

private noncomputable def p18_sub_329 : DagTree := DagTree.split p18_sub_319 276043194433 p18_sub_328

noncomputable def p18_chunk_330 : DagTree := p18_sub_329

noncomputable def p18_node_331 : DagTree := DagTree.split p18_chunk_312 276033183546 p18_chunk_330

private noncomputable def p18_ent_332 : DagTree :=
  DagTree.entry 20242498 206196772865 276027277444 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_333 : DagTree :=
  DagTree.entry 20242506 206196772869 276027277456 [(0, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p18_sub_334 : DagTree := DagTree.split p18_ent_332 276047519942 p18_ent_333

private noncomputable def p18_ent_335 : DagTree :=
  DagTree.entry 20242634 206196772885 276027277600 []

private noncomputable def p18_ent_336 : DagTree :=
  DagTree.entry 20242754 206196772993 276027277828 []

private noncomputable def p18_sub_337 : DagTree := DagTree.split p18_ent_335 276047520234 p18_ent_336

private noncomputable def p18_sub_338 : DagTree := DagTree.split p18_sub_334 276047519962 p18_sub_337

private noncomputable def p18_ent_339 : DagTree :=
  DagTree.entry 22323521 206194626688 276027212290 [(0, .toTable 2)]

private noncomputable def p18_ent_340 : DagTree :=
  DagTree.entry 22339648 206194675712 276027277441 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274900246592, opp0 := 206194675713, next0 := 550905184386, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 274900246592, opp0 := 206194675713, next0 := 550905184386, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p18_sub_341 : DagTree := DagTree.split p18_ent_339 276049535811 p18_ent_340

private noncomputable def p18_ent_342 : DagTree :=
  DagTree.entry 22389057 206194626690 276027277828 [(1, .toTable 4), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_343 : DagTree :=
  DagTree.entry 22389188 206194627075 276027278344 [(0, .toTable 0)]

private noncomputable def p18_ent_344 : DagTree :=
  DagTree.entry 22389204 206194627083 276027278368 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274900296148, opp0 := 206194628107, next0 := 550905186336, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 274900296148, opp0 := 206194628107, next0 := 550905186336, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_345 : DagTree := DagTree.split p18_ent_343 276049667532 p18_ent_344

private noncomputable def p18_sub_346 : DagTree := DagTree.split p18_ent_342 276049666885 p18_sub_345

private noncomputable def p18_sub_347 : DagTree := DagTree.split p18_sub_341 276049617089 p18_sub_346

private noncomputable def p18_sub_348 : DagTree := DagTree.split p18_sub_338 276047520582 p18_sub_347

noncomputable def p18_chunk_349 : DagTree := p18_sub_348

private noncomputable def p18_ent_350 : DagTree :=
  DagTree.entry 34877504 206175731713 276020871298 [(0, .toTable 4), (1, .toTable 0), (2, .toTable 3), (3, .toTable 4), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_351 : DagTree :=
  DagTree.entry 34877506 206175731841 276020871428 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_sub_352 : DagTree := DagTree.split p18_ent_350 276055748802 p18_ent_351

private noncomputable def p18_ent_353 : DagTree :=
  DagTree.entry 34877514 206175731845 276020871440 [(1, .toTable 2)]

private noncomputable def p18_ent_354 : DagTree :=
  DagTree.entry 34877764 206175731843 276020871688 []

private noncomputable def p18_sub_355 : DagTree := DagTree.split p18_ent_353 276055748954 p18_ent_354

private noncomputable def p18_sub_356 : DagTree := DagTree.split p18_sub_352 276055748934 p18_sub_355

private noncomputable def p18_ent_357 : DagTree :=
  DagTree.entry 34886234 206175740293 276020888608 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_358 : DagTree :=
  DagTree.entry 34886360 206175740167 276020888608 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 207249481991, next0 := 277161739296, footprint := 66, threats := ⟨206158430400, 514, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 207249481991, next0 := 277161739296, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_359 : DagTree := DagTree.split p18_ent_357 276055774842 p18_ent_358

private noncomputable def p18_ent_360 : DagTree :=
  DagTree.entry 34893890 206175732097 276020888068 [(2, .toTable 4)]

private noncomputable def p18_ent_361 : DagTree :=
  DagTree.entry 34893898 206175732101 276020888080 [(2, .toTable 4)]

private noncomputable def p18_ent_362 : DagTree :=
  DagTree.entry 34918464 206175739905 276020920450 [(5, .toTable 4)]

private noncomputable def p18_sub_363 : DagTree := DagTree.split p18_ent_361 276055781978 p18_ent_362

private noncomputable def p18_sub_364 : DagTree := DagTree.split p18_ent_360 276055781958 p18_sub_363

private noncomputable def p18_sub_365 : DagTree := DagTree.split p18_sub_359 276055774968 p18_sub_364

private noncomputable def p18_sub_366 : DagTree := DagTree.split p18_sub_356 276055749452 p18_sub_365

noncomputable def p18_chunk_367 : DagTree := p18_sub_366

noncomputable def p18_node_368 : DagTree := DagTree.split p18_chunk_349 276049667572 p18_chunk_367

noncomputable def p18_node_369 : DagTree := DagTree.split p18_node_331 276047519937 p18_node_368

private noncomputable def p18_ent_370 : DagTree :=
  DagTree.entry 34370368 206178386049 276023018498 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toMirror 6), (2, .toMirror 6), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toMirror 6)]

private noncomputable def p18_ent_371 : DagTree :=
  DagTree.entry 34370819 206178386624 276023019524 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_372 : DagTree := DagTree.split p18_ent_370 276057388866 p18_ent_371

private noncomputable def p18_ent_373 : DagTree :=
  DagTree.entry 34432321 206178390656 276023085058 [(0, .toTable 3), (3, .toTable 0), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p18_ent_374 : DagTree :=
  DagTree.entry 34885978 206177837189 276022985248 [(4, .toTable 2)]

private noncomputable def p18_sub_375 : DagTree := DagTree.split p18_ent_373 276057517379 p18_ent_374

private noncomputable def p18_sub_376 : DagTree := DagTree.split p18_sub_372 276057390343 p18_sub_375

private noncomputable def p18_ent_377 : DagTree :=
  DagTree.entry 34893890 206177828993 276022984964 [(2, .toTable 1)]

private noncomputable def p18_ent_378 : DagTree :=
  DagTree.entry 34894146 206177861761 276023017988 []

private noncomputable def p18_sub_379 : DagTree := DagTree.split p18_ent_377 276057878854 p18_ent_378

private noncomputable def p18_ent_380 : DagTree :=
  DagTree.entry 34919002 206177837445 276023018528 []

private noncomputable def p18_ent_381 : DagTree :=
  DagTree.entry 34919128 206177837319 276023018528 []

private noncomputable def p18_ent_382 : DagTree :=
  DagTree.entry 36442176 206176256001 276022960258 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (1, .toMirror 6), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110184000, opp0 := 206180450305, next0 := 277100896386, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1110184000, opp0 := 206180450305, next0 := 277100896386, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110184000, opp0 := 206243364865, next0 := 277163810946, footprint := 72, threats := ⟨206159216640, 2130442, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1110184000, opp0 := 206243364865, next0 := 277163810946, footprint := 55, threats := ⟨3271569603, 6125013, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_sub_383 : DagTree := DagTree.split p18_ent_381 276057937656 p18_ent_382

private noncomputable def p18_sub_384 : DagTree := DagTree.split p18_ent_380 276057937530 p18_sub_383

private noncomputable def p18_sub_385 : DagTree := DagTree.split p18_sub_379 276057912134 p18_sub_384

private noncomputable def p18_sub_386 : DagTree := DagTree.split p18_sub_376 276057871226 p18_sub_385

noncomputable def p18_chunk_387 : DagTree := p18_sub_386

private noncomputable def p18_ent_388 : DagTree :=
  DagTree.entry 36442182 206176264321 276022968584 [(0, .toTable 6), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_ent_389 : DagTree :=
  DagTree.entry 36442202 206176264325 276022968608 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_390 : DagTree := DagTree.split p18_ent_388 276059410766 p18_ent_389

private noncomputable def p18_ent_391 : DagTree :=
  DagTree.entry 36442190 206176264577 276022968848 [(0, .toTable 6)]

private noncomputable def p18_ent_392 : DagTree :=
  DagTree.entry 36443214 206176265089 276022970384 [(0, .toTable 6)]

private noncomputable def p18_sub_393 : DagTree := DagTree.split p18_ent_391 276059411038 p18_ent_392

private noncomputable def p18_sub_394 : DagTree := DagTree.split p18_sub_390 276059410810 p18_sub_393

private noncomputable def p18_ent_395 : DagTree :=
  DagTree.entry 36442190 206176280705 276022984976 [(0, .toTable 6)]

private noncomputable def p18_ent_396 : DagTree :=
  DagTree.entry 36442458 206176280709 276022985248 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110184282, opp0 := 206180475013, next0 := 277100921376, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1110184282, opp0 := 206180475013, next0 := 277100921376, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110184282, opp0 := 206243389573, next0 := 277163835936, footprint := 72, threats := ⟨206159216640, 2130432, 524289, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1110184282, opp0 := 206243389573, next0 := 277163835936, footprint := 55, threats := ⟨3271569603, 6125023, 274626, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_397 : DagTree := DagTree.split p18_ent_395 276059427166 p18_ent_396

private noncomputable def p18_ent_398 : DagTree :=
  DagTree.entry 36458586 206176264581 276022985248 [(1, .toTable 1)]

private noncomputable def p18_ent_399 : DagTree :=
  DagTree.entry 36459610 206176265093 276022986784 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110201434, opp0 := 206180459397, next0 := 277100922912, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1110201434, opp0 := 206180459397, next0 := 277100922912, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110201434, opp0 := 206243373957, next0 := 277163837472, footprint := 72, threats := ⟨206159216640, 2130432, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1110201434, opp0 := 206243373957, next0 := 277163837472, footprint := 55, threats := ⟨3271569603, 6125023, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_400 : DagTree :=
  DagTree.entry 36466945 206176289472 276023018498 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toTable 5), (2, .toTable 5), (3, .toTable 5), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (6, .toMirror 6)]

private noncomputable def p18_sub_401 : DagTree := DagTree.split p18_ent_399 276059446394 p18_ent_400

private noncomputable def p18_sub_402 : DagTree := DagTree.split p18_ent_398 276059443834 p18_sub_401

private noncomputable def p18_sub_403 : DagTree := DagTree.split p18_sub_397 276059427706 p18_sub_402

private noncomputable def p18_sub_404 : DagTree := DagTree.split p18_sub_394 276059413598 p18_sub_403

noncomputable def p18_chunk_405 : DagTree := p18_sub_404

noncomputable def p18_node_406 : DagTree := DagTree.split p18_chunk_387 276059402434 p18_chunk_405

private noncomputable def p18_ent_407 : DagTree :=
  DagTree.entry 36466966 206176289481 276023018528 [(1, .toTable 5), (2, .toTable 5), (3, .toTable 6), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_408 : DagTree :=
  DagTree.entry 36507726 206176313473 276023083280 [(0, .toTable 6)]

private noncomputable def p18_sub_409 : DagTree := DagTree.split p18_ent_407 276059485494 p18_ent_408

private noncomputable def p18_ent_410 : DagTree :=
  DagTree.entry 36507994 206176313477 276023083552 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 103616858, opp0 := 206180507781, next0 := 276094386720, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 103616858, opp0 := 206180507781, next0 := 276094386720, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1110249818, opp0 := 206243422341, next0 := 277163934240, footprint := 72, threats := ⟨206159216640, 2130432, 524289, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 1110249818, opp0 := 206243422341, next0 := 277163934240, footprint := 55, threats := ⟨3271569603, 6125023, 274626, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_411 : DagTree :=
  DagTree.entry 36974656 206175748097 276022984834 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_sub_412 : DagTree := DagTree.split p18_ent_410 276059591546 p18_ent_411

private noncomputable def p18_sub_413 : DagTree := DagTree.split p18_sub_409 276059591006 p18_sub_412

private noncomputable def p18_ent_414 : DagTree :=
  DagTree.entry 36974660 206175748099 276022984840 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toMirror 6)]

private noncomputable def p18_ent_415 : DagTree :=
  DagTree.entry 36974676 206175748107 276022984864 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (5, .toTable 3), (6, .toTable 6)]

private noncomputable def p18_sub_416 : DagTree := DagTree.split p18_ent_414 276059959500 p18_ent_415

private noncomputable def p18_ent_417 : DagTree :=
  DagTree.entry 36974658 206175748225 276022984964 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 4), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_418 : DagTree :=
  DagTree.entry 36974666 206175748229 276022984976 [(1, .toTable 1)]

private noncomputable def p18_ent_419 : DagTree :=
  DagTree.entry 36974668 206175748227 276022984976 [(1, .toTable 1)]

private noncomputable def p18_sub_420 : DagTree := DagTree.split p18_ent_418 276059959642 p18_ent_419

private noncomputable def p18_sub_421 : DagTree := DagTree.split p18_ent_417 276059959622 p18_sub_420

private noncomputable def p18_sub_422 : DagTree := DagTree.split p18_sub_416 276059959540 p18_sub_421

private noncomputable def p18_sub_423 : DagTree := DagTree.split p18_sub_413 276059959490 p18_sub_422

noncomputable def p18_chunk_424 : DagTree := p18_sub_423

private noncomputable def p18_ent_425 : DagTree :=
  DagTree.entry 36975170 206175748481 276022985732 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_ent_426 : DagTree :=
  DagTree.entry 36975178 206175748485 276022985744 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_sub_427 : DagTree := DagTree.split p18_ent_425 276059960902 p18_ent_426

private noncomputable def p18_ent_428 : DagTree :=
  DagTree.entry 36975180 206175748483 276022985744 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_429 : DagTree :=
  DagTree.entry 36974668 206175780867 276023017616 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_sub_430 : DagTree := DagTree.split p18_ent_428 276059960924 p18_ent_429

private noncomputable def p18_sub_431 : DagTree := DagTree.split p18_sub_427 276059960922 p18_sub_430

private noncomputable def p18_ent_432 : DagTree :=
  DagTree.entry 37007444 206175748235 276023017760 [(5, .toTable 3)]

private noncomputable def p18_ent_433 : DagTree :=
  DagTree.entry 34371392 206182580353 276027213826 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_434 : DagTree := DagTree.split p18_ent_432 276060025204 p18_ent_433

private noncomputable def p18_ent_435 : DagTree :=
  DagTree.entry 34432323 206182584960 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_436 : DagTree :=
  DagTree.entry 34436355 206182580928 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_437 : DagTree :=
  DagTree.entry 34436418 206182580865 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_438 : DagTree := DagTree.split p18_ent_436 276061715719 p18_ent_437

private noncomputable def p18_sub_439 : DagTree := DagTree.split p18_ent_435 276061711687 p18_sub_438

private noncomputable def p18_sub_440 : DagTree := DagTree.split p18_sub_434 276061585218 p18_sub_439

private noncomputable def p18_sub_441 : DagTree := DagTree.split p18_sub_431 276059992284 p18_sub_440

noncomputable def p18_chunk_442 : DagTree := p18_sub_441

noncomputable def p18_node_443 : DagTree := DagTree.split p18_chunk_424 276059959644 p18_chunk_442

noncomputable def p18_node_444 : DagTree := DagTree.split p18_node_406 276059485443 p18_node_443

noncomputable def p18_node_445 : DagTree := DagTree.split p18_node_369 276055838914 p18_node_444

private noncomputable def p18_ent_446 : DagTree :=
  DagTree.entry 36442190 206180458625 276027162896 [(0, .toTable 6)]

private noncomputable def p18_ent_447 : DagTree :=
  DagTree.entry 36468052 206180483723 276027213856 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 103576916, opp0 := 206180549259, next0 := 276094388256, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 103576916, opp0 := 206180549259, next0 := 276094388256, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36533588, opp0 := 206247592587, next0 := 276094388256, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 36533588, opp0 := 206247592587, next0 := 276094388256, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_448 : DagTree := DagTree.split p18_ent_446 276063605086 p18_ent_447

private noncomputable def p18_ent_449 : DagTree :=
  DagTree.entry 36974658 206179942401 276027179140 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p18_ent_450 : DagTree :=
  DagTree.entry 36974666 206179942405 276027179152 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_sub_451 : DagTree := DagTree.split p18_ent_449 276064153798 p18_ent_450

private noncomputable def p18_sub_452 : DagTree := DagTree.split p18_sub_448 276063681908 p18_sub_451

private noncomputable def p18_ent_453 : DagTree :=
  DagTree.entry 36974668 206179942403 276027179152 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_454 : DagTree :=
  DagTree.entry 36974662 206179942529 276027179272 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881606, opp0 := 207253684353, next0 := 551978828040, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914881606, opp0 := 207253684353, next0 := 551978828040, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_sub_455 : DagTree := DagTree.split p18_ent_453 276064153820 p18_ent_454

private noncomputable def p18_ent_456 : DagTree :=
  DagTree.entry 36974678 206179942537 276027179296 [(1, .toTable 1), (2, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881622, opp0 := 207253684361, next0 := 551978828064, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 274914881622, opp0 := 207253684361, next0 := 551978828064, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_457 : DagTree :=
  DagTree.entry 36975174 206179942785 276027180040 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (2, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_sub_458 : DagTree := DagTree.split p18_ent_456 276064153974 p18_ent_457

private noncomputable def p18_sub_459 : DagTree := DagTree.split p18_sub_455 276064153934 p18_sub_458

private noncomputable def p18_sub_460 : DagTree := DagTree.split p18_sub_452 276064153818 p18_sub_459

noncomputable def p18_chunk_461 : DagTree := p18_sub_460

private noncomputable def p18_ent_462 : DagTree :=
  DagTree.entry 36975190 206179942793 276027180064 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (2, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_463 : DagTree :=
  DagTree.entry 36974670 206179975297 276027212048 []

private noncomputable def p18_sub_464 : DagTree := DagTree.split p18_ent_462 276064155254 p18_ent_463

private noncomputable def p18_ent_465 : DagTree :=
  DagTree.entry 37007444 206179942411 276027211936 [(5, .toTable 1)]

private noncomputable def p18_ent_466 : DagTree :=
  DagTree.entry 38565184 206178386561 276027213826 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p18_sub_467 : DagTree := DagTree.split p18_ent_465 276064219380 p18_ent_466

private noncomputable def p18_sub_468 : DagTree := DagTree.split p18_sub_464 276064186718 p18_sub_467

private noncomputable def p18_ent_469 : DagTree :=
  DagTree.entry 38561091 206178456192 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_470 : DagTree :=
  DagTree.entry 38565123 206178452160 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_471 : DagTree := DagTree.split p18_ent_469 276065840455 p18_ent_470

private noncomputable def p18_ent_472 : DagTree :=
  DagTree.entry 38565186 206178452097 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_473 : DagTree :=
  DagTree.entry 38625601 206178390656 276027278338 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 4), (6, .toMirror 6)]

private noncomputable def p18_ent_474 : DagTree :=
  DagTree.entry 38625603 206178391680 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_475 : DagTree := DagTree.split p18_ent_473 276065903939 p18_ent_474

private noncomputable def p18_sub_476 : DagTree := DagTree.split p18_ent_472 276065844550 p18_sub_475

private noncomputable def p18_sub_477 : DagTree := DagTree.split p18_sub_471 276065844487 p18_sub_476

private noncomputable def p18_sub_478 : DagTree := DagTree.split p18_sub_468 276065779010 p18_sub_477

noncomputable def p18_chunk_479 : DagTree := p18_sub_478

noncomputable def p18_node_480 : DagTree := DagTree.split p18_chunk_461 276064155214 p18_chunk_479

private noncomputable def p18_ent_481 : DagTree :=
  DagTree.entry 38626625 206178390658 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_482 : DagTree :=
  DagTree.entry 38626626 206178390657 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_483 : DagTree := DagTree.split p18_ent_481 276065905989 p18_ent_482

private noncomputable def p18_ent_484 : DagTree :=
  DagTree.entry 38630657 206178386626 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_485 : DagTree :=
  DagTree.entry 38630720 206178386563 276027279364 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_486 : DagTree := DagTree.split p18_ent_484 276065910021 p18_ent_485

private noncomputable def p18_sub_487 : DagTree := DagTree.split p18_sub_483 276065905990 p18_sub_486

private noncomputable def p18_ent_488 : DagTree :=
  DagTree.entry 51666944 206158958656 276020887681 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118775808, opp0 := 207232700480, next0 := 277161738369, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 118775808, opp0 := 207232700480, next0 := 277161738369, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_ent_489 : DagTree :=
  DagTree.entry 51666944 206158991360 276020920385 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toMirror 4), (4, .toTable 3), (5, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (6, .toMirror 6)]

private noncomputable def p18_sub_490 : DagTree := DagTree.split p18_ent_488 276072554625 p18_ent_489

private noncomputable def p18_ent_491 : DagTree :=
  DagTree.entry 51699712 206159024129 276020985922 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 118808576, opp0 := 207232765953, next0 := 277161836610, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 118808576, opp0 := 207232765953, next0 := 277161836610, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_492 : DagTree :=
  DagTree.entry 51126535 206161596608 276022985224 [(0, .toTable 2)]

private noncomputable def p18_ent_493 : DagTree :=
  DagTree.entry 51159303 206161596616 276023018000 [(3, .toTable 4)]

private noncomputable def p18_sub_494 : DagTree := DagTree.split p18_ent_492 276074111759 p18_ent_493

private noncomputable def p18_sub_495 : DagTree := DagTree.split p18_ent_491 276072685634 p18_sub_494

private noncomputable def p18_sub_496 : DagTree := DagTree.split p18_sub_490 276072587329 p18_sub_495

private noncomputable def p18_sub_497 : DagTree := DagTree.split p18_sub_487 276065910084 p18_sub_496

noncomputable def p18_chunk_498 : DagTree := p18_sub_497

private noncomputable def p18_ent_499 : DagTree :=
  DagTree.entry 51699712 206161055808 276023017601 []

private noncomputable def p18_ent_500 : DagTree :=
  DagTree.entry 51699712 206161121280 276023083073 [(5, .toTable 1)]

private noncomputable def p18_sub_501 : DagTree := DagTree.split p18_ent_499 276074717313 p18_ent_500

private noncomputable def p18_ent_502 : DagTree :=
  DagTree.entry 53223703 206159532744 276023018528 [(1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_503 : DagTree :=
  DagTree.entry 56369427 206160533196 276027164704 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p18_sub_504 : DagTree := DagTree.split p18_ent_502 276076242231 p18_ent_503

private noncomputable def p18_sub_505 : DagTree := DagTree.split p18_sub_501 276074782785 p18_sub_504

private noncomputable def p18_ent_506 : DagTree :=
  DagTree.entry 20209728 206259621888 276090093697 [(4, .toTable 4)]

private noncomputable def p18_ent_507 : DagTree :=
  DagTree.entry 20209923 206259622080 276090094084 []

private noncomputable def p18_sub_508 : DagTree := DagTree.split p18_ent_506 276110303425 p18_ent_507

private noncomputable def p18_ent_509 : DagTree :=
  DagTree.entry 34885826 206242848769 276087996676 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_ent_510 : DagTree :=
  DagTree.entry 34885834 206242848773 276087996688 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 3), (3, .toTable 1), (4, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_511 : DagTree :=
  DagTree.entry 34885830 206242849025 276087996936 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_sub_512 : DagTree := DagTree.split p18_ent_510 276122882522 p18_ent_511

private noncomputable def p18_sub_513 : DagTree := DagTree.split p18_ent_509 276122882502 p18_sub_512

private noncomputable def p18_sub_514 : DagTree := DagTree.split p18_sub_508 276110304007 p18_sub_513

private noncomputable def p18_sub_515 : DagTree := DagTree.split p18_sub_505 276083534131 p18_sub_514

noncomputable def p18_chunk_516 : DagTree := p18_sub_515

noncomputable def p18_node_517 : DagTree := DagTree.split p18_chunk_498 276074177303 p18_chunk_516

noncomputable def p18_node_518 : DagTree := DagTree.split p18_node_480 276065904967 p18_node_517

private noncomputable def p18_ent_519 : DagTree :=
  DagTree.entry 34885846 206242849033 276087996960 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_520 : DagTree :=
  DagTree.entry 34885850 206242849029 276087996960 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_521 : DagTree := DagTree.split p18_ent_519 276122882806 p18_ent_520

private noncomputable def p18_ent_522 : DagTree :=
  DagTree.entry 34886090 206242848789 276087996960 [(1, .toTable 2)]

private noncomputable def p18_ent_523 : DagTree :=
  DagTree.entry 34886104 206242848775 276087996960 [(1, .toTable 2)]

private noncomputable def p18_sub_524 : DagTree := DagTree.split p18_ent_522 276122883050 p18_ent_523

private noncomputable def p18_sub_525 : DagTree := DagTree.split p18_sub_521 276122882810 p18_sub_524

private noncomputable def p18_ent_526 : DagTree :=
  DagTree.entry 34886342 206242850049 276087998472 [(0, .toTable 0), (2, .toTable 3), (3, .toTable 2), (4, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_ent_527 : DagTree :=
  DagTree.entry 34886358 206242850057 276087998496 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_528 : DagTree := DagTree.split p18_ent_526 276122884814 p18_ent_527

private noncomputable def p18_ent_529 : DagTree :=
  DagTree.entry 34885838 206242881793 276088029712 [(0, .toTable 3)]

private noncomputable def p18_ent_530 : DagTree :=
  DagTree.entry 34886082 206242881537 276088029700 []

private noncomputable def p18_ent_531 : DagTree :=
  DagTree.entry 34918598 206242849537 276088030216 []

private noncomputable def p18_sub_532 : DagTree := DagTree.split p18_ent_530 276122915782 p18_ent_531

private noncomputable def p18_sub_533 : DagTree := DagTree.split p18_ent_529 276122915550 p18_sub_532

private noncomputable def p18_sub_534 : DagTree := DagTree.split p18_sub_528 276122884854 p18_sub_533

private noncomputable def p18_sub_535 : DagTree := DagTree.split p18_sub_525 276122883064 p18_sub_534

noncomputable def p18_chunk_536 : DagTree := p18_sub_535

private noncomputable def p18_ent_537 : DagTree :=
  DagTree.entry 34918614 206242849545 276088030240 []

private noncomputable def p18_ent_538 : DagTree :=
  DagTree.entry 34918618 206242849541 276088030240 []

private noncomputable def p18_sub_539 : DagTree := DagTree.split p18_ent_537 276122948854 p18_ent_538

private noncomputable def p18_ent_540 : DagTree :=
  DagTree.entry 34918858 206242849301 276088030240 []

private noncomputable def p18_ent_541 : DagTree :=
  DagTree.entry 34918872 206242849287 276088030240 []

private noncomputable def p18_sub_542 : DagTree := DagTree.split p18_ent_540 276122949098 p18_ent_541

private noncomputable def p18_sub_543 : DagTree := DagTree.split p18_sub_539 276122948858 p18_sub_542

private noncomputable def p18_ent_544 : DagTree :=
  DagTree.entry 34919002 206242849157 276088030240 []

private noncomputable def p18_ent_545 : DagTree :=
  DagTree.entry 34919104 206242849025 276088030210 []

private noncomputable def p18_sub_546 : DagTree := DagTree.split p18_ent_544 276122949242 p18_ent_545

private noncomputable def p18_ent_547 : DagTree :=
  DagTree.entry 34919128 206242849031 276088030240 []

private noncomputable def p18_ent_548 : DagTree :=
  DagTree.entry 34885838 206244946177 276090094096 [(0, .toTable 2)]

private noncomputable def p18_ent_549 : DagTree :=
  DagTree.entry 34886082 206244945921 276090094084 []

private noncomputable def p18_sub_550 : DagTree := DagTree.split p18_ent_548 276124979934 p18_ent_549

private noncomputable def p18_sub_551 : DagTree := DagTree.split p18_ent_547 276122949368 p18_sub_550

private noncomputable def p18_sub_552 : DagTree := DagTree.split p18_sub_546 276122949314 p18_sub_551

private noncomputable def p18_sub_553 : DagTree := DagTree.split p18_sub_543 276122949112 p18_sub_552

noncomputable def p18_chunk_554 : DagTree := p18_sub_553

noncomputable def p18_node_555 : DagTree := DagTree.split p18_chunk_536 276122948814 p18_chunk_554

private noncomputable def p18_ent_556 : DagTree :=
  DagTree.entry 34886090 206244945925 276090094096 [(1, .toTable 2)]

private noncomputable def p18_ent_557 : DagTree :=
  DagTree.entry 34918606 206244946193 276090126880 [(5, .toTable 5)]

private noncomputable def p18_sub_558 : DagTree := DagTree.split p18_ent_556 276124980186 p18_ent_557

private noncomputable def p18_ent_559 : DagTree :=
  DagTree.entry 34918614 206244946185 276090126880 [(5, .toTable 5)]

private noncomputable def p18_ent_560 : DagTree :=
  DagTree.entry 34918618 206244946181 276090126880 [(5, .toTable 5)]

private noncomputable def p18_sub_561 : DagTree := DagTree.split p18_ent_559 276125045494 p18_ent_560

private noncomputable def p18_sub_562 : DagTree := DagTree.split p18_sub_558 276125045486 p18_sub_561

private noncomputable def p18_ent_563 : DagTree :=
  DagTree.entry 34918746 206244946053 276090126880 []

private noncomputable def p18_ent_564 : DagTree :=
  DagTree.entry 34918858 206244946437 276090127376 []

private noncomputable def p18_sub_565 : DagTree := DagTree.split p18_ent_563 276125045626 p18_ent_564

private noncomputable def p18_ent_566 : DagTree :=
  DagTree.entry 34919110 206244947201 276090128392 [(5, .toTable 5)]

private noncomputable def p18_ent_567 : DagTree :=
  DagTree.entry 34919126 206244947209 276090128416 [(5, .toTable 5)]

private noncomputable def p18_ent_568 : DagTree :=
  DagTree.entry 36442190 206243373185 276090077456 [(0, .toTable 6)]

private noncomputable def p18_sub_569 : DagTree := DagTree.split p18_ent_567 276125047542 p18_ent_568

private noncomputable def p18_sub_570 : DagTree := DagTree.split p18_ent_566 276125047502 p18_sub_569

private noncomputable def p18_sub_571 : DagTree := DagTree.split p18_sub_565 276125046234 p18_sub_570

private noncomputable def p18_sub_572 : DagTree := DagTree.split p18_sub_562 276125045498 p18_sub_571

noncomputable def p18_chunk_573 : DagTree := p18_sub_572

private noncomputable def p18_ent_574 : DagTree :=
  DagTree.entry 36974604 206242840579 276090077264 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_575 : DagTree :=
  DagTree.entry 36974668 206242840595 276090077344 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p18_sub_576 : DagTree := DagTree.split p18_ent_574 276127051868 p18_ent_575

private noncomputable def p18_ent_577 : DagTree :=
  DagTree.entry 36974676 206242840587 276090077344 [(4, .toTable 2)]

private noncomputable def p18_ent_578 : DagTree :=
  DagTree.entry 36974680 206242840583 276090077344 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p18_sub_579 : DagTree := DagTree.split p18_ent_577 276127052020 p18_ent_578

private noncomputable def p18_sub_580 : DagTree := DagTree.split p18_sub_576 276127052012 p18_sub_579

private noncomputable def p18_ent_581 : DagTree :=
  DagTree.entry 36974620 206242856963 276090093664 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881564, opp0 := 206247051267, next0 := 550972194912, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274914881564, opp0 := 206247051267, next0 := 550972194912, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_582 : DagTree :=
  DagTree.entry 36982986 206242881541 276090126608 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 4), (5, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_583 : DagTree := DagTree.split p18_ent_581 276127068284 p18_ent_582

private noncomputable def p18_ent_584 : DagTree :=
  DagTree.entry 36982990 206242881809 276090126880 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_585 : DagTree :=
  DagTree.entry 36982998 206242881801 276090126880 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_586 : DagTree :=
  DagTree.entry 36983002 206242881797 276090126880 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_587 : DagTree := DagTree.split p18_ent_585 276127109878 p18_ent_586

private noncomputable def p18_sub_588 : DagTree := DagTree.split p18_ent_584 276127109870 p18_sub_587

private noncomputable def p18_sub_589 : DagTree := DagTree.split p18_sub_583 276127109594 p18_sub_588

private noncomputable def p18_sub_590 : DagTree := DagTree.split p18_sub_580 276127052024 p18_sub_589

noncomputable def p18_chunk_591 : DagTree := p18_sub_590

noncomputable def p18_node_592 : DagTree := DagTree.split p18_chunk_573 276126519646 p18_chunk_591

noncomputable def p18_node_593 : DagTree := DagTree.split p18_node_555 276124980166 p18_node_592

noncomputable def p18_node_594 : DagTree := DagTree.split p18_node_518 276122882766 p18_node_593

noncomputable def p18_node_595 : DagTree := DagTree.split p18_node_445 276061715782 p18_node_594

noncomputable def p18_node_596 : DagTree := DagTree.split p18_node_296 276024802230 p18_node_595

private noncomputable def p18_ent_597 : DagTree :=
  DagTree.entry 36983494 206242882817 276090128392 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_ent_598 : DagTree :=
  DagTree.entry 36983510 206242882825 276090128416 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_599 : DagTree := DagTree.split p18_ent_597 276127111886 p18_ent_598

private noncomputable def p18_ent_600 : DagTree :=
  DagTree.entry 36986945 206242877440 276090126466 []

private noncomputable def p18_ent_601 : DagTree :=
  DagTree.entry 37019648 206242844672 276090126401 []

private noncomputable def p18_sub_602 : DagTree := DagTree.split p18_ent_600 276127113411 p18_ent_601

private noncomputable def p18_sub_603 : DagTree := DagTree.split p18_sub_599 276127111926 p18_sub_602

private noncomputable def p18_ent_604 : DagTree :=
  DagTree.entry 36962311 206247034880 276094259272 [(0, .toTable 0)]

private noncomputable def p18_ent_605 : DagTree :=
  DagTree.entry 36962327 206247034888 276094259296 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_606 : DagTree := DagTree.split p18_ent_604 276131221583 p18_ent_605

private noncomputable def p18_ent_607 : DagTree :=
  DagTree.entry 36962333 206247034882 276094259296 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_608 : DagTree :=
  DagTree.entry 36962461 206247034946 276094259488 [(1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_609 : DagTree := DagTree.split p18_ent_607 276131221629 p18_ent_608

private noncomputable def p18_sub_610 : DagTree := DagTree.split p18_sub_606 276131221623 p18_sub_609

private noncomputable def p18_sub_611 : DagTree := DagTree.split p18_sub_603 276127146049 p18_sub_610

noncomputable def p18_chunk_612 : DagTree := p18_sub_611

private noncomputable def p18_ent_613 : DagTree :=
  DagTree.entry 36963997 206247039298 276094265376 [(4, .toTable 2), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792777885, opp0 := 481124946242, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792777885, opp0 := 481124946242, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_614 : DagTree :=
  DagTree.entry 36966423 206247034952 276094263456 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780311, opp0 := 481124941896, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792780311, opp0 := 481124941896, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_615 : DagTree := DagTree.split p18_ent_613 276131229373 p18_ent_614

private noncomputable def p18_ent_616 : DagTree :=
  DagTree.entry 36966557 206247035202 276094263840 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780445, opp0 := 481124942146, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792780445, opp0 := 481124942146, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_ent_617 : DagTree :=
  DagTree.entry 36966551 206247043144 276094271776 [(2, .toTable 2)]

private noncomputable def p18_sub_618 : DagTree := DagTree.split p18_ent_616 276131230397 p18_ent_617

private noncomputable def p18_sub_619 : DagTree := DagTree.split p18_sub_615 276131229879 p18_sub_618

private noncomputable def p18_ent_620 : DagTree :=
  DagTree.entry 36970503 206247038976 276094271560 [(0, .toTable 0)]

private noncomputable def p18_ent_621 : DagTree :=
  DagTree.entry 36970519 206247038984 276094271584 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_sub_622 : DagTree := DagTree.split p18_ent_620 276131242063 p18_ent_621

private noncomputable def p18_ent_623 : DagTree :=
  DagTree.entry 36970523 206247038980 276094271584 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_624 : DagTree :=
  DagTree.entry 36970525 206247038978 276094271584 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_625 : DagTree :=
  DagTree.entry 36970647 206247039048 276094271776 [(2, .toTable 2)]

private noncomputable def p18_sub_626 : DagTree := DagTree.split p18_ent_624 276131242109 p18_ent_625

private noncomputable def p18_sub_627 : DagTree := DagTree.split p18_ent_623 276131242107 p18_sub_626

private noncomputable def p18_sub_628 : DagTree := DagTree.split p18_sub_622 276131242103 p18_sub_627

private noncomputable def p18_sub_629 : DagTree := DagTree.split p18_sub_619 276131238327 p18_sub_628

noncomputable def p18_chunk_630 : DagTree := p18_sub_629

noncomputable def p18_node_631 : DagTree := DagTree.split p18_chunk_612 276131221949 p18_chunk_630

private noncomputable def p18_ent_632 : DagTree :=
  DagTree.entry 36970651 206247039044 276094271776 []

private noncomputable def p18_ent_633 : DagTree :=
  DagTree.entry 36970653 206247039042 276094271776 []

private noncomputable def p18_sub_634 : DagTree := DagTree.split p18_ent_632 276131242427 p18_ent_633

private noncomputable def p18_ent_635 : DagTree :=
  DagTree.entry 36974620 206247034883 276094271584 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274914881564, opp0 := 206247051267, next0 := 550972194912, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274914881564, opp0 := 206247051267, next0 := 550972194912, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_636 : DagTree :=
  DagTree.entry 36970587 206247055364 276094288032 [(4, .toTable 2)]

private noncomputable def p18_sub_637 : DagTree := DagTree.split p18_ent_635 276131246204 p18_ent_636

private noncomputable def p18_sub_638 : DagTree := DagTree.split p18_sub_634 276131242429 p18_sub_637

private noncomputable def p18_ent_639 : DagTree :=
  DagTree.entry 36970589 206247055362 276094288032 [(4, .toTable 2)]

private noncomputable def p18_ent_640 : DagTree :=
  DagTree.entry 36983494 206247076097 276094321672 [(0, .toTable 4), (1, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 49))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_sub_641 : DagTree := DagTree.split p18_ent_639 276131258621 p18_ent_640

private noncomputable def p18_ent_642 : DagTree :=
  DagTree.entry 36999319 206247059528 276094320928 [(5, .toTable 4)]

private noncomputable def p18_ent_643 : DagTree :=
  DagTree.entry 37003287 206247055368 276094320736 [(5, .toTable 4)]

private noncomputable def p18_ent_644 : DagTree :=
  DagTree.entry 37003415 206247055432 276094320928 [(5, .toTable 4)]

private noncomputable def p18_sub_645 : DagTree := DagTree.split p18_ent_643 276131324023 p18_ent_644

private noncomputable def p18_sub_646 : DagTree := DagTree.split p18_ent_642 276131320247 p18_sub_645

private noncomputable def p18_sub_647 : DagTree := DagTree.split p18_sub_641 276131305166 p18_sub_646

private noncomputable def p18_sub_648 : DagTree := DagTree.split p18_sub_638 276131258619 p18_sub_647

noncomputable def p18_chunk_649 : DagTree := p18_sub_648

private noncomputable def p18_ent_650 : DagTree :=
  DagTree.entry 51699712 206226067520 276088029313 []

private noncomputable def p18_ent_651 : DagTree :=
  DagTree.entry 53764096 206226100224 276090126401 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_sub_652 : DagTree := DagTree.split p18_ent_650 276139729025 p18_ent_651

private noncomputable def p18_ent_653 : DagTree :=
  DagTree.entry 53764160 206226100225 276090126466 [(4, .toTable 0)]

private noncomputable def p18_ent_654 : DagTree :=
  DagTree.entry 53764224 206226100288 276090126593 [(0, .toTable 1)]

private noncomputable def p18_sub_655 : DagTree := DagTree.split p18_ent_653 276143890626 p18_ent_654

private noncomputable def p18_sub_656 : DagTree := DagTree.split p18_sub_652 276143890497 p18_sub_655

private noncomputable def p18_ent_657 : DagTree :=
  DagTree.entry 53764480 206226100289 276090126850 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_658 : DagTree :=
  DagTree.entry 53764482 206226100801 276090127364 []

private noncomputable def p18_sub_659 : DagTree := DagTree.split p18_ent_657 276143891330 p18_ent_658

private noncomputable def p18_ent_660 : DagTree :=
  DagTree.entry 53780480 206226083840 276090126401 [(5, .toMirror 4)]

private noncomputable def p18_ent_661 : DagTree :=
  DagTree.entry 53764097 206226165760 276090191938 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p18_ent_662 : DagTree :=
  DagTree.entry 53764161 206226165762 276090192004 []

private noncomputable def p18_sub_663 : DagTree := DagTree.split p18_ent_661 276143956035 p18_ent_662

private noncomputable def p18_sub_664 : DagTree := DagTree.split p18_ent_660 276143906881 p18_sub_663

private noncomputable def p18_sub_665 : DagTree := DagTree.split p18_sub_659 276143891846 p18_sub_664

private noncomputable def p18_sub_666 : DagTree := DagTree.split p18_sub_656 276143890817 p18_sub_665

noncomputable def p18_chunk_667 : DagTree := p18_sub_666

noncomputable def p18_node_668 : DagTree := DagTree.split p18_chunk_649 276131324343 p18_chunk_667

noncomputable def p18_node_669 : DagTree := DagTree.split p18_node_631 276131242423 p18_node_668

private noncomputable def p18_ent_670 : DagTree :=
  DagTree.entry 53764482 206226165825 276090192388 []

private noncomputable def p18_ent_671 : DagTree :=
  DagTree.entry 53764097 206230294528 276094320706 [(0, .toTable 1), (2, .toTable 1), (4, .toMirror 6), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p18_sub_672 : DagTree := DagTree.split p18_ent_670 276143956870 p18_ent_671

private noncomputable def p18_ent_673 : DagTree :=
  DagTree.entry 53764161 206230294530 276094320772 []

private noncomputable def p18_ent_674 : DagTree :=
  DagTree.entry 53764482 206230294593 276094321156 []

private noncomputable def p18_sub_675 : DagTree := DagTree.split p18_ent_673 276148084933 p18_ent_674

private noncomputable def p18_sub_676 : DagTree := DagTree.split p18_sub_672 276148084803 p18_sub_675

private noncomputable def p18_ent_677 : DagTree :=
  DagTree.entry 53764161 206230360064 276094386306 []

private noncomputable def p18_ent_678 : DagTree :=
  DagTree.entry 68943886 206210859009 276090064976 [(0, .toTable 1)]

private noncomputable def p18_sub_679 : DagTree := DagTree.split p18_ent_677 276148150467 p18_ent_678

private noncomputable def p18_ent_680 : DagTree :=
  DagTree.entry 68943950 206210859025 276090065056 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_681 : DagTree :=
  DagTree.entry 68943958 206210859017 276090065056 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_ent_682 : DagTree :=
  DagTree.entry 68943962 206210859013 276090065056 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p18_sub_683 : DagTree := DagTree.split p18_ent_681 276159009014 p18_ent_682

private noncomputable def p18_sub_684 : DagTree := DagTree.split p18_ent_680 276159009006 p18_sub_683

private noncomputable def p18_sub_685 : DagTree := DagTree.split p18_sub_679 276159008862 p18_sub_684

private noncomputable def p18_sub_686 : DagTree := DagTree.split p18_sub_676 276148085638 p18_sub_685

noncomputable def p18_chunk_687 : DagTree := p18_sub_686

private noncomputable def p18_ent_688 : DagTree :=
  DagTree.entry 68945738 206210859157 276090066976 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_689 : DagTree :=
  DagTree.entry 68965006 206210867537 276090094624 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142706830, opp0 := 206215061841, next0 := 277168030752, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1142706830, opp0 := 206215061841, next0 := 277168030752, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 207284609361, next0 := 277163837472, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 207284609361, next0 := 277163837472, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_690 : DagTree := DagTree.split p18_ent_688 276159012714 p18_ent_689

private noncomputable def p18_ent_691 : DagTree :=
  DagTree.entry 68965066 206210867477 276090094624 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142706890, opp0 := 206215061781, next0 := 277168030752, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1142706890, opp0 := 206215061781, next0 := 277168030752, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 207284609301, next0 := 277163837472, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 207284609301, next0 := 277163837472, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_692 : DagTree :=
  DagTree.entry 68998298 206210868037 276090128416 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192602, opp0 := 206210933573, next0 := 276094388256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73192602, opp0 := 206210933573, next0 := 276094388256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740122, opp0 := 206215062341, next0 := 277168064544, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740122, opp0 := 206215062341, next0 := 277168064544, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 207284609861, next0 := 277163935776, footprint := 72, threats := ⟨206159216640, 794624, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 207284609861, next0 := 277163935776, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_693 : DagTree := DagTree.split p18_ent_691 276159059690 p18_ent_692

private noncomputable def p18_sub_694 : DagTree := DagTree.split p18_sub_690 276159059630 p18_sub_693

private noncomputable def p18_ent_695 : DagTree :=
  DagTree.entry 68998346 206210867989 276090128416 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192650, opp0 := 206210933525, next0 := 276094388256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73192650, opp0 := 206210933525, next0 := 276094388256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740170, opp0 := 206215062293, next0 := 277168064544, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740170, opp0 := 206215062293, next0 := 277168064544, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 207284609813, next0 := 277163935776, footprint := 72, threats := ⟨206159216640, 794624, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 6) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 207284609813, next0 := 277163935776, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_696 : DagTree :=
  DagTree.entry 68948686 206215061777 276094272544 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215062801, next0 := 550972180512, footprint := 36, threats := ⟨3221237760, 2129936, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215062801, next0 := 550972180512, footprint := 91, threats := ⟨206209548483, 6125519, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215078161, next0 := 550972195872, footprint := 34, threats := ⟨3221225664, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274946855630, opp0 := 206215078161, next0 := 550972195872, footprint := 93, threats := ⟨206209560579, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_697 : DagTree := DagTree.split p18_ent_695 276159126762 p18_ent_696

private noncomputable def p18_ent_698 : DagTree :=
  DagTree.entry 85237952 206194626560 276090126593 [(4, .toTable 1)]

private noncomputable def p18_ent_699 : DagTree :=
  DagTree.entry 87318528 206192545792 276090126401 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toMirror 4), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p18_ent_700 : DagTree :=
  DagTree.entry 87318592 206192545793 276090126466 [(4, .toTable 1)]

private noncomputable def p18_sub_701 : DagTree := DagTree.split p18_ent_699 276177444929 p18_ent_700

private noncomputable def p18_sub_702 : DagTree := DagTree.split p18_ent_698 276175364545 p18_sub_701

private noncomputable def p18_sub_703 : DagTree := DagTree.split p18_sub_697 276163221230 p18_sub_702

private noncomputable def p18_sub_704 : DagTree := DagTree.split p18_sub_694 276159126714 p18_sub_703

noncomputable def p18_chunk_705 : DagTree := p18_sub_704

noncomputable def p18_node_706 : DagTree := DagTree.split p18_chunk_687 276159009018 p18_chunk_705

private noncomputable def p18_ent_707 : DagTree :=
  DagTree.entry 87318656 206192545856 276090126593 []

private noncomputable def p18_ent_708 : DagTree :=
  DagTree.entry 87318529 206192611328 276090191938 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_sub_709 : DagTree := DagTree.split p18_ent_707 276177445249 p18_ent_708

private noncomputable def p18_ent_710 : DagTree :=
  DagTree.entry 87318593 206192611330 276090192004 []

private noncomputable def p18_ent_711 : DagTree :=
  DagTree.entry 87351296 206192578561 276090191938 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (1, .toTable 0), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toMirror 4), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p18_sub_712 : DagTree := DagTree.split p18_ent_710 276177510597 p18_ent_711

private noncomputable def p18_sub_713 : DagTree := DagTree.split p18_sub_709 276177510467 p18_sub_712

private noncomputable def p18_ent_714 : DagTree :=
  DagTree.entry 87351298 206192578625 276090192004 [(0, .toTable 0), (3, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_715 : DagTree :=
  DagTree.entry 87351306 206192578629 276090192016 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p18_sub_716 : DagTree := DagTree.split p18_ent_714 276177543302 p18_ent_715

private noncomputable def p18_ent_717 : DagTree :=
  DagTree.entry 87351434 206192578645 276090192160 []

private noncomputable def p18_ent_718 : DagTree :=
  DagTree.entry 87318529 206196740096 276094320706 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_719 : DagTree :=
  DagTree.entry 87318593 206196805632 276094386306 []

private noncomputable def p18_sub_720 : DagTree := DagTree.split p18_ent_718 276181639235 p18_ent_719

private noncomputable def p18_sub_721 : DagTree := DagTree.split p18_ent_717 276177543594 p18_sub_720

private noncomputable def p18_sub_722 : DagTree := DagTree.split p18_sub_716 276177543322 p18_sub_721

private noncomputable def p18_sub_723 : DagTree := DagTree.split p18_sub_713 276177543234 p18_sub_722

noncomputable def p18_chunk_724 : DagTree := p18_sub_723

private noncomputable def p18_ent_725 : DagTree :=
  DagTree.entry 87351302 206196772929 276094386312 [(0, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_726 : DagTree :=
  DagTree.entry 87351318 206196772937 276094386336 [(4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p18_sub_727 : DagTree := DagTree.split p18_ent_725 276181737614 p18_ent_726

private noncomputable def p18_ent_728 : DagTree :=
  DagTree.entry 87351322 206196772933 276094386336 [(4, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p18_ent_729 : DagTree :=
  DagTree.entry 87351360 206196772992 276094386433 []

private noncomputable def p18_sub_730 : DagTree := DagTree.split p18_ent_728 276181737658 p18_ent_729

private noncomputable def p18_sub_731 : DagTree := DagTree.split p18_sub_727 276181737654 p18_sub_730

private noncomputable def p18_ent_732 : DagTree :=
  DagTree.entry 88924224 206195200128 276094386433 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 88924480, opp0 := 206195200129, next0 := 276094386690, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 88924480, opp0 := 206195200129, next0 := 276094386690, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 88924225, opp0 := 207268941952, next0 := 277168128258, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 88924225, opp0 := 207268941952, next0 := 277168128258, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_733 : DagTree :=
  DagTree.entry 89432256 206194692096 276094386433 [(4, .toTable 1)]

private noncomputable def p18_sub_734 : DagTree := DagTree.split p18_ent_732 276183310657 p18_ent_733

private noncomputable def p18_ent_735 : DagTree :=
  DagTree.entry 89448512 206194675840 276094386433 []

private noncomputable def p18_ent_736 : DagTree :=
  DagTree.entry 89497921 206194627202 276094387204 [(4, .toTable 4)]

private noncomputable def p18_ent_737 : DagTree :=
  DagTree.entry 89923859 206194086604 276094272544 []

private noncomputable def p18_sub_738 : DagTree := DagTree.split p18_ent_736 276183885125 p18_ent_737

private noncomputable def p18_sub_739 : DagTree := DagTree.split p18_ent_735 276183834945 p18_sub_738

private noncomputable def p18_sub_740 : DagTree := DagTree.split p18_sub_734 276183818689 p18_sub_739

private noncomputable def p18_sub_741 : DagTree := DagTree.split p18_sub_731 276181737793 p18_sub_740

noncomputable def p18_chunk_742 : DagTree := p18_sub_741

noncomputable def p18_node_743 : DagTree := DagTree.split p18_chunk_724 276181704899 p18_chunk_742

noncomputable def p18_node_744 : DagTree := DagTree.split p18_node_706 276177445058 p18_node_743

noncomputable def p18_node_745 : DagTree := DagTree.split p18_node_669 276143956165 p18_node_744

private noncomputable def p18_ent_746 : DagTree :=
  DagTree.entry 101986368 206175731715 276087980164 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p18_ent_747 : DagTree :=
  DagTree.entry 101986376 206175731719 276087980176 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p18_sub_748 : DagTree := DagTree.split p18_ent_746 276189966532 p18_ent_747

private noncomputable def p18_ent_749 : DagTree :=
  DagTree.entry 102002754 206175764865 276088029700 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p18_ent_750 : DagTree :=
  DagTree.entry 102002762 206175764869 276088029712 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p18_sub_751 : DagTree := DagTree.split p18_ent_749 276190032454 p18_ent_750

private noncomputable def p18_sub_752 : DagTree := DagTree.split p18_sub_748 276189966552 p18_sub_751

private noncomputable def p18_ent_753 : DagTree :=
  DagTree.entry 101478722 206178451585 276090192388 [(1, .toTable 4), (3, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (4, .toTable 1), (6, .toMirror 6)]

private noncomputable def p18_ent_754 : DagTree :=
  DagTree.entry 101986368 206177828865 276090077314 [(4, .toTable 2)]

private noncomputable def p18_sub_755 : DagTree := DagTree.split p18_ent_753 276191671110 p18_ent_754

private noncomputable def p18_ent_756 : DagTree :=
  DagTree.entry 104075404 206175739971 276090077456 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p18_ent_757 : DagTree :=
  DagTree.entry 104075660 206175739987 276090077728 [(2, .toTable 1)]

private noncomputable def p18_sub_758 : DagTree := DagTree.split p18_ent_756 276194152860 p18_ent_757

private noncomputable def p18_sub_759 : DagTree := DagTree.split p18_sub_755 276192063682 p18_sub_758

private noncomputable def p18_sub_760 : DagTree := DagTree.split p18_sub_752 276190032474 p18_sub_759

noncomputable def p18_chunk_761 : DagTree := p18_sub_760

private noncomputable def p18_ent_762 : DagTree :=
  DagTree.entry 104075668 206175739979 276090077728 [(2, .toTable 1)]

private noncomputable def p18_ent_763 : DagTree :=
  DagTree.entry 104075672 206175739975 276090077728 [(2, .toTable 1)]

private noncomputable def p18_sub_764 : DagTree := DagTree.split p18_ent_762 276194153396 p18_ent_763

private noncomputable def p18_ent_765 : DagTree :=
  DagTree.entry 104076172 206175756371 276090094624 []

private noncomputable def p18_ent_766 : DagTree :=
  DagTree.entry 104076180 206175756363 276090094624 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108270484, opp0 := 206175757387, next0 := 276094289952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108270484, opp0 := 206175757387, next0 := 276094289952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_767 : DagTree := DagTree.split p18_ent_765 276194170796 p18_ent_766

private noncomputable def p18_sub_768 : DagTree := DagTree.split p18_sub_764 276194153400 p18_sub_767

private noncomputable def p18_ent_769 : DagTree :=
  DagTree.entry 104076184 206175756359 276090094624 []

private noncomputable def p18_ent_770 : DagTree :=
  DagTree.entry 104099840 206175731905 276090093826 []

private noncomputable def p18_sub_771 : DagTree := DagTree.split p18_ent_769 276194170808 p18_ent_770

private noncomputable def p18_ent_772 : DagTree :=
  DagTree.entry 104083520 206175780865 276090126466 [(4, .toTable 2)]

private noncomputable def p18_ent_773 : DagTree :=
  DagTree.entry 104083540 206175780875 276090126496 [(4, .toTable 2)]

private noncomputable def p18_ent_774 : DagTree :=
  DagTree.entry 104083522 206175780993 276090126596 [(4, .toTable 2)]

private noncomputable def p18_sub_775 : DagTree := DagTree.split p18_ent_773 276194210036 p18_ent_774

private noncomputable def p18_sub_776 : DagTree := DagTree.split p18_ent_772 276194209986 p18_sub_775

private noncomputable def p18_sub_777 : DagTree := DagTree.split p18_sub_771 276194193666 p18_sub_776

private noncomputable def p18_sub_778 : DagTree := DagTree.split p18_sub_768 276194170804 p18_sub_777

noncomputable def p18_chunk_779 : DagTree := p18_sub_778

noncomputable def p18_node_780 : DagTree := DagTree.split p18_chunk_761 276194153388 p18_chunk_779

private noncomputable def p18_ent_781 : DagTree :=
  DagTree.entry 104108172 206175756355 276090126608 [(5, .toTable 0)]

private noncomputable def p18_ent_782 : DagTree :=
  DagTree.entry 101478722 206182580353 276094321156 [(1, .toTable 4), (2, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (4, .toTable 1), (6, .toMirror 6)]

private noncomputable def p18_sub_783 : DagTree := DagTree.split p18_ent_781 276194234780 p18_ent_782

private noncomputable def p18_ent_784 : DagTree :=
  DagTree.entry 104075420 206179934275 276094271776 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_785 : DagTree :=
  DagTree.entry 104083522 206179975169 276094320772 [(4, .toTable 2)]

private noncomputable def p18_sub_786 : DagTree := DagTree.split p18_ent_784 276198347196 p18_ent_785

private noncomputable def p18_sub_787 : DagTree := DagTree.split p18_sub_783 276195799878 p18_sub_786

private noncomputable def p18_ent_788 : DagTree :=
  DagTree.entry 104083542 206179975305 276094320928 [(4, .toTable 2)]

private noncomputable def p18_ent_789 : DagTree :=
  DagTree.entry 104084038 206179975553 276094321672 [(4, .toTable 2)]

private noncomputable def p18_sub_790 : DagTree := DagTree.split p18_ent_788 276198404470 p18_ent_789

private noncomputable def p18_ent_791 : DagTree :=
  DagTree.entry 104084054 206179975561 276094321696 [(4, .toTable 2)]

private noncomputable def p18_ent_792 : DagTree :=
  DagTree.entry 104108188 206179950659 276094320928 [(5, .toTable 2)]

private noncomputable def p18_ent_793 : DagTree :=
  DagTree.entry 108277828 206175780995 276094320904 [(4, .toTable 2)]

private noncomputable def p18_sub_794 : DagTree := DagTree.split p18_ent_792 276198429116 p18_ent_793

private noncomputable def p18_sub_795 : DagTree := DagTree.split p18_ent_791 276198405750 p18_sub_794

private noncomputable def p18_sub_796 : DagTree := DagTree.split p18_sub_790 276198405710 p18_sub_795

private noncomputable def p18_sub_797 : DagTree := DagTree.split p18_sub_787 276198404294 p18_sub_796

noncomputable def p18_chunk_798 : DagTree := p18_sub_797

private noncomputable def p18_ent_799 : DagTree :=
  DagTree.entry 108277844 206175781003 276094320928 [(4, .toTable 2)]

private noncomputable def p18_ent_800 : DagTree :=
  DagTree.entry 119292035 206160572492 276090126608 []

private noncomputable def p18_sub_801 : DagTree := DagTree.split p18_ent_799 276202598772 p18_ent_800

private noncomputable def p18_ent_802 : DagTree :=
  DagTree.entry 120332567 206159533768 276090128416 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_803 : DagTree :=
  DagTree.entry 120332567 206159598280 276090192928 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_sub_804 : DagTree := DagTree.split p18_ent_802 276210460983 p18_ent_803

private noncomputable def p18_sub_805 : DagTree := DagTree.split p18_sub_801 276209418643 p18_sub_804

private noncomputable def p18_ent_806 : DagTree :=
  DagTree.entry 118268167 206165790920 276094321168 [(4, .toTable 4)]

private noncomputable def p18_ent_807 : DagTree :=
  DagTree.entry 119283987 206164726476 276094272544 []

private noncomputable def p18_sub_808 : DagTree := DagTree.split p18_ent_806 276212589335 p18_ent_807

private noncomputable def p18_ent_809 : DagTree :=
  DagTree.entry 120332567 206163727048 276094321696 [(4, .toTable 6)]

private noncomputable def p18_ent_810 : DagTree :=
  DagTree.entry 34885850 206377066501 276222214432 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_811 : DagTree :=
  DagTree.entry 34885838 206377066753 276222214672 [(0, .toTable 1)]

private noncomputable def p18_sub_812 : DagTree := DagTree.split p18_ent_810 276257100282 p18_ent_811

private noncomputable def p18_sub_813 : DagTree := DagTree.split p18_ent_809 276214654263 p18_sub_812

private noncomputable def p18_sub_814 : DagTree := DagTree.split p18_sub_808 276213556531 p18_sub_813

private noncomputable def p18_sub_815 : DagTree := DagTree.split p18_sub_805 276210525495 p18_sub_814

noncomputable def p18_chunk_816 : DagTree := p18_sub_815

noncomputable def p18_node_817 : DagTree := DagTree.split p18_chunk_798 276202598732 p18_chunk_816

noncomputable def p18_node_818 : DagTree := DagTree.split p18_node_780 276194210118 p18_node_817

private noncomputable def p18_ent_819 : DagTree :=
  DagTree.entry 34886082 206377066497 276222214660 []

private noncomputable def p18_ent_820 : DagTree :=
  DagTree.entry 34886350 206377066769 276222215200 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_821 : DagTree := DagTree.split p18_ent_819 276257100742 p18_ent_820

private noncomputable def p18_ent_822 : DagTree :=
  DagTree.entry 34886362 206377066757 276222215200 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_823 : DagTree :=
  DagTree.entry 34886350 206377067777 276222216208 [(0, .toTable 2)]

private noncomputable def p18_sub_824 : DagTree := DagTree.split p18_ent_822 276257101562 p18_ent_823

private noncomputable def p18_sub_825 : DagTree := DagTree.split p18_sub_821 276257101550 p18_sub_824

private noncomputable def p18_ent_826 : DagTree :=
  DagTree.entry 34919118 206377067793 276222248992 []

private noncomputable def p18_ent_827 : DagTree :=
  DagTree.entry 34919130 206377067781 276222248992 []

private noncomputable def p18_sub_828 : DagTree := DagTree.split p18_ent_826 276257168110 p18_ent_827

private noncomputable def p18_ent_829 : DagTree :=
  DagTree.entry 34886106 206379163653 276224311840 [(1, .toTable 2)]

private noncomputable def p18_ent_830 : DagTree :=
  DagTree.entry 34918874 206379164165 276224345120 []

private noncomputable def p18_ent_831 : DagTree :=
  DagTree.entry 34919118 206379163921 276224345120 []

private noncomputable def p18_sub_832 : DagTree := DagTree.split p18_ent_830 276259263994 p18_ent_831

private noncomputable def p18_sub_833 : DagTree := DagTree.split p18_ent_829 276259197946 p18_sub_832

private noncomputable def p18_sub_834 : DagTree := DagTree.split p18_sub_828 276257168122 p18_sub_833

private noncomputable def p18_sub_835 : DagTree := DagTree.split p18_sub_825 276257102558 p18_sub_834

noncomputable def p18_chunk_836 : DagTree := p18_sub_835

private noncomputable def p18_ent_837 : DagTree :=
  DagTree.entry 34919130 206379163909 276224345120 []

private noncomputable def p18_ent_838 : DagTree :=
  DagTree.entry 36982998 206377066761 276224311840 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_sub_839 : DagTree := DagTree.split p18_ent_837 276259264250 p18_ent_838

private noncomputable def p18_ent_840 : DagTree :=
  DagTree.entry 36983510 206377067785 276224313376 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_841 : DagTree :=
  DagTree.entry 36990988 206377058307 276224311376 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_sub_842 : DagTree := DagTree.split p18_ent_840 276261296886 p18_ent_841

private noncomputable def p18_sub_843 : DagTree := DagTree.split p18_sub_839 276261294838 p18_sub_842

private noncomputable def p18_ent_844 : DagTree :=
  DagTree.entry 36991060 206377058315 276224311456 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_845 : DagTree :=
  DagTree.entry 36983002 206377099269 276224344352 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_sub_846 : DagTree := DagTree.split p18_ent_844 276261302516 p18_ent_845

private noncomputable def p18_ent_847 : DagTree :=
  DagTree.entry 36983502 206377099537 276224345120 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_848 : DagTree :=
  DagTree.entry 36983514 206377099525 276224345120 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_849 : DagTree :=
  DagTree.entry 36986909 206377095170 276224344160 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_sub_850 : DagTree := DagTree.split p18_ent_848 276261328634 p18_ent_849

private noncomputable def p18_sub_851 : DagTree := DagTree.split p18_ent_847 276261328622 p18_sub_850

private noncomputable def p18_sub_852 : DagTree := DagTree.split p18_sub_846 276261327354 p18_sub_851

private noncomputable def p18_sub_853 : DagTree := DagTree.split p18_sub_843 276261302364 p18_sub_852

noncomputable def p18_chunk_854 : DagTree := p18_sub_853

noncomputable def p18_node_855 : DagTree := DagTree.split p18_chunk_836 276259264238 p18_chunk_854

private noncomputable def p18_ent_856 : DagTree :=
  DagTree.entry 36987203 206377095296 276224344580 []

private noncomputable def p18_ent_857 : DagTree :=
  DagTree.entry 37007388 206377074691 276224344160 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p18_sub_858 : DagTree := DagTree.split p18_ent_856 276261331783 p18_ent_857

private noncomputable def p18_ent_859 : DagTree :=
  DagTree.entry 36986973 206377160706 276224409760 []

private noncomputable def p18_ent_860 : DagTree :=
  DagTree.entry 36966423 206381252616 276228481120 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p18_sub_861 : DagTree := DagTree.split p18_ent_859 276261396733 p18_ent_860

private noncomputable def p18_sub_862 : DagTree := DagTree.split p18_sub_858 276261351548 p18_sub_861

private noncomputable def p18_ent_863 : DagTree :=
  DagTree.entry 36966429 206381252610 276228481120 [(1, .toTable 1)]

private noncomputable def p18_ent_864 : DagTree :=
  DagTree.entry 36966557 206381252674 276228481312 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_865 : DagTree := DagTree.split p18_ent_863 276265447549 p18_ent_864

private noncomputable def p18_ent_866 : DagTree :=
  DagTree.entry 36972189 206381257026 276228491296 []

private noncomputable def p18_ent_867 : DagTree :=
  DagTree.entry 36986903 206381256712 276228505696 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_868 : DagTree :=
  DagTree.entry 36986907 206381256708 276228505696 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_sub_869 : DagTree := DagTree.split p18_ent_867 276265492599 p18_ent_868

private noncomputable def p18_sub_870 : DagTree := DagTree.split p18_ent_866 276265463485 p18_sub_869

private noncomputable def p18_sub_871 : DagTree := DagTree.split p18_sub_865 276265447869 p18_sub_870

private noncomputable def p18_sub_872 : DagTree := DagTree.split p18_sub_862 276265447543 p18_sub_871

noncomputable def p18_chunk_873 : DagTree := p18_sub_872

private noncomputable def p18_ent_874 : DagTree :=
  DagTree.entry 36986909 206381256706 276228505696 [(2, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_ent_875 : DagTree :=
  DagTree.entry 36991004 206381252611 276228505696 [(2, .toTable 6)]

private noncomputable def p18_sub_876 : DagTree := DagTree.split p18_ent_874 276265492605 p18_ent_875

private noncomputable def p18_ent_877 : DagTree :=
  DagTree.entry 36986967 206381289480 276228538528 []

private noncomputable def p18_ent_878 : DagTree :=
  DagTree.entry 36986971 206381289476 276228538528 []

private noncomputable def p18_sub_879 : DagTree := DagTree.split p18_ent_877 276265525495 p18_ent_878

private noncomputable def p18_sub_880 : DagTree := DagTree.split p18_sub_876 276265496700 p18_sub_879

private noncomputable def p18_ent_881 : DagTree :=
  DagTree.entry 36986973 206381289474 276228538528 []

private noncomputable def p18_ent_882 : DagTree :=
  DagTree.entry 37003355 206381273092 276228538528 [(5, .toTable 1)]

private noncomputable def p18_sub_883 : DagTree := DagTree.split p18_ent_881 276265525501 p18_ent_882

private noncomputable def p18_ent_884 : DagTree :=
  DagTree.entry 37003357 206381273090 276228538528 [(5, .toTable 1)]

private noncomputable def p18_ent_885 : DagTree :=
  DagTree.entry 37019651 206381256704 276228538436 []

private noncomputable def p18_ent_886 : DagTree :=
  DagTree.entry 37019659 206381256708 276228538448 []

private noncomputable def p18_sub_887 : DagTree := DagTree.split p18_ent_885 276265558087 p18_ent_886

private noncomputable def p18_sub_888 : DagTree := DagTree.split p18_ent_884 276265541885 p18_sub_887

private noncomputable def p18_sub_889 : DagTree := DagTree.split p18_sub_883 276265541883 p18_sub_888

private noncomputable def p18_sub_890 : DagTree := DagTree.split p18_sub_880 276265525499 p18_sub_889

noncomputable def p18_chunk_891 : DagTree := p18_sub_890

noncomputable def p18_node_892 : DagTree := DagTree.split p18_chunk_873 276265492603 p18_chunk_891

noncomputable def p18_node_893 : DagTree := DagTree.split p18_node_855 276261331069 p18_node_892

noncomputable def p18_node_894 : DagTree := DagTree.split p18_node_818 276257100510 p18_node_893

noncomputable def p18_node_895 : DagTree := DagTree.split p18_node_745 276184196403 p18_node_894

private noncomputable def p18_ent_896 : DagTree :=
  DagTree.entry 53764162 206360317953 276224344196 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 1), (4, .toTable 3), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_897 : DagTree :=
  DagTree.entry 53764170 206360317957 276224344208 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p18_sub_898 : DagTree := DagTree.split p18_ent_896 276278108358 p18_ent_897

private noncomputable def p18_ent_899 : DagTree :=
  DagTree.entry 53764166 206360318081 276224344328 [(1, .toTable 0)]

private noncomputable def p18_ent_900 : DagTree :=
  DagTree.entry 53764298 206360317973 276224344352 []

private noncomputable def p18_sub_901 : DagTree := DagTree.split p18_ent_899 276278108494 p18_ent_900

private noncomputable def p18_sub_902 : DagTree := DagTree.split p18_sub_898 276278108378 p18_sub_901

private noncomputable def p18_ent_903 : DagTree :=
  DagTree.entry 53764174 206360318337 276224344592 [(0, .toTable 3)]

private noncomputable def p18_ent_904 : DagTree :=
  DagTree.entry 53764166 206360383489 276224409736 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p18_sub_905 : DagTree := DagTree.split p18_ent_903 276278108766 p18_ent_904

private noncomputable def p18_ent_906 : DagTree :=
  DagTree.entry 53764294 206360383497 276224409872 []

private noncomputable def p18_ent_907 : DagTree :=
  DagTree.entry 53764298 206360383493 276224409872 []

private noncomputable def p18_sub_908 : DagTree := DagTree.split p18_ent_906 276278174166 p18_ent_907

private noncomputable def p18_sub_909 : DagTree := DagTree.split p18_sub_905 276278173902 p18_sub_908

private noncomputable def p18_sub_910 : DagTree := DagTree.split p18_sub_902 276278108650 p18_sub_909

noncomputable def p18_chunk_911 : DagTree := p18_sub_910

private noncomputable def p18_ent_912 : DagTree :=
  DagTree.entry 53764290 206364512257 276228538628 [(4, .toTable 1)]

private noncomputable def p18_ent_913 : DagTree :=
  DagTree.entry 53764298 206364512261 276228538640 []

private noncomputable def p18_sub_914 : DagTree := DagTree.split p18_ent_912 276282302918 p18_ent_913

private noncomputable def p18_ent_915 : DagTree :=
  DagTree.entry 53764294 206364577793 276228604168 []

private noncomputable def p18_ent_916 : DagTree :=
  DagTree.entry 57958400 206360317952 276228538433 [(0, .toMirror 4), (1, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_sub_917 : DagTree := DagTree.split p18_ent_915 276282368462 p18_ent_916

private noncomputable def p18_sub_918 : DagTree := DagTree.split p18_sub_914 276282302938 p18_sub_917

private noncomputable def p18_ent_919 : DagTree :=
  DagTree.entry 57958528 206360318016 276228538625 []

private noncomputable def p18_ent_920 : DagTree :=
  DagTree.entry 57958478 206360318353 276228538912 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p18_sub_921 : DagTree := DagTree.split p18_ent_919 276286497153 p18_ent_920

private noncomputable def p18_ent_922 : DagTree :=
  DagTree.entry 57959502 206360318865 276228540448 [(2, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p18_ent_923 : DagTree :=
  DagTree.entry 57958401 206360383488 276228603970 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865345, opp0 := 206628818944, next0 := 551374946370, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865345, opp0 := 206628818944, next0 := 551374946370, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p18_ent_924 : DagTree :=
  DagTree.entry 57958405 206360383490 276228603976 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865349, opp0 := 206628818946, next0 := 551374946376, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865349, opp0 := 206628818946, next0 := 551374946376, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toMirror 6)]

private noncomputable def p18_sub_925 : DagTree := DagTree.split p18_ent_923 276286562371 p18_ent_924

private noncomputable def p18_sub_926 : DagTree := DagTree.split p18_ent_922 276286499950 p18_sub_925

private noncomputable def p18_sub_927 : DagTree := DagTree.split p18_sub_921 276286497390 p18_sub_926

private noncomputable def p18_sub_928 : DagTree := DagTree.split p18_sub_918 276286496833 p18_sub_927

noncomputable def p18_chunk_929 : DagTree := p18_sub_928

noncomputable def p18_node_930 : DagTree := DagTree.split p18_chunk_911 276278174170 p18_chunk_929

private noncomputable def p18_ent_931 : DagTree :=
  DagTree.entry 57958421 206360383498 276228604000 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274935865365, opp0 := 206628818954, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274935865365, opp0 := 206628818954, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p18_ent_932 : DagTree :=
  DagTree.entry 68944023 206345076808 276224282912 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_sub_933 : DagTree := DagTree.split p18_ent_931 276286562421 p18_ent_932

private noncomputable def p18_ent_934 : DagTree :=
  DagTree.entry 68944027 206345076804 276224282912 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_935 : DagTree :=
  DagTree.entry 68944663 206345076936 276224283680 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_936 : DagTree := DagTree.split p18_ent_934 276293226939 p18_ent_935

private noncomputable def p18_sub_937 : DagTree := DagTree.split p18_sub_933 276293226935 p18_sub_936

private noncomputable def p18_ent_938 : DagTree :=
  DagTree.entry 68944667 206345076932 276224283680 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_939 : DagTree :=
  DagTree.entry 68948119 206345077064 276224287264 [(2, .toTable 1)]

private noncomputable def p18_sub_940 : DagTree := DagTree.split p18_ent_938 276293228347 p18_ent_939

private noncomputable def p18_ent_941 : DagTree :=
  DagTree.entry 68948123 206345077060 276224287264 [(2, .toTable 1)]

private noncomputable def p18_ent_942 : DagTree :=
  DagTree.entry 68948763 206345077956 276224288800 []

private noncomputable def p18_ent_943 : DagTree :=
  DagTree.entry 68949271 206345077448 276224288800 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143575, opp0 := 206613512904, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73143575, opp0 := 206613512904, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p18_sub_944 : DagTree := DagTree.split p18_ent_942 276293237563 p18_ent_943

private noncomputable def p18_sub_945 : DagTree := DagTree.split p18_ent_941 276293235387 p18_sub_944

private noncomputable def p18_sub_946 : DagTree := DagTree.split p18_sub_940 276293235383 p18_sub_945

private noncomputable def p18_sub_947 : DagTree := DagTree.split p18_sub_937 276293228343 p18_sub_946

noncomputable def p18_chunk_948 : DagTree := p18_sub_947

private noncomputable def p18_ent_949 : DagTree :=
  DagTree.entry 68949275 206345077444 276224288800 []

private noncomputable def p18_ent_950 : DagTree :=
  DagTree.entry 68949531 206345077188 276224288800 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73143835, opp0 := 206613512644, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73143835, opp0 := 206613512644, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p18_sub_951 : DagTree := DagTree.split p18_ent_949 276293238075 p18_ent_950

private noncomputable def p18_ent_952 : DagTree :=
  DagTree.entry 68949767 206345076952 276224288800 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73144071, opp0 := 206613512408, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 73144071, opp0 := 206613512408, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toMirror 6)]

private noncomputable def p18_ent_953 : DagTree :=
  DagTree.entry 68949774 206345076945 276224288800 []

private noncomputable def p18_sub_954 : DagTree := DagTree.split p18_ent_952 276293238567 p18_ent_953

private noncomputable def p18_sub_955 : DagTree := DagTree.split p18_sub_951 276293238331 p18_sub_954

private noncomputable def p18_ent_956 : DagTree :=
  DagTree.entry 68949786 206345076933 276224288800 []

private noncomputable def p18_ent_957 : DagTree :=
  DagTree.entry 68949834 206345076885 276224288800 []

private noncomputable def p18_sub_958 : DagTree := DagTree.split p18_ent_956 276293238586 p18_ent_957

private noncomputable def p18_ent_959 : DagTree :=
  DagTree.entry 68948631 206345085256 276224295968 [(2, .toTable 6)]

private noncomputable def p18_ent_960 : DagTree :=
  DagTree.entry 68948635 206345085252 276224295968 [(2, .toTable 6)]

private noncomputable def p18_ent_961 : DagTree :=
  DagTree.entry 68944279 206349271112 276228477472 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_sub_962 : DagTree := DagTree.split p18_ent_960 276293244603 p18_ent_961

private noncomputable def p18_sub_963 : DagTree := DagTree.split p18_ent_959 276293244599 p18_sub_962

private noncomputable def p18_sub_964 : DagTree := DagTree.split p18_sub_958 276293238634 p18_sub_963

private noncomputable def p18_sub_965 : DagTree := DagTree.split p18_sub_955 276293238574 p18_sub_964

noncomputable def p18_chunk_966 : DagTree := p18_sub_965

noncomputable def p18_node_967 : DagTree := DagTree.split p18_chunk_948 276293238071 p18_chunk_966

noncomputable def p18_node_968 : DagTree := DagTree.split p18_node_930 276286562381 p18_node_967

private noncomputable def p18_ent_969 : DagTree :=
  DagTree.entry 68944283 206349271108 276228477472 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_970 : DagTree :=
  DagTree.entry 68944334 206349271057 276228477472 [(1, .toTable 1)]

private noncomputable def p18_sub_971 : DagTree := DagTree.split p18_ent_969 276297421755 p18_ent_970

private noncomputable def p18_ent_972 : DagTree :=
  DagTree.entry 68944342 206349271049 276228477472 [(1, .toTable 1)]

private noncomputable def p18_ent_973 : DagTree :=
  DagTree.entry 68944346 206349271045 276228477472 [(1, .toTable 1)]

private noncomputable def p18_sub_974 : DagTree := DagTree.split p18_ent_972 276297421814 p18_ent_973

private noncomputable def p18_sub_975 : DagTree := DagTree.split p18_sub_971 276297421806 p18_sub_974

private noncomputable def p18_ent_976 : DagTree :=
  DagTree.entry 68945303 206349271624 276228479008 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_977 : DagTree :=
  DagTree.entry 68945307 206349271620 276228479008 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_978 : DagTree := DagTree.split p18_ent_976 276297424311 p18_ent_977

private noncomputable def p18_ent_979 : DagTree :=
  DagTree.entry 68945358 206349271569 276228479008 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_980 : DagTree :=
  DagTree.entry 68945366 206349271561 276228479008 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_981 : DagTree :=
  DagTree.entry 68945370 206349271557 276228479008 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_sub_982 : DagTree := DagTree.split p18_ent_980 276297424374 p18_ent_981

private noncomputable def p18_sub_983 : DagTree := DagTree.split p18_ent_979 276297424366 p18_sub_982

private noncomputable def p18_sub_984 : DagTree := DagTree.split p18_sub_978 276297424315 p18_sub_983

private noncomputable def p18_sub_985 : DagTree := DagTree.split p18_sub_975 276297421818 p18_sub_984

noncomputable def p18_chunk_986 : DagTree := p18_sub_985

private noncomputable def p18_ent_987 : DagTree :=
  DagTree.entry 68945691 206349271236 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852635, opp0 := 206617706692, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852635, opp0 := 206617706692, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_988 : DagTree :=
  DagTree.entry 68965070 206349279505 276228506656 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206349280529, next0 := 277302249504, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206349280529, next0 := 277302249504, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206617714961, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1142706894, opp0 := 206617714961, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 207423021329, next0 := 277302249504, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 207423021329, next0 := 277302249504, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_989 : DagTree := DagTree.split p18_ent_987 276297424699 p18_ent_988

private noncomputable def p18_ent_990 : DagTree :=
  DagTree.entry 68993115 206349283332 276228538528 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142734939, opp0 := 206349348868, next0 := 277302345888, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142734939, opp0 := 206349348868, next0 := 277302345888, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142734939, opp0 := 206617718788, next0 := 277570715808, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142734939, opp0 := 206617718788, next0 := 277570715808, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058651, opp0 := 207423025156, next0 := 277302345888, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69058651, opp0 := 207423025156, next0 := 277302345888, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_991 : DagTree :=
  DagTree.entry 68998295 206349280072 276228540448 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740119, opp0 := 206349345608, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142740119, opp0 := 206349345608, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740119, opp0 := 206617715528, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740119, opp0 := 206617715528, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063831, opp0 := 207423021896, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69063831, opp0 := 207423021896, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_992 : DagTree := DagTree.split p18_ent_990 276297531643 p18_ent_991

private noncomputable def p18_sub_993 : DagTree := DagTree.split p18_sub_989 276297471726 p18_sub_992

private noncomputable def p18_ent_994 : DagTree :=
  DagTree.entry 68998299 206349280068 276228540448 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740123, opp0 := 206349345604, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142740123, opp0 := 206349345604, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740123, opp0 := 206617715524, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740123, opp0 := 206617715524, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063835, opp0 := 207423021892, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69063835, opp0 := 207423021892, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_995 : DagTree :=
  DagTree.entry 68998358 206349280009 276228540448 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740182, opp0 := 206349345545, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142740182, opp0 := 206349345545, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740182, opp0 := 206617715465, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740182, opp0 := 206617715465, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063894, opp0 := 207423021833, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69063894, opp0 := 207423021833, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_996 : DagTree := DagTree.split p18_ent_994 276297538747 p18_ent_995

private noncomputable def p18_ent_997 : DagTree :=
  DagTree.entry 68998362 206349280005 276228540448 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740186, opp0 := 206349345541, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1142740186, opp0 := 206349345541, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142740186, opp0 := 206617715461, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1142740186, opp0 := 206617715461, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063898, opp0 := 207423021829, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 69063898, opp0 := 207423021829, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_998 : DagTree :=
  DagTree.entry 85238208 206328844288 276224344577 [(1, .toTable 3)]

private noncomputable def p18_ent_999 : DagTree :=
  DagTree.entry 87318720 206326763521 276224344322 []

private noncomputable def p18_sub_1000 : DagTree := DagTree.split p18_ent_998 276309582785 p18_ent_999

private noncomputable def p18_sub_1001 : DagTree := DagTree.split p18_ent_997 276297538810 p18_sub_1000

private noncomputable def p18_sub_1002 : DagTree := DagTree.split p18_sub_996 276297538806 p18_sub_1001

private noncomputable def p18_sub_1003 : DagTree := DagTree.split p18_sub_993 276297538743 p18_sub_1002

noncomputable def p18_chunk_1004 : DagTree := p18_sub_1003

noncomputable def p18_node_1005 : DagTree := DagTree.split p18_chunk_986 276297424378 p18_chunk_1004

private noncomputable def p18_ent_1006 : DagTree :=
  DagTree.entry 87318531 206326829056 276224409668 [(0, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p18_ent_1007 : DagTree :=
  DagTree.entry 87318539 206326829060 276224409680 [(0, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p18_sub_1008 : DagTree := DagTree.split p18_ent_1006 276311728199 p18_ent_1007

private noncomputable def p18_ent_1009 : DagTree :=
  DagTree.entry 87318603 206326829076 276224409760 []

private noncomputable def p18_ent_1010 : DagTree :=
  DagTree.entry 87351426 206326796353 276224409860 []

private noncomputable def p18_sub_1011 : DagTree := DagTree.split p18_ent_1009 276311728363 p18_ent_1010

private noncomputable def p18_sub_1012 : DagTree := DagTree.split p18_sub_1008 276311728219 p18_sub_1011

private noncomputable def p18_ent_1013 : DagTree :=
  DagTree.entry 87351434 206326796357 276224409872 []

private noncomputable def p18_ent_1014 : DagTree :=
  DagTree.entry 87318535 206331023360 276228603976 [(0, .toTable 1)]

private noncomputable def p18_sub_1015 : DagTree := DagTree.split p18_ent_1013 276311761306 p18_ent_1014

private noncomputable def p18_ent_1016 : DagTree :=
  DagTree.entry 87318599 206331023368 276228604048 []

private noncomputable def p18_ent_1017 : DagTree :=
  DagTree.entry 87318603 206331023364 276228604048 []

private noncomputable def p18_ent_1018 : DagTree :=
  DagTree.entry 87351430 206330990657 276228604168 []

private noncomputable def p18_sub_1019 : DagTree := DagTree.split p18_ent_1017 276315922651 p18_ent_1018

private noncomputable def p18_sub_1020 : DagTree := DagTree.split p18_ent_1016 276315922647 p18_sub_1019

private noncomputable def p18_sub_1021 : DagTree := DagTree.split p18_sub_1015 276315922511 p18_sub_1020

private noncomputable def p18_sub_1022 : DagTree := DagTree.split p18_sub_1012 276311761286 p18_sub_1021

noncomputable def p18_chunk_1023 : DagTree := p18_sub_1022

private noncomputable def p18_ent_1024 : DagTree :=
  DagTree.entry 87351446 206330990665 276228604192 []

private noncomputable def p18_ent_1025 : DagTree :=
  DagTree.entry 87351450 206330990661 276228604192 []

private noncomputable def p18_sub_1026 : DagTree := DagTree.split p18_ent_1024 276315955638 p18_ent_1025

private noncomputable def p18_ent_1027 : DagTree :=
  DagTree.entry 89432512 206328844800 276228539393 [(1, .toTable 0), (2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p18_ent_1028 : DagTree :=
  DagTree.entry 89432513 206328845824 276228540418 [(0, .toTable 2)]

private noncomputable def p18_sub_1029 : DagTree := DagTree.split p18_ent_1027 276317971905 p18_ent_1028

private noncomputable def p18_sub_1030 : DagTree := DagTree.split p18_sub_1026 276315955642 p18_sub_1029

private noncomputable def p18_ent_1031 : DagTree :=
  DagTree.entry 89432512 206328909824 276228604417 [(1, .toTable 1)]

private noncomputable def p18_ent_1032 : DagTree :=
  DagTree.entry 89433536 206328910336 276228605953 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274967340480, opp0 := 206597345792, next0 := 551374948353, footprint := 33, threats := ⟨3221225475, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 274967340480, opp0 := 206597345792, next0 := 551374948353, footprint := 94, threats := ⟨206209560768, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p18_sub_1033 : DagTree := DagTree.split p18_ent_1031 276318036929 p18_ent_1032

private noncomputable def p18_ent_1034 : DagTree :=
  DagTree.entry 89498049 206328845826 276228605956 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274967404993, opp0 := 206597281282, next0 := 551374948356, footprint := 33, threats := ⟨3221225475, 2621440, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 274967404993, opp0 := 206597281282, next0 := 551374948356, footprint := 94, threats := ⟨206209560768, 5634015, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p18_ent_1035 : DagTree :=
  DagTree.entry 101479234 206312669313 276224410628 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_ent_1036 : DagTree :=
  DagTree.entry 101974234 206312046597 276224282912 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1037 : DagTree := DagTree.split p18_ent_1035 276325889862 p18_ent_1036

private noncomputable def p18_sub_1038 : DagTree := DagTree.split p18_ent_1034 276318104005 p18_sub_1037

private noncomputable def p18_sub_1039 : DagTree := DagTree.split p18_sub_1033 276318039489 p18_sub_1038

private noncomputable def p18_sub_1040 : DagTree := DagTree.split p18_sub_1030 276317972931 p18_sub_1039

noncomputable def p18_chunk_1041 : DagTree := p18_sub_1040

noncomputable def p18_node_1042 : DagTree := DagTree.split p18_chunk_1023 276315955598 p18_chunk_1041

noncomputable def p18_node_1043 : DagTree := DagTree.split p18_node_1005 276311663042 p18_node_1042

noncomputable def p18_node_1044 : DagTree := DagTree.split p18_node_968 276297421751 p18_node_1043

private noncomputable def p18_ent_1045 : DagTree :=
  DagTree.entry 101974350 206312046721 276224283152 [(0, .toTable 1)]

private noncomputable def p18_ent_1046 : DagTree :=
  DagTree.entry 101974407 206312047168 276224283656 [(0, .toTable 6)]

private noncomputable def p18_sub_1047 : DagTree := DagTree.split p18_ent_1045 276326257502 p18_ent_1046

private noncomputable def p18_ent_1048 : DagTree :=
  DagTree.entry 101974427 206312047172 276224283680 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_1049 : DagTree :=
  DagTree.entry 101974429 206312047170 276224283680 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1050 : DagTree := DagTree.split p18_ent_1048 276326258107 p18_ent_1049

private noncomputable def p18_sub_1051 : DagTree := DagTree.split p18_sub_1047 276326258063 p18_sub_1050

private noncomputable def p18_ent_1052 : DagTree :=
  DagTree.entry 101974746 206312046853 276224283680 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_1053 : DagTree :=
  DagTree.entry 101974862 206312046737 276224283680 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1054 : DagTree := DagTree.split p18_ent_1052 276326258426 p18_ent_1053

private noncomputable def p18_ent_1055 : DagTree :=
  DagTree.entry 101974870 206312046729 276224283680 [(1, .toTable 6), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 6), (4, .toTable 6), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_1056 : DagTree :=
  DagTree.entry 101974874 206312046725 276224283680 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1057 : DagTree := DagTree.split p18_ent_1055 276326258550 p18_ent_1056

private noncomputable def p18_sub_1058 : DagTree := DagTree.split p18_sub_1054 276326258542 p18_sub_1057

private noncomputable def p18_sub_1059 : DagTree := DagTree.split p18_sub_1051 276326258109 p18_sub_1058

noncomputable def p18_chunk_1060 : DagTree := p18_sub_1059

private noncomputable def p18_ent_1061 : DagTree :=
  DagTree.entry 101978523 206312048196 276224288800 []

private noncomputable def p18_ent_1062 : DagTree :=
  DagTree.entry 101978525 206312048194 276224288800 []

private noncomputable def p18_sub_1063 : DagTree := DagTree.split p18_ent_1061 276326267323 p18_ent_1062

private noncomputable def p18_ent_1064 : DagTree :=
  DagTree.entry 101978958 206312047761 276224288800 []

private noncomputable def p18_ent_1065 : DagTree :=
  DagTree.entry 101978970 206312047749 276224288800 []

private noncomputable def p18_sub_1066 : DagTree := DagTree.split p18_ent_1064 276326267758 p18_ent_1065

private noncomputable def p18_sub_1067 : DagTree := DagTree.split p18_sub_1063 276326267325 p18_sub_1066

private noncomputable def p18_ent_1068 : DagTree :=
  DagTree.entry 101979470 206312047249 276224288800 []

private noncomputable def p18_ent_1069 : DagTree :=
  DagTree.entry 101979478 206312047241 276224288800 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106173782, opp0 := 206580482697, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 106173782, opp0 := 206580482697, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p18_sub_1070 : DagTree := DagTree.split p18_ent_1068 276326268270 p18_ent_1069

private noncomputable def p18_ent_1071 : DagTree :=
  DagTree.entry 101979482 206312047237 276224288800 []

private noncomputable def p18_ent_1072 : DagTree :=
  DagTree.entry 101979531 206312047188 276224288800 []

private noncomputable def p18_ent_1073 : DagTree :=
  DagTree.entry 101979533 206312047186 276224288800 []

private noncomputable def p18_sub_1074 : DagTree := DagTree.split p18_ent_1072 276326268331 p18_ent_1073

private noncomputable def p18_sub_1075 : DagTree := DagTree.split p18_ent_1071 276326268282 p18_sub_1074

private noncomputable def p18_sub_1076 : DagTree := DagTree.split p18_sub_1070 276326268278 p18_sub_1075

private noncomputable def p18_sub_1077 : DagTree := DagTree.split p18_sub_1067 276326267770 p18_sub_1076

noncomputable def p18_chunk_1078 : DagTree := p18_sub_1077

noncomputable def p18_node_1079 : DagTree := DagTree.split p18_chunk_1060 276326258554 p18_chunk_1078

private noncomputable def p18_ent_1080 : DagTree :=
  DagTree.entry 101979541 206312047178 276224288800 [(3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106173845, opp0 := 206580482634, next0 := 276496918560, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 106173845, opp0 := 206580482634, next0 := 276496918560, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p18_ent_1081 : DagTree :=
  DagTree.entry 101979594 206312047125 276224288800 []

private noncomputable def p18_sub_1082 : DagTree := DagTree.split p18_ent_1080 276326268341 p18_ent_1081

private noncomputable def p18_ent_1083 : DagTree :=
  DagTree.entry 101979738 206312046981 276224288800 [(2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toTable 6)]

private noncomputable def p18_ent_1084 : DagTree :=
  DagTree.entry 101978562 206312054785 276224295428 []

private noncomputable def p18_sub_1085 : DagTree := DagTree.split p18_ent_1083 276326268538 p18_ent_1084

private noncomputable def p18_sub_1086 : DagTree := DagTree.split p18_sub_1082 276326268394 p18_sub_1085

private noncomputable def p18_ent_1087 : DagTree :=
  DagTree.entry 101994694 206312055041 276224311816 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toMirror 6)]

private noncomputable def p18_ent_1088 : DagTree :=
  DagTree.entry 101994714 206312055045 276224311840 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1089 : DagTree := DagTree.split p18_ent_1087 276326306510 p18_ent_1088

private noncomputable def p18_ent_1090 : DagTree :=
  DagTree.entry 101996122 206312055173 276224313376 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_1091 : DagTree :=
  DagTree.entry 102002752 206312046593 276224311426 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p18_ent_1092 : DagTree :=
  DagTree.entry 101995206 206312087809 276224345096 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toMirror 6)]

private noncomputable def p18_sub_1093 : DagTree := DagTree.split p18_ent_1091 276326314178 p18_ent_1092

private noncomputable def p18_sub_1094 : DagTree := DagTree.split p18_ent_1090 276326309498 p18_sub_1093

private noncomputable def p18_sub_1095 : DagTree := DagTree.split p18_sub_1089 276326306554 p18_sub_1094

private noncomputable def p18_sub_1096 : DagTree := DagTree.split p18_sub_1086 276326273990 p18_sub_1095

noncomputable def p18_chunk_1097 : DagTree := p18_sub_1096

private noncomputable def p18_ent_1098 : DagTree :=
  DagTree.entry 101995226 206312087813 276224345120 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 6), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p18_ent_1099 : DagTree :=
  DagTree.entry 102027462 206312055049 276224344592 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p18_sub_1100 : DagTree := DagTree.split p18_ent_1098 276326340346 p18_ent_1099

private noncomputable def p18_ent_1101 : DagTree :=
  DagTree.entry 102027462 206312055553 276224345096 []

private noncomputable def p18_ent_1102 : DagTree :=
  DagTree.entry 102027482 206312055557 276224345120 []

private noncomputable def p18_sub_1103 : DagTree := DagTree.split p18_ent_1101 276326372558 p18_ent_1102

private noncomputable def p18_sub_1104 : DagTree := DagTree.split p18_sub_1100 276326372054 p18_sub_1103

private noncomputable def p18_ent_1105 : DagTree :=
  DagTree.entry 104079373 206309969922 276224311376 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 6), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_1106 : DagTree :=
  DagTree.entry 104079437 206309969938 276224311456 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1177821261, opp0 := 206314164242, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1177821261, opp0 := 206314164242, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273741, opp0 := 206578405394, next0 := 276496941216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108273741, opp0 := 206578405394, next0 := 276496941216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_sub_1107 : DagTree := DagTree.split p18_ent_1105 276328390749 p18_ent_1106

private noncomputable def p18_ent_1108 : DagTree :=
  DagTree.entry 104079449 206309969926 276224311456 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1177821273, opp0 := 206314164230, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1177821273, opp0 := 206314164230, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273753, opp0 := 206578405382, next0 := 276496941216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108273753, opp0 := 206578405382, next0 := 276496941216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_1109 : DagTree :=
  DagTree.entry 104083544 206309965831 276224311456 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1177825368, opp0 := 206314160135, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1177825368, opp0 := 206314160135, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277848, opp0 := 206578401287, next0 := 276496941216, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 108277848, opp0 := 206578401287, next0 := 276496941216, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p18_ent_1110 : DagTree :=
  DagTree.entry 104091788 206309957699 276224311568 []

private noncomputable def p18_sub_1111 : DagTree := DagTree.split p18_ent_1109 276328395000 p18_ent_1110

private noncomputable def p18_sub_1112 : DagTree := DagTree.split p18_ent_1108 276328390905 p18_sub_1111

private noncomputable def p18_sub_1113 : DagTree := DagTree.split p18_sub_1107 276328390893 p18_sub_1112

private noncomputable def p18_sub_1114 : DagTree := DagTree.split p18_sub_1104 276326372602 p18_sub_1113

noncomputable def p18_chunk_1115 : DagTree := p18_sub_1114

noncomputable def p18_node_1116 : DagTree := DagTree.split p18_chunk_1097 276326340302 p18_chunk_1115

noncomputable def p18_node_1117 : DagTree := DagTree.split p18_node_1079 276326268333 p18_node_1116

private noncomputable def p18_ent_1118 : DagTree :=
  DagTree.entry 104099840 206309949632 276224311553 []

private noncomputable def p18_ent_1119 : DagTree :=
  DagTree.entry 104149056 206309998593 276224409730 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_sub_1120 : DagTree := DagTree.split p18_ent_1118 276328411393 p18_ent_1119

private noncomputable def p18_ent_1121 : DagTree :=
  DagTree.entry 104149060 206309998595 276224409736 [(0, .toTable 0), (1, .toTable 3), (3, .toTable 0), (4, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_1122 : DagTree :=
  DagTree.entry 104149076 206309998603 276224409760 [(1, .toTable 3), (3, .toTable 5), (4, .toTable 3), (6, .toTable 6)]

private noncomputable def p18_sub_1123 : DagTree := DagTree.split p18_ent_1121 276328558796 p18_ent_1122

private noncomputable def p18_sub_1124 : DagTree := DagTree.split p18_sub_1120 276328558786 p18_sub_1123

private noncomputable def p18_ent_1125 : DagTree :=
  DagTree.entry 104149058 206309998721 276224409860 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 0), (4, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_1126 : DagTree :=
  DagTree.entry 104149066 206309998725 276224409872 [(1, .toTable 1)]

private noncomputable def p18_sub_1127 : DagTree := DagTree.split p18_ent_1125 276328558918 p18_ent_1126

private noncomputable def p18_ent_1128 : DagTree :=
  DagTree.entry 104149570 206309998977 276224410628 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p18_ent_1129 : DagTree :=
  DagTree.entry 104149578 206309998981 276224410640 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p18_ent_1130 : DagTree :=
  DagTree.entry 101479234 206316798081 276228539396 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toMirror 6)]

private noncomputable def p18_sub_1131 : DagTree := DagTree.split p18_ent_1129 276328560218 p18_ent_1130

private noncomputable def p18_sub_1132 : DagTree := DagTree.split p18_ent_1128 276328560198 p18_sub_1131

private noncomputable def p18_sub_1133 : DagTree := DagTree.split p18_sub_1127 276328558938 p18_sub_1132

private noncomputable def p18_sub_1134 : DagTree := DagTree.split p18_sub_1124 276328558836 p18_sub_1133

noncomputable def p18_chunk_1135 : DagTree := p18_sub_1134

private noncomputable def p18_ent_1136 : DagTree :=
  DagTree.entry 101974490 206316240901 276228477472 [(1, .toTable 1)]

private noncomputable def p18_ent_1137 : DagTree :=
  DagTree.entry 101975451 206316241476 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882395, opp0 := 206584676932, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882395, opp0 := 206584676932, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1138 : DagTree := DagTree.split p18_ent_1136 276330451962 p18_ent_1137

private noncomputable def p18_ent_1139 : DagTree :=
  DagTree.entry 101975453 206316241474 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882397, opp0 := 206584676930, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882397, opp0 := 206584676930, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_1140 : DagTree :=
  DagTree.entry 101975514 206316241413 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882458, opp0 := 206584676869, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882458, opp0 := 206584676869, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1141 : DagTree := DagTree.split p18_ent_1139 276330454461 p18_ent_1140

private noncomputable def p18_sub_1142 : DagTree := DagTree.split p18_sub_1138 276330454459 p18_sub_1141

private noncomputable def p18_ent_1143 : DagTree :=
  DagTree.entry 101975886 206316241041 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882830, opp0 := 206584676497, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882830, opp0 := 206584676497, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_ent_1144 : DagTree :=
  DagTree.entry 101975898 206316241029 276228479008 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274979882842, opp0 := 206584676485, next0 := 551374821408, footprint := 36, threats := ⟨3221237760, 2195456, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274979882842, opp0 := 206584676485, next0 := 551374821408, footprint := 91, threats := ⟨206209548483, 6059999, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 6)]

private noncomputable def p18_sub_1145 : DagTree := DagTree.split p18_ent_1143 276330454894 p18_ent_1144

private noncomputable def p18_ent_1146 : DagTree :=
  DagTree.entry 101995222 206316249353 276228506656 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206316250377, next0 := 277302249504, footprint := 80, threats := ⟨206208761856, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206316250377, next0 := 277302249504, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206584684809, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 1175737046, opp0 := 206584684809, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 207389991177, next0 := 277302249504, footprint := 80, threats := ⟨206208761856, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 207389991177, next0 := 277302249504, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_1147 : DagTree :=
  DagTree.entry 101995214 206316282113 276228539408 [(0, .toTable 6)]

private noncomputable def p18_ent_1148 : DagTree :=
  DagTree.entry 101996246 206316282121 276228540448 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175738070, opp0 := 206316347657, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1175738070, opp0 := 206316347657, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175738070, opp0 := 206584717577, next0 := 277570717728, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 1175738070, opp0 := 206584717577, next0 := 277570717728, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102061782, opp0 := 207390023945, next0 := 277302347808, footprint := 80, threats := ⟨206208761856, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 102061782, opp0 := 207390023945, next0 := 277302347808, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_1149 : DagTree := DagTree.split p18_ent_1147 276330534622 p18_ent_1148

private noncomputable def p18_sub_1150 : DagTree := DagTree.split p18_ent_1146 276330501878 p18_sub_1149

private noncomputable def p18_sub_1151 : DagTree := DagTree.split p18_sub_1145 276330454906 p18_sub_1150

private noncomputable def p18_sub_1152 : DagTree := DagTree.split p18_sub_1142 276330454522 p18_sub_1151

noncomputable def p18_chunk_1153 : DagTree := p18_sub_1152

noncomputable def p18_node_1154 : DagTree := DagTree.split p18_chunk_1135 276330018630 p18_chunk_1153

private noncomputable def p18_ent_1155 : DagTree :=
  DagTree.entry 102027462 206316249345 276228538888 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p18_ent_1156 : DagTree :=
  DagTree.entry 102027482 206316249349 276228538912 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102093018, opp0 := 207389991173, next0 := 277302346272, footprint := 80, threats := ⟨206208761856, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 102093018, opp0 := 207389991173, next0 := 277302346272, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p18_sub_1157 : DagTree := DagTree.split p18_ent_1155 276330566350 p18_ent_1156

private noncomputable def p18_ent_1158 : DagTree :=
  DagTree.entry 104079389 206314164226 276228505696 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1177821213, opp0 := 206314164290, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 1177821213, opp0 := 206314164290, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274981986333, opp0 := 206582599682, next0 := 551374848096, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 274981986333, opp0 := 206582599682, next0 := 551374848096, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 207387906050, next0 := 277302247584, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 207387906050, next0 := 277302247584, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_1159 : DagTree :=
  DagTree.entry 104091804 206314152003 276228505888 []

private noncomputable def p18_sub_1160 : DagTree := DagTree.split p18_ent_1158 276332585085 p18_ent_1159

private noncomputable def p18_sub_1161 : DagTree := DagTree.split p18_sub_1157 276330566394 p18_sub_1160

private noncomputable def p18_ent_1162 : DagTree :=
  DagTree.entry 104149058 206314192897 276228604036 [(0, .toTable 0), (1, .toTable 0), (4, .toTable 0), (6, .toMirror 6)]

private noncomputable def p18_ent_1163 : DagTree :=
  DagTree.entry 104149066 206314192901 276228604048 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372584522, opp0 := 206314192917, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 372584522, opp0 := 206314192917, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149082, opp0 := 206582628357, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104149082, opp0 := 206582628357, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_1164 : DagTree := DagTree.split p18_ent_1162 276332753094 p18_ent_1163

private noncomputable def p18_ent_1165 : DagTree :=
  DagTree.entry 104149068 206314192899 276228604048 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372584524, opp0 := 206314192915, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 372584524, opp0 := 206314192915, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149084, opp0 := 206582628355, next0 := 276497039520, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104149084, opp0 := 206582628355, next0 := 276497039520, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_1166 : DagTree :=
  DagTree.entry 104149062 206314193025 276228604168 [(0, .toTable 0), (1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056006, opp0 := 206582628481, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_ent_1167 : DagTree :=
  DagTree.entry 104149078 206314193033 276228604192 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274982056022, opp0 := 206582628489, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_1168 : DagTree := DagTree.split p18_ent_1166 276332753230 p18_ent_1167

private noncomputable def p18_sub_1169 : DagTree := DagTree.split p18_ent_1165 276332753116 p18_sub_1168

private noncomputable def p18_sub_1170 : DagTree := DagTree.split p18_sub_1164 276332753114 p18_sub_1169

private noncomputable def p18_sub_1171 : DagTree := DagTree.split p18_sub_1161 276332597692 p18_sub_1170

noncomputable def p18_chunk_1172 : DagTree := p18_sub_1171

private noncomputable def p18_ent_1173 : DagTree :=
  DagTree.entry 104149574 206314193281 276228604936 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372585030, opp0 := 206314194305, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 372585030, opp0 := 206314194305, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104150598, opp0 := 206582628737, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104150598, opp0 := 206582628737, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_ent_1174 : DagTree :=
  DagTree.entry 104149590 206314193289 276228604960 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372585046, opp0 := 206314194313, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 372585046, opp0 := 206314194313, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104150614, opp0 := 206582628745, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104150614, opp0 := 206582628745, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_sub_1175 : DagTree := DagTree.split p18_ent_1173 276332754510 p18_ent_1174

private noncomputable def p18_ent_1176 : DagTree :=
  DagTree.entry 104166912 206314176960 276228605953 [(0, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274982073856, opp0 := 206582612416, next0 := 551374948353, footprint := 33, threats := ⟨3221225475, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 274982073856, opp0 := 206582612416, next0 := 551374948353, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_ent_1177 : DagTree :=
  DagTree.entry 104166914 206314176961 276228605956 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372602370, opp0 := 206314176965, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 372602370, opp0 := 206314176965, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104166918, opp0 := 206582612417, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 104166918, opp0 := 206582612417, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_sub_1178 : DagTree := DagTree.split p18_ent_1176 276332772865 p18_ent_1177

private noncomputable def p18_sub_1179 : DagTree := DagTree.split p18_sub_1175 276332754550 p18_sub_1178

private noncomputable def p18_ent_1180 : DagTree :=
  DagTree.entry 108339349 206310002762 276228604192 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986246293, opp0 := 206578438218, next0 := 551374946592, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986246293, opp0 := 206578438218, next0 := 551374946592, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_1181 : DagTree :=
  DagTree.entry 108343300 206309998595 276228603976 [(0, .toTable 0), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250244, opp0 := 206578434051, next0 := 551374946376, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250244, opp0 := 206578434051, next0 := 551374946376, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_sub_1182 : DagTree := DagTree.split p18_ent_1180 276336943541 p18_ent_1181

private noncomputable def p18_ent_1183 : DagTree :=
  DagTree.entry 108343316 206309998603 276228604000 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250260, opp0 := 206578434059, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250260, opp0 := 206578434059, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p18_ent_1184 : DagTree :=
  DagTree.entry 108343297 206309998784 276228604162 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250241, opp0 := 206578434240, next0 := 551374946562, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250241, opp0 := 206578434240, next0 := 551374946562, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_ent_1185 : DagTree :=
  DagTree.entry 108343301 206309998786 276228604168 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274986250245, opp0 := 206578434242, next0 := 551374946568, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 274986250245, opp0 := 206578434242, next0 := 551374946568, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p18_sub_1186 : DagTree := DagTree.split p18_ent_1184 276336947459 p18_ent_1185

private noncomputable def p18_sub_1187 : DagTree := DagTree.split p18_ent_1183 276336947316 p18_sub_1186

private noncomputable def p18_sub_1188 : DagTree := DagTree.split p18_sub_1182 276336947276 p18_sub_1187

private noncomputable def p18_sub_1189 : DagTree := DagTree.split p18_sub_1179 276332772870 p18_sub_1188

noncomputable def p18_chunk_1190 : DagTree := p18_sub_1189

noncomputable def p18_node_1191 : DagTree := DagTree.split p18_chunk_1172 276332753270 p18_chunk_1190

noncomputable def p18_node_1192 : DagTree := DagTree.split p18_node_1154 276330536694 p18_node_1191

noncomputable def p18_node_1193 : DagTree := DagTree.split p18_node_1117 276328403356 p18_node_1192

noncomputable def p18_node_1194 : DagTree := DagTree.split p18_node_1044 276326257146 p18_node_1193

noncomputable def p18_node_1195 : DagTree := DagTree.split p18_node_895 276265558107 p18_node_1194

noncomputable def p18_node_1196 : DagTree := DagTree.split p18_node_596 276127109882 p18_node_1195

noncomputable def part_18 : DagTree := p18_node_1196

end LeanC4PL.Exports.B7x5Draw1
