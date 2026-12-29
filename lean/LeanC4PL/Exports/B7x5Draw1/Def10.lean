import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p10_ent_0 : DagTree :=
  DagTree.entry 8591770382 24698159297 103100191760 [(0, .toTable 1)]

private noncomputable def p10_ent_1 : DagTree :=
  DagTree.entry 8591771030 24698159689 103100192800 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24702353993, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24702353993, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24714936905, next0 := 103116974112, footprint := 72, threats := ⟨206159216640, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 24714936905, next0 := 103116974112, footprint := 55, threats := ⟨3271569603, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 93417636425, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794624, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775126, opp0 := 93417636425, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460831, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_2 : DagTree := DagTree.split p10_ent_0 111691962142 p10_ent_1

private noncomputable def p10_ent_3 : DagTree :=
  DagTree.entry 8591771406 24698159313 103100192800 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24702353617, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24702353617, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24714936529, next0 := 103116974112, footprint := 72, threats := ⟨206159216640, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24714936529, next0 := 103116974112, footprint := 55, threats := ⟨3271569603, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 93417636049, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 93417636049, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_4 : DagTree :=
  DagTree.entry 8591771418 24698159301 103100192800 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24702353605, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24702353605, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24714936517, next0 := 103116974112, footprint := 72, threats := ⟨206159216640, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24714936517, next0 := 103116974112, footprint := 55, threats := ⟨3271569603, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 93417636037, next0 := 171819673632, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 93417636037, next0 := 171819673632, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_5 : DagTree := DagTree.split p10_ent_3 111691964206 p10_ent_4

private noncomputable def p10_sub_6 : DagTree := DagTree.split p10_sub_2 111691963830 p10_sub_5

private noncomputable def p10_ent_7 : DagTree :=
  DagTree.entry 8591769755 24698163268 103100195104 [(2, .toTable 2)]

private noncomputable def p10_ent_8 : DagTree :=
  DagTree.entry 8591773850 24698159173 103100195104 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_9 : DagTree := DagTree.split p10_ent_7 111691964859 p10_ent_8

private noncomputable def p10_ent_10 : DagTree :=
  DagTree.entry 8591773963 24698159300 103100195344 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p10_ent_11 : DagTree :=
  DagTree.entry 8591786139 24698171460 103100219680 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24702365764, next0 := 103104414240, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24702365764, next0 := 103104414240, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24714948676, next0 := 103116997152, footprint := 72, threats := ⟨206159216640, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 24714948676, next0 := 103116997152, footprint := 55, threats := ⟨3271569603, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 93417648196, next0 := 171819696672, footprint := 24, threats := ⟨51118080, 799296, 270400, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591786395, opp0 := 93417648196, next0 := 171819696672, footprint := 103, threats := ⟨209379668163, 7456159, 528515, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_12 : DagTree := DagTree.split p10_ent_10 111691969307 p10_ent_11

private noncomputable def p10_sub_13 : DagTree := DagTree.split p10_sub_9 111691968954 p10_sub_12

private noncomputable def p10_sub_14 : DagTree := DagTree.split p10_sub_6 111691964218 p10_sub_13

noncomputable def p10_chunk_15 : DagTree := p10_sub_14

private noncomputable def p10_ent_16 : DagTree :=
  DagTree.entry 8591786395 24698204228 103100252704 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_ent_17 : DagTree :=
  DagTree.entry 8591786443 24698204180 103100252704 [(1, .toTable 1)]

private noncomputable def p10_sub_18 : DagTree := DagTree.split p10_ent_16 111692039099 p10_ent_17

private noncomputable def p10_ent_19 : DagTree :=
  DagTree.entry 8591787467 24698204692 103100254240 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 24698270228, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595981771, opp0 := 24698270228, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24702398996, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24702398996, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24714981908, next0 := 103117096992, footprint := 72, threats := ⟨206159216640, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 24714981908, next0 := 103117096992, footprint := 55, threats := ⟨3271569603, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 93417681428, next0 := 171819796512, footprint := 24, threats := ⟨51118080, 799232, 270336, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591853003, opp0 := 93417681428, next0 := 171819796512, footprint := 103, threats := ⟨209379668163, 7456223, 528579, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_20 : DagTree :=
  DagTree.entry 8591819155 24698171468 103100252704 []

private noncomputable def p10_sub_21 : DagTree := DagTree.split p10_ent_19 111692041707 p10_ent_20

private noncomputable def p10_sub_22 : DagTree := DagTree.split p10_sub_18 111692039147 p10_sub_21

private noncomputable def p10_ent_23 : DagTree :=
  DagTree.entry 8593367053 24696623106 103100252240 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_24 : DagTree :=
  DagTree.entry 8593367105 24696623104 103100252290 [(1, .toTable 1)]

private noncomputable def p10_sub_25 : DagTree := DagTree.split p10_ent_23 111693619293 p10_ent_24

private noncomputable def p10_ent_26 : DagTree :=
  DagTree.entry 8593367117 24696623122 103100252320 []

private noncomputable def p10_ent_27 : DagTree :=
  DagTree.entry 8593367125 24696623114 103100252320 []

private noncomputable def p10_ent_28 : DagTree :=
  DagTree.entry 8593367361 24696623232 103100252674 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (4, .toTable 0), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p10_sub_29 : DagTree := DagTree.split p10_ent_27 111693619445 p10_ent_28

private noncomputable def p10_sub_30 : DagTree := DagTree.split p10_ent_26 111693619437 p10_sub_29

private noncomputable def p10_sub_31 : DagTree := DagTree.split p10_sub_25 111693619395 p10_sub_30

private noncomputable def p10_sub_32 : DagTree := DagTree.split p10_sub_22 111692071859 p10_sub_31

noncomputable def p10_chunk_33 : DagTree := p10_sub_32

noncomputable def p10_node_34 : DagTree := DagTree.split p10_chunk_15 111692005819 p10_chunk_33

private noncomputable def p10_ent_35 : DagTree :=
  DagTree.entry 8593367069 24696688642 103100317792 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 4784128, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 93416165378, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_36 : DagTree :=
  DagTree.entry 8591818827 24702365700 103104446608 [(0, .toTable 4), (1, .toTable 1), (2, .toTable 0), (4, .toTable 0), (6, .toTable 6)]

private noncomputable def p10_sub_37 : DagTree := DagTree.split p10_ent_35 111693684861 p10_ent_36

private noncomputable def p10_ent_38 : DagTree :=
  DagTree.entry 8591818963 24702365708 103104446752 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24702431244, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24702431244, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24719142924, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24719142924, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 93421842444, next0 := 171823923744, footprint := 20, threats := ⟨50343936, 66056, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 93421842444, next0 := 171823923744, footprint := 107, threats := ⟨209380442307, 8189399, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_39 : DagTree :=
  DagTree.entry 8591818966 24702365705 103104446752 []

private noncomputable def p10_sub_40 : DagTree := DagTree.split p10_ent_38 111696265715 p10_ent_39

private noncomputable def p10_sub_41 : DagTree := DagTree.split p10_sub_37 111696265435 p10_sub_40

private noncomputable def p10_ent_42 : DagTree :=
  DagTree.entry 8591818970 24702365701 103104446752 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24702431237, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24702431237, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24719142917, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24719142917, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 93421842437, next0 := 171823923744, footprint := 20, threats := ⟨50343936, 66048, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 93421842437, next0 := 171823923744, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_43 : DagTree :=
  DagTree.entry 8591819083 24702365828 103104446992 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591884619, opp0 := 24702365844, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591884619, opp0 := 24702365844, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24719143044, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24719143044, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 93421842564, next0 := 171823923744, footprint := 20, threats := ⟨50343936, 66048, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 93421842564, next0 := 171823923744, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_44 : DagTree := DagTree.split p10_ent_42 111696265722 p10_ent_43

private noncomputable def p10_ent_45 : DagTree :=
  DagTree.entry 8591819099 24702366340 103104447520 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591884635, opp0 := 24702367364, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591884635, opp0 := 24702367364, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24702431876, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24702431876, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24719143556, next0 := 103121225760, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 24719143556, next0 := 103121225760, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 93421843076, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 66048, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8591820123, opp0 := 93421843076, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_46 : DagTree :=
  DagTree.entry 8591818843 24702431236 103104512160 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24702431364, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93421907972, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_47 : DagTree :=
  DagTree.entry 8591851611 24702398468 103104512160 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591851867, opp0 := 24702398596, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 4194816, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591851867, opp0 := 24702398596, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toTable 6)]

private noncomputable def p10_sub_48 : DagTree := DagTree.split p10_ent_46 111696331003 p10_ent_47

private noncomputable def p10_sub_49 : DagTree := DagTree.split p10_ent_45 111696266619 p10_sub_48

private noncomputable def p10_sub_50 : DagTree := DagTree.split p10_sub_44 111696266075 p10_sub_49

private noncomputable def p10_sub_51 : DagTree := DagTree.split p10_sub_41 111696265718 p10_sub_50

noncomputable def p10_chunk_52 : DagTree := p10_sub_51

private noncomputable def p10_ent_53 : DagTree :=
  DagTree.entry 8591851613 24702398466 103104512160 [(4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146030805085, opp0 := 93421875202, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_54 : DagTree :=
  DagTree.entry 8593367069 24700817410 103104446560 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 4784128, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 93420294146, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_55 : DagTree := DagTree.split p10_ent_53 111696363773 p10_ent_54

private noncomputable def p10_ent_56 : DagTree :=
  DagTree.entry 8595963911 24698159176 103104385168 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 24698159192, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 24698159192, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 24698163272, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595963927, opp0 := 24698163272, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 93417635912, next0 := 171823866000, footprint := 17, threats := ⟨50331651, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 8595968007, opp0 := 93417635912, next0 := 171823866000, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_57 : DagTree :=
  DagTree.entry 8595963915 24698159172 103104385168 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 24698159188, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 24698159188, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 24698163268, next0 := 103121166480, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 24698163268, next0 := 103121166480, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 93417635908, next0 := 171823866000, footprint := 17, threats := ⟨50331651, 520, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 93417635908, next0 := 171823866000, footprint := 110, threats := ⟨209380454592, 8254935, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_58 : DagTree := DagTree.split p10_ent_56 111700349079 p10_ent_57

private noncomputable def p10_sub_59 : DagTree := DagTree.split p10_sub_55 111697813629 p10_sub_58

private noncomputable def p10_ent_60 : DagTree :=
  DagTree.entry 8595964167 24698159304 103104385552 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968263, opp0 := 24698159320, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968263, opp0 := 24698159320, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24714936520, next0 := 103121162784, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24714936520, next0 := 103121162784, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 93417636040, next0 := 171823862304, footprint := 20, threats := ⟨50343936, 520, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 93417636040, next0 := 171823862304, footprint := 107, threats := ⟨209380442307, 8254935, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_61 : DagTree :=
  DagTree.entry 8595964691 24698159308 103104386080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 24698160332, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 24698160332, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24698163404, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24698163404, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24714936524, next0 := 103121164320, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24714936524, next0 := 103121164320, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 93417636044, next0 := 171823863840, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 93417636044, next0 := 171823863840, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_62 : DagTree := DagTree.split p10_ent_60 111700349719 p10_ent_61

private noncomputable def p10_ent_63 : DagTree :=
  DagTree.entry 8595964694 24698159305 103104386080 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 24698160329, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 24698160329, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24698163401, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24698163401, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24714936521, next0 := 103121164320, footprint := 68, threats := ⟨206158442496, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24714936521, next0 := 103121164320, footprint := 59, threats := ⟨3272343747, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 93417636041, next0 := 171823863840, footprint := 20, threats := ⟨50343936, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 93417636041, next0 := 171823863840, footprint := 107, threats := ⟨209380442307, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_64 : DagTree :=
  DagTree.entry 8595980315 24698204164 103104446560 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 24698204228, next0 := 103121223840, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 24698204228, next0 := 103121223840, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 24714981380, next0 := 103121223840, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 24714981380, next0 := 103121223840, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596045851, opp0 := 93417680900, next0 := 171823988832, footprint := 18, threats := ⟨50331840, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 8596045851, opp0 := 93417680900, next0 := 171823988832, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_65 : DagTree :=
  DagTree.entry 8595980317 24698204162 103104446560 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596045853, opp0 := 24698204226, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596045853, opp0 := 24698204226, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24698269698, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24698269698, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24714981378, next0 := 103121223840, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24714981378, next0 := 103121223840, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 93417680898, next0 := 171823923360, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 93417680898, next0 := 171823923360, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_66 : DagTree := DagTree.split p10_ent_64 111700426875 p10_ent_65

private noncomputable def p10_sub_67 : DagTree := DagTree.split p10_ent_63 111700350774 p10_sub_66

private noncomputable def p10_sub_68 : DagTree := DagTree.split p10_sub_62 111700350771 p10_sub_67

private noncomputable def p10_sub_69 : DagTree := DagTree.split p10_sub_59 111700349083 p10_sub_68

noncomputable def p10_chunk_70 : DagTree := p10_sub_69

noncomputable def p10_node_71 : DagTree := DagTree.split p10_chunk_52 111696363771 p10_chunk_70

noncomputable def p10_node_72 : DagTree := DagTree.split p10_node_34 111693620035 p10_node_71

private noncomputable def p10_ent_73 : DagTree :=
  DagTree.entry 8595997469 24698187970 103104447520 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 24698188994, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 24698188994, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24698253506, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24698253506, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24714965186, next0 := 103121225760, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24714965186, next0 := 103121225760, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 93417664706, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 93417664706, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_74 : DagTree :=
  DagTree.entry 8590733326 24713887745 103114883152 [(0, .toTable 1)]

private noncomputable def p10_sub_75 : DagTree := DagTree.split p10_ent_73 111700444989 p10_ent_74

private noncomputable def p10_ent_76 : DagTree :=
  DagTree.entry 8590733390 24713887761 103114883232 []

private noncomputable def p10_ent_77 : DagTree :=
  DagTree.entry 8590733404 24713887747 103114883232 [(2, .toTable 1), (3, .toTable 1), (6, .toTable 1)]

private noncomputable def p10_sub_78 : DagTree := DagTree.split p10_ent_76 111705616622 p10_ent_77

private noncomputable def p10_sub_79 : DagTree := DagTree.split p10_sub_75 111705616478 p10_sub_78

private noncomputable def p10_ent_80 : DagTree :=
  DagTree.entry 8590733532 24713904131 103114899744 []

private noncomputable def p10_ent_81 : DagTree :=
  DagTree.entry 8590733532 24715984899 103116980512 []

private noncomputable def p10_sub_82 : DagTree := DagTree.split p10_ent_80 111705633276 p10_ent_81

private noncomputable def p10_ent_83 : DagTree :=
  DagTree.entry 8592846854 24713887753 103116996688 [(2, .toTable 4)]

private noncomputable def p10_ent_84 : DagTree :=
  DagTree.entry 8593367069 24713400322 103117029472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_85 : DagTree := DagTree.split p10_ent_83 111709843542 p10_ent_84

private noncomputable def p10_sub_86 : DagTree := DagTree.split p10_sub_82 111707714044 p10_sub_85

private noncomputable def p10_sub_87 : DagTree := DagTree.split p10_sub_79 111705616636 p10_sub_86

noncomputable def p10_chunk_88 : DagTree := p10_sub_87

private noncomputable def p10_ent_89 : DagTree :=
  DagTree.entry 8593367363 24713400448 103117029892 []

private noncomputable def p10_ent_90 : DagTree :=
  DagTree.entry 8591818843 24719142916 103121223840 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24719143044, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 24719143044, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93438619652, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 93438619652, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_91 : DagTree := DagTree.split p10_ent_89 111710397255 p10_ent_90

private noncomputable def p10_ent_92 : DagTree :=
  DagTree.entry 8591851739 24719175684 103121289504 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77311328475, opp0 := 24752730116, next0 := 171874320672, footprint := 18, threats := ⟨50331840, 512, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 77311328475, opp0 := 24752730116, next0 := 171874320672, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_ent_93 : DagTree :=
  DagTree.entry 8608047427 24698720384 103117029892 []

private noncomputable def p10_sub_94 : DagTree := DagTree.split p10_ent_92 111713141243 p10_ent_93

private noncomputable def p10_sub_95 : DagTree := DagTree.split p10_sub_91 111713042683 p10_sub_94

private noncomputable def p10_ent_96 : DagTree :=
  DagTree.entry 8608063811 24698704000 103117029892 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608129347, opp0 := 24702898304, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8608129347, opp0 := 24702898304, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_97 : DagTree :=
  DagTree.entry 8608063938 24698703873 103117029892 []

private noncomputable def p10_sub_98 : DagTree := DagTree.split p10_ent_96 111725093703 p10_ent_97

private noncomputable def p10_ent_99 : DagTree :=
  DagTree.entry 8610177025 24696655936 103117095042 [(1, .toTable 1)]

private noncomputable def p10_ent_100 : DagTree :=
  DagTree.entry 8610177281 24696656064 103117095426 [(1, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8610177283, opp0 := 24700850368, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8610177283, opp0 := 24700850368, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146049130753, opp0 := 93416132800, next0 := 309275525634, footprint := 72, threats := ⟨206159216640, 524288, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 146049130753, opp0 := 93416132800, next0 := 309275525634, footprint := 55, threats := ⟨3271569603, 7731167, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_101 : DagTree :=
  DagTree.entry 8610177283 24696656576 103117095940 []

private noncomputable def p10_sub_102 : DagTree := DagTree.split p10_ent_100 111727272707 p10_ent_101

private noncomputable def p10_sub_103 : DagTree := DagTree.split p10_ent_99 111727272067 p10_sub_102

private noncomputable def p10_sub_104 : DagTree := DagTree.split p10_sub_98 111725093830 p10_sub_103

private noncomputable def p10_sub_105 : DagTree := DagTree.split p10_sub_95 111725077319 p10_sub_104

noncomputable def p10_chunk_106 : DagTree := p10_sub_105

noncomputable def p10_node_107 : DagTree := DagTree.split p10_chunk_88 111710396541 p10_chunk_106

private noncomputable def p10_ent_108 : DagTree :=
  DagTree.entry 8608596043 24702365716 103121223840 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 24702365844, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 24702365844, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596171, opp0 := 24702431252, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8608596171, opp0 := 24702431252, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 93421842452, next0 := 309279654048, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 93421842452, next0 := 309279654048, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_109 : DagTree :=
  DagTree.entry 8608596107 24702365764 103121223952 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 24702365780, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 24702365780, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596123, opp0 := 24702431300, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8608596123, opp0 := 24702431300, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 93421842500, next0 := 171840700944, footprint := 5, threats := ⟨12291, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 93421842500, next0 := 171840700944, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_110 : DagTree := DagTree.split p10_ent_108 111729819883 p10_ent_109

private noncomputable def p10_ent_111 : DagTree :=
  DagTree.entry 8593367133 24746954754 103150583968 []

private noncomputable def p10_ent_112 : DagTree :=
  DagTree.entry 8608596363 24735920196 103154778640 []

private noncomputable def p10_sub_113 : DagTree := DagTree.split p10_ent_111 111743951101 p10_ent_112

private noncomputable def p10_sub_114 : DagTree := DagTree.split p10_sub_110 111729820059 p10_sub_113

private noncomputable def p10_ent_115 : DagTree :=
  DagTree.entry 8626401286 24713920521 103150583888 [(4, .toTable 3)]

private noncomputable def p10_ent_116 : DagTree :=
  DagTree.entry 8625406045 24719175682 103154843808 [(4, .toTable 6), (6, .toTable 4)]

private noncomputable def p10_sub_117 : DagTree := DagTree.split p10_ent_115 111776985174 p10_ent_116

private noncomputable def p10_ent_118 : DagTree :=
  DagTree.entry 8625438795 24719142932 103154843808 [(1, .toTable 4), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p10_ent_119 : DagTree :=
  DagTree.entry 8641618624 24698704128 103150584833 [(1, .toTable 4)]

private noncomputable def p10_ent_120 : DagTree :=
  DagTree.entry 8641601601 24702881792 103154745474 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_sub_121 : DagTree := DagTree.split p10_ent_119 111792203457 p10_ent_120

private noncomputable def p10_sub_122 : DagTree := DagTree.split p10_ent_118 111780282603 p10_sub_121

private noncomputable def p10_sub_123 : DagTree := DagTree.split p10_sub_117 111780249853 p10_sub_122

private noncomputable def p10_sub_124 : DagTree := DagTree.split p10_sub_114 111763375003 p10_sub_123

noncomputable def p10_chunk_125 : DagTree := p10_sub_124

private noncomputable def p10_ent_126 : DagTree :=
  DagTree.entry 8641601605 24702881794 103154745480 [(0, .toTable 0), (2, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_ent_127 : DagTree :=
  DagTree.entry 8641601621 24702881802 103154745504 [(2, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_sub_128 : DagTree := DagTree.split p10_ent_126 111796347085 p10_ent_127

private noncomputable def p10_ent_129 : DagTree :=
  DagTree.entry 8641667137 24702914560 103154843778 [(0, .toTable 0), (1, .toTable 4), (6, .toTable 4)]

private noncomputable def p10_ent_130 : DagTree :=
  DagTree.entry 8641667141 24702914562 103154843784 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_sub_131 : DagTree := DagTree.split p10_ent_129 111796510915 p10_ent_130

private noncomputable def p10_sub_132 : DagTree := DagTree.split p10_sub_128 111796347125 p10_sub_131

private noncomputable def p10_ent_133 : DagTree :=
  DagTree.entry 8641667157 24702914570 103154843808 [(6, .toTable 4)]

private noncomputable def p10_ent_134 : DagTree :=
  DagTree.entry 8641684160 24702898432 103154844673 [(1, .toTable 0)]

private noncomputable def p10_sub_135 : DagTree := DagTree.split p10_ent_133 111796510965 p10_ent_134

private noncomputable def p10_ent_136 : DagTree :=
  DagTree.entry 8641684162 24702898433 103154844676 [(1, .toTable 0)]

private noncomputable def p10_ent_137 : DagTree :=
  DagTree.entry 8641684161 24702899456 103154845698 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_138 : DagTree :=
  DagTree.entry 8641684165 24702899458 103154845704 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_sub_139 : DagTree := DagTree.split p10_ent_137 111796529859 p10_ent_138

private noncomputable def p10_sub_140 : DagTree := DagTree.split p10_ent_136 111796528838 p10_sub_139

private noncomputable def p10_sub_141 : DagTree := DagTree.split p10_sub_135 111796528833 p10_sub_140

private noncomputable def p10_sub_142 : DagTree := DagTree.split p10_sub_132 111796510925 p10_sub_141

noncomputable def p10_chunk_143 : DagTree := p10_sub_142

noncomputable def p10_node_144 : DagTree := DagTree.split p10_chunk_125 111796347075 p10_chunk_143

noncomputable def p10_node_145 : DagTree := DagTree.split p10_node_107 111727273223 p10_node_144

noncomputable def p10_node_146 : DagTree := DagTree.split p10_node_72 111700426877 p10_node_145

private noncomputable def p10_ent_147 : DagTree :=
  DagTree.entry 8641684166 24702899457 103154845704 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_148 : DagTree :=
  DagTree.entry 8641684181 24702899466 103154845728 [(6, .toTable 4)]

private noncomputable def p10_sub_149 : DagTree := DagTree.split p10_ent_147 111796529870 p10_ent_148

private noncomputable def p10_ent_150 : DagTree :=
  DagTree.entry 8641684182 24702899465 103154845728 [(6, .toTable 4)]

private noncomputable def p10_ent_151 : DagTree :=
  DagTree.entry 8645780160 24698704128 103154746369 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8645781184, opp0 := 24698704129, next0 := 103154747394, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8645781184, opp0 := 24698704129, next0 := 103154747394, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8645780161, opp0 := 24698705152, next0 := 103154747394, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8645780161, opp0 := 24698705152, next0 := 103154747394, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712889024, opp0 := 93418180864, next0 := 171941331969, footprint := 3, threats := ⟨195, 520, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 8712889024, opp0 := 93418180864, next0 := 171941331969, footprint := 124, threats := ⟨209430786048, 8254935, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_152 : DagTree := DagTree.split p10_ent_150 111796529910 p10_ent_151

private noncomputable def p10_sub_153 : DagTree := DagTree.split p10_sub_149 111796529909 p10_sub_152

private noncomputable def p10_ent_154 : DagTree :=
  DagTree.entry 8645812545 24698704002 103154778628 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921409, opp0 := 24698769538, next0 := 103221953028, footprint := 65, threats := ⟨206158430211, 0, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 8712921409, opp0 := 24698769538, next0 := 103221953028, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921409, opp0 := 93418180738, next0 := 171941364228, footprint := 5, threats := ⟨12291, 522, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 8712921409, opp0 := 93418180738, next0 := 171941364228, footprint := 122, threats := ⟨209430773952, 8254933, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_155 : DagTree :=
  DagTree.entry 8626909212 24780472323 103217643616 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 24780472387, next0 := 103221837984, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 24780472387, next0 := 103221837984, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 24780488707, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 24780488707, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 3), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 93499949059, next0 := 171941314656, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8631103516, opp0 := 93499949059, next0 := 171941314656, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_156 : DagTree := DagTree.split p10_ent_154 111800591173 p10_ent_155

private noncomputable def p10_ent_157 : DagTree :=
  DagTree.entry 8626909276 24784666627 103221837984 [(4, .toTable 2)]

private noncomputable def p10_ent_158 : DagTree :=
  DagTree.entry 8630595590 24781029385 103221887056 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 24781029401, next0 := 103221887136, footprint := 68, threats := ⟨206158442496, 1064960, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 24781029401, next0 := 103221887136, footprint := 59, threats := ⟨3272343747, 7190495, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 24781094921, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 24781094921, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 93500506121, next0 := 171941363808, footprint := 6, threats := ⟨12480, 16640, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 93500506121, next0 := 171941363808, footprint := 121, threats := ⟨209430773763, 8238815, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_159 : DagTree := DagTree.split p10_ent_157 111848747260 p10_ent_158

private noncomputable def p10_sub_160 : DagTree := DagTree.split p10_sub_156 111844552828 p10_sub_159

private noncomputable def p10_sub_161 : DagTree := DagTree.split p10_sub_153 111800526529 p10_sub_160

noncomputable def p10_chunk_162 : DagTree := p10_sub_161

private noncomputable def p10_ent_163 : DagTree :=
  DagTree.entry 8641577420 24763699203 103215538704 []

private noncomputable def p10_ent_164 : DagTree :=
  DagTree.entry 8643698702 24767926273 103221887056 [(0, .toTable 1)]

private noncomputable def p10_sub_165 : DagTree := DagTree.split p10_ent_163 111857116124 p10_ent_164

private noncomputable def p10_ent_166 : DagTree :=
  DagTree.entry 8643698766 24767926289 103221887136 [(4, .toTable 1)]

private noncomputable def p10_ent_167 : DagTree :=
  DagTree.entry 8643698774 24767926281 103221887136 [(4, .toTable 1)]

private noncomputable def p10_sub_168 : DagTree := DagTree.split p10_ent_166 111865585902 p10_ent_167

private noncomputable def p10_sub_169 : DagTree := DagTree.split p10_sub_165 111865585758 p10_sub_168

private noncomputable def p10_ent_170 : DagTree :=
  DagTree.entry 8643698778 24767926277 103221887136 [(4, .toTable 1)]

private noncomputable def p10_ent_171 : DagTree :=
  DagTree.entry 8658927707 24752697348 103221887136 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8658927835, opp0 := 24752762884, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8658927835, opp0 := 24752762884, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8793145435, opp0 := 93472174084, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 65536, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8793145435, opp0 := 93472174084, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 8189919, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_172 : DagTree := DagTree.split p10_ent_170 111865585914 p10_ent_171

private noncomputable def p10_ent_173 : DagTree :=
  DagTree.entry 8675704859 24735920196 103221887136 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8675704987, opp0 := 24735985732, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8675704987, opp0 := 24735985732, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8809922587, opp0 := 93455396932, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 65536, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8809922587, opp0 := 93455396932, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 8189919, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_174 : DagTree :=
  DagTree.entry 8675704907 24735920148 103221887136 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8675705035, opp0 := 24735985684, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8675705035, opp0 := 24735985684, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8809922635, opp0 := 93455396884, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 65536, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8809922635, opp0 := 93455396884, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 8189919, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_175 : DagTree :=
  DagTree.entry 8692547659 24719143060 103221952800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826765387, opp0 := 24719143316, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8826765387, opp0 := 24719143316, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_176 : DagTree := DagTree.split p10_ent_174 111897592043 p10_ent_175

private noncomputable def p10_sub_177 : DagTree := DagTree.split p10_ent_173 111897591995 p10_sub_176

private noncomputable def p10_sub_178 : DagTree := DagTree.split p10_sub_172 111880814843 p10_sub_177

private noncomputable def p10_sub_179 : DagTree := DagTree.split p10_sub_169 111865585910 p10_sub_178

noncomputable def p10_chunk_180 : DagTree := p10_sub_179

noncomputable def p10_node_181 : DagTree := DagTree.split p10_chunk_162 111852482646 p10_chunk_180

private noncomputable def p10_ent_182 : DagTree :=
  DagTree.entry 8708726978 24698704129 103217693188 [(4, .toTable 3)]

private noncomputable def p10_ent_183 : DagTree :=
  DagTree.entry 8708727488 24698705152 103217694721 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p10_sub_184 : DagTree := DagTree.split p10_ent_182 111926420166 p10_ent_183

private noncomputable def p10_ent_185 : DagTree :=
  DagTree.entry 8708710465 24702881920 103221854466 []

private noncomputable def p10_ent_186 : DagTree :=
  DagTree.entry 8708776001 24702914688 103221952770 []

private noncomputable def p10_sub_187 : DagTree := DagTree.split p10_ent_185 111930564931 p10_ent_186

private noncomputable def p10_sub_188 : DagTree := DagTree.split p10_sub_184 111926422209 p10_sub_187

private noncomputable def p10_ent_189 : DagTree :=
  DagTree.entry 8626925660 24918884355 103356072096 [(2, .toTable 4)]

private noncomputable def p10_ent_190 : DagTree :=
  DagTree.entry 8626938075 24918904836 103356104992 []

private noncomputable def p10_sub_191 : DagTree := DagTree.split p10_ent_189 111982997756 p10_ent_190

private noncomputable def p10_ent_192 : DagTree :=
  DagTree.entry 8631103516 24914690051 103356055648 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631119900, opp0 := 24914690115, next0 := 103356072096, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8631119900, opp0 := 24914690115, next0 := 103356072096, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 24914706435, next0 := 103356072096, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 24914706435, next0 := 103356072096, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 25183125507, next0 := 103624491168, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 25183125507, next0 := 103624491168, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 93634166787, next0 := 172075532448, footprint := 20, threats := ⟨50343936, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8631103580, opp0 := 93634166787, next0 := 172075532448, footprint := 107, threats := ⟨209380442307, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_193 : DagTree :=
  DagTree.entry 8643698695 24902144000 103356104776 [(0, .toTable 0)]

private noncomputable def p10_ent_194 : DagTree :=
  DagTree.entry 8643698711 24902144008 103356104800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912134167, opp0 := 24902209544, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912134167, opp0 := 24902209544, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (6, .toTable 6)]

private noncomputable def p10_sub_195 : DagTree := DagTree.split p10_ent_193 111999803471 p10_ent_194

private noncomputable def p10_sub_196 : DagTree := DagTree.split p10_ent_192 111987159164 p10_sub_195

private noncomputable def p10_sub_197 : DagTree := DagTree.split p10_sub_191 111983043067 p10_sub_196

private noncomputable def p10_sub_198 : DagTree := DagTree.split p10_sub_188 111930728771 p10_sub_197

noncomputable def p10_chunk_199 : DagTree := p10_sub_198

private noncomputable def p10_ent_200 : DagTree :=
  DagTree.entry 8643698715 24902144004 103356104800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912134171, opp0 := 24902209540, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912134171, opp0 := 24902209540, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (6, .toTable 6)]

private noncomputable def p10_ent_201 : DagTree :=
  DagTree.entry 8643698894 24902144017 103356104992 []

private noncomputable def p10_sub_202 : DagTree := DagTree.split p10_ent_200 111999803515 p10_ent_201

private noncomputable def p10_ent_203 : DagTree :=
  DagTree.entry 8643698902 24902144009 103356104992 []

private noncomputable def p10_ent_204 : DagTree :=
  DagTree.entry 8643698906 24902144005 103356104992 []

private noncomputable def p10_sub_205 : DagTree := DagTree.split p10_ent_203 111999803894 p10_ent_204

private noncomputable def p10_sub_206 : DagTree := DagTree.split p10_sub_202 111999803886 p10_sub_205

private noncomputable def p10_ent_207 : DagTree :=
  DagTree.entry 8643699011 24902144128 103356105220 []

private noncomputable def p10_ent_208 : DagTree :=
  DagTree.entry 8658927835 24886915076 103356104992 []

private noncomputable def p10_sub_209 : DagTree := DagTree.split p10_ent_207 111999804231 p10_ent_208

private noncomputable def p10_ent_210 : DagTree :=
  DagTree.entry 8675704987 24870137924 103356104992 []

private noncomputable def p10_ent_211 : DagTree :=
  DagTree.entry 8675770443 24870137876 103356170400 [(4, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146114723915, opp0 := 93589614612, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146114723915, opp0 := 93589614612, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_212 : DagTree :=
  DagTree.entry 8694046749 24851795970 103356104800 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (6, .toTable 6)]

private noncomputable def p10_sub_213 : DagTree := DagTree.split p10_ent_211 112031940843 p10_ent_212

private noncomputable def p10_sub_214 : DagTree := DagTree.split p10_ent_210 112031809979 p10_sub_213

private noncomputable def p10_sub_215 : DagTree := DagTree.split p10_sub_209 112015032827 p10_sub_214

private noncomputable def p10_sub_216 : DagTree := DagTree.split p10_sub_206 111999803898 p10_sub_215

noncomputable def p10_chunk_217 : DagTree := p10_sub_216

noncomputable def p10_node_218 : DagTree := DagTree.split p10_chunk_199 111999803511 p10_chunk_217

noncomputable def p10_node_219 : DagTree := DagTree.split p10_node_181 111914500459 p10_node_218

private noncomputable def p10_ent_220 : DagTree :=
  DagTree.entry 8694046877 24851796034 103356104992 []

private noncomputable def p10_ent_221 : DagTree :=
  DagTree.entry 8698306689 24847601730 103356170500 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toMirror 6), (6, .toTable 4)]

private noncomputable def p10_sub_222 : DagTree := DagTree.split p10_ent_220 112050151869 p10_ent_221

private noncomputable def p10_ent_223 : DagTree :=
  DagTree.entry 8698306697 24847601734 103356170512 []

private noncomputable def p10_ent_224 : DagTree :=
  DagTree.entry 8712921282 24832921857 103356105220 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 24832987393, next0 := 103356170760, footprint := 80, threats := ⟨206208761856, 524288, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 24832987393, next0 := 103356170760, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 25101357313, next0 := 103624540680, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 25101357313, next0 := 103624540680, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 93552398593, next0 := 172075581960, footprint := 20, threats := ⟨50343936, 533000, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 93552398593, next0 := 172075581960, footprint := 107, threats := ⟨209380442307, 7722455, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_225 : DagTree := DagTree.split p10_ent_223 112054477209 p10_ent_224

private noncomputable def p10_sub_226 : DagTree := DagTree.split p10_sub_222 112054477189 p10_sub_225

private noncomputable def p10_ent_227 : DagTree :=
  DagTree.entry 8760619094 24785223817 103356104992 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029054550, opp0 := 24785289353, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 9029054550, opp0 := 24785289353, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760684630, opp0 := 25053659273, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 5242880, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8760684630, opp0 := 25053659273, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 3012575, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 93504700553, next0 := 172075581984, footprint := 20, threats := ⟨50343936, 81920, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 93504700553, next0 := 172075581984, footprint := 107, threats := ⟨209380442307, 8173535, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_228 : DagTree :=
  DagTree.entry 8643764247 25170579464 103624605792 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717719, opp0 := 93890056200, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_229 : DagTree := DagTree.split p10_ent_227 112116724086 p10_ent_228

private noncomputable def p10_ent_230 : DagTree :=
  DagTree.entry 8643764251 25170579460 103624605792 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146082717723, opp0 := 93890056196, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_231 : DagTree :=
  DagTree.entry 8675770571 25138573332 103624605984 []

private noncomputable def p10_ent_232 : DagTree :=
  DagTree.entry 8694112285 25120231426 103624605792 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93839708162, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 4194304, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146133065757, opp0 := 93839708162, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 4061151, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_233 : DagTree := DagTree.split p10_ent_231 112300376555 p10_ent_232

private noncomputable def p10_sub_234 : DagTree := DagTree.split p10_ent_230 112268370043 p10_sub_233

private noncomputable def p10_sub_235 : DagTree := DagTree.split p10_sub_229 112268370039 p10_sub_234

private noncomputable def p10_sub_236 : DagTree := DagTree.split p10_sub_226 112069026502 p10_sub_235

noncomputable def p10_chunk_237 : DagTree := p10_sub_236

private noncomputable def p10_ent_238 : DagTree :=
  DagTree.entry 8694112413 25120231490 103624605984 []

private noncomputable def p10_ent_239 : DagTree :=
  DagTree.entry 8826126727 24983896640 103620285448 [(0, .toTable 0)]

private noncomputable def p10_sub_240 : DagTree := DagTree.split p10_ent_238 112318718397 p10_ent_239

private noncomputable def p10_ent_241 : DagTree :=
  DagTree.entry 8826126743 24983896648 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 24983897672, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 24983897672, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24983900744, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4460608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24983900744, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3794847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24988090952, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24988090952, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 93703373384, next0 := 172339763232, footprint := 12, threats := ⟨798720, 331848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 93703373384, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 7923607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_242 : DagTree :=
  DagTree.entry 8826126747 24983896644 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 24983897668, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 24983897668, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 24988090948, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 24988090948, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 93703373380, next0 := 172339763232, footprint := 12, threats := ⟨798720, 331840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 93703373380, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 7923615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_243 : DagTree := DagTree.split p10_ent_241 112446412215 p10_ent_242

private noncomputable def p10_sub_244 : DagTree := DagTree.split p10_sub_240 112446412175 p10_sub_243

private noncomputable def p10_ent_245 : DagTree :=
  DagTree.entry 8826126749 24983896642 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 24983897666, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 24983897666, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 24988090946, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 24988090946, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 93703373378, next0 := 172339763232, footprint := 12, threats := ⟨798720, 331840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 93703373378, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 7923615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_246 : DagTree :=
  DagTree.entry 8895361116 24918917123 103624540320 []

private noncomputable def p10_sub_247 : DagTree := DagTree.split p10_ent_245 112446412221 p10_ent_246

private noncomputable def p10_ent_248 : DagTree :=
  DagTree.entry 8962482205 24851861506 103624605792 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 146401435677, opp0 := 93571338242, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_249 : DagTree :=
  DagTree.entry 8962482333 24851861570 103624605984 []

private noncomputable def p10_ent_250 : DagTree :=
  DagTree.entry 9698631745 23645949952 103154843778 [(0, .toTable 0), (1, .toTable 4), (6, .toTable 4)]

private noncomputable def p10_sub_251 : DagTree := DagTree.split p10_ent_249 112587088317 p10_ent_250

private noncomputable def p10_sub_252 : DagTree := DagTree.split p10_ent_248 112587087997 p10_sub_251

private noncomputable def p10_sub_253 : DagTree := DagTree.split p10_sub_247 112519901436 p10_sub_252

private noncomputable def p10_sub_254 : DagTree := DagTree.split p10_sub_244 112446412219 p10_sub_253

noncomputable def p10_chunk_255 : DagTree := p10_sub_254

noncomputable def p10_node_256 : DagTree := DagTree.split p10_chunk_237 112318718077 p10_chunk_255

private noncomputable def p10_ent_257 : DagTree :=
  DagTree.entry 9698631749 23645949954 103154843784 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_258 : DagTree :=
  DagTree.entry 9698631765 23645949962 103154843808 [(6, .toTable 4)]

private noncomputable def p10_sub_259 : DagTree := DagTree.split p10_ent_257 112853475533 p10_ent_258

private noncomputable def p10_ent_260 : DagTree :=
  DagTree.entry 9765740609 23645950080 103221952770 []

private noncomputable def p10_ent_261 : DagTree :=
  DagTree.entry 9700663381 23845146634 103356072096 []

private noncomputable def p10_sub_262 : DagTree := DagTree.split p10_ent_260 112987693379 p10_ent_261

private noncomputable def p10_sub_263 : DagTree := DagTree.split p10_sub_259 112853475573 p10_sub_262

private noncomputable def p10_ent_264 : DagTree :=
  DagTree.entry 9969078405 23845142594 103624483080 [(0, .toTable 0), (1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408031877, opp0 := 92564619330, next0 := 309782913288, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147408031877, opp0 := 92564619330, next0 := 309782913288, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_265 : DagTree :=
  DagTree.entry 9969078421 23845142602 103624483104 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408031893, opp0 := 92564619338, next0 := 309782913312, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147408031893, opp0 := 92564619338, next0 := 309782913312, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_266 : DagTree := DagTree.split p10_ent_264 113593561485 p10_ent_265

private noncomputable def p10_ent_267 : DagTree :=
  DagTree.entry 9969078917 23845142850 103624483848 [(0, .toTable 0), (1, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032389, opp0 := 92564619586, next0 := 309782914056, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147408032389, opp0 := 92564619586, next0 := 309782914056, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_268 : DagTree :=
  DagTree.entry 9969078933 23845142858 103624483872 [(1, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032405, opp0 := 92564619594, next0 := 309782914080, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147408032405, opp0 := 92564619594, next0 := 309782914080, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_269 : DagTree :=
  DagTree.entry 9969078937 23845142854 103624483872 [(1, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032409, opp0 := 92564619590, next0 := 309782914080, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 147408032409, opp0 := 92564619590, next0 := 309782914080, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_270 : DagTree := DagTree.split p10_ent_268 113593562805 p10_ent_269

private noncomputable def p10_sub_271 : DagTree := DagTree.split p10_ent_267 113593562765 p10_sub_270

private noncomputable def p10_sub_272 : DagTree := DagTree.split p10_sub_266 113593561525 p10_sub_271

private noncomputable def p10_sub_273 : DagTree := DagTree.split p10_sub_263 113056735477 p10_sub_272

noncomputable def p10_chunk_274 : DagTree := p10_sub_273

private noncomputable def p10_ent_275 : DagTree :=
  DagTree.entry 9969078925 23845143874 103624484880 [(0, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032397, opp0 := 92564620610, next0 := 309782915088, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 147408032397, opp0 := 92564620610, next0 := 309782915088, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_276 : DagTree :=
  DagTree.entry 9969086601 23845142598 103624491280 []

private noncomputable def p10_sub_277 : DagTree := DagTree.split p10_ent_275 113593563805 p10_ent_276

private noncomputable def p10_ent_278 : DagTree :=
  DagTree.entry 9969087117 23845143890 103624493088 []

private noncomputable def p10_ent_279 : DagTree :=
  DagTree.entry 9969087125 23845143882 103624493088 []

private noncomputable def p10_sub_280 : DagTree := DagTree.split p10_ent_278 113593580205 p10_ent_279

private noncomputable def p10_sub_281 : DagTree := DagTree.split p10_sub_277 113593577881 p10_sub_280

private noncomputable def p10_ent_282 : DagTree :=
  DagTree.entry 9969087129 23845143878 103624493088 []

private noncomputable def p10_ent_283 : DagTree :=
  DagTree.entry 9969088137 23845142870 103624493088 []

private noncomputable def p10_sub_284 : DagTree := DagTree.split p10_ent_282 113593580217 p10_ent_283

private noncomputable def p10_ent_285 : DagTree :=
  DagTree.entry 10757678656 22553350528 103121291265 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10757678658, opp0 := 22553350529, next0 := 103121291268, footprint := 65, threats := ⟨206158430211, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 10757678658, opp0 := 22553350529, next0 := 103121291268, footprint := 62, threats := ⟨3272356032, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_286 : DagTree :=
  DagTree.entry 10757694528 22553334656 103121291265 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10757694530, opp0 := 22553334657, next0 := 103121291268, footprint := 65, threats := ⟨206158430211, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 10757694530, opp0 := 22553334657, next0 := 103121291268, footprint := 62, threats := ⟨3272356032, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_287 : DagTree :=
  DagTree.entry 10760306770 22550720653 103121289504 [(4, .toTable 4), (6, .toTable 4)]

private noncomputable def p10_sub_288 : DagTree := DagTree.split p10_ent_286 113878985793 p10_ent_287

private noncomputable def p10_sub_289 : DagTree := DagTree.split p10_ent_285 113878969921 p10_sub_288

private noncomputable def p10_sub_290 : DagTree := DagTree.split p10_sub_284 113593581225 p10_sub_289

private noncomputable def p10_sub_291 : DagTree := DagTree.split p10_sub_281 113593580213 p10_sub_290

noncomputable def p10_chunk_292 : DagTree := p10_sub_291

noncomputable def p10_node_293 : DagTree := DagTree.split p10_chunk_274 113593562809 p10_chunk_292

noncomputable def p10_node_294 : DagTree := DagTree.split p10_node_256 112853475523 p10_node_293

noncomputable def p10_node_295 : DagTree := DagTree.split p10_node_219 112050151549 p10_node_294

noncomputable def p10_node_296 : DagTree := DagTree.split p10_node_146 111796529869 p10_node_295

private noncomputable def p10_ent_297 : DagTree :=
  DagTree.entry 10742457934 22602125713 103154845728 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 22669234577, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 22669234577, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_ent_298 : DagTree :=
  DagTree.entry 10789601411 22550720588 103150584080 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 82)))]

private noncomputable def p10_sub_299 : DagTree := DagTree.split p10_ent_297 113897303662 p10_ent_298

private noncomputable def p10_ent_300 : DagTree :=
  DagTree.entry 10789601427 22550786124 103150649632 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_ent_301 : DagTree :=
  DagTree.entry 10789601427 22554914892 103154778400 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_sub_302 : DagTree := DagTree.split p10_ent_300 113940251059 p10_ent_301

private noncomputable def p10_sub_303 : DagTree := DagTree.split p10_sub_299 113940185491 p10_sub_302

private noncomputable def p10_ent_304 : DagTree :=
  DagTree.entry 10793795650 22550720525 103154778256 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p10_ent_305 : DagTree :=
  DagTree.entry 10793795666 22550786061 103154843808 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_sub_306 : DagTree := DagTree.split p10_ent_304 113948573906 p10_ent_305

private noncomputable def p10_ent_307 : DagTree :=
  DagTree.entry 10789093575 22622597120 103221952776 [(0, .toTable 1)]

private noncomputable def p10_ent_308 : DagTree :=
  DagTree.entry 10789093831 22622597128 103221953040 []

private noncomputable def p10_sub_309 : DagTree := DagTree.split p10_ent_307 114011046351 p10_ent_308

private noncomputable def p10_sub_310 : DagTree := DagTree.split p10_sub_306 113948639474 p10_sub_309

private noncomputable def p10_sub_311 : DagTree := DagTree.split p10_sub_303 113944379827 p10_sub_310

noncomputable def p10_chunk_312 : DagTree := p10_sub_311

private noncomputable def p10_ent_313 : DagTree :=
  DagTree.entry 10827415634 22584275085 103221952800 []

private noncomputable def p10_ent_314 : DagTree :=
  DagTree.entry 10789093827 22752620544 103351976452 []

private noncomputable def p10_sub_315 : DagTree := DagTree.split p10_ent_313 114049368434 p10_ent_314

private noncomputable def p10_ent_316 : DagTree :=
  DagTree.entry 10789070274 22756725249 103356057604 [(4, .toTable 0), (6, .toTable 6)]

private noncomputable def p10_ent_317 : DagTree :=
  DagTree.entry 10789070278 23025160705 103624493064 []

private noncomputable def p10_sub_318 : DagTree := DagTree.split p10_ent_316 114145127878 p10_ent_317

private noncomputable def p10_sub_319 : DagTree := DagTree.split p10_sub_315 114141070279 p10_sub_318

private noncomputable def p10_ent_320 : DagTree :=
  DagTree.entry 11812471196 21494235715 103116968992 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 21494236739, next0 := 103121164320, footprint := 68, threats := ⟨206158442496, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 21494236739, next0 := 103121164320, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 90213712451, next0 := 171840640032, footprint := 6, threats := ⟨12480, 642, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 90213712451, next0 := 171840640032, footprint := 121, threats := ⟨209430773763, 8254813, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_321 : DagTree :=
  DagTree.entry 11812472220 21498430019 103121164320 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 66048, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11846026652, opp0 := 90217906755, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 66048, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 11846026652, opp0 := 90217906755, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_322 : DagTree := DagTree.split p10_ent_320 114929440188 p10_ent_321

private noncomputable def p10_ent_323 : DagTree :=
  DagTree.entry 11812472220 21527790147 103150524448 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 66048, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816666524, opp0 := 90247266883, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 11816666524, opp0 := 90247266883, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_324 : DagTree :=
  DagTree.entry 11846119938 21498462657 103154844676 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 6), (6, .toMirror 6)]

private noncomputable def p10_ent_325 : DagTree :=
  DagTree.entry 11846119942 21498463681 103154845704 [(0, .toTable 0), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21565572545, next0 := 103356172296, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21565572545, next0 := 103356172296, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285073414, opp0 := 90217940417, next0 := 309313275912, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285073414, opp0 := 90217940417, next0 := 309313275912, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_326 : DagTree := DagTree.split p10_ent_324 115000964614 p10_ent_325

private noncomputable def p10_sub_327 : DagTree := DagTree.split p10_ent_323 114962996668 p10_sub_326

private noncomputable def p10_sub_328 : DagTree := DagTree.split p10_sub_322 114933636540 p10_sub_327

private noncomputable def p10_sub_329 : DagTree := DagTree.split p10_sub_319 114413563342 p10_sub_328

noncomputable def p10_chunk_330 : DagTree := p10_sub_329

noncomputable def p10_node_331 : DagTree := DagTree.split p10_chunk_312 114011046871 p10_chunk_330

private noncomputable def p10_ent_332 : DagTree :=
  DagTree.entry 11846119958 21498463689 103154845728 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21565572553, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21565572553, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285073430, opp0 := 90217940425, next0 := 309313275936, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285073430, opp0 := 90217940425, next0 := 309313275936, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_333 : DagTree :=
  DagTree.entry 11846120962 21498462661 103154845704 [(0, .toTable 0), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980338690, opp0 := 21565571525, next0 := 103356172296, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980338690, opp0 := 21565571525, next0 := 103356172296, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285074434, opp0 := 90217939397, next0 := 309313275912, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285074434, opp0 := 90217939397, next0 := 309313275912, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_334 : DagTree := DagTree.split p10_ent_332 115000965686 p10_ent_333

private noncomputable def p10_ent_335 : DagTree :=
  DagTree.entry 11846120978 21498462669 103154845728 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980338706, opp0 := 21565571533, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980338706, opp0 := 21565571533, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 90217939405, next0 := 309313275936, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 149285074450, opp0 := 90217939405, next0 := 309313275936, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_336 : DagTree :=
  DagTree.entry 11846045703 21695569992 103351877776 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p10_sub_337 : DagTree := DagTree.split p10_ent_335 115000966706 p10_ent_336

private noncomputable def p10_sub_338 : DagTree := DagTree.split p10_sub_334 115000966666 p10_sub_337

private noncomputable def p10_ent_339 : DagTree :=
  DagTree.entry 11846030983 21699764552 103356057616 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12114466439, opp0 := 21699764568, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 12114466439, opp0 := 21699764568, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (6, .toTable 6)]

private noncomputable def p10_ent_340 : DagTree :=
  DagTree.entry 11846045831 21699764296 103356072208 []

private noncomputable def p10_sub_341 : DagTree := DagTree.split p10_ent_339 115202088599 p10_ent_340

private noncomputable def p10_ent_342 : DagTree :=
  DagTree.entry 11946689948 21594899011 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21599093315, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21599093315, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21863334467, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 5242880, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21863334467, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3012575, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 90314375747, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 0, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 90314375747, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 8255455, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_343 : DagTree :=
  DagTree.entry 11980272134 21565571521 103356105736 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21565572545, next0 := 103356172296, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21565572545, next0 := 103356172296, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12248707590, opp0 := 21565637057, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 12248707590, opp0 := 21565637057, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21834006977, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 11980337670, opp0 := 21834006977, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980273158, opp0 := 90285048257, next0 := 172075583496, footprint := 20, threats := ⟨50343936, 65664, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11980273158, opp0 := 90285048257, next0 := 172075583496, footprint := 107, threats := ⟨209380442307, 8189791, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_344 : DagTree :=
  DagTree.entry 11980272150 21565571529 103356105760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21565572553, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21565572553, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12248707606, opp0 := 21565637065, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 12248707606, opp0 := 21565637065, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21834006985, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 4194312, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 11980337686, opp0 := 21834006985, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 4061143, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980273174, opp0 := 90285048265, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 65664, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 11980273174, opp0 := 90285048265, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 8189791, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_345 : DagTree := DagTree.split p10_ent_343 115336377870 p10_ent_344

private noncomputable def p10_sub_346 : DagTree := DagTree.split p10_ent_342 115298540988 p10_sub_345

private noncomputable def p10_sub_347 : DagTree := DagTree.split p10_sub_341 115202118039 p10_sub_346

private noncomputable def p10_sub_348 : DagTree := DagTree.split p10_sub_338 115197923479 p10_sub_347

noncomputable def p10_chunk_349 : DagTree := p10_sub_348

private noncomputable def p10_ent_350 : DagTree :=
  DagTree.entry 11846030999 21968200008 103624493088 [(6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 90687676744, next0 := 309782923296, footprint := 68, threats := ⟨206158442496, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 149284984471, opp0 := 90687676744, next0 := 309782923296, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_351 : DagTree :=
  DagTree.entry 11850248199 21964095680 103624605960 []

private noncomputable def p10_sub_352 : DagTree := DagTree.split p10_ent_350 115470524087 p10_ent_351

private noncomputable def p10_ent_353 : DagTree :=
  DagTree.entry 11850313729 21964030144 103624605954 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314241, opp0 := 21964030400, next0 := 103624606722, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 11850314241, opp0 := 21964030400, next0 := 103624606722, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_354 : DagTree :=
  DagTree.entry 11850313733 21964030146 103624605960 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 21964030402, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 11850314245, opp0 := 21964030402, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_355 : DagTree := DagTree.split p10_ent_353 115474919683 p10_ent_354

private noncomputable def p10_sub_356 : DagTree := DagTree.split p10_sub_352 115474854159 p10_sub_355

private noncomputable def p10_ent_357 : DagTree :=
  DagTree.entry 12118683650 21695594689 103624540420 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 0), (6, .toTable 2)]

private noncomputable def p10_ent_358 : DagTree :=
  DagTree.entry 12118683658 21695594693 103624540432 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p10_sub_359 : DagTree := DagTree.split p10_ent_357 115743224070 p10_ent_358

private noncomputable def p10_ent_360 : DagTree :=
  DagTree.entry 12118683654 21695660225 103624605960 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 21695660481, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 12118684166, opp0 := 21695660481, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_361 : DagTree :=
  DagTree.entry 12118749188 21695594691 103624605960 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12118749700, opp0 := 21695594947, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 12118749700, opp0 := 21695594947, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_362 : DagTree :=
  DagTree.entry 15037891776 18256237313 103104391170 [(0, .toTable 4), (2, .toTable 4), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p10_sub_363 : DagTree := DagTree.split p10_ent_361 115743355148 p10_ent_362

private noncomputable def p10_sub_364 : DagTree := DagTree.split p10_ent_360 115743289614 p10_sub_363

private noncomputable def p10_sub_365 : DagTree := DagTree.split p10_sub_359 115743224090 p10_sub_364

private noncomputable def p10_sub_366 : DagTree := DagTree.split p10_sub_356 115474919693 p10_sub_365

noncomputable def p10_chunk_367 : DagTree := p10_sub_366

noncomputable def p10_node_368 : DagTree := DagTree.split p10_chunk_349 115336377910 p10_chunk_367

noncomputable def p10_node_369 : DagTree := DagTree.split p10_node_331 115000965646 p10_node_368

private noncomputable def p10_ent_370 : DagTree :=
  DagTree.entry 15037973696 18273055488 103121291265 [(0, .toTable 4), (6, .toTable 0)]

private noncomputable def p10_ent_371 : DagTree :=
  DagTree.entry 15050499139 18260530048 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 18260530052, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 15050499147, opp0 := 18260530052, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_372 : DagTree := DagTree.split p10_ent_370 118159264961 p10_ent_371

private noncomputable def p10_ent_373 : DagTree :=
  DagTree.entry 15050564674 18260464513 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15050564682, opp0 := 18260464517, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 15050564682, opp0 := 18260464517, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_374 : DagTree :=
  DagTree.entry 15054668992 18256237315 103121168388 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054669000, opp0 := 18256237319, next0 := 103121168400, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 15054669000, opp0 := 18256237319, next0 := 103121168400, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15121777856, opp0 := 18289791747, next0 := 103221831684, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15121777856, opp0 := 18289791747, next0 := 103221831684, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_375 : DagTree := DagTree.split p10_ent_373 118171855942 p10_ent_374

private noncomputable def p10_sub_376 : DagTree := DagTree.split p10_sub_372 118171790407 p10_sub_375

private noncomputable def p10_ent_377 : DagTree :=
  DagTree.entry 15054668992 18256245505 103121176578 [(0, .toTable 4), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15054701760, opp0 := 18256261889, next0 := 103121225730, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 15054701760, opp0 := 18256261889, next0 := 103121225730, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p10_ent_378 : DagTree :=
  DagTree.entry 15071446208 18273014529 103154722818 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15138555072, opp0 := 18273014531, next0 := 103221831684, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15138555072, opp0 := 18273014531, next0 := 103221831684, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_sub_379 : DagTree := DagTree.split p10_ent_377 118175845570 p10_ent_378

private noncomputable def p10_ent_380 : DagTree :=
  DagTree.entry 15071462592 18273022721 103154747394 []

private noncomputable def p10_ent_381 : DagTree :=
  DagTree.entry 15071528128 18273055489 103154845698 [(4, .toTable 4)]

private noncomputable def p10_ent_382 : DagTree :=
  DagTree.entry 15088223424 18256245507 103154731012 [(0, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p10_sub_383 : DagTree := DagTree.split p10_ent_381 118226373826 p10_ent_382

private noncomputable def p10_sub_384 : DagTree := DagTree.split p10_ent_380 118226209986 p10_sub_383

private noncomputable def p10_sub_385 : DagTree := DagTree.split p10_sub_379 118226169026 p10_sub_384

private noncomputable def p10_sub_386 : DagTree := DagTree.split p10_sub_376 118175837380 p10_sub_385

noncomputable def p10_chunk_387 : DagTree := p10_sub_386

private noncomputable def p10_ent_388 : DagTree :=
  DagTree.entry 15088223432 18256245511 103154731024 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15088239816, opp0 := 18256245527, next0 := 103154747424, footprint := 80, threats := ⟨206208761856, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 15088239816, opp0 := 18256245527, next0 := 103154747424, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 86975722247, next0 := 171874207776, footprint := 20, threats := ⟨50343936, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 15088223448, opp0 := 86975722247, next0 := 171874207776, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_389 : DagTree :=
  DagTree.entry 15088239808 18256343809 103154845698 [(4, .toTable 4)]

private noncomputable def p10_sub_390 : DagTree := DagTree.split p10_ent_388 118242954456 p10_ent_389

private noncomputable def p10_ent_391 : DagTree :=
  DagTree.entry 15084029120 18323346177 103217637378 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 69))), (6, .toTable 0)]

private noncomputable def p10_ent_392 : DagTree :=
  DagTree.entry 15084029124 18323346179 103217637384 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 69))), (6, .toTable 0)]

private noncomputable def p10_sub_393 : DagTree := DagTree.split p10_ent_391 118301666498 p10_ent_392

private noncomputable def p10_sub_394 : DagTree := DagTree.split p10_sub_390 118243085506 p10_sub_393

private noncomputable def p10_ent_395 : DagTree :=
  DagTree.entry 15084029140 18323346187 103217637408 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toTable 2)]

private noncomputable def p10_ent_396 : DagTree :=
  DagTree.entry 15084029120 18323354368 103217645569 [(0, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 69))), (6, .toTable 0)]

private noncomputable def p10_sub_397 : DagTree := DagTree.split p10_ent_395 118301666548 p10_ent_396

private noncomputable def p10_ent_398 : DagTree :=
  DagTree.entry 15121777856 18289799937 103221839874 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15121810624, opp0 := 18289816321, next0 := 103221889026, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 15121810624, opp0 := 18289816321, next0 := 103221889026, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_399 : DagTree :=
  DagTree.entry 15205663936 18340123393 103356049410 [(2, .toTable 2)]

private noncomputable def p10_ent_400 : DagTree :=
  DagTree.entry 15205680320 18340131585 103356073986 [(2, .toTable 2)]

private noncomputable def p10_sub_401 : DagTree := DagTree.split p10_ent_399 118561713346 p10_ent_400

private noncomputable def p10_sub_402 : DagTree := DagTree.split p10_ent_398 118343617730 p10_sub_401

private noncomputable def p10_sub_403 : DagTree := DagTree.split p10_sub_397 118301674689 p10_sub_402

private noncomputable def p10_sub_404 : DagTree := DagTree.split p10_sub_394 118301666508 p10_sub_403

noncomputable def p10_chunk_405 : DagTree := p10_sub_404

noncomputable def p10_node_406 : DagTree := DagTree.split p10_chunk_387 118242954436 p10_chunk_405

private noncomputable def p10_ent_407 : DagTree :=
  DagTree.entry 15205745856 18340164353 103356172290 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15205745858, opp0 := 18608599809, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15205745858, opp0 := 18608599809, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_408 : DagTree :=
  DagTree.entry 15218246848 18327548672 103356057601 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toTable 0)]

private noncomputable def p10_sub_409 : DagTree := DagTree.split p10_ent_407 118561918146 p10_ent_408

private noncomputable def p10_ent_410 : DagTree :=
  DagTree.entry 15222457536 18323452673 103356172290 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15490892992, opp0 := 18323452675, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15490892992, opp0 := 18323452675, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 15222457538, opp0 := 18591888129, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 15222457538, opp0 := 18591888129, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_411 : DagTree :=
  DagTree.entry 18424811526 15121031169 103356104776 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424877062, opp0 := 15121031233, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 18424877062, opp0 := 15121031233, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 15121096705, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 15121096705, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 15389466625, next0 := 103624540296, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 15389466625, next0 := 103624540296, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 83840507905, next0 := 172075581576, footprint := 20, threats := ⟨50343936, 532608, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 18424811590, opp0 := 83840507905, next0 := 172075581576, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_412 : DagTree := DagTree.split p10_ent_410 118578629826 p10_ent_411

private noncomputable def p10_sub_413 : DagTree := DagTree.split p10_sub_409 118574304449 p10_sub_412

private noncomputable def p10_ent_414 : DagTree :=
  DagTree.entry 18424811542 15121031177 103356104800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424877078, opp0 := 15121031241, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 18424877078, opp0 := 15121031241, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 15121096713, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 532608, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 15121096713, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 7722847, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 15389466633, next0 := 103624540320, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 15389466633, next0 := 103624540320, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 83840507913, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 532608, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 18424811606, opp0 := 83840507913, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 7722847, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_415 : DagTree :=
  DagTree.entry 18357682305 15452340288 103620284674 [(0, .toTable 3), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 15452340544, next0 := 103624479234, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 15452340544, next0 := 103624479234, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 15452344384, next0 := 103624483074, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 15452344384, next0 := 103624483074, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 84171817024, next0 := 172343955714, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18361876609, opp0 := 84171817024, next0 := 172343955714, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_416 : DagTree := DagTree.split p10_ent_414 121780916342 p10_ent_415

private noncomputable def p10_ent_417 : DagTree :=
  DagTree.entry 18357686401 15456534592 103624483074 [(0, .toTable 0), (1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796639873, opp0 := 84176011328, next0 := 309782913282, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796639873, opp0 := 84176011328, next0 := 309782913282, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_418 : DagTree :=
  DagTree.entry 18357686405 15456534594 103624483080 [(0, .toTable 0), (1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796639877, opp0 := 84176011330, next0 := 309782913288, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796639877, opp0 := 84176011330, next0 := 309782913288, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_419 : DagTree :=
  DagTree.entry 18357686421 15456534602 103624483104 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796639893, opp0 := 84176011338, next0 := 309782913312, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796639893, opp0 := 84176011338, next0 := 309782913312, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_420 : DagTree := DagTree.split p10_ent_418 121982169485 p10_ent_419

private noncomputable def p10_sub_421 : DagTree := DagTree.split p10_ent_417 121982169475 p10_sub_420

private noncomputable def p10_sub_422 : DagTree := DagTree.split p10_sub_416 121977966979 p10_sub_421

private noncomputable def p10_sub_423 : DagTree := DagTree.split p10_sub_413 121780916302 p10_sub_422

noncomputable def p10_chunk_424 : DagTree := p10_sub_423

private noncomputable def p10_ent_425 : DagTree :=
  DagTree.entry 18357686913 15456534848 103624483842 [(0, .toTable 0), (1, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796640385, opp0 := 84176011584, next0 := 309782914050, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796640385, opp0 := 84176011584, next0 := 309782914050, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_426 : DagTree :=
  DagTree.entry 18357686917 15456534850 103624483848 [(0, .toTable 0), (1, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796640389, opp0 := 84176011586, next0 := 309782914056, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796640389, opp0 := 84176011586, next0 := 309782914056, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_427 : DagTree := DagTree.split p10_ent_425 121982170755 p10_ent_426

private noncomputable def p10_ent_428 : DagTree :=
  DagTree.entry 18357686933 15456534858 103624483872 [(1, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796640405, opp0 := 84176011594, next0 := 309782914080, footprint := 66, threats := ⟨206158430400, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155796640405, opp0 := 84176011594, next0 := 309782914080, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_429 : DagTree :=
  DagTree.entry 18357686915 15456535872 103624484868 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18357695107, opp0 := 15456535876, next0 := 103624493064, footprint := 68, threats := ⟨206158442496, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 18357695107, opp0 := 15456535876, next0 := 103624493064, footprint := 59, threats := ⟨3272343747, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796640387, opp0 := 84176012608, next0 := 309782915076, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 155796640387, opp0 := 84176012608, next0 := 309782915076, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_430 : DagTree := DagTree.split p10_ent_428 121982170805 p10_ent_429

private noncomputable def p10_sub_431 : DagTree := DagTree.split p10_sub_427 121982170765 p10_sub_430

private noncomputable def p10_ent_432 : DagTree :=
  DagTree.entry 18357686925 15456535874 103624484880 [(0, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155796640397, opp0 := 84176012610, next0 := 309782915088, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 155796640397, opp0 := 84176012610, next0 := 309782915088, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_433 : DagTree :=
  DagTree.entry 18357695117 15456535890 103624493088 []

private noncomputable def p10_sub_434 : DagTree := DagTree.split p10_ent_432 121982171805 p10_ent_433

private noncomputable def p10_ent_435 : DagTree :=
  DagTree.entry 18357695125 15456535882 103624493088 []

private noncomputable def p10_ent_436 : DagTree :=
  DagTree.entry 18361876609 15452340290 103624478980 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876865, opp0 := 15452340294, next0 := 103624479240, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18361876865, opp0 := 15452340294, next0 := 103624479240, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 15452340546, next0 := 103624479240, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 15452340546, next0 := 103624479240, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 15452344386, next0 := 103624483080, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 15452344386, next0 := 103624483080, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 84171817026, next0 := 172343955720, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18361876613, opp0 := 84171817026, next0 := 172343955720, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_437 : DagTree :=
  DagTree.entry 18559012993 15255208000 103624483074 [(0, .toTable 0), (1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966465, opp0 := 83974684736, next0 := 309782913282, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966465, opp0 := 83974684736, next0 := 309782913282, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_438 : DagTree := DagTree.split p10_ent_436 121986355589 p10_ent_437

private noncomputable def p10_sub_439 : DagTree := DagTree.split p10_ent_435 121982188213 p10_sub_438

private noncomputable def p10_sub_440 : DagTree := DagTree.split p10_sub_434 121982188205 p10_sub_439

private noncomputable def p10_sub_441 : DagTree := DagTree.split p10_sub_431 121982171783 p10_sub_440

noncomputable def p10_chunk_442 : DagTree := p10_sub_441

noncomputable def p10_node_443 : DagTree := DagTree.split p10_chunk_424 121982169525 p10_chunk_442

noncomputable def p10_node_444 : DagTree := DagTree.split p10_node_406 118561754306 p10_node_443

noncomputable def p10_node_445 : DagTree := DagTree.split p10_node_369 118142282946 p10_node_444

private noncomputable def p10_ent_446 : DagTree :=
  DagTree.entry 18559012997 15255208002 103624483080 [(0, .toTable 0), (1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966469, opp0 := 83974684738, next0 := 309782913288, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966469, opp0 := 83974684738, next0 := 309782913288, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_447 : DagTree :=
  DagTree.entry 18559013013 15255208010 103624483104 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966485, opp0 := 83974684746, next0 := 309782913312, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966485, opp0 := 83974684746, next0 := 309782913312, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_448 : DagTree := DagTree.split p10_ent_446 122183496077 p10_ent_447

private noncomputable def p10_ent_449 : DagTree :=
  DagTree.entry 18559013505 15255208256 103624483842 [(0, .toTable 0), (1, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966977, opp0 := 83974684992, next0 := 309782914050, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966977, opp0 := 83974684992, next0 := 309782914050, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_450 : DagTree :=
  DagTree.entry 18559013509 15255208258 103624483848 [(0, .toTable 0), (1, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966981, opp0 := 83974684994, next0 := 309782914056, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966981, opp0 := 83974684994, next0 := 309782914056, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_451 : DagTree := DagTree.split p10_ent_449 122183497347 p10_ent_450

private noncomputable def p10_sub_452 : DagTree := DagTree.split p10_sub_448 122183496117 p10_sub_451

private noncomputable def p10_ent_453 : DagTree :=
  DagTree.entry 18559013525 15255208266 103624483872 [(1, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966997, opp0 := 83974685002, next0 := 309782914080, footprint := 66, threats := ⟨206158430400, 2, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 155997966997, opp0 := 83974685002, next0 := 309782914080, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_454 : DagTree :=
  DagTree.entry 18559013507 15255209280 103624484868 [(0, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966979, opp0 := 83974686016, next0 := 309782915076, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 155997966979, opp0 := 83974686016, next0 := 309782915076, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_455 : DagTree := DagTree.split p10_ent_453 122183497397 p10_ent_454

private noncomputable def p10_ent_456 : DagTree :=
  DagTree.entry 18559013515 15255209284 103624484880 [(0, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966987, opp0 := 83974686020, next0 := 309782915088, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 155997966987, opp0 := 83974686020, next0 := 309782915088, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_457 : DagTree :=
  DagTree.entry 18559013517 15255209282 103624484880 [(0, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 155997966989, opp0 := 83974686018, next0 := 309782915088, footprint := 65, threats := ⟨206158430211, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 155997966989, opp0 := 83974686018, next0 := 309782915088, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_458 : DagTree := DagTree.split p10_ent_456 122183498395 p10_ent_457

private noncomputable def p10_sub_459 : DagTree := DagTree.split p10_sub_455 122183498375 p10_sub_458

private noncomputable def p10_sub_460 : DagTree := DagTree.split p10_sub_452 122183497357 p10_sub_459

noncomputable def p10_chunk_461 : DagTree := p10_sub_460

private noncomputable def p10_ent_462 : DagTree :=
  DagTree.entry 18559021707 15255209300 103624493088 []

private noncomputable def p10_ent_463 : DagTree :=
  DagTree.entry 18559021709 15255209298 103624493088 []

private noncomputable def p10_sub_464 : DagTree := DagTree.split p10_ent_462 122183514795 p10_ent_463

private noncomputable def p10_ent_465 : DagTree :=
  DagTree.entry 18559021717 15255209290 103624493088 []

private noncomputable def p10_ent_466 : DagTree :=
  DagTree.entry 19345974547 13994300108 103150536736 [(2, .toTable 2), (3, .toTable 4), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_sub_467 : DagTree := DagTree.split p10_ent_465 122183514805 p10_ent_466

private noncomputable def p10_sub_468 : DagTree := DagTree.split p10_sub_464 122183514797 p10_sub_467

private noncomputable def p10_ent_469 : DagTree :=
  DagTree.entry 19346007315 13994316492 103150585888 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 19346072851, opp0 := 13998510796, next0 := 103154845728, footprint := 80, threats := ⟨206208761856, 2097152, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 19346072851, opp0 := 13998510796, next0 := 103154845728, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_470 : DagTree :=
  DagTree.entry 19413083411 13998494412 103221839904 []

private noncomputable def p10_sub_471 : DagTree := DagTree.split p10_ent_469 122496593203 p10_ent_470

private noncomputable def p10_ent_472 : DagTree :=
  DagTree.entry 20406604674 12937864257 103154731012 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 89126081410, opp0 := 12937864261, next0 := 171874207752, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 89126081410, opp0 := 12937864261, next0 := 171874207752, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20406604678, opp0 := 81657340993, next0 := 171874207752, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 20406604678, opp0 := 81657340993, next0 := 171874207752, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_473 : DagTree :=
  DagTree.entry 20440158600 12904301127 103154721808 [(2, .toTable 2)]

private noncomputable def p10_ent_474 : DagTree :=
  DagTree.entry 20440174984 12904309319 103154746384 []

private noncomputable def p10_sub_475 : DagTree := DagTree.split p10_ent_473 123594880408 p10_ent_474

private noncomputable def p10_sub_476 : DagTree := DagTree.split p10_ent_472 123561335686 p10_sub_475

private noncomputable def p10_sub_477 : DagTree := DagTree.split p10_sub_471 122634923315 p10_sub_476

private noncomputable def p10_sub_478 : DagTree := DagTree.split p10_sub_468 122496511283 p10_sub_477

noncomputable def p10_chunk_479 : DagTree := p10_sub_478

noncomputable def p10_node_480 : DagTree := DagTree.split p10_chunk_461 122183498397 p10_chunk_479

private noncomputable def p10_ent_481 : DagTree :=
  DagTree.entry 20473713544 12937856071 103221831696 []

private noncomputable def p10_ent_482 : DagTree :=
  DagTree.entry 20507267464 12904302151 103221831696 []

private noncomputable def p10_sub_483 : DagTree := DagTree.split p10_ent_481 123695545240 p10_ent_482

private noncomputable def p10_ent_484 : DagTree :=
  DagTree.entry 20540822402 13004973121 103356057604 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20540838786, opp0 := 13004973125, next0 := 103356073992, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 20540838786, opp0 := 13004973125, next0 := 103356073992, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20540822406, opp0 := 13273408577, next0 := 103624493064, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 20540822406, opp0 := 13273408577, next0 := 103624493064, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 20540822406, opp0 := 81724449857, next0 := 172075534344, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 20540822406, opp0 := 81724449857, next0 := 172075534344, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_485 : DagTree :=
  DagTree.entry 20473714048 13340508736 103624484865 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p10_sub_486 : DagTree := DagTree.split p10_ent_484 123896880006 p10_ent_485

private noncomputable def p10_sub_487 : DagTree := DagTree.split p10_sub_483 123729099160 p10_sub_486

private noncomputable def p10_ent_488 : DagTree :=
  DagTree.entry 20473714050 13340508737 103624484868 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p10_ent_489 : DagTree :=
  DagTree.entry 20473714058 13340508741 103624484880 []

private noncomputable def p10_sub_490 : DagTree := DagTree.split p10_ent_488 124098198918 p10_ent_489

private noncomputable def p10_ent_491 : DagTree :=
  DagTree.entry 20742149000 13072073799 103624484880 []

private noncomputable def p10_ent_492 : DagTree :=
  DagTree.entry 20742149504 13072073283 103624484868 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p10_ent_493 : DagTree :=
  DagTree.entry 20742149512 13072073287 103624484880 []

private noncomputable def p10_sub_494 : DagTree := DagTree.split p10_ent_492 124366634372 p10_ent_493

private noncomputable def p10_sub_495 : DagTree := DagTree.split p10_ent_491 124366633880 p10_sub_494

private noncomputable def p10_sub_496 : DagTree := DagTree.split p10_sub_490 124098198938 p10_sub_495

private noncomputable def p10_sub_497 : DagTree := DagTree.split p10_sub_487 124098198913 p10_sub_496

noncomputable def p10_chunk_498 : DagTree := p10_sub_497

private noncomputable def p10_ent_499 : DagTree :=
  DagTree.entry 20775702920 13038519879 103624484880 []

private noncomputable def p10_ent_500 : DagTree :=
  DagTree.entry 21479874760 11814375431 103104512272 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21479874776, opp0 := 11814375687, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 21479874776, opp0 := 11814375687, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_501 : DagTree := DagTree.split p10_ent_499 124400187800 p10_ent_500

private noncomputable def p10_ent_502 : DagTree :=
  DagTree.entry 21480875283 11830039244 103121176608 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p10_ent_503 : DagTree :=
  DagTree.entry 21542789313 11998924800 103351976194 [(0, .toTable 1)]

private noncomputable def p10_sub_504 : DagTree := DagTree.split p10_ent_502 124602051891 p10_ent_503

private noncomputable def p10_sub_505 : DagTree := DagTree.split p10_sub_501 124584387032 p10_sub_504

private noncomputable def p10_ent_506 : DagTree :=
  DagTree.entry 21542789569 11998924802 103351976452 [(1, .toTable 3)]

private noncomputable def p10_ent_507 : DagTree :=
  DagTree.entry 21546983873 11998925314 103356171268 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21815419329, opp0 := 11998926338, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 21815419329, opp0 := 11998926338, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 21546984897, opp0 := 12267360770, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 21546984897, opp0 := 12267360770, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_508 : DagTree := DagTree.split p10_ent_506 124894766021 p10_ent_507

private noncomputable def p10_ent_509 : DagTree :=
  DagTree.entry 22554689618 10756337805 103121289504 [(6, .toTable 6)]

private noncomputable def p10_ent_510 : DagTree :=
  DagTree.entry 22788460801 11025818306 103624541188 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22788526337, opp0 := 11025819330, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22788526337, opp0 := 11025819330, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22788461825, opp0 := 11025883842, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 22788461825, opp0 := 11025883842, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_511 : DagTree :=
  DagTree.entry 23623656513 9666335616 103100254210 [(0, .toTable 3), (2, .toTable 3), (3, .toTable 0), (4, .toTable 3), (6, .toTable 0)]

private noncomputable def p10_sub_512 : DagTree := DagTree.split p10_ent_510 126413001989 p10_ent_511

private noncomputable def p10_sub_513 : DagTree := DagTree.split p10_ent_509 125675979122 p10_sub_512

private noncomputable def p10_sub_514 : DagTree := DagTree.split p10_sub_508 124903155141 p10_sub_513

private noncomputable def p10_sub_515 : DagTree := DagTree.split p10_sub_505 124894765507 p10_sub_514

noncomputable def p10_chunk_516 : DagTree := p10_sub_515

noncomputable def p10_node_517 : DagTree := DagTree.split p10_chunk_498 124366634392 p10_chunk_516

noncomputable def p10_node_518 : DagTree := DagTree.split p10_node_480 123594921368 p10_node_517

private noncomputable def p10_ent_519 : DagTree :=
  DagTree.entry 23623656515 9670529920 103104448516 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_ent_520 : DagTree :=
  DagTree.entry 23623656523 9670529924 103104448528 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 9670529940, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 9670529940, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 9670595460, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 9670595460, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 9687307140, next0 := 103121225760, footprint := 68, threats := ⟨206158442496, 128, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 9687307140, next0 := 103121225760, footprint := 59, threats := ⟨3272343747, 8255327, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78390006660, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 2130560, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 23623656539, opp0 := 78390006660, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 6124895, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_521 : DagTree := DagTree.split p10_ent_519 126728105031 p10_ent_520

private noncomputable def p10_ent_522 : DagTree :=
  DagTree.entry 23627850817 9666335618 103104448516 [(0, .toTable 0), (2, .toTable 4), (4, .toTable 2), (6, .toTable 2)]

private noncomputable def p10_ent_523 : DagTree :=
  DagTree.entry 23627850825 9666335622 103104448528 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 9666335638, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 9666335638, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 9666401158, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 2130432, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 9666401158, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 6125023, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 9683112838, next0 := 103121225760, footprint := 68, threats := ⟨206158442496, 130, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 9683112838, next0 := 103121225760, footprint := 59, threats := ⟨3272343747, 8255325, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 78385812358, next0 := 171823925280, footprint := 20, threats := ⟨50343936, 2130562, 4224, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 23627850841, opp0 := 78385812358, next0 := 171823925280, footprint := 107, threats := ⟨209380442307, 6124893, 794691, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_524 : DagTree := DagTree.split p10_ent_522 126732299333 p10_ent_523

private noncomputable def p10_sub_525 : DagTree := DagTree.split p10_sub_521 126728105051 p10_sub_524

private noncomputable def p10_ent_526 : DagTree :=
  DagTree.entry 23627850817 9666401152 103104514050 [(0, .toTable 4), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_527 : DagTree :=
  DagTree.entry 23623722051 9687307136 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 9687307140, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23623722059, opp0 := 9687307140, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_528 : DagTree := DagTree.split p10_ent_526 126732364867 p10_ent_527

private noncomputable def p10_ent_529 : DagTree :=
  DagTree.entry 23627850817 9683112832 103121225730 [(0, .toTable 2), (2, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_530 : DagTree :=
  DagTree.entry 23627850819 9683178368 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 9683178372, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23627850827, opp0 := 9683178372, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_531 : DagTree :=
  DagTree.entry 23627916353 9683112834 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 9683112838, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23627916361, opp0 := 9683112838, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p10_sub_532 : DagTree := DagTree.split p10_ent_530 126749142087 p10_ent_531

private noncomputable def p10_sub_533 : DagTree := DagTree.split p10_ent_529 126749076547 p10_sub_532

private noncomputable def p10_sub_534 : DagTree := DagTree.split p10_sub_528 126745013319 p10_sub_533

private noncomputable def p10_sub_535 : DagTree := DagTree.split p10_sub_525 126732299353 p10_sub_534

noncomputable def p10_chunk_536 : DagTree := p10_sub_535

private noncomputable def p10_ent_537 : DagTree :=
  DagTree.entry 23627916354 9683112833 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23627916362, opp0 := 9683112837, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23627916362, opp0 := 9683112837, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p10_ent_538 : DagTree :=
  DagTree.entry 23640433731 9670595456 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23640433739, opp0 := 9670595460, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23640433739, opp0 := 9670595460, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_539 : DagTree := DagTree.split p10_ent_537 126749207622 p10_ent_538

private noncomputable def p10_ent_540 : DagTree :=
  DagTree.entry 23644603592 9666302727 103121168400 [(0, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644619976, opp0 := 9666310919, next0 := 103121192976, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23644619976, opp0 := 9666310919, next0 := 103121192976, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23711712456, opp0 := 9699857159, next0 := 103221831696, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23711712456, opp0 := 9699857159, next0 := 103221831696, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p10_ent_541 : DagTree :=
  DagTree.entry 23644619970 9666409217 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644619978, opp0 := 9666409221, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23644619978, opp0 := 9666409221, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p10_sub_542 : DagTree := DagTree.split p10_ent_540 126765771992 p10_ent_541

private noncomputable def p10_sub_543 : DagTree := DagTree.split p10_sub_539 126761724999 p10_sub_542

private noncomputable def p10_ent_544 : DagTree :=
  DagTree.entry 23644628033 9666401154 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644628041, opp0 := 9666401158, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23644628041, opp0 := 9666401158, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p10_ent_545 : DagTree :=
  DagTree.entry 23644684482 9666344705 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 23644684490, opp0 := 9666344709, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 23644684490, opp0 := 9666344709, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p10_sub_546 : DagTree := DagTree.split p10_ent_544 126765919301 p10_ent_545

private noncomputable def p10_ent_547 : DagTree :=
  DagTree.entry 24869359624 8944918535 103624540240 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869425160, opp0 := 8944918551, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 24869425160, opp0 := 8944918551, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 24869359640, opp0 := 8944984071, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 24869359640, opp0 := 8944984071, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_548 : DagTree :=
  DagTree.entry 24999366663 8814862424 103624491168 [(1, .toTable 1), (6, .toTable 6)]

private noncomputable def p10_ent_549 : DagTree :=
  DagTree.entry 24999366919 8814862552 103624491552 []

private noncomputable def p10_sub_550 : DagTree := DagTree.split p10_ent_548 128623857831 p10_ent_549

private noncomputable def p10_sub_551 : DagTree := DagTree.split p10_ent_547 128493899864 p10_sub_550

private noncomputable def p10_sub_552 : DagTree := DagTree.split p10_sub_546 126765975750 p10_sub_551

private noncomputable def p10_sub_553 : DagTree := DagTree.split p10_sub_543 126765911238 p10_sub_552

noncomputable def p10_chunk_554 : DagTree := p10_sub_553

noncomputable def p10_node_555 : DagTree := DagTree.split p10_chunk_536 126749207621 p10_chunk_554

private noncomputable def p10_ent_556 : DagTree :=
  DagTree.entry 25771640349 7522488770 103104391200 [(4, .toTable 6), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163210593821, opp0 := 76241965506, next0 := 309262821408, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163210593821, opp0 := 76241965506, next0 := 309262821408, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_557 : DagTree :=
  DagTree.entry 25771720733 7522529346 103104512160 [(4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163210674205, opp0 := 76242006082, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163210674205, opp0 := 76242006082, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_558 : DagTree := DagTree.split p10_ent_556 128876031549 p10_ent_557

private noncomputable def p10_ent_559 : DagTree :=
  DagTree.entry 25771720781 7522529298 103104512160 [(4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163210674253, opp0 := 76242006034, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163210674253, opp0 := 76242006034, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_560 : DagTree :=
  DagTree.entry 25771753483 7522496596 103104512160 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771753739, opp0 := 7522496724, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 25771753739, opp0 := 7522496724, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163210706955, opp0 := 76241973332, next0 := 309262942368, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163210706955, opp0 := 76241973332, next0 := 309262942368, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_561 : DagTree := DagTree.split p10_ent_559 128876232941 p10_ent_560

private noncomputable def p10_sub_562 : DagTree := DagTree.split p10_sub_558 128876232893 p10_sub_561

private noncomputable def p10_ent_563 : DagTree :=
  DagTree.entry 25790013512 7550275591 103150551184 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25794207816, opp0 := 7550275607, next0 := 103154745504, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25794207816, opp0 := 7550275607, next0 := 103154745504, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25790013528, opp0 := 7554469895, next0 := 103154745504, footprint := 80, threats := ⟨206208761856, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25790013528, opp0 := 7554469895, next0 := 103154745504, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p10_ent_564 : DagTree :=
  DagTree.entry 25790013528 7550308359 103150583968 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25794207832, opp0 := 7550373895, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25794207832, opp0 := 7550373895, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25790079064, opp0 := 7554502663, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 25790079064, opp0 := 7554502663, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p10_sub_565 : DagTree := DagTree.split p10_ent_563 128940564696 p10_ent_564

private noncomputable def p10_ent_566 : DagTree :=
  DagTree.entry 25805275165 7539306562 103154843808 [(4, .toTable 6), (6, .toTable 4)]

private noncomputable def p10_ent_567 : DagTree :=
  DagTree.entry 25805275213 7539306514 103154843808 [(4, .toTable 6), (6, .toTable 4)]

private noncomputable def p10_ent_568 : DagTree :=
  DagTree.entry 25805307915 7539273812 103154843808 [(1, .toTable 4), (4, .toTable 6), (6, .toTable 4)]

private noncomputable def p10_sub_569 : DagTree := DagTree.split p10_ent_567 128960119021 p10_ent_568

private noncomputable def p10_sub_570 : DagTree := DagTree.split p10_ent_566 128960118973 p10_sub_569

private noncomputable def p10_sub_571 : DagTree := DagTree.split p10_sub_565 128940597496 p10_sub_570

private noncomputable def p10_sub_572 : DagTree := DagTree.split p10_sub_562 128876265643 p10_sub_571

noncomputable def p10_chunk_573 : DagTree := p10_sub_572

private noncomputable def p10_ent_574 : DagTree :=
  DagTree.entry 25821470788 7523012611 103154745480 [(0, .toTable 0), (2, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_ent_575 : DagTree :=
  DagTree.entry 25821470804 7523012619 103154745504 [(2, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_sub_576 : DagTree := DagTree.split p10_ent_574 128976216268 p10_ent_575

private noncomputable def p10_ent_577 : DagTree :=
  DagTree.entry 25821536324 7523045379 103154843784 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_578 : DagTree :=
  DagTree.entry 25821536340 7523045387 103154843808 [(6, .toTable 4)]

private noncomputable def p10_sub_579 : DagTree := DagTree.split p10_ent_577 128976380108 p10_ent_578

private noncomputable def p10_sub_580 : DagTree := DagTree.split p10_sub_576 128976216308 p10_sub_579

private noncomputable def p10_ent_581 : DagTree :=
  DagTree.entry 25821553346 7523030277 103154845704 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_582 : DagTree :=
  DagTree.entry 25821553348 7523030275 103154845704 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_sub_583 : DagTree := DagTree.split p10_ent_581 128976399050 p10_ent_582

private noncomputable def p10_ent_584 : DagTree :=
  DagTree.entry 25821553362 7523030285 103154845728 [(6, .toTable 4)]

private noncomputable def p10_ent_585 : DagTree :=
  DagTree.entry 25821553364 7523030283 103154845728 [(6, .toTable 4)]

private noncomputable def p10_ent_586 : DagTree :=
  DagTree.entry 25872416779 7539273940 103221952800 [(1, .toTable 1)]

private noncomputable def p10_sub_587 : DagTree := DagTree.split p10_ent_585 128976399092 p10_ent_586

private noncomputable def p10_sub_588 : DagTree := DagTree.split p10_ent_584 128976399090 p10_sub_587

private noncomputable def p10_sub_589 : DagTree := DagTree.split p10_sub_583 128976399052 p10_sub_588

private noncomputable def p10_sub_590 : DagTree := DagTree.split p10_sub_580 128976380148 p10_sub_589

noncomputable def p10_chunk_591 : DagTree := p10_sub_590

noncomputable def p10_node_592 : DagTree := DagTree.split p10_chunk_573 128960151723 p10_chunk_591

noncomputable def p10_node_593 : DagTree := DagTree.split p10_node_555 128623858471 p10_node_592

noncomputable def p10_node_594 : DagTree := DagTree.split p10_node_518 126723910723 p10_node_593

noncomputable def p10_node_595 : DagTree := DagTree.split p10_node_445 122183496067 p10_node_594

noncomputable def p10_node_596 : DagTree := DagTree.split p10_node_296 113881596274 p10_node_595

private noncomputable def p10_ent_597 : DagTree :=
  DagTree.entry 25872417291 7539274196 103221953568 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26006635019, opp0 := 7539275220, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 0, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 26006635019, opp0 := 7539275220, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_598 : DagTree :=
  DagTree.entry 25873915917 7671926802 103356104800 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (6, .toTable 6)]

private noncomputable def p10_sub_599 : DagTree := DagTree.split p10_ent_597 129094370859 p10_ent_598

private noncomputable def p10_ent_600 : DagTree :=
  DagTree.entry 25873916045 7671926866 103356104992 []

private noncomputable def p10_ent_601 : DagTree :=
  DagTree.entry 25873915981 7671992338 103356170400 [(4, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76391469074, next0 := 309514600608, footprint := 80, threats := ⟨206208761856, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76391469074, next0 := 309514600608, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_602 : DagTree := DagTree.split p10_ent_600 129230021037 p10_ent_601

private noncomputable def p10_sub_603 : DagTree := DagTree.split p10_sub_599 129230020717 p10_sub_602

private noncomputable def p10_ent_604 : DagTree :=
  DagTree.entry 25873915917 7940362242 103624540240 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (6, .toTable 6)]

private noncomputable def p10_ent_605 : DagTree :=
  DagTree.entry 25873915933 7940362306 103624540320 [(2, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659839042, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659839042, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_606 : DagTree := DagTree.split p10_ent_604 129498456157 p10_ent_605

private noncomputable def p10_ent_607 : DagTree :=
  DagTree.entry 25873915981 7940362258 103624540320 [(2, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 68, threats := ⟨206158442496, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 163312869453, opp0 := 76659838994, next0 := 309782970528, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_608 : DagTree :=
  DagTree.entry 25873915933 7940427778 103624605792 [(1, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 163312869405, opp0 := 76659904514, next0 := 309783036000, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_609 : DagTree := DagTree.split p10_ent_607 129498456301 p10_ent_608

private noncomputable def p10_sub_610 : DagTree := DagTree.split p10_sub_606 129498456253 p10_sub_609

private noncomputable def p10_sub_611 : DagTree := DagTree.split p10_sub_603 129230086381 p10_sub_610

noncomputable def p10_chunk_612 : DagTree := p10_sub_611

private noncomputable def p10_ent_613 : DagTree :=
  DagTree.entry 25873916061 7940427842 103624605984 []

private noncomputable def p10_ent_614 : DagTree :=
  DagTree.entry 25873916109 7940427794 103624605984 []

private noncomputable def p10_sub_615 : DagTree := DagTree.split p10_ent_613 129498522045 p10_ent_614

private noncomputable def p10_ent_616 : DagTree :=
  DagTree.entry 26125590536 7684558855 103620411472 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26129784840, opp0 := 7684558871, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26129784840, opp0 := 7684558871, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26125590552, opp0 := 7688753159, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26125590552, opp0 := 7688753159, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p10_ent_617 : DagTree :=
  DagTree.entry 26159112200 7655165959 103624540240 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26159177736, opp0 := 7655165975, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26159177736, opp0 := 7655165975, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26159112216, opp0 := 7655231495, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26159112216, opp0 := 7655231495, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_618 : DagTree := DagTree.split p10_ent_616 129746002008 p10_ent_617

private noncomputable def p10_sub_619 : DagTree := DagTree.split p10_sub_615 129498522093 p10_sub_618

private noncomputable def p10_ent_620 : DagTree :=
  DagTree.entry 26878500932 6466080771 103154843784 [(0, .toTable 0), (6, .toTable 4)]

private noncomputable def p10_ent_621 : DagTree :=
  DagTree.entry 26878500948 6466080779 103154843808 [(6, .toTable 4)]

private noncomputable def p10_sub_622 : DagTree := DagTree.split p10_ent_620 130033344716 p10_ent_621

private noncomputable def p10_ent_623 : DagTree :=
  DagTree.entry 27918132814 5426450833 103154845728 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28052350542, opp0 := 5493559697, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 28052350542, opp0 := 5493559697, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_624 : DagTree :=
  DagTree.entry 27935400001 5409181696 103154843778 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27935400005, opp0 := 5409181698, next0 := 103154843784, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27935400005, opp0 := 5409181698, next0 := 103154843784, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p10_ent_625 : DagTree :=
  DagTree.entry 27968954369 5375627328 103154843778 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27968954373, opp0 := 5375627330, next0 := 103154843784, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27968954373, opp0 := 5375627330, next0 := 103154843784, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p10_sub_626 : DagTree := DagTree.split p10_ent_624 131090243779 p10_ent_625

private noncomputable def p10_sub_627 : DagTree := DagTree.split p10_ent_623 131072978542 p10_sub_626

private noncomputable def p10_sub_628 : DagTree := DagTree.split p10_sub_622 130033344756 p10_sub_627

private noncomputable def p10_sub_629 : DagTree := DagTree.split p10_sub_619 129783652440 p10_sub_628

noncomputable def p10_chunk_630 : DagTree := p10_sub_629

noncomputable def p10_node_631 : DagTree := DagTree.split p10_chunk_612 129498521725 p10_chunk_630

private noncomputable def p10_ent_632 : DagTree :=
  DagTree.entry 27969019912 5375561735 103154843728 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27969019976, opp0 := 5375561751, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27969019976, opp0 := 5375561751, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27969019928, opp0 := 5375561799, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27969019928, opp0 := 5375561799, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_633 : DagTree :=
  DagTree.entry 28002508865 5409181824 103221952770 []

private noncomputable def p10_sub_634 : DagTree := DagTree.split p10_ent_632 131123863640 p10_ent_633

private noncomputable def p10_ent_635 : DagTree :=
  DagTree.entry 28036063233 5375627456 103221952770 []

private noncomputable def p10_ent_636 : DagTree :=
  DagTree.entry 29025923586 4318594497 103154780164 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025989122, opp0 := 4318594501, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025989122, opp0 := 4318594501, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025923590, opp0 := 4318660033, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025923590, opp0 := 4318660033, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_637 : DagTree := DagTree.split p10_ent_635 131258016003 p10_ent_636

private noncomputable def p10_sub_638 : DagTree := DagTree.split p10_sub_634 131224461635 p10_sub_637

private noncomputable def p10_ent_639 : DagTree :=
  DagTree.entry 29025923586 4318659009 103154844676 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025924610, opp0 := 4318659013, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025924610, opp0 := 4318659013, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025923590, opp0 := 4318660033, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025923590, opp0 := 4318660033, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_640 : DagTree :=
  DagTree.entry 29025899143 4788330824 103624492048 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025900167, opp0 := 4788330840, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 29025900167, opp0 := 4788330840, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025899159, opp0 := 4788331848, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 29025899159, opp0 := 4788331848, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_641 : DagTree := DagTree.split p10_ent_639 132180768262 p10_ent_640

private noncomputable def p10_ent_642 : DagTree :=
  DagTree.entry 266240 68719476736 138530005057 [(0, .toTable 4), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 12))), (6, .toTable 1)]

private noncomputable def p10_ent_643 : DagTree :=
  DagTree.entry 266304 68719484928 138530013313 []

private noncomputable def p10_ent_644 : DagTree :=
  DagTree.entry 266304 68720001024 138530529409 []

private noncomputable def p10_sub_645 : DagTree := DagTree.split p10_ent_643 138530279617 p10_ent_644

private noncomputable def p10_sub_646 : DagTree := DagTree.split p10_ent_642 138530271297 p10_sub_645

private noncomputable def p10_sub_647 : DagTree := DagTree.split p10_sub_641 132650391191 p10_sub_646

private noncomputable def p10_sub_648 : DagTree := DagTree.split p10_sub_638 132180703750 p10_sub_647

noncomputable def p10_chunk_649 : DagTree := p10_sub_648

private noncomputable def p10_ent_650 : DagTree :=
  DagTree.entry 790528 68719476800 138530529409 [(0, .toTable 3), (1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 28))), (5, .toTable 3), (6, .toTable 3)]

private noncomputable def p10_ent_651 : DagTree :=
  DagTree.entry 798720 68720525376 138531586177 [(0, .toTable 0), (1, .toTable 2), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p10_sub_652 : DagTree := DagTree.split p10_ent_650 138531319937 p10_ent_651

private noncomputable def p10_ent_653 : DagTree :=
  DagTree.entry 798722 68720525377 138531586180 [(1, .toTable 4)]

private noncomputable def p10_ent_654 : DagTree :=
  DagTree.entry 815104 68720525504 138531602689 [(2, .toTable 4)]

private noncomputable def p10_sub_655 : DagTree := DagTree.split p10_ent_653 138532384902 p10_ent_654

private noncomputable def p10_sub_656 : DagTree := DagTree.split p10_sub_652 138532384897 p10_sub_655

private noncomputable def p10_ent_657 : DagTree :=
  DagTree.entry 1314816 68720001024 138531577921 [(0, .toTable 4), (1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 12))), (6, .toTable 1)]

private noncomputable def p10_ent_658 : DagTree :=
  DagTree.entry 1314880 68720009216 138531586177 []

private noncomputable def p10_sub_659 : DagTree := DagTree.split p10_ent_657 138532892737 p10_ent_658

private noncomputable def p10_ent_660 : DagTree :=
  DagTree.entry 1323008 68720001088 138531586177 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p10_ent_661 : DagTree :=
  DagTree.entry 1335296 68720005120 138531602497 [(0, .toTable 2), (1, .toMirror 5), (2, .toTable 4), (3, .toTable 4), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p10_ent_662 : DagTree :=
  DagTree.entry 1339392 68720001089 138531602562 [(2, .toMirror 5)]

private noncomputable def p10_sub_663 : DagTree := DagTree.split p10_ent_661 138532937793 p10_ent_662

private noncomputable def p10_sub_664 : DagTree := DagTree.split p10_ent_660 138532909185 p10_sub_663

private noncomputable def p10_sub_665 : DagTree := DagTree.split p10_sub_659 138532901057 p10_sub_664

private noncomputable def p10_sub_666 : DagTree := DagTree.split p10_sub_656 138532417793 p10_sub_665

noncomputable def p10_chunk_667 : DagTree := p10_sub_666

noncomputable def p10_node_668 : DagTree := DagTree.split p10_chunk_649 138530795713 p10_chunk_667

noncomputable def p10_node_669 : DagTree := DagTree.split p10_node_631 131123798147 p10_node_668

private noncomputable def p10_ent_670 : DagTree :=
  DagTree.entry 1339392 68720001216 138531602689 [(2, .toTable 4)]

private noncomputable def p10_ent_671 : DagTree :=
  DagTree.entry 1368064 68720005121 138531635266 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1368128, opp0 := 68720070657, next0 := 138531700866, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1368128, opp0 := 68720070657, next0 := 138531700866, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_672 : DagTree := DagTree.split p10_ent_670 138532942081 p10_ent_671

private noncomputable def p10_ent_673 : DagTree :=
  DagTree.entry 1839104 68719476801 138531577986 [(3, .toTable 0)]

private noncomputable def p10_ent_674 : DagTree :=
  DagTree.entry 1839104 68719476928 138531578113 [(3, .toMirror 4)]

private noncomputable def p10_sub_675 : DagTree := DagTree.split p10_ent_673 138533417090 p10_ent_674

private noncomputable def p10_sub_676 : DagTree := DagTree.split p10_sub_672 138533003330 p10_sub_675

private noncomputable def p10_ent_677 : DagTree :=
  DagTree.entry 1839104 68719484992 138531586177 [(3, .toTable 2)]

private noncomputable def p10_ent_678 : DagTree :=
  DagTree.entry 811074 68722626561 138533699716 [(1, .toTable 0)]

private noncomputable def p10_sub_679 : DagTree := DagTree.split p10_ent_677 138533425281 p10_ent_678

private noncomputable def p10_ent_680 : DagTree :=
  DagTree.entry 811078 68722626689 138533699848 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_681 : DagTree :=
  DagTree.entry 811094 68722626697 138533699872 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 1)]

private noncomputable def p10_ent_682 : DagTree :=
  DagTree.entry 811330 68722626689 138533700100 [(1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (6, .toTable 2)]

private noncomputable def p10_sub_683 : DagTree := DagTree.split p10_ent_681 138534510966 p10_ent_682

private noncomputable def p10_sub_684 : DagTree := DagTree.split p10_ent_680 138534510926 p10_sub_683

private noncomputable def p10_sub_685 : DagTree := DagTree.split p10_sub_679 138534510790 p10_sub_684

private noncomputable def p10_sub_686 : DagTree := DagTree.split p10_sub_676 138533417217 p10_sub_685

noncomputable def p10_chunk_687 : DagTree := p10_sub_686

private noncomputable def p10_ent_688 : DagTree :=
  DagTree.entry 811086 68722659457 138533732624 []

private noncomputable def p10_ent_689 : DagTree :=
  DagTree.entry 811334 68722659457 138533732872 [(0, .toTable 1)]

private noncomputable def p10_sub_690 : DagTree := DagTree.split p10_ent_688 138534543710 p10_ent_689

private noncomputable def p10_ent_691 : DagTree :=
  DagTree.entry 811840 68722659456 138533733377 [(4, .toTable 4)]

private noncomputable def p10_ent_692 : DagTree :=
  DagTree.entry 811846 68722659465 138533733392 []

private noncomputable def p10_sub_693 : DagTree := DagTree.split p10_ent_691 138534545217 p10_ent_692

private noncomputable def p10_sub_694 : DagTree := DagTree.split p10_sub_690 138534544206 p10_sub_693

private noncomputable def p10_ent_695 : DagTree :=
  DagTree.entry 843776 68722626560 138533732417 [(2, .toTable 3)]

private noncomputable def p10_ent_696 : DagTree :=
  DagTree.entry 843846 68722626945 138533732872 [(2, .toTable 1)]

private noncomputable def p10_sub_697 : DagTree := DagTree.split p10_ent_695 138534576193 p10_ent_696

private noncomputable def p10_ent_698 : DagTree :=
  DagTree.entry 844098 68722627201 138533733380 []

private noncomputable def p10_ent_699 : DagTree :=
  DagTree.entry 844358 68722692481 138533798920 [(4, .toTable 1)]

private noncomputable def p10_ent_700 : DagTree :=
  DagTree.entry 1314880 68722098176 138533675137 []

private noncomputable def p10_sub_701 : DagTree := DagTree.split p10_ent_699 138534643278 p10_ent_700

private noncomputable def p10_sub_702 : DagTree := DagTree.split p10_ent_698 138534577478 p10_sub_701

private noncomputable def p10_sub_703 : DagTree := DagTree.split p10_sub_697 138534576718 p10_sub_702

private noncomputable def p10_sub_704 : DagTree := DagTree.split p10_sub_694 138534545238 p10_sub_703

noncomputable def p10_chunk_705 : DagTree := p10_sub_704

noncomputable def p10_node_706 : DagTree := DagTree.split p10_chunk_687 138534511430 p10_chunk_705

private noncomputable def p10_ent_707 : DagTree :=
  DagTree.entry 1339392 68722098240 138533699713 [(2, .toMirror 5)]

private noncomputable def p10_ent_708 : DagTree :=
  DagTree.entry 1835265 68721574080 138533671426 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (6, .toTable 0)]

private noncomputable def p10_sub_709 : DagTree := DagTree.split p10_ent_707 138535039105 p10_ent_708

private noncomputable def p10_ent_710 : DagTree :=
  DagTree.entry 1835269 68721574082 138533671432 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612485, opp0 := 69795315906, next0 := 139624190472, footprint := 12, threats := ⟨798720, 565898, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612485, opp0 := 69795315906, next0 := 139624190472, footprint := 115, threats := ⟨209429987523, 7689557, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_711 : DagTree :=
  DagTree.entry 1835270 68721574081 138533671432 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577094, opp0 := 68738351297, next0 := 139624190472, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577094, opp0 := 68738351297, next0 := 139624190472, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612486, opp0 := 69795315905, next0 := 139624190472, footprint := 12, threats := ⟨798720, 565897, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612486, opp0 := 69795315905, next0 := 139624190472, footprint := 115, threats := ⟨209429987523, 7689558, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_712 : DagTree := DagTree.split p10_ent_710 138535506701 p10_ent_711

private noncomputable def p10_sub_713 : DagTree := DagTree.split p10_sub_709 138535506691 p10_sub_712

private noncomputable def p10_ent_714 : DagTree :=
  DagTree.entry 1835285 68721574090 138533671456 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612501, opp0 := 69795315914, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565898, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612501, opp0 := 69795315914, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689557, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_715 : DagTree :=
  DagTree.entry 1835286 68721574089 138533671456 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577110, opp0 := 68738351305, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075577110, opp0 := 68738351305, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612502, opp0 := 69795315913, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565897, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612502, opp0 := 69795315913, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689558, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_716 : DagTree := DagTree.split p10_ent_714 138535506741 p10_ent_715

private noncomputable def p10_ent_717 : DagTree :=
  DagTree.entry 1835267 68721574592 138533671940 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_718 : DagTree :=
  DagTree.entry 1835275 68721574596 138533671952 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_719 : DagTree :=
  DagTree.entry 1835277 68721574594 138533671952 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_sub_720 : DagTree := DagTree.split p10_ent_718 138535507227 p10_ent_719

private noncomputable def p10_sub_721 : DagTree := DagTree.split p10_ent_717 138535507207 p10_sub_720

private noncomputable def p10_sub_722 : DagTree := DagTree.split p10_sub_716 138535506742 p10_sub_721

private noncomputable def p10_sub_723 : DagTree := DagTree.split p10_sub_713 138535506702 p10_sub_722

noncomputable def p10_chunk_724 : DagTree := p10_sub_723

private noncomputable def p10_ent_725 : DagTree :=
  DagTree.entry 1835278 68721574593 138533671952 [(0, .toTable 1)]

private noncomputable def p10_ent_726 : DagTree :=
  DagTree.entry 1835271 68721575616 138533672968 [(0, .toTable 0)]

private noncomputable def p10_sub_727 : DagTree := DagTree.split p10_ent_725 138535507230 p10_ent_726

private noncomputable def p10_ent_728 : DagTree :=
  DagTree.entry 1835287 68721575624 138533672992 [(2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565896, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795317448, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_729 : DagTree :=
  DagTree.entry 1835291 68721575620 138533672992 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p10_sub_730 : DagTree := DagTree.split p10_ent_728 138535508279 p10_ent_729

private noncomputable def p10_sub_731 : DagTree := DagTree.split p10_sub_727 138535508239 p10_sub_730

private noncomputable def p10_ent_732 : DagTree :=
  DagTree.entry 1835293 68721575618 138533672992 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565890, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69795317442, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_733 : DagTree :=
  DagTree.entry 1836299 68721574612 138533672992 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p10_sub_734 : DagTree := DagTree.split p10_ent_732 138535508285 p10_ent_733

private noncomputable def p10_ent_735 : DagTree :=
  DagTree.entry 1836301 68721574610 138533672992 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613517, opp0 := 69795316434, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565890, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613517, opp0 := 69795316434, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_736 : DagTree :=
  DagTree.entry 1836302 68721574609 138533672992 [(3, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075578126, opp0 := 68738351825, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565953, 65, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075578126, opp0 := 68738351825, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689502, 798850, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613518, opp0 := 69795316433, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565889, 65, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613518, opp0 := 69795316433, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689566, 798850, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_737 : DagTree :=
  DagTree.entry 1836309 68721574602 138533672992 [(2, .toTable 2), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613525, opp0 := 69795316426, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565898, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613525, opp0 := 69795316426, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689557, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_738 : DagTree := DagTree.split p10_ent_736 138535509294 p10_ent_737

private noncomputable def p10_sub_739 : DagTree := DagTree.split p10_ent_735 138535509293 p10_sub_738

private noncomputable def p10_sub_740 : DagTree := DagTree.split p10_sub_734 138535509291 p10_sub_739

private noncomputable def p10_sub_741 : DagTree := DagTree.split p10_sub_731 138535508283 p10_sub_740

noncomputable def p10_chunk_742 : DagTree := p10_sub_741

noncomputable def p10_node_743 : DagTree := DagTree.split p10_chunk_724 138535507229 p10_chunk_742

noncomputable def p10_node_744 : DagTree := DagTree.split p10_node_706 138534990017 p10_node_743

noncomputable def p10_node_745 : DagTree := DagTree.split p10_node_669 138532941954 p10_node_744

private noncomputable def p10_ent_746 : DagTree :=
  DagTree.entry 1836310 68721574601 138533672992 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075578134, opp0 := 68738351817, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565961, 65, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1075578134, opp0 := 68738351817, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689494, 798850, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613526, opp0 := 69795316425, next0 := 139624192032, footprint := 12, threats := ⟨798720, 565897, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18613526, opp0 := 69795316425, next0 := 139624192032, footprint := 115, threats := ⟨209429987523, 7689558, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_747 : DagTree :=
  DagTree.entry 1835014 68721577985 138533675080 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p10_sub_748 : DagTree := DagTree.split p10_ent_746 138535509302 p10_ent_747

private noncomputable def p10_ent_749 : DagTree :=
  DagTree.entry 1835030 68721577993 138533675104 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p10_ent_750 : DagTree :=
  DagTree.entry 1835034 68721577989 138533675104 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p10_sub_751 : DagTree := DagTree.split p10_ent_749 138535510134 p10_ent_750

private noncomputable def p10_sub_752 : DagTree := DagTree.split p10_sub_748 138535510094 p10_sub_751

private noncomputable def p10_ent_753 : DagTree :=
  DagTree.entry 1835011 68721578048 138533675140 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_ent_754 : DagTree :=
  DagTree.entry 1835021 68721578050 138533675152 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612237, opp0 := 69795319874, next0 := 139624194192, footprint := 9, threats := ⟨786435, 532611, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18612237, opp0 := 69795319874, next0 := 139624194192, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_755 : DagTree := DagTree.split p10_ent_753 138535510151 p10_ent_754

private noncomputable def p10_ent_756 : DagTree :=
  DagTree.entry 1835022 68721578049 138533675152 [(0, .toTable 1)]

private noncomputable def p10_ent_757 : DagTree :=
  DagTree.entry 1835015 68721578176 138533675272 [(0, .toTable 1)]

private noncomputable def p10_sub_758 : DagTree := DagTree.split p10_ent_756 138535510174 p10_ent_757

private noncomputable def p10_sub_759 : DagTree := DagTree.split p10_sub_755 138535510173 p10_sub_758

private noncomputable def p10_sub_760 : DagTree := DagTree.split p10_sub_752 138535510138 p10_sub_759

noncomputable def p10_chunk_761 : DagTree := p10_sub_760

private noncomputable def p10_ent_762 : DagTree :=
  DagTree.entry 1835037 68721578178 138533675296 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p10_ent_763 : DagTree :=
  DagTree.entry 1835149 68721578066 138533675296 [(1, .toTable 3), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p10_sub_764 : DagTree := DagTree.split p10_ent_762 138535510333 p10_ent_763

private noncomputable def p10_ent_765 : DagTree :=
  DagTree.entry 1835150 68721578065 138533675296 [(2, .toTable 2)]

private noncomputable def p10_ent_766 : DagTree :=
  DagTree.entry 1835157 68721578058 138533675296 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p10_sub_767 : DagTree := DagTree.split p10_ent_765 138535510446 p10_ent_766

private noncomputable def p10_sub_768 : DagTree := DagTree.split p10_sub_764 138535510445 p10_sub_767

private noncomputable def p10_ent_769 : DagTree :=
  DagTree.entry 1835158 68721578057 138533675296 [(2, .toTable 1)]

private noncomputable def p10_ent_770 : DagTree :=
  DagTree.entry 1835162 68721578053 138533675296 [(2, .toTable 2)]

private noncomputable def p10_sub_771 : DagTree := DagTree.split p10_ent_769 138535510454 p10_ent_770

private noncomputable def p10_ent_772 : DagTree :=
  DagTree.entry 1835210 68721578005 138533675296 [(2, .toTable 2)]

private noncomputable def p10_ent_773 : DagTree :=
  DagTree.entry 1835267 68721578176 138533675524 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_ent_774 : DagTree :=
  DagTree.entry 1835271 68721578184 138533675536 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795320008, next0 := 139624194576, footprint := 9, threats := ⟨786435, 532611, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18612487, opp0 := 69795320008, next0 := 139624194576, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_775 : DagTree := DagTree.split p10_ent_773 138535510791 p10_ent_774

private noncomputable def p10_sub_776 : DagTree := DagTree.split p10_ent_772 138535510506 p10_sub_775

private noncomputable def p10_sub_777 : DagTree := DagTree.split p10_sub_771 138535510458 p10_sub_776

private noncomputable def p10_sub_778 : DagTree := DagTree.split p10_sub_768 138535510453 p10_sub_777

noncomputable def p10_chunk_779 : DagTree := p10_sub_778

noncomputable def p10_node_780 : DagTree := DagTree.split p10_chunk_761 138535510287 p10_chunk_779

private noncomputable def p10_ent_781 : DagTree :=
  DagTree.entry 1835278 68721578177 138533675536 []

private noncomputable def p10_ent_782 : DagTree :=
  DagTree.entry 1835271 68721578688 138533676040 [(0, .toTable 0)]

private noncomputable def p10_sub_783 : DagTree := DagTree.split p10_ent_781 138535510814 p10_ent_782

private noncomputable def p10_ent_784 : DagTree :=
  DagTree.entry 1835287 68721578696 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795320520, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69795320520, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_785 : DagTree :=
  DagTree.entry 1835527 68721578432 138533676040 [(0, .toTable 0)]

private noncomputable def p10_sub_786 : DagTree := DagTree.split p10_ent_784 138535511351 p10_ent_785

private noncomputable def p10_sub_787 : DagTree := DagTree.split p10_sub_783 138535511311 p10_sub_786

private noncomputable def p10_ent_788 : DagTree :=
  DagTree.entry 1835543 68721578440 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795320264, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612759, opp0 := 69795320264, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_789 : DagTree :=
  DagTree.entry 1835547 68721578436 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612763, opp0 := 69795320260, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612763, opp0 := 69795320260, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_790 : DagTree := DagTree.split p10_ent_788 138535511607 p10_ent_789

private noncomputable def p10_ent_791 : DagTree :=
  DagTree.entry 1835549 68721578434 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612765, opp0 := 69795320258, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612765, opp0 := 69795320258, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_792 : DagTree :=
  DagTree.entry 1835669 68721578314 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612885, opp0 := 69795320138, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532610, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612885, opp0 := 69795320138, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_793 : DagTree :=
  DagTree.entry 1835782 68721578177 138533676040 [(0, .toTable 0), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795320001, next0 := 139624195080, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69795320001, next0 := 139624195080, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_794 : DagTree := DagTree.split p10_ent_792 138535511733 p10_ent_793

private noncomputable def p10_sub_795 : DagTree := DagTree.split p10_ent_791 138535511613 p10_sub_794

private noncomputable def p10_sub_796 : DagTree := DagTree.split p10_sub_790 138535511611 p10_sub_795

private noncomputable def p10_sub_797 : DagTree := DagTree.split p10_sub_787 138535511567 p10_sub_796

noncomputable def p10_chunk_798 : DagTree := p10_sub_797

private noncomputable def p10_ent_799 : DagTree :=
  DagTree.entry 1835783 68721578200 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612999, opp0 := 69795320024, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18612999, opp0 := 69795320024, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_800 : DagTree :=
  DagTree.entry 1835795 68721578188 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613011, opp0 := 69795320012, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_801 : DagTree := DagTree.split p10_ent_799 138535511847 p10_ent_800

private noncomputable def p10_ent_802 : DagTree :=
  DagTree.entry 1835797 68721578186 138533676064 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613013, opp0 := 69795320010, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532610, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613013, opp0 := 69795320010, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_803 : DagTree :=
  DagTree.entry 1835798 68721578185 138533676064 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795320009, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532609, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69795320009, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722846, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_804 : DagTree := DagTree.split p10_ent_802 138535511861 p10_ent_803

private noncomputable def p10_sub_805 : DagTree := DagTree.split p10_sub_801 138535511859 p10_sub_804

private noncomputable def p10_ent_806 : DagTree :=
  DagTree.entry 1835790 68721579201 138533677072 []

private noncomputable def p10_ent_807 : DagTree :=
  DagTree.entry 1839106 68721573953 138533675140 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p10_sub_808 : DagTree := DagTree.split p10_ent_806 138535512862 p10_ent_807

private noncomputable def p10_ent_809 : DagTree :=
  DagTree.entry 1839114 68721573957 138533675152 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 2), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18616330, opp0 := 69795315781, next0 := 139624194192, footprint := 9, threats := ⟨786435, 532618, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18616330, opp0 := 69795315781, next0 := 139624194192, footprint := 118, threats := ⟨209429999808, 7722837, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_810 : DagTree :=
  DagTree.entry 1839130 68721574085 138533675296 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 1)]

private noncomputable def p10_ent_811 : DagTree :=
  DagTree.entry 1839242 68721573973 138533675296 [(2, .toTable 2)]

private noncomputable def p10_sub_812 : DagTree := DagTree.split p10_ent_810 138535514426 p10_ent_811

private noncomputable def p10_sub_813 : DagTree := DagTree.split p10_ent_809 138535514266 p10_sub_812

private noncomputable def p10_sub_814 : DagTree := DagTree.split p10_sub_808 138535514246 p10_sub_813

private noncomputable def p10_sub_815 : DagTree := DagTree.split p10_sub_805 138535511862 p10_sub_814

noncomputable def p10_chunk_816 : DagTree := p10_sub_815

noncomputable def p10_node_817 : DagTree := DagTree.split p10_chunk_798 138535511822 p10_chunk_816

noncomputable def p10_node_818 : DagTree := DagTree.split p10_node_780 138535510807 p10_node_817

private noncomputable def p10_ent_819 : DagTree :=
  DagTree.entry 1839642 68721574341 138533676064 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18616858, opp0 := 69795316165, next0 := 139624195104, footprint := 10, threats := ⟨786624, 532608, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18616858, opp0 := 69795316165, next0 := 139624195104, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_820 : DagTree :=
  DagTree.entry 1835015 68721586240 138533683336 [(0, .toTable 2)]

private noncomputable def p10_sub_821 : DagTree := DagTree.split p10_ent_819 138535515706 p10_ent_820

private noncomputable def p10_ent_822 : DagTree :=
  DagTree.entry 1835271 68721586368 138533683720 []

private noncomputable def p10_ent_823 : DagTree :=
  DagTree.entry 1835287 68721586376 138533683744 [(2, .toTable 2)]

private noncomputable def p10_sub_824 : DagTree := DagTree.split p10_ent_822 138535518991 p10_ent_823

private noncomputable def p10_sub_825 : DagTree := DagTree.split p10_sub_821 138535518351 p10_sub_824

private noncomputable def p10_ent_826 : DagTree :=
  DagTree.entry 1835293 68721586370 138533683744 [(2, .toTable 2)]

private noncomputable def p10_ent_827 : DagTree :=
  DagTree.entry 1835413 68721586250 138533683744 [(2, .toTable 2)]

private noncomputable def p10_sub_828 : DagTree := DagTree.split p10_ent_826 138535519037 p10_ent_827

private noncomputable def p10_ent_829 : DagTree :=
  DagTree.entry 1835414 68721586249 138533683744 [(2, .toTable 2)]

private noncomputable def p10_ent_830 : DagTree :=
  DagTree.entry 1843203 68721578052 138533683336 [(1, .toTable 1)]

private noncomputable def p10_ent_831 : DagTree :=
  DagTree.entry 1843459 68721578180 138533683720 [(0, .toTable 2)]

private noncomputable def p10_sub_832 : DagTree := DagTree.split p10_ent_830 138535526539 p10_ent_831

private noncomputable def p10_sub_833 : DagTree := DagTree.split p10_ent_829 138535519158 p10_sub_832

private noncomputable def p10_sub_834 : DagTree := DagTree.split p10_sub_828 138535519157 p10_sub_833

private noncomputable def p10_sub_835 : DagTree := DagTree.split p10_sub_825 138535519031 p10_sub_834

noncomputable def p10_chunk_836 : DagTree := p10_sub_835

private noncomputable def p10_ent_837 : DagTree :=
  DagTree.entry 1843461 68721578178 138533683720 []

private noncomputable def p10_ent_838 : DagTree :=
  DagTree.entry 1843479 68721579720 138533685280 [(2, .toTable 2)]

private noncomputable def p10_sub_839 : DagTree := DagTree.split p10_ent_837 138535527181 p10_ent_838

private noncomputable def p10_ent_840 : DagTree :=
  DagTree.entry 1843735 68721579464 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_841 : DagTree :=
  DagTree.entry 1843739 68721579460 138533685280 [(2, .toTable 2)]

private noncomputable def p10_sub_842 : DagTree := DagTree.split p10_ent_840 138535529015 p10_ent_841

private noncomputable def p10_sub_843 : DagTree := DagTree.split p10_sub_839 138535528759 p10_sub_842

private noncomputable def p10_ent_844 : DagTree :=
  DagTree.entry 1843741 68721579458 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_845 : DagTree :=
  DagTree.entry 1843861 68721579338 138533685280 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6038165, opp0 := 68721595722, next0 := 138537895968, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6038165, opp0 := 68721595722, next0 := 138537895968, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_846 : DagTree := DagTree.split p10_ent_844 138535529021 p10_ent_845

private noncomputable def p10_ent_847 : DagTree :=
  DagTree.entry 1843975 68721579224 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_848 : DagTree :=
  DagTree.entry 1843987 68721579212 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_849 : DagTree :=
  DagTree.entry 1843989 68721579210 138533685280 [(2, .toTable 2)]

private noncomputable def p10_sub_850 : DagTree := DagTree.split p10_ent_848 138535529267 p10_ent_849

private noncomputable def p10_sub_851 : DagTree := DagTree.split p10_ent_847 138535529255 p10_sub_850

private noncomputable def p10_sub_852 : DagTree := DagTree.split p10_sub_846 138535529141 p10_sub_851

private noncomputable def p10_sub_853 : DagTree := DagTree.split p10_sub_843 138535529019 p10_sub_852

noncomputable def p10_chunk_854 : DagTree := p10_sub_853

noncomputable def p10_node_855 : DagTree := DagTree.split p10_chunk_836 138535527179 p10_chunk_854

private noncomputable def p10_ent_856 : DagTree :=
  DagTree.entry 1844501 68721578698 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_857 : DagTree :=
  DagTree.entry 1844747 68721578452 138533685280 [(2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1861131, opp0 := 68725772756, next0 := 138537895968, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1861131, opp0 := 68725772756, next0 := 138537895968, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 2)]

private noncomputable def p10_sub_858 : DagTree := DagTree.split p10_ent_856 138535529781 p10_ent_857

private noncomputable def p10_ent_859 : DagTree :=
  DagTree.entry 1847573 68721575626 138533685280 [(2, .toTable 2)]

private noncomputable def p10_ent_860 : DagTree :=
  DagTree.entry 1851398 68721586177 138533699656 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045702, opp0 := 68721586241, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045702, opp0 := 68721586241, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851462, opp0 := 68725780481, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851462, opp0 := 68725780481, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628614, opp0 := 69795328001, next0 := 139624218696, footprint := 10, threats := ⟨786624, 533129, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628614, opp0 := 69795328001, next0 := 139624218696, footprint := 117, threats := ⟨209429999619, 7722326, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_861 : DagTree := DagTree.split p10_ent_859 138535532853 p10_ent_860

private noncomputable def p10_sub_862 : DagTree := DagTree.split p10_sub_858 138535530027 p10_sub_861

private noncomputable def p10_ent_863 : DagTree :=
  DagTree.entry 1851414 68721586185 138533699680 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045718, opp0 := 68721586249, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045718, opp0 := 68721586249, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628630, opp0 := 69795328009, next0 := 139624218720, footprint := 10, threats := ⟨786624, 533129, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628630, opp0 := 69795328009, next0 := 139624218720, footprint := 117, threats := ⟨209429999619, 7722326, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_864 : DagTree :=
  DagTree.entry 1851418 68721586181 138533699680 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p10_sub_865 : DagTree := DagTree.split p10_ent_863 138535551094 p10_ent_864

private noncomputable def p10_ent_866 : DagTree :=
  DagTree.entry 1851395 68721586240 138533699716 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851399, opp0 := 68725780544, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851399, opp0 := 68725780544, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_ent_867 : DagTree :=
  DagTree.entry 1851399 68721586248 138533699728 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045703, opp0 := 68721586264, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045703, opp0 := 68721586264, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628615, opp0 := 69795328072, next0 := 139624218768, footprint := 9, threats := ⟨786435, 532611, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18628615, opp0 := 69795328072, next0 := 139624218768, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_868 : DagTree :=
  DagTree.entry 1851403 68721586244 138533699728 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628619, opp0 := 69795328068, next0 := 139624218768, footprint := 9, threats := ⟨786435, 532619, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18628619, opp0 := 69795328068, next0 := 139624218768, footprint := 118, threats := ⟨209429999808, 7722836, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_869 : DagTree := DagTree.split p10_ent_867 138535551127 p10_ent_868

private noncomputable def p10_sub_870 : DagTree := DagTree.split p10_ent_866 138535551111 p10_sub_869

private noncomputable def p10_sub_871 : DagTree := DagTree.split p10_sub_865 138535551098 p10_sub_870

private noncomputable def p10_sub_872 : DagTree := DagTree.split p10_sub_862 138535551054 p10_sub_871

noncomputable def p10_chunk_873 : DagTree := p10_sub_872

private noncomputable def p10_ent_874 : DagTree :=
  DagTree.entry 1851405 68721586242 138533699728 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045709, opp0 := 68721586258, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045709, opp0 := 68721586258, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628621, opp0 := 69795328066, next0 := 139624218768, footprint := 9, threats := ⟨786435, 532611, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18628621, opp0 := 69795328066, next0 := 139624218768, footprint := 118, threats := ⟨209429999808, 7722844, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_875 : DagTree :=
  DagTree.entry 1851399 68721586368 138533699848 []

private noncomputable def p10_sub_876 : DagTree := DagTree.split p10_ent_874 138535551133 p10_ent_875

private noncomputable def p10_ent_877 : DagTree :=
  DagTree.entry 1851531 68721586260 138533699872 [(1, .toTable 3), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68725780564, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68725780564, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68738363476, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 68738363476, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851787, opp0 := 69795328084, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851787, opp0 := 69795328084, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_878 : DagTree :=
  DagTree.entry 1851533 68721586258 138533699872 [(1, .toTable 3)]

private noncomputable def p10_sub_879 : DagTree := DagTree.split p10_ent_877 138535551403 p10_ent_878

private noncomputable def p10_sub_880 : DagTree := DagTree.split p10_sub_876 138535551247 p10_sub_879

private noncomputable def p10_ent_881 : DagTree :=
  DagTree.entry 1851534 68721586257 138533699872 [(1, .toTable 4)]

private noncomputable def p10_ent_882 : DagTree :=
  DagTree.entry 1851546 68721586245 138533699872 [(2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68725780549, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68725780549, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68738363461, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 798785, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 68738363461, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7456670, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851802, opp0 := 69795328069, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2929217, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851802, opp0 := 69795328069, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5326238, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_883 : DagTree := DagTree.split p10_ent_881 138535551406 p10_ent_882

private noncomputable def p10_ent_884 : DagTree :=
  DagTree.entry 1851594 68721586197 138533699872 [(1, .toTable 3), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851850, opp0 := 68725780501, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851850, opp0 := 68725780501, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851850, opp0 := 68738363413, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851850, opp0 := 68738363413, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851850, opp0 := 69795328021, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851850, opp0 := 69795328021, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_885 : DagTree :=
  DagTree.entry 1851659 68721586372 138533700112 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045963, opp0 := 68721586388, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045963, opp0 := 68721586388, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68725780676, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68725780676, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68738363588, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 798912, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 68738363588, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7456543, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851675, opp0 := 69795328196, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2929344, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851675, opp0 := 69795328196, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5326111, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p10_ent_886 : DagTree :=
  DagTree.entry 1851779 68721586252 138533700112 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p10_sub_887 : DagTree := DagTree.split p10_ent_885 138535551771 p10_ent_886

private noncomputable def p10_sub_888 : DagTree := DagTree.split p10_ent_884 138535551466 p10_sub_887

private noncomputable def p10_sub_889 : DagTree := DagTree.split p10_sub_883 138535551418 p10_sub_888

private noncomputable def p10_sub_890 : DagTree := DagTree.split p10_sub_880 138535551405 p10_sub_889

noncomputable def p10_chunk_891 : DagTree := p10_sub_890

noncomputable def p10_node_892 : DagTree := DagTree.split p10_chunk_873 138535551131 p10_chunk_891

noncomputable def p10_node_893 : DagTree := DagTree.split p10_node_855 138535529269 p10_node_892

noncomputable def p10_node_894 : DagTree := DagTree.split p10_node_818 138535514538 p10_node_893

noncomputable def p10_node_895 : DagTree := DagTree.split p10_node_745 138535509301 p10_node_894

private noncomputable def p10_ent_896 : DagTree :=
  DagTree.entry 1852291 68721586268 138533700640 []

private noncomputable def p10_ent_897 : DagTree :=
  DagTree.entry 1855488 68721582144 138533699713 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_sub_898 : DagTree := DagTree.split p10_ent_896 138535552931 p10_ent_897

private noncomputable def p10_ent_899 : DagTree :=
  DagTree.entry 1855490 68721582145 138533699716 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 4), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855494, opp0 := 68725776449, next0 := 138537894024, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855494, opp0 := 68725776449, next0 := 138537894024, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 5)]

private noncomputable def p10_ent_900 : DagTree :=
  DagTree.entry 1855498 68721582149 138533699728 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632714, opp0 := 69795323973, next0 := 139624218768, footprint := 9, threats := ⟨786435, 532618, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 18632714, opp0 := 69795323973, next0 := 139624218768, footprint := 118, threats := ⟨209429999808, 7722837, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_901 : DagTree := DagTree.split p10_ent_899 138535555206 p10_ent_900

private noncomputable def p10_sub_902 : DagTree := DagTree.split p10_sub_898 138535555201 p10_sub_901

private noncomputable def p10_ent_903 : DagTree :=
  DagTree.entry 1855489 68721582272 138533699842 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 4), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855745, opp0 := 68725776576, next0 := 138537894402, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855745, opp0 := 68725776576, next0 := 138537894402, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855745, opp0 := 68738359488, next0 := 138550477314, footprint := 40, threats := ⟨3222011904, 794754, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1855745, opp0 := 68738359488, next0 := 138550477314, footprint := 87, threats := ⟨206208774339, 7460701, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855745, opp0 := 69795324096, next0 := 139607441922, footprint := 24, threats := ⟨51118080, 2925186, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1855745, opp0 := 69795324096, next0 := 139607441922, footprint := 103, threats := ⟨209379668163, 5330269, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_904 : DagTree :=
  DagTree.entry 1855493 68721582274 138533699848 [(1, .toTable 1)]

private noncomputable def p10_sub_905 : DagTree := DagTree.split p10_ent_903 138535555331 p10_ent_904

private noncomputable def p10_ent_906 : DagTree :=
  DagTree.entry 1855494 68721582273 138533699848 [(1, .toTable 1)]

private noncomputable def p10_ent_907 : DagTree :=
  DagTree.entry 1855514 68721582277 138533699872 [(2, .toTable 4), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855770, opp0 := 68725776581, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855770, opp0 := 68725776581, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855770, opp0 := 68738359493, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 794752, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1855770, opp0 := 68738359493, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855770, opp0 := 69795324101, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2925184, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1855770, opp0 := 69795324101, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5330271, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_908 : DagTree := DagTree.split p10_ent_906 138535555342 p10_ent_907

private noncomputable def p10_sub_909 : DagTree := DagTree.split p10_sub_905 138535555341 p10_sub_908

private noncomputable def p10_sub_910 : DagTree := DagTree.split p10_sub_902 138535555226 p10_sub_909

noncomputable def p10_chunk_911 : DagTree := p10_sub_910

private noncomputable def p10_ent_912 : DagTree :=
  DagTree.entry 1855626 68721582165 138533699872 [(1, .toTable 4), (2, .toTable 4), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855882, opp0 := 68725776469, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855882, opp0 := 68725776469, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855882, opp0 := 68738359381, next0 := 138550477344, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1855882, opp0 := 68738359381, next0 := 138550477344, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855882, opp0 := 69795323989, next0 := 139607441952, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1855882, opp0 := 69795323989, next0 := 139607441952, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_913 : DagTree :=
  DagTree.entry 1856001 68721582528 138533700610 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_914 : DagTree := DagTree.split p10_ent_912 138535555498 p10_ent_913

private noncomputable def p10_ent_915 : DagTree :=
  DagTree.entry 1856005 68721582530 138533700616 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_ent_916 : DagTree :=
  DagTree.entry 1856006 68721582529 138533700616 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_917 : DagTree := DagTree.split p10_ent_915 138535556621 p10_ent_916

private noncomputable def p10_sub_918 : DagTree := DagTree.split p10_sub_914 138535556611 p10_sub_917

private noncomputable def p10_ent_919 : DagTree :=
  DagTree.entry 1859843 68721578188 138533700112 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p10_ent_920 : DagTree :=
  DagTree.entry 1851395 68721618944 138533732420 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_sub_921 : DagTree := DagTree.split p10_ent_919 138535559955 p10_ent_920

private noncomputable def p10_ent_922 : DagTree :=
  DagTree.entry 1851403 68721618948 138533732432 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_923 : DagTree :=
  DagTree.entry 1851405 68721618946 138533732432 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p10_ent_924 : DagTree :=
  DagTree.entry 1851406 68721618945 138533732432 [(0, .toTable 1)]

private noncomputable def p10_sub_925 : DagTree := DagTree.split p10_ent_923 138535583837 p10_ent_924

private noncomputable def p10_sub_926 : DagTree := DagTree.split p10_ent_922 138535583835 p10_sub_925

private noncomputable def p10_sub_927 : DagTree := DagTree.split p10_sub_921 138535583815 p10_sub_926

private noncomputable def p10_sub_928 : DagTree := DagTree.split p10_sub_918 138535556622 p10_sub_927

noncomputable def p10_chunk_929 : DagTree := p10_sub_928

noncomputable def p10_node_930 : DagTree := DagTree.split p10_chunk_911 138535555386 p10_chunk_929

private noncomputable def p10_ent_931 : DagTree :=
  DagTree.entry 1851399 68721619008 138533732488 [(0, .toTable 0)]

private noncomputable def p10_ent_932 : DagTree :=
  DagTree.entry 1851415 68721619016 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1916951, opp0 := 68725813320, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1916951, opp0 := 68725813320, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795360840, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795360840, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_933 : DagTree := DagTree.split p10_ent_931 138535583887 p10_ent_932

private noncomputable def p10_ent_934 : DagTree :=
  DagTree.entry 1851419 68721619012 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628635, opp0 := 69795360836, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628635, opp0 := 69795360836, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_935 : DagTree :=
  DagTree.entry 1851421 68721619010 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1916957, opp0 := 68725813314, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1916957, opp0 := 68725813314, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795360834, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795360834, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_936 : DagTree := DagTree.split p10_ent_934 138535583931 p10_ent_935

private noncomputable def p10_sub_937 : DagTree := DagTree.split p10_sub_933 138535583927 p10_sub_936

private noncomputable def p10_ent_938 : DagTree :=
  DagTree.entry 1851467 68721618964 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628683, opp0 := 69795360788, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 0, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628683, opp0 := 69795360788, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798915, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_939 : DagTree :=
  DagTree.entry 1851469 68721618962 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045773, opp0 := 68721684498, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045773, opp0 := 68721684498, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917005, opp0 := 68725813266, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917005, opp0 := 68725813266, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628685, opp0 := 69795360786, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628685, opp0 := 69795360786, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_940 : DagTree := DagTree.split p10_ent_938 138535583979 p10_ent_939

private noncomputable def p10_ent_941 : DagTree :=
  DagTree.entry 1851470 68721618961 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045774, opp0 := 68721684497, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045774, opp0 := 68721684497, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917006, opp0 := 68725813265, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917006, opp0 := 68725813265, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628686, opp0 := 69795360785, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628686, opp0 := 69795360785, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_942 : DagTree :=
  DagTree.entry 1851477 68721618954 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045781, opp0 := 68721684490, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045781, opp0 := 68721684490, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917013, opp0 := 68725813258, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917013, opp0 := 68725813258, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628693, opp0 := 69795360778, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628693, opp0 := 69795360778, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_943 : DagTree :=
  DagTree.entry 1851478 68721618953 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045782, opp0 := 68721684489, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045782, opp0 := 68721684489, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917014, opp0 := 68725813257, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917014, opp0 := 68725813257, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628694, opp0 := 69795360777, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628694, opp0 := 69795360777, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_944 : DagTree := DagTree.split p10_ent_942 138535583989 p10_ent_943

private noncomputable def p10_sub_945 : DagTree := DagTree.split p10_ent_941 138535583982 p10_sub_944

private noncomputable def p10_sub_946 : DagTree := DagTree.split p10_sub_940 138535583981 p10_sub_945

private noncomputable def p10_sub_947 : DagTree := DagTree.split p10_sub_937 138535583933 p10_sub_946

noncomputable def p10_chunk_948 : DagTree := p10_sub_947

private noncomputable def p10_ent_949 : DagTree :=
  DagTree.entry 1851482 68721618949 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628698, opp0 := 69795360773, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532608, 1, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18628698, opp0 := 69795360773, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722847, 798914, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_950 : DagTree :=
  DagTree.entry 1851675 68721619140 138533732896 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_951 : DagTree := DagTree.split p10_ent_949 138535583994 p10_ent_950

private noncomputable def p10_ent_952 : DagTree :=
  DagTree.entry 1851723 68721619092 138533732896 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046027, opp0 := 68721684628, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6046027, opp0 := 68721684628, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68725813396, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68725813396, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68738396308, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 798848, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 68738396308, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7456607, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917259, opp0 := 69795360916, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1917259, opp0 := 69795360916, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p10_ent_953 : DagTree :=
  DagTree.entry 1851738 68721619077 138533732896 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_954 : DagTree := DagTree.split p10_ent_952 138535584619 p10_ent_953

private noncomputable def p10_sub_955 : DagTree := DagTree.split p10_sub_951 138535584571 p10_sub_954

private noncomputable def p10_ent_956 : DagTree :=
  DagTree.entry 1851787 68721619028 138533732896 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6046091, opp0 := 68721684564, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6046091, opp0 := 68721684564, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68725813332, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68725813332, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68738396244, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 68738396244, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1917323, opp0 := 69795360852, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1917323, opp0 := 69795360852, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p10_ent_957 : DagTree :=
  DagTree.entry 1851802 68721619013 138533732896 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_958 : DagTree := DagTree.split p10_ent_956 138535584683 p10_ent_957

private noncomputable def p10_ent_959 : DagTree :=
  DagTree.entry 1851850 68721618965 138533732896 [(1, .toTable 1)]

private noncomputable def p10_ent_960 : DagTree :=
  DagTree.entry 1852291 68721619020 138533733392 []

private noncomputable def p10_ent_961 : DagTree :=
  DagTree.entry 1852747 68721619604 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047051, opp0 := 68721685140, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047051, opp0 := 68721685140, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68725813908, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68725813908, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68738396820, next0 := 138550577184, footprint := 40, threats := ⟨3222011904, 798848, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 68738396820, next0 := 138550577184, footprint := 87, threats := ⟨206208774339, 7456607, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918283, opp0 := 69795361428, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918283, opp0 := 69795361428, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_962 : DagTree := DagTree.split p10_ent_960 138535585683 p10_ent_961

private noncomputable def p10_sub_963 : DagTree := DagTree.split p10_ent_959 138535584746 p10_sub_962

private noncomputable def p10_sub_964 : DagTree := DagTree.split p10_sub_958 138535584698 p10_sub_963

private noncomputable def p10_sub_965 : DagTree := DagTree.split p10_sub_955 138535584634 p10_sub_964

noncomputable def p10_chunk_966 : DagTree := p10_sub_965

noncomputable def p10_node_967 : DagTree := DagTree.split p10_chunk_948 138535583990 p10_chunk_966

noncomputable def p10_node_968 : DagTree := DagTree.split p10_node_930 138535583838 p10_node_967

private noncomputable def p10_ent_969 : DagTree :=
  DagTree.entry 1852811 68721619540 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047115, opp0 := 68721685076, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047115, opp0 := 68721685076, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68725813844, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68725813844, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68738396756, next0 := 138550577184, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 68738396756, next0 := 138550577184, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918347, opp0 := 69795361364, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918347, opp0 := 69795361364, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_ent_970 : DagTree :=
  DagTree.entry 1852874 68721619477 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6047178, opp0 := 68721685013, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6047178, opp0 := 68721685013, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68725813781, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68725813781, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68738396693, next0 := 138550577184, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 68738396693, next0 := 138550577184, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1918410, opp0 := 69795361301, next0 := 139607541792, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1918410, opp0 := 69795361301, next0 := 139607541792, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_sub_971 : DagTree := DagTree.split p10_ent_969 138535587243 p10_ent_970

private noncomputable def p10_ent_972 : DagTree :=
  DagTree.entry 1855489 68721614912 138533732482 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632705, opp0 := 69795356736, next0 := 139624251522, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18632705, opp0 := 69795356736, next0 := 139624251522, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_973 : DagTree :=
  DagTree.entry 1855493 68721614914 138533732488 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6049797, opp0 := 68721680450, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6049797, opp0 := 68721680450, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1921029, opp0 := 68725809218, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1921029, opp0 := 68725809218, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632709, opp0 := 69795356738, next0 := 139624251528, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18632709, opp0 := 69795356738, next0 := 139624251528, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_974 : DagTree := DagTree.split p10_ent_972 138535587971 p10_ent_973

private noncomputable def p10_sub_975 : DagTree := DagTree.split p10_sub_971 138535587306 p10_sub_974

private noncomputable def p10_ent_976 : DagTree :=
  DagTree.entry 1855509 68721614922 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6049813, opp0 := 68721680458, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6049813, opp0 := 68721680458, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1921045, opp0 := 68725809226, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1921045, opp0 := 68725809226, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632725, opp0 := 69795356746, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18632725, opp0 := 69795356746, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_977 : DagTree :=
  DagTree.entry 1855514 68721614917 138533732512 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18632730, opp0 := 69795356741, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532609, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18632730, opp0 := 69795356741, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_978 : DagTree := DagTree.split p10_ent_976 138535588021 p10_ent_977

private noncomputable def p10_ent_979 : DagTree :=
  DagTree.entry 1860355 68721610956 138533733392 []

private noncomputable def p10_ent_980 : DagTree :=
  DagTree.entry 1867783 68721602624 138533732488 [(0, .toTable 0)]

private noncomputable def p10_ent_981 : DagTree :=
  DagTree.entry 1867799 68721602632 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645015, opp0 := 69795344456, next0 := 139624251552, footprint := 12, threats := ⟨798720, 565896, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645015, opp0 := 69795344456, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7689559, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_982 : DagTree := DagTree.split p10_ent_980 138535600271 p10_ent_981

private noncomputable def p10_sub_983 : DagTree := DagTree.split p10_ent_979 138535593747 p10_sub_982

private noncomputable def p10_sub_984 : DagTree := DagTree.split p10_sub_978 138535588026 p10_sub_983

private noncomputable def p10_sub_985 : DagTree := DagTree.split p10_sub_975 138535587981 p10_sub_984

noncomputable def p10_chunk_986 : DagTree := p10_sub_985

private noncomputable def p10_ent_987 : DagTree :=
  DagTree.entry 1867803 68721602628 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645019, opp0 := 69795344452, next0 := 139624251552, footprint := 12, threats := ⟨798720, 565888, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645019, opp0 := 69795344452, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7689567, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_988 : DagTree :=
  DagTree.entry 1867805 68721602626 138533732512 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645021, opp0 := 69795344450, next0 := 139624251552, footprint := 12, threats := ⟨798720, 565890, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645021, opp0 := 69795344450, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_989 : DagTree := DagTree.split p10_ent_987 138535600315 p10_ent_988

private noncomputable def p10_ent_990 : DagTree :=
  DagTree.entry 1868055 68721602760 138533732896 [(3, .toTable 1)]

private noncomputable def p10_ent_991 : DagTree :=
  DagTree.entry 1868059 68721602756 138533732896 [(3, .toTable 1)]

private noncomputable def p10_sub_992 : DagTree := DagTree.split p10_ent_990 138535600951 p10_ent_991

private noncomputable def p10_sub_993 : DagTree := DagTree.split p10_sub_989 138535600317 p10_sub_992

private noncomputable def p10_ent_994 : DagTree :=
  DagTree.entry 1868061 68721602754 138533732896 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645277, opp0 := 69795344578, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565890, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645277, opp0 := 69795344578, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_995 : DagTree :=
  DagTree.entry 1868171 68721602644 138533732896 [(3, .toTable 1)]

private noncomputable def p10_sub_996 : DagTree := DagTree.split p10_ent_994 138535600957 p10_ent_995

private noncomputable def p10_ent_997 : DagTree :=
  DagTree.entry 1868173 68721602642 138533732896 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645389, opp0 := 69795344466, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565760, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645389, opp0 := 69795344466, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689695, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_998 : DagTree :=
  DagTree.entry 1868181 68721602634 138533732896 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645397, opp0 := 69795344458, next0 := 139624251936, footprint := 12, threats := ⟨798720, 565768, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18645397, opp0 := 69795344458, next0 := 139624251936, footprint := 115, threats := ⟨209429987523, 7689687, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_999 : DagTree :=
  DagTree.entry 1868182 68721602633 138533732896 [(3, .toTable 1)]

private noncomputable def p10_sub_1000 : DagTree := DagTree.split p10_ent_998 138535601077 p10_ent_999

private noncomputable def p10_sub_1001 : DagTree := DagTree.split p10_ent_997 138535601069 p10_sub_1000

private noncomputable def p10_sub_1002 : DagTree := DagTree.split p10_sub_996 138535601067 p10_sub_1001

private noncomputable def p10_sub_1003 : DagTree := DagTree.split p10_sub_993 138535600955 p10_sub_1002

noncomputable def p10_chunk_1004 : DagTree := p10_sub_1003

noncomputable def p10_node_1005 : DagTree := DagTree.split p10_chunk_986 138535600311 p10_chunk_1004

private noncomputable def p10_ent_1006 : DagTree :=
  DagTree.entry 1868186 68721602629 138533732896 [(3, .toTable 1)]

private noncomputable def p10_ent_1007 : DagTree :=
  DagTree.entry 1869085 68721603266 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063389, opp0 := 68721668802, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063389, opp0 := 68721668802, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646301, opp0 := 69795345090, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565890, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646301, opp0 := 69795345090, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689565, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_1008 : DagTree := DagTree.split p10_ent_1006 138535601082 p10_ent_1007

private noncomputable def p10_ent_1009 : DagTree :=
  DagTree.entry 1869197 68721603154 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063501, opp0 := 68721668690, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063501, opp0 := 68721668690, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646413, opp0 := 69795344978, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565760, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646413, opp0 := 69795344978, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689695, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1010 : DagTree :=
  DagTree.entry 1869205 68721603146 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063509, opp0 := 68721668682, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063509, opp0 := 68721668682, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646421, opp0 := 69795344970, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565768, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646421, opp0 := 69795344970, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689687, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_1011 : DagTree := DagTree.split p10_ent_1009 138535603629 p10_ent_1010

private noncomputable def p10_sub_1012 : DagTree := DagTree.split p10_sub_1008 138535603517 p10_sub_1011

private noncomputable def p10_ent_1013 : DagTree :=
  DagTree.entry 1869335 68721603016 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063639, opp0 := 68721668552, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063639, opp0 := 68721668552, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646551, opp0 := 69795344840, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565376, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646551, opp0 := 69795344840, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1014 : DagTree :=
  DagTree.entry 1869339 68721603012 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063643, opp0 := 68721668548, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063643, opp0 := 68721668548, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646555, opp0 := 69795344836, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565380, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646555, opp0 := 69795344836, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1015 : DagTree := DagTree.split p10_ent_1013 138535603767 p10_ent_1014

private noncomputable def p10_ent_1016 : DagTree :=
  DagTree.entry 1869341 68721603010 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063645, opp0 := 68721668546, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063645, opp0 := 68721668546, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646557, opp0 := 69795344834, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565378, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646557, opp0 := 69795344834, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690077, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1017 : DagTree :=
  DagTree.entry 1869451 68721602900 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063755, opp0 := 68721668436, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063755, opp0 := 68721668436, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646667, opp0 := 69795344724, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565252, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646667, opp0 := 69795344724, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690203, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1018 : DagTree :=
  DagTree.entry 1869453 68721602898 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063757, opp0 := 68721668434, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063757, opp0 := 68721668434, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646669, opp0 := 69795344722, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565248, 66, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646669, opp0 := 69795344722, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690207, 798849, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1019 : DagTree := DagTree.split p10_ent_1017 138535603883 p10_ent_1018

private noncomputable def p10_sub_1020 : DagTree := DagTree.split p10_ent_1016 138535603773 p10_sub_1019

private noncomputable def p10_sub_1021 : DagTree := DagTree.split p10_sub_1015 138535603771 p10_sub_1020

private noncomputable def p10_sub_1022 : DagTree := DagTree.split p10_sub_1012 138535603637 p10_sub_1021

noncomputable def p10_chunk_1023 : DagTree := p10_sub_1022

private noncomputable def p10_ent_1024 : DagTree :=
  DagTree.entry 1869461 68721602890 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063765, opp0 := 68721668426, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063765, opp0 := 68721668426, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646677, opp0 := 69795344714, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565248, 66, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646677, opp0 := 69795344714, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690207, 798849, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1025 : DagTree :=
  DagTree.entry 1869462 68721602889 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063766, opp0 := 68721668425, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063766, opp0 := 68721668425, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646678, opp0 := 69795344713, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565249, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646678, opp0 := 69795344713, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690206, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1026 : DagTree := DagTree.split p10_ent_1024 138535603893 p10_ent_1025

private noncomputable def p10_ent_1027 : DagTree :=
  DagTree.entry 1869466 68721602885 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6063770, opp0 := 68721668421, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6063770, opp0 := 68721668421, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18646682, opp0 := 69795344709, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565253, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18646682, opp0 := 69795344709, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690202, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1028 : DagTree :=
  DagTree.entry 1876247 68721596104 138533734432 [(3, .toTable 2)]

private noncomputable def p10_sub_1029 : DagTree := DagTree.split p10_ent_1027 138535603898 p10_ent_1028

private noncomputable def p10_sub_1030 : DagTree := DagTree.split p10_sub_1026 138535603894 p10_sub_1029

private noncomputable def p10_ent_1031 : DagTree :=
  DagTree.entry 1876503 68721595848 138533734432 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18653719, opp0 := 69795337672, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565376, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18653719, opp0 := 69795337672, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690079, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1032 : DagTree :=
  DagTree.entry 1876507 68721595844 138533734432 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18653723, opp0 := 69795337668, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565380, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18653723, opp0 := 69795337668, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1033 : DagTree := DagTree.split p10_ent_1031 138535610935 p10_ent_1032

private noncomputable def p10_ent_1034 : DagTree :=
  DagTree.entry 1876509 68721595842 138533734432 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18653725, opp0 := 69795337666, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565378, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18653725, opp0 := 69795337666, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690077, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1035 : DagTree :=
  DagTree.entry 1876743 68721595608 138533734432 [(3, .toTable 2)]

private noncomputable def p10_ent_1036 : DagTree :=
  DagTree.entry 1876755 68721595596 138533734432 [(3, .toTable 2)]

private noncomputable def p10_sub_1037 : DagTree := DagTree.split p10_ent_1035 138535611175 p10_ent_1036

private noncomputable def p10_sub_1038 : DagTree := DagTree.split p10_ent_1034 138535610941 p10_sub_1037

private noncomputable def p10_sub_1039 : DagTree := DagTree.split p10_sub_1033 138535610939 p10_sub_1038

private noncomputable def p10_sub_1040 : DagTree := DagTree.split p10_sub_1030 138535610679 p10_sub_1039

noncomputable def p10_chunk_1041 : DagTree := p10_sub_1040

noncomputable def p10_node_1042 : DagTree := DagTree.split p10_chunk_1023 138535603885 p10_chunk_1041

noncomputable def p10_node_1043 : DagTree := DagTree.split p10_node_1005 138535601078 p10_node_1042

noncomputable def p10_node_1044 : DagTree := DagTree.split p10_node_968 138535587179 p10_node_1043

private noncomputable def p10_ent_1045 : DagTree :=
  DagTree.entry 1876757 68721595594 138533734432 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18653973, opp0 := 69795337418, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565378, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18653973, opp0 := 69795337418, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690077, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1046 : DagTree :=
  DagTree.entry 1877269 68721595082 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6071573, opp0 := 68721660618, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6071573, opp0 := 68721660618, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18654485, opp0 := 69795336906, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565898, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18654485, opp0 := 69795336906, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689557, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1047 : DagTree := DagTree.split p10_ent_1045 138535611189 p10_ent_1046

private noncomputable def p10_ent_1048 : DagTree :=
  DagTree.entry 1877515 68721594836 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6071819, opp0 := 68721660372, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6071819, opp0 := 68721660372, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18654731, opp0 := 69795336660, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565380, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18654731, opp0 := 69795336660, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7690075, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1049 : DagTree :=
  DagTree.entry 1880341 68721592010 138533734432 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18657557, opp0 := 69795333834, next0 := 139624253472, footprint := 12, threats := ⟨798720, 565898, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18657557, opp0 := 69795333834, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7689557, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1050 : DagTree := DagTree.split p10_ent_1048 138535611947 p10_ent_1049

private noncomputable def p10_sub_1051 : DagTree := DagTree.split p10_sub_1047 138535611701 p10_sub_1050

private noncomputable def p10_ent_1052 : DagTree :=
  DagTree.entry 1884166 68721586241 138533732488 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078470, opp0 := 68721651777, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078470, opp0 := 68721651777, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949702, opp0 := 68725780545, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949702, opp0 := 68725780545, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661382, opp0 := 69795328065, next0 := 139624251528, footprint := 12, threats := ⟨798720, 532609, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18661382, opp0 := 69795328065, next0 := 139624251528, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_1053 : DagTree :=
  DagTree.entry 1884182 68721586249 138533732512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078486, opp0 := 68721651785, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078486, opp0 := 68721651785, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949718, opp0 := 68725780553, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949718, opp0 := 68725780553, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661398, opp0 := 69795328073, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532609, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18661398, opp0 := 69795328073, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1054 : DagTree := DagTree.split p10_ent_1052 138535616654 p10_ent_1053

private noncomputable def p10_ent_1055 : DagTree :=
  DagTree.entry 1884186 68721586245 138533732512 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6078490, opp0 := 68721651781, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6078490, opp0 := 68721651781, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1949722, opp0 := 68725780549, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1949722, opp0 := 68725780549, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18661402, opp0 := 69795328069, next0 := 139624251552, footprint := 12, threats := ⟨798720, 532609, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18661402, opp0 := 69795328069, next0 := 139624251552, footprint := 115, threats := ⟨209429987523, 7722846, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_1056 : DagTree :=
  DagTree.entry 1884547 68721586268 138533732896 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950083, opp0 := 68725780572, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950083, opp0 := 68725780572, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_1057 : DagTree := DagTree.split p10_ent_1055 138535616698 p10_ent_1056

private noncomputable def p10_sub_1058 : DagTree := DagTree.split p10_sub_1054 138535616694 p10_sub_1057

private noncomputable def p10_sub_1059 : DagTree := DagTree.split p10_sub_1051 138535614773 p10_sub_1058

noncomputable def p10_chunk_1060 : DagTree := p10_sub_1059

private noncomputable def p10_ent_1061 : DagTree :=
  DagTree.entry 1884554 68721586261 138533732896 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950090, opp0 := 68725780565, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950090, opp0 := 68725780565, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1062 : DagTree :=
  DagTree.entry 1884547 68721586764 138533733392 [(3, .toTable 0)]

private noncomputable def p10_sub_1063 : DagTree := DagTree.split p10_ent_1061 138535617450 p10_ent_1062

private noncomputable def p10_ent_1064 : DagTree :=
  DagTree.entry 1885333 68721587018 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079637, opp0 := 68721652554, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079637, opp0 := 68721652554, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950869, opp0 := 68725781322, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950869, opp0 := 68725781322, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662549, opp0 := 69795328842, next0 := 139624253472, footprint := 12, threats := ⟨798720, 533000, 66, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18662549, opp0 := 69795328842, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722455, 798849, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1065 : DagTree :=
  DagTree.entry 1885334 68721587017 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079638, opp0 := 68721652553, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079638, opp0 := 68721652553, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950870, opp0 := 68725781321, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950870, opp0 := 68725781321, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662550, opp0 := 69795328841, next0 := 139624253472, footprint := 12, threats := ⟨798720, 533001, 64, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18662550, opp0 := 69795328841, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722454, 798851, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_sub_1066 : DagTree := DagTree.split p10_ent_1064 138535619765 p10_ent_1065

private noncomputable def p10_sub_1067 : DagTree := DagTree.split p10_sub_1063 138535617939 p10_sub_1066

private noncomputable def p10_ent_1068 : DagTree :=
  DagTree.entry 1885338 68721587013 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6079642, opp0 := 68721652549, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6079642, opp0 := 68721652549, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1950874, opp0 := 68725781317, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1950874, opp0 := 68725781317, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18662554, opp0 := 69795328837, next0 := 139624253472, footprint := 12, threats := ⟨798720, 532997, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18662554, opp0 := 69795328837, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722458, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p10_ent_1069 : DagTree :=
  DagTree.entry 1889418 68721582933 138533734432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083722, opp0 := 68721648469, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6083722, opp0 := 68721648469, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1954954, opp0 := 68725777237, next0 := 138537994272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1954954, opp0 := 68725777237, next0 := 138537994272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18666634, opp0 := 69795324757, next0 := 139624253472, footprint := 12, threats := ⟨798720, 532997, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18666634, opp0 := 69795324757, next0 := 139624253472, footprint := 115, threats := ⟨209429987523, 7722458, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_sub_1070 : DagTree := DagTree.split p10_ent_1068 138535619770 p10_ent_1069

private noncomputable def p10_ent_1071 : DagTree :=
  DagTree.entry 1892611 68721578204 138533732896 []

private noncomputable def p10_ent_1072 : DagTree :=
  DagTree.entry 1892611 68721578700 138533733392 []

private noncomputable def p10_ent_1073 : DagTree :=
  DagTree.entry 1851399 68721684480 138533797960 [(0, .toTable 0)]

private noncomputable def p10_sub_1074 : DagTree := DagTree.split p10_ent_1072 138535626003 p10_ent_1073

private noncomputable def p10_sub_1075 : DagTree := DagTree.split p10_ent_1071 138535625507 p10_sub_1074

private noncomputable def p10_sub_1076 : DagTree := DagTree.split p10_sub_1070 138535623850 p10_sub_1075

private noncomputable def p10_sub_1077 : DagTree := DagTree.split p10_sub_1067 138535619766 p10_sub_1076

noncomputable def p10_chunk_1078 : DagTree := p10_sub_1077

noncomputable def p10_node_1079 : DagTree := DagTree.split p10_chunk_1060 138535617443 p10_chunk_1078

private noncomputable def p10_ent_1080 : DagTree :=
  DagTree.entry 1851415 68721684488 138533797984 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045719, opp0 := 68721684552, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851479, opp0 := 68725878792, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851479, opp0 := 68725878792, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533128, 64, 33800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628631, opp0 := 69795426312, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722327, 798851, 6357520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_1081 : DagTree :=
  DagTree.entry 1851419 68721684484 138533797984 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p10_sub_1082 : DagTree := DagTree.split p10_ent_1080 138535649399 p10_ent_1081

private noncomputable def p10_ent_1083 : DagTree :=
  DagTree.entry 1851421 68721684482 138533797984 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 6045725, opp0 := 68721684546, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851485, opp0 := 68725878786, next0 := 138537992352, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851485, opp0 := 68725878786, next0 := 138537992352, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 10, threats := ⟨786624, 533122, 66, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18628637, opp0 := 69795426306, next0 := 139624317024, footprint := 117, threats := ⟨209429999619, 7722333, 798849, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_1084 : DagTree :=
  DagTree.entry 1851547 68721684548 138533798176 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68725878852, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68725878852, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68738461764, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 68738461764, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 69795426372, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929216, 4160, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 69795426372, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326239, 794755, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_1085 : DagTree := DagTree.split p10_ent_1083 138535649405 p10_ent_1084

private noncomputable def p10_sub_1086 : DagTree := DagTree.split p10_sub_1082 138535649403 p10_sub_1085

private noncomputable def p10_ent_1087 : DagTree :=
  DagTree.entry 1851595 68721684500 138533798176 [(1, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851851, opp0 := 68725878804, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851851, opp0 := 68725878804, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851851, opp0 := 68738461716, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851851, opp0 := 68738461716, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851851, opp0 := 69795426324, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851851, opp0 := 69795426324, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_1088 : DagTree :=
  DagTree.entry 1851610 68721684485 138533798176 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68725878789, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68725878789, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68738461701, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 68738461701, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851866, opp0 := 69795426309, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2929152, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1851866, opp0 := 69795426309, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5326303, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_sub_1089 : DagTree := DagTree.split p10_ent_1087 138535649771 p10_ent_1088

private noncomputable def p10_ent_1090 : DagTree :=
  DagTree.entry 1852107 68721684756 138533798944 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p10_ent_1091 : DagTree :=
  DagTree.entry 1855491 68721680448 138533798020 [(0, .toTable 4), (1, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855495, opp0 := 68725874752, next0 := 138537992328, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855495, opp0 := 68725874752, next0 := 138537992328, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_ent_1092 : DagTree :=
  DagTree.entry 1855495 68721680576 138533798152 []

private noncomputable def p10_sub_1093 : DagTree := DagTree.split p10_ent_1091 138535653511 p10_ent_1092

private noncomputable def p10_sub_1094 : DagTree := DagTree.split p10_ent_1090 138535651051 p10_sub_1093

private noncomputable def p10_sub_1095 : DagTree := DagTree.split p10_sub_1089 138535649786 p10_sub_1094

private noncomputable def p10_sub_1096 : DagTree := DagTree.split p10_sub_1086 138535649723 p10_sub_1095

noncomputable def p10_chunk_1097 : DagTree := p10_sub_1096

private noncomputable def p10_ent_1098 : DagTree :=
  DagTree.entry 1855642 68721680453 138533798176 [(3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855898, opp0 := 68725874757, next0 := 138537992736, footprint := 48, threats := ⟨3271557120, 2195968, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1855898, opp0 := 68725874757, next0 := 138537992736, footprint := 79, threats := ⟨206159229123, 6059487, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855898, opp0 := 68738457669, next0 := 138550575648, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1855898, opp0 := 68738457669, next0 := 138550575648, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1855898, opp0 := 69795422277, next0 := 139607540256, footprint := 24, threats := ⟨51118080, 2925056, 64, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1855898, opp0 := 69795422277, next0 := 139607540256, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p10_ent_1099 : DagTree :=
  DagTree.entry 1867927 68721668168 138533798176 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645143, opp0 := 69795409992, next0 := 139624317216, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645143, opp0 := 69795409992, next0 := 139624317216, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1100 : DagTree := DagTree.split p10_ent_1098 138535653818 p10_ent_1099

private noncomputable def p10_ent_1101 : DagTree :=
  DagTree.entry 1867931 68721668164 138533798176 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645147, opp0 := 69795409988, next0 := 139624317216, footprint := 10, threats := ⟨786624, 532612, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645147, opp0 := 69795409988, next0 := 139624317216, footprint := 117, threats := ⟨209429999619, 7722843, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p10_ent_1102 : DagTree :=
  DagTree.entry 1867933 68721668162 138533798176 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645149, opp0 := 69795409986, next0 := 139624317216, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645149, opp0 := 69795409986, next0 := 139624317216, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1103 : DagTree := DagTree.split p10_ent_1101 138535666107 p10_ent_1102

private noncomputable def p10_sub_1104 : DagTree := DagTree.split p10_sub_1100 138535666103 p10_sub_1103

private noncomputable def p10_ent_1105 : DagTree :=
  DagTree.entry 1868439 68721668424 138533798944 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645655, opp0 := 69795410248, next0 := 139624317984, footprint := 10, threats := ⟨786624, 532608, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645655, opp0 := 69795410248, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 7722847, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_1106 : DagTree :=
  DagTree.entry 1868443 68721668420 138533798944 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645659, opp0 := 69795410244, next0 := 139624317984, footprint := 10, threats := ⟨786624, 532612, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645659, opp0 := 69795410244, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 7722843, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1107 : DagTree := DagTree.split p10_ent_1105 138535667383 p10_ent_1106

private noncomputable def p10_ent_1108 : DagTree :=
  DagTree.entry 1868445 68721668418 138533798944 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645661, opp0 := 69795410242, next0 := 139624317984, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645661, opp0 := 69795410242, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_1109 : DagTree :=
  DagTree.entry 1868573 68721668290 138533798944 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18645789, opp0 := 69795410114, next0 := 139624317984, footprint := 10, threats := ⟨786624, 532610, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 18645789, opp0 := 69795410114, next0 := 139624317984, footprint := 117, threats := ⟨209429999619, 7722845, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_ent_1110 : DagTree :=
  DagTree.entry 1868685 68721668178 138533798944 [(1, .toTable 3)]

private noncomputable def p10_sub_1111 : DagTree := DagTree.split p10_ent_1109 138535667517 p10_ent_1110

private noncomputable def p10_sub_1112 : DagTree := DagTree.split p10_ent_1108 138535667389 p10_sub_1111

private noncomputable def p10_sub_1113 : DagTree := DagTree.split p10_sub_1107 138535667387 p10_sub_1112

private noncomputable def p10_sub_1114 : DagTree := DagTree.split p10_sub_1104 138535666109 p10_sub_1113

noncomputable def p10_chunk_1115 : DagTree := p10_sub_1114

noncomputable def p10_node_1116 : DagTree := DagTree.split p10_chunk_1097 138535653647 p10_chunk_1115

noncomputable def p10_node_1117 : DagTree := DagTree.split p10_node_1079 138535649359 p10_node_1116

private noncomputable def p10_ent_1118 : DagTree :=
  DagTree.entry 1868693 68721668170 138533798944 [(1, .toTable 3)]

private noncomputable def p10_ent_1119 : DagTree :=
  DagTree.entry 2891776 68720529408 138533683265 [(0, .toMirror 5), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p10_sub_1120 : DagTree := DagTree.split p10_ent_1118 138535667637 p10_ent_1119

private noncomputable def p10_ent_1121 : DagTree :=
  DagTree.entry 2924544 68720545792 138533732417 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p10_ent_1122 : DagTree :=
  DagTree.entry 811086 68726820993 138537894160 []

private noncomputable def p10_sub_1123 : DagTree := DagTree.split p10_ent_1121 138536656961 p10_ent_1122

private noncomputable def p10_sub_1124 : DagTree := DagTree.split p10_sub_1120 138536575041 p10_sub_1123

private noncomputable def p10_ent_1125 : DagTree :=
  DagTree.entry 811334 68726820993 138537894408 [(0, .toTable 1)]

private noncomputable def p10_ent_1126 : DagTree :=
  DagTree.entry 811846 68726821001 138537894928 []

private noncomputable def p10_sub_1127 : DagTree := DagTree.split p10_ent_1125 138538705742 p10_ent_1126

private noncomputable def p10_ent_1128 : DagTree :=
  DagTree.entry 843862 68726821001 138537926944 [(2, .toTable 6)]

private noncomputable def p10_ent_1129 : DagTree :=
  DagTree.entry 1835267 68725768384 138537865732 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 50))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p10_ent_1130 : DagTree :=
  DagTree.entry 1835277 68725768386 138537865744 [(0, .toTable 1), (1, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577101, opp0 := 68742545602, next0 := 139628384784, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1075577101, opp0 := 68742545602, next0 := 139628384784, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612493, opp0 := 69799510210, next0 := 139628384784, footprint := 5, threats := ⟨12291, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 18612493, opp0 := 69799510210, next0 := 139628384784, footprint := 122, threats := ⟨209430773952, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_sub_1131 : DagTree := DagTree.split p10_ent_1129 138539700999 p10_ent_1130

private noncomputable def p10_sub_1132 : DagTree := DagTree.split p10_ent_1128 138538770806 p10_sub_1131

private noncomputable def p10_sub_1133 : DagTree := DagTree.split p10_sub_1127 138538706774 p10_sub_1132

private noncomputable def p10_sub_1134 : DagTree := DagTree.split p10_sub_1124 138538705246 p10_sub_1133

noncomputable def p10_chunk_1135 : DagTree := p10_sub_1134

private noncomputable def p10_ent_1136 : DagTree :=
  DagTree.entry 1835278 68725768385 138537865744 [(0, .toTable 2)]

private noncomputable def p10_ent_1137 : DagTree :=
  DagTree.entry 1835271 68725768896 138537866248 [(0, .toTable 0)]

private noncomputable def p10_sub_1138 : DagTree := DagTree.split p10_ent_1136 138539701022 p10_ent_1137

private noncomputable def p10_ent_1139 : DagTree :=
  DagTree.entry 1835287 68725768904 138537866272 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577111, opp0 := 68742546120, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577111, opp0 := 68742546120, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612503, opp0 := 69799510728, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_1140 : DagTree :=
  DagTree.entry 1835293 68725768898 138537866272 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577117, opp0 := 68742546114, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577117, opp0 := 68742546114, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612509, opp0 := 69799510722, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1141 : DagTree := DagTree.split p10_ent_1139 138539701559 p10_ent_1140

private noncomputable def p10_sub_1142 : DagTree := DagTree.split p10_sub_1138 138539701519 p10_sub_1141

private noncomputable def p10_ent_1143 : DagTree :=
  DagTree.entry 1835782 68725768385 138537866248 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68742545601, next0 := 139628385288, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577606, opp0 := 68742545601, next0 := 139628385288, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18612998, opp0 := 69799510209, next0 := 139628385288, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_1144 : DagTree :=
  DagTree.entry 1835789 68725768402 138537866272 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577613, opp0 := 68742545618, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33296, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577613, opp0 := 68742545618, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222159, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613005, opp0 := 69799510226, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33296, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613005, opp0 := 69799510226, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222159, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1145 : DagTree := DagTree.split p10_ent_1143 138539702030 p10_ent_1144

private noncomputable def p10_ent_1146 : DagTree :=
  DagTree.entry 1835797 68725768394 138537866272 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577621, opp0 := 68742545610, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577621, opp0 := 68742545610, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613013, opp0 := 69799510218, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613013, opp0 := 69799510218, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_1147 : DagTree :=
  DagTree.entry 1835798 68725768393 138537866272 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68742545609, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577622, opp0 := 68742545609, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613014, opp0 := 69799510217, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p10_ent_1148 : DagTree :=
  DagTree.entry 1835802 68725768389 138537866272 [(1, .toTable 2), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577626, opp0 := 68742545605, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1075577626, opp0 := 68742545605, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 18613018, opp0 := 69799510213, next0 := 139628385312, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p10_sub_1149 : DagTree := DagTree.split p10_ent_1147 138539702070 p10_ent_1148

private noncomputable def p10_sub_1150 : DagTree := DagTree.split p10_ent_1146 138539702069 p10_sub_1149

private noncomputable def p10_sub_1151 : DagTree := DagTree.split p10_sub_1145 138539702061 p10_sub_1150

private noncomputable def p10_sub_1152 : DagTree := DagTree.split p10_sub_1142 138539701565 p10_sub_1151

noncomputable def p10_chunk_1153 : DagTree := p10_sub_1152

noncomputable def p10_node_1154 : DagTree := DagTree.split p10_chunk_1135 138539701021 p10_chunk_1153

private noncomputable def p10_ent_1155 : DagTree :=
  DagTree.entry 1835914 68725768277 138537866272 [(1, .toTable 2)]

private noncomputable def p10_ent_1156 : DagTree :=
  DagTree.entry 1835790 68725769409 138537867280 [(0, .toTable 2)]

private noncomputable def p10_sub_1157 : DagTree := DagTree.split p10_ent_1155 138539702186 p10_ent_1156

private noncomputable def p10_ent_1158 : DagTree :=
  DagTree.entry 1835022 68725772289 138537869392 [(0, .toTable 1)]

private noncomputable def p10_ent_1159 : DagTree :=
  DagTree.entry 1835015 68725772352 138537869448 [(0, .toTable 0)]

private noncomputable def p10_sub_1160 : DagTree := DagTree.split p10_ent_1158 138539704414 p10_ent_1159

private noncomputable def p10_sub_1161 : DagTree := DagTree.split p10_sub_1157 138539703070 p10_sub_1160

private noncomputable def p10_ent_1162 : DagTree :=
  DagTree.entry 1835031 68725772360 138537869472 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851415, opp0 := 68725780552, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879741975, opp0 := 206164725832, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879741975, opp0 := 206164725832, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1163 : DagTree :=
  DagTree.entry 1835037 68725772354 138537869472 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851421, opp0 := 68725780546, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879741981, opp0 := 206164725826, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879741981, opp0 := 206164725826, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_1164 : DagTree := DagTree.split p10_ent_1162 138539704503 p10_ent_1163

private noncomputable def p10_ent_1165 : DagTree :=
  DagTree.entry 1835086 68725772305 138537869472 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851470, opp0 := 68725780497, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851470, opp0 := 68725780497, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742030, opp0 := 206164725777, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742030, opp0 := 206164725777, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1166 : DagTree :=
  DagTree.entry 1835094 68725772297 138537869472 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851478, opp0 := 68725780489, next0 := 138537894048, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742038, opp0 := 206164725769, next0 := 550854729888, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742038, opp0 := 206164725769, next0 := 550854729888, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1167 : DagTree :=
  DagTree.entry 1835098 68725772293 138537869472 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toTable 1)]

private noncomputable def p10_sub_1168 : DagTree := DagTree.split p10_ent_1166 138539704566 p10_ent_1167

private noncomputable def p10_sub_1169 : DagTree := DagTree.split p10_ent_1165 138539704558 p10_sub_1168

private noncomputable def p10_sub_1170 : DagTree := DagTree.split p10_sub_1164 138539704509 p10_sub_1169

private noncomputable def p10_sub_1171 : DagTree := DagTree.split p10_sub_1161 138539704463 p10_sub_1170

noncomputable def p10_chunk_1172 : DagTree := p10_sub_1171

private noncomputable def p10_ent_1173 : DagTree :=
  DagTree.entry 1835287 68725772488 138537869856 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742231, opp0 := 206164725960, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1174 : DagTree :=
  DagTree.entry 1835293 68725772482 138537869856 []

private noncomputable def p10_sub_1175 : DagTree := DagTree.split p10_ent_1173 138539705143 p10_ent_1174

private noncomputable def p10_ent_1176 : DagTree :=
  DagTree.entry 1835342 68725772433 138537869856 []

private noncomputable def p10_ent_1177 : DagTree :=
  DagTree.entry 1835350 68725772425 138537869856 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 206164725897, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742294, opp0 := 206164725897, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_sub_1178 : DagTree := DagTree.split p10_ent_1176 138539705198 p10_ent_1177

private noncomputable def p10_sub_1179 : DagTree := DagTree.split p10_sub_1175 138539705149 p10_sub_1178

private noncomputable def p10_ent_1180 : DagTree :=
  DagTree.entry 1835354 68725772421 138537869856 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851738, opp0 := 68725780613, next0 := 138537894432, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1851738, opp0 := 68725780613, next0 := 138537894432, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1181 : DagTree :=
  DagTree.entry 1835405 68725772370 138537869856 []

private noncomputable def p10_sub_1182 : DagTree := DagTree.split p10_ent_1180 138539705210 p10_ent_1181

private noncomputable def p10_ent_1183 : DagTree :=
  DagTree.entry 1835413 68725772362 138537869856 [(1, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274879742357, opp0 := 206164725834, next0 := 550854730272, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 274879742357, opp0 := 206164725834, next0 := 550854730272, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p10_ent_1184 : DagTree :=
  DagTree.entry 1835779 68725772480 138537870340 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1075577603, opp0 := 68742549696, next0 := 139628389380, footprint := 3, threats := ⟨195, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1075577603, opp0 := 68742549696, next0 := 139628389380, footprint := 124, threats := ⟨209430786048, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612995, opp0 := 69799514304, next0 := 139628389380, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 18612995, opp0 := 69799514304, next0 := 139628389380, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p10_ent_1185 : DagTree :=
  DagTree.entry 1835787 68725772484 138537870352 [(2, .toTable 2)]

private noncomputable def p10_sub_1186 : DagTree := DagTree.split p10_ent_1184 138539706119 p10_ent_1185

private noncomputable def p10_sub_1187 : DagTree := DagTree.split p10_ent_1183 138539705269 p10_sub_1186

private noncomputable def p10_sub_1188 : DagTree := DagTree.split p10_sub_1182 138539705261 p10_sub_1187

private noncomputable def p10_sub_1189 : DagTree := DagTree.split p10_sub_1179 138539705206 p10_sub_1188

noncomputable def p10_chunk_1190 : DagTree := p10_sub_1189

noncomputable def p10_node_1191 : DagTree := DagTree.split p10_chunk_1172 138539704570 p10_chunk_1190

noncomputable def p10_node_1192 : DagTree := DagTree.split p10_node_1154 138539702074 p10_node_1191

noncomputable def p10_node_1193 : DagTree := DagTree.split p10_node_1117 138535667629 p10_node_1192

noncomputable def p10_node_1194 : DagTree := DagTree.split p10_node_1044 138535611187 p10_node_1193

noncomputable def p10_node_1195 : DagTree := DagTree.split p10_node_895 138535551891 p10_node_1194

noncomputable def p10_node_1196 : DagTree := DagTree.split p10_node_596 129094369579 p10_node_1195

noncomputable def part_10 : DagTree := p10_node_1196

end LeanC4PL.Exports.B7x5Draw1
