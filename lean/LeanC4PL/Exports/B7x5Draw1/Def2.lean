import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p2_ent_0 : DagTree :=
  DagTree.entry 68993099 190853140 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337428555, opp0 := 190918676, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337428555, opp0 := 190918676, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058635, opp0 := 459288596, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058635, opp0 := 459288596, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058635, opp0 := 1264594964, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69058635, opp0 := 1264594964, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058635, opp0 := 68910329876, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69058635, opp0 := 68910329876, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1 : DagTree :=
  DagTree.entry 68993102 190853137 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337428558, opp0 := 190918673, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337428558, opp0 := 190918673, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058638, opp0 := 459288593, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058638, opp0 := 459288593, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058638, opp0 := 1264594961, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69058638, opp0 := 1264594961, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058638, opp0 := 68910329873, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69058638, opp0 := 68910329873, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_2 : DagTree := DagTree.split p2_ent_0 70139101419 p2_ent_1

private noncomputable def p2_ent_3 : DagTree :=
  DagTree.entry 68997259 190849364 70070108704 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337432715, opp0 := 190914900, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337432715, opp0 := 190914900, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062795, opp0 := 459284820, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062795, opp0 := 459284820, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062795, opp0 := 1264591188, next0 := 71143916064, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69062795, opp0 := 1264591188, next0 := 71143916064, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062795, opp0 := 68910326100, next0 := 138789650976, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062795, opp0 := 68910326100, next0 := 138789650976, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_4 : DagTree :=
  DagTree.entry 68997262 190849361 70070108704 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337432718, opp0 := 190914897, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337432718, opp0 := 190914897, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062798, opp0 := 459284817, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062798, opp0 := 459284817, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062798, opp0 := 1264591185, next0 := 71143916064, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69062798, opp0 := 1264591185, next0 := 71143916064, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062798, opp0 := 68910326097, next0 := 138789650976, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062798, opp0 := 68910326097, next0 := 138789650976, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_5 : DagTree := DagTree.split p2_ent_3 70139105963 p2_ent_4

private noncomputable def p2_sub_6 : DagTree := DagTree.split p2_sub_2 70139101422 p2_sub_5

private noncomputable def p2_ent_7 : DagTree :=
  DagTree.entry 68998283 190849876 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337433739, opp0 := 190915412, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337433739, opp0 := 190915412, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063819, opp0 := 459285332, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063819, opp0 := 459285332, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063819, opp0 := 1264591700, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69063819, opp0 := 1264591700, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063819, opp0 := 68910326612, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063819, opp0 := 68910326612, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_8 : DagTree :=
  DagTree.entry 68998286 190849873 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337433742, opp0 := 190915409, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337433742, opp0 := 190915409, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 459285329, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 459285329, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 1264591697, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 1264591697, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 68910326609, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 68910326609, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_9 : DagTree := DagTree.split p2_ent_7 70139108523 p2_ent_8

private noncomputable def p2_ent_10 : DagTree :=
  DagTree.entry 68998294 190849865 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337433750, opp0 := 190915401, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337433750, opp0 := 190915401, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063830, opp0 := 459285321, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063830, opp0 := 459285321, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063830, opp0 := 1264591689, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69063830, opp0 := 1264591689, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063830, opp0 := 68910326601, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063830, opp0 := 68910326601, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_11 : DagTree :=
  DagTree.entry 68998298 190849861 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337433754, opp0 := 190915397, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337433754, opp0 := 190915397, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 459285317, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 459285317, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 1264591685, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 1264591685, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 68910326597, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 68910326597, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_12 : DagTree := DagTree.split p2_ent_10 70139108534 p2_ent_11

private noncomputable def p2_sub_13 : DagTree := DagTree.split p2_sub_9 70139108526 p2_sub_12

private noncomputable def p2_sub_14 : DagTree := DagTree.split p2_sub_6 70139105966 p2_sub_13

noncomputable def p2_chunk_15 : DagTree := p2_sub_14

private noncomputable def p2_ent_16 : DagTree :=
  DagTree.entry 68998346 190849813 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337433802, opp0 := 190915349, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337433802, opp0 := 190915349, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 459285269, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 459285269, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 1264591637, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 1264591637, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 68910326549, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 68910326549, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_17 : DagTree :=
  DagTree.entry 68993051 190918660 70070173792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337428507, opp0 := 190918724, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337428507, opp0 := 190918724, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 459354116, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 459354116, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 1264660484, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 1264660484, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 68910395396, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 68910395396, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_18 : DagTree := DagTree.split p2_ent_16 70139108586 p2_ent_17

private noncomputable def p2_ent_19 : DagTree :=
  DagTree.entry 101974017 151523328 70063759426 [(0, .toTable 2), (1, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (2, .toTable 5), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p2_ent_20 : DagTree :=
  DagTree.entry 101982209 151523330 70063767620 [(0, .toTable 2), (1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p2_sub_21 : DagTree := DagTree.split p2_ent_19 70165733443 p2_ent_20

private noncomputable def p2_sub_22 : DagTree := DagTree.split p2_sub_18 70139166843 p2_sub_21

private noncomputable def p2_ent_23 : DagTree :=
  DagTree.entry 101986312 151519239 70063767632 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p2_ent_24 : DagTree :=
  DagTree.entry 101986816 151519680 70063768577 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (2, .toTable 2), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p2_sub_25 : DagTree := DagTree.split p2_ent_23 70165753944 p2_ent_24

private noncomputable def p2_ent_26 : DagTree :=
  DagTree.entry 101998593 151523334 70063784008 [(0, .toTable 0), (1, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p2_ent_27 : DagTree :=
  DagTree.entry 101998609 151523342 70063784032 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 10))), (3, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998673, opp0 := 419958798, next0 := 70332219552, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101998673, opp0 := 419958798, next0 := 70332219552, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998673, opp0 := 1225265166, next0 := 71137525920, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 101998673, opp0 := 1225265166, next0 := 71137525920, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998673, opp0 := 68871000078, next0 := 138783260832, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101998673, opp0 := 68871000078, next0 := 138783260832, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_28 : DagTree :=
  DagTree.entry 102019584 151536064 70063817729 []

private noncomputable def p2_sub_29 : DagTree := DagTree.split p2_ent_27 70165782641 p2_ent_28

private noncomputable def p2_sub_30 : DagTree := DagTree.split p2_ent_26 70165782601 p2_sub_29

private noncomputable def p2_sub_31 : DagTree := DagTree.split p2_sub_25 70165755393 p2_sub_30

private noncomputable def p2_sub_32 : DagTree := DagTree.split p2_sub_22 70165749829 p2_sub_31

noncomputable def p2_chunk_33 : DagTree := p2_sub_32

noncomputable def p2_node_34 : DagTree := DagTree.split p2_chunk_15 70139108538 p2_chunk_33

private noncomputable def p2_ent_35 : DagTree :=
  DagTree.entry 101974080 153616384 70065852545 [(0, .toTable 0), (1, .toTable 0), (2, .toMirror 5), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 38))), (6, .toTable 2)]

private noncomputable def p2_ent_36 : DagTree :=
  DagTree.entry 101974082 153616385 70065852548 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p2_sub_37 : DagTree := DagTree.split p2_ent_35 70167826625 p2_ent_36

private noncomputable def p2_ent_38 : DagTree :=
  DagTree.entry 101974090 153616389 70065852560 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_39 : DagTree :=
  DagTree.entry 101974081 153616512 70065852674 [(2, .toTable 0)]

private noncomputable def p2_sub_40 : DagTree := DagTree.split p2_ent_38 70167826650 p2_ent_39

private noncomputable def p2_sub_41 : DagTree := DagTree.split p2_sub_37 70167826630 p2_sub_40

private noncomputable def p2_ent_42 : DagTree :=
  DagTree.entry 101974106 153616517 70065852704 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_43 : DagTree :=
  DagTree.entry 101974218 153616405 70065852704 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_sub_44 : DagTree := DagTree.split p2_ent_42 70167826810 p2_ent_43

private noncomputable def p2_ent_45 : DagTree :=
  DagTree.entry 101974338 153616513 70065852932 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_46 : DagTree :=
  DagTree.entry 101974400 153616448 70065852929 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p2_ent_47 : DagTree :=
  DagTree.entry 101974342 153617025 70065853448 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_48 : DagTree := DagTree.split p2_ent_46 70167827329 p2_ent_47

private noncomputable def p2_sub_49 : DagTree := DagTree.split p2_ent_45 70167827270 p2_sub_48

private noncomputable def p2_sub_50 : DagTree := DagTree.split p2_sub_44 70167826922 p2_sub_49

private noncomputable def p2_sub_51 : DagTree := DagTree.split p2_sub_41 70167826755 p2_sub_50

noncomputable def p2_chunk_52 : DagTree := p2_sub_51

private noncomputable def p2_ent_53 : DagTree :=
  DagTree.entry 101974358 153617033 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_54 : DagTree :=
  DagTree.entry 101974401 153616960 70065853442 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_55 : DagTree := DagTree.split p2_ent_53 70167827830 p2_ent_54

private noncomputable def p2_ent_56 : DagTree :=
  DagTree.entry 101974405 153616962 70065853448 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_57 : DagTree :=
  DagTree.entry 101974421 153616970 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_sub_58 : DagTree := DagTree.split p2_ent_56 70167827853 p2_ent_57

private noncomputable def p2_sub_59 : DagTree := DagTree.split p2_sub_55 70167827843 p2_sub_58

private noncomputable def p2_ent_60 : DagTree :=
  DagTree.entry 101974618 153616773 70065853472 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_61 : DagTree :=
  DagTree.entry 101974730 153616661 70065853472 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_62 : DagTree := DagTree.split p2_ent_60 70167828090 p2_ent_61

private noncomputable def p2_ent_63 : DagTree :=
  DagTree.entry 101974350 153618049 70065854480 [(0, .toTable 2)]

private noncomputable def p2_ent_64 : DagTree :=
  DagTree.entry 101974403 153617984 70065854468 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_65 : DagTree :=
  DagTree.entry 101974411 153617988 70065854480 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_66 : DagTree := DagTree.split p2_ent_64 70167828871 p2_ent_65

private noncomputable def p2_sub_67 : DagTree := DagTree.split p2_ent_63 70167828830 p2_sub_66

private noncomputable def p2_sub_68 : DagTree := DagTree.split p2_sub_62 70167828202 p2_sub_67

private noncomputable def p2_sub_69 : DagTree := DagTree.split p2_sub_59 70167827893 p2_sub_68

noncomputable def p2_chunk_70 : DagTree := p2_sub_69

noncomputable def p2_node_71 : DagTree := DagTree.split p2_chunk_52 70167827790 p2_chunk_70

noncomputable def p2_node_72 : DagTree := DagTree.split p2_node_34 70165837313 p2_node_71

private noncomputable def p2_ent_73 : DagTree :=
  DagTree.entry 101974413 153617986 70065854480 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_74 : DagTree :=
  DagTree.entry 101974019 153620480 70065856580 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_75 : DagTree := DagTree.split p2_ent_73 70167828893 p2_ent_74

private noncomputable def p2_ent_76 : DagTree :=
  DagTree.entry 101974027 153620484 70065856592 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_77 : DagTree :=
  DagTree.entry 101974083 153620608 70065856772 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_78 : DagTree := DagTree.split p2_ent_76 70167830619 p2_ent_77

private noncomputable def p2_sub_79 : DagTree := DagTree.split p2_sub_75 70167830599 p2_sub_78

private noncomputable def p2_ent_80 : DagTree :=
  DagTree.entry 101974339 153620612 70065857032 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370409795, opp0 := 157814916, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370409795, opp0 := 157814916, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106168643, opp0 := 422056068, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106168643, opp0 := 422056068, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_81 : DagTree :=
  DagTree.entry 101974595 153620864 70065857540 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 0), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_82 : DagTree := DagTree.split p2_ent_80 70167831371 p2_ent_81

private noncomputable def p2_ent_83 : DagTree :=
  DagTree.entry 101978114 153616385 70065856580 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_84 : DagTree :=
  DagTree.entry 101978122 153616389 70065856592 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_85 : DagTree := DagTree.split p2_ent_83 70167834694 p2_ent_84

private noncomputable def p2_sub_86 : DagTree := DagTree.split p2_sub_82 70167832135 p2_sub_85

private noncomputable def p2_sub_87 : DagTree := DagTree.split p2_sub_79 70167830855 p2_sub_86

noncomputable def p2_chunk_88 : DagTree := p2_sub_87

private noncomputable def p2_ent_89 : DagTree :=
  DagTree.entry 101978240 153616448 70065856769 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_90 : DagTree :=
  DagTree.entry 101978434 153616517 70065857032 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413890, opp0 := 157810821, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413890, opp0 := 157810821, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106172738, opp0 := 422051973, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106172738, opp0 := 422051973, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_91 : DagTree := DagTree.split p2_ent_89 70167835009 p2_ent_90

private noncomputable def p2_ent_92 : DagTree :=
  DagTree.entry 101978496 153616449 70065857026 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413952, opp0 := 157810753, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413952, opp0 := 157810753, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106172800, opp0 := 422051905, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106172800, opp0 := 422051905, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_93 : DagTree :=
  DagTree.entry 101978752 153616704 70065857537 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_94 : DagTree := DagTree.split p2_ent_92 70167835522 p2_ent_93

private noncomputable def p2_sub_95 : DagTree := DagTree.split p2_sub_91 70167835466 p2_sub_94

private noncomputable def p2_ent_96 : DagTree :=
  DagTree.entry 101978446 153618065 70065858592 []

private noncomputable def p2_ent_97 : DagTree :=
  DagTree.entry 101978454 153618057 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413910, opp0 := 157812361, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413910, opp0 := 157812361, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106172758, opp0 := 422053513, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106172758, opp0 := 422053513, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_98 : DagTree := DagTree.split p2_ent_96 70167837038 p2_ent_97

private noncomputable def p2_ent_99 : DagTree :=
  DagTree.entry 101978507 153618004 70065858592 []

private noncomputable def p2_ent_100 : DagTree :=
  DagTree.entry 101978509 153618002 70065858592 []

private noncomputable def p2_ent_101 : DagTree :=
  DagTree.entry 101978517 153617994 70065858592 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413973, opp0 := 157812298, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413973, opp0 := 157812298, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106172821, opp0 := 422053450, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106172821, opp0 := 422053450, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_102 : DagTree := DagTree.split p2_ent_100 70167837101 p2_ent_101

private noncomputable def p2_sub_103 : DagTree := DagTree.split p2_ent_99 70167837099 p2_sub_102

private noncomputable def p2_sub_104 : DagTree := DagTree.split p2_sub_98 70167837046 p2_sub_103

private noncomputable def p2_sub_105 : DagTree := DagTree.split p2_sub_95 70167836289 p2_sub_104

noncomputable def p2_chunk_106 : DagTree := p2_sub_105

noncomputable def p2_node_107 : DagTree := DagTree.split p2_chunk_88 70167834714 p2_chunk_106

private noncomputable def p2_ent_108 : DagTree :=
  DagTree.entry 101978714 153617797 70065858592 [(2, .toTable 2), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_109 : DagTree :=
  DagTree.entry 101974599 153629056 70065865736 [(0, .toTable 2)]

private noncomputable def p2_sub_110 : DagTree := DagTree.split p2_ent_108 70167837306 p2_ent_109

private noncomputable def p2_ent_111 : DagTree :=
  DagTree.entry 101978496 153624640 70065865217 [(2, .toTable 1)]

private noncomputable def p2_ent_112 : DagTree :=
  DagTree.entry 101979008 153641024 70065882113 [(1, .toTable 2)]

private noncomputable def p2_sub_113 : DagTree := DagTree.split p2_ent_111 70167843713 p2_ent_112

private noncomputable def p2_sub_114 : DagTree := DagTree.split p2_sub_110 70167840335 p2_sub_113

private noncomputable def p2_ent_115 : DagTree :=
  DagTree.entry 101990403 153628672 70065881156 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_116 : DagTree :=
  DagTree.entry 101990411 153628676 70065881168 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_117 : DagTree := DagTree.split p2_ent_115 70167871559 p2_ent_116

private noncomputable def p2_ent_118 : DagTree :=
  DagTree.entry 101990467 153628800 70065881348 [(1, .toTable 2)]

private noncomputable def p2_ent_119 : DagTree :=
  DagTree.entry 101990983 153629064 70065882128 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_120 : DagTree :=
  DagTree.entry 101994498 153624577 70065881156 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_121 : DagTree := DagTree.split p2_ent_119 70167873111 p2_ent_120

private noncomputable def p2_sub_122 : DagTree := DagTree.split p2_ent_118 70167871815 p2_sub_121

private noncomputable def p2_sub_123 : DagTree := DagTree.split p2_sub_117 70167871579 p2_sub_122

private noncomputable def p2_sub_124 : DagTree := DagTree.split p2_sub_114 70167861121 p2_sub_123

noncomputable def p2_chunk_125 : DagTree := p2_sub_124

private noncomputable def p2_ent_126 : DagTree :=
  DagTree.entry 101994506 153624581 70065881168 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_127 : DagTree :=
  DagTree.entry 101994499 153624644 70065881224 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370429955, opp0 := 157818948, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370429955, opp0 := 157818948, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106188803, opp0 := 422060100, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106188803, opp0 := 422060100, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106188803, opp0 := 68873101380, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106188803, opp0 := 68873101380, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_128 : DagTree := DagTree.split p2_ent_126 70167875674 p2_ent_127

private noncomputable def p2_ent_129 : DagTree :=
  DagTree.entry 101994499 153624768 70065881348 [(1, .toTable 1)]

private noncomputable def p2_ent_130 : DagTree :=
  DagTree.entry 101995011 153625024 70065882116 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_131 : DagTree := DagTree.split p2_ent_129 70167875847 p2_ent_130

private noncomputable def p2_sub_132 : DagTree := DagTree.split p2_sub_128 70167875723 p2_sub_131

private noncomputable def p2_ent_133 : DagTree :=
  DagTree.entry 101995098 153625989 70065883168 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370430554, opp0 := 157820293, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370430554, opp0 := 157820293, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189402, opp0 := 422061445, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106189402, opp0 := 422061445, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189402, opp0 := 1227367813, next0 := 71143819296, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 106189402, opp0 := 1227367813, next0 := 71143819296, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189402, opp0 := 68873102725, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106189402, opp0 := 68873102725, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_134 : DagTree :=
  DagTree.entry 101998593 153620482 70065881156 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_135 : DagTree := DagTree.split p2_ent_133 70167878266 p2_ent_134

private noncomputable def p2_ent_136 : DagTree :=
  DagTree.entry 101998657 153620486 70065881224 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370434113, opp0 := 157814790, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370434113, opp0 := 157814790, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106192961, opp0 := 422055942, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106192961, opp0 := 422055942, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106192961, opp0 := 68873097222, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106192961, opp0 := 68873097222, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_137 : DagTree :=
  DagTree.entry 101998673 153620494 70065881248 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370434129, opp0 := 157814798, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370434129, opp0 := 157814798, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106192977, opp0 := 422055950, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106192977, opp0 := 422055950, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106192977, opp0 := 68873097230, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106192977, opp0 := 68873097230, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_138 : DagTree :=
  DagTree.entry 102002688 153616387 70065881156 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_139 : DagTree := DagTree.split p2_ent_137 70167879921 p2_ent_138

private noncomputable def p2_sub_140 : DagTree := DagTree.split p2_ent_136 70167879881 p2_sub_139

private noncomputable def p2_sub_141 : DagTree := DagTree.split p2_sub_135 70167879749 p2_sub_140

private noncomputable def p2_sub_142 : DagTree := DagTree.split p2_sub_132 70167877127 p2_sub_141

noncomputable def p2_chunk_143 : DagTree := p2_sub_142

noncomputable def p2_node_144 : DagTree := DagTree.split p2_chunk_125 70167875654 p2_chunk_143

noncomputable def p2_node_145 : DagTree := DagTree.split p2_node_107 70167837109 p2_node_144

noncomputable def p2_node_146 : DagTree := DagTree.split p2_node_72 70167828891 p2_node_145

private noncomputable def p2_ent_147 : DagTree :=
  DagTree.entry 102002696 153616391 70065881168 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_148 : DagTree :=
  DagTree.entry 102002688 153616576 70065881345 []

private noncomputable def p2_sub_149 : DagTree := DagTree.split p2_ent_147 70167883864 p2_ent_148

private noncomputable def p2_ent_150 : DagTree :=
  DagTree.entry 102003200 153616832 70065882113 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_151 : DagTree :=
  DagTree.entry 102011776 153642048 70065915905 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p2_sub_152 : DagTree := DagTree.split p2_ent_150 70167885313 p2_ent_151

private noncomputable def p2_sub_153 : DagTree := DagTree.split p2_sub_149 70167884033 p2_sub_152

private noncomputable def p2_ent_154 : DagTree :=
  DagTree.entry 102023235 153629056 70065914372 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p2_ent_155 : DagTree :=
  DagTree.entry 103547008 152043585 70065852674 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p2_sub_156 : DagTree := DagTree.split p2_ent_154 70167937607 p2_ent_155

private noncomputable def p2_ent_157 : DagTree :=
  DagTree.entry 104079361 151539714 70065881156 [(0, .toTable 0), (1, .toTable 0), (2, .toMirror 6), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p2_ent_158 : DagTree :=
  DagTree.entry 104079369 151539718 70065881168 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 3), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p2_sub_159 : DagTree := DagTree.split p2_ent_157 70169960517 p2_ent_158

private noncomputable def p2_sub_160 : DagTree := DagTree.split p2_sub_156 70169399682 p2_sub_159

private noncomputable def p2_sub_161 : DagTree := DagTree.split p2_sub_153 70167927681 p2_sub_160

noncomputable def p2_chunk_162 : DagTree := p2_sub_161

private noncomputable def p2_ent_163 : DagTree :=
  DagTree.entry 104079365 151539778 70065881224 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p2_ent_164 : DagTree :=
  DagTree.entry 104079381 151539786 70065881248 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_sub_165 : DagTree := DagTree.split p2_ent_163 70169960589 p2_ent_164

private noncomputable def p2_ent_166 : DagTree :=
  DagTree.entry 104079433 151539734 70065881248 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514889, opp0 := 155734038, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514889, opp0 := 155734038, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273737, opp0 := 419975190, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273737, opp0 := 419975190, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273737, opp0 := 68871016470, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273737, opp0 := 68871016470, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_167 : DagTree :=
  DagTree.entry 104079373 151539906 70065881360 [(1, .toTable 1)]

private noncomputable def p2_sub_168 : DagTree := DagTree.split p2_ent_166 70169960681 p2_ent_167

private noncomputable def p2_sub_169 : DagTree := DagTree.split p2_sub_165 70169960629 p2_sub_168

private noncomputable def p2_ent_170 : DagTree :=
  DagTree.entry 104079885 151540162 70065882128 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_171 : DagTree :=
  DagTree.entry 104083464 151535623 70065881168 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p2_sub_172 : DagTree := DagTree.split p2_ent_170 70169962013 p2_ent_171

private noncomputable def p2_ent_173 : DagTree :=
  DagTree.entry 104083528 151535639 70065881248 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372518984, opp0 := 155729943, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372518984, opp0 := 155729943, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277832, opp0 := 419971095, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108277832, opp0 := 419971095, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277832, opp0 := 68871012375, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108277832, opp0 := 68871012375, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_174 : DagTree :=
  DagTree.entry 104083968 151536064 70065882113 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_175 : DagTree :=
  DagTree.entry 104091656 151527431 70065881168 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_sub_176 : DagTree := DagTree.split p2_ent_174 70169966081 p2_ent_175

private noncomputable def p2_sub_177 : DagTree := DagTree.split p2_ent_173 70169964776 p2_sub_176

private noncomputable def p2_sub_178 : DagTree := DagTree.split p2_sub_172 70169964632 p2_sub_177

private noncomputable def p2_sub_179 : DagTree := DagTree.split p2_sub_169 70169960733 p2_sub_178

noncomputable def p2_chunk_180 : DagTree := p2_sub_179

noncomputable def p2_node_181 : DagTree := DagTree.split p2_chunk_162 70169960537 p2_chunk_180

private noncomputable def p2_ent_182 : DagTree :=
  DagTree.entry 104091776 151527491 70065881348 []

private noncomputable def p2_ent_183 : DagTree :=
  DagTree.entry 104091784 151527495 70065881360 []

private noncomputable def p2_sub_184 : DagTree := DagTree.split p2_ent_182 70169973124 p2_ent_183

private noncomputable def p2_ent_185 : DagTree :=
  DagTree.entry 104079373 151572546 70065914000 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p2_ent_186 : DagTree :=
  DagTree.entry 104112149 151539914 70065914144 [(5, .toTable 5)]

private noncomputable def p2_sub_187 : DagTree := DagTree.split p2_ent_185 70169993373 p2_ent_186

private noncomputable def p2_sub_188 : DagTree := DagTree.split p2_sub_184 70169973144 p2_sub_187

private noncomputable def p2_ent_189 : DagTree :=
  DagTree.entry 104124424 151527447 70065913952 [(5, .toTable 5)]

private noncomputable def p2_ent_190 : DagTree :=
  DagTree.entry 104149000 151568391 70065979472 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toTable 6), (4, .toTable 3), (6, .toTable 1)]

private noncomputable def p2_sub_191 : DagTree := DagTree.split p2_ent_189 70170038376 p2_ent_190

private noncomputable def p2_ent_192 : DagTree :=
  DagTree.entry 104149064 151568407 70065979552 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372584520, opp0 := 155762711, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372584520, opp0 := 155762711, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343368, opp0 := 420003863, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108343368, opp0 := 420003863, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_193 : DagTree :=
  DagTree.entry 104157184 151560195 70065979460 [(0, .toTable 0), (1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toTable 0), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p2_ent_194 : DagTree :=
  DagTree.entry 104157192 151560199 70065979472 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toTable 0), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p2_sub_195 : DagTree := DagTree.split p2_ent_193 70170136644 p2_ent_194

private noncomputable def p2_sub_196 : DagTree := DagTree.split p2_ent_192 70170128616 p2_sub_195

private noncomputable def p2_sub_197 : DagTree := DagTree.split p2_sub_191 70170128472 p2_sub_196

private noncomputable def p2_sub_198 : DagTree := DagTree.split p2_sub_188 70170026293 p2_sub_197

noncomputable def p2_chunk_199 : DagTree := p2_sub_198

private noncomputable def p2_ent_200 : DagTree :=
  DagTree.entry 104157312 151560259 70065979652 []

private noncomputable def p2_ent_201 : DagTree :=
  DagTree.entry 104157320 151560263 70065979664 []

private noncomputable def p2_sub_202 : DagTree := DagTree.split p2_ent_200 70170136964 p2_ent_201

private noncomputable def p2_ent_203 : DagTree :=
  DagTree.entry 101974362 157810821 70070047264 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978458, opp0 := 426246277, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978458, opp0 := 426246277, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 68877287557, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 68877287557, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_204 : DagTree :=
  DagTree.entry 101974474 157810709 70070047264 [(1, .toTable 1)]

private noncomputable def p2_sub_205 : DagTree := DagTree.split p2_ent_203 70172021626 p2_ent_204

private noncomputable def p2_sub_206 : DagTree := DagTree.split p2_sub_202 70170136984 p2_sub_205

private noncomputable def p2_ent_207 : DagTree :=
  DagTree.entry 101974350 157811329 70070047760 [(0, .toTable 1)]

private noncomputable def p2_ent_208 : DagTree :=
  DagTree.entry 101974403 157811264 70070047748 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_209 : DagTree := DagTree.split p2_ent_207 70172022110 p2_ent_208

private noncomputable def p2_ent_210 : DagTree :=
  DagTree.entry 101974411 157811268 70070047760 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_211 : DagTree :=
  DagTree.entry 101974413 157811266 70070047760 [(0, .toTable 1), (1, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_212 : DagTree :=
  DagTree.entry 101974407 157812288 70070048776 [(0, .toTable 0)]

private noncomputable def p2_sub_213 : DagTree := DagTree.split p2_ent_211 70172022173 p2_ent_212

private noncomputable def p2_sub_214 : DagTree := DagTree.split p2_ent_210 70172022171 p2_sub_213

private noncomputable def p2_sub_215 : DagTree := DagTree.split p2_sub_209 70172022151 p2_sub_214

private noncomputable def p2_sub_216 : DagTree := DagTree.split p2_sub_206 70172021738 p2_sub_215

noncomputable def p2_chunk_217 : DagTree := p2_sub_216

noncomputable def p2_node_218 : DagTree := DagTree.split p2_chunk_199 70170136664 p2_chunk_217

noncomputable def p2_node_219 : DagTree := DagTree.split p2_node_181 70169972824 p2_node_218

private noncomputable def p2_ent_220 : DagTree :=
  DagTree.entry 101974423 157812296 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370409879, opp0 := 157816392, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370409879, opp0 := 157816392, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566792, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688663, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_221 : DagTree :=
  DagTree.entry 101974427 157812292 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_222 : DagTree := DagTree.split p2_ent_220 70172023223 p2_ent_221

private noncomputable def p2_ent_223 : DagTree :=
  DagTree.entry 101974429 157812290 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_224 : DagTree :=
  DagTree.entry 101975374 157811345 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979470, opp0 := 426246801, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979470, opp0 := 426246801, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 68877288081, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 68877288081, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_225 : DagTree := DagTree.split p2_ent_223 70172023229 p2_ent_224

private noncomputable def p2_sub_226 : DagTree := DagTree.split p2_sub_222 70172023227 p2_sub_225

private noncomputable def p2_ent_227 : DagTree :=
  DagTree.entry 101975382 157811337 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370410838, opp0 := 157815433, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370410838, opp0 := 157815433, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979478, opp0 := 426246793, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979478, opp0 := 426246793, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 68877288073, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565896, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 68877288073, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689559, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_228 : DagTree :=
  DagTree.entry 101975386 157811333 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979482, opp0 := 426246789, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979482, opp0 := 426246789, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 68877288069, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 68877288069, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_229 : DagTree := DagTree.split p2_ent_227 70172024182 p2_ent_228

private noncomputable def p2_ent_230 : DagTree :=
  DagTree.entry 101975435 157811284 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979531, opp0 := 426246740, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979531, opp0 := 426246740, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 68877288020, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 68877288020, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_231 : DagTree :=
  DagTree.entry 101975437 157811282 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979533, opp0 := 426246738, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979533, opp0 := 426246738, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 68877288018, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 68877288018, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_232 : DagTree :=
  DagTree.entry 101975445 157811274 70070048800 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370410901, opp0 := 157815370, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370410901, opp0 := 157815370, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979541, opp0 := 426246730, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979541, opp0 := 426246730, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 68877288010, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565768, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 68877288010, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689687, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_233 : DagTree := DagTree.split p2_ent_231 70172024237 p2_ent_232

private noncomputable def p2_sub_234 : DagTree := DagTree.split p2_ent_230 70172024235 p2_sub_233

private noncomputable def p2_sub_235 : DagTree := DagTree.split p2_sub_229 70172024186 p2_sub_234

private noncomputable def p2_sub_236 : DagTree := DagTree.split p2_sub_226 70172024174 p2_sub_235

noncomputable def p2_chunk_237 : DagTree := p2_sub_236

private noncomputable def p2_ent_238 : DagTree :=
  DagTree.entry 101975498 157811221 70070048800 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979594, opp0 := 426246677, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979594, opp0 := 426246677, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 68877287957, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 68877287957, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_239 : DagTree :=
  DagTree.entry 101975642 157811077 70070048800 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p2_sub_240 : DagTree := DagTree.split p2_ent_238 70172024298 p2_ent_239

private noncomputable def p2_ent_241 : DagTree :=
  DagTree.entry 101975754 157810965 70070048800 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p2_ent_242 : DagTree :=
  DagTree.entry 101978176 157810688 70070050945 [(0, .toTable 0)]

private noncomputable def p2_sub_243 : DagTree := DagTree.split p2_ent_241 70172024554 p2_ent_242

private noncomputable def p2_sub_244 : DagTree := DagTree.split p2_sub_240 70172024442 p2_sub_243

private noncomputable def p2_ent_245 : DagTree :=
  DagTree.entry 101978178 157810689 70070050948 [(0, .toTable 0), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68877287425, next0 := 139863269508, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68877287425, next0 := 139863269508, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_246 : DagTree :=
  DagTree.entry 101978186 157810693 70070050960 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 2), (4, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720010, opp0 := 68877287429, next0 := 139863269520, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720010, opp0 := 68877287429, next0 := 139863269520, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_247 : DagTree := DagTree.split p2_ent_245 70172029126 p2_ent_246

private noncomputable def p2_ent_248 : DagTree :=
  DagTree.entry 101978434 157810817 70070051332 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413890, opp0 := 157810821, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413890, opp0 := 157810821, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978438, opp0 := 426246273, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978438, opp0 := 426246273, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720258, opp0 := 68877287553, next0 := 139863269892, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720258, opp0 := 68877287553, next0 := 139863269892, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_249 : DagTree :=
  DagTree.entry 101978496 157810752 70070051329 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370413952, opp0 := 157810753, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370413952, opp0 := 157810753, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978497, opp0 := 426246208, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978497, opp0 := 426246208, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720320, opp0 := 68877287488, next0 := 139863269889, footprint := 17, threats := ⟨50331651, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720320, opp0 := 68877287488, next0 := 139863269889, footprint := 110, threats := ⟨209380454592, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_250 : DagTree :=
  DagTree.entry 101979776 157811008 70070052865 [(0, .toTable 0), (2, .toTable 5), (4, .toTable 5), (5, .toTable 2), (6, .toTable 4)]

private noncomputable def p2_sub_251 : DagTree := DagTree.split p2_ent_249 70172029825 p2_ent_250

private noncomputable def p2_sub_252 : DagTree := DagTree.split p2_ent_248 70172029766 p2_sub_251

private noncomputable def p2_sub_253 : DagTree := DagTree.split p2_sub_247 70172029146 p2_sub_252

private noncomputable def p2_sub_254 : DagTree := DagTree.split p2_sub_244 70172029121 p2_sub_253

noncomputable def p2_chunk_255 : DagTree := p2_sub_254

noncomputable def p2_node_256 : DagTree := DagTree.split p2_chunk_237 70172024245 p2_chunk_255

private noncomputable def p2_ent_257 : DagTree :=
  DagTree.entry 101979778 157811009 70070052868 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175721602, opp0 := 68877287745, next0 := 139863271428, footprint := 17, threats := ⟨50331651, 532480, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175721602, opp0 := 68877287745, next0 := 139863271428, footprint := 110, threats := ⟨209380454592, 7722975, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_258 : DagTree :=
  DagTree.entry 101994562 157818881 70070075524 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370430018, opp0 := 157818885, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370430018, opp0 := 157818885, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 426254337, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 426254337, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 1231560705, next0 := 71143817352, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 1231560705, next0 := 71143817352, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68877295617, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68877295617, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_259 : DagTree := DagTree.split p2_ent_257 70172032646 p2_ent_258

private noncomputable def p2_ent_260 : DagTree :=
  DagTree.entry 101994570 157818885 70070075536 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370430026, opp0 := 157818901, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370430026, opp0 := 157818901, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994586, opp0 := 426254341, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101994586, opp0 := 426254341, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994586, opp0 := 1231560709, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 101994586, opp0 := 1231560709, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994586, opp0 := 68877295621, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101994586, opp0 := 68877295621, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_261 : DagTree :=
  DagTree.entry 101998657 157814786 70070075524 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370434113, opp0 := 157814790, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370434113, opp0 := 157814790, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998661, opp0 := 426250242, next0 := 70338510984, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101998661, opp0 := 426250242, next0 := 70338510984, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998661, opp0 := 1231556610, next0 := 71143817352, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 101998661, opp0 := 1231556610, next0 := 71143817352, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101998661, opp0 := 68877291522, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101998661, opp0 := 68877291522, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_262 : DagTree := DagTree.split p2_ent_260 70172070106 p2_ent_261

private noncomputable def p2_sub_263 : DagTree := DagTree.split p2_sub_259 70172070086 p2_sub_262

private noncomputable def p2_ent_264 : DagTree :=
  DagTree.entry 101996055 157852104 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370431511, opp0 := 157917640, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 370431511, opp0 := 157917640, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102061591, opp0 := 426287560, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 102061591, opp0 := 426287560, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102061591, opp0 := 1231593928, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 102061591, opp0 := 1231593928, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102061591, opp0 := 68877328840, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 102061591, opp0 := 68877328840, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_265 : DagTree :=
  DagTree.entry 104079365 155734018 70070075464 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_266 : DagTree := DagTree.split p2_ent_264 70172106295 p2_ent_265

private noncomputable def p2_ent_267 : DagTree :=
  DagTree.entry 104079385 155734022 70070075488 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514841, opp0 := 155734086, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514841, opp0 := 155734086, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 424169478, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 424169478, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 1229475846, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 1229475846, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 68875210758, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 68875210758, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_268 : DagTree :=
  DagTree.entry 104079373 155734082 70070075536 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514829, opp0 := 155734098, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514829, opp0 := 155734098, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1229475906, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1229475906, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_269 : DagTree :=
  DagTree.entry 104083480 155729927 70070075488 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372518936, opp0 := 155729991, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372518936, opp0 := 155729991, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 424165383, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 424165383, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 1229471751, next0 := 71143817376, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 1229471751, next0 := 71143817376, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 68875206663, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 68875206663, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_270 : DagTree := DagTree.split p2_ent_268 70174154909 p2_ent_269

private noncomputable def p2_sub_271 : DagTree := DagTree.split p2_ent_267 70174154873 p2_sub_270

private noncomputable def p2_sub_272 : DagTree := DagTree.split p2_sub_266 70174154829 p2_sub_271

private noncomputable def p2_sub_273 : DagTree := DagTree.split p2_sub_263 70172074181 p2_sub_272

noncomputable def p2_chunk_274 : DagTree := p2_sub_273

private noncomputable def p2_ent_275 : DagTree :=
  DagTree.entry 104091672 155721735 70070075488 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_ent_276 : DagTree :=
  DagTree.entry 104091780 155721795 70070075656 []

private noncomputable def p2_sub_277 : DagTree := DagTree.split p2_ent_275 70174167160 p2_ent_276

private noncomputable def p2_ent_278 : DagTree :=
  DagTree.entry 104091796 155721803 70070075680 []

private noncomputable def p2_ent_279 : DagTree :=
  DagTree.entry 104091800 155721799 70070075680 []

private noncomputable def p2_sub_280 : DagTree := DagTree.split p2_ent_278 70174167476 p2_ent_279

private noncomputable def p2_sub_281 : DagTree := DagTree.split p2_sub_277 70174167436 p2_sub_280

private noncomputable def p2_ent_282 : DagTree :=
  DagTree.entry 104079373 155766786 70070108240 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p2_ent_283 : DagTree :=
  DagTree.entry 104079437 155766802 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514893, opp0 := 155832338, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514893, opp0 := 155832338, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 424202258, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 424202258, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 1229508626, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 1229508626, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 68875243538, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 68875243538, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_284 : DagTree := DagTree.split p2_ent_282 70174187613 p2_ent_283

private noncomputable def p2_ent_285 : DagTree :=
  DagTree.entry 104079449 155766790 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514905, opp0 := 155832326, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514905, opp0 := 155832326, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 424202246, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 424202246, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 1229508614, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 1229508614, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 68875243526, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 68875243526, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_286 : DagTree :=
  DagTree.entry 104083544 155762695 70070108320 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372519000, opp0 := 155828231, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372519000, opp0 := 155828231, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 424198151, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 424198151, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 1229504519, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 1229504519, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_287 : DagTree :=
  DagTree.entry 104112133 155734026 70070108240 [(5, .toTable 5)]

private noncomputable def p2_sub_288 : DagTree := DagTree.split p2_ent_286 70174191864 p2_ent_287

private noncomputable def p2_sub_289 : DagTree := DagTree.split p2_ent_285 70174187769 p2_sub_288

private noncomputable def p2_sub_290 : DagTree := DagTree.split p2_sub_284 70174187757 p2_sub_289

private noncomputable def p2_sub_291 : DagTree := DagTree.split p2_sub_281 70174167480 p2_sub_290

noncomputable def p2_chunk_292 : DagTree := p2_sub_291

noncomputable def p2_node_293 : DagTree := DagTree.split p2_chunk_274 70174158968 p2_chunk_292

noncomputable def p2_node_294 : DagTree := DagTree.split p2_node_256 70172032641 p2_node_293

noncomputable def p2_node_295 : DagTree := DagTree.split p2_node_219 70172023183 p2_node_294

noncomputable def p2_node_296 : DagTree := DagTree.split p2_node_146 70167883844 p2_node_295

private noncomputable def p2_ent_297 : DagTree :=
  DagTree.entry 104112149 155734090 70070108320 [(5, .toTable 5)]

private noncomputable def p2_ent_298 : DagTree :=
  DagTree.entry 104116736 155730368 70070109185 []

private noncomputable def p2_sub_299 : DagTree := DagTree.split p2_ent_297 70174220469 p2_ent_298

private noncomputable def p2_ent_300 : DagTree :=
  DagTree.entry 104079389 155832322 70070173792 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372514845, opp0 := 155832386, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 372514845, opp0 := 155832386, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1229574146, next0 := 71143915680, footprint := 80, threats := ⟨206208761856, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1229574146, next0 := 71143915680, footprint := 47, threats := ⟨3222024387, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_301 : DagTree :=
  DagTree.entry 108273673 151572486 70070108240 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p2_sub_302 : DagTree := DagTree.split p2_ent_300 70174253181 p2_ent_301

private noncomputable def p2_sub_303 : DagTree := DagTree.split p2_sub_299 70174225921 p2_sub_302

private noncomputable def p2_ent_304 : DagTree :=
  DagTree.entry 108273685 151572554 70070108320 [(1, .toTable 2), (2, .toTable 6), (4, .toTable 1), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_ent_305 : DagTree :=
  DagTree.entry 108277768 151568391 70070108240 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p2_sub_306 : DagTree := DagTree.split p2_ent_304 70178382005 p2_ent_305

private noncomputable def p2_ent_307 : DagTree :=
  DagTree.entry 108339221 151572682 70070173984 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827815957, opp0 := 420008138, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827815957, opp0 := 420008138, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 376774677, opp0 := 68871049418, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 376774677, opp0 := 68871049418, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_308 : DagTree :=
  DagTree.entry 136052886 119537737 70065852704 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_309 : DagTree := DagTree.split p2_ent_307 70178513205 p2_ent_308

private noncomputable def p2_sub_310 : DagTree := DagTree.split p2_sub_306 70178386008 p2_sub_309

private noncomputable def p2_sub_311 : DagTree := DagTree.split p2_sub_303 70178381913 p2_sub_310

noncomputable def p2_chunk_312 : DagTree := p2_sub_311

private noncomputable def p2_ent_313 : DagTree :=
  DagTree.entry 136052890 119537733 70065852704 [(1, .toTable 2), (3, .toTable 6), (4, .toTable 2), (5, .toTable 6), (6, .toTable 1)]

private noncomputable def p2_ent_314 : DagTree :=
  DagTree.entry 136053510 119537857 70065853448 [(0, .toTable 6), (1, .toTable 0), (2, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_315 : DagTree := DagTree.split p2_ent_313 70201905594 p2_ent_314

private noncomputable def p2_ent_316 : DagTree :=
  DagTree.entry 136053530 119537861 70065853472 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_317 : DagTree :=
  DagTree.entry 136053518 119538881 70065854480 [(0, .toTable 2)]

private noncomputable def p2_sub_318 : DagTree := DagTree.split p2_ent_316 70201907002 p2_ent_317

private noncomputable def p2_sub_319 : DagTree := DagTree.split p2_sub_315 70201906958 p2_sub_318

private noncomputable def p2_ent_320 : DagTree :=
  DagTree.entry 136056982 119537993 70065857056 [(2, .toTable 1)]

private noncomputable def p2_ent_321 : DagTree :=
  DagTree.entry 136056986 119537989 70065857056 [(2, .toTable 2)]

private noncomputable def p2_sub_322 : DagTree := DagTree.split p2_ent_320 70201914038 p2_ent_321

private noncomputable def p2_ent_323 : DagTree :=
  DagTree.entry 136057614 119538897 70065858592 []

private noncomputable def p2_ent_324 : DagTree :=
  DagTree.entry 136057626 119538885 70065858592 []

private noncomputable def p2_ent_325 : DagTree :=
  DagTree.entry 136057494 119546185 70065865760 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_326 : DagTree := DagTree.split p2_ent_324 70201916218 p2_ent_325

private noncomputable def p2_sub_327 : DagTree := DagTree.split p2_ent_323 70201916206 p2_sub_326

private noncomputable def p2_sub_328 : DagTree := DagTree.split p2_sub_322 70201914042 p2_sub_327

private noncomputable def p2_sub_329 : DagTree := DagTree.split p2_sub_319 70201907998 p2_sub_328

noncomputable def p2_chunk_330 : DagTree := p2_sub_329

noncomputable def p2_node_331 : DagTree := DagTree.split p2_chunk_312 70201905590 p2_chunk_330

private noncomputable def p2_ent_332 : DagTree :=
  DagTree.entry 136069147 119550020 70065881248 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 68))), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 123744324, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 123744324, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 387985476, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 536768, 266240, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 387985476, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 7718687, 532675, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 1193291844, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 2667200, 4160, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68855545883, opp0 := 1193291844, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 5588255, 794755, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p2_ent_333 : DagTree :=
  DagTree.entry 136073370 119546181 70065881632 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_334 : DagTree := DagTree.split p2_ent_332 70201950395 p2_ent_333

private noncomputable def p2_ent_335 : DagTree :=
  DagTree.entry 136134683 119582788 70065979552 [(1, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 123777092, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 123777092, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 388018244, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 536768, 266240, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 388018244, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 7718687, 532675, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 1193324612, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 2667200, 4160, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68855611419, opp0 := 1193324612, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 5588255, 794755, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p2_ent_336 : DagTree :=
  DagTree.entry 136053142 123732041 70070047264 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 392167497, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 65544, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 392167497, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1197473865, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1197473865, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p2_sub_337 : DagTree := DagTree.split p2_ent_335 70202114235 p2_ent_336

private noncomputable def p2_sub_338 : DagTree := DagTree.split p2_sub_334 70201955002 p2_sub_337

private noncomputable def p2_ent_339 : DagTree :=
  DagTree.entry 136053518 123732161 70070047760 [(0, .toTable 1)]

private noncomputable def p2_ent_340 : DagTree :=
  DagTree.entry 136054043 123732676 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530779, opp0 := 392168132, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855530779, opp0 := 392168132, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530779, opp0 := 1197474500, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2130432, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855530779, opp0 := 1197474500, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404489499, opp0 := 68843209412, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404489499, opp0 := 68843209412, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_341 : DagTree := DagTree.split p2_ent_339 70206101278 p2_ent_340

private noncomputable def p2_ent_342 : DagTree :=
  DagTree.entry 136054045 123732674 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530781, opp0 := 392168130, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855530781, opp0 := 392168130, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530781, opp0 := 1197474498, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2130432, 128, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855530781, opp0 := 1197474498, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404489501, opp0 := 68843209410, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404489501, opp0 := 68843209410, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_343 : DagTree :=
  DagTree.entry 136054166 123732553 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 392168009, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65544, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 392168009, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1197474377, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1197474377, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p2_ent_344 : DagTree :=
  DagTree.entry 136054542 123732177 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 392167633, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 392167633, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1197474001, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1197474001, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404489998, opp0 := 68843208913, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404489998, opp0 := 68843208913, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_345 : DagTree := DagTree.split p2_ent_343 70206102966 p2_ent_344

private noncomputable def p2_sub_346 : DagTree := DagTree.split p2_ent_342 70206102845 p2_sub_345

private noncomputable def p2_sub_347 : DagTree := DagTree.split p2_sub_341 70206102843 p2_sub_346

private noncomputable def p2_sub_348 : DagTree := DagTree.split p2_sub_338 70206100406 p2_sub_347

noncomputable def p2_chunk_349 : DagTree := p2_sub_348

private noncomputable def p2_ent_350 : DagTree :=
  DagTree.entry 136054554 123732165 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 392167621, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 392167621, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1197473989, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1197473989, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404490010, opp0 := 68843208901, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404490010, opp0 := 68843208901, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_351 : DagTree :=
  DagTree.entry 136054602 123732117 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531338, opp0 := 392167573, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855531338, opp0 := 392167573, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531338, opp0 := 1197473941, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68855531338, opp0 := 1197473941, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404490058, opp0 := 68843208853, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404490058, opp0 := 68843208853, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_352 : DagTree := DagTree.split p2_ent_350 70206103354 p2_ent_351

private noncomputable def p2_ent_353 : DagTree :=
  DagTree.entry 136069211 123777028 70070108320 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_ent_354 : DagTree :=
  DagTree.entry 136101971 123744268 70070108320 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p2_sub_355 : DagTree := DagTree.split p2_ent_353 70206177531 p2_ent_354

private noncomputable def p2_sub_356 : DagTree := DagTree.split p2_sub_352 70206103402 p2_sub_355

private noncomputable def p2_ent_357 : DagTree :=
  DagTree.entry 136101974 123744265 70070108320 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_358 : DagTree :=
  DagTree.entry 136101978 123744261 70070108320 [(1, .toTable 2), (2, .toTable 4), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_sub_359 : DagTree := DagTree.split p2_ent_357 70206210294 p2_ent_358

private noncomputable def p2_ent_360 : DagTree :=
  DagTree.entry 136102102 123809801 70070173984 []

private noncomputable def p2_ent_361 : DagTree :=
  DagTree.entry 136134747 123777156 70070173984 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 392212612, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 392212612, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 1197518980, next0 := 139863392544, footprint := 18, threats := ⟨50331840, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 1197518980, next0 := 139863392544, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404570203, opp0 := 68843253892, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404570203, opp0 := 68843253892, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_362 : DagTree :=
  DagTree.entry 136167507 123744396 70070173984 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 392179852, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 392179852, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 1197486220, next0 := 139863392544, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 1197486220, next0 := 139863392544, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404602963, opp0 := 68843221132, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404602963, opp0 := 68843221132, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_363 : DagTree := DagTree.split p2_ent_361 70206308731 p2_ent_362

private noncomputable def p2_sub_364 : DagTree := DagTree.split p2_ent_360 70206276086 p2_sub_363

private noncomputable def p2_sub_365 : DagTree := DagTree.split p2_sub_359 70206210298 p2_sub_364

private noncomputable def p2_sub_366 : DagTree := DagTree.split p2_sub_356 70206210291 p2_sub_365

noncomputable def p2_chunk_367 : DagTree := p2_sub_366

noncomputable def p2_node_368 : DagTree := DagTree.split p2_chunk_349 70206103342 p2_chunk_367

noncomputable def p2_node_369 : DagTree := DagTree.split p2_node_331 70201923254 p2_node_368

private noncomputable def p2_ent_370 : DagTree :=
  DagTree.entry 136167514 123744389 70070173984 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 392179845, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 392179845, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 1197486213, next0 := 139863392544, footprint := 18, threats := ⟨50331840, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 1197486213, next0 := 139863392544, footprint := 109, threats := ⟨209380454403, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404602970, opp0 := 68843221125, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404602970, opp0 := 68843221125, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_371 : DagTree :=
  DagTree.entry 140247297 119537856 70070047234 [(0, .toTable 6), (1, .toTable 6), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724033, opp0 := 119541952, next0 := 138789528066, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68859724033, opp0 := 119541952, next0 := 138789528066, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 6), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p2_sub_372 : DagTree := DagTree.split p2_ent_370 70206341498 p2_ent_371

private noncomputable def p2_ent_373 : DagTree :=
  DagTree.entry 140247322 119537861 70070047264 [(1, .toTable 1), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724058, opp0 := 387973317, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859724058, opp0 := 387973317, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859724058, opp0 := 1193279685, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859724058, opp0 := 1193279685, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408682778, opp0 := 68839014597, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408682778, opp0 := 68839014597, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_374 : DagTree :=
  DagTree.entry 140248346 119538373 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725082, opp0 := 387973829, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859725082, opp0 := 387973829, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725082, opp0 := 1193280197, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859725082, opp0 := 1193280197, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408683802, opp0 := 68839015109, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408683802, opp0 := 68839015109, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_375 : DagTree := DagTree.split p2_ent_373 70210294586 p2_ent_374

private noncomputable def p2_sub_376 : DagTree := DagTree.split p2_sub_372 70210294531 p2_sub_375

private noncomputable def p2_ent_377 : DagTree :=
  DagTree.entry 140248842 119537877 70070048800 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725578, opp0 := 387973333, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68859725578, opp0 := 387973333, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68859725578, opp0 := 1193279701, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68859725578, opp0 := 1193279701, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408684298, opp0 := 68839014613, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408684298, opp0 := 68839014613, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_378 : DagTree :=
  DagTree.entry 168583489 87069312 70065914882 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toTable 2), (2, .toTable 1), (3, .toTable 2), (4, .toTable 0), (6, .toTable 2)]

private noncomputable def p2_sub_379 : DagTree := DagTree.split p2_ent_377 70210297642 p2_ent_378

private noncomputable def p2_ent_380 : DagTree :=
  DagTree.entry 168584513 87134848 70065981442 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_ent_381 : DagTree :=
  DagTree.entry 168649025 87070336 70065981442 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_ent_382 : DagTree :=
  DagTree.entry 171188352 84414529 70065864962 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 5), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_383 : DagTree := DagTree.split p2_ent_381 70234630467 p2_ent_382

private noncomputable def p2_sub_384 : DagTree := DagTree.split p2_ent_380 70234565955 p2_sub_383

private noncomputable def p2_sub_385 : DagTree := DagTree.split p2_sub_379 70234498371 p2_sub_384

private noncomputable def p2_sub_386 : DagTree := DagTree.split p2_sub_376 70210297146 p2_sub_385

noncomputable def p2_chunk_387 : DagTree := p2_sub_386

private noncomputable def p2_ent_388 : DagTree :=
  DagTree.entry 171188356 84414531 70065864968 [(0, .toTable 2), (1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_389 : DagTree :=
  DagTree.entry 171188864 84414785 70065865730 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 2), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p2_sub_390 : DagTree := DagTree.split p2_ent_388 70237053324 p2_ent_389

private noncomputable def p2_ent_391 : DagTree :=
  DagTree.entry 171188868 84414787 70065865736 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p2_ent_392 : DagTree :=
  DagTree.entry 171204740 84414539 70065881360 []

private noncomputable def p2_sub_393 : DagTree := DagTree.split p2_ent_391 70237054604 p2_ent_392

private noncomputable def p2_sub_394 : DagTree := DagTree.split p2_sub_390 70237054594 p2_sub_393

private noncomputable def p2_ent_395 : DagTree :=
  DagTree.entry 171205248 84414787 70065882116 []

private noncomputable def p2_ent_396 : DagTree :=
  DagTree.entry 171205252 84414795 70065882128 []

private noncomputable def p2_sub_397 : DagTree := DagTree.split p2_ent_395 70237087364 p2_ent_396

private noncomputable def p2_ent_398 : DagTree :=
  DagTree.entry 171205248 84415809 70065883138 []

private noncomputable def p2_ent_399 : DagTree :=
  DagTree.entry 171205252 84415811 70065883144 []

private noncomputable def p2_ent_400 : DagTree :=
  DagTree.entry 171220992 84430912 70065913985 [(5, .toTable 1)]

private noncomputable def p2_sub_401 : DagTree := DagTree.split p2_ent_399 70237088396 p2_ent_400

private noncomputable def p2_sub_402 : DagTree := DagTree.split p2_ent_398 70237088386 p2_sub_401

private noncomputable def p2_sub_403 : DagTree := DagTree.split p2_sub_397 70237087380 p2_sub_402

private noncomputable def p2_sub_404 : DagTree := DagTree.split p2_sub_394 70237086100 p2_sub_403

noncomputable def p2_chunk_405 : DagTree := p2_sub_404

noncomputable def p2_node_406 : DagTree := DagTree.split p2_chunk_387 70237053314 p2_chunk_405

private noncomputable def p2_ent_407 : DagTree :=
  DagTree.entry 171225088 84426819 70065913988 [(5, .toMirror 5)]

private noncomputable def p2_ent_408 : DagTree :=
  DagTree.entry 168649025 91263616 70070174722 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_sub_409 : DagTree := DagTree.split p2_ent_407 70237139076 p2_ent_408

private noncomputable def p2_ent_410 : DagTree :=
  DagTree.entry 169087040 90701824 70070050945 []

private noncomputable def p2_ent_411 : DagTree :=
  DagTree.entry 171188612 88608835 70070059528 []

private noncomputable def p2_sub_412 : DagTree := DagTree.split p2_ent_410 70239137985 p2_ent_411

private noncomputable def p2_sub_413 : DagTree := DagTree.split p2_sub_409 70238823747 p2_sub_412

private noncomputable def p2_ent_414 : DagTree :=
  DagTree.entry 171188225 88625152 70070075458 [(1, .toTable 2)]

private noncomputable def p2_ent_415 : DagTree :=
  DagTree.entry 171205248 88609089 70070076418 []

private noncomputable def p2_sub_416 : DagTree := DagTree.split p2_ent_414 70241263683 p2_ent_415

private noncomputable def p2_ent_417 : DagTree :=
  DagTree.entry 171220993 88625216 70070108290 [(5, .toTable 1)]

private noncomputable def p2_ent_418 : DagTree :=
  DagTree.entry 172777793 87134848 70070174722 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_ent_419 : DagTree :=
  DagTree.entry 172843328 87069313 70070174722 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_sub_420 : DagTree := DagTree.split p2_ent_418 70242952515 p2_ent_419

private noncomputable def p2_sub_421 : DagTree := DagTree.split p2_ent_417 70241329283 p2_sub_420

private noncomputable def p2_sub_422 : DagTree := DagTree.split p2_sub_416 70241281666 p2_sub_421

private noncomputable def p2_sub_423 : DagTree := DagTree.split p2_sub_413 70241248140 p2_sub_422

noncomputable def p2_chunk_424 : DagTree := p2_sub_423

private noncomputable def p2_ent_425 : DagTree :=
  DagTree.entry 203182234 52470597 70065914912 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_ent_426 : DagTree :=
  DagTree.entry 203166350 56648017 70070076448 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471601806, opp0 := 56649041, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471601806, opp0 := 56649041, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167374, opp0 := 325083473, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203167374, opp0 := 325083473, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167374, opp0 := 1130389841, next0 := 71143819296, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203167374, opp0 := 1130389841, next0 := 71143819296, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167374, opp0 := 68776124753, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203167374, opp0 := 68776124753, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_427 : DagTree := DagTree.split p2_ent_425 70269097146 p2_ent_426

private noncomputable def p2_ent_428 : DagTree :=
  DagTree.entry 203166410 56647957 70070076448 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471601866, opp0 := 56648981, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471601866, opp0 := 56648981, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167434, opp0 := 325083413, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203167434, opp0 := 325083413, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167434, opp0 := 1130389781, next0 := 71143819296, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203167434, opp0 := 1130389781, next0 := 71143819296, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203167434, opp0 := 68776124693, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203167434, opp0 := 68776124693, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_429 : DagTree :=
  DagTree.entry 203183246 56664913 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471618702, opp0 := 56730449, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471618702, opp0 := 56730449, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 325100369, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 325100369, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 1130406737, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 1130406737, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 68776141649, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 68776141649, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_430 : DagTree := DagTree.split p2_ent_428 70273242858 p2_ent_429

private noncomputable def p2_sub_431 : DagTree := DagTree.split p2_sub_427 70273242798 p2_sub_430

private noncomputable def p2_ent_432 : DagTree :=
  DagTree.entry 203183258 56664901 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471618714, opp0 := 56730437, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471618714, opp0 := 56730437, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 325100357, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 325100357, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 1130406725, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 1130406725, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 68776141637, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 68776141637, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_433 : DagTree :=
  DagTree.entry 203183306 56664853 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471618762, opp0 := 56730389, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471618762, opp0 := 56730389, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 325100309, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 325100309, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 1130406677, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 1130406677, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 68776141589, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 68776141589, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_434 : DagTree := DagTree.split p2_ent_432 70273293498 p2_ent_433

private noncomputable def p2_ent_435 : DagTree :=
  DagTree.entry 203231886 56680785 70070174752 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471667342, opp0 := 56681809, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471667342, opp0 := 56681809, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232910, opp0 := 325116241, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203232910, opp0 := 325116241, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232910, opp0 := 1130422609, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203232910, opp0 := 1130422609, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232910, opp0 := 68776157521, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203232910, opp0 := 68776157521, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_436 : DagTree :=
  DagTree.entry 203231946 56680725 70070174752 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 471667402, opp0 := 56681749, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 471667402, opp0 := 56681749, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232970, opp0 := 325116181, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 203232970, opp0 := 325116181, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232970, opp0 := 1130422549, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 203232970, opp0 := 1130422549, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203232970, opp0 := 68776157461, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203232970, opp0 := 68776157461, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_437 : DagTree :=
  DagTree.entry 218931333 36720730 70065914144 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_sub_438 : DagTree := DagTree.split p2_ent_436 70273406698 p2_ent_437

private noncomputable def p2_sub_439 : DagTree := DagTree.split p2_ent_435 70273406638 p2_sub_438

private noncomputable def p2_sub_440 : DagTree := DagTree.split p2_sub_434 70273293546 p2_sub_439

private noncomputable def p2_sub_441 : DagTree := DagTree.split p2_sub_431 70273293486 p2_sub_440

noncomputable def p2_chunk_442 : DagTree := p2_sub_441

noncomputable def p2_node_443 : DagTree := DagTree.split p2_chunk_424 70243018050 p2_chunk_442

noncomputable def p2_node_444 : DagTree := DagTree.split p2_node_406 70237134977 p2_node_443

noncomputable def p2_node_445 : DagTree := DagTree.split p2_node_369 70206341491 p2_node_444

private noncomputable def p2_ent_446 : DagTree :=
  DagTree.entry 218931333 36720970 70065914384 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_ent_447 : DagTree :=
  DagTree.entry 218931333 36786250 70065979664 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_448 : DagTree := DagTree.split p2_ent_446 70284845717 p2_ent_447

private noncomputable def p2_ent_449 : DagTree :=
  DagTree.entry 218947840 36770496 70065980417 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_450 : DagTree :=
  DagTree.entry 218931333 40915018 70070108432 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_sub_451 : DagTree := DagTree.split p2_ent_449 70284928257 p2_ent_450

private noncomputable def p2_sub_452 : DagTree := DagTree.split p2_sub_448 70284910997 p2_sub_451

private noncomputable def p2_ent_453 : DagTree :=
  DagTree.entry 218931589 40915034 70070108704 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487367045, opp0 := 40980570, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487367045, opp0 := 40980570, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218997125, opp0 := 309350490, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218997125, opp0 := 309350490, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218997125, opp0 := 1114656858, next0 := 71143916064, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218997125, opp0 := 1114656858, next0 := 71143916064, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218997125, opp0 := 68760391770, next0 := 138789650976, footprint := 48, threats := ⟨3271557120, 2113536, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218997125, opp0 := 68760391770, next0 := 138789650976, footprint := 79, threats := ⟨206159229123, 6141919, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_454 : DagTree :=
  DagTree.entry 218932613 40915546 70070110240 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487368069, opp0 := 40981082, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487368069, opp0 := 40981082, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218998149, opp0 := 309351002, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218998149, opp0 := 309351002, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218998149, opp0 := 1114657370, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218998149, opp0 := 1114657370, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218998149, opp0 := 68760392282, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2113536, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218998149, opp0 := 68760392282, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6141919, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_455 : DagTree := DagTree.split p2_ent_453 70289040293 p2_ent_454

private noncomputable def p2_ent_456 : DagTree :=
  DagTree.entry 218931349 40980554 70070173984 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487366805, opp0 := 40980810, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487366805, opp0 := 40980810, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 309416010, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 309416010, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 1114722378, next0 := 71143916064, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 1114722378, next0 := 71143916064, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 68760457290, next0 := 138789650976, footprint := 48, threats := ⟨3271557120, 2179072, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 68760457290, next0 := 138789650976, footprint := 79, threats := ⟨206159229123, 6076383, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_457 : DagTree :=
  DagTree.entry 218947584 40964160 70070173825 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487383040, opp0 := 40964161, next0 := 70338609282, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487383040, opp0 := 40964161, next0 := 70338609282, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 309399616, next0 := 70338609282, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 309399616, next0 := 70338609282, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 1114705984, next0 := 71143915650, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 1114705984, next0 := 71143915650, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 68760440896, next0 := 138789650562, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 68760440896, next0 := 138789650562, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_458 : DagTree := DagTree.split p2_ent_456 70289105333 p2_ent_457

private noncomputable def p2_sub_459 : DagTree := DagTree.split p2_sub_455 70289042853 p2_sub_458

private noncomputable def p2_sub_460 : DagTree := DagTree.split p2_sub_452 70289039765 p2_sub_459

noncomputable def p2_chunk_461 : DagTree := p2_sub_460

private noncomputable def p2_ent_462 : DagTree :=
  DagTree.entry 218947585 40964288 70070173954 [(0, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947841, opp0 := 309399744, next0 := 70338609666, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218947841, opp0 := 309399744, next0 := 70338609666, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947841, opp0 := 1114706112, next0 := 71143916034, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218947841, opp0 := 1114706112, next0 := 71143916034, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947841, opp0 := 68760441024, next0 := 138789650946, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218947841, opp0 := 68760441024, next0 := 138789650946, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_463 : DagTree :=
  DagTree.entry 218947841 40964290 70070174212 [(1, .toTable 0)]

private noncomputable def p2_sub_464 : DagTree := DagTree.split p2_ent_462 70289121539 p2_ent_463

private noncomputable def p2_ent_465 : DagTree :=
  DagTree.entry 218947841 40964800 70070174722 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487383297, opp0 := 40965824, next0 := 70338611202, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487383297, opp0 := 40965824, next0 := 70338611202, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948865, opp0 := 309400256, next0 := 70338611202, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218948865, opp0 := 309400256, next0 := 70338611202, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948865, opp0 := 1114706624, next0 := 71143917570, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218948865, opp0 := 1114706624, next0 := 71143917570, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948865, opp0 := 68760441536, next0 := 138789652482, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218948865, opp0 := 68760441536, next0 := 138789652482, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_466 : DagTree :=
  DagTree.entry 218947845 40964802 70070174728 [(0, .toTable 0)]

private noncomputable def p2_sub_467 : DagTree := DagTree.split p2_ent_465 70289122563 p2_ent_466

private noncomputable def p2_sub_468 : DagTree := DagTree.split p2_sub_464 70289122053 p2_sub_467

private noncomputable def p2_ent_469 : DagTree :=
  DagTree.entry 218947861 40964810 70070174752 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 487383317, opp0 := 40965834, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 487383317, opp0 := 40965834, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948885, opp0 := 309400266, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218948885, opp0 := 309400266, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948885, opp0 := 1114706634, next0 := 71143917600, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 218948885, opp0 := 1114706634, next0 := 71143917600, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218948885, opp0 := 68760441546, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218948885, opp0 := 68760441546, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_470 : DagTree :=
  DagTree.entry 236195848 17301527 70063759456 [(4, .toTable 2)]

private noncomputable def p2_sub_471 : DagTree := DagTree.split p2_ent_469 70289122613 p2_ent_470

private noncomputable def p2_ent_472 : DagTree :=
  DagTree.entry 236191872 19398721 70065852674 [(4, .toTable 1)]

private noncomputable def p2_ent_473 : DagTree :=
  DagTree.entry 236195848 19398663 70065856592 [(4, .toTable 2)]

private noncomputable def p2_ent_474 : DagTree :=
  DagTree.entry 236195843 19406924 70065864848 [(4, .toTable 2)]

private noncomputable def p2_sub_475 : DagTree := DagTree.split p2_ent_473 70302052440 p2_ent_474

private noncomputable def p2_sub_476 : DagTree := DagTree.split p2_ent_472 70302044546 p2_sub_475

private noncomputable def p2_sub_477 : DagTree := DagTree.split p2_sub_471 70299955304 p2_sub_476

private noncomputable def p2_sub_478 : DagTree := DagTree.split p2_sub_468 70289122573 p2_sub_477

noncomputable def p2_chunk_479 : DagTree := p2_sub_478

noncomputable def p2_node_480 : DagTree := DagTree.split p2_chunk_461 70289121409 p2_chunk_479

private noncomputable def p2_ent_481 : DagTree :=
  DagTree.entry 238289408 17302976 70065854465 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p2_ent_482 : DagTree :=
  DagTree.entry 238289408 17306048 70065857537 [(4, .toTable 3)]

private noncomputable def p2_sub_483 : DagTree := DagTree.split p2_ent_481 70304143873 p2_ent_482

private noncomputable def p2_ent_484 : DagTree :=
  DagTree.entry 238293000 17309719 70065864800 [(4, .toTable 5)]

private noncomputable def p2_ent_485 : DagTree :=
  DagTree.entry 238293120 17310019 70065865220 [(4, .toTable 5)]

private noncomputable def p2_sub_486 : DagTree := DagTree.split p2_ent_484 70304157800 p2_ent_485

private noncomputable def p2_sub_487 : DagTree := DagTree.split p2_sub_483 70304146945 p2_sub_486

private noncomputable def p2_ent_488 : DagTree :=
  DagTree.entry 238293128 17310023 70065865232 [(4, .toTable 3)]

private noncomputable def p2_ent_489 : DagTree :=
  DagTree.entry 236191872 23593024 70070046977 [(4, .toTable 1)]

private noncomputable def p2_sub_490 : DagTree := DagTree.split p2_ent_488 70304158360 p2_ent_489

private noncomputable def p2_ent_491 : DagTree :=
  DagTree.entry 236193408 23593281 70070048770 [(4, .toTable 0)]

private noncomputable def p2_ent_492 : DagTree :=
  DagTree.entry 236193408 23597376 70070052865 [(4, .toTable 5)]

private noncomputable def p2_ent_493 : DagTree :=
  DagTree.entry 238289408 21496256 70070047745 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p2_sub_494 : DagTree := DagTree.split p2_ent_492 70306246273 p2_ent_493

private noncomputable def p2_sub_495 : DagTree := DagTree.split p2_ent_491 70306242178 p2_sub_494

private noncomputable def p2_sub_496 : DagTree := DagTree.split p2_sub_490 70306238849 p2_sub_495

private noncomputable def p2_sub_497 : DagTree := DagTree.split p2_sub_487 70304158340 p2_sub_496

noncomputable def p2_chunk_498 : DagTree := p2_sub_497

private noncomputable def p2_ent_499 : DagTree :=
  DagTree.entry 238293000 21504007 70070059088 [(4, .toTable 5)]

private noncomputable def p2_ent_500 : DagTree :=
  DagTree.entry 238293124 21504323 70070059528 [(4, .toTable 1)]

private noncomputable def p2_sub_501 : DagTree := DagTree.split p2_ent_499 70308352088 p2_ent_500

private noncomputable def p2_ent_502 : DagTree :=
  DagTree.entry 238293140 21504331 70070059552 [(4, .toTable 1)]

private noncomputable def p2_ent_503 : DagTree :=
  DagTree.entry 238293144 21504327 70070059552 [(4, .toTable 1)]

private noncomputable def p2_sub_504 : DagTree := DagTree.split p2_ent_502 70308352692 p2_ent_503

private noncomputable def p2_sub_505 : DagTree := DagTree.split p2_sub_501 70308352652 p2_sub_504

private noncomputable def p2_ent_506 : DagTree :=
  DagTree.entry 36454743 487633032 70334349856 [(1, .toTable 1)]

private noncomputable def p2_ent_507 : DagTree :=
  DagTree.entry 36455767 487633544 70334351392 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40650071, opp0 := 487699080, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 40650071, opp0 := 487699080, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 7206879, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 491827848, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 5242880, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 491827848, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 3012575, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 1561375368, next0 := 71408158752, footprint := 72, threats := ⟨206159216640, 2396680, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 1561375368, next0 := 71408158752, footprint := 55, threats := ⟨3271569603, 5858775, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36521303, opp0 := 69207110280, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2396680, 12288, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36521303, opp0 := 69207110280, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5858775, 786627, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_508 : DagTree := DagTree.split p2_ent_506 70370804599 p2_ent_507

private noncomputable def p2_ent_509 : DagTree :=
  DagTree.entry 36966542 487071809 70334300432 [(0, .toTable 1)]

private noncomputable def p2_ent_510 : DagTree :=
  DagTree.entry 36966798 487071825 70334300704 [(2, .toTable 1)]

private noncomputable def p2_ent_511 : DagTree :=
  DagTree.entry 36967310 487088209 70334317600 []

private noncomputable def p2_sub_512 : DagTree := DagTree.split p2_ent_510 70371267502 p2_ent_511

private noncomputable def p2_sub_513 : DagTree := DagTree.split p2_ent_509 70371266974 p2_sub_512

private noncomputable def p2_sub_514 : DagTree := DagTree.split p2_sub_508 70370807159 p2_sub_513

private noncomputable def p2_sub_515 : DagTree := DagTree.split p2_sub_505 70308352696 p2_sub_514

noncomputable def p2_chunk_516 : DagTree := p2_sub_515

noncomputable def p2_node_517 : DagTree := DagTree.split p2_chunk_498 70308337153 p2_chunk_516

noncomputable def p2_node_518 : DagTree := DagTree.split p2_node_480 70302060691 p2_node_517

private noncomputable def p2_ent_519 : DagTree :=
  DagTree.entry 36986893 487100418 70334349392 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_520 : DagTree :=
  DagTree.entry 36986945 487100416 70334349442 [(1, .toTable 1)]

private noncomputable def p2_sub_521 : DagTree := DagTree.split p2_ent_519 70371336285 p2_ent_520

private noncomputable def p2_ent_522 : DagTree :=
  DagTree.entry 36986957 487100434 70334349472 []

private noncomputable def p2_ent_523 : DagTree :=
  DagTree.entry 36986965 487100426 70334349472 []

private noncomputable def p2_sub_524 : DagTree := DagTree.split p2_ent_522 70371336429 p2_ent_523

private noncomputable def p2_sub_525 : DagTree := DagTree.split p2_sub_521 70371336387 p2_sub_524

private noncomputable def p2_ent_526 : DagTree :=
  DagTree.entry 36987201 487100544 70334349826 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_527 : DagTree :=
  DagTree.entry 36987328 487100417 70334349826 [(1, .toTable 0)]

private noncomputable def p2_sub_528 : DagTree := DagTree.split p2_ent_526 70371337027 p2_ent_527

private noncomputable def p2_ent_529 : DagTree :=
  DagTree.entry 36987203 487101056 70334350340 []

private noncomputable def p2_ent_530 : DagTree :=
  DagTree.entry 36987330 487100929 70334350340 []

private noncomputable def p2_ent_531 : DagTree :=
  DagTree.entry 37019648 487067648 70334349377 []

private noncomputable def p2_sub_532 : DagTree := DagTree.split p2_ent_530 70371337670 p2_ent_531

private noncomputable def p2_sub_533 : DagTree := DagTree.split p2_ent_529 70371337543 p2_sub_532

private noncomputable def p2_sub_534 : DagTree := DagTree.split p2_sub_528 70371337154 p2_sub_533

private noncomputable def p2_sub_535 : DagTree := DagTree.split p2_sub_525 70371336437 p2_sub_534

noncomputable def p2_chunk_536 : DagTree := p2_sub_535

private noncomputable def p2_ent_537 : DagTree :=
  DagTree.entry 36986909 487165954 70334414944 [(3, .toTable 1), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_538 : DagTree :=
  DagTree.entry 36987203 487166080 70334415364 []

private noncomputable def p2_sub_539 : DagTree := DagTree.split p2_ent_537 70371401853 p2_ent_538

private noncomputable def p2_ent_540 : DagTree :=
  DagTree.entry 36963997 491262274 70338488352 [(5, .toTable 2), (6, .toTable 2)]

private noncomputable def p2_ent_541 : DagTree :=
  DagTree.entry 36986887 491294720 70338543688 [(0, .toTable 0)]

private noncomputable def p2_sub_542 : DagTree := DagTree.split p2_ent_540 70375452349 p2_ent_541

private noncomputable def p2_sub_543 : DagTree := DagTree.split p2_sub_539 70371402567 p2_sub_542

private noncomputable def p2_ent_544 : DagTree :=
  DagTree.entry 36986903 491294728 70338543712 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_545 : DagTree :=
  DagTree.entry 36986907 491294724 70338543712 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_546 : DagTree := DagTree.split p2_ent_544 70375530615 p2_ent_545

private noncomputable def p2_ent_547 : DagTree :=
  DagTree.entry 36986909 491294722 70338543712 [(2, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_548 : DagTree :=
  DagTree.entry 36987203 491294848 70338544132 []

private noncomputable def p2_ent_549 : DagTree :=
  DagTree.entry 36991004 491290627 70338543712 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056540, opp0 := 491290691, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 37056540, opp0 := 491290691, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 491356163, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4259840, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 491356163, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 3995615, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 1565032451, next0 := 71412285600, footprint := 68, threats := ⟨206158442496, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 1565032451, next0 := 71412285600, footprint := 59, threats := ⟨3272343747, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 69210767363, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 69210767363, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_550 : DagTree := DagTree.split p2_ent_548 70375531335 p2_ent_549

private noncomputable def p2_sub_551 : DagTree := DagTree.split p2_ent_547 70375530621 p2_sub_550

private noncomputable def p2_sub_552 : DagTree := DagTree.split p2_sub_546 70375530619 p2_sub_551

private noncomputable def p2_sub_553 : DagTree := DagTree.split p2_sub_543 70375530575 p2_sub_552

noncomputable def p2_chunk_554 : DagTree := p2_sub_553

noncomputable def p2_node_555 : DagTree := DagTree.split p2_chunk_536 70371369025 p2_chunk_554

private noncomputable def p2_ent_556 : DagTree :=
  DagTree.entry 37019649 491261952 70338543682 []

private noncomputable def p2_ent_557 : DagTree :=
  DagTree.entry 37019653 491261954 70338543688 []

private noncomputable def p2_sub_558 : DagTree := DagTree.split p2_ent_556 70375563331 p2_ent_557

private noncomputable def p2_ent_559 : DagTree :=
  DagTree.entry 36986967 491360264 70338609312 []

private noncomputable def p2_ent_560 : DagTree :=
  DagTree.entry 36986971 491360260 70338609312 []

private noncomputable def p2_sub_561 : DagTree := DagTree.split p2_ent_559 70375596279 p2_ent_560

private noncomputable def p2_sub_562 : DagTree := DagTree.split p2_sub_558 70375563341 p2_sub_561

private noncomputable def p2_ent_563 : DagTree :=
  DagTree.entry 36986973 491360258 70338609312 []

private noncomputable def p2_ent_564 : DagTree :=
  DagTree.entry 68943886 455081985 70334287952 [(0, .toTable 1)]

private noncomputable def p2_sub_565 : DagTree := DagTree.split p2_ent_563 70375596285 p2_ent_564

private noncomputable def p2_ent_566 : DagTree :=
  DagTree.entry 68943879 455082048 70334288008 [(0, .toTable 0)]

private noncomputable def p2_ent_567 : DagTree :=
  DagTree.entry 68943895 455082056 70334288032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_568 : DagTree :=
  DagTree.entry 68943899 455082052 70334288032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_sub_569 : DagTree := DagTree.split p2_ent_567 70403231927 p2_ent_568

private noncomputable def p2_sub_570 : DagTree := DagTree.split p2_ent_566 70403231887 p2_sub_569

private noncomputable def p2_sub_571 : DagTree := DagTree.split p2_sub_565 70403231838 p2_sub_570

private noncomputable def p2_sub_572 : DagTree := DagTree.split p2_sub_562 70375596283 p2_sub_571

noncomputable def p2_chunk_573 : DagTree := p2_sub_572

private noncomputable def p2_ent_574 : DagTree :=
  DagTree.entry 68943950 455082001 70334288032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_575 : DagTree :=
  DagTree.entry 68943958 455081993 70334288032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_sub_576 : DagTree := DagTree.split p2_ent_574 70403231982 p2_ent_575

private noncomputable def p2_ent_577 : DagTree :=
  DagTree.entry 68943962 455081989 70334288032 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_578 : DagTree :=
  DagTree.entry 68944151 455082184 70334288416 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138455, opp0 := 455086280, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73138455, opp0 := 455086280, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948247, opp0 := 459276488, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948247, opp0 := 459276488, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 69174558920, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565960, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 69174558920, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689495, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_579 : DagTree := DagTree.split p2_ent_577 70403231994 p2_ent_578

private noncomputable def p2_sub_580 : DagTree := DagTree.split p2_sub_576 70403231990 p2_sub_579

private noncomputable def p2_ent_581 : DagTree :=
  DagTree.entry 68944155 455082180 70334288416 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948251, opp0 := 459276484, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948251, opp0 := 459276484, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 69174558916, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565952, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 69174558916, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689503, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_582 : DagTree :=
  DagTree.entry 68944206 455082129 70334288416 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948302, opp0 := 459276433, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948302, opp0 := 459276433, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 69174558865, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565888, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 69174558865, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_583 : DagTree := DagTree.split p2_ent_581 70403232571 p2_ent_582

private noncomputable def p2_ent_584 : DagTree :=
  DagTree.entry 68944214 455082121 70334288416 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138518, opp0 := 455086217, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73138518, opp0 := 455086217, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948310, opp0 := 459276425, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948310, opp0 := 459276425, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 69174558857, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565896, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 69174558857, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689559, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_585 : DagTree :=
  DagTree.entry 68944218 455082117 70334288416 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948314, opp0 := 459276421, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68948314, opp0 := 459276421, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 69174558853, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565888, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 69174558853, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_586 : DagTree :=
  DagTree.entry 68945175 455082696 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139479, opp0 := 455086792, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139479, opp0 := 455086792, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949271, opp0 := 459277000, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949271, opp0 := 459277000, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 69174559432, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565960, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 69174559432, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689495, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_587 : DagTree := DagTree.split p2_ent_585 70403232634 p2_ent_586

private noncomputable def p2_sub_588 : DagTree := DagTree.split p2_ent_584 70403232630 p2_sub_587

private noncomputable def p2_sub_589 : DagTree := DagTree.split p2_sub_583 70403232622 p2_sub_588

private noncomputable def p2_sub_590 : DagTree := DagTree.split p2_sub_580 70403232567 p2_sub_589

noncomputable def p2_chunk_591 : DagTree := p2_sub_590

noncomputable def p2_node_592 : DagTree := DagTree.split p2_chunk_573 70403231931 p2_chunk_591

noncomputable def p2_node_593 : DagTree := DagTree.split p2_node_555 70375534716 p2_node_592

noncomputable def p2_node_594 : DagTree := DagTree.split p2_node_518 70371284910 p2_node_593

noncomputable def p2_node_595 : DagTree := DagTree.split p2_node_445 70284845477 p2_node_594

noncomputable def p2_node_596 : DagTree := DagTree.split p2_node_296 70174220373 p2_node_595

private noncomputable def p2_ent_597 : DagTree :=
  DagTree.entry 68945179 455082692 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949275, opp0 := 459276996, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949275, opp0 := 459276996, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 69174559428, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565952, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 69174559428, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689503, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_598 : DagTree :=
  DagTree.entry 68945230 455082641 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949326, opp0 := 459276945, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949326, opp0 := 459276945, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 69174559377, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565888, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 69174559377, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_599 : DagTree := DagTree.split p2_ent_597 70403235131 p2_ent_598

private noncomputable def p2_ent_600 : DagTree :=
  DagTree.entry 68945238 455082633 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139542, opp0 := 455086729, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139542, opp0 := 455086729, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949334, opp0 := 459276937, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949334, opp0 := 459276937, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 69174559369, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565896, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 69174559369, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689559, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_601 : DagTree :=
  DagTree.entry 68945242 455082629 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949338, opp0 := 459276933, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949338, opp0 := 459276933, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 69174559365, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565888, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 69174559365, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_602 : DagTree := DagTree.split p2_ent_600 70403235190 p2_ent_601

private noncomputable def p2_sub_603 : DagTree := DagTree.split p2_sub_599 70403235182 p2_sub_602

private noncomputable def p2_ent_604 : DagTree :=
  DagTree.entry 68945435 455082436 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139739, opp0 := 455086532, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139739, opp0 := 455086532, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949531, opp0 := 459276740, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949531, opp0 := 459276740, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 69174559172, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565444, 192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 69174559172, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690011, 798723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_605 : DagTree :=
  DagTree.entry 68945671 455082200 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139975, opp0 := 455086296, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139975, opp0 := 455086296, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949767, opp0 := 459276504, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949767, opp0 := 459276504, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 69174558936, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565440, 192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 69174558936, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690015, 798723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_606 : DagTree := DagTree.split p2_ent_604 70403235387 p2_ent_605

private noncomputable def p2_ent_607 : DagTree :=
  DagTree.entry 68945678 455082193 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949774, opp0 := 459276497, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949774, opp0 := 459276497, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139982, opp0 := 69174558929, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73139982, opp0 := 69174558929, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_608 : DagTree :=
  DagTree.entry 68945686 455082185 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139990, opp0 := 455086281, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73139990, opp0 := 455086281, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949782, opp0 := 459276489, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949782, opp0 := 459276489, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 69174558921, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565441, 193, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 69174558921, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690014, 798722, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_609 : DagTree := DagTree.split p2_ent_607 70403235630 p2_ent_608

private noncomputable def p2_sub_610 : DagTree := DagTree.split p2_sub_606 70403235623 p2_sub_609

private noncomputable def p2_sub_611 : DagTree := DagTree.split p2_sub_603 70403235194 p2_sub_610

noncomputable def p2_chunk_612 : DagTree := p2_sub_611

private noncomputable def p2_ent_613 : DagTree :=
  DagTree.entry 68945690 455082181 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949786, opp0 := 459276485, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949786, opp0 := 459276485, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139994, opp0 := 69174558917, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73139994, opp0 := 69174558917, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_614 : DagTree :=
  DagTree.entry 68945738 455082133 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949834, opp0 := 459276437, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68949834, opp0 := 459276437, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73140042, opp0 := 69174558869, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73140042, opp0 := 69174558869, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_615 : DagTree := DagTree.split p2_ent_613 70403235642 p2_ent_614

private noncomputable def p2_ent_616 : DagTree :=
  DagTree.entry 68965003 455090516 70334317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159307, opp0 := 455091540, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73159307, opp0 := 455091540, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 459284820, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 459284820, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 1528832340, next0 := 71408060448, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 1528832340, next0 := 71408060448, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69174567252, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69174567252, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_617 : DagTree :=
  DagTree.entry 68965006 455090513 70334317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159310, opp0 := 455091537, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73159310, opp0 := 455091537, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 459284817, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 459284817, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1528832337, next0 := 71408060448, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 1528832337, next0 := 71408060448, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69174567249, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69174567249, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_618 : DagTree := DagTree.split p2_ent_616 70403282603 p2_ent_617

private noncomputable def p2_sub_619 : DagTree := DagTree.split p2_sub_615 70403235690 p2_sub_618

private noncomputable def p2_ent_620 : DagTree :=
  DagTree.entry 68965066 455090453 70334317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159370, opp0 := 455091477, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 73159370, opp0 := 455091477, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 459284757, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 459284757, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1528832277, next0 := 71408060448, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 1528832277, next0 := 71408060448, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69174567189, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69174567189, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_621 : DagTree :=
  DagTree.entry 68944023 459276360 70338482464 [(1, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p2_sub_622 : DagTree := DagTree.split p2_ent_620 70403282666 p2_ent_621

private noncomputable def p2_ent_623 : DagTree :=
  DagTree.entry 68944027 459276356 70338482464 [(1, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p2_ent_624 : DagTree :=
  DagTree.entry 68944078 459276305 70338482464 [(1, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p2_ent_625 : DagTree :=
  DagTree.entry 68944086 459276297 70338482464 [(1, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p2_sub_626 : DagTree := DagTree.split p2_ent_624 70407426542 p2_ent_625

private noncomputable def p2_sub_627 : DagTree := DagTree.split p2_ent_623 70407426491 p2_sub_626

private noncomputable def p2_sub_628 : DagTree := DagTree.split p2_sub_622 70407426487 p2_sub_627

private noncomputable def p2_sub_629 : DagTree := DagTree.split p2_sub_619 70403282606 p2_sub_628

noncomputable def p2_chunk_630 : DagTree := p2_sub_629

noncomputable def p2_node_631 : DagTree := DagTree.split p2_chunk_612 70403235638 p2_chunk_630

private noncomputable def p2_ent_632 : DagTree :=
  DagTree.entry 68944090 459276293 70338482464 [(1, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p2_ent_633 : DagTree :=
  DagTree.entry 68948119 459276616 70338486816 [(2, .toTable 2)]

private noncomputable def p2_sub_634 : DagTree := DagTree.split p2_ent_632 70407426554 p2_ent_633

private noncomputable def p2_ent_635 : DagTree :=
  DagTree.entry 68948123 459276612 70338486816 [(2, .toTable 2)]

private noncomputable def p2_ent_636 : DagTree :=
  DagTree.entry 68948174 459276561 70338486816 [(2, .toTable 2)]

private noncomputable def p2_sub_637 : DagTree := DagTree.split p2_ent_635 70407434939 p2_ent_636

private noncomputable def p2_sub_638 : DagTree := DagTree.split p2_sub_634 70407434935 p2_sub_637

private noncomputable def p2_ent_639 : DagTree :=
  DagTree.entry 68948182 459276553 70338486816 [(2, .toTable 2)]

private noncomputable def p2_ent_640 : DagTree :=
  DagTree.entry 68948186 459276549 70338486816 [(2, .toTable 2)]

private noncomputable def p2_sub_641 : DagTree := DagTree.split p2_ent_639 70407434998 p2_ent_640

private noncomputable def p2_ent_642 : DagTree :=
  DagTree.entry 68964503 459284808 70338511392 [(1, .toTable 2)]

private noncomputable def p2_ent_643 : DagTree :=
  DagTree.entry 68964507 459284804 70338511392 [(1, .toTable 2)]

private noncomputable def p2_ent_644 : DagTree :=
  DagTree.entry 68964558 459284753 70338511392 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 1533026577, next0 := 71412253728, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 1533026577, next0 := 71412253728, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_645 : DagTree := DagTree.split p2_ent_643 70407475899 p2_ent_644

private noncomputable def p2_sub_646 : DagTree := DagTree.split p2_ent_642 70407475895 p2_sub_645

private noncomputable def p2_sub_647 : DagTree := DagTree.split p2_sub_641 70407435002 p2_sub_646

private noncomputable def p2_sub_648 : DagTree := DagTree.split p2_sub_638 70407434990 p2_sub_647

noncomputable def p2_chunk_649 : DagTree := p2_sub_648

private noncomputable def p2_ent_650 : DagTree :=
  DagTree.entry 68964566 459284745 70338511392 [(1, .toTable 2)]

private noncomputable def p2_ent_651 : DagTree :=
  DagTree.entry 68964570 459284741 70338511392 [(1, .toTable 2)]

private noncomputable def p2_sub_652 : DagTree := DagTree.split p2_ent_650 70407475958 p2_ent_651

private noncomputable def p2_ent_653 : DagTree :=
  DagTree.entry 68965070 459317521 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030606, opp0 := 459318545, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69030606, opp0 := 459318545, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 459383057, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6389760, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 459383057, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1865695, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 1533059345, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 1533059345, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_654 : DagTree :=
  DagTree.entry 68993051 459288580 70338543712 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058587, opp0 := 459288644, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69058587, opp0 := 459288644, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 459354116, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 459354116, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 1533030404, next0 := 71412285600, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 1533030404, next0 := 71412285600, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69178765316, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69178765316, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_655 : DagTree := DagTree.split p2_ent_653 70407509742 p2_ent_654

private noncomputable def p2_sub_656 : DagTree := DagTree.split p2_sub_652 70407475962 p2_sub_655

private noncomputable def p2_ent_657 : DagTree :=
  DagTree.entry 68997271 459285320 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062807, opp0 := 459286344, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062807, opp0 := 459286344, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 459350856, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 459350856, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 1533027144, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 1533027144, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_658 : DagTree :=
  DagTree.entry 68997275 459285316 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062811, opp0 := 459286340, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062811, opp0 := 459286340, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 459350852, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 459350852, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 1533027140, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 1533027140, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_659 : DagTree := DagTree.split p2_ent_657 70407541943 p2_ent_658

private noncomputable def p2_ent_660 : DagTree :=
  DagTree.entry 68997326 459285265 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062862, opp0 := 459286289, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062862, opp0 := 459286289, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 459350801, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 459350801, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 1533027089, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 1533027089, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_661 : DagTree :=
  DagTree.entry 68997334 459285257 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062870, opp0 := 459286281, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062870, opp0 := 459286281, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 459350793, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 459350793, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 1533027081, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 1533027081, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_662 : DagTree :=
  DagTree.entry 68997338 459285253 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062874, opp0 := 459286277, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 69062874, opp0 := 459286277, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 459350789, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6356992, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 459350789, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1898463, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 1533027077, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 1533027077, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_663 : DagTree := DagTree.split p2_ent_661 70407542006 p2_ent_662

private noncomputable def p2_sub_664 : DagTree := DagTree.split p2_ent_660 70407541998 p2_sub_663

private noncomputable def p2_sub_665 : DagTree := DagTree.split p2_sub_659 70407541947 p2_sub_664

private noncomputable def p2_sub_666 : DagTree := DagTree.split p2_sub_656 70407536763 p2_sub_665

noncomputable def p2_chunk_667 : DagTree := p2_sub_666

noncomputable def p2_node_668 : DagTree := DagTree.split p2_chunk_649 70407475950 p2_chunk_667

noncomputable def p2_node_669 : DagTree := DagTree.split p2_node_631 70407426550 p2_node_668

private noncomputable def p2_ent_670 : DagTree :=
  DagTree.entry 101974342 422051969 70334288392 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106168646, opp0 := 422056065, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106168646, opp0 := 422056065, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978438, opp0 := 426246273, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978438, opp0 := 426246273, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 69141528705, next0 := 140127506952, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 69141528705, next0 := 140127506952, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_671 : DagTree :=
  DagTree.entry 101974358 422051977 70334288416 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106168662, opp0 := 422056073, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106168662, opp0 := 422056073, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978454, opp0 := 426246281, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978454, opp0 := 426246281, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 69141528713, next0 := 140127506976, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 69141528713, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_672 : DagTree := DagTree.split p2_ent_670 70436262734 p2_ent_671

private noncomputable def p2_ent_673 : DagTree :=
  DagTree.entry 101974362 422051973 70334288416 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978458, opp0 := 426246277, next0 := 70338486816, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978458, opp0 := 426246277, next0 := 70338486816, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 69141528709, next0 := 140127506976, footprint := 12, threats := ⟨798720, 33280, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 69141528709, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_674 : DagTree :=
  DagTree.entry 101974474 422051861 70334288416 [(1, .toTable 1)]

private noncomputable def p2_sub_675 : DagTree := DagTree.split p2_ent_673 70436262778 p2_ent_674

private noncomputable def p2_sub_676 : DagTree := DagTree.split p2_sub_672 70436262774 p2_sub_675

private noncomputable def p2_ent_677 : DagTree :=
  DagTree.entry 101974350 422052481 70334288912 [(0, .toTable 1)]

private noncomputable def p2_ent_678 : DagTree :=
  DagTree.entry 101974403 422052416 70334288900 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_679 : DagTree := DagTree.split p2_ent_677 70436263262 p2_ent_678

private noncomputable def p2_ent_680 : DagTree :=
  DagTree.entry 101974411 422052420 70334288912 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_681 : DagTree :=
  DagTree.entry 101974413 422052418 70334288912 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_682 : DagTree :=
  DagTree.entry 101974407 422053440 70334289928 [(0, .toTable 0)]

private noncomputable def p2_sub_683 : DagTree := DagTree.split p2_ent_681 70436263325 p2_ent_682

private noncomputable def p2_sub_684 : DagTree := DagTree.split p2_ent_680 70436263323 p2_sub_683

private noncomputable def p2_sub_685 : DagTree := DagTree.split p2_sub_679 70436263303 p2_sub_684

private noncomputable def p2_sub_686 : DagTree := DagTree.split p2_sub_676 70436262890 p2_sub_685

noncomputable def p2_chunk_687 : DagTree := p2_sub_686

private noncomputable def p2_ent_688 : DagTree :=
  DagTree.entry 101974423 422053448 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106168727, opp0 := 422057544, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106168727, opp0 := 422057544, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34376, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221079, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_689 : DagTree :=
  DagTree.entry 101974427 422053444 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_690 : DagTree := DagTree.split p2_ent_688 70436264375 p2_ent_689

private noncomputable def p2_ent_691 : DagTree :=
  DagTree.entry 101974429 422053442 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_692 : DagTree :=
  DagTree.entry 101975374 422052497 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979470, opp0 := 426246801, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979470, opp0 := 426246801, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 69141529233, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 69141529233, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_693 : DagTree := DagTree.split p2_ent_691 70436264381 p2_ent_692

private noncomputable def p2_sub_694 : DagTree := DagTree.split p2_sub_690 70436264379 p2_sub_693

private noncomputable def p2_ent_695 : DagTree :=
  DagTree.entry 101975382 422052489 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106169686, opp0 := 422056585, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106169686, opp0 := 422056585, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979478, opp0 := 426246793, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979478, opp0 := 426246793, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 69141529225, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 69141529225, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_696 : DagTree :=
  DagTree.entry 101975386 422052485 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979482, opp0 := 426246789, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979482, opp0 := 426246789, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 69141529221, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 69141529221, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_697 : DagTree := DagTree.split p2_ent_695 70436265334 p2_ent_696

private noncomputable def p2_ent_698 : DagTree :=
  DagTree.entry 101975435 422052436 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979531, opp0 := 426246740, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979531, opp0 := 426246740, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 69141529172, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33344, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 69141529172, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222111, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_699 : DagTree :=
  DagTree.entry 101975437 422052434 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979533, opp0 := 426246738, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979533, opp0 := 426246738, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 69141529170, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33344, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 69141529170, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222111, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_700 : DagTree :=
  DagTree.entry 101975445 422052426 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106169749, opp0 := 422056522, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106169749, opp0 := 422056522, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979541, opp0 := 426246730, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979541, opp0 := 426246730, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 69141529162, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33352, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 69141529162, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222103, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_701 : DagTree := DagTree.split p2_ent_699 70436265389 p2_ent_700

private noncomputable def p2_sub_702 : DagTree := DagTree.split p2_ent_698 70436265387 p2_sub_701

private noncomputable def p2_sub_703 : DagTree := DagTree.split p2_sub_697 70436265338 p2_sub_702

private noncomputable def p2_sub_704 : DagTree := DagTree.split p2_sub_694 70436265326 p2_sub_703

noncomputable def p2_chunk_705 : DagTree := p2_sub_704

noncomputable def p2_node_706 : DagTree := DagTree.split p2_chunk_687 70436264335 p2_chunk_705

private noncomputable def p2_ent_707 : DagTree :=
  DagTree.entry 101975498 422052373 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979594, opp0 := 426246677, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101979594, opp0 := 426246677, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 69141529109, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 69141529109, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_708 : DagTree :=
  DagTree.entry 101975642 422052229 70334289952 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p2_sub_709 : DagTree := DagTree.split p2_ent_707 70436265450 p2_ent_708

private noncomputable def p2_ent_710 : DagTree :=
  DagTree.entry 101978176 422051840 70334292097 [(0, .toTable 0)]

private noncomputable def p2_ent_711 : DagTree :=
  DagTree.entry 101978178 422051841 70334292100 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_712 : DagTree := DagTree.split p2_ent_710 70436270273 p2_ent_711

private noncomputable def p2_sub_713 : DagTree := DagTree.split p2_sub_709 70436265594 p2_sub_712

private noncomputable def p2_ent_714 : DagTree :=
  DagTree.entry 101978186 422051845 70334292112 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (3, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_ent_715 : DagTree :=
  DagTree.entry 101978496 422051904 70334292481 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106172800, opp0 := 422051905, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106172800, opp0 := 422051905, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978497, opp0 := 426246208, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978497, opp0 := 426246208, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_716 : DagTree := DagTree.split p2_ent_714 70436270298 p2_ent_715

private noncomputable def p2_ent_717 : DagTree :=
  DagTree.entry 101978306 422060033 70334300420 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_718 : DagTree :=
  DagTree.entry 101978314 422060037 70334300432 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p2_ent_719 : DagTree :=
  DagTree.entry 101978562 422060037 70334300680 []

private noncomputable def p2_sub_720 : DagTree := DagTree.split p2_ent_718 70436278746 p2_ent_719

private noncomputable def p2_sub_721 : DagTree := DagTree.split p2_ent_717 70436278726 p2_sub_720

private noncomputable def p2_sub_722 : DagTree := DagTree.split p2_sub_716 70436270977 p2_sub_721

private noncomputable def p2_sub_723 : DagTree := DagTree.split p2_sub_713 70436270278 p2_sub_722

noncomputable def p2_chunk_724 : DagTree := p2_sub_723

private noncomputable def p2_ent_725 : DagTree :=
  DagTree.entry 101978570 422060053 70334300704 []

private noncomputable def p2_ent_726 : DagTree :=
  DagTree.entry 101994690 422060289 70334317060 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_sub_727 : DagTree := DagTree.split p2_ent_725 70436279274 p2_ent_726

private noncomputable def p2_ent_728 : DagTree :=
  DagTree.entry 101994698 422060293 70334317072 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p2_ent_729 : DagTree :=
  DagTree.entry 101995210 422060309 70334317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189514, opp0 := 422061333, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 106189514, opp0 := 422061333, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 426254613, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 426254613, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 1495802133, next0 := 71408060448, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 1495802133, next0 := 71408060448, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69141537045, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69141537045, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_730 : DagTree := DagTree.split p2_ent_728 70436311770 p2_ent_729

private noncomputable def p2_sub_731 : DagTree := DagTree.split p2_sub_727 70436311750 p2_sub_730

private noncomputable def p2_ent_732 : DagTree :=
  DagTree.entry 101995202 422093057 70334350340 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_733 : DagTree :=
  DagTree.entry 101995210 422093061 70334350352 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_734 : DagTree := DagTree.split p2_ent_732 70436345542 p2_ent_733

private noncomputable def p2_ent_735 : DagTree :=
  DagTree.entry 102011074 422076417 70334349572 [(5, .toTable 3)]

private noncomputable def p2_ent_736 : DagTree :=
  DagTree.entry 102011082 422076421 70334349584 [(5, .toTable 3)]

private noncomputable def p2_ent_737 : DagTree :=
  DagTree.entry 102027458 422060801 70334350340 []

private noncomputable def p2_sub_738 : DagTree := DagTree.split p2_ent_736 70436360666 p2_ent_737

private noncomputable def p2_sub_739 : DagTree := DagTree.split p2_ent_735 70436360646 p2_sub_738

private noncomputable def p2_sub_740 : DagTree := DagTree.split p2_sub_734 70436345562 p2_sub_739

private noncomputable def p2_sub_741 : DagTree := DagTree.split p2_sub_731 70436312810 p2_sub_740

noncomputable def p2_chunk_742 : DagTree := p2_sub_741

noncomputable def p2_node_743 : DagTree := DagTree.split p2_chunk_724 70436279242 p2_chunk_742

noncomputable def p2_node_744 : DagTree := DagTree.split p2_node_706 70436265397 p2_node_743

noncomputable def p2_node_745 : DagTree := DagTree.split p2_node_669 70407542010 p2_node_744

private noncomputable def p2_ent_746 : DagTree :=
  DagTree.entry 102027466 422060805 70334350352 []

private noncomputable def p2_ent_747 : DagTree :=
  DagTree.entry 104079365 419975170 70334316616 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p2_sub_748 : DagTree := DagTree.split p2_ent_746 70436377818 p2_ent_747

private noncomputable def p2_ent_749 : DagTree :=
  DagTree.entry 104079381 419975178 70334316640 [(1, .toTable 1), (2, .toTable 6), (3, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_ent_750 : DagTree :=
  DagTree.entry 104079385 419975174 70334316640 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273689, opp0 := 419975238, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273689, opp0 := 419975238, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 424169478, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 424169478, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 1493716998, next0 := 71408058528, footprint := 72, threats := ⟨206159216640, 2396160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 1493716998, next0 := 71408058528, footprint := 55, threats := ⟨3271569603, 5859295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69139451910, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69139451910, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_751 : DagTree := DagTree.split p2_ent_749 70438396021 p2_ent_750

private noncomputable def p2_sub_752 : DagTree := DagTree.split p2_sub_748 70438395981 p2_sub_751

private noncomputable def p2_ent_753 : DagTree :=
  DagTree.entry 104079373 419975234 70334316688 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273677, opp0 := 419975250, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273677, opp0 := 419975250, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1493717058, next0 := 71408058528, footprint := 72, threats := ⟨206159216640, 2396224, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1493717058, next0 := 71408058528, footprint := 55, threats := ⟨3271569603, 5859231, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_754 : DagTree :=
  DagTree.entry 104079509 419975242 70334316832 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_sub_755 : DagTree := DagTree.split p2_ent_753 70438396061 p2_ent_754

private noncomputable def p2_ent_756 : DagTree :=
  DagTree.entry 104080021 419975498 70334317600 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108274325, opp0 := 419976522, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108274325, opp0 := 419976522, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108274325, opp0 := 1493717322, next0 := 71412253728, footprint := 66, threats := ⟨206158430400, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 108274325, opp0 := 1493717322, next0 := 71412253728, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108274325, opp0 := 69139452234, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 108274325, opp0 := 69139452234, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_757 : DagTree :=
  DagTree.entry 104083480 419971079 70334316640 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277784, opp0 := 419971143, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108277784, opp0 := 419971143, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 424165383, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 424165383, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 1493712903, next0 := 71408058528, footprint := 72, threats := ⟨206159216640, 2392064, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 1493712903, next0 := 71408058528, footprint := 55, threats := ⟨3271569603, 5863391, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69139447815, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2392064, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69139447815, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_758 : DagTree := DagTree.split p2_ent_756 70438397621 p2_ent_757

private noncomputable def p2_sub_759 : DagTree := DagTree.split p2_sub_755 70438396341 p2_sub_758

private noncomputable def p2_sub_760 : DagTree := DagTree.split p2_sub_752 70438396025 p2_sub_759

noncomputable def p2_chunk_761 : DagTree := p2_sub_760

private noncomputable def p2_ent_762 : DagTree :=
  DagTree.entry 104091672 419962887 70334316640 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p2_ent_763 : DagTree :=
  DagTree.entry 104091800 419962951 70334316832 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108286104, opp0 := 419963207, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108286104, opp0 := 419963207, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_764 : DagTree := DagTree.split p2_ent_762 70438408312 p2_ent_763

private noncomputable def p2_ent_765 : DagTree :=
  DagTree.entry 104079373 420007938 70334349392 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p2_ent_766 : DagTree :=
  DagTree.entry 104079437 420007954 70334349472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273741, opp0 := 420073490, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273741, opp0 := 420073490, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 424202258, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 424202258, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 1493749778, next0 := 71408156832, footprint := 72, threats := ⟨206159216640, 2396160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 1493749778, next0 := 71408156832, footprint := 55, threats := ⟨3271569603, 5859295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69139484690, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69139484690, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_767 : DagTree := DagTree.split p2_ent_765 70438428765 p2_ent_766

private noncomputable def p2_sub_768 : DagTree := DagTree.split p2_sub_764 70438408632 p2_sub_767

private noncomputable def p2_ent_769 : DagTree :=
  DagTree.entry 104079449 420007942 70334349472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273753, opp0 := 420073478, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273753, opp0 := 420073478, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 424202246, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 424202246, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 1493749766, next0 := 71408156832, footprint := 72, threats := ⟨206159216640, 2396160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 1493749766, next0 := 71408156832, footprint := 55, threats := ⟨3271569603, 5859295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69139484678, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69139484678, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_770 : DagTree :=
  DagTree.entry 104083544 420003847 70334349472 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277848, opp0 := 420069383, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108277848, opp0 := 420069383, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 424198151, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 424198151, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 1493745671, next0 := 71408156832, footprint := 72, threats := ⟨206159216640, 2392064, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 1493745671, next0 := 71408156832, footprint := 55, threats := ⟨3271569603, 5863391, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2392064, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_771 : DagTree := DagTree.split p2_ent_769 70438428921 p2_ent_770

private noncomputable def p2_ent_772 : DagTree :=
  DagTree.entry 104079389 420073474 70334414944 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273693, opp0 := 420073538, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108273693, opp0 := 420073538, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1493815298, next0 := 71408156832, footprint := 72, threats := ⟨206159216640, 2396160, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1493815298, next0 := 71408156832, footprint := 55, threats := ⟨3271569603, 5859295, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2461696, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5793759, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_773 : DagTree :=
  DagTree.entry 104157188 419995651 70334414920 [(0, .toTable 0), (1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351492, opp0 := 69139472387, next0 := 139058085960, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108351492, opp0 := 69139472387, next0 := 139058085960, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_774 : DagTree :=
  DagTree.entry 104157204 419995659 70334414944 [(1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351508, opp0 := 69139472395, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108351508, opp0 := 69139472395, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_775 : DagTree := DagTree.split p2_ent_773 70438572108 p2_ent_774

private noncomputable def p2_sub_776 : DagTree := DagTree.split p2_ent_772 70438494333 p2_sub_775

private noncomputable def p2_sub_777 : DagTree := DagTree.split p2_sub_771 70438433016 p2_sub_776

private noncomputable def p2_sub_778 : DagTree := DagTree.split p2_sub_768 70438428909 p2_sub_777

noncomputable def p2_chunk_779 : DagTree := p2_sub_778

noncomputable def p2_node_780 : DagTree := DagTree.split p2_chunk_761 70438400120 p2_chunk_779

private noncomputable def p2_ent_781 : DagTree :=
  DagTree.entry 104157208 419995655 70334414944 [(1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351512, opp0 := 69139472391, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108351512, opp0 := 69139472391, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_782 : DagTree :=
  DagTree.entry 104157316 419995715 70334415112 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351620, opp0 := 419995971, next0 := 70338609672, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108351620, opp0 := 419995971, next0 := 70338609672, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_783 : DagTree := DagTree.split p2_ent_781 70438572152 p2_ent_782

private noncomputable def p2_ent_784 : DagTree :=
  DagTree.entry 104157332 419995723 70334415136 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351636, opp0 := 419995979, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108351636, opp0 := 419995979, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_785 : DagTree :=
  DagTree.entry 104157336 419995719 70334415136 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108351640, opp0 := 419995975, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108351640, opp0 := 419995975, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_786 : DagTree := DagTree.split p2_ent_784 70438572468 p2_ent_785

private noncomputable def p2_sub_787 : DagTree := DagTree.split p2_sub_783 70438572428 p2_sub_786

private noncomputable def p2_ent_788 : DagTree :=
  DagTree.entry 101974407 426246720 70338483208 [(0, .toTable 0)]

private noncomputable def p2_ent_789 : DagTree :=
  DagTree.entry 101974423 426246728 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978519, opp0 := 426247752, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975447, opp0 := 426250824, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101975447, opp0 := 426250824, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_790 : DagTree := DagTree.split p2_ent_788 70440457615 p2_ent_789

private noncomputable def p2_ent_791 : DagTree :=
  DagTree.entry 101974427 426246724 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978523, opp0 := 426247748, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_792 : DagTree :=
  DagTree.entry 101974429 426246722 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101978525, opp0 := 426247746, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34306, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221149, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_793 : DagTree :=
  DagTree.entry 101979738 426246533 70338488352 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996122, opp0 := 426254725, next0 := 70338512928, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996122, opp0 := 426254725, next0 := 70338512928, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p2_sub_794 : DagTree := DagTree.split p2_ent_792 70440457661 p2_ent_793

private noncomputable def p2_sub_795 : DagTree := DagTree.split p2_ent_791 70440457659 p2_sub_794

private noncomputable def p2_sub_796 : DagTree := DagTree.split p2_sub_790 70440457655 p2_sub_795

private noncomputable def p2_sub_797 : DagTree := DagTree.split p2_sub_787 70438572472 p2_sub_796

noncomputable def p2_chunk_798 : DagTree := p2_sub_797

private noncomputable def p2_ent_799 : DagTree :=
  DagTree.entry 101978562 426254337 70338494980 []

private noncomputable def p2_ent_800 : DagTree :=
  DagTree.entry 101978570 426254341 70338494992 []

private noncomputable def p2_sub_801 : DagTree := DagTree.split p2_ent_799 70440473542 p2_ent_800

private noncomputable def p2_ent_802 : DagTree :=
  DagTree.entry 101994694 426254593 70338511368 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 1499996417, next0 := 71412253704, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 1499996417, next0 := 71412253704, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_803 : DagTree :=
  DagTree.entry 101994710 426254601 70338511392 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 1499996425, next0 := 71412253728, footprint := 66, threats := ⟨206158430400, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 1499996425, next0 := 71412253728, footprint := 61, threats := ⟨3272355843, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_804 : DagTree := DagTree.split p2_ent_802 70440506062 p2_ent_803

private noncomputable def p2_sub_805 : DagTree := DagTree.split p2_sub_801 70440473562 p2_sub_804

private noncomputable def p2_ent_806 : DagTree :=
  DagTree.entry 101994714 426254597 70338511392 [(1, .toTable 2), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 1499996421, next0 := 71412253728, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 1499996421, next0 := 71412253728, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_807 : DagTree :=
  DagTree.entry 101995206 426287361 70338544648 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060742, opp0 := 426288385, next0 := 70338611208, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 102060742, opp0 := 426288385, next0 := 70338611208, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 426352897, next0 := 70338611208, footprint := 96, threats := ⟨209379655680, 6389760, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 426352897, next0 := 70338611208, footprint := 31, threats := ⟨51130563, 1865695, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 1500029185, next0 := 71412287496, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 1500029185, next0 := 71412287496, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_808 : DagTree := DagTree.split p2_ent_806 70440506106 p2_ent_807

private noncomputable def p2_ent_809 : DagTree :=
  DagTree.entry 101995222 426287369 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060758, opp0 := 426288393, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 102060758, opp0 := 426288393, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 426352905, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6389760, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 426352905, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1865695, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 1500029193, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 1500029193, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_810 : DagTree :=
  DagTree.entry 101995226 426287365 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060762, opp0 := 426288389, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6324224, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 102060762, opp0 := 426288389, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1931231, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 426352901, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 6389760, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 426352901, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 1865695, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 1500029189, next0 := 71412287520, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 1500029189, next0 := 71412287520, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_811 : DagTree :=
  DagTree.entry 102027462 426255105 70338544648 []

private noncomputable def p2_sub_812 : DagTree := DagTree.split p2_ent_810 70440539898 p2_ent_811

private noncomputable def p2_sub_813 : DagTree := DagTree.split p2_ent_809 70440539894 p2_sub_812

private noncomputable def p2_sub_814 : DagTree := DagTree.split p2_sub_808 70440539854 p2_sub_813

private noncomputable def p2_sub_815 : DagTree := DagTree.split p2_sub_805 70440506102 p2_sub_814

noncomputable def p2_chunk_816 : DagTree := p2_sub_815

noncomputable def p2_node_817 : DagTree := DagTree.split p2_chunk_798 70440468090 p2_chunk_816

noncomputable def p2_node_818 : DagTree := DagTree.split p2_node_780 70438572148 p2_node_817

private noncomputable def p2_ent_819 : DagTree :=
  DagTree.entry 102027478 426255113 70338544672 []

private noncomputable def p2_ent_820 : DagTree :=
  DagTree.entry 102027482 426255109 70338544672 []

private noncomputable def p2_sub_821 : DagTree := DagTree.split p2_ent_819 70440572150 p2_ent_820

private noncomputable def p2_ent_822 : DagTree :=
  DagTree.entry 104079373 424169474 70338510928 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079437, opp0 := 424169490, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079437, opp0 := 424169490, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 424169538, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1497911298, next0 := 71412252768, footprint := 66, threats := ⟨206158430400, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 1497911298, next0 := 71412252768, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_823 : DagTree :=
  DagTree.entry 104079389 424202242 70338543712 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144925, opp0 := 424202306, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104144925, opp0 := 424202306, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 4259840, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 424267778, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 3995615, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1497944066, next0 := 71412285600, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 1497944066, next0 := 71412285600, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_824 : DagTree := DagTree.split p2_ent_822 70442590301 p2_ent_823

private noncomputable def p2_sub_825 : DagTree := DagTree.split p2_sub_821 70440572154 p2_sub_824

private noncomputable def p2_ent_826 : DagTree :=
  DagTree.entry 104112149 424169482 70338543712 [(5, .toTable 5)]

private noncomputable def p2_ent_827 : DagTree :=
  DagTree.entry 104112277 424169546 70338543904 [(5, .toTable 5)]

private noncomputable def p2_sub_828 : DagTree := DagTree.split p2_ent_826 70442655861 p2_ent_827

private noncomputable def p2_ent_829 : DagTree :=
  DagTree.entry 104112789 424169802 70338544672 []

private noncomputable def p2_ent_830 : DagTree :=
  DagTree.entry 104124440 424157191 70338543712 [(5, .toTable 5)]

private noncomputable def p2_ent_831 : DagTree :=
  DagTree.entry 108273813 420008010 70338543904 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68827750549, opp0 := 420073546, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108339349, opp0 := 69139484746, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108339349, opp0 := 69139484746, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_832 : DagTree := DagTree.split p2_ent_830 70442668152 p2_ent_831

private noncomputable def p2_sub_833 : DagTree := DagTree.split p2_ent_829 70442657461 p2_sub_832

private noncomputable def p2_sub_834 : DagTree := DagTree.split p2_sub_828 70442656181 p2_sub_833

private noncomputable def p2_sub_835 : DagTree := DagTree.split p2_sub_825 70442623101 p2_sub_834

noncomputable def p2_chunk_836 : DagTree := p2_sub_835

private noncomputable def p2_ent_837 : DagTree :=
  DagTree.entry 108343304 420003847 70338609232 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343368, opp0 := 420003863, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108343368, opp0 := 420003863, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343320, opp0 := 420003911, next0 := 70338609312, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 108343320, opp0 := 420003911, next0 := 70338609312, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343320, opp0 := 69139480583, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 108343320, opp0 := 69139480583, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_838 : DagTree :=
  DagTree.entry 136053142 387973193 70334288416 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 392167497, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 65544, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 392167497, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1461715017, next0 := 140127506976, footprint := 12, threats := ⟨798720, 536649, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855529878, opp0 := 1461715017, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7718806, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p2_sub_839 : DagTree := DagTree.split p2_ent_837 70446952536 p2_ent_838

private noncomputable def p2_ent_840 : DagTree :=
  DagTree.entry 136053518 387973313 70334288912 [(0, .toTable 1)]

private noncomputable def p2_ent_841 : DagTree :=
  DagTree.entry 136054166 387973705 70334289952 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 392168009, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65544, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 392168009, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1461715529, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536649, 4096, 98816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855530902, opp0 := 1461715529, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718806, 794819, 6292504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p2_sub_842 : DagTree := DagTree.split p2_ent_840 70470342430 p2_ent_841

private noncomputable def p2_sub_843 : DagTree := DagTree.split p2_sub_839 70470341558 p2_sub_842

private noncomputable def p2_ent_844 : DagTree :=
  DagTree.entry 136054542 387973329 70334289952 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 392167633, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 392167633, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1461715153, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536769, 4225, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855531278, opp0 := 1461715153, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718686, 794690, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248846, opp0 := 69107450065, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248846, opp0 := 69107450065, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_845 : DagTree :=
  DagTree.entry 136054554 387973317 70334289952 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 392167621, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 392167621, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1461715141, next0 := 140127508512, footprint := 12, threats := ⟨798720, 536769, 4225, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68855531290, opp0 := 1461715141, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7718686, 794690, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_846 : DagTree := DagTree.split p2_ent_844 70470344494 p2_ent_845

private noncomputable def p2_ent_847 : DagTree :=
  DagTree.entry 136056986 387973189 70334292256 [(2, .toTable 6)]

private noncomputable def p2_ent_848 : DagTree :=
  DagTree.entry 136102102 392179721 70338543904 []

private noncomputable def p2_ent_849 : DagTree :=
  DagTree.entry 136134747 392212484 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 392212612, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855611483, opp0 := 392212612, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 1465954308, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 1465954308, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136134875, opp0 := 69111689220, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136134875, opp0 := 69111689220, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_850 : DagTree := DagTree.split p2_ent_848 70474646006 p2_ent_849

private noncomputable def p2_sub_851 : DagTree := DagTree.split p2_ent_847 70470349242 p2_sub_850

private noncomputable def p2_sub_852 : DagTree := DagTree.split p2_sub_846 70470344506 p2_sub_851

private noncomputable def p2_sub_853 : DagTree := DagTree.split p2_sub_843 70470344118 p2_sub_852

noncomputable def p2_chunk_854 : DagTree := p2_sub_853

noncomputable def p2_node_855 : DagTree := DagTree.split p2_chunk_836 70446817717 p2_chunk_854

private noncomputable def p2_ent_856 : DagTree :=
  DagTree.entry 136167507 392179724 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 392179852, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855644243, opp0 := 392179852, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 1465921548, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283651155, opp0 := 1465921548, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136167635, opp0 := 69111656460, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136167635, opp0 := 69111656460, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_857 : DagTree :=
  DagTree.entry 136167514 392179717 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 392179845, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68855644250, opp0 := 392179845, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 1465921541, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 1465921541, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136167642, opp0 := 69111656453, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136167642, opp0 := 69111656453, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_858 : DagTree := DagTree.split p2_ent_856 70474776819 p2_ent_857

private noncomputable def p2_ent_859 : DagTree :=
  DagTree.entry 168583491 355504768 70334350340 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p2_ent_860 : DagTree :=
  DagTree.entry 169087040 354942976 70334292097 []

private noncomputable def p2_sub_861 : DagTree := DagTree.split p2_ent_859 70502933831 p2_ent_860

private noncomputable def p2_sub_862 : DagTree := DagTree.split p2_sub_858 70474776826 p2_sub_861

private noncomputable def p2_ent_863 : DagTree :=
  DagTree.entry 171188608 352849985 70334300674 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_864 : DagTree :=
  DagTree.entry 171188612 352849987 70334300680 []

private noncomputable def p2_sub_865 : DagTree := DagTree.split p2_ent_863 70505489282 p2_ent_864

private noncomputable def p2_ent_866 : DagTree :=
  DagTree.entry 171189120 352866369 70334317570 []

private noncomputable def p2_ent_867 : DagTree :=
  DagTree.entry 171204992 352850497 70334317570 [(1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_868 : DagTree :=
  DagTree.entry 171204994 352883265 70334350340 []

private noncomputable def p2_sub_869 : DagTree := DagTree.split p2_ent_867 70505522562 p2_ent_868

private noncomputable def p2_sub_870 : DagTree := DagTree.split p2_ent_866 70505506690 p2_sub_869

private noncomputable def p2_sub_871 : DagTree := DagTree.split p2_sub_865 70505489292 p2_sub_870

private noncomputable def p2_sub_872 : DagTree := DagTree.split p2_sub_862 70503379137 p2_sub_871

noncomputable def p2_chunk_873 : DagTree := p2_sub_872

private noncomputable def p2_ent_874 : DagTree :=
  DagTree.entry 171237760 352851521 70334351362 []

private noncomputable def p2_ent_875 : DagTree :=
  DagTree.entry 171188610 357044289 70338494980 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 0), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 171204994, opp0 := 69076521025, next0 := 139057988100, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 171204994, opp0 := 69076521025, next0 := 139057988100, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_876 : DagTree := DagTree.split p2_ent_874 70505589122 p2_ent_875

private noncomputable def p2_ent_877 : DagTree :=
  DagTree.entry 171189122 357060673 70338511876 []

private noncomputable def p2_ent_878 : DagTree :=
  DagTree.entry 171204994 357044801 70338511876 []

private noncomputable def p2_sub_879 : DagTree := DagTree.split p2_ent_877 70509700998 p2_ent_878

private noncomputable def p2_sub_880 : DagTree := DagTree.split p2_sub_876 70509683590 p2_sub_879

private noncomputable def p2_ent_881 : DagTree :=
  DagTree.entry 175383168 352850241 70338495490 [(0, .toTable 0), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859904, opp0 := 352851265, next0 := 139057973250, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859904, opp0 := 352851265, next0 := 139057973250, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384192, opp0 := 69072326977, next0 := 139057973250, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384192, opp0 := 69072326977, next0 := 139057973250, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_882 : DagTree :=
  DagTree.entry 175383172 352850243 70338495496 [(0, .toTable 1), (1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894859908, opp0 := 352851267, next0 := 139057973256, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894859908, opp0 := 352851267, next0 := 139057973256, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384196, opp0 := 69072326979, next0 := 139057973256, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384196, opp0 := 69072326979, next0 := 139057973256, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_883 : DagTree := DagTree.split p2_ent_881 70513878658 p2_ent_882

private noncomputable def p2_ent_884 : DagTree :=
  DagTree.entry 175384196 352850251 70338496528 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68894860932, opp0 := 352850267, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68894860932, opp0 := 352850267, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 175384212, opp0 := 69072326987, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 175384212, opp0 := 69072326987, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_885 : DagTree :=
  DagTree.entry 218931349 309350474 70338543904 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218996885, opp0 := 309350730, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218996885, opp0 := 309350730, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 309416010, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4259840, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 309416010, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 3995615, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 1383092298, next0 := 71412285984, footprint := 68, threats := ⟨206158442496, 8, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 1383092298, next0 := 71412285984, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218931605, opp0 := 69028827210, next0 := 139058020896, footprint := 36, threats := ⟨3221237760, 65544, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 218931605, opp0 := 69028827210, next0 := 139058020896, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_886 : DagTree :=
  DagTree.entry 235667712 286261440 70332191233 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 1 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235671808, opp0 := 69005738176, next0 := 139051672065, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 235671808, opp0 := 69005738176, next0 := 139051672065, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_887 : DagTree := DagTree.split p2_ent_885 70557475253 p2_ent_886

private noncomputable def p2_sub_888 : DagTree := DagTree.split p2_ent_884 70513880724 p2_sub_887

private noncomputable def p2_sub_889 : DagTree := DagTree.split p2_sub_883 70513878668 p2_sub_888

private noncomputable def p2_sub_890 : DagTree := DagTree.split p2_sub_880 70509716870 p2_sub_889

noncomputable def p2_chunk_891 : DagTree := p2_sub_890

noncomputable def p2_node_892 : DagTree := DagTree.split p2_chunk_873 70505555334 p2_chunk_891

noncomputable def p2_node_893 : DagTree := DagTree.split p2_node_855 70474744059 p2_node_892

noncomputable def p2_node_894 : DagTree := DagTree.split p2_node_818 70440572110 p2_node_893

noncomputable def p2_node_895 : DagTree := DagTree.split p2_node_745 70436377798 p2_node_894

private noncomputable def p2_ent_896 : DagTree :=
  DagTree.entry 235668736 286261952 70332192769 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 5), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672832, opp0 := 69005738688, next0 := 139051673601, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 235672832, opp0 := 69005738688, next0 := 139051673601, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_897 : DagTree :=
  DagTree.entry 236191746 285737025 70332190852 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195842, opp0 := 285737029, next0 := 70332194952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236195842, opp0 := 285737029, next0 := 70332194952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236191750, opp0 := 285741121, next0 := 70332194952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236191750, opp0 := 285741121, next0 := 70332194952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195842, opp0 := 1359478849, next0 := 71405936772, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 236195842, opp0 := 1359478849, next0 := 71405936772, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195842, opp0 := 69005213761, next0 := 139051671684, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 236195842, opp0 := 69005213761, next0 := 139051671684, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_898 : DagTree := DagTree.split p2_ent_896 70567861505 p2_ent_897

private noncomputable def p2_ent_899 : DagTree :=
  DagTree.entry 236204040 285736983 70332203104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236220424, opp0 := 285737047, next0 := 70332219552, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236220424, opp0 := 285737047, next0 := 70332219552, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_900 : DagTree :=
  DagTree.entry 235667584 288358464 70334288129 [(0, .toTable 2), (1, .toTable 5), (3, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p2_sub_901 : DagTree := DagTree.split p2_ent_899 70568407144 p2_ent_900

private noncomputable def p2_sub_902 : DagTree := DagTree.split p2_sub_898 70568382598 p2_sub_901

private noncomputable def p2_ent_903 : DagTree :=
  DagTree.entry 235667713 288358592 70334288386 [(0, .toTable 1), (1, .toTable 5), (2, .toTable 1), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toTable 1)]

private noncomputable def p2_ent_904 : DagTree :=
  DagTree.entry 235668225 288358594 70334288900 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_905 : DagTree := DagTree.split p2_ent_903 70569956099 p2_ent_904

private noncomputable def p2_ent_906 : DagTree :=
  DagTree.entry 235668233 288358598 70334288912 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_ent_907 : DagTree :=
  DagTree.entry 235668229 288359618 70334289928 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239862533, opp0 := 288363714, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239862533, opp0 := 288363714, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672325, opp0 := 292553922, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672325, opp0 := 292553922, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672325, opp0 := 1362101442, next0 := 71408035848, footprint := 72, threats := ⟨206159216640, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235672325, opp0 := 1362101442, next0 := 71408035848, footprint := 55, threats := ⟨3271569603, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672325, opp0 := 69007836354, next0 := 139053770760, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235672325, opp0 := 69007836354, next0 := 139053770760, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_908 : DagTree := DagTree.split p2_ent_906 70569957145 p2_ent_907

private noncomputable def p2_sub_909 : DagTree := DagTree.split p2_sub_905 70569957125 p2_sub_908

private noncomputable def p2_sub_910 : DagTree := DagTree.split p2_sub_902 70569955713 p2_sub_909

noncomputable def p2_chunk_911 : DagTree := p2_sub_910

private noncomputable def p2_ent_912 : DagTree :=
  DagTree.entry 235668245 288359626 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239862549, opp0 := 288363722, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239862549, opp0 := 288363722, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672341, opp0 := 292553930, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672341, opp0 := 292553930, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672341, opp0 := 1362101450, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235672341, opp0 := 1362101450, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672341, opp0 := 69007836362, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235672341, opp0 := 69007836362, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_913 : DagTree :=
  DagTree.entry 235668249 288359622 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672345, opp0 := 292553926, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672345, opp0 := 292553926, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672345, opp0 := 1362101446, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235672345, opp0 := 1362101446, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672345, opp0 := 69007836358, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235672345, opp0 := 69007836358, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_914 : DagTree := DagTree.split p2_ent_912 70569958197 p2_ent_913

private noncomputable def p2_ent_915 : DagTree :=
  DagTree.entry 235669257 288358614 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235673353, opp0 := 292552918, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235673353, opp0 := 292552918, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235673353, opp0 := 1362100438, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235673353, opp0 := 1362100438, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235673353, opp0 := 69007835350, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235673353, opp0 := 69007835350, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_916 : DagTree :=
  DagTree.entry 235668225 288362688 70334292994 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239862529, opp0 := 288363712, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239862529, opp0 := 288363712, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 292556992, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 292556992, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_917 : DagTree := DagTree.split p2_ent_915 70569959209 p2_ent_916

private noncomputable def p2_sub_918 : DagTree := DagTree.split p2_sub_914 70569958201 p2_sub_917

private noncomputable def p2_ent_919 : DagTree :=
  DagTree.entry 235671680 288358465 70334292226 [(2, .toTable 0)]

private noncomputable def p2_ent_920 : DagTree :=
  DagTree.entry 235671682 288366657 70334300420 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 5), (5, .toTable 3), (6, .toTable 0)]

private noncomputable def p2_sub_921 : DagTree := DagTree.split p2_ent_919 70569963906 p2_ent_920

private noncomputable def p2_ent_922 : DagTree :=
  DagTree.entry 235671690 288366661 70334300432 [(0, .toTable 3), (1, .toTable 2), (2, .toTable 1), (3, .toTable 5), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_ent_923 : DagTree :=
  DagTree.entry 235671686 288366913 70334300680 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 3), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68955148422, opp0 := 292561217, next0 := 139057971720, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68955148422, opp0 := 292561217, next0 := 139057971720, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865990, opp0 := 69007843649, next0 := 139057971720, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 239865990, opp0 := 69007843649, next0 := 139057971720, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_924 : DagTree :=
  DagTree.entry 235671702 288366921 70334300704 [(1, .toTable 3), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68955148438, opp0 := 292561225, next0 := 139057971744, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68955148438, opp0 := 292561225, next0 := 139057971744, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866006, opp0 := 69007843657, next0 := 139057971744, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 239866006, opp0 := 69007843657, next0 := 139057971744, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_925 : DagTree := DagTree.split p2_ent_923 70569972366 p2_ent_924

private noncomputable def p2_sub_926 : DagTree := DagTree.split p2_ent_922 70569972122 p2_sub_925

private noncomputable def p2_sub_927 : DagTree := DagTree.split p2_sub_921 70569972102 p2_sub_926

private noncomputable def p2_sub_928 : DagTree := DagTree.split p2_sub_918 70569961219 p2_sub_927

noncomputable def p2_chunk_929 : DagTree := p2_sub_928

noncomputable def p2_node_930 : DagTree := DagTree.split p2_chunk_911 70569958157 p2_chunk_929

private noncomputable def p2_ent_931 : DagTree :=
  DagTree.entry 235671694 288367425 70334301200 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_932 : DagTree :=
  DagTree.entry 235671686 288383041 70334316808 [(0, .toTable 2), (1, .toTable 3), (2, .toTable 2), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68955148422, opp0 := 292577345, next0 := 139057987848, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68955148422, opp0 := 292577345, next0 := 139057987848, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_933 : DagTree := DagTree.split p2_ent_931 70569972894 p2_ent_932

private noncomputable def p2_ent_934 : DagTree :=
  DagTree.entry 235671946 288383045 70334317072 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866250, opp0 := 288383061, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239866250, opp0 := 288383061, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235671962, opp0 := 292577349, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235671962, opp0 := 292577349, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235671962, opp0 := 1362124869, next0 := 71408058912, footprint := 72, threats := ⟨206159216640, 262144, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235671962, opp0 := 1362124869, next0 := 71408058912, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235671962, opp0 := 69007859781, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 262144, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235671962, opp0 := 69007859781, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_935 : DagTree :=
  DagTree.entry 235684609 288370880 70334317570 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239878913, opp0 := 288371904, next0 := 70338512898, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239878913, opp0 := 288371904, next0 := 70338512898, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235685633, opp0 := 292565184, next0 := 70338512898, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235685633, opp0 := 292565184, next0 := 70338512898, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_936 : DagTree := DagTree.split p2_ent_934 70569989018 p2_ent_935

private noncomputable def p2_sub_937 : DagTree := DagTree.split p2_sub_933 70569988494 p2_sub_936

private noncomputable def p2_ent_938 : DagTree :=
  DagTree.entry 235688074 288366917 70334317072 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239882378, opp0 := 288366933, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239882378, opp0 := 288366933, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235688090, opp0 := 292561221, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235688090, opp0 := 292561221, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235688090, opp0 := 1362108741, next0 := 71408058912, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235688090, opp0 := 1362108741, next0 := 71408058912, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235688090, opp0 := 69007843653, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235688090, opp0 := 69007843653, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_939 : DagTree :=
  DagTree.entry 235704454 288383049 70334349584 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 5), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_sub_940 : DagTree := DagTree.split p2_ent_938 70570005146 p2_ent_939

private noncomputable def p2_ent_941 : DagTree :=
  DagTree.entry 235704470 288383305 70334349856 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239898774, opp0 := 288448841, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239898774, opp0 := 288448841, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235770006, opp0 := 292577609, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235770006, opp0 := 292577609, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235770006, opp0 := 1362125129, next0 := 71408157216, footprint := 72, threats := ⟨206159216640, 262144, 0, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235770006, opp0 := 1362125129, next0 := 71408157216, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235770006, opp0 := 69007860041, next0 := 139053892128, footprint := 40, threats := ⟨3222011904, 262144, 0, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235770006, opp0 := 69007860041, next0 := 139053892128, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_942 : DagTree :=
  DagTree.entry 235737222 288415809 70334415112 [(0, .toTable 3), (1, .toTable 3), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68955213958, opp0 := 292610113, next0 := 139058086152, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68955213958, opp0 := 292610113, next0 := 139058086152, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p2_ent_943 : DagTree :=
  DagTree.entry 235737482 288415813 70334415376 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931786, opp0 := 288415829, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239931786, opp0 := 288415829, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235737498, opp0 := 292610117, next0 := 70338609696, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235737498, opp0 := 292610117, next0 := 70338609696, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235737498, opp0 := 1362157637, next0 := 71408157216, footprint := 72, threats := ⟨206159216640, 262144, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 235737498, opp0 := 1362157637, next0 := 71408157216, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235737498, opp0 := 69007892549, next0 := 139053892128, footprint := 40, threats := ⟨3222011904, 262144, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235737498, opp0 := 69007892549, next0 := 139053892128, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_944 : DagTree := DagTree.split p2_ent_942 70570152334 p2_ent_943

private noncomputable def p2_sub_945 : DagTree := DagTree.split p2_ent_941 70570054326 p2_sub_944

private noncomputable def p2_sub_946 : DagTree := DagTree.split p2_sub_940 70570054038 p2_sub_945

private noncomputable def p2_sub_947 : DagTree := DagTree.split p2_sub_937 70570002179 p2_sub_946

noncomputable def p2_chunk_948 : DagTree := p2_sub_947

private noncomputable def p2_ent_949 : DagTree :=
  DagTree.entry 236192128 287834177 70334288386 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386432, opp0 := 287838273, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240386432, opp0 := 287838273, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 292028481, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 292028481, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 1361576001, next0 := 71408034306, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 1361576001, next0 := 71408034306, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 69007310913, next0 := 139053769218, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 69007310913, next0 := 139053769218, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_950 : DagTree :=
  DagTree.entry 236192132 287834179 70334288392 [(0, .toTable 5), (1, .toTable 2), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386436, opp0 := 287838275, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240386436, opp0 := 287838275, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196228, opp0 := 292028483, next0 := 70338486792, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196228, opp0 := 292028483, next0 := 70338486792, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196228, opp0 := 1361576003, next0 := 71408034312, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196228, opp0 := 1361576003, next0 := 71408034312, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196228, opp0 := 69007310915, next0 := 139053769224, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196228, opp0 := 69007310915, next0 := 139053769224, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_951 : DagTree := DagTree.split p2_ent_949 70570480514 p2_ent_950

private noncomputable def p2_ent_952 : DagTree :=
  DagTree.entry 236192130 287834689 70334288900 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_ent_953 : DagTree :=
  DagTree.entry 236192138 287834693 70334288912 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_954 : DagTree := DagTree.split p2_ent_952 70570481030 p2_ent_953

private noncomputable def p2_sub_955 : DagTree := DagTree.split p2_sub_951 70570480524 p2_sub_954

private noncomputable def p2_ent_956 : DagTree :=
  DagTree.entry 236192134 287835713 70334289928 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386438, opp0 := 287839809, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240386438, opp0 := 287839809, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196230, opp0 := 292030017, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196230, opp0 := 292030017, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196230, opp0 := 1361577537, next0 := 71408035848, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196230, opp0 := 1361577537, next0 := 71408035848, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196230, opp0 := 69007312449, next0 := 139053770760, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196230, opp0 := 69007312449, next0 := 139053770760, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_957 : DagTree :=
  DagTree.entry 236192150 287835721 70334289952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386454, opp0 := 287839817, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240386454, opp0 := 287839817, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196246, opp0 := 292030025, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196246, opp0 := 292030025, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196246, opp0 := 1361577545, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196246, opp0 := 1361577545, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196246, opp0 := 69007312457, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196246, opp0 := 69007312457, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_958 : DagTree := DagTree.split p2_ent_956 70570482062 p2_ent_957

private noncomputable def p2_ent_959 : DagTree :=
  DagTree.entry 236192154 287835717 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196250, opp0 := 292030021, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196250, opp0 := 292030021, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196250, opp0 := 1361577541, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236196250, opp0 := 1361577541, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196250, opp0 := 69007312453, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196250, opp0 := 69007312453, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_960 : DagTree :=
  DagTree.entry 236193162 287834709 70334289952 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236197258, opp0 := 292029013, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236197258, opp0 := 292029013, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236197258, opp0 := 1361576533, next0 := 71408035872, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236197258, opp0 := 1361576533, next0 := 71408035872, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236197258, opp0 := 69007311445, next0 := 139053770784, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236197258, opp0 := 69007311445, next0 := 139053770784, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_961 : DagTree :=
  DagTree.entry 236196228 287834691 70334293000 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390532, opp0 := 287835715, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240390532, opp0 := 287835715, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236197252, opp0 := 292028995, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236197252, opp0 := 292028995, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 36))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p2_sub_962 : DagTree := DagTree.split p2_ent_960 70570483114 p2_ent_961

private noncomputable def p2_sub_963 : DagTree := DagTree.split p2_ent_959 70570482106 p2_sub_962

private noncomputable def p2_sub_964 : DagTree := DagTree.split p2_sub_958 70570482102 p2_sub_963

private noncomputable def p2_sub_965 : DagTree := DagTree.split p2_sub_955 70570481050 p2_sub_964

noncomputable def p2_chunk_966 : DagTree := p2_sub_965

noncomputable def p2_node_967 : DagTree := DagTree.split p2_chunk_948 70570152858 p2_chunk_966

noncomputable def p2_node_968 : DagTree := DagTree.split p2_node_930 70569972406 p2_node_967

private noncomputable def p2_ent_969 : DagTree :=
  DagTree.entry 236204040 287834119 70334300240 [(1, .toTable 2)]

private noncomputable def p2_ent_970 : DagTree :=
  DagTree.entry 236212227 287842380 70334316688 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240406531, opp0 := 287842396, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240406531, opp0 := 287842396, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212243, opp0 := 292036684, next0 := 70338511008, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236212243, opp0 := 292036684, next0 := 70338511008, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212243, opp0 := 1361584204, next0 := 71408058528, footprint := 72, threats := ⟨206159216640, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 236212243, opp0 := 1361584204, next0 := 71408058528, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212243, opp0 := 69007319116, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236212243, opp0 := 69007319116, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_971 : DagTree := DagTree.split p2_ent_969 70570504280 p2_ent_970

private noncomputable def p2_ent_972 : DagTree :=
  DagTree.entry 236220424 287834183 70334316688 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_973 : DagTree :=
  DagTree.entry 238288898 285737153 70334288132 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p2_sub_974 : DagTree := DagTree.split p2_ent_972 70570537112 p2_ent_973

private noncomputable def p2_sub_975 : DagTree := DagTree.split p2_sub_971 70570528915 p2_sub_974

private noncomputable def p2_ent_976 : DagTree :=
  DagTree.entry 238289152 285741248 70334292481 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (1, .toMirror 6), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68957765888, opp0 := 289935552, next0 := 139057963521, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 68957765888, opp0 := 289935552, next0 := 139057963521, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p2_ent_977 : DagTree :=
  DagTree.entry 235668225 292552896 70338483202 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672321, opp0 := 292553920, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672321, opp0 := 292553920, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 292556992, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 292556992, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 1366294720, next0 := 71412226050, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 1366294720, next0 := 71412226050, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 69012029632, next0 := 139057960962, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 69012029632, next0 := 139057960962, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_978 : DagTree := DagTree.split p2_ent_976 70572581633 p2_ent_977

private noncomputable def p2_ent_979 : DagTree :=
  DagTree.entry 235668229 292552898 70338483208 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672325, opp0 := 292553922, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672325, opp0 := 292553922, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669253, opp0 := 292556994, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235669253, opp0 := 292556994, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669253, opp0 := 1366294722, next0 := 71412226056, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 235669253, opp0 := 1366294722, next0 := 71412226056, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669253, opp0 := 69012029634, next0 := 139057960968, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 235669253, opp0 := 69012029634, next0 := 139057960968, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_980 : DagTree :=
  DagTree.entry 235668245 292552906 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672341, opp0 := 292553930, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672341, opp0 := 292553930, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669269, opp0 := 292557002, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235669269, opp0 := 292557002, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669269, opp0 := 1366294730, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 235669269, opp0 := 1366294730, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669269, opp0 := 69012029642, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 235669269, opp0 := 69012029642, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_981 : DagTree :=
  DagTree.entry 235668249 292552902 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672345, opp0 := 292553926, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 235672345, opp0 := 292553926, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669273, opp0 := 1366294726, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 235669273, opp0 := 1366294726, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669273, opp0 := 69012029638, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 235669273, opp0 := 69012029638, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_982 : DagTree := DagTree.split p2_ent_980 70574151477 p2_ent_981

private noncomputable def p2_sub_983 : DagTree := DagTree.split p2_ent_979 70574151437 p2_sub_982

private noncomputable def p2_sub_984 : DagTree := DagTree.split p2_sub_978 70574151427 p2_sub_983

private noncomputable def p2_sub_985 : DagTree := DagTree.split p2_sub_975 70572577030 p2_sub_984

noncomputable def p2_chunk_986 : DagTree := p2_sub_985

private noncomputable def p2_ent_987 : DagTree :=
  DagTree.entry 236192128 292028480 70338482689 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 292028481, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 292028481, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 292032576, next0 := 70338486786, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 292032576, next0 := 70338486786, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1365770304, next0 := 71412224514, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 1365770304, next0 := 71412224514, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69011505216, next0 := 139057959426, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69011505216, next0 := 139057959426, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_988 : DagTree :=
  DagTree.entry 236192129 292028992 70338483202 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196225, opp0 := 292030016, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196225, opp0 := 292030016, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193153, opp0 := 292033088, next0 := 70338488322, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193153, opp0 := 292033088, next0 := 70338488322, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193153, opp0 := 1365770816, next0 := 71412226050, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193153, opp0 := 1365770816, next0 := 71412226050, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193153, opp0 := 69011505728, next0 := 139057960962, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193153, opp0 := 69011505728, next0 := 139057960962, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_989 : DagTree := DagTree.split p2_ent_987 70574674817 p2_ent_988

private noncomputable def p2_ent_990 : DagTree :=
  DagTree.entry 236192133 292028994 70338483208 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196229, opp0 := 292030018, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196229, opp0 := 292030018, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193157, opp0 := 292033090, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193157, opp0 := 292033090, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193157, opp0 := 1365770818, next0 := 71412226056, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193157, opp0 := 1365770818, next0 := 71412226056, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193157, opp0 := 69011505730, next0 := 139057960968, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193157, opp0 := 69011505730, next0 := 139057960968, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_991 : DagTree :=
  DagTree.entry 236192134 292028993 70338483208 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196230, opp0 := 292030017, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196230, opp0 := 292030017, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193158, opp0 := 292033089, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193158, opp0 := 292033089, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193158, opp0 := 1365770817, next0 := 71412226056, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193158, opp0 := 1365770817, next0 := 71412226056, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193158, opp0 := 69011505729, next0 := 139057960968, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193158, opp0 := 69011505729, next0 := 139057960968, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_992 : DagTree := DagTree.split p2_ent_990 70574675341 p2_ent_991

private noncomputable def p2_sub_993 : DagTree := DagTree.split p2_sub_989 70574675331 p2_sub_992

private noncomputable def p2_ent_994 : DagTree :=
  DagTree.entry 236192149 292029002 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196245, opp0 := 292030026, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196245, opp0 := 292030026, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193173, opp0 := 292033098, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193173, opp0 := 292033098, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193173, opp0 := 1365770826, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193173, opp0 := 1365770826, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193173, opp0 := 69011505738, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193173, opp0 := 69011505738, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_995 : DagTree :=
  DagTree.entry 236192150 292029001 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196246, opp0 := 292030025, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196246, opp0 := 292030025, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193174, opp0 := 292033097, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193174, opp0 := 292033097, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193174, opp0 := 1365770825, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193174, opp0 := 1365770825, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193174, opp0 := 69011505737, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193174, opp0 := 69011505737, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_996 : DagTree := DagTree.split p2_ent_994 70574675381 p2_ent_995

private noncomputable def p2_ent_997 : DagTree :=
  DagTree.entry 236192154 292028997 70338483232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196250, opp0 := 292030021, next0 := 70338488352, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236196250, opp0 := 292030021, next0 := 70338488352, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193178, opp0 := 1365770821, next0 := 71412226080, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193178, opp0 := 1365770821, next0 := 71412226080, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193178, opp0 := 69011505733, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 65536, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193178, opp0 := 69011505733, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_998 : DagTree :=
  DagTree.entry 236193410 292028737 70338484228 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236197506, opp0 := 292028741, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236197506, opp0 := 292028741, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193414, opp0 := 292032833, next0 := 70338488328, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 236193414, opp0 := 292032833, next0 := 70338488328, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193414, opp0 := 1365770561, next0 := 71412226056, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 236193414, opp0 := 1365770561, next0 := 71412226056, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236193414, opp0 := 69011505473, next0 := 139057960968, footprint := 36, threats := ⟨3221237760, 65536, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236193414, opp0 := 69011505473, next0 := 139057960968, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_999 : DagTree :=
  DagTree.entry 238293636 289939779 70338495496 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 36))), (1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p2_sub_1000 : DagTree := DagTree.split p2_ent_998 70574677638 p2_ent_999

private noncomputable def p2_sub_1001 : DagTree := DagTree.split p2_ent_997 70574675386 p2_sub_1000

private noncomputable def p2_sub_1002 : DagTree := DagTree.split p2_sub_996 70574675382 p2_sub_1001

private noncomputable def p2_sub_1003 : DagTree := DagTree.split p2_sub_993 70574675342 p2_sub_1002

noncomputable def p2_chunk_1004 : DagTree := p2_sub_1003

noncomputable def p2_node_1005 : DagTree := DagTree.split p2_chunk_986 70574151481 p2_chunk_1004

private noncomputable def p2_ent_1006 : DagTree :=
  DagTree.entry 238293652 289939787 70338495520 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_1007 : DagTree :=
  DagTree.entry 238293656 289939783 70338495520 [(1, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p2_sub_1008 : DagTree := DagTree.split p2_ent_1006 70576789172 p2_ent_1007

private noncomputable def p2_ent_1009 : DagTree :=
  DagTree.entry 239861888 288358465 70338482434 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865984, opp0 := 69007835201, next0 := 139057963266, footprint := 34, threats := ⟨3221225664, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 239865984, opp0 := 69007835201, next0 := 139057963266, footprint := 93, threats := ⟨206209560579, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1010 : DagTree :=
  DagTree.entry 239861892 288358467 70338482440 [(0, .toTable 5), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_1011 : DagTree := DagTree.split p2_ent_1009 70578344322 p2_ent_1010

private noncomputable def p2_sub_1012 : DagTree := DagTree.split p2_sub_1008 70576789176 p2_sub_1011

private noncomputable def p2_ent_1013 : DagTree :=
  DagTree.entry 239865994 288366677 70338494752 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239882378, opp0 := 288366933, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239882378, opp0 := 288366933, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866250, opp0 := 288383061, next0 := 70338511392, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 239866250, opp0 := 288383061, next0 := 70338511392, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362108501, next0 := 71412236832, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 239866250, opp0 := 1362108501, next0 := 71412236832, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p2_ent_1014 : DagTree :=
  DagTree.entry 239866006 288367433 70338495520 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68959342742, opp0 := 288368457, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 68959342742, opp0 := 288368457, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239867030, opp0 := 69007844169, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 239867030, opp0 := 69007844169, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_1015 : DagTree := DagTree.split p2_ent_1013 70578360746 p2_ent_1014

private noncomputable def p2_ent_1016 : DagTree :=
  DagTree.entry 239865990 288383297 70338511368 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 65, threats := ⟨206158430211, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 1362125121, next0 := 71412253200, footprint := 62, threats := ⟨3272356032, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865998, opp0 := 69007860033, next0 := 139057988112, footprint := 33, threats := ⟨3221225475, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 239865998, opp0 := 69007860033, next0 := 139057988112, footprint := 94, threats := ⟨206209560768, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1017 : DagTree :=
  DagTree.entry 239931526 288415817 70338609424 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68959408262, opp0 := 288415833, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 68959408262, opp0 := 288415833, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931542, opp0 := 69007892553, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 239931542, opp0 := 69007892553, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1018 : DagTree :=
  DagTree.entry 239931526 288416065 70338609672 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931534, opp0 := 1362157889, next0 := 71412351504, footprint := 65, threats := ⟨206158430211, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 239931534, opp0 := 1362157889, next0 := 71412351504, footprint := 62, threats := ⟨3272356032, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239931534, opp0 := 69007892801, next0 := 139058086416, footprint := 33, threats := ⟨3221225475, 12, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 239931534, opp0 := 69007892801, next0 := 139058086416, footprint := 94, threats := ⟨206209560768, 8255443, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_1019 : DagTree := DagTree.split p2_ent_1017 70578540950 p2_ent_1018

private noncomputable def p2_sub_1020 : DagTree := DagTree.split p2_ent_1016 70578377358 p2_sub_1019

private noncomputable def p2_sub_1021 : DagTree := DagTree.split p2_sub_1015 70578361526 p2_sub_1020

private noncomputable def p2_sub_1022 : DagTree := DagTree.split p2_sub_1012 70578344332 p2_sub_1021

noncomputable def p2_chunk_1023 : DagTree := p2_sub_1022

private noncomputable def p2_ent_1024 : DagTree :=
  DagTree.entry 240386050 287834177 70338482308 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390146, opp0 := 287834181, next0 := 70338486408, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240390146, opp0 := 287834181, next0 := 70338486408, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240386054, opp0 := 287838273, next0 := 70338486408, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 240386054, opp0 := 287838273, next0 := 70338486408, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390146, opp0 := 1361576001, next0 := 71412228228, footprint := 65, threats := ⟨206158430211, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 240390146, opp0 := 1361576001, next0 := 71412228228, footprint := 62, threats := ⟨3272356032, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 240390146, opp0 := 69007310913, next0 := 139057963140, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 240390146, opp0 := 69007310913, next0 := 139057963140, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1025 : DagTree :=
  DagTree.entry 242483712 285741504 70338487297 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toMirror 6), (5, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_1026 : DagTree := DagTree.split p2_ent_1024 70578868358 p2_ent_1025

private noncomputable def p2_ent_1027 : DagTree :=
  DagTree.entry 242487432 285745479 70338494992 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_ent_1028 : DagTree :=
  DagTree.entry 337421075 190861516 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337486611, opp0 := 190862540, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337486611, opp0 := 190862540, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 337422099, opp0 := 190927052, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 337422099, opp0 := 190927052, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1411162899, opp0 := 68910338252, next0 := 140131763232, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1411162899, opp0 := 68910338252, next0 := 140131763232, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_1029 : DagTree := DagTree.split p2_ent_1027 70580982424 p2_ent_1028

private noncomputable def p2_sub_1030 : DagTree := DagTree.split p2_sub_1026 70580971009 p2_sub_1029

private noncomputable def p2_ent_1031 : DagTree :=
  DagTree.entry 354197779 174084812 70338544672 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 354263315, opp0 := 174085836, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 354263315, opp0 := 174085836, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 354198803, opp0 := 174150348, next0 := 70338611232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 354198803, opp0 := 174150348, next0 := 70338611232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1427939603, opp0 := 68893561548, next0 := 140131763232, footprint := 6, threats := ⟨12480, 33288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1427939603, opp0 := 68893561548, next0 := 140131763232, footprint := 121, threats := ⟨209430773763, 8222167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1032 : DagTree :=
  DagTree.entry 372527128 155754503 70338543712 [(2, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p2_sub_1033 : DagTree := DagTree.split p2_ent_1031 70692742451 p2_ent_1032

private noncomputable def p2_ent_1034 : DagTree :=
  DagTree.entry 404504667 123842564 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69123981403, opp0 := 123842692, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69123981403, opp0 := 123842692, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551988315, opp0 := 1197584388, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2551988315, opp0 := 1197584388, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404504795, opp0 := 68843319300, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404504795, opp0 := 68843319300, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1035 : DagTree :=
  DagTree.entry 404537427 123809804 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69124014163, opp0 := 123809932, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69124014163, opp0 := 123809932, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 1197551628, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 1197551628, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404537555, opp0 := 68843286540, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404537555, opp0 := 68843286540, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1036 : DagTree :=
  DagTree.entry 404537434 123809797 70338609312 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69124014170, opp0 := 123809925, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 69124014170, opp0 := 123809925, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2552021082, opp0 := 1197551621, next0 := 73559834784, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 2552021082, opp0 := 1197551621, next0 := 73559834784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404537562, opp0 := 68843286533, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404537562, opp0 := 68843286533, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_sub_1037 : DagTree := DagTree.split p2_ent_1035 70743146739 p2_ent_1036

private noncomputable def p2_sub_1038 : DagTree := DagTree.split p2_ent_1034 70743113979 p2_sub_1037

private noncomputable def p2_sub_1039 : DagTree := DagTree.split p2_sub_1033 70711070840 p2_sub_1038

private noncomputable def p2_sub_1040 : DagTree := DagTree.split p2_sub_1030 70675965747 p2_sub_1039

noncomputable def p2_chunk_1041 : DagTree := p2_sub_1040

noncomputable def p2_node_1042 : DagTree := DagTree.split p2_chunk_1023 70578541198 p2_chunk_1041

noncomputable def p2_node_1043 : DagTree := DagTree.split p2_node_1005 70576789132 p2_node_1042

noncomputable def p2_node_1044 : DagTree := DagTree.split p2_node_968 70570489228 p2_node_1043

private noncomputable def p2_ent_1045 : DagTree :=
  DagTree.entry 439624324 88609091 70338495496 []

private noncomputable def p2_ent_1046 : DagTree :=
  DagTree.entry 790528 1074790400 70885843009 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toMirror 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_1047 : DagTree := DagTree.split p2_ent_1045 70778119820 p2_ent_1046

private noncomputable def p2_ent_1048 : DagTree :=
  DagTree.entry 790592 1074798592 70885851265 []

private noncomputable def p2_ent_1049 : DagTree :=
  DagTree.entry 798720 1074790401 70885851202 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_1050 : DagTree := DagTree.split p2_ent_1048 70886641857 p2_ent_1049

private noncomputable def p2_sub_1051 : DagTree := DagTree.split p2_sub_1047 70886633537 p2_sub_1050

private noncomputable def p2_ent_1052 : DagTree :=
  DagTree.entry 798724 1074790403 70885851208 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_1053 : DagTree :=
  DagTree.entry 798740 1074790411 70885851232 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p2_sub_1054 : DagTree := DagTree.split p2_ent_1052 70886649932 p2_ent_1053

private noncomputable def p2_ent_1055 : DagTree :=
  DagTree.entry 798720 1074790464 70885851265 [(0, .toTable 2), (1, .toTable 2), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p2_ent_1056 : DagTree :=
  DagTree.entry 798722 1074806785 70885867588 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p2_sub_1057 : DagTree := DagTree.split p2_ent_1055 70886649985 p2_ent_1056

private noncomputable def p2_sub_1058 : DagTree := DagTree.split p2_sub_1054 70886649972 p2_sub_1057

private noncomputable def p2_sub_1059 : DagTree := DagTree.split p2_sub_1051 70886649922 p2_sub_1058

noncomputable def p2_chunk_1060 : DagTree := p2_sub_1059

private noncomputable def p2_ent_1061 : DagTree :=
  DagTree.entry 798788 1074806787 70885867656 [(4, .toTable 4)]

private noncomputable def p2_ent_1062 : DagTree :=
  DagTree.entry 798804 1074806795 70885867680 [(4, .toTable 4)]

private noncomputable def p2_sub_1063 : DagTree := DagTree.split p2_ent_1061 70886666444 p2_ent_1062

private noncomputable def p2_ent_1064 : DagTree :=
  DagTree.entry 811008 1074794496 70885867585 [(0, .toTable 2), (1, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (2, .toTable 1), (3, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 3)]

private noncomputable def p2_ent_1065 : DagTree :=
  DagTree.entry 815104 1074790465 70885867650 [(2, .toTable 1)]

private noncomputable def p2_sub_1066 : DagTree := DagTree.split p2_ent_1064 70886678593 p2_ent_1065

private noncomputable def p2_sub_1067 : DagTree := DagTree.split p2_sub_1063 70886666484 p2_sub_1066

private noncomputable def p2_ent_1068 : DagTree :=
  DagTree.entry 815108 1074790467 70885867656 [(2, .toTable 1)]

private noncomputable def p2_ent_1069 : DagTree :=
  DagTree.entry 815124 1074790475 70885867680 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 26)))]

private noncomputable def p2_sub_1070 : DagTree := DagTree.split p2_ent_1068 70886682764 p2_ent_1069

private noncomputable def p2_ent_1071 : DagTree :=
  DagTree.entry 815104 1074790592 70885867777 [(2, .toMirror 5)]

private noncomputable def p2_ent_1072 : DagTree :=
  DagTree.entry 811072 1074827264 70885900417 [(0, .toTable 1), (1, .toMirror 5), (2, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p2_ent_1073 : DagTree :=
  DagTree.entry 811200 1074827265 70885900546 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p2_sub_1074 : DagTree := DagTree.split p2_ent_1072 70886711489 p2_ent_1073

private noncomputable def p2_sub_1075 : DagTree := DagTree.split p2_ent_1071 70886682881 p2_sub_1074

private noncomputable def p2_sub_1076 : DagTree := DagTree.split p2_sub_1070 70886682804 p2_sub_1075

private noncomputable def p2_sub_1077 : DagTree := DagTree.split p2_sub_1067 70886682754 p2_sub_1076

noncomputable def p2_chunk_1078 : DagTree := p2_sub_1077

noncomputable def p2_node_1079 : DagTree := DagTree.split p2_chunk_1060 70886666310 p2_chunk_1078

private noncomputable def p2_ent_1080 : DagTree :=
  DagTree.entry 815232 1074823233 70885900546 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p2_ent_1081 : DagTree :=
  DagTree.entry 815236 1074823235 70885900552 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 26))), (1, .toTable 1), (2, .toTable 0), (3, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_1082 : DagTree := DagTree.split p2_ent_1080 70886715778 p2_ent_1081

private noncomputable def p2_ent_1083 : DagTree :=
  DagTree.entry 815748 1074823491 70885901320 []

private noncomputable def p2_ent_1084 : DagTree :=
  DagTree.entry 843776 1074794497 70885900354 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p2_sub_1085 : DagTree := DagTree.split p2_ent_1083 70886717068 p2_ent_1084

private noncomputable def p2_sub_1086 : DagTree := DagTree.split p2_sub_1082 70886715788 p2_sub_1085

private noncomputable def p2_ent_1087 : DagTree :=
  DagTree.entry 815244 1074888771 70885966096 [(1, .toTable 1)]

private noncomputable def p2_ent_1088 : DagTree :=
  DagTree.entry 815756 1074889027 70885966864 []

private noncomputable def p2_sub_1089 : DagTree := DagTree.split p2_ent_1087 70886781340 p2_ent_1088

private noncomputable def p2_ent_1090 : DagTree :=
  DagTree.entry 1310784 1074266112 70885838977 [(0, .toTable 4), (1, .toTable 2), (2, .toMirror 5), (3, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p2_ent_1091 : DagTree :=
  DagTree.entry 1314880 1074266240 70885843201 []

private noncomputable def p2_ent_1092 : DagTree :=
  DagTree.entry 1335296 1074270208 70885867585 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 4), (3, .toMirror 5), (4, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (5, .toTable 3), (6, .toTable 2)]

private noncomputable def p2_sub_1093 : DagTree := DagTree.split p2_ent_1091 70887158081 p2_ent_1092

private noncomputable def p2_sub_1094 : DagTree := DagTree.split p2_ent_1090 70887149761 p2_sub_1093

private noncomputable def p2_sub_1095 : DagTree := DagTree.split p2_sub_1089 70886782620 p2_sub_1094

private noncomputable def p2_sub_1096 : DagTree := DagTree.split p2_sub_1086 70886744130 p2_sub_1095

noncomputable def p2_chunk_1097 : DagTree := p2_sub_1096

private noncomputable def p2_ent_1098 : DagTree :=
  DagTree.entry 1368064 1074270209 70885900354 [(2, .toMirror 5)]

private noncomputable def p2_ent_1099 : DagTree :=
  DagTree.entry 1368064 1074270272 70885900417 [(2, .toMirror 5)]

private noncomputable def p2_sub_1100 : DagTree := DagTree.split p2_ent_1098 70887268418 p2_ent_1099

private noncomputable def p2_ent_1101 : DagTree :=
  DagTree.entry 1835008 1073741888 70885838977 [(3, .toTable 0)]

private noncomputable def p2_ent_1102 : DagTree :=
  DagTree.entry 790592 1076887552 70887940225 []

private noncomputable def p2_sub_1103 : DagTree := DagTree.split p2_ent_1101 70887673985 p2_ent_1102

private noncomputable def p2_sub_1104 : DagTree := DagTree.split p2_sub_1100 70887268481 p2_sub_1103

private noncomputable def p2_ent_1105 : DagTree :=
  DagTree.entry 798722 1076887553 70887948356 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 2), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p2_ent_1106 : DagTree :=
  DagTree.entry 798732 1076887555 70887948368 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 1), (6, .toTable 0)]

private noncomputable def p2_sub_1107 : DagTree := DagTree.split p2_ent_1105 70888747078 p2_ent_1106

private noncomputable def p2_ent_1108 : DagTree :=
  DagTree.entry 798796 1076887571 70887948448 [(4, .toTable 1)]

private noncomputable def p2_ent_1109 : DagTree :=
  DagTree.entry 798804 1076887563 70887948448 [(4, .toTable 4)]

private noncomputable def p2_ent_1110 : DagTree :=
  DagTree.entry 811074 1076891649 70887964804 [(1, .toTable 0)]

private noncomputable def p2_sub_1111 : DagTree := DagTree.split p2_ent_1109 70888747252 p2_ent_1110

private noncomputable def p2_sub_1112 : DagTree := DagTree.split p2_ent_1108 70888747244 p2_sub_1111

private noncomputable def p2_sub_1113 : DagTree := DagTree.split p2_sub_1107 70888747100 p2_sub_1112

private noncomputable def p2_sub_1114 : DagTree := DagTree.split p2_sub_1104 70888730817 p2_sub_1113

noncomputable def p2_chunk_1115 : DagTree := p2_sub_1114

noncomputable def p2_node_1116 : DagTree := DagTree.split p2_chunk_1097 70887202881 p2_chunk_1115

noncomputable def p2_node_1117 : DagTree := DagTree.split p2_node_1079 70886711746 p2_node_1116

private noncomputable def p2_ent_1118 : DagTree :=
  DagTree.entry 811078 1076891777 70887964936 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_1119 : DagTree :=
  DagTree.entry 811094 1076891785 70887964960 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p2_sub_1120 : DagTree := DagTree.split p2_ent_1118 70888776014 p2_ent_1119

private noncomputable def p2_ent_1121 : DagTree :=
  DagTree.entry 811086 1076892033 70887965200 [(0, .toTable 1)]

private noncomputable def p2_ent_1122 : DagTree :=
  DagTree.entry 811330 1076891777 70887965188 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 17))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 5 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p2_sub_1123 : DagTree := DagTree.split p2_ent_1121 70888776286 p2_ent_1122

private noncomputable def p2_sub_1124 : DagTree := DagTree.split p2_sub_1120 70888776054 p2_sub_1123

private noncomputable def p2_ent_1125 : DagTree :=
  DagTree.entry 811598 1076892049 70887965728 [(4, .toTable 2)]

private noncomputable def p2_ent_1126 : DagTree :=
  DagTree.entry 815116 1076887619 70887964816 [(2, .toTable 3)]

private noncomputable def p2_sub_1127 : DagTree := DagTree.split p2_ent_1125 70888777326 p2_ent_1126

private noncomputable def p2_ent_1128 : DagTree :=
  DagTree.entry 811086 1076924545 70887997712 []

private noncomputable def p2_ent_1129 : DagTree :=
  DagTree.entry 815492 1076920387 70887997960 [(0, .toTable 1)]

private noncomputable def p2_ent_1130 : DagTree :=
  DagTree.entry 816004 1076920395 70887998480 []

private noncomputable def p2_sub_1131 : DagTree := DagTree.split p2_ent_1129 70888813452 p2_ent_1130

private noncomputable def p2_sub_1132 : DagTree := DagTree.split p2_ent_1128 70888808798 p2_sub_1131

private noncomputable def p2_sub_1133 : DagTree := DagTree.split p2_sub_1127 70888779932 p2_sub_1132

private noncomputable def p2_sub_1134 : DagTree := DagTree.split p2_sub_1124 70888776518 p2_sub_1133

noncomputable def p2_chunk_1135 : DagTree := p2_sub_1134

private noncomputable def p2_ent_1136 : DagTree :=
  DagTree.entry 831500 1076903939 70887997520 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p2_ent_1137 : DagTree :=
  DagTree.entry 831628 1076904003 70887997712 [(1, .toTable 3)]

private noncomputable def p2_sub_1138 : DagTree := DagTree.split p2_ent_1136 70888829020 p2_ent_1137

private noncomputable def p2_ent_1139 : DagTree :=
  DagTree.entry 843776 1076891648 70887997505 [(2, .toMirror 5)]

private noncomputable def p2_ent_1140 : DagTree :=
  DagTree.entry 831516 1076969475 70888063072 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p2_sub_1141 : DagTree := DagTree.split p2_ent_1139 70888841281 p2_ent_1140

private noncomputable def p2_sub_1142 : DagTree := DagTree.split p2_sub_1138 70888829340 p2_sub_1141

private noncomputable def p2_ent_1143 : DagTree :=
  DagTree.entry 831644 1076969539 70888063264 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5025948, opp0 := 1076969795, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5025948, opp0 := 1076969795, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1144 : DagTree :=
  DagTree.entry 897036 1076903955 70888063072 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p2_sub_1145 : DagTree := DagTree.split p2_ent_1143 70888894908 p2_ent_1144

private noncomputable def p2_ent_1146 : DagTree :=
  DagTree.entry 897164 1076904019 70888063264 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5091468, opp0 := 1076904275, next0 := 70892257824, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 5091468, opp0 := 1076904275, next0 := 70892257824, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1147 : DagTree :=
  DagTree.entry 1314880 1076363264 70887940225 []

private noncomputable def p2_ent_1148 : DagTree :=
  DagTree.entry 1835009 1075839040 70887936130 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p2_sub_1149 : DagTree := DagTree.split p2_ent_1147 70889255105 p2_ent_1148

private noncomputable def p2_sub_1150 : DagTree := DagTree.split p2_ent_1146 70888960428 p2_sub_1149

private noncomputable def p2_sub_1151 : DagTree := DagTree.split p2_sub_1145 70888960108 p2_sub_1150

private noncomputable def p2_sub_1152 : DagTree := DagTree.split p2_sub_1142 70888894588 p2_sub_1151

noncomputable def p2_chunk_1153 : DagTree := p2_sub_1152

noncomputable def p2_node_1154 : DagTree := DagTree.split p2_chunk_1135 70888814484 p2_chunk_1153

private noncomputable def p2_ent_1155 : DagTree :=
  DagTree.entry 1835014 1075839041 70887936136 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_1156 : DagTree :=
  DagTree.entry 1835030 1075839049 70887936160 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_1157 : DagTree := DagTree.split p2_ent_1155 70889771150 p2_ent_1156

private noncomputable def p2_ent_1158 : DagTree :=
  DagTree.entry 1835034 1075839045 70887936160 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_ent_1159 : DagTree :=
  DagTree.entry 1835011 1075839168 70887936260 [(0, .toTable 1), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_1160 : DagTree := DagTree.split p2_ent_1158 70889771194 p2_ent_1159

private noncomputable def p2_sub_1161 : DagTree := DagTree.split p2_sub_1157 70889771190 p2_sub_1160

private noncomputable def p2_ent_1162 : DagTree :=
  DagTree.entry 1835022 1075839169 70887936272 [(0, .toTable 1)]

private noncomputable def p2_ent_1163 : DagTree :=
  DagTree.entry 1835265 1075839168 70887936514 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (5, .toTable 0), (6, .toExpr 4 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p2_sub_1164 : DagTree := DagTree.split p2_ent_1162 70889771294 p2_ent_1163

private noncomputable def p2_ent_1165 : DagTree :=
  DagTree.entry 1835267 1075839172 70887936520 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 50))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p2_ent_1166 : DagTree :=
  DagTree.entry 1835278 1075839185 70887936544 [(1, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312014, opp0 := 1080033489, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312014, opp0 := 1080033489, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 5), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612494, opp0 := 69795315921, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565889, 65, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612494, opp0 := 69795315921, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689566, 798850, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1167 : DagTree :=
  DagTree.entry 1835283 1075839180 70887936544 [(1, .toTable 5), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_1168 : DagTree := DagTree.split p2_ent_1166 70889771822 p2_ent_1167

private noncomputable def p2_sub_1169 : DagTree := DagTree.split p2_ent_1165 70889771787 p2_sub_1168

private noncomputable def p2_sub_1170 : DagTree := DagTree.split p2_sub_1164 70889771779 p2_sub_1169

private noncomputable def p2_sub_1171 : DagTree := DagTree.split p2_sub_1161 70889771271 p2_sub_1170

noncomputable def p2_chunk_1172 : DagTree := p2_sub_1171

private noncomputable def p2_ent_1173 : DagTree :=
  DagTree.entry 1835286 1075839177 70887936544 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 18612502, opp0 := 69795315913, next0 := 139624190496, footprint := 12, threats := ⟨798720, 565897, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 18612502, opp0 := 69795315913, next0 := 139624190496, footprint := 115, threats := ⟨209429987523, 7689558, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p2_ent_1174 : DagTree :=
  DagTree.entry 1835290 1075839173 70887936544 [(1, .toTable 3), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68721312026, opp0 := 1080033477, next0 := 139611607584, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 68721312026, opp0 := 1080033477, next0 := 139611607584, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p2_sub_1175 : DagTree := DagTree.split p2_ent_1173 70889771830 p2_ent_1174

private noncomputable def p2_ent_1176 : DagTree :=
  DagTree.entry 1835402 1075839061 70887936544 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 50))), (5, .toTable 1), (6, .toExpr 4 (C4Expr.staticThreat (.steady 50)))]

private noncomputable def p2_ent_1177 : DagTree :=
  DagTree.entry 1835275 1075839684 70887937040 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p2_sub_1178 : DagTree := DagTree.split p2_ent_1176 70889771946 p2_ent_1177

private noncomputable def p2_sub_1179 : DagTree := DagTree.split p2_sub_1175 70889771834 p2_sub_1178

private noncomputable def p2_ent_1180 : DagTree :=
  DagTree.entry 1835278 1075839681 70887937040 [(0, .toTable 1)]

private noncomputable def p2_ent_1181 : DagTree :=
  DagTree.entry 1835523 1075839424 70887937028 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 49))), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 49))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_sub_1182 : DagTree := DagTree.split p2_ent_1180 70889772318 p2_ent_1181

private noncomputable def p2_ent_1183 : DagTree :=
  DagTree.entry 1835778 1075839169 70887937028 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_1184 : DagTree :=
  DagTree.entry 1835786 1075839173 70887937040 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 52))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p2_ent_1185 : DagTree :=
  DagTree.entry 1835271 1075840704 70887938056 [(0, .toTable 0)]

private noncomputable def p2_sub_1186 : DagTree := DagTree.split p2_ent_1184 70889772826 p2_ent_1185

private noncomputable def p2_sub_1187 : DagTree := DagTree.split p2_ent_1183 70889772806 p2_sub_1186

private noncomputable def p2_sub_1188 : DagTree := DagTree.split p2_sub_1182 70889772551 p2_sub_1187

private noncomputable def p2_sub_1189 : DagTree := DagTree.split p2_sub_1179 70889772315 p2_sub_1188

noncomputable def p2_chunk_1190 : DagTree := p2_sub_1189

noncomputable def p2_node_1191 : DagTree := DagTree.split p2_chunk_1172 70889771827 p2_chunk_1190

noncomputable def p2_node_1192 : DagTree := DagTree.split p2_node_1154 70889771139 p2_node_1191

noncomputable def p2_node_1193 : DagTree := DagTree.split p2_node_1117 70888775878 p2_node_1192

noncomputable def p2_node_1194 : DagTree := DagTree.split p2_node_1044 70743146746 p2_node_1193

noncomputable def p2_node_1195 : DagTree := DagTree.split p2_node_895 70567858945 p2_node_1194

noncomputable def p2_node_1196 : DagTree := DagTree.split p2_node_596 70403235127 p2_node_1195

noncomputable def part_2 : DagTree := p2_node_1196

end LeanC4PL.Exports.B7x5Draw1
