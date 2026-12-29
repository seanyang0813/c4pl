import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p9_ent_0 : DagTree :=
  DagTree.entry 8593367361 7520948352 85924577794 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_ent_1 : DagTree :=
  DagTree.entry 8593367069 7521013762 85924642912 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 4784128, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8593367133, opp0 := 24700882946, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p9_sub_2 : DagTree := DagTree.split p9_ent_0 94517945155 p9_ent_1

private noncomputable def p9_ent_3 : DagTree :=
  DagTree.entry 8594944028 7519371331 85924577440 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_ent_4 : DagTree :=
  DagTree.entry 8595026060 7519355203 85924643344 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8611803276, opp0 := 7519355219, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8611803276, opp0 := 7519355219, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 24699224387, next0 := 103104512544, footprint := 80, threats := ⟨206208761856, 1065216, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 24699224387, next0 := 103104512544, footprint := 47, threats := ⟨3222024387, 7190239, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 76238831939, next0 := 154644120096, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595026076, opp0 := 76238831939, next0 := 154644120096, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_5 : DagTree := DagTree.split p9_ent_3 94519521468 p9_ent_4

private noncomputable def p9_sub_6 : DagTree := DagTree.split p9_sub_2 94518009981 p9_sub_5

private noncomputable def p9_ent_7 : DagTree :=
  DagTree.entry 8595963915 7518290004 85924516000 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 7518294100, next0 := 85941297312, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741131, opp0 := 7518294100, next0 := 85941297312, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 24698159188, next0 := 103104389280, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 24698159188, next0 := 103104389280, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 76237766740, next0 := 154643996832, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968011, opp0 := 76237766740, next0 := 154643996832, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_8 : DagTree :=
  DagTree.entry 8595963907 7518290112 85924516100 [(0, .toTable 0), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_9 : DagTree := DagTree.split p9_ent_7 94520479915 p9_ent_8

private noncomputable def p9_ent_10 : DagTree :=
  DagTree.entry 8595963915 7518290116 85924516112 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_11 : DagTree :=
  DagTree.entry 8595964186 7518290117 85924516384 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 7535067333, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 7535067333, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 24698159301, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 24698159301, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 76237766853, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968282, opp0 := 76237766853, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_12 : DagTree := DagTree.split p9_ent_10 94520480027 p9_ent_11

private noncomputable def p9_sub_13 : DagTree := DagTree.split p9_sub_9 94520480007 p9_sub_12

private noncomputable def p9_sub_14 : DagTree := DagTree.split p9_sub_6 94519669404 p9_sub_13

noncomputable def p9_chunk_15 : DagTree := p9_sub_14

private noncomputable def p9_ent_16 : DagTree :=
  DagTree.entry 8595964167 7518290632 85924516880 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_17 : DagTree :=
  DagTree.entry 8595964419 7518290368 85924516868 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_18 : DagTree := DagTree.split p9_ent_16 94520481047 p9_ent_17

private noncomputable def p9_ent_19 : DagTree :=
  DagTree.entry 8595964427 7518290372 85924516880 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_20 : DagTree :=
  DagTree.entry 8595964678 7518290121 85924516880 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_sub_21 : DagTree := DagTree.split p9_ent_19 94520481307 p9_ent_20

private noncomputable def p9_sub_22 : DagTree := DagTree.split p9_sub_18 94520481287 p9_sub_21

private noncomputable def p9_ent_23 : DagTree :=
  DagTree.entry 8595964691 7518291148 85924517920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741907, opp0 := 7518295244, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741907, opp0 := 7518295244, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 7535068364, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 7535068364, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 24698160332, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 24698160332, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 76237767884, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968787, opp0 := 76237767884, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_24 : DagTree :=
  DagTree.entry 8595964694 7518291145 85924517920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741910, opp0 := 7518295241, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741910, opp0 := 7518295241, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 7535068361, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 7535068361, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 24698160329, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 24698160329, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 76237767881, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595968790, opp0 := 76237767881, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_25 : DagTree := DagTree.split p9_ent_23 94520482611 p9_ent_24

private noncomputable def p9_ent_26 : DagTree :=
  DagTree.entry 8595965210 7518290629 85924517920 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 7535067845, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 7535067845, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 24698159813, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 24698159813, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 76237767365, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595969306, opp0 := 76237767365, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_27 : DagTree :=
  DagTree.entry 8595965702 7518290137 85924517920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612742918, opp0 := 7518294233, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612742918, opp0 := 7518294233, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 7535067353, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 7535067353, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 24698159321, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 24698159321, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 76237766873, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595969798, opp0 := 76237766873, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_28 : DagTree :=
  DagTree.entry 8595965714 7518290125 85924517920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612742930, opp0 := 7518294221, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612742930, opp0 := 7518294221, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 7535067341, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 7535067341, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 24698159309, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 24698159309, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 76237766861, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595969810, opp0 := 76237766861, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_29 : DagTree := DagTree.split p9_ent_27 94520483622 p9_ent_28

private noncomputable def p9_sub_30 : DagTree := DagTree.split p9_ent_26 94520483130 p9_sub_29

private noncomputable def p9_sub_31 : DagTree := DagTree.split p9_sub_25 94520482614 p9_sub_30

private noncomputable def p9_sub_32 : DagTree := DagTree.split p9_sub_22 94520481558 p9_sub_31

noncomputable def p9_chunk_33 : DagTree := p9_sub_32

noncomputable def p9_node_34 : DagTree := DagTree.split p9_chunk_15 94520480570 p9_chunk_33

private noncomputable def p9_ent_35 : DagTree :=
  DagTree.entry 8595963927 7518294216 85924520224 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 7535071432, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 7535071432, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_36 : DagTree :=
  DagTree.entry 8595964167 7518294216 85924520464 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741383, opp0 := 7518294232, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741383, opp0 := 7518294232, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 7535071432, next0 := 85941297696, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 7535071432, next0 := 85941297696, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 24698163400, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595964183, opp0 := 76237770952, next0 := 154643997216, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_37 : DagTree := DagTree.split p9_ent_35 94520484151 p9_ent_36

private noncomputable def p9_ent_38 : DagTree :=
  DagTree.entry 8595964439 7518294472 85924520992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741655, opp0 := 7518295496, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741655, opp0 := 7518295496, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 7535071688, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 7535071688, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 24698163656, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 24698163656, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 76237771208, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965463, opp0 := 76237771208, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_39 : DagTree :=
  DagTree.entry 8595964691 7518294220 85924520992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741907, opp0 := 7518295244, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741907, opp0 := 7518295244, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 7535071436, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 7535071436, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24698163404, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 24698163404, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76237770956, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965715, opp0 := 76237770956, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_40 : DagTree := DagTree.split p9_ent_38 94520485431 p9_ent_39

private noncomputable def p9_sub_41 : DagTree := DagTree.split p9_sub_37 94520484631 p9_sub_40

private noncomputable def p9_ent_42 : DagTree :=
  DagTree.entry 8595964694 7518294217 85924520992 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612741910, opp0 := 7518295241, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612741910, opp0 := 7518295241, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 7535071433, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 7535071433, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24698163401, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 24698163401, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595965718, opp0 := 76237770953, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_43 : DagTree :=
  DagTree.entry 8595963927 7518302280 85924528288 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 24698171464, next0 := 103104413856, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 24698171464, next0 := 103104413856, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 76237779016, next0 := 154644021408, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980311, opp0 := 76237779016, next0 := 154644021408, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_44 : DagTree := DagTree.split p9_ent_42 94520485686 p9_ent_43

private noncomputable def p9_ent_45 : DagTree :=
  DagTree.entry 8595963931 7518302276 85924528288 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toTable 2), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_46 : DagTree :=
  DagTree.entry 8595969418 7518298709 85924530208 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 7535075925, next0 := 85941323808, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 7535075925, next0 := 85941323808, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 24698167893, next0 := 103104415776, footprint := 80, threats := ⟨206208761856, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 24698167893, next0 := 103104415776, footprint := 47, threats := ⟨3222024387, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 76237775445, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595985802, opp0 := 76237775445, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_47 : DagTree :=
  DagTree.entry 8595972635 7518310852 85924545568 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612749851, opp0 := 7518311876, next0 := 85941323808, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612749851, opp0 := 7518311876, next0 := 85941323808, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 7535088068, next0 := 85941323808, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 7535088068, next0 := 85941323808, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 24698180036, next0 := 103104415776, footprint := 80, threats := ⟨206208761856, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 24698180036, next0 := 103104415776, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 76237787588, next0 := 154644023328, footprint := 48, threats := ⟨3271557120, 2129920, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595973659, opp0 := 76237787588, next0 := 154644023328, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_48 : DagTree := DagTree.split p9_ent_46 94520499626 p9_ent_47

private noncomputable def p9_sub_49 : DagTree := DagTree.split p9_ent_45 94520492219 p9_sub_48

private noncomputable def p9_sub_50 : DagTree := DagTree.split p9_sub_44 94520492215 p9_sub_49

private noncomputable def p9_sub_51 : DagTree := DagTree.split p9_sub_41 94520485683 p9_sub_50

noncomputable def p9_chunk_52 : DagTree := p9_sub_51

private noncomputable def p9_ent_53 : DagTree :=
  DagTree.entry 8595980315 7518335044 85924577440 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 7518400580, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 7518400580, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 24698204228, next0 := 103121223840, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 24698204228, next0 := 103121223840, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 76237811780, next0 := 154660831392, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 76237811780, next0 := 154660831392, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_54 : DagTree :=
  DagTree.entry 8595996695 7518318664 85924577440 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612773911, opp0 := 7518384200, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612773911, opp0 := 7518384200, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596062231, opp0 := 24698187848, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596062231, opp0 := 24698187848, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596062231, opp0 := 76237795400, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596062231, opp0 := 76237795400, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_55 : DagTree := DagTree.split p9_ent_53 94520557755 p9_ent_54

private noncomputable def p9_ent_56 : DagTree :=
  DagTree.entry 8595996699 7518318660 85924577440 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612773915, opp0 := 7518384196, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612773915, opp0 := 7518384196, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596062235, opp0 := 24698187844, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596062235, opp0 := 24698187844, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596062235, opp0 := 76237795396, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596062235, opp0 := 76237795396, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_57 : DagTree :=
  DagTree.entry 8595997469 7518319810 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612774685, opp0 := 7518385346, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612774685, opp0 := 7518385346, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 7535097026, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 7535097026, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 24698188994, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 24698188994, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 76237796546, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8596063005, opp0 := 76237796546, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_58 : DagTree := DagTree.split p9_ent_56 94520574139 p9_ent_57

private noncomputable def p9_sub_59 : DagTree := DagTree.split p9_sub_55 94520574135 p9_sub_58

private noncomputable def p9_ent_60 : DagTree :=
  DagTree.entry 8595980315 7518400516 85924642912 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 7518400580, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612757531, opp0 := 7518400580, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 7535177732, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595980379, opp0 := 7535177732, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_61 : DagTree :=
  DagTree.entry 8595980317 7518400514 85924642912 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612757533, opp0 := 7518400578, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612757533, opp0 := 7518400578, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 7535177730, next0 := 85941420192, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 7535177730, next0 := 85941420192, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24698269698, next0 := 103104512160, footprint := 80, threats := ⟨206208761856, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 24698269698, next0 := 103104512160, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76237877250, next0 := 154644119712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595980381, opp0 := 76237877250, next0 := 154644119712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_62 : DagTree := DagTree.split p9_ent_60 94520623227 p9_ent_61

private noncomputable def p9_ent_63 : DagTree :=
  DagTree.entry 8595997469 7518384322 85924643872 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8612774685, opp0 := 7518385346, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8612774685, opp0 := 7518385346, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 7535161538, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 7535161538, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24698253506, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 24698253506, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76237861058, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8595998493, opp0 := 76237861058, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_64 : DagTree :=
  DagTree.entry 8590733318 7534018561 85935013960 [(0, .toTable 3), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_ent_65 : DagTree :=
  DagTree.entry 8590733388 7534018563 85935014032 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_sub_66 : DagTree := DagTree.split p9_ent_64 94525747278 p9_ent_65

private noncomputable def p9_sub_67 : DagTree := DagTree.split p9_ent_63 94520641341 p9_sub_66

private noncomputable def p9_sub_68 : DagTree := DagTree.split p9_sub_62 94520623229 p9_sub_67

private noncomputable def p9_sub_69 : DagTree := DagTree.split p9_sub_59 94520576829 p9_sub_68

noncomputable def p9_chunk_70 : DagTree := p9_sub_69

noncomputable def p9_node_71 : DagTree := DagTree.split p9_chunk_52 94520518203 p9_chunk_70

noncomputable def p9_node_72 : DagTree := DagTree.split p9_node_34 94520483634 p9_node_71

private noncomputable def p9_ent_73 : DagTree :=
  DagTree.entry 8590733468 7534018627 85935014176 []

private noncomputable def p9_ent_74 : DagTree :=
  DagTree.entry 8590733516 7534018579 85935014176 []

private noncomputable def p9_sub_75 : DagTree := DagTree.split p9_ent_73 94525747644 p9_ent_74

private noncomputable def p9_ent_76 : DagTree :=
  DagTree.entry 8590733326 7534034945 85935030352 [(0, .toTable 1)]

private noncomputable def p9_ent_77 : DagTree :=
  DagTree.entry 8590733390 7534034961 85935030432 []

private noncomputable def p9_sub_78 : DagTree := DagTree.split p9_ent_76 94525763678 p9_ent_77

private noncomputable def p9_sub_79 : DagTree := DagTree.split p9_sub_75 94525747692 p9_sub_78

private noncomputable def p9_ent_80 : DagTree :=
  DagTree.entry 8590733516 7534034947 85935030544 []

private noncomputable def p9_ent_81 : DagTree :=
  DagTree.entry 8590733326 7536115713 85937111120 [(0, .toTable 1)]

private noncomputable def p9_sub_82 : DagTree := DagTree.split p9_ent_80 94525764060 p9_ent_81

private noncomputable def p9_ent_83 : DagTree :=
  DagTree.entry 8590733390 7536115729 85937111200 []

private noncomputable def p9_ent_84 : DagTree :=
  DagTree.entry 8590733404 7536115715 85937111200 [(2, .toTable 1), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_sub_85 : DagTree := DagTree.split p9_ent_83 94527844590 p9_ent_84

private noncomputable def p9_sub_86 : DagTree := DagTree.split p9_sub_82 94527844446 p9_sub_85

private noncomputable def p9_sub_87 : DagTree := DagTree.split p9_sub_79 94525763822 p9_sub_86

noncomputable def p9_chunk_88 : DagTree := p9_sub_87

private noncomputable def p9_ent_89 : DagTree :=
  DagTree.entry 8590733532 7536132099 85937127712 []

private noncomputable def p9_ent_90 : DagTree :=
  DagTree.entry 8591771406 7535067345 85937100832 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 7539261649, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 7539261649, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24714936529, next0 := 103116974112, footprint := 72, threats := ⟨206159216640, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 24714936529, next0 := 103116974112, footprint := 55, threats := ⟨3271569603, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76254544081, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775502, opp0 := 76254544081, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_91 : DagTree := DagTree.split p9_ent_89 94527861244 p9_ent_90

private noncomputable def p9_ent_92 : DagTree :=
  DagTree.entry 8591771418 7535067333 85937100832 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 7539261637, next0 := 85941299232, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 7539261637, next0 := 85941299232, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24714936517, next0 := 103116974112, footprint := 72, threats := ⟨206159216640, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 24714936517, next0 := 103116974112, footprint := 55, threats := ⟨3271569603, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76254544069, next0 := 154656581664, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8591775514, opp0 := 76254544069, next0 := 154656581664, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_93 : DagTree :=
  DagTree.entry 8592830470 7534018569 85937111120 [(0, .toTable 2), (2, .toTable 2), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p9_sub_94 : DagTree := DagTree.split p9_ent_92 94528872250 p9_ent_93

private noncomputable def p9_sub_95 : DagTree := DagTree.split p9_sub_91 94528872238 p9_sub_94

private noncomputable def p9_ent_96 : DagTree :=
  DagTree.entry 8592846854 7534018585 85937127520 [(2, .toTable 4)]

private noncomputable def p9_ent_97 : DagTree :=
  DagTree.entry 8592863238 7534034953 85937160272 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_98 : DagTree := DagTree.split p9_ent_96 94529974374 p9_ent_97

private noncomputable def p9_ent_99 : DagTree :=
  DagTree.entry 8593367053 7533531138 85937160272 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_ent_100 : DagTree :=
  DagTree.entry 8593367105 7533531136 85937160322 [(1, .toTable 1)]

private noncomputable def p9_ent_101 : DagTree :=
  DagTree.entry 8593367117 7533531154 85937160352 []

private noncomputable def p9_sub_102 : DagTree := DagTree.split p9_ent_100 94530527427 p9_ent_101

private noncomputable def p9_sub_103 : DagTree := DagTree.split p9_ent_99 94530527325 p9_sub_102

private noncomputable def p9_sub_104 : DagTree := DagTree.split p9_sub_98 94530023510 p9_sub_103

private noncomputable def p9_sub_105 : DagTree := DagTree.split p9_sub_95 94529941590 p9_sub_104

noncomputable def p9_chunk_106 : DagTree := p9_sub_105

noncomputable def p9_node_107 : DagTree := DagTree.split p9_chunk_88 94527844604 p9_chunk_106

private noncomputable def p9_ent_108 : DagTree :=
  DagTree.entry 8593367125 7533531146 85937160352 []

private noncomputable def p9_ent_109 : DagTree :=
  DagTree.entry 8593367361 7533531264 85937160706 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_sub_110 : DagTree := DagTree.split p9_ent_108 94530527477 p9_ent_109

private noncomputable def p9_ent_111 : DagTree :=
  DagTree.entry 8593367363 7533531776 85937161220 []

private noncomputable def p9_ent_112 : DagTree :=
  DagTree.entry 8593367069 7533596674 85937225824 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8597561373, opp0 := 24713465858, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_113 : DagTree := DagTree.split p9_ent_111 94530528583 p9_ent_112

private noncomputable def p9_sub_114 : DagTree := DagTree.split p9_sub_110 94530528067 p9_sub_113

private noncomputable def p9_ent_115 : DagTree :=
  DagTree.entry 8593367363 7533596800 85937226244 []

private noncomputable def p9_ent_116 : DagTree :=
  DagTree.entry 8593400194 7533563969 85937226244 []

private noncomputable def p9_sub_117 : DagTree := DagTree.split p9_ent_115 94530593607 p9_ent_116

private noncomputable def p9_ent_118 : DagTree :=
  DagTree.entry 8590733532 7540310019 85941305632 []

private noncomputable def p9_ent_119 : DagTree :=
  DagTree.entry 8591818779 7539273732 85941354592 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25771687963, opp0 := 7539339268, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25771687963, opp0 := 7539339268, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591884315, opp0 := 24719142916, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8591884315, opp0 := 24719142916, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_120 : DagTree :=
  DagTree.entry 8591818963 7539273740 85941354784 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 7539339276, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 7539339276, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24719142924, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 24719142924, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 76258750476, next0 := 154660831776, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8591819219, opp0 := 76258750476, next0 := 154660831776, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_121 : DagTree := DagTree.split p9_ent_119 94533173371 p9_ent_120

private noncomputable def p9_sub_122 : DagTree := DagTree.split p9_ent_118 94532039164 p9_sub_121

private noncomputable def p9_sub_123 : DagTree := DagTree.split p9_sub_117 94530626438 p9_sub_122

private noncomputable def p9_sub_124 : DagTree := DagTree.split p9_sub_114 94530592893 p9_sub_123

noncomputable def p9_chunk_125 : DagTree := p9_sub_124

private noncomputable def p9_ent_126 : DagTree :=
  DagTree.entry 8591818966 7539273737 85941354784 []

private noncomputable def p9_ent_127 : DagTree :=
  DagTree.entry 8591818970 7539273733 85941354784 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 7539339269, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 7539339269, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24719142917, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 24719142917, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 76258750469, next0 := 154660831776, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8591819226, opp0 := 76258750469, next0 := 154660831776, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_128 : DagTree := DagTree.split p9_ent_126 94533173750 p9_ent_127

private noncomputable def p9_ent_129 : DagTree :=
  DagTree.entry 8591818843 7539339268 85941420192 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 7539339396, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591819099, opp0 := 7539339396, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8591818971, opp0 := 24719208452, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 76258816004, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030772315, opp0 := 76258816004, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_130 : DagTree :=
  DagTree.entry 8591851611 7539306500 85941420192 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591851867, opp0 := 7539306628, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591851867, opp0 := 7539306628, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030805083, opp0 := 76258783236, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030805083, opp0 := 76258783236, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_131 : DagTree := DagTree.split p9_ent_129 94533239035 p9_ent_130

private noncomputable def p9_sub_132 : DagTree := DagTree.split p9_sub_128 94533173754 p9_sub_131

private noncomputable def p9_ent_133 : DagTree :=
  DagTree.entry 8591884315 7539273796 85941420192 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591884571, opp0 := 7539273924, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8591884571, opp0 := 7539273924, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591884443, opp0 := 24719142980, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8591884443, opp0 := 24719142980, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146030837787, opp0 := 76258750532, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146030837787, opp0 := 76258750532, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_134 : DagTree :=
  DagTree.entry 8592846854 7538212873 85941321808 [(2, .toTable 4)]

private noncomputable def p9_sub_135 : DagTree := DagTree.split p9_ent_133 94533304507 p9_ent_134

private noncomputable def p9_ent_136 : DagTree :=
  DagTree.entry 8593367069 7537725442 85941354592 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25773236253, opp0 := 7537790978, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 66, threats := ⟨206158430400, 524288, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8593432605, opp0 := 24717594626, next0 := 103121289312, footprint := 61, threats := ⟨3272355843, 7731167, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_137 : DagTree :=
  DagTree.entry 8593367363 7537725568 85941355012 []

private noncomputable def p9_ent_138 : DagTree :=
  DagTree.entry 8607510556 7519354883 85937127520 [(1, .toTable 1)]

private noncomputable def p9_sub_139 : DagTree := DagTree.split p9_ent_137 94534722375 p9_ent_138

private noncomputable def p9_sub_140 : DagTree := DagTree.split p9_ent_136 94534721661 p9_sub_139

private noncomputable def p9_sub_141 : DagTree := DagTree.split p9_sub_135 94534168662 p9_sub_140

private noncomputable def p9_sub_142 : DagTree := DagTree.split p9_sub_132 94533271803 p9_sub_141

noncomputable def p9_chunk_143 : DagTree := p9_sub_142

noncomputable def p9_node_144 : DagTree := DagTree.split p9_chunk_125 94533173747 p9_chunk_143

noncomputable def p9_node_145 : DagTree := DagTree.split p9_node_107 94530527469 p9_node_144

noncomputable def p9_node_146 : DagTree := DagTree.split p9_node_72 94525747420 p9_node_145

private noncomputable def p9_ent_147 : DagTree :=
  DagTree.entry 8607510684 7519354947 85937127712 []

private noncomputable def p9_ent_148 : DagTree :=
  DagTree.entry 8608047425 7518851200 85937160706 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_sub_149 : DagTree := DagTree.split p9_ent_147 94544638396 p9_ent_148

private noncomputable def p9_ent_150 : DagTree :=
  DagTree.entry 8608047427 7518851712 85937161220 []

private noncomputable def p9_ent_151 : DagTree :=
  DagTree.entry 8608063682 7518834689 85937160452 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_sub_152 : DagTree := DagTree.split p9_ent_150 94545208647 p9_ent_151

private noncomputable def p9_sub_153 : DagTree := DagTree.split p9_sub_149 94545208131 p9_sub_152

private noncomputable def p9_ent_154 : DagTree :=
  DagTree.entry 8608063809 7518834816 85937160706 [(0, .toTable 4), (1, .toTable 3), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_ent_155 : DagTree :=
  DagTree.entry 8608063938 7518834693 85937160712 []

private noncomputable def p9_sub_156 : DagTree := DagTree.split p9_ent_154 94545224515 p9_ent_155

private noncomputable def p9_ent_157 : DagTree :=
  DagTree.entry 8608047427 7518916736 85937226244 []

private noncomputable def p9_ent_158 : DagTree :=
  DagTree.entry 8608063811 7518900352 85937226244 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25787932995, opp0 := 7523094656, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25787932995, opp0 := 7523094656, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_159 : DagTree := DagTree.split p9_ent_157 94545273671 p9_ent_158

private noncomputable def p9_sub_160 : DagTree := DagTree.split p9_sub_156 94545224650 p9_sub_159

private noncomputable def p9_sub_161 : DagTree := DagTree.split p9_sub_153 94545224134 p9_sub_160

noncomputable def p9_chunk_162 : DagTree := p9_sub_161

private noncomputable def p9_ent_163 : DagTree :=
  DagTree.entry 8608063938 7518900225 85937226244 []

private noncomputable def p9_ent_164 : DagTree :=
  DagTree.entry 8609636609 7517262016 85937160706 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 7517327552, next0 := 85941420546, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 7517327552, next0 := 85941420546, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 24697131200, next0 := 103121224194, footprint := 68, threats := ⟨206158442496, 0, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 24697131200, next0 := 103121224194, footprint := 59, threats := ⟨3272343747, 8255455, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 76236738752, next0 := 154660831746, footprint := 36, threats := ⟨3221237760, 0, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8613830913, opp0 := 76236738752, next0 := 154660831746, footprint := 91, threats := ⟨206209548483, 8255455, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_165 : DagTree := DagTree.split p9_ent_163 94545290182 p9_ent_164

private noncomputable def p9_ent_166 : DagTree :=
  DagTree.entry 8608047427 7523045504 85941355012 []

private noncomputable def p9_ent_167 : DagTree :=
  DagTree.entry 8608063811 7523029120 85941355012 [(1, .toTable 4), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25787932995, opp0 := 7523094656, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25787932995, opp0 := 7523094656, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608129347, opp0 := 24702898304, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8608129347, opp0 := 24702898304, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_sub_168 : DagTree := DagTree.split p9_ent_166 94549402439 p9_ent_167

private noncomputable def p9_sub_169 : DagTree := DagTree.split p9_sub_165 94546797315 p9_sub_168

private noncomputable def p9_ent_170 : DagTree :=
  DagTree.entry 8608063938 7523028993 85941355012 [(1, .toTable 4)]

private noncomputable def p9_ent_171 : DagTree :=
  DagTree.entry 8608595979 7522496580 85941354640 [(0, .toTable 1), (1, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (2, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_sub_172 : DagTree := DagTree.split p9_ent_170 94549418950 p9_ent_171

private noncomputable def p9_ent_173 : DagTree :=
  DagTree.entry 8608596107 7522496596 85941354784 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 7522562132, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 7522562132, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 24702365780, next0 := 103121224224, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 24702365780, next0 := 103121224224, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 76241973332, next0 := 154660831776, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 76241973332, next0 := 154660831776, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_174 : DagTree :=
  DagTree.entry 8608596043 7522562068 85941420192 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 7522562196, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608596299, opp0 := 7522562196, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596171, opp0 := 24702431252, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8608596171, opp0 := 24702431252, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146047549515, opp0 := 76242038804, next0 := 292099850400, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_175 : DagTree :=
  DagTree.entry 8608596107 7522562116 85941420304 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 7522562132, next0 := 85941420576, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 7522562132, next0 := 85941420576, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596123, opp0 := 24702431300, next0 := 103121289504, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8608596123, opp0 := 24702431300, next0 := 103121289504, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 76242038852, next0 := 154660897296, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8608596363, opp0 := 76242038852, next0 := 154660897296, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_176 : DagTree := DagTree.split p9_ent_174 94550016235 p9_ent_175

private noncomputable def p9_sub_177 : DagTree := DagTree.split p9_ent_173 94549950891 p9_sub_176

private noncomputable def p9_sub_178 : DagTree := DagTree.split p9_sub_172 94549950619 p9_sub_177

private noncomputable def p9_sub_179 : DagTree := DagTree.split p9_sub_169 94549418823 p9_sub_178

noncomputable def p9_chunk_180 : DagTree := p9_sub_179

noncomputable def p9_node_181 : DagTree := DagTree.split p9_chunk_162 94545290055 p9_chunk_180

private noncomputable def p9_ent_182 : DagTree :=
  DagTree.entry 8609702145 7521456320 85941420546 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25789571329, opp0 := 7521456322, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25789571329, opp0 := 7521456322, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8609702147, opp0 := 24701325504, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8609702147, opp0 := 24701325504, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146048655617, opp0 := 76240933056, next0 := 292099850754, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146048655617, opp0 := 76240933056, next0 := 292099850754, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_183 : DagTree :=
  DagTree.entry 8609703169 7521456832 85941422082 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25789572353, opp0 := 7521456834, next0 := 103121291268, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25789572353, opp0 := 7521456834, next0 := 103121291268, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8609703171, opp0 := 24701326016, next0 := 103121291268, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8609703171, opp0 := 24701326016, next0 := 103121291268, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146048656641, opp0 := 76240933568, next0 := 292099852290, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146048656641, opp0 := 76240933568, next0 := 292099852290, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_184 : DagTree := DagTree.split p9_ent_182 94551122691 p9_ent_183

private noncomputable def p9_ent_185 : DagTree :=
  DagTree.entry 8610177025 7520981056 85941420162 [(1, .toTable 1)]

private noncomputable def p9_ent_186 : DagTree :=
  DagTree.entry 8610177281 7520981184 85941420546 [(1, .toTable 4), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8610177283, opp0 := 24700850368, next0 := 103121289732, footprint := 65, threats := ⟨206158430211, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8610177283, opp0 := 24700850368, next0 := 103121289732, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146049130753, opp0 := 76240457920, next0 := 292099850754, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146049130753, opp0 := 76240457920, next0 := 292099850754, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_187 : DagTree := DagTree.split p9_ent_185 94551597187 p9_ent_186

private noncomputable def p9_sub_188 : DagTree := DagTree.split p9_sub_184 94551125251 p9_sub_187

private noncomputable def p9_ent_189 : DagTree :=
  DagTree.entry 8612258113 7518835328 85941355522 [(0, .toTable 4)]

private noncomputable def p9_ent_190 : DagTree :=
  DagTree.entry 8591775502 7568621777 85970659360 []

private noncomputable def p9_sub_191 : DagTree := DagTree.split p9_ent_189 94553613635 p9_ent_190

private noncomputable def p9_ent_192 : DagTree :=
  DagTree.entry 8591775514 7568621765 85970659360 []

private noncomputable def p9_ent_193 : DagTree :=
  DagTree.entry 8593367069 7567085570 85970714720 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_ent_194 : DagTree :=
  DagTree.entry 8593367133 7567151106 85970780320 []

private noncomputable def p9_sub_195 : DagTree := DagTree.split p9_ent_193 94564081789 p9_ent_194

private noncomputable def p9_sub_196 : DagTree := DagTree.split p9_ent_192 94562434874 p9_sub_195

private noncomputable def p9_sub_197 : DagTree := DagTree.split p9_sub_191 94562434862 p9_sub_196

private noncomputable def p9_sub_198 : DagTree := DagTree.split p9_sub_188 94551597827 p9_sub_197

noncomputable def p9_chunk_199 : DagTree := p9_sub_198

private noncomputable def p9_ent_200 : DagTree :=
  DagTree.entry 8591819219 7572828172 85974909472 []

private noncomputable def p9_ent_201 : DagTree :=
  DagTree.entry 8591819226 7572828165 85974909472 []

private noncomputable def p9_sub_202 : DagTree := DagTree.split p9_ent_200 94566728691 p9_ent_201

private noncomputable def p9_ent_203 : DagTree :=
  DagTree.entry 8593367133 7571279874 85974909088 []

private noncomputable def p9_ent_204 : DagTree :=
  DagTree.entry 8597594113 7567118336 85974974530 [(0, .toTable 0), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597594177, opp0 := 24746987520, next0 := 103154843778, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8597594177, opp0 := 24746987520, next0 := 103154843778, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_205 : DagTree := DagTree.split p9_ent_203 94568276221 p9_ent_204

private noncomputable def p9_sub_206 : DagTree := DagTree.split p9_sub_202 94566728698 p9_sub_205

private noncomputable def p9_ent_207 : DagTree :=
  DagTree.entry 8597594117 7567118338 85974974536 [(0, .toTable 0), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597594181, opp0 := 24746987522, next0 := 103154843784, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8597594181, opp0 := 24746987522, next0 := 103154843784, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_208 : DagTree :=
  DagTree.entry 8597594133 7567118346 85974974560 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8597594197, opp0 := 24746987530, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8597594197, opp0 := 24746987530, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_209 : DagTree := DagTree.split p9_ent_207 94572568653 p9_ent_208

private noncomputable def p9_ent_210 : DagTree :=
  DagTree.entry 8608063811 7552389248 85970715140 [(3, .toTable 4)]

private noncomputable def p9_ent_211 : DagTree :=
  DagTree.entry 8608063938 7552389121 85970715140 []

private noncomputable def p9_ent_212 : DagTree :=
  DagTree.entry 8624304134 7534051337 85968617552 [(4, .toTable 3)]

private noncomputable def p9_sub_213 : DagTree := DagTree.split p9_ent_211 94578779078 p9_ent_212

private noncomputable def p9_sub_214 : DagTree := DagTree.split p9_ent_210 94578778951 p9_sub_213

private noncomputable def p9_sub_215 : DagTree := DagTree.split p9_sub_209 94572568693 p9_sub_214

private noncomputable def p9_sub_216 : DagTree := DagTree.split p9_sub_206 94572568643 p9_sub_215

noncomputable def p9_chunk_217 : DagTree := p9_sub_216

noncomputable def p9_node_218 : DagTree := DagTree.split p9_chunk_199 94564147453 p9_chunk_217

noncomputable def p9_node_219 : DagTree := DagTree.split p9_node_181 94550016411 p9_node_218

private noncomputable def p9_ent_220 : DagTree :=
  DagTree.entry 8624304140 7534051331 85968617552 [(4, .toTable 1)]

private noncomputable def p9_ent_221 : DagTree :=
  DagTree.entry 8626401286 7534051353 85970714720 [(4, .toTable 3)]

private noncomputable def p9_sub_222 : DagTree := DagTree.split p9_ent_220 94592921692 p9_ent_221

private noncomputable def p9_ent_223 : DagTree :=
  DagTree.entry 8625405981 7539306498 85974974560 [(1, .toTable 5), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p9_ent_224 : DagTree :=
  DagTree.entry 8625438731 7539273748 85974974560 [(1, .toTable 5), (4, .toTable 6), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p9_sub_225 : DagTree := DagTree.split p9_ent_223 94600380541 p9_ent_224

private noncomputable def p9_sub_226 : DagTree := DagTree.split p9_sub_222 94597116006 p9_sub_225

private noncomputable def p9_ent_227 : DagTree :=
  DagTree.entry 8626401286 7538245641 85974909008 [(4, .toTable 1)]

private noncomputable def p9_ent_228 : DagTree :=
  DagTree.entry 8628498460 7536148547 85974909088 []

private noncomputable def p9_sub_229 : DagTree := DagTree.split p9_ent_227 94601310294 p9_ent_228

private noncomputable def p9_ent_230 : DagTree :=
  DagTree.entry 8641618114 7518834945 85970715140 [(0, .toTable 4), (2, .toTable 4), (3, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_ent_231 : DagTree :=
  DagTree.entry 8641618241 7518834818 85970715140 [(2, .toTable 4), (3, .toTable 4), (5, .toTable 3), (6, .toTable 4)]

private noncomputable def p9_ent_232 : DagTree :=
  DagTree.entry 8641618243 7523029632 85974909956 [(1, .toTable 4)]

private noncomputable def p9_sub_233 : DagTree := DagTree.split p9_ent_231 94612333381 p9_ent_232

private noncomputable def p9_sub_234 : DagTree := DagTree.split p9_ent_230 94612333254 p9_sub_233

private noncomputable def p9_sub_235 : DagTree := DagTree.split p9_sub_229 94603407548 p9_sub_234

private noncomputable def p9_sub_236 : DagTree := DagTree.split p9_sub_226 94600413291 p9_sub_235

noncomputable def p9_chunk_237 : DagTree := p9_sub_236

private noncomputable def p9_ent_238 : DagTree :=
  DagTree.entry 8641618370 7523029505 85974909956 [(1, .toTable 2)]

private noncomputable def p9_ent_239 : DagTree :=
  DagTree.entry 8641683650 7523029249 85974974980 [(0, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p9_sub_240 : DagTree := DagTree.split p9_ent_238 94616528326 p9_ent_239

private noncomputable def p9_ent_241 : DagTree :=
  DagTree.entry 8641684162 7523029253 85974975496 [(1, .toTable 5)]

private noncomputable def p9_ent_242 : DagTree :=
  DagTree.entry 8641683906 7523030529 85974976516 [(5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8708792770, opp0 := 24702899713, next0 := 103221954564, footprint := 65, threats := ⟨206158430211, 0, 0, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8708792770, opp0 := 24702899713, next0 := 103221954564, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p9_sub_243 : DagTree := DagTree.split p9_ent_241 94616659658 p9_ent_242

private noncomputable def p9_sub_244 : DagTree := DagTree.split p9_sub_240 94616658630 p9_sub_243

private noncomputable def p9_ent_245 : DagTree :=
  DagTree.entry 8643731528 7520980999 85974974608 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8643731544, opp0 := 24700850183, next0 := 103154843808, footprint := 80, threats := ⟨206208761856, 4784128, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 8643731544, opp0 := 24700850183, next0 := 103154843808, footprint := 47, threats := ⟨3222024387, 3471327, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_ent_246 : DagTree :=
  DagTree.entry 8643731713 7520981696 85974975490 []

private noncomputable def p9_sub_247 : DagTree := DagTree.split p9_ent_245 94618706136 p9_ent_246

private noncomputable def p9_ent_248 : DagTree :=
  DagTree.entry 8645780160 7518867712 85974909953 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_249 : DagTree :=
  DagTree.entry 8645812545 7518835330 85974909956 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_250 : DagTree :=
  DagTree.entry 8645845696 7518867713 85974975490 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 7518868737, next0 := 86042085378, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 7518868737, next0 := 86042085378, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8645846720, opp0 := 24698736897, next0 := 103154845698, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8645846720, opp0 := 24698736897, next0 := 103154845698, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 76238344449, next0 := 154761561090, footprint := 34, threats := ⟨3221225664, 2130440, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 76238344449, next0 := 154761561090, footprint := 93, threats := ⟨206209560579, 6125015, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_251 : DagTree := DagTree.split p9_ent_249 94620722501 p9_ent_250

private noncomputable def p9_sub_252 : DagTree := DagTree.split p9_ent_248 94620690113 p9_sub_251

private noncomputable def p9_sub_253 : DagTree := DagTree.split p9_sub_247 94618707203 p9_sub_252

private noncomputable def p9_sub_254 : DagTree := DagTree.split p9_sub_244 94616660422 p9_sub_253

noncomputable def p9_chunk_255 : DagTree := p9_sub_254

noncomputable def p9_node_256 : DagTree := DagTree.split p9_chunk_237 94616528199 p9_chunk_255

private noncomputable def p9_ent_257 : DagTree :=
  DagTree.entry 8645845696 7518868736 85974976513 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 7518868737, next0 := 86042085378, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 7518868737, next0 := 86042085378, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8645845697, opp0 := 24698737920, next0 := 103154845698, footprint := 80, threats := ⟨206208761856, 524288, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8645845697, opp0 := 24698737920, next0 := 103154845698, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 76238345472, next0 := 154761562113, footprint := 33, threats := ⟨3221225475, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8712954560, opp0 := 76238345472, next0 := 154761562113, footprint := 94, threats := ⟨206209560768, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_258 : DagTree :=
  DagTree.entry 8624304204 7601160195 86035726480 []

private noncomputable def p9_sub_259 : DagTree := DagTree.split p9_ent_257 94620822209 p9_ent_258

private noncomputable def p9_ent_260 : DagTree :=
  DagTree.entry 8626401286 7601160201 86037823568 [(0, .toTable 3), (2, .toTable 3), (3, .toTable 1), (4, .toTable 3), (5, .toTable 3), (6, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p9_ent_261 : DagTree :=
  DagTree.entry 8626909196 7600603139 86037774416 [(0, .toTable 4), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (3, .toTable 0), (4, .toTable 3), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_sub_262 : DagTree := DagTree.split p9_ent_260 94664224854 p9_ent_261

private noncomputable def p9_sub_263 : DagTree := DagTree.split p9_sub_259 94660030684 p9_sub_262

private noncomputable def p9_ent_264 : DagTree :=
  DagTree.entry 8626921478 7600607233 86037790792 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 7600607297, next0 := 86041985160, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 7600607297, next0 := 86041985160, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 24780476417, next0 := 103221854280, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 24780476417, next0 := 103221854280, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 76320083969, next0 := 154761461832, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631115782, opp0 := 76320083969, next0 := 154761461832, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_265 : DagTree :=
  DagTree.entry 8626921494 7600607241 86037790816 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 7600607305, next0 := 86041985184, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 7600607305, next0 := 86041985184, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 24780476425, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 24780476425, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 76320083977, next0 := 154761461856, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631115798, opp0 := 76320083977, next0 := 154761461856, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_266 : DagTree := DagTree.split p9_ent_264 94664712270 p9_ent_265

private noncomputable def p9_ent_267 : DagTree :=
  DagTree.entry 8626921498 7600607237 86037790816 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 7600607301, next0 := 86041985184, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 7600607301, next0 := 86041985184, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 24780476421, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 24780476421, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 76320083973, next0 := 154761461856, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631115802, opp0 := 76320083973, next0 := 154761461856, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_268 : DagTree :=
  DagTree.entry 8626922134 7600607561 86037791776 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 7600608585, next0 := 86041987104, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 7600608585, next0 := 86041987104, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 24780476745, next0 := 103221855264, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 24780476745, next0 := 103221855264, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 76320084297, next0 := 154761462816, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8631116438, opp0 := 76320084297, next0 := 154761462816, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_269 : DagTree :=
  DagTree.entry 8626401350 7605354505 86042017936 [(1, .toTable 4)]

private noncomputable def p9_sub_270 : DagTree := DagTree.split p9_ent_268 94664713910 p9_ent_269

private noncomputable def p9_sub_271 : DagTree := DagTree.split p9_ent_267 94664712314 p9_sub_270

private noncomputable def p9_sub_272 : DagTree := DagTree.split p9_sub_266 94664712310 p9_sub_271

private noncomputable def p9_sub_273 : DagTree := DagTree.split p9_sub_263 94664683612 p9_sub_272

noncomputable def p9_chunk_274 : DagTree := p9_sub_273

private noncomputable def p9_ent_275 : DagTree :=
  DagTree.entry 8626898589 7604801858 86041962528 [(4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8761116317, opp0 := 24784671042, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 4726784, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8761116317, opp0 := 24784671042, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 3528671, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8761116317, opp0 := 76324278594, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 532480, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8761116317, opp0 := 76324278594, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_276 : DagTree :=
  DagTree.entry 8626905111 7604801544 86041968736 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8626921495, opp0 := 24784670728, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8626921495, opp0 := 24784670728, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p9_sub_277 : DagTree := DagTree.split p9_ent_275 94668861117 p9_ent_276

private noncomputable def p9_ent_278 : DagTree :=
  DagTree.entry 8626905115 7604801540 86041968736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8626921499, opp0 := 24784670724, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8626921499, opp0 := 24784670724, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p9_ent_279 : DagTree :=
  DagTree.entry 8626905117 7604801538 86041968736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8626921501, opp0 := 24784670722, next0 := 103221854304, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8626921501, opp0 := 24784670722, next0 := 103221854304, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p9_sub_280 : DagTree := DagTree.split p9_ent_278 94668873851 p9_ent_279

private noncomputable def p9_sub_281 : DagTree := DagTree.split p9_sub_277 94668873847 p9_sub_280

private noncomputable def p9_ent_282 : DagTree :=
  DagTree.entry 8626905239 7604801608 86041968928 [(2, .toTable 4)]

private noncomputable def p9_ent_283 : DagTree :=
  DagTree.entry 8626909212 7604797443 86041968736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 4), (4, .toTable 2), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p9_sub_284 : DagTree := DagTree.split p9_ent_282 94668874167 p9_ent_283

private noncomputable def p9_ent_285 : DagTree :=
  DagTree.entry 8630595590 7601160217 86042017888 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 7601225753, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 7601225753, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 24781029401, next0 := 103221887136, footprint := 68, threats := ⟨206158442496, 1064960, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 24781029401, next0 := 103221887136, footprint := 59, threats := ⟨3272343747, 7190495, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 76320636953, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 16384, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 76320636953, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_286 : DagTree :=
  DagTree.entry 8630595590 7601225737 86042083408 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 7601225753, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8630595654, opp0 := 7601225753, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 24781094921, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 24781094921, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 76320702473, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8630595606, opp0 := 76320702473, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_287 : DagTree :=
  DagTree.entry 8641577164 7583830019 86035669264 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 1), (3, .toTable 6), (4, .toTable 1), (5, .toTable 1), (6, .toTable 3)]

private noncomputable def p9_sub_288 : DagTree := DagTree.split p9_ent_286 94672678998 p9_ent_287

private noncomputable def p9_sub_289 : DagTree := DagTree.split p9_ent_285 94672613478 p9_sub_288

private noncomputable def p9_sub_290 : DagTree := DagTree.split p9_sub_284 94668877948 p9_sub_289

private noncomputable def p9_sub_291 : DagTree := DagTree.split p9_sub_281 94668873853 p9_sub_290

noncomputable def p9_chunk_292 : DagTree := p9_sub_291

noncomputable def p9_node_293 : DagTree := DagTree.split p9_chunk_274 94668419286 p9_chunk_292

noncomputable def p9_node_294 : DagTree := DagTree.split p9_node_256 94620821186 p9_node_293

noncomputable def p9_node_295 : DagTree := DagTree.split p9_node_219 94592921686 p9_node_294

noncomputable def p9_node_296 : DagTree := DagTree.split p9_node_146 94544638076 p9_node_295

private noncomputable def p9_ent_297 : DagTree :=
  DagTree.entry 8641577420 7583830035 86035669536 []

private noncomputable def p9_ent_298 : DagTree :=
  DagTree.entry 8641577420 7583838211 86035677712 []

private noncomputable def p9_sub_299 : DagTree := DagTree.split p9_ent_297 94677246956 p9_ent_298

private noncomputable def p9_ent_300 : DagTree :=
  DagTree.entry 8643691968 7583871489 86037825538 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 7583937025, next0 := 86042085378, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 7583937025, next0 := 86042085378, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 24763740673, next0 := 103221889026, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 24763740673, next0 := 103221889026, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 76303348225, next0 := 154761496578, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 76303348225, next0 := 154761496578, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_301 : DagTree :=
  DagTree.entry 8643698690 7583862785 86037823556 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_302 : DagTree := DagTree.split p9_ent_300 94681517506 p9_ent_301

private noncomputable def p9_sub_303 : DagTree := DagTree.split p9_sub_299 94677255132 p9_sub_302

private noncomputable def p9_ent_304 : DagTree :=
  DagTree.entry 8643698698 7583862789 86037823568 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_305 : DagTree :=
  DagTree.entry 8643698714 7583862853 86037823648 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 24763732037, next0 := 103221887136, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 24763732037, next0 := 103221887136, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303339589, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_306 : DagTree := DagTree.split p9_ent_304 94681522266 p9_ent_305

private noncomputable def p9_ent_307 : DagTree :=
  DagTree.entry 8643698689 7583928320 86037889090 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567873, opp0 := 7588122624, next0 := 103221952578, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567873, opp0 := 7588122624, next0 := 103221952578, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 24763797504, next0 := 103221952578, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 24763797504, next0 := 103221952578, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 76303405056, next0 := 154761560130, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647892993, opp0 := 76303405056, next0 := 154761560130, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_308 : DagTree :=
  DagTree.entry 8643698694 7583928321 86037889096 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 7583928385, next0 := 86042083464, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 7583928385, next0 := 86042083464, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 24763797505, next0 := 103221952584, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 24763797505, next0 := 103221952584, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303405057, next0 := 154761560136, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647892998, opp0 := 76303405057, next0 := 154761560136, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_309 : DagTree := DagTree.split p9_ent_307 94681587779 p9_ent_308

private noncomputable def p9_sub_310 : DagTree := DagTree.split p9_sub_306 94681522362 p9_sub_309

private noncomputable def p9_sub_311 : DagTree := DagTree.split p9_sub_303 94681522246 p9_sub_310

noncomputable def p9_chunk_312 : DagTree := p9_sub_311

private noncomputable def p9_ent_313 : DagTree :=
  DagTree.entry 8643698710 7583928329 86037889120 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 7583928393, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 7583928393, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 24763797513, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 24763797513, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303405065, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303405065, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_314 : DagTree :=
  DagTree.entry 8643698714 7583928325 86037889120 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 7583928389, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 24763797509, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 24763797509, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303405061, next0 := 154761560160, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8647893018, opp0 := 76303405061, next0 := 154761560160, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_315 : DagTree := DagTree.split p9_ent_313 94681587830 p9_ent_314

private noncomputable def p9_ent_316 : DagTree :=
  DagTree.entry 8643698689 7588057088 86042017858 [(0, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567873, opp0 := 7588122624, next0 := 103221952578, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567873, opp0 := 7588122624, next0 := 103221952578, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8643764225, opp0 := 24767926272, next0 := 103221952578, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8643764225, opp0 := 24767926272, next0 := 103221952578, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_ent_317 : DagTree :=
  DagTree.entry 8643698694 7588057089 86042017864 [(0, .toTable 4), (1, .toTable 2), (2, .toTable 4), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p9_sub_318 : DagTree := DagTree.split p9_ent_316 94685716547 p9_ent_317

private noncomputable def p9_sub_319 : DagTree := DagTree.split p9_sub_315 94681587834 p9_sub_318

private noncomputable def p9_ent_320 : DagTree :=
  DagTree.entry 8643698710 7588057097 86042017888 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_321 : DagTree :=
  DagTree.entry 8643698714 7588057093 86042017888 [(1, .toTable 1), (2, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_322 : DagTree := DagTree.split p9_ent_320 94685716598 p9_ent_321

private noncomputable def p9_ent_323 : DagTree :=
  DagTree.entry 8643698753 7588057090 86042017924 []

private noncomputable def p9_ent_324 : DagTree :=
  DagTree.entry 8643698838 7588057161 86042018080 [(1, .toTable 4)]

private noncomputable def p9_ent_325 : DagTree :=
  DagTree.entry 8643698842 7588057157 86042018080 [(1, .toTable 4)]

private noncomputable def p9_sub_326 : DagTree := DagTree.split p9_ent_324 94685716918 p9_ent_325

private noncomputable def p9_sub_327 : DagTree := DagTree.split p9_ent_323 94685716677 p9_sub_326

private noncomputable def p9_sub_328 : DagTree := DagTree.split p9_sub_322 94685716602 p9_sub_327

private noncomputable def p9_sub_329 : DagTree := DagTree.split p9_sub_319 94685716558 p9_sub_328

noncomputable def p9_chunk_330 : DagTree := p9_sub_329

noncomputable def p9_node_331 : DagTree := DagTree.split p9_chunk_312 94681587790 p9_chunk_330

private noncomputable def p9_ent_332 : DagTree :=
  DagTree.entry 8643764230 7588057153 86042083464 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 24767926337, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 24767926337, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 76307533889, next0 := 154895777928, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 76307533889, next0 := 154895777928, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_333 : DagTree :=
  DagTree.entry 8658927643 7572828164 86042017888 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25838796827, opp0 := 7572893700, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25838796827, opp0 := 7572893700, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8658993179, opp0 := 24752697348, next0 := 103221952608, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8658993179, opp0 := 24752697348, next0 := 103221952608, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_sub_334 : DagTree := DagTree.split p9_ent_332 94685847694 p9_ent_333

private noncomputable def p9_ent_335 : DagTree :=
  DagTree.entry 8658927707 7572893700 86042083488 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8658927835, opp0 := 24752762884, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8658927835, opp0 := 24752762884, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8793145435, opp0 := 76292370436, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8793145435, opp0 := 76292370436, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_336 : DagTree :=
  DagTree.entry 8658960475 7572860932 86042083488 [(4, .toTable 1), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8793178203, opp0 := 24752730116, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8793178203, opp0 := 24752730116, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8793178203, opp0 := 76292337668, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8793178203, opp0 := 76292337668, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_337 : DagTree := DagTree.split p9_ent_335 94701011195 p9_ent_336

private noncomputable def p9_sub_338 : DagTree := DagTree.split p9_sub_334 94700945531 p9_sub_337

private noncomputable def p9_ent_339 : DagTree :=
  DagTree.entry 8658993179 7572828228 86042083488 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8658993307, opp0 := 24752697412, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8658993307, opp0 := 24752697412, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8793210907, opp0 := 76292304964, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8793210907, opp0 := 76292304964, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_340 : DagTree :=
  DagTree.entry 8676745473 7550816448 86037824002 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_341 : DagTree := DagTree.split p9_ent_339 94701076667 p9_ent_340

private noncomputable def p9_ent_342 : DagTree :=
  DagTree.entry 8675172675 7556583552 86042018308 [(4, .toTable 4)]

private noncomputable def p9_ent_343 : DagTree :=
  DagTree.entry 8675704843 7556051012 86042017936 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_ent_344 : DagTree :=
  DagTree.entry 8675704971 7556051028 86042018080 []

private noncomputable def p9_sub_345 : DagTree := DagTree.split p9_ent_343 94717722779 p9_ent_344

private noncomputable def p9_sub_346 : DagTree := DagTree.split p9_ent_342 94717190983 p9_sub_345

private noncomputable def p9_sub_347 : DagTree := DagTree.split p9_sub_341 94714569475 p9_sub_346

private noncomputable def p9_sub_348 : DagTree := DagTree.split p9_sub_338 94701043963 p9_sub_347

noncomputable def p9_chunk_349 : DagTree := p9_sub_348

private noncomputable def p9_ent_350 : DagTree :=
  DagTree.entry 8675704859 7556116548 86042083488 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8675704987, opp0 := 24735985732, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8675704987, opp0 := 24735985732, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8809922587, opp0 := 76275593284, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8809922587, opp0 := 76275593284, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_351 : DagTree :=
  DagTree.entry 8675704907 7556116500 86042083488 [(4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8675705035, opp0 := 24735985684, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8675705035, opp0 := 24735985684, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8809922635, opp0 := 76275593236, next0 := 154895777952, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8809922635, opp0 := 76275593236, next0 := 154895777952, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_352 : DagTree := DagTree.split p9_ent_350 94717788347 p9_ent_351

private noncomputable def p9_ent_353 : DagTree :=
  DagTree.entry 8675704971 7556116548 86042083600 []

private noncomputable def p9_ent_354 : DagTree :=
  DagTree.entry 8676811009 7555010752 86042083842 [(4, .toTable 4)]

private noncomputable def p9_sub_355 : DagTree := DagTree.split p9_ent_353 94717788571 p9_ent_354

private noncomputable def p9_sub_356 : DagTree := DagTree.split p9_sub_352 94717788395 p9_sub_355

private noncomputable def p9_ent_357 : DagTree :=
  DagTree.entry 8676812033 7555011264 86042085378 [(4, .toTable 0)]

private noncomputable def p9_ent_358 : DagTree :=
  DagTree.entry 8694046721 7533514816 86037823618 [(4, .toTable 3)]

private noncomputable def p9_sub_359 : DagTree := DagTree.split p9_ent_357 94718897411 p9_ent_358

private noncomputable def p9_ent_360 : DagTree :=
  DagTree.entry 8694046725 7533514818 86037823624 [(4, .toTable 0)]

private noncomputable def p9_ent_361 : DagTree :=
  DagTree.entry 8694046723 7533580352 86037889156 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_362 : DagTree :=
  DagTree.entry 8694046733 7533580354 86037889168 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_sub_363 : DagTree := DagTree.split p9_ent_361 94731935879 p9_ent_362

private noncomputable def p9_sub_364 : DagTree := DagTree.split p9_ent_360 94731870349 p9_sub_363

private noncomputable def p9_sub_365 : DagTree := DagTree.split p9_sub_359 94731870339 p9_sub_364

private noncomputable def p9_sub_366 : DagTree := DagTree.split p9_sub_356 94718894851 p9_sub_365

noncomputable def p9_chunk_367 : DagTree := p9_sub_366

noncomputable def p9_node_368 : DagTree := DagTree.split p9_chunk_349 94717723051 p9_chunk_367

noncomputable def p9_node_369 : DagTree := DagTree.split p9_node_331 94685716922 p9_node_368

private noncomputable def p9_ent_370 : DagTree :=
  DagTree.entry 8694046733 7537709122 86042017936 [(4, .toTable 0)]

private noncomputable def p9_ent_371 : DagTree :=
  DagTree.entry 8708726978 7518834949 86037824008 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p9_sub_372 : DagTree := DagTree.split p9_ent_370 94736064669 p9_ent_371

private noncomputable def p9_ent_373 : DagTree :=
  DagTree.entry 8708726978 7518900481 86037889540 [(4, .toTable 3)]

private noncomputable def p9_ent_374 : DagTree :=
  DagTree.entry 8708727105 7518900354 86037889540 [(4, .toTable 4)]

private noncomputable def p9_sub_375 : DagTree := DagTree.split p9_ent_373 94746616518 p9_ent_374

private noncomputable def p9_sub_376 : DagTree := DagTree.split p9_sub_372 94746550986 p9_sub_375

private noncomputable def p9_ent_377 : DagTree :=
  DagTree.entry 8708727105 7523029122 86042018308 [(4, .toTable 4)]

private noncomputable def p9_ent_378 : DagTree :=
  DagTree.entry 8708727107 7523030656 86042019844 [(4, .toTable 4)]

private noncomputable def p9_sub_379 : DagTree := DagTree.split p9_ent_377 94750745413 p9_ent_378

private noncomputable def p9_ent_380 : DagTree :=
  DagTree.entry 8626921542 7734824961 86172008584 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 8003260417, next0 := 86444638344, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 8003260417, next0 := 86444638344, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 24914694145, next0 := 103356072072, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 24914694145, next0 := 103356072072, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 76454301697, next0 := 154895679624, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8631115846, opp0 := 76454301697, next0 := 154895679624, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_381 : DagTree :=
  DagTree.entry 8626921501 7734857730 86172041312 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_382 : DagTree :=
  DagTree.entry 8626906781 7739019586 86176188448 []

private noncomputable def p9_sub_383 : DagTree := DagTree.split p9_ent_381 94798962813 p9_ent_382

private noncomputable def p9_sub_384 : DagTree := DagTree.split p9_ent_380 94798930126 p9_sub_383

private noncomputable def p9_sub_385 : DagTree := DagTree.split p9_sub_379 94750746951 p9_sub_384

private noncomputable def p9_sub_386 : DagTree := DagTree.split p9_sub_376 94746616645 p9_sub_385

noncomputable def p9_chunk_387 : DagTree := p9_sub_386

private noncomputable def p9_ent_388 : DagTree :=
  DagTree.entry 8626921495 7739019272 86176202848 [(2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25806790679, opp0 := 8007454728, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25806790679, opp0 := 8007454728, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8895356951, opp0 := 24918888456, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8895356951, opp0 := 24918888456, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_389 : DagTree :=
  DagTree.entry 8626921499 7739019268 86176202848 [(2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25806790683, opp0 := 8007454724, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25806790683, opp0 := 8007454724, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8895356955, opp0 := 24918888452, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8895356955, opp0 := 24918888452, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_390 : DagTree := DagTree.split p9_ent_388 94803124343 p9_ent_389

private noncomputable def p9_ent_391 : DagTree :=
  DagTree.entry 8626921501 7739019266 86176202848 [(2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25806790685, opp0 := 8007454722, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25806790685, opp0 := 8007454722, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8895356957, opp0 := 24918888450, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8895356957, opp0 := 24918888450, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_392 : DagTree :=
  DagTree.entry 8626921670 7739019265 86176203016 []

private noncomputable def p9_sub_393 : DagTree := DagTree.split p9_ent_391 94803124349 p9_ent_392

private noncomputable def p9_sub_394 : DagTree := DagTree.split p9_sub_390 94803124347 p9_sub_393

private noncomputable def p9_ent_395 : DagTree :=
  DagTree.entry 8626925596 7739015171 86176202848 [(2, .toTable 4)]

private noncomputable def p9_ent_396 : DagTree :=
  DagTree.entry 8626921559 7739052040 86176235680 []

private noncomputable def p9_sub_397 : DagTree := DagTree.split p9_ent_395 94803128444 p9_ent_396

private noncomputable def p9_ent_398 : DagTree :=
  DagTree.entry 8626921563 7739052036 86176235680 []

private noncomputable def p9_ent_399 : DagTree :=
  DagTree.entry 8626921565 7739052034 86176235680 []

private noncomputable def p9_ent_400 : DagTree :=
  DagTree.entry 8626937947 7739035652 86176235680 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_sub_401 : DagTree := DagTree.split p9_ent_399 94803157245 p9_ent_400

private noncomputable def p9_sub_402 : DagTree := DagTree.split p9_ent_398 94803157243 p9_sub_401

private noncomputable def p9_sub_403 : DagTree := DagTree.split p9_sub_397 94803157239 p9_sub_402

private noncomputable def p9_sub_404 : DagTree := DagTree.split p9_sub_394 94803124686 p9_sub_403

noncomputable def p9_chunk_405 : DagTree := p9_sub_404

noncomputable def p9_node_406 : DagTree := DagTree.split p9_chunk_387 94803095229 p9_chunk_405

private noncomputable def p9_ent_407 : DagTree :=
  DagTree.entry 8626938075 7739101188 86176301344 []

private noncomputable def p9_ent_408 : DagTree :=
  DagTree.entry 8630595590 7735377929 86176235600 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p9_sub_409 : DagTree := DagTree.split p9_ent_407 94803239419 p9_ent_408

private noncomputable def p9_ent_410 : DagTree :=
  DagTree.entry 8631103500 7734820867 86176186448 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_411 : DagTree :=
  DagTree.entry 8641577420 7718047747 86169887248 []

private noncomputable def p9_sub_412 : DagTree := DagTree.split p9_ent_410 94807289948 p9_ent_411

private noncomputable def p9_sub_413 : DagTree := DagTree.split p9_sub_409 94806831190 p9_sub_412

private noncomputable def p9_ent_414 : DagTree :=
  DagTree.entry 8643698691 7722274816 86176235588 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_ent_415 : DagTree :=
  DagTree.entry 8643698699 7722274820 86176235600 [(0, .toTable 1), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_sub_416 : DagTree := DagTree.split p9_ent_414 94819934279 p9_ent_415

private noncomputable def p9_ent_417 : DagTree :=
  DagTree.entry 8643698702 7722274817 86176235600 [(0, .toTable 4)]

private noncomputable def p9_ent_418 : DagTree :=
  DagTree.entry 8643698763 7722274836 86176235680 []

private noncomputable def p9_ent_419 : DagTree :=
  DagTree.entry 8643699009 7722274944 86176236034 [(1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p9_sub_420 : DagTree := DagTree.split p9_ent_418 94819934443 p9_ent_419

private noncomputable def p9_sub_421 : DagTree := DagTree.split p9_ent_417 94819934302 p9_sub_420

private noncomputable def p9_sub_422 : DagTree := DagTree.split p9_sub_416 94819934299 p9_sub_421

private noncomputable def p9_sub_423 : DagTree := DagTree.split p9_sub_413 94811464668 p9_sub_422

noncomputable def p9_chunk_424 : DagTree := p9_sub_423

private noncomputable def p9_ent_425 : DagTree :=
  DagTree.entry 8643699011 7722275456 86176236548 []

private noncomputable def p9_ent_426 : DagTree :=
  DagTree.entry 8643698695 7722340352 86176301128 [(0, .toTable 0)]

private noncomputable def p9_sub_427 : DagTree := DagTree.split p9_ent_425 94819935559 p9_ent_426

private noncomputable def p9_ent_428 : DagTree :=
  DagTree.entry 8643698711 7722340360 86176301152 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567895, opp0 := 7990775816, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567895, opp0 := 7990775816, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912134167, opp0 := 24902209544, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912134167, opp0 := 24902209544, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_429 : DagTree :=
  DagTree.entry 8643698715 7722340356 86176301152 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567899, opp0 := 7990775812, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567899, opp0 := 7990775812, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912134171, opp0 := 24902209540, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912134171, opp0 := 24902209540, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_430 : DagTree := DagTree.split p9_ent_428 94819999863 p9_ent_429

private noncomputable def p9_sub_431 : DagTree := DagTree.split p9_sub_427 94819999823 p9_sub_430

private noncomputable def p9_ent_432 : DagTree :=
  DagTree.entry 8643699011 7722340480 86176301572 []

private noncomputable def p9_ent_433 : DagTree :=
  DagTree.entry 8643764358 7722274881 86176301320 []

private noncomputable def p9_sub_434 : DagTree := DagTree.split p9_ent_432 94820000583 p9_ent_433

private noncomputable def p9_ent_435 : DagTree :=
  DagTree.entry 8658927707 7707045892 86176235680 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_ent_436 : DagTree :=
  DagTree.entry 8658927835 7707111428 86176301344 []

private noncomputable def p9_ent_437 : DagTree :=
  DagTree.entry 8658960603 7707078660 86176301344 []

private noncomputable def p9_sub_438 : DagTree := DagTree.split p9_ent_436 94835229179 p9_ent_437

private noncomputable def p9_sub_439 : DagTree := DagTree.split p9_ent_435 94835163387 p9_sub_438

private noncomputable def p9_sub_440 : DagTree := DagTree.split p9_sub_434 94820065678 p9_sub_439

private noncomputable def p9_sub_441 : DagTree := DagTree.split p9_sub_431 94819999867 p9_sub_440

noncomputable def p9_chunk_442 : DagTree := p9_sub_441

noncomputable def p9_node_443 : DagTree := DagTree.split p9_chunk_424 94819935043 p9_chunk_442

noncomputable def p9_node_444 : DagTree := DagTree.split p9_node_406 94803173627 p9_node_443

noncomputable def p9_node_445 : DagTree := DagTree.split p9_node_369 94731935901 p9_node_444

private noncomputable def p9_ent_446 : DagTree :=
  DagTree.entry 8658993307 7707045956 86176301344 []

private noncomputable def p9_ent_447 : DagTree :=
  DagTree.entry 8675704859 7690268740 86176235680 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_sub_448 : DagTree := DagTree.split p9_ent_446 94835294651 p9_ent_447

private noncomputable def p9_ent_449 : DagTree :=
  DagTree.entry 8675704987 7690334276 86176301344 []

private noncomputable def p9_ent_450 : DagTree :=
  DagTree.entry 8675705035 7690334228 86176301344 []

private noncomputable def p9_sub_451 : DagTree := DagTree.split p9_ent_449 94852006331 p9_ent_450

private noncomputable def p9_sub_452 : DagTree := DagTree.split p9_sub_448 94851940539 p9_sub_451

private noncomputable def p9_ent_453 : DagTree :=
  DagTree.entry 8676812035 7689228992 86176303108 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25856681219, opp0 := 7957664448, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25856681219, opp0 := 7957664448, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8945247491, opp0 := 24869098176, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8945247491, opp0 := 24869098176, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p9_ent_454 : DagTree :=
  DagTree.entry 8679368128 7686672896 86176303105 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25859237312, opp0 := 7955108352, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 524288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25859237312, opp0 := 7955108352, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8947803584, opp0 := 24866542080, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 524288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8947803584, opp0 := 24866542080, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_455 : DagTree := DagTree.split p9_ent_453 94853115143 p9_ent_454

private noncomputable def p9_ent_456 : DagTree :=
  DagTree.entry 8694046733 7667732546 86172041360 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_457 : DagTree :=
  DagTree.entry 8694046733 7671926786 86176235600 [(0, .toTable 5), (1, .toTable 0), (2, .toTable 0), (4, .toTable 5), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_sub_458 : DagTree := DagTree.split p9_ent_456 94866088093 p9_ent_457

private noncomputable def p9_sub_459 : DagTree := DagTree.split p9_sub_455 94855671233 p9_sub_458

private noncomputable def p9_sub_460 : DagTree := DagTree.split p9_sub_452 94852006379 p9_sub_459

noncomputable def p9_chunk_461 : DagTree := p9_sub_460

private noncomputable def p9_ent_462 : DagTree :=
  DagTree.entry 8694046749 7671926850 86176235680 [(2, .toTable 1), (4, .toTable 5), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_ent_463 : DagTree :=
  DagTree.entry 8694046749 7671992322 86176301152 [(1, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p9_sub_464 : DagTree := DagTree.split p9_ent_462 94870282429 p9_ent_463

private noncomputable def p9_ent_465 : DagTree :=
  DagTree.entry 8694046877 7671992386 86176301344 []

private noncomputable def p9_ent_466 : DagTree :=
  DagTree.entry 8698241025 7667732544 86176235650 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_sub_467 : DagTree := DagTree.split p9_ent_465 94870348221 p9_ent_466

private noncomputable def p9_sub_468 : DagTree := DagTree.split p9_sub_464 94870347901 p9_sub_467

private noncomputable def p9_ent_469 : DagTree :=
  DagTree.entry 8698241027 7667732672 86176235780 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_470 : DagTree :=
  DagTree.entry 8698306561 7667732546 86176301188 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 2))), (1, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p9_sub_471 : DagTree := DagTree.split p9_ent_469 94874476807 p9_ent_470

private noncomputable def p9_ent_472 : DagTree :=
  DagTree.entry 8712921282 7653118209 86176301572 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 7921553665, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 7921553665, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 24832987393, next0 := 103356170760, footprint := 80, threats := ⟨206208761856, 524288, 0, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 24832987393, next0 := 103356170760, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76372594945, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8712921286, opp0 := 76372594945, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_473 : DagTree :=
  DagTree.entry 8727584797 7634194434 86172041312 []

private noncomputable def p9_ent_474 : DagTree :=
  DagTree.entry 8761122950 7600607297 86171992328 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_475 : DagTree := DagTree.split p9_ent_473 94899626109 p9_ent_474

private noncomputable def p9_sub_476 : DagTree := DagTree.split p9_ent_472 94889222854 p9_sub_475

private noncomputable def p9_sub_477 : DagTree := DagTree.split p9_sub_471 94874607749 p9_sub_476

private noncomputable def p9_sub_478 : DagTree := DagTree.split p9_sub_468 94874476675 p9_sub_477

noncomputable def p9_chunk_479 : DagTree := p9_sub_478

noncomputable def p9_node_480 : DagTree := DagTree.split p9_chunk_461 94870282333 p9_chunk_479

private noncomputable def p9_ent_481 : DagTree :=
  DagTree.entry 8761126924 7600603155 86171992160 []

private noncomputable def p9_ent_482 : DagTree :=
  DagTree.entry 8761126924 7600619523 86172008528 []

private noncomputable def p9_sub_483 : DagTree := DagTree.split p9_ent_481 94933119084 p9_ent_482

private noncomputable def p9_ent_484 : DagTree :=
  DagTree.entry 8760619078 7605354633 86176235792 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p9_ent_485 : DagTree :=
  DagTree.entry 8760619094 7605354889 86176236064 [(1, .toTable 1)]

private noncomputable def p9_sub_486 : DagTree := DagTree.split p9_ent_484 94936854870 p9_ent_485

private noncomputable def p9_sub_487 : DagTree := DagTree.split p9_sub_483 94933135452 p9_sub_486

private noncomputable def p9_ent_488 : DagTree :=
  DagTree.entry 8760619334 7605354649 86176236064 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029054790, opp0 := 7605420185, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9029054790, opp0 := 7605420185, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 7873790105, next0 := 86444737056, footprint := 96, threats := ⟨209379655680, 5242880, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 7873790105, next0 := 86444737056, footprint := 31, threats := ⟨51130563, 3012575, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 24785223833, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 24785223833, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 76324831385, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8760684870, opp0 := 76324831385, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_489 : DagTree :=
  DagTree.entry 8760620118 7605355401 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029055574, opp0 := 7605420937, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9029055574, opp0 := 7605420937, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 7873790857, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 5242880, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 7873790857, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3012575, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 24785224585, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 24785224585, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 76324832137, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8760685654, opp0 := 76324832137, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_490 : DagTree := DagTree.split p9_ent_488 94936855398 p9_ent_489

private noncomputable def p9_ent_491 : DagTree :=
  DagTree.entry 8760620358 7605355161 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029055814, opp0 := 7605420697, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 9029055814, opp0 := 7605420697, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 7873790617, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 5242880, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 7873790617, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 3012575, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 24785224345, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 24785224345, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 76324831897, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8760685894, opp0 := 76324831897, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_492 : DagTree :=
  DagTree.entry 8760619094 7605420169 86176301344 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25940488278, opp0 := 7873855625, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 1049600, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 25940488278, opp0 := 7873855625, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 7205855, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029054550, opp0 := 24785289353, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 9029054550, opp0 := 24785289353, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 76324896905, next0 := 154895778336, footprint := 48, threats := ⟨3271557120, 65536, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 76324896905, next0 := 154895778336, footprint := 79, threats := ⟨206159229123, 8189919, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_493 : DagTree :=
  DagTree.entry 8761122839 7604817928 86176202848 []

private noncomputable def p9_sub_494 : DagTree := DagTree.split p9_ent_492 94936920438 p9_ent_493

private noncomputable def p9_sub_495 : DagTree := DagTree.split p9_ent_491 94936857958 p9_sub_494

private noncomputable def p9_sub_496 : DagTree := DagTree.split p9_sub_490 94936857718 p9_sub_495

private noncomputable def p9_sub_497 : DagTree := DagTree.split p9_sub_487 94936855158 p9_sub_496

noncomputable def p9_chunk_498 : DagTree := p9_sub_497

private noncomputable def p9_ent_499 : DagTree :=
  DagTree.entry 8761122843 7604817924 86176202848 []

private noncomputable def p9_ent_500 : DagTree :=
  DagTree.entry 8761122845 7604817922 86176202848 []

private noncomputable def p9_sub_501 : DagTree := DagTree.split p9_ent_499 94937325691 p9_ent_500

private noncomputable def p9_ent_502 : DagTree :=
  DagTree.entry 8761122967 7604817992 86176203040 []

private noncomputable def p9_ent_503 : DagTree :=
  DagTree.entry 8761126940 7604813827 86176202848 []

private noncomputable def p9_sub_504 : DagTree := DagTree.split p9_ent_502 94937326007 p9_ent_503

private noncomputable def p9_sub_505 : DagTree := DagTree.split p9_sub_501 94937325693 p9_sub_504

private noncomputable def p9_ent_506 : DagTree :=
  DagTree.entry 8775794892 7583830275 86169887248 [(2, .toTable 3)]

private noncomputable def p9_ent_507 : DagTree :=
  DagTree.entry 8777892034 7583838465 86171992580 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 69))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p9_sub_508 : DagTree := DagTree.split p9_ent_506 94945682140 p9_ent_507

private noncomputable def p9_ent_509 : DagTree :=
  DagTree.entry 8777892042 7583838469 86171992592 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_510 : DagTree :=
  DagTree.entry 8777892044 7583838467 86171992592 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (6, .toTable 0)]

private noncomputable def p9_ent_511 : DagTree :=
  DagTree.entry 8777916418 7583862849 86172041348 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_512 : DagTree := DagTree.split p9_ent_510 94949884636 p9_ent_511

private noncomputable def p9_sub_513 : DagTree := DagTree.split p9_ent_509 94949884634 p9_sub_512

private noncomputable def p9_sub_514 : DagTree := DagTree.split p9_sub_508 94949884614 p9_sub_513

private noncomputable def p9_sub_515 : DagTree := DagTree.split p9_sub_505 94937329788 p9_sub_514

noncomputable def p9_chunk_516 : DagTree := p9_sub_515

noncomputable def p9_node_517 : DagTree := DagTree.split p9_chunk_498 94937325687 p9_chunk_516

noncomputable def p9_node_518 : DagTree := DagTree.split p9_node_480 94933115278 p9_node_517

private noncomputable def p9_ent_519 : DagTree :=
  DagTree.entry 8777916934 7583863233 86172042248 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_520 : DagTree :=
  DagTree.entry 8777917958 7583863241 86172043280 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_521 : DagTree := DagTree.split p9_ent_519 94949959182 p9_ent_520

private noncomputable def p9_ent_522 : DagTree :=
  DagTree.entry 8777916422 7583928385 86172106888 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782110726, opp0 := 24763797569, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8782110726, opp0 := 24763797569, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_523 : DagTree :=
  DagTree.entry 8777909696 7588065793 86176237570 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975232, opp0 := 7856501249, next0 := 86444738562, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777975232, opp0 := 7856501249, next0 := 86444738562, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_524 : DagTree := DagTree.split p9_ent_522 94950023310 p9_ent_523

private noncomputable def p9_sub_525 : DagTree := DagTree.split p9_sub_521 94949961238 p9_sub_524

private noncomputable def p9_ent_526 : DagTree :=
  DagTree.entry 8777916422 7588057097 86176235600 []

private noncomputable def p9_ent_527 : DagTree :=
  DagTree.entry 8777916422 7588057153 86176235656 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 24767926337, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 24767926337, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_528 : DagTree := DagTree.split p9_ent_526 94954152022 p9_ent_527

private noncomputable def p9_ent_529 : DagTree :=
  DagTree.entry 8777916430 7588057169 86176235680 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981966, opp0 := 24767926353, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8777981966, opp0 := 24767926353, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_530 : DagTree :=
  DagTree.entry 8777916566 7588057417 86176236064 []

private noncomputable def p9_ent_531 : DagTree :=
  DagTree.entry 8777916570 7588057413 86176236064 []

private noncomputable def p9_sub_532 : DagTree := DagTree.split p9_ent_530 94954152630 p9_ent_531

private noncomputable def p9_sub_533 : DagTree := DagTree.split p9_ent_529 94954152110 p9_sub_532

private noncomputable def p9_sub_534 : DagTree := DagTree.split p9_sub_528 94954152078 p9_sub_533

private noncomputable def p9_sub_535 : DagTree := DagTree.split p9_sub_525 94954147266 p9_sub_534

noncomputable def p9_chunk_536 : DagTree := p9_sub_535

private noncomputable def p9_ent_537 : DagTree :=
  DagTree.entry 8777916422 7588122625 86176301128 []

private noncomputable def p9_ent_538 : DagTree :=
  DagTree.entry 8777916438 7588122633 86176301152 []

private noncomputable def p9_sub_539 : DagTree := DagTree.split p9_ent_537 94954217550 p9_ent_538

private noncomputable def p9_ent_540 : DagTree :=
  DagTree.entry 8777916442 7588122629 86176301152 []

private noncomputable def p9_ent_541 : DagTree :=
  DagTree.entry 8626938075 8007471108 86444671264 []

private noncomputable def p9_sub_542 : DagTree := DagTree.split p9_ent_540 94954217594 p9_ent_541

private noncomputable def p9_sub_543 : DagTree := DagTree.split p9_sub_539 94954217590 p9_sub_542

private noncomputable def p9_ent_544 : DagTree :=
  DagTree.entry 8643698695 7990710272 86444671048 [(0, .toTable 0)]

private noncomputable def p9_ent_545 : DagTree :=
  DagTree.entry 8643698711 7990710280 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567895, opp0 := 7990775816, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567895, opp0 := 7990775816, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p9_sub_546 : DagTree := DagTree.split p9_ent_544 95088369743 p9_ent_545

private noncomputable def p9_ent_547 : DagTree :=
  DagTree.entry 8643698715 7990710276 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25823567899, opp0 := 7990775812, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 25823567899, opp0 := 7990775812, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p9_ent_548 : DagTree :=
  DagTree.entry 8643699011 7990710400 86444671492 []

private noncomputable def p9_ent_549 : DagTree :=
  DagTree.entry 8658927835 7975481348 86444671264 []

private noncomputable def p9_sub_550 : DagTree := DagTree.split p9_ent_548 95088370503 p9_ent_549

private noncomputable def p9_sub_551 : DagTree := DagTree.split p9_ent_547 95088369787 p9_sub_550

private noncomputable def p9_sub_552 : DagTree := DagTree.split p9_sub_546 95088369783 p9_sub_551

private noncomputable def p9_sub_553 : DagTree := DagTree.split p9_sub_543 95071609339 p9_sub_552

noncomputable def p9_chunk_554 : DagTree := p9_sub_553

noncomputable def p9_node_555 : DagTree := DagTree.split p9_chunk_536 94954152634 p9_chunk_554

private noncomputable def p9_ent_556 : DagTree :=
  DagTree.entry 8675704987 7958704196 86444671264 []

private noncomputable def p9_ent_557 : DagTree :=
  DagTree.entry 8679368128 7955042816 86444673025 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25859237312, opp0 := 7955108352, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 524288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 25859237312, opp0 := 7955108352, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8679433664, opp0 := 25134912000, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 524288, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8679433664, opp0 := 25134912000, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 7731167, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_558 : DagTree := DagTree.split p9_ent_556 95120376251 p9_ent_557

private noncomputable def p9_ent_559 : DagTree :=
  DagTree.entry 8698306689 7936168002 86444736772 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p9_ent_560 : DagTree :=
  DagTree.entry 8698306697 7936168006 86444736784 []

private noncomputable def p9_sub_561 : DagTree := DagTree.split p9_ent_559 95143043461 p9_ent_560

private noncomputable def p9_sub_562 : DagTree := DagTree.split p9_sub_558 95124041153 p9_sub_561

private noncomputable def p9_ent_563 : DagTree :=
  DagTree.entry 8760619094 7873790089 86444671264 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 25940488278, opp0 := 7873855625, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 1049600, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 25940488278, opp0 := 7873855625, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 7205855, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760684630, opp0 := 25053659273, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 5242880, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8760684630, opp0 := 25053659273, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 3012575, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 76593266825, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 81920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8760619350, opp0 := 76593266825, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 8173535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_564 : DagTree :=
  DagTree.entry 8777908428 7852273923 86440444432 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_565 : DagTree := DagTree.split p9_ent_563 95205290358 p9_ent_564

private noncomputable def p9_ent_566 : DagTree :=
  DagTree.entry 8777909466 7852307205 86440478752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782103770, opp0 := 7852372741, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782103770, opp0 := 7852372741, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 7856501509, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 7856501509, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 25032176389, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 25032176389, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 76571783941, next0 := 155160021024, footprint := 40, threats := ⟨3222011904, 0, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8777975002, opp0 := 76571783941, next0 := 155160021024, footprint := 87, threats := ⟨206208774339, 8255455, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_567 : DagTree :=
  DagTree.entry 8777916422 7852298305 86440476808 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 25032167489, next0 := 103620411528, footprint := 72, threats := ⟨206159216640, 5242881, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8777981958, opp0 := 25032167489, next0 := 103620411528, footprint := 55, threats := ⟨3271569603, 3012574, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_568 : DagTree :=
  DagTree.entry 8782086338 7852273921 86444622340 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782086342, opp0 := 76571750657, next0 := 155164099080, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8782086342, opp0 := 76571750657, next0 := 155164099080, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_569 : DagTree := DagTree.split p9_ent_567 95218393230 p9_ent_568

private noncomputable def p9_sub_570 : DagTree := DagTree.split p9_ent_566 95218388218 p9_sub_569

private noncomputable def p9_sub_571 : DagTree := DagTree.split p9_sub_565 95218352860 p9_sub_570

private noncomputable def p9_sub_572 : DagTree := DagTree.split p9_sub_562 95143043481 p9_sub_571

noncomputable def p9_chunk_573 : DagTree := p9_sub_572

private noncomputable def p9_ent_574 : DagTree :=
  DagTree.entry 8782087362 7852274433 86444623876 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782103746, opp0 := 7852274437, next0 := 86444640264, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8782103746, opp0 := 7852274437, next0 := 86444640264, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782087366, opp0 := 76571751169, next0 := 155164100616, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8782087366, opp0 := 76571751169, next0 := 155164100616, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_575 : DagTree :=
  DagTree.entry 8826126721 7804026944 86440415746 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8830321025, opp0 := 7804031040, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8830321025, opp0 := 7804031040, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 7808221248, next0 := 86444614146, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 7808221248, next0 := 86444614146, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 24983896128, next0 := 103620289026, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 24983896128, next0 := 103620289026, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 76523503680, next0 := 155159896578, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130817, opp0 := 76523503680, next0 := 155159896578, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_576 : DagTree := DagTree.split p9_ent_574 95226711238 p9_ent_575

private noncomputable def p9_ent_577 : DagTree :=
  DagTree.entry 8826126725 7804026946 86440415752 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8830321029, opp0 := 7804031042, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8830321029, opp0 := 7804031042, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 7808221250, next0 := 86444614152, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 7808221250, next0 := 86444614152, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 24983896130, next0 := 103620289032, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 24983896130, next0 := 103620289032, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 76523503682, next0 := 155159896584, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130821, opp0 := 76523503682, next0 := 155159896584, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_578 : DagTree :=
  DagTree.entry 8826126741 7804026954 86440415776 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8830321045, opp0 := 7804031050, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8830321045, opp0 := 7804031050, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 7808221258, next0 := 86444614176, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 7808221258, next0 := 86444614176, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 24983896138, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 24983896138, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 76523503690, next0 := 155159896608, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130837, opp0 := 76523503690, next0 := 155159896608, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_579 : DagTree := DagTree.split p9_ent_577 95266542477 p9_ent_578

private noncomputable def p9_sub_580 : DagTree := DagTree.split p9_sub_576 95266542467 p9_sub_579

private noncomputable def p9_ent_581 : DagTree :=
  DagTree.entry 8826126723 7804027456 86440416260 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_ent_582 : DagTree :=
  DagTree.entry 8826126731 7804027460 86440416272 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_sub_583 : DagTree := DagTree.split p9_ent_581 95266542983 p9_ent_582

private noncomputable def p9_ent_584 : DagTree :=
  DagTree.entry 8826126733 7804027458 86440416272 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_ent_585 : DagTree :=
  DagTree.entry 8826126727 7804028480 86440417288 [(0, .toTable 0)]

private noncomputable def p9_ent_586 : DagTree :=
  DagTree.entry 8826126743 7804028488 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8830321047, opp0 := 7804032584, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8830321047, opp0 := 7804032584, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 7808222792, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 7808222792, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 24983897672, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 24983897672, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 76523505224, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 76523505224, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_587 : DagTree := DagTree.split p9_ent_585 95266544015 p9_ent_586

private noncomputable def p9_sub_588 : DagTree := DagTree.split p9_ent_584 95266543005 p9_sub_587

private noncomputable def p9_sub_589 : DagTree := DagTree.split p9_sub_583 95266543003 p9_sub_588

private noncomputable def p9_sub_590 : DagTree := DagTree.split p9_sub_580 95266542517 p9_sub_589

noncomputable def p9_chunk_591 : DagTree := p9_sub_590

noncomputable def p9_node_592 : DagTree := DagTree.split p9_chunk_573 95226708678 p9_chunk_591

noncomputable def p9_node_593 : DagTree := DagTree.split p9_node_555 95103599099 p9_node_592

noncomputable def p9_node_594 : DagTree := DagTree.split p9_node_518 94949957766 p9_node_593

noncomputable def p9_node_595 : DagTree := DagTree.split p9_node_445 94835261947 p9_node_594

noncomputable def p9_node_596 : DagTree := DagTree.split p9_node_296 94677246428 p9_node_595

private noncomputable def p9_ent_597 : DagTree :=
  DagTree.entry 8826126747 7804028484 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 7808222788, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 7808222788, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 24983897668, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 24983897668, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 76523505220, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 76523505220, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_598 : DagTree :=
  DagTree.entry 8826126749 7804028482 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 7808222786, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 7808222786, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 24983897666, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 24983897666, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 76523505218, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 76523505218, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_599 : DagTree := DagTree.split p9_ent_597 95266544059 p9_ent_598

private noncomputable def p9_ent_600 : DagTree :=
  DagTree.entry 8826127755 7804027476 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 7808221780, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 7808221780, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 24983896660, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 24983896660, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 76523504212, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826131851, opp0 := 76523504212, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_601 : DagTree :=
  DagTree.entry 8826127757 7804027474 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 7808221778, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 7808221778, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 24983896658, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 24983896658, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 76523504210, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826131853, opp0 := 76523504210, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_602 : DagTree := DagTree.split p9_ent_600 95266545067 p9_ent_601

private noncomputable def p9_sub_603 : DagTree := DagTree.split p9_sub_599 95266544061 p9_sub_602

private noncomputable def p9_ent_604 : DagTree :=
  DagTree.entry 8826127765 7804027466 86440417312 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8830322069, opp0 := 7804031562, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8830322069, opp0 := 7804031562, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 7808221770, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 7808221770, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 24983896650, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4456448, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 24983896650, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3799007, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 76523504202, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 8826131861, opp0 := 76523504202, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_605 : DagTree :=
  DagTree.entry 8826126727 7808221760 86444610568 [(0, .toTable 0)]

private noncomputable def p9_sub_606 : DagTree := DagTree.split p9_ent_604 95266545077 p9_ent_605

private noncomputable def p9_ent_607 : DagTree :=
  DagTree.entry 8826126743 7808221768 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 7808222792, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130839, opp0 := 7808222792, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 7808225864, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 7808225864, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24988090952, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 24988090952, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 76527698504, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8826127767, opp0 := 76527698504, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_608 : DagTree :=
  DagTree.entry 8826126747 7808221764 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 7808222788, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130843, opp0 := 7808222788, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 24988090948, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 24988090948, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 76527698500, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 65536, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8826127771, opp0 := 76527698500, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_609 : DagTree := DagTree.split p9_ent_607 95270737335 p9_ent_608

private noncomputable def p9_sub_610 : DagTree := DagTree.split p9_sub_606 95270737295 p9_sub_609

private noncomputable def p9_sub_611 : DagTree := DagTree.split p9_sub_603 95266545069 p9_sub_610

noncomputable def p9_chunk_612 : DagTree := p9_sub_611

private noncomputable def p9_ent_613 : DagTree :=
  DagTree.entry 8826126749 7808221762 86444610592 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 7808222786, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 8826130845, opp0 := 7808222786, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 24988090946, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 24988090946, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 76527698498, next0 := 155164088352, footprint := 36, threats := ⟨3221237760, 65536, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8826127773, opp0 := 76527698498, next0 := 155164088352, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_614 : DagTree :=
  DagTree.entry 8895356942 7734824977 86440444000 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26075226126, opp0 := 7739019281, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26075226126, opp0 := 7739019281, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899551246, opp0 := 24914694161, next0 := 103624507488, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8899551246, opp0 := 24914694161, next0 := 103624507488, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899551246, opp0 := 76454301713, next0 := 155164115040, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8899551246, opp0 := 76454301713, next0 := 155164115040, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_615 : DagTree := DagTree.split p9_ent_613 95270737341 p9_ent_614

private noncomputable def p9_ent_616 : DagTree :=
  DagTree.entry 8895389702 7734890497 86440542280 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26075258886, opp0 := 7739084801, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26075258886, opp0 := 7739084801, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584006, opp0 := 24914759681, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8899584006, opp0 := 24914759681, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584006, opp0 := 76454367233, next0 := 155164213320, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8899584006, opp0 := 76454367233, next0 := 155164213320, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_617 : DagTree :=
  DagTree.entry 8895389718 7734890505 86440542304 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26075258902, opp0 := 7739084809, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26075258902, opp0 := 7739084809, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584022, opp0 := 24914759689, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8899584022, opp0 := 24914759689, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584022, opp0 := 76454367241, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8899584022, opp0 := 76454367241, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_618 : DagTree := DagTree.split p9_ent_616 95335931982 p9_ent_617

private noncomputable def p9_sub_619 : DagTree := DagTree.split p9_sub_615 95335800942 p9_sub_618

private noncomputable def p9_ent_620 : DagTree :=
  DagTree.entry 8895389722 7734890501 86440542304 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26075258906, opp0 := 7739084805, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26075258906, opp0 := 7739084805, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584026, opp0 := 24914759685, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8899584026, opp0 := 24914759685, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8899584026, opp0 := 76454367237, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8899584026, opp0 := 76454367237, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_621 : DagTree :=
  DagTree.entry 8895361052 7739047939 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26075230236, opp0 := 7739113475, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26075230236, opp0 := 7739113475, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8895426588, opp0 := 24918917123, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8895426588, opp0 := 24918917123, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_622 : DagTree := DagTree.split p9_ent_620 95335932026 p9_ent_621

private noncomputable def p9_ent_623 : DagTree :=
  DagTree.entry 8912134146 7718080513 86440476740 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_624 : DagTree :=
  DagTree.entry 8912134154 7718080517 86440476752 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_625 : DagTree :=
  DagTree.entry 8912134150 7718146049 86440542280 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003334, opp0 := 7722340353, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003334, opp0 := 7722340353, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 24898015233, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 24898015233, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 76437622785, next0 := 155164213320, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328454, opp0 := 76437622785, next0 := 155164213320, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_626 : DagTree := DagTree.split p9_ent_624 95352610906 p9_ent_625

private noncomputable def p9_sub_627 : DagTree := DagTree.split p9_ent_623 95352610886 p9_sub_626

private noncomputable def p9_sub_628 : DagTree := DagTree.split p9_sub_622 95340032124 p9_sub_627

private noncomputable def p9_sub_629 : DagTree := DagTree.split p9_sub_619 95335932022 p9_sub_628

noncomputable def p9_chunk_630 : DagTree := p9_sub_629

noncomputable def p9_node_631 : DagTree := DagTree.split p9_chunk_612 95270737339 p9_chunk_630

private noncomputable def p9_ent_632 : DagTree :=
  DagTree.entry 8912134166 7718146057 86440542304 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003350, opp0 := 7722340361, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003350, opp0 := 7722340361, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 24898015241, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 24898015241, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 76437622793, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328470, opp0 := 76437622793, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_633 : DagTree :=
  DagTree.entry 8912134170 7718146053 86440542304 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003354, opp0 := 7722340357, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003354, opp0 := 7722340357, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 24898015237, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 24898015237, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 76437622789, next0 := 155164213344, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916328474, opp0 := 76437622789, next0 := 155164213344, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_634 : DagTree := DagTree.split p9_ent_632 95352676470 p9_ent_633

private noncomputable def p9_ent_635 : DagTree :=
  DagTree.entry 8912134150 7722274817 86444671048 [(0, .toTable 0), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003334, opp0 := 7722340353, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003334, opp0 := 7722340353, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912199686, opp0 := 24902144001, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912199686, opp0 := 24902144001, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p9_ent_636 : DagTree :=
  DagTree.entry 8912134158 7722274833 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003342, opp0 := 7722340369, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003342, opp0 := 7722340369, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912199694, opp0 := 24902144017, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912199694, opp0 := 24902144017, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_637 : DagTree := DagTree.split p9_ent_635 95356805198 p9_ent_636

private noncomputable def p9_sub_638 : DagTree := DagTree.split p9_sub_634 95352676474 p9_sub_637

private noncomputable def p9_ent_639 : DagTree :=
  DagTree.entry 8912134166 7722274825 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003350, opp0 := 7722340361, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003350, opp0 := 7722340361, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912199702, opp0 := 24902144009, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912199702, opp0 := 24902144009, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_640 : DagTree :=
  DagTree.entry 8912134170 7722274821 86444671072 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26092003354, opp0 := 7722340357, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 26092003354, opp0 := 7722340357, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8912199706, opp0 := 24902144005, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 8912199706, opp0 := 24902144005, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_641 : DagTree := DagTree.split p9_ent_639 95356805238 p9_ent_640

private noncomputable def p9_ent_642 : DagTree :=
  DagTree.entry 8943608131 7690801280 86444671492 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26123477315, opp0 := 7690866816, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26123477315, opp0 := 7690866816, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8943673667, opp0 := 24870670464, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8943673667, opp0 := 24870670464, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_643 : DagTree :=
  DagTree.entry 8943609155 7690801792 86444673028 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26123478339, opp0 := 7690867328, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26123478339, opp0 := 7690867328, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8943674691, opp0 := 24870670976, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 524288, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8943674691, opp0 := 24870670976, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_644 : DagTree :=
  DagTree.entry 8945246465 7689228480 86444737026 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26125115649, opp0 := 7689228482, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26125115649, opp0 := 7689228482, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8945246467, opp0 := 24869097664, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8945246467, opp0 := 24869097664, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146384199937, opp0 := 76408705216, next0 := 292603167234, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146384199937, opp0 := 76408705216, next0 := 292603167234, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_645 : DagTree := DagTree.split p9_ent_643 95388282183 p9_ent_644

private noncomputable def p9_sub_646 : DagTree := DagTree.split p9_ent_642 95388279623 p9_sub_645

private noncomputable def p9_sub_647 : DagTree := DagTree.split p9_sub_641 95356805242 p9_sub_646

private noncomputable def p9_sub_648 : DagTree := DagTree.split p9_sub_638 95356805230 p9_sub_647

noncomputable def p9_chunk_649 : DagTree := p9_sub_648

private noncomputable def p9_ent_650 : DagTree :=
  DagTree.entry 8945246467 7689228992 86444737540 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26125115651, opp0 := 7689230016, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26125115651, opp0 := 7689230016, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8945247491, opp0 := 24869098176, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8945247491, opp0 := 24869098176, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p9_ent_651 : DagTree :=
  DagTree.entry 8947802433 7686606978 86444671492 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26127671617, opp0 := 7686672514, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 524288, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26127671617, opp0 := 7686672514, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8947867969, opp0 := 24866476162, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 524288, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8947867969, opp0 := 24866476162, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 7731167, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_652 : DagTree := DagTree.split p9_ent_650 95389984007 p9_ent_651

private noncomputable def p9_ent_653 : DagTree :=
  DagTree.entry 8947867969 7686607490 86444737540 []

private noncomputable def p9_ent_654 : DagTree :=
  DagTree.entry 8966742017 7667732674 86444736772 [(5, .toMirror 6)]

private noncomputable def p9_sub_655 : DagTree := DagTree.split p9_ent_653 95392605509 p9_ent_654

private noncomputable def p9_sub_656 : DagTree := DagTree.split p9_sub_652 95392473925 p9_sub_655

private noncomputable def p9_ent_657 : DagTree :=
  DagTree.entry 8977162561 7653118082 86440542724 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26157031745, opp0 := 7657312386, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26157031745, opp0 := 7657312386, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 24832987266, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 24832987266, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 76372594818, next0 := 155164213764, footprint := 33, threats := ⟨3221225475, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8981356865, opp0 := 76372594818, next0 := 155164213764, footprint := 94, threats := ⟨206209560768, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_658 : DagTree :=
  DagTree.entry 8977162561 7657246850 86444671492 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26157031745, opp0 := 7657312386, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26157031745, opp0 := 7657312386, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8977228097, opp0 := 24837116034, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8977228097, opp0 := 24837116034, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_sub_659 : DagTree := DagTree.split p9_ent_657 95417705285 p9_ent_658

private noncomputable def p9_ent_660 : DagTree :=
  DagTree.entry 8977162563 7657248384 86444673028 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 26157031747, opp0 := 7657313920, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 16, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 26157031747, opp0 := 7657313920, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255439, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8977228099, opp0 := 24837117568, next0 := 103624607748, footprint := 65, threats := ⟨206158430211, 0, 1, 4194320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 8977228099, opp0 := 24837117568, next0 := 103624607748, footprint := 62, threats := ⟨3272356032, 8255455, 798914, 2197000⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_661 : DagTree :=
  DagTree.entry 9700646997 6665277450 86176186528 [(1, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p9_ent_662 : DagTree :=
  DagTree.entry 9700663381 6665277578 86176203040 []

private noncomputable def p9_sub_663 : DagTree := DagTree.split p9_ent_661 95876833525 p9_ent_662

private noncomputable def p9_sub_664 : DagTree := DagTree.split p9_ent_660 95421835591 p9_sub_663

private noncomputable def p9_sub_665 : DagTree := DagTree.split p9_sub_659 95421834053 p9_sub_664

private noncomputable def p9_sub_666 : DagTree := DagTree.split p9_sub_656 95411478789 p9_sub_665

noncomputable def p9_chunk_667 : DagTree := p9_sub_666

noncomputable def p9_node_668 : DagTree := DagTree.split p9_chunk_649 95389983491 p9_chunk_667

noncomputable def p9_node_669 : DagTree := DagTree.split p9_node_631 95352676430 p9_node_668

private noncomputable def p9_ent_670 : DagTree :=
  DagTree.entry 9700663381 6933712906 86444638368 []

private noncomputable def p9_ent_671 : DagTree :=
  DagTree.entry 9834865026 6799495233 86444622340 [(5, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_672 : DagTree := DagTree.split p9_ent_670 96145301749 p9_ent_671

private noncomputable def p9_ent_673 : DagTree :=
  DagTree.entry 9906229256 6728245255 86444736592 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098440, opp0 := 6728245271, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098440, opp0 := 6728245271, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9906229272, opp0 := 23908114439, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 9906229272, opp0 := 23908114439, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p9_ent_674 : DagTree :=
  DagTree.entry 9906229384 6728245319 86444736784 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27086098568, opp0 := 6728245335, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 2, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 27086098568, opp0 := 6728245335, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9906229400, opp0 := 23908114503, next0 := 103624605984, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 9906229400, opp0 := 23908114503, next0 := 103624605984, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p9_sub_675 : DagTree := DagTree.split p9_ent_673 96350965848 p9_ent_674

private noncomputable def p9_sub_676 : DagTree := DagTree.split p9_sub_672 96279487366 p9_sub_675

private noncomputable def p9_ent_677 : DagTree :=
  DagTree.entry 9969078401 6665273410 86444613892 [(0, .toTable 0), (1, .toTable 1), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p9_ent_678 : DagTree :=
  DagTree.entry 9969078409 6665273414 86444613904 [(0, .toTable 2), (1, .toTable 1), (5, .toTable 2), (6, .toExpr 6 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p9_sub_679 : DagTree := DagTree.split p9_ent_677 96413692293 p9_ent_678

private noncomputable def p9_ent_680 : DagTree :=
  DagTree.entry 9969078913 6665273666 86444614660 [(0, .toTable 0), (1, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_681 : DagTree :=
  DagTree.entry 9969078921 6665273670 86444614672 [(0, .toTable 1), (1, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_682 : DagTree :=
  DagTree.entry 9969078917 6665274690 86444615688 [(0, .toTable 0), (5, .toTable 0), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032389, opp0 := 75384751426, next0 := 292603045896, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147408032389, opp0 := 75384751426, next0 := 292603045896, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_683 : DagTree := DagTree.split p9_ent_681 96413693593 p9_ent_682

private noncomputable def p9_sub_684 : DagTree := DagTree.split p9_ent_680 96413693573 p9_sub_683

private noncomputable def p9_sub_685 : DagTree := DagTree.split p9_sub_679 96413692313 p9_sub_684

private noncomputable def p9_sub_686 : DagTree := DagTree.split p9_sub_676 96350966168 p9_sub_685

noncomputable def p9_chunk_687 : DagTree := p9_sub_686

private noncomputable def p9_ent_688 : DagTree :=
  DagTree.entry 9969078933 6665274698 86444615712 [(5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032405, opp0 := 75384751434, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147408032405, opp0 := 75384751434, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_689 : DagTree :=
  DagTree.entry 9969078937 6665274694 86444615712 [(5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408032409, opp0 := 75384751430, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147408032409, opp0 := 75384751430, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_690 : DagTree := DagTree.split p9_ent_688 96413694645 p9_ent_689

private noncomputable def p9_ent_691 : DagTree :=
  DagTree.entry 9969079945 6665273686 86444615712 [(5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 147408033417, opp0 := 75384750422, next0 := 292603045920, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 147408033417, opp0 := 75384750422, next0 := 292603045920, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_692 : DagTree :=
  DagTree.entry 9969086601 6665273430 86444622112 []

private noncomputable def p9_sub_693 : DagTree := DagTree.split p9_ent_691 96413695657 p9_ent_692

private noncomputable def p9_sub_694 : DagTree := DagTree.split p9_sub_690 96413694649 p9_sub_693

private noncomputable def p9_ent_695 : DagTree :=
  DagTree.entry 10740901440 5373481344 85924644865 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_ent_696 : DagTree :=
  DagTree.entry 10740917312 5373465472 85924644865 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_sub_697 : DagTree := DagTree.split p9_ent_695 96665546305 p9_ent_696

private noncomputable def p9_ent_698 : DagTree :=
  DagTree.entry 10743529554 5370851469 85924643104 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (5, .toTable 4), (6, .toExpr 6 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p9_ent_699 : DagTree :=
  DagTree.entry 10745053378 5386104833 85941420292 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_700 : DagTree :=
  DagTree.entry 10756046979 5370851404 85937160464 [(0, .toTable 4), (2, .toTable 0), (3, .toTable 0), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_sub_701 : DagTree := DagTree.split p9_ent_699 96686473670 p9_ent_700

private noncomputable def p9_sub_702 : DagTree := DagTree.split p9_ent_698 96668172658 p9_sub_701

private noncomputable def p9_sub_703 : DagTree := DagTree.split p9_sub_697 96665562177 p9_sub_702

private noncomputable def p9_sub_704 : DagTree := DagTree.split p9_sub_694 96413708713 p9_sub_703

noncomputable def p9_chunk_705 : DagTree := p9_sub_704

noncomputable def p9_node_706 : DagTree := DagTree.split p9_chunk_687 96413694605 p9_chunk_705

private noncomputable def p9_ent_707 : DagTree :=
  DagTree.entry 10756046995 5370916940 85937226016 [(3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_ent_708 : DagTree :=
  DagTree.entry 10756046995 5375045708 85941354784 [(2, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 6)]

private noncomputable def p9_sub_709 : DagTree := DagTree.split p9_ent_707 96693273011 p9_ent_708

private noncomputable def p9_ent_710 : DagTree :=
  DagTree.entry 10760241218 5370851341 85941354640 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (2, .toTable 0), (4, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_ent_711 : DagTree :=
  DagTree.entry 10760241234 5370916877 85941420192 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10827350098, opp0 := 5404471309, next0 := 86042083488, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10827350098, opp0 := 5404471309, next0 := 86042083488, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_sub_712 : DagTree := DagTree.split p9_ent_710 96701595858 p9_ent_711

private noncomputable def p9_sub_713 : DagTree := DagTree.split p9_sub_709 96697401779 p9_sub_712

private noncomputable def p9_ent_714 : DagTree :=
  DagTree.entry 10738263630 5422256529 85970782240 [(3, .toTable 5), (4, .toTable 4), (5, .toTable 3), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10742457934, opp0 := 74141733265, next0 := 154694453280, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 10742457934, opp0 := 74141733265, next0 := 154694453280, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_715 : DagTree :=
  DagTree.entry 10759807041 5404905858 85974974980 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759807045, opp0 := 22584775042, next0 := 103154844168, footprint := 80, threats := ⟨206208761856, 0, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10759807045, opp0 := 22584775042, next0 := 103154844168, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759807045, opp0 := 74124382594, next0 := 154694451720, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10759807045, opp0 := 74124382594, next0 := 154694451720, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_716 : DagTree := DagTree.split p9_ent_714 96709045870 p9_ent_715

private noncomputable def p9_ent_717 : DagTree :=
  DagTree.entry 10759808065 5404906370 85974976516 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10826916929, opp0 := 5404906374, next0 := 86042085384, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10826916929, opp0 := 5404906374, next0 := 86042085384, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 22584775554, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 0, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 22584775554, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8255455, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 74124383106, next0 := 154694453256, footprint := 48, threats := ⟨3271557120, 2621440, 4224, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10759808069, opp0 := 74124383106, next0 := 154694453256, footprint := 79, threats := ⟨206159229123, 5634015, 794691, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_718 : DagTree :=
  DagTree.entry 10774455872 5390258560 85974976513 []

private noncomputable def p9_ent_719 : DagTree :=
  DagTree.entry 10774471744 5390242688 85974976513 []

private noncomputable def p9_sub_720 : DagTree := DagTree.split p9_ent_718 96749432385 p9_ent_719

private noncomputable def p9_sub_721 : DagTree := DagTree.split p9_ent_717 96734784581 p9_sub_720

private noncomputable def p9_sub_722 : DagTree := DagTree.split p9_sub_716 96734782021 p9_sub_721

private noncomputable def p9_sub_723 : DagTree := DagTree.split p9_sub_713 96701661426 p9_sub_722

noncomputable def p9_chunk_724 : DagTree := p9_sub_723

private noncomputable def p9_ent_725 : DagTree :=
  DagTree.entry 10789093569 5371425024 85970780674 [(0, .toTable 0), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27968962753, opp0 := 5375619328, next0 := 103154844162, footprint := 80, threats := ⟨206208761856, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27968962753, opp0 := 5375619328, next0 := 103154844162, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 5438533888, next0 := 86042083842, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 5438533888, next0 := 86042083842, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 22551294208, next0 := 103154844162, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 22551294208, next0 := 103154844162, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 74090901760, next0 := 154694451714, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 74090901760, next0 := 154694451714, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_726 : DagTree :=
  DagTree.entry 10789093573 5371425026 85970780680 [(0, .toTable 4), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27968962757, opp0 := 5375619330, next0 := 103154844168, footprint := 80, threats := ⟨206208761856, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27968962757, opp0 := 5375619330, next0 := 103154844168, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 22551294210, next0 := 103154844168, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 22551294210, next0 := 103154844168, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 74090901762, next0 := 154694451720, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 74090901762, next0 := 154694451720, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_727 : DagTree := DagTree.split p9_ent_725 96759874243 p9_ent_726

private noncomputable def p9_ent_728 : DagTree :=
  DagTree.entry 10789093589 5371425034 85970780704 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 27968962773, opp0 := 5375619338, next0 := 103154844192, footprint := 80, threats := ⟨206208761856, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 27968962773, opp0 := 5375619338, next0 := 103154844192, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 22551294218, next0 := 103154844192, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 22551294218, next0 := 103154844192, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 74090901770, next0 := 154694451744, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 74090901770, next0 := 154694451744, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_729 : DagTree :=
  DagTree.entry 10789601411 5370851420 85970714912 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 66))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p9_sub_730 : DagTree := DagTree.split p9_ent_728 96759874293 p9_ent_729

private noncomputable def p9_sub_731 : DagTree := DagTree.split p9_sub_727 96759874253 p9_sub_730

private noncomputable def p9_ent_732 : DagTree :=
  DagTree.entry 10789601427 5375111244 85974974752 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p9_ent_733 : DagTree :=
  DagTree.entry 10793795650 5370851357 85974909088 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 66))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 66)))]

private noncomputable def p9_sub_734 : DagTree := DagTree.split p9_ent_732 96764576179 p9_ent_733

private noncomputable def p9_ent_735 : DagTree :=
  DagTree.entry 10789093569 5438533632 86037889282 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 5438533888, next0 := 86042083842, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 5438533888, next0 := 86042083842, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 22618402816, next0 := 103221952770, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 22618402816, next0 := 103221952770, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 74158010368, next0 := 154761560322, footprint := 34, threats := ⟨3221225664, 2097154, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10793287873, opp0 := 74158010368, next0 := 154761560322, footprint := 93, threats := ⟨206209560579, 6158301, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_736 : DagTree :=
  DagTree.entry 10789093573 5438533634 86037889288 [(0, .toTable 0), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 5438533890, next0 := 86042083848, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 22618402818, next0 := 103221952776, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 22618402818, next0 := 103221952776, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 74158010370, next0 := 154761560328, footprint := 34, threats := ⟨3221225664, 2097154, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10793287877, opp0 := 74158010370, next0 := 154761560328, footprint := 93, threats := ⟨206209560579, 6158301, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_737 : DagTree :=
  DagTree.entry 10789093589 5438533642 86037889312 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 5438533898, next0 := 86042083872, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 22618402826, next0 := 103221952800, footprint := 66, threats := ⟨206158430400, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 22618402826, next0 := 103221952800, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 74158010378, next0 := 154761560352, footprint := 34, threats := ⟨3221225664, 2097154, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 10793287893, opp0 := 74158010378, next0 := 154761560352, footprint := 93, threats := ⟨206209560579, 6158301, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_738 : DagTree := DagTree.split p9_ent_736 96826982861 p9_ent_737

private noncomputable def p9_sub_739 : DagTree := DagTree.split p9_ent_735 96826982851 p9_sub_738

private noncomputable def p9_sub_740 : DagTree := DagTree.split p9_sub_734 96768704738 p9_sub_739

private noncomputable def p9_sub_741 : DagTree := DagTree.split p9_sub_731 96760316323 p9_sub_740

noncomputable def p9_chunk_742 : DagTree := p9_sub_741

noncomputable def p9_node_743 : DagTree := DagTree.split p9_chunk_724 96749448257 p9_chunk_742

noncomputable def p9_node_744 : DagTree := DagTree.split p9_node_706 96693207443 p9_node_743

noncomputable def p9_node_745 : DagTree := DagTree.split p9_node_669 95876866421 p9_node_744

private noncomputable def p9_ent_746 : DagTree :=
  DagTree.entry 10789093571 5442727936 86042083588 [(0, .toTable 1), (1, .toTable 4), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_ent_747 : DagTree :=
  DagTree.entry 10789093827 5442727940 86042083848 []

private noncomputable def p9_sub_748 : DagTree := DagTree.split p9_ent_746 96831177159 p9_ent_747

private noncomputable def p9_ent_749 : DagTree :=
  DagTree.entry 10789093829 5442727938 86042083848 []

private noncomputable def p9_ent_750 : DagTree :=
  DagTree.entry 10789093845 5442727946 86042083872 []

private noncomputable def p9_sub_751 : DagTree := DagTree.split p9_ent_749 96831177677 p9_ent_750

private noncomputable def p9_sub_752 : DagTree := DagTree.split p9_sub_748 96831177675 p9_sub_751

private noncomputable def p9_ent_753 : DagTree :=
  DagTree.entry 10823155843 5404405836 86037823760 []

private noncomputable def p9_ent_754 : DagTree :=
  DagTree.entry 10823155859 5404471372 86037889312 []

private noncomputable def p9_sub_755 : DagTree := DagTree.split p9_ent_753 96860979603 p9_ent_754

private noncomputable def p9_ent_756 : DagTree :=
  DagTree.entry 10823155859 5408600140 86042018080 []

private noncomputable def p9_ent_757 : DagTree :=
  DagTree.entry 10856202437 5371425034 86037889552 [(4, .toTable 1)]

private noncomputable def p9_sub_758 : DagTree := DagTree.split p9_ent_756 96865173939 p9_ent_757

private noncomputable def p9_sub_759 : DagTree := DagTree.split p9_sub_755 96861045171 p9_sub_758

private noncomputable def p9_sub_760 : DagTree := DagTree.split p9_sub_752 96831177717 p9_sub_759

noncomputable def p9_chunk_761 : DagTree := p9_sub_760

private noncomputable def p9_ent_762 : DagTree :=
  DagTree.entry 10789093571 5572751360 86172107012 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (1, .toTable 3), (3, .toTable 0), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_ent_763 : DagTree :=
  DagTree.entry 10789070272 5576856065 86176188418 [(0, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p9_sub_764 : DagTree := DagTree.split p9_ent_762 96961200583 p9_ent_763

private noncomputable def p9_ent_765 : DagTree :=
  DagTree.entry 10789070276 5576856067 86176188424 []

private noncomputable def p9_ent_766 : DagTree :=
  DagTree.entry 10789093575 5576945664 86176301320 [(0, .toTable 1)]

private noncomputable def p9_sub_767 : DagTree := DagTree.split p9_ent_765 96965258700 p9_ent_766

private noncomputable def p9_sub_768 : DagTree := DagTree.split p9_sub_764 96965258690 p9_sub_767

private noncomputable def p9_ent_769 : DagTree :=
  DagTree.entry 10789093831 5576945672 86176301584 []

private noncomputable def p9_ent_770 : DagTree :=
  DagTree.entry 10793287875 5572751616 86176301572 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 5841187072, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 2097152, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 5841187072, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 6158303, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 22752620800, next0 := 103356170760, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 22752620800, next0 := 103356170760, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 74292228352, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10793287879, opp0 := 74292228352, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_771 : DagTree := DagTree.split p9_ent_769 96965395415 p9_ent_770

private noncomputable def p9_ent_772 : DagTree :=
  DagTree.entry 10823139603 5538579148 86171980832 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p9_ent_773 : DagTree :=
  DagTree.entry 10826842561 5539131906 86176236548 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 1))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 1))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 1)))]

private noncomputable def p9_ent_774 : DagTree :=
  DagTree.entry 10856202949 5505642762 86172107792 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_775 : DagTree := DagTree.split p9_ent_773 97003079109 p9_ent_774

private noncomputable def p9_sub_776 : DagTree := DagTree.split p9_ent_772 96995120435 p9_sub_775

private noncomputable def p9_sub_777 : DagTree := DagTree.split p9_sub_771 96969589447 p9_sub_776

private noncomputable def p9_sub_778 : DagTree := DagTree.split p9_sub_768 96965394895 p9_sub_777

noncomputable def p9_chunk_779 : DagTree := p9_sub_778

noncomputable def p9_node_780 : DagTree := DagTree.split p9_chunk_761 96894091989 p9_chunk_779

private noncomputable def p9_ent_781 : DagTree :=
  DagTree.entry 10860396993 5505644034 86176303108 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11128832449, opp0 := 5505644038, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11128832449, opp0 := 5505644038, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 5774079490, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 5774079490, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 22685513218, next0 := 103356172296, footprint := 80, threats := ⟨206208761856, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 22685513218, next0 := 103356172296, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74225120770, next0 := 154895779848, footprint := 48, threats := ⟨3271557120, 2629632, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10860396997, opp0 := 74225120770, next0 := 154895779848, footprint := 79, threats := ⟨206159229123, 5625823, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_782 : DagTree :=
  DagTree.entry 10872481358 5489365393 86172108832 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11140916814, opp0 := 5493559697, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 1048576, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11140916814, opp0 := 5493559697, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7206879, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 5757800849, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 1048576, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 5757800849, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 7206879, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 22669234577, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 22669234577, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 74208842129, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10876675662, opp0 := 74208842129, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_783 : DagTree := DagTree.split p9_ent_781 97036700101 p9_ent_782

private noncomputable def p9_ent_784 : DagTree :=
  DagTree.entry 10923311299 5442728192 86176301572 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746755, opp0 := 5442728196, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 0, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11191746755, opp0 := 5442728196, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 8255455, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28103180483, opp0 := 5711163648, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 28103180483, opp0 := 5711163648, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11191746755, opp0 := 22622597376, next0 := 103624606212, footprint := 65, threats := ⟨206158430211, 0, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 11191746755, opp0 := 22622597376, next0 := 103624606212, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 10923311303, opp0 := 74162204928, next0 := 154895778312, footprint := 48, threats := ⟨3271557120, 2695168, 4096, 6357504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 10923311303, opp0 := 74162204928, next0 := 154895778312, footprint := 79, threats := ⟨206159229123, 5560287, 794819, 33816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_785 : DagTree :=
  DagTree.entry 10789093827 5841186816 86440542724 []

private noncomputable def p9_sub_786 : DagTree := DagTree.split p9_ent_784 97099612871 p9_ent_785

private noncomputable def p9_sub_787 : DagTree := DagTree.split p9_sub_783 97044590190 p9_sub_786

private noncomputable def p9_ent_788 : DagTree :=
  DagTree.entry 10789070274 5845291521 86444623876 [(5, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_ent_789 : DagTree :=
  DagTree.entry 11047043266 5587431425 86444736772 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_790 : DagTree := DagTree.split p9_ent_788 97233694150 p9_ent_789

private noncomputable def p9_ent_791 : DagTree :=
  DagTree.entry 11095285825 5539123586 86444671492 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 5539189122, next0 := 86444737032, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 5539189122, next0 := 86444737032, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 22718992770, next0 := 103624540680, footprint := 68, threats := ⟨206158442496, 650, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 22718992770, next0 := 103624540680, footprint := 59, threats := ⟨3272343747, 8254805, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 74258600322, next0 := 155164148232, footprint := 36, threats := ⟨3221237760, 2663050, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11095285829, opp0 := 74258600322, next0 := 155164148232, footprint := 91, threats := ⟨206209548483, 5592405, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_792 : DagTree :=
  DagTree.entry 11095286849 5539124098 86444673028 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11095286853, opp0 := 5539189634, next0 := 86444738568, footprint := 96, threats := ⟨209379655680, 2621440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11095286853, opp0 := 5539189634, next0 := 86444738568, footprint := 31, threats := ⟨51130563, 5634015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_793 : DagTree :=
  DagTree.entry 11812471172 4312269379 85935002632 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11812475268, opp0 := 4312270403, next0 := 85935007752, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11812475268, opp0 := 4312270403, next0 := 85935007752, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11812472196, opp0 := 21492138563, next0 := 103114872840, footprint := 68, threats := ⟨206158442496, 520, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 11812472196, opp0 := 21492138563, next0 := 103114872840, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11812472196, opp0 := 73031746115, next0 := 154654480392, footprint := 36, threats := ⟨3221237760, 2662920, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11812472196, opp0 := 73031746115, next0 := 154654480392, footprint := 91, threats := ⟨206209548483, 5592535, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_794 : DagTree := DagTree.split p9_ent_792 97539959877 p9_ent_793

private noncomputable def p9_sub_795 : DagTree := DagTree.split p9_ent_791 97539957317 p9_sub_794

private noncomputable def p9_sub_796 : DagTree := DagTree.split p9_sub_790 97491780038 p9_sub_795

private noncomputable def p9_sub_797 : DagTree := DagTree.split p9_sub_787 97229636551 p9_sub_796

noncomputable def p9_chunk_798 : DagTree := p9_sub_797

private noncomputable def p9_ent_799 : DagTree :=
  DagTree.entry 11812471180 4314366531 85937099792 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_ent_800 : DagTree :=
  DagTree.entry 11812471196 4314367555 85937100832 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 21494236739, next0 := 103121164320, footprint := 68, threats := ⟨206158442496, 512, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 21494236739, next0 := 103121164320, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 73033844291, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2662912, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11816665500, opp0 := 73033844291, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_801 : DagTree := DagTree.split p9_ent_799 97749570972 p9_ent_800

private noncomputable def p9_ent_802 : DagTree :=
  DagTree.entry 11812472204 4314366547 85937100832 [(3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816666508, opp0 := 21494235731, next0 := 103121164320, footprint := 68, threats := ⟨206158442496, 512, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 11816666508, opp0 := 21494235731, next0 := 103121164320, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11816666508, opp0 := 73033843283, next0 := 154660771872, footprint := 36, threats := ⟨3221237760, 2662912, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 11816666508, opp0 := 73033843283, next0 := 154660771872, footprint := 91, threats := ⟨206209548483, 5592543, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_803 : DagTree :=
  DagTree.entry 11812471196 4318560835 85941294112 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_sub_804 : DagTree := DagTree.split p9_ent_802 97749573036 p9_ent_803

private noncomputable def p9_sub_805 : DagTree := DagTree.split p9_sub_801 97749572028 p9_sub_804

private noncomputable def p9_ent_806 : DagTree :=
  DagTree.entry 11812475292 4318561859 85941299232 []

private noncomputable def p9_ent_807 : DagTree :=
  DagTree.entry 11812476300 4318560851 85941299232 []

private noncomputable def p9_sub_808 : DagTree := DagTree.split p9_ent_806 97753774524 p9_ent_807

private noncomputable def p9_ent_809 : DagTree :=
  DagTree.entry 11812471196 4347920963 85970654240 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_ent_810 : DagTree :=
  DagTree.entry 11812475292 4347921987 85970659360 []

private noncomputable def p9_ent_811 : DagTree :=
  DagTree.entry 11812476300 4347920979 85970659360 []

private noncomputable def p9_sub_812 : DagTree := DagTree.split p9_ent_810 97783134652 p9_ent_811

private noncomputable def p9_sub_813 : DagTree := DagTree.split p9_ent_809 97783125436 p9_sub_812

private noncomputable def p9_sub_814 : DagTree := DagTree.split p9_sub_808 97753775532 p9_sub_813

private noncomputable def p9_sub_815 : DagTree := DagTree.split p9_sub_805 97753765308 p9_sub_814

noncomputable def p9_chunk_816 : DagTree := p9_sub_815

noncomputable def p9_node_817 : DagTree := DagTree.split p9_chunk_798 97747473804 p9_chunk_816

noncomputable def p9_node_818 : DagTree := DagTree.split p9_node_780 97028310741 p9_node_817

private noncomputable def p9_ent_819 : DagTree :=
  DagTree.entry 11812472220 4352115267 85974849568 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 66048, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 80531948956, opp0 := 21531984451, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8189407, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 20, threats := ⟨50343936, 512, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 28992341404, opp0 := 73071592003, next0 := 171874195488, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_820 : DagTree :=
  DagTree.entry 11813016718 4351632209 85974911008 [(4, .toTable 4)]

private noncomputable def p9_sub_821 : DagTree := DagTree.split p9_ent_819 97787321788 p9_ent_820

private noncomputable def p9_ent_822 : DagTree :=
  DagTree.entry 11813016778 4351632149 85974911008 [(4, .toTable 4)]

private noncomputable def p9_ent_823 : DagTree :=
  DagTree.entry 11846054402 4318593473 85974909956 [(0, .toTable 2), (1, .toTable 5), (2, .toTable 5), (4, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p9_sub_824 : DagTree := DagTree.split p9_ent_822 97787927786 p9_ent_823

private noncomputable def p9_sub_825 : DagTree := DagTree.split p9_sub_821 97787927726 p9_sub_824

private noncomputable def p9_ent_826 : DagTree :=
  DagTree.entry 11846119938 4318593477 85974975496 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025989122, opp0 := 4318594501, next0 := 103154845704, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025989122, opp0 := 4318594501, next0 := 103154845704, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toMirror 6)]

private noncomputable def p9_ent_827 : DagTree :=
  DagTree.entry 11846120962 4318593485 85974976528 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29025990146, opp0 := 4318593501, next0 := 103154845728, footprint := 80, threats := ⟨206208761856, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 29025990146, opp0 := 4318593501, next0 := 103154845728, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_sub_828 : DagTree := DagTree.split p9_ent_826 97821095434 p9_ent_827

private noncomputable def p9_ent_829 : DagTree :=
  DagTree.entry 11846029319 4515700808 86171992208 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p9_ent_830 : DagTree :=
  DagTree.entry 11846045703 4515700824 86172008608 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_831 : DagTree :=
  DagTree.entry 11846045703 4515700936 86172008720 []

private noncomputable def p9_sub_832 : DagTree := DagTree.split p9_ent_830 98018054311 p9_ent_831

private noncomputable def p9_sub_833 : DagTree := DagTree.split p9_ent_829 98018021527 p9_sub_832

private noncomputable def p9_sub_834 : DagTree := DagTree.split p9_sub_828 97821097490 p9_sub_833

private noncomputable def p9_sub_835 : DagTree := DagTree.split p9_sub_825 97820964358 p9_sub_834

noncomputable def p9_chunk_836 : DagTree := p9_sub_835

private noncomputable def p9_ent_837 : DagTree :=
  DagTree.entry 11846029447 4519895112 86176186640 [(0, .toTable 2), (1, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 6)]

private noncomputable def p9_ent_838 : DagTree :=
  DagTree.entry 11846029959 4519895368 86176187408 [(0, .toTable 4), (1, .toTable 4), (4, .toTable 5), (5, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_sub_839 : DagTree := DagTree.split p9_ent_837 98022216087 p9_ent_838

private noncomputable def p9_ent_840 : DagTree :=
  DagTree.entry 11846045831 4519895128 86176203040 []

private noncomputable def p9_ent_841 : DagTree :=
  DagTree.entry 11850232321 4515694016 86176188418 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 4784129472, next0 := 86444640258, footprint := 96, threats := ⟨209379655680, 2129920, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 4784129472, next0 := 86444640258, footprint := 31, threats := ⟨51130563, 6125535, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 21695563200, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 21695563200, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 73235170752, next0 := 154895681538, footprint := 48, threats := ⟨3271557120, 2654208, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11850248705, opp0 := 73235170752, next0 := 154895681538, footprint := 79, threats := ⟨206159229123, 5601247, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_842 : DagTree := DagTree.split p9_ent_840 98022248871 p9_ent_841

private noncomputable def p9_sub_843 : DagTree := DagTree.split p9_sub_839 98022217367 p9_sub_842

private noncomputable def p9_ent_844 : DagTree :=
  DagTree.entry 11883775380 4482138699 86176176160 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12152210836, opp0 := 4482142795, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12152210836, opp0 := 4482142795, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 4750574155, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 2629632, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 4750574155, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 5625823, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 21662007883, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 21662007883, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 73201615435, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11883779476, opp0 := 73201615435, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_845 : DagTree :=
  DagTree.entry 11946688924 4415029827 86171980832 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_sub_846 : DagTree := DagTree.split p9_ent_844 98059951540 p9_ent_845

private noncomputable def p9_ent_847 : DagTree :=
  DagTree.entry 11946693020 4415030851 86171985952 []

private noncomputable def p9_ent_848 : DagTree :=
  DagTree.entry 11946689948 4419224131 86176176160 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 4687659587, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 4687659587, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21599093315, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21599093315, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73138700867, next0 := 154895656992, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73138700867, next0 := 154895656992, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_849 : DagTree :=
  DagTree.entry 11947234446 4418741073 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12215669902, opp0 := 4418806609, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12215669902, opp0 := 4418806609, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 4687176529, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 4687176529, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 21598610257, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194816, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 21598610257, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73138217809, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11947299982, opp0 := 73138217809, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_850 : DagTree := DagTree.split p9_ent_848 98122866108 p9_ent_849

private noncomputable def p9_sub_851 : DagTree := DagTree.split p9_ent_847 98118678972 p9_sub_850

private noncomputable def p9_sub_852 : DagTree := DagTree.split p9_sub_846 98118669756 p9_sub_851

private noncomputable def p9_sub_853 : DagTree := DagTree.split p9_sub_843 98026420739 p9_sub_852

noncomputable def p9_chunk_854 : DagTree := p9_sub_853

noncomputable def p9_node_855 : DagTree := DagTree.split p9_chunk_836 98018054423 p9_chunk_854

private noncomputable def p9_ent_856 : DagTree :=
  DagTree.entry 11947234506 4418741013 86176237600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12215669962, opp0 := 4418806549, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12215669962, opp0 := 4418806549, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 4687176469, next0 := 86444738592, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 4687176469, next0 := 86444738592, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 21598610197, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194816, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 21598610197, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4060639, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73138217749, next0 := 154895779872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 11947300042, opp0 := 73138217749, next0 := 154895779872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_857 : DagTree :=
  DagTree.entry 11980272130 4385702337 86176236548 [(5, .toTable 0)]

private noncomputable def p9_sub_858 : DagTree := DagTree.split p9_ent_856 98123472106 p9_ent_857

private noncomputable def p9_ent_859 : DagTree :=
  DagTree.entry 11980337666 4385702341 86176302088 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980338690, opp0 := 21565571525, next0 := 103356172296, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980338690, opp0 := 21565571525, next0 := 103356172296, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_860 : DagTree :=
  DagTree.entry 11980338690 4385702349 86176303120 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11980338706, opp0 := 21565571533, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 11980338706, opp0 := 21565571533, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_861 : DagTree := DagTree.split p9_ent_859 98156639754 p9_ent_860

private noncomputable def p9_sub_862 : DagTree := DagTree.split p9_sub_858 98156508678 p9_sub_861

private noncomputable def p9_ent_863 : DagTree :=
  DagTree.entry 11846045703 4784136264 86440444048 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p9_ent_864 : DagTree :=
  DagTree.entry 11846045831 4788330568 86444638480 []

private noncomputable def p9_sub_865 : DagTree := DagTree.split p9_ent_863 98286489751 p9_ent_864

private noncomputable def p9_ent_866 : DagTree :=
  DagTree.entry 11850248193 4784160960 86444671234 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toTable 0), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p9_ent_867 : DagTree :=
  DagTree.entry 11850248197 4784160962 86444671240 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_868 : DagTree :=
  DagTree.entry 11850248195 4784226496 86444736772 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_sub_869 : DagTree := DagTree.split p9_ent_867 98294919437 p9_ent_868

private noncomputable def p9_sub_870 : DagTree := DagTree.split p9_ent_866 98294919427 p9_sub_869

private noncomputable def p9_sub_871 : DagTree := DagTree.split p9_sub_865 98290684311 p9_sub_870

private noncomputable def p9_sub_872 : DagTree := DagTree.split p9_sub_862 98156641810 p9_sub_871

noncomputable def p9_chunk_873 : DagTree := p9_sub_872

private noncomputable def p9_ent_874 : DagTree :=
  DagTree.entry 11850248203 4784226500 86444736784 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_ent_875 : DagTree :=
  DagTree.entry 11946689948 4683465283 86440417312 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 4687659587, next0 := 86444615712, footprint := 96, threats := ⟨209379655680, 4726784, 524288, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 4687659587, next0 := 86444615712, footprint := 31, threats := ⟨51130563, 3528671, 274627, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21863334467, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 5242880, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 21863334467, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 3012575, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73402942019, next0 := 155159898144, footprint := 40, threats := ⟨3222011904, 794624, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 11946694044, opp0 := 73402942019, next0 := 155159898144, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_876 : DagTree := DagTree.split p9_ent_874 98294984987 p9_ent_875

private noncomputable def p9_ent_877 : DagTree :=
  DagTree.entry 12114465415 4519895384 86444622880 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29294334599, opp0 := 4519896408, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 29294334599, opp0 := 4519896408, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12114466439, opp0 := 21699764568, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 12114466439, opp0 := 21699764568, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_878 : DagTree :=
  DagTree.entry 12114465415 4519896392 86444623888 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 29294334599, opp0 := 4519896408, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 16, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 29294334599, opp0 := 4519896408, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255439, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12114465431, opp0 := 21699765576, next0 := 103624493088, footprint := 68, threats := ⟨206158442496, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 6) ({ w := 7, h := 5, mine0 := 12114465431, opp0 := 21699765576, next0 := 103624493088, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_879 : DagTree := DagTree.split p9_ent_877 98559088295 p9_ent_878

private noncomputable def p9_sub_880 : DagTree := DagTree.split p9_sub_876 98387107260 p9_sub_879

private noncomputable def p9_ent_881 : DagTree :=
  DagTree.entry 12118683650 4515791041 86444736772 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_ent_882 : DagTree :=
  DagTree.entry 12118683658 4515791045 86444736784 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p9_sub_883 : DagTree := DagTree.split p9_ent_881 98563420422 p9_ent_882

private noncomputable def p9_ent_884 : DagTree :=
  DagTree.entry 12886745627 3223376324 85920384032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p9_ent_885 : DagTree :=
  DagTree.entry 12886746651 3227570628 85924579360 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12903523867, opp0 := 3227636164, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12903523867, opp0 := 3227636164, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 3244347844, next0 := 85941422112, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 3244347844, next0 := 85941422112, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 20407439812, next0 := 103104514080, footprint := 80, threats := ⟨206208761856, 4194304, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 20407439812, next0 := 103104514080, footprint := 47, threats := ⟨3222024387, 4061151, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 71947047364, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2129920, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 12886812187, opp0 := 71947047364, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6125535, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_886 : DagTree :=
  DagTree.entry 15033721923 1080660864 85924644868 [(5, .toTable 4)]

private noncomputable def p9_sub_887 : DagTree := DagTree.split p9_ent_885 98811326011 p9_ent_886

private noncomputable def p9_sub_888 : DagTree := DagTree.split p9_ent_884 98807129659 p9_sub_887

private noncomputable def p9_sub_889 : DagTree := DagTree.split p9_sub_883 98563420442 p9_sub_888

private noncomputable def p9_sub_890 : DagTree := DagTree.split p9_sub_880 98559089303 p9_sub_889

noncomputable def p9_chunk_891 : DagTree := p9_sub_890

noncomputable def p9_node_892 : DagTree := DagTree.split p9_chunk_873 98294984967 p9_chunk_891

noncomputable def p9_node_893 : DagTree := DagTree.split p9_node_855 98123472046 p9_node_892

noncomputable def p9_node_894 : DagTree := DagTree.split p9_node_818 97783135660 p9_node_893

noncomputable def p9_node_895 : DagTree := DagTree.split p9_node_745 96826982901 p9_node_894

private noncomputable def p9_ent_896 : DagTree :=
  DagTree.entry 15033787458 1080595329 85924644868 [(5, .toTable 4)]

private noncomputable def p9_ent_897 : DagTree :=
  DagTree.entry 15037908160 1093186304 85941356545 [(5, .toTable 2)]

private noncomputable def p9_sub_898 : DagTree := DagTree.split p9_ent_896 100958432326 p9_ent_897

private noncomputable def p9_ent_899 : DagTree :=
  DagTree.entry 15054685376 1076474625 85941422082 [(5, .toTable 4)]

private noncomputable def p9_ent_900 : DagTree :=
  DagTree.entry 2320781463 31225028936 103356072480 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 31493464392, next0 := 103624508448, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 31493464392, next0 := 103624508448, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 99944505672, next0 := 172075549728, footprint := 18, threats := ⟨50331840, 2130568, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2320781975, opp0 := 99944505672, next0 := 172075549728, footprint := 109, threats := ⟨209380454403, 6124887, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_901 : DagTree := DagTree.split p9_ent_899 100996107458 p9_ent_900

private noncomputable def p9_sub_902 : DagTree := DagTree.split p9_sub_898 100979264705 p9_sub_901

private noncomputable def p9_ent_903 : DagTree :=
  DagTree.entry 2320781975 31225061704 103356105760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320847511, opp0 := 31225062728, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320847511, opp0 := 31225062728, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31225127240, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31225127240, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31493497160, next0 := 103624542240, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 31493497160, next0 := 103624542240, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 99944538440, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 2320782999, opp0 := 99944538440, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_904 : DagTree :=
  DagTree.entry 2320814231 31225029448 103356105760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2320879767, opp0 := 31225030472, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2320879767, opp0 := 31225030472, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_905 : DagTree := DagTree.split p9_ent_903 105676887735 p9_ent_904

private noncomputable def p9_ent_906 : DagTree :=
  DagTree.entry 2367423763 31174165196 103351851040 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 31174169292, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2371618067, opp0 := 31174169292, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31178359500, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31178359500, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31442600652, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194432, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 31442600652, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061023, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 99893641932, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2359424, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2367427859, opp0 := 99893641932, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 5896031, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_907 : DagTree :=
  DagTree.entry 3222549376 30084170816 103116982273 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30084170817, next0 := 103116998658, footprint := 72, threats := ⟨206159216640, 0, 262144, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30084170817, next0 := 103116998658, footprint := 55, threats := ⟨3271569603, 8255455, 536771, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30088365120, next0 := 103121192961, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 30088365120, next0 := 103121192961, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 98803647552, next0 := 171836475393, footprint := 9, threats := ⟨786435, 0, 262144, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 3222565760, opp0 := 98803647552, next0 := 171836475393, footprint := 118, threats := ⟨209429999808, 8255455, 536771, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_908 : DagTree := DagTree.split p9_ent_906 105719274803 p9_ent_907

private noncomputable def p9_sub_909 : DagTree := DagTree.split p9_sub_905 105676919991 p9_sub_908

private noncomputable def p9_sub_910 : DagTree := DagTree.split p9_sub_902 105676853943 p9_sub_909

noncomputable def p9_chunk_911 : DagTree := p9_sub_910

private noncomputable def p9_ent_912 : DagTree :=
  DagTree.entry 3222582144 30084187200 103117031425 [(4, .toTable 3)]

private noncomputable def p9_ent_913 : DagTree :=
  DagTree.entry 3226736000 30084170304 103121168385 [(0, .toTable 4), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226752384, opp0 := 30084178496, next0 := 103121192961, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 3226752384, opp0 := 30084178496, next0 := 103121192961, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toTable 4)]

private noncomputable def p9_sub_914 : DagTree := DagTree.split p9_ent_912 106339613569 p9_ent_913

private noncomputable def p9_ent_915 : DagTree :=
  DagTree.entry 3226743168 30084169793 103121175042 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226759552, opp0 := 30084170305, next0 := 103121191938, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3226759552, opp0 := 30084170305, next0 := 103121191938, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toTable 2), (6, .toExpr 2 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p9_ent_916 : DagTree :=
  DagTree.entry 3226743684 30084170819 103121176584 []

private noncomputable def p9_sub_917 : DagTree := DagTree.split p9_ent_915 106347918210 p9_ent_916

private noncomputable def p9_sub_918 : DagTree := DagTree.split p9_sub_914 106347904385 p9_sub_917

private noncomputable def p9_ent_919 : DagTree :=
  DagTree.entry 3226743680 30084186177 103121191938 [(1, .toTable 2)]

private noncomputable def p9_ent_920 : DagTree :=
  DagTree.entry 3226776448 30084187201 103121225730 []

private noncomputable def p9_sub_921 : DagTree := DagTree.split p9_ent_919 106347935618 p9_ent_920

private noncomputable def p9_ent_922 : DagTree :=
  DagTree.entry 3222565760 30117725248 103150553089 []

private noncomputable def p9_ent_923 : DagTree :=
  DagTree.entry 3226759552 30117724225 103154745858 []

private noncomputable def p9_ent_924 : DagTree :=
  DagTree.entry 3226776448 30117741632 103154780161 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3293885312, opp0 := 30117807168, next0 := 103221954561, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 3293885312, opp0 := 30117807168, next0 := 103221954561, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3226841984, opp0 := 98837218368, next0 := 171874322433, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3226841984, opp0 := 98837218368, next0 := 171874322433, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_925 : DagTree := DagTree.split p9_ent_923 106381505410 p9_ent_924

private noncomputable def p9_sub_926 : DagTree := DagTree.split p9_ent_922 106373118849 p9_sub_925

private noncomputable def p9_sub_927 : DagTree := DagTree.split p9_sub_921 106348002178 p9_sub_926

private noncomputable def p9_sub_928 : DagTree := DagTree.split p9_sub_918 106347920268 p9_sub_927

noncomputable def p9_chunk_929 : DagTree := p9_sub_928

noncomputable def p9_node_930 : DagTree := DagTree.split p9_chunk_911 106339531649 p9_chunk_929

private noncomputable def p9_ent_931 : DagTree :=
  DagTree.entry 3260289940 30084170827 103154722848 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 30151279691, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394507668, opp0 := 30151279691, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3260298132, opp0 := 98803647563, next0 := 171874207776, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 3260298132, opp0 := 98803647563, next0 := 171874207776, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_932 : DagTree :=
  DagTree.entry 3260290432 30084170305 103154722818 [(0, .toTable 4), (2, .toTable 2), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394508160, opp0 := 30151279169, next0 := 103356049410, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394508160, opp0 := 30151279169, next0 := 103356049410, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p9_sub_933 : DagTree := DagTree.split p9_ent_931 106415012788 p9_ent_932

private noncomputable def p9_ent_934 : DagTree :=
  DagTree.entry 3260306816 30084178497 103154747394 []

private noncomputable def p9_ent_935 : DagTree :=
  DagTree.entry 3289646492 30115627587 103215536160 [(3, .toTable 3), (4, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864220, opp0 := 98835104323, next0 := 172069230624, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864220, opp0 := 98835104323, next0 := 172069230624, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_936 : DagTree := DagTree.split p9_ent_934 106415054210 p9_ent_935

private noncomputable def p9_sub_937 : DagTree := DagTree.split p9_sub_933 106415013250 p9_sub_936

private noncomputable def p9_ent_938 : DagTree :=
  DagTree.entry 3291742594 30115627073 103217631748 [(6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 98835103809, next0 := 171941302788, footprint := 5, threats := ⟨12291, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 3295936898, opp0 := 98835103809, next0 := 171941302788, footprint := 122, threats := ⟨209430773952, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_939 : DagTree :=
  DagTree.entry 3293839772 30117724227 103221826080 [(1, .toTable 1), (4, .toTable 1), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 98837200963, next0 := 172075520544, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057500, opp0 := 98837200963, next0 := 172075520544, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_940 : DagTree := DagTree.split p9_ent_938 106509374342 p9_ent_939

private noncomputable def p9_ent_941 : DagTree :=
  DagTree.entry 3293840796 30117724739 103221827616 [(4, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058524, opp0 := 98837201475, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 2130432, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428058524, opp0 := 98837201475, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_942 : DagTree :=
  DagTree.entry 3293844864 30117724736 103221831681 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062592, opp0 := 30117724737, next0 := 103356049410, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428062592, opp0 := 30117724737, next0 := 103356049410, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428062592, opp0 := 98837201472, next0 := 172075526145, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 3428062592, opp0 := 98837201472, next0 := 172075526145, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_943 : DagTree :=
  DagTree.entry 3327399296 30084170307 103221831684 [(0, .toTable 0), (4, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 98803647043, next0 := 172075526148, footprint := 17, threats := ⟨50331651, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 4) ({ w := 7, h := 5, mine0 := 3461617024, opp0 := 98803647043, next0 := 172075526148, footprint := 110, threats := ⟨209380454592, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_944 : DagTree := DagTree.split p9_ent_942 106515676545 p9_ent_943

private noncomputable def p9_sub_945 : DagTree := DagTree.split p9_ent_941 106515668412 p9_sub_944

private noncomputable def p9_sub_946 : DagTree := DagTree.split p9_sub_940 106515665852 p9_sub_945

private noncomputable def p9_sub_947 : DagTree := DagTree.split p9_sub_937 106505182652 p9_sub_946

noncomputable def p9_chunk_948 : DagTree := p9_sub_947

private noncomputable def p9_ent_949 : DagTree :=
  DagTree.entry 3327399304 30084170311 103221831696 []

private noncomputable def p9_ent_950 : DagTree :=
  DagTree.entry 3289645980 30249844803 103349752864 [(1, .toTable 2)]

private noncomputable def p9_sub_951 : DagTree := DagTree.split p9_ent_949 106549231000 p9_ent_950

private noncomputable def p9_ent_952 : DagTree :=
  DagTree.entry 3289650076 30249845827 103349757984 []

private noncomputable def p9_ent_953 : DagTree :=
  DagTree.entry 3289650588 30249845315 103349757984 []

private noncomputable def p9_sub_954 : DagTree := DagTree.split p9_ent_952 106639408060 p9_ent_953

private noncomputable def p9_sub_955 : DagTree := DagTree.split p9_sub_951 106639398844 p9_sub_954

private noncomputable def p9_ent_956 : DagTree :=
  DagTree.entry 3293840284 30251941955 103356044320 [(1, .toTable 2)]

private noncomputable def p9_ent_957 : DagTree :=
  DagTree.entry 3293844358 30251942977 103356049416 [(0, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p9_sub_958 : DagTree := DagTree.split p9_ent_956 106649884604 p9_ent_957

private noncomputable def p9_ent_959 : DagTree :=
  DagTree.entry 3293844374 30251942985 103356049440 [(4, .toTable 2), (6, .toTable 2)]

private noncomputable def p9_ent_960 : DagTree :=
  DagTree.entry 3293844380 30251942979 103356049440 []

private noncomputable def p9_ent_961 : DagTree :=
  DagTree.entry 3293844892 30251942467 103356049440 []

private noncomputable def p9_sub_962 : DagTree := DagTree.split p9_ent_960 106649893820 p9_ent_961

private noncomputable def p9_sub_963 : DagTree := DagTree.split p9_ent_959 106649893814 p9_sub_962

private noncomputable def p9_sub_964 : DagTree := DagTree.split p9_sub_958 106649893774 p9_sub_963

private noncomputable def p9_sub_965 : DagTree := DagTree.split p9_sub_955 106639408572 p9_sub_964

noncomputable def p9_chunk_966 : DagTree := p9_sub_965

noncomputable def p9_node_967 : DagTree := DagTree.split p9_chunk_948 106549230980 p9_chunk_966

noncomputable def p9_node_968 : DagTree := DagTree.split p9_node_930 106381556609 p9_node_967

private noncomputable def p9_ent_969 : DagTree :=
  DagTree.entry 3356759703 30184841544 103351863328 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954007, opp0 := 30184857928, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360954007, opp0 := 30184857928, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30189035848, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30189035848, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30453277000, next0 := 103620315168, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 30453277000, next0 := 103620315168, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 98904318280, next0 := 172071356448, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356776087, opp0 := 98904318280, next0 := 172071356448, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_970 : DagTree :=
  DagTree.entry 3356759707 30184841540 103351863328 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360954011, opp0 := 30184857924, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360954011, opp0 := 30184857924, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30189035844, next0 := 103356074016, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30189035844, next0 := 103356074016, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30453276996, next0 := 103620315168, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 30453276996, next0 := 103620315168, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 98904318276, next0 := 172071356448, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356776091, opp0 := 98904318276, next0 := 172071356448, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_971 : DagTree := DagTree.split p9_ent_969 106708623031 p9_ent_970

private noncomputable def p9_ent_972 : DagTree :=
  DagTree.entry 3356767105 30184834112 103351863298 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360961409, opp0 := 30184850496, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360961409, opp0 := 30184850496, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 30189028416, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 30189028416, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 30453269568, next0 := 103620315138, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 30453269568, next0 := 103620315138, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 98904310848, next0 := 172071356418, footprint := 24, threats := ⟨51118080, 2129920, 262144, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356783489, opp0 := 98904310848, next0 := 172071356418, footprint := 103, threats := ⟨209379668163, 6125535, 536771, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_973 : DagTree :=
  DagTree.entry 3356767109 30184834114 103351863304 []

private noncomputable def p9_sub_974 : DagTree := DagTree.split p9_ent_972 106708630403 p9_ent_973

private noncomputable def p9_sub_975 : DagTree := DagTree.split p9_sub_971 106708623035 p9_sub_974

private noncomputable def p9_ent_976 : DagTree :=
  DagTree.entry 3356775323 30184875076 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 30184940612, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360969627, opp0 := 30184940612, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30189069380, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30189069380, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30453310532, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 30453310532, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 98904351812, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356840859, opp0 := 98904351812, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_977 : DagTree :=
  DagTree.entry 3356775835 30184874564 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 30184940100, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360970139, opp0 := 30184940100, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30189068868, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30189068868, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30453310020, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 30453310020, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 98904351300, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3356841371, opp0 := 98904351300, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_978 : DagTree := DagTree.split p9_ent_976 106708687803 p9_ent_977

private noncomputable def p9_ent_979 : DagTree :=
  DagTree.entry 3360961153 30184833344 103356056578 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360977537, opp0 := 30184834368, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360977537, opp0 := 30184834368, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360962177, opp0 := 30184849728, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360962177, opp0 := 30184849728, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360962177, opp0 := 30453268800, next0 := 103624493058, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3360962177, opp0 := 30453268800, next0 := 103624493058, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p9_ent_980 : DagTree :=
  DagTree.entry 3360994176 30184850496 103356106753 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 30184916032, next0 := 103356172290, footprint := 80, threats := ⟨206208761856, 2097152, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 30184916032, next0 := 103356172290, footprint := 47, threats := ⟨3222024387, 6158303, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 30453285952, next0 := 103624542210, footprint := 68, threats := ⟨206158442496, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 30453285952, next0 := 103624542210, footprint := 59, threats := ⟨3272343747, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 98904327232, next0 := 172075583490, footprint := 20, threats := ⟨50343936, 2129920, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3360994177, opp0 := 98904327232, next0 := 172075583490, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_981 : DagTree :=
  DagTree.entry 3390328846 30151319553 103351910480 [(0, .toTable 1)]

private noncomputable def p9_sub_982 : DagTree := DagTree.split p9_ent_980 106717100929 p9_ent_981

private noncomputable def p9_sub_983 : DagTree := DagTree.split p9_ent_979 106717017731 p9_sub_982

private noncomputable def p9_sub_984 : DagTree := DagTree.split p9_sub_978 106708688315 p9_sub_983

private noncomputable def p9_sub_985 : DagTree := DagTree.split p9_sub_975 106708630413 p9_sub_984

noncomputable def p9_chunk_986 : DagTree := p9_sub_985

private noncomputable def p9_ent_987 : DagTree :=
  DagTree.entry 3390328910 30151319569 103351910560 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 30151385105, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523214, opp0 := 30151385105, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 30155513873, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 30155513873, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 30419755025, next0 := 103620411552, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 30419755025, next0 := 103620411552, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 98870796305, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 2130048, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394446, opp0 := 98870796305, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 6125407, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_988 : DagTree :=
  DagTree.entry 3390328918 30151319561 103351910560 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 30151385097, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523222, opp0 := 30151385097, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30155513865, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30155513865, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30419755017, next0 := 103620411552, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 30419755017, next0 := 103620411552, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 98870796297, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 2130048, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394454, opp0 := 98870796297, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 6125407, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_989 : DagTree := DagTree.split p9_ent_987 106742239470 p9_ent_988

private noncomputable def p9_ent_990 : DagTree :=
  DagTree.entry 3390328922 30151319557 103351910560 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 30151385093, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523226, opp0 := 30151385093, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30155513861, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30155513861, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30419755013, next0 := 103620411552, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 30419755013, next0 := 103620411552, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 98870796293, next0 := 172071452832, footprint := 24, threats := ⟨51118080, 2130560, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394458, opp0 := 98870796293, next0 := 172071452832, footprint := 103, threats := ⟨209379668163, 6124895, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_991 : DagTree :=
  DagTree.entry 3390329178 30151319685 103351910944 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 30151385221, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523482, opp0 := 30151385221, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30155513989, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30155513989, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30419755141, next0 := 103620411936, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 30419755141, next0 := 103620411936, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 98870796421, next0 := 172071453216, footprint := 24, threats := ⟨51118080, 2130560, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394714, opp0 := 98870796421, next0 := 172071453216, footprint := 103, threats := ⟨209379668163, 6124895, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_992 : DagTree := DagTree.split p9_ent_990 106742239482 p9_ent_991

private noncomputable def p9_sub_993 : DagTree := DagTree.split p9_sub_989 106742239478 p9_sub_992

private noncomputable def p9_ent_994 : DagTree :=
  DagTree.entry 3390329217 30151319616 103351910914 [(1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 30151385152, next0 := 103356170754, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523521, opp0 := 30151385152, next0 := 103356170754, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30155513920, next0 := 103356170754, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30155513920, next0 := 103356170754, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30419755072, next0 := 103620411906, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 30419755072, next0 := 103620411906, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 98870796352, next0 := 172071453186, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394753, opp0 := 98870796352, next0 := 172071453186, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_995 : DagTree :=
  DagTree.entry 3390329242 30151319621 103351910944 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 30151385157, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523546, opp0 := 30151385157, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30155513925, next0 := 103356170784, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30155513925, next0 := 103356170784, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30419755077, next0 := 103620411936, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 30419755077, next0 := 103620411936, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 98870796357, next0 := 172071453216, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394778, opp0 := 98870796357, next0 := 172071453216, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_996 : DagTree := DagTree.split p9_ent_994 106742240131 p9_ent_995

private noncomputable def p9_ent_997 : DagTree :=
  DagTree.entry 3390329290 30151319573 103351910944 [(1, .toTable 1)]

private noncomputable def p9_ent_998 : DagTree :=
  DagTree.entry 3390329219 30151320128 103351911428 [(0, .toTable 0)]

private noncomputable def p9_ent_999 : DagTree :=
  DagTree.entry 3390329227 30151320132 103351911440 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p9_sub_1000 : DagTree := DagTree.split p9_ent_998 106742240647 p9_ent_999

private noncomputable def p9_sub_1001 : DagTree := DagTree.split p9_ent_997 106742240234 p9_sub_1000

private noncomputable def p9_sub_1002 : DagTree := DagTree.split p9_sub_996 106742240186 p9_sub_1001

private noncomputable def p9_sub_1003 : DagTree := DagTree.split p9_sub_993 106742240122 p9_sub_1002

noncomputable def p9_chunk_1004 : DagTree := p9_sub_1003

noncomputable def p9_node_1005 : DagTree := DagTree.split p9_chunk_986 106742239326 p9_chunk_1004

private noncomputable def p9_ent_1006 : DagTree :=
  DagTree.entry 3390329243 30151321156 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 98870797892, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 98870797892, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1007 : DagTree :=
  DagTree.entry 3390329754 30151320645 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 30151386181, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524058, opp0 := 30151386181, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30155514949, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30155514949, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30419756101, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 30419756101, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 98870797381, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4195328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395290, opp0 := 98870797381, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2195992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1008 : DagTree := DagTree.split p9_ent_1006 106742241723 p9_ent_1007

private noncomputable def p9_ent_1009 : DagTree :=
  DagTree.entry 3390330202 30151320197 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 30151385733, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130560, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524506, opp0 := 30151385733, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6124895, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30155514501, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30155514501, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30419755653, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 30419755653, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 98870796933, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130560, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395738, opp0 := 98870796933, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6124895, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1010 : DagTree :=
  DagTree.entry 3390330251 30151320148 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30151385684, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524555, opp0 := 30151385684, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30155514452, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30155514452, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30419755604, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 30419755604, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 98870796884, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395787, opp0 := 98870796884, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1011 : DagTree := DagTree.split p9_ent_1009 106742242682 p9_ent_1010

private noncomputable def p9_sub_1012 : DagTree := DagTree.split p9_sub_1008 106742242234 p9_sub_1011

private noncomputable def p9_ent_1013 : DagTree :=
  DagTree.entry 3390330266 30151320133 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 30151385669, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524570, opp0 := 30151385669, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30155514437, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30155514437, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30419755589, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 30419755589, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 98870796869, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130432, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395802, opp0 := 98870796869, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125023, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1014 : DagTree :=
  DagTree.entry 3390330314 30151320085 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 30151385621, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524618, opp0 := 30151385621, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30155514389, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30155514389, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30419755541, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 30419755541, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 98870796821, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130432, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390395850, opp0 := 98870796821, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125023, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1015 : DagTree := DagTree.split p9_ent_1013 106742242746 p9_ent_1014

private noncomputable def p9_ent_1016 : DagTree :=
  DagTree.entry 3390330510 30151319889 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 30151385425, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524814, opp0 := 30151385425, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30155514193, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30155514193, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30419755345, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 30419755345, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 98870796625, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390396046, opp0 := 98870796625, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1017 : DagTree :=
  DagTree.entry 3390330518 30151319881 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 30151385417, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524822, opp0 := 30151385417, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30155514185, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30155514185, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30419755337, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 30419755337, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 98870796617, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390396054, opp0 := 98870796617, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1018 : DagTree :=
  DagTree.entry 3390330522 30151319877 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 30151385413, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524826, opp0 := 30151385413, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30155514181, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30155514181, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30419755333, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 30419755333, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 98870796613, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390396058, opp0 := 98870796613, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1019 : DagTree := DagTree.split p9_ent_1017 106742242998 p9_ent_1018

private noncomputable def p9_sub_1020 : DagTree := DagTree.split p9_ent_1016 106742242990 p9_sub_1019

private noncomputable def p9_sub_1021 : DagTree := DagTree.split p9_sub_1015 106742242794 p9_sub_1020

private noncomputable def p9_sub_1022 : DagTree := DagTree.split p9_sub_1012 106742242731 p9_sub_1021

noncomputable def p9_chunk_1023 : DagTree := p9_sub_1022

private noncomputable def p9_ent_1024 : DagTree :=
  DagTree.entry 3390330570 30151319829 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 30151385365, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394524874, opp0 := 30151385365, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30155514133, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324224, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30155514133, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931231, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30419755285, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 30419755285, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 98870796565, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2129920, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390396106, opp0 := 98870796565, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125535, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1025 : DagTree :=
  DagTree.entry 3390330698 30151319701 103351912480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 30151385237, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130048, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394525002, opp0 := 30151385237, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125407, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30155514005, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30155514005, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30419755157, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 30419755157, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 98870796437, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2130048, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390396234, opp0 := 98870796437, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6125407, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1026 : DagTree := DagTree.split p9_ent_1024 106742243050 p9_ent_1025

private noncomputable def p9_ent_1027 : DagTree :=
  DagTree.entry 3390329243 30151385668 103351976992 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 2130432, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30151386692, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 6125023, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 30155579972, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 30155579972, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30419821124, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30419821124, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 98870862404, next0 := 172071454752, footprint := 24, threats := ⟨51118080, 2195968, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 98870862404, next0 := 172071454752, footprint := 103, threats := ⟨209379668163, 6059487, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1028 : DagTree :=
  DagTree.entry 3390329243 30155514436 103356105760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 80, threats := ⟨206208761856, 6324736, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30155515460, next0 := 103356172320, footprint := 47, threats := ⟨3222024387, 1930719, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 30155579972, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3658764699, opp0 := 30155579972, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30423949892, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30423949892, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 98874991172, next0 := 172075583520, footprint := 20, threats := ⟨50343936, 2195968, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 98874991172, next0 := 172075583520, footprint := 107, threats := ⟨209380442307, 6059487, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1029 : DagTree := DagTree.split p9_ent_1027 106742306235 p9_ent_1028

private noncomputable def p9_sub_1030 : DagTree := DagTree.split p9_sub_1026 106742243178 p9_sub_1029

private noncomputable def p9_ent_1031 : DagTree :=
  DagTree.entry 3423863169 30117724224 103351849474 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 30117728320, next0 := 103356047874, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057473, opp0 := 30117728320, next0 := 103356047874, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30121918528, next0 := 103356047874, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30121918528, next0 := 103356047874, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30386159680, next0 := 103620289026, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 30386159680, next0 := 103620289026, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 98837200960, next0 := 172071330306, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867265, opp0 := 98837200960, next0 := 172071330306, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1032 : DagTree :=
  DagTree.entry 3423863173 30117724226 103351849480 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057477, opp0 := 30117728322, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057477, opp0 := 30117728322, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30121918530, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30121918530, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30386159682, next0 := 103620289032, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 30386159682, next0 := 103620289032, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 98837200962, next0 := 172071330312, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867269, opp0 := 98837200962, next0 := 172071330312, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1033 : DagTree := DagTree.split p9_ent_1031 106775712643 p9_ent_1032

private noncomputable def p9_ent_1034 : DagTree :=
  DagTree.entry 3423863174 30117724225 103351849480 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30117728321, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30117728321, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30121918529, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30121918529, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30386159681, next0 := 103620289032, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 30386159681, next0 := 103620289032, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 98837200961, next0 := 172071330312, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867270, opp0 := 98837200961, next0 := 172071330312, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1035 : DagTree :=
  DagTree.entry 3423863189 30117724234 103351849504 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057493, opp0 := 30117728330, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057493, opp0 := 30117728330, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30121918538, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30121918538, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30386159690, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 30386159690, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 98837200970, next0 := 172071330336, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867285, opp0 := 98837200970, next0 := 172071330336, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1036 : DagTree :=
  DagTree.entry 3423863190 30117724233 103351849504 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057494, opp0 := 30117728329, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057494, opp0 := 30117728329, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30121918537, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30121918537, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30386159689, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 30386159689, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 98837200969, next0 := 172071330336, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867286, opp0 := 98837200969, next0 := 172071330336, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1037 : DagTree := DagTree.split p9_ent_1035 106775712693 p9_ent_1036

private noncomputable def p9_sub_1038 : DagTree := DagTree.split p9_ent_1034 106775712654 p9_sub_1037

private noncomputable def p9_sub_1039 : DagTree := DagTree.split p9_sub_1033 106775712653 p9_sub_1038

private noncomputable def p9_sub_1040 : DagTree := DagTree.split p9_sub_1030 106746435003 p9_sub_1039

noncomputable def p9_chunk_1041 : DagTree := p9_sub_1040

noncomputable def p9_node_1042 : DagTree := DagTree.split p9_chunk_1023 106742243002 p9_chunk_1041

noncomputable def p9_node_1043 : DagTree := DagTree.split p9_node_1005 106742240667 p9_node_1042

noncomputable def p9_node_1044 : DagTree := DagTree.split p9_node_968 106649894332 p9_node_1043

private noncomputable def p9_ent_1045 : DagTree :=
  DagTree.entry 3423863194 30117724229 103351849504 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30121918533, next0 := 103356047904, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30121918533, next0 := 103356047904, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30386159685, next0 := 103620289056, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 30386159685, next0 := 103620289056, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 98837200965, next0 := 172071330336, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867290, opp0 := 98837200965, next0 := 172071330336, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1046 : DagTree :=
  DagTree.entry 3423863171 30117724736 103351849988 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_sub_1047 : DagTree := DagTree.split p9_ent_1045 106775712698 p9_ent_1046

private noncomputable def p9_ent_1048 : DagTree :=
  DagTree.entry 3423863179 30117724740 103351850000 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_ent_1049 : DagTree :=
  DagTree.entry 3423863181 30117724738 103351850000 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p9_sub_1050 : DagTree := DagTree.split p9_ent_1048 106775713179 p9_ent_1049

private noncomputable def p9_sub_1051 : DagTree := DagTree.split p9_sub_1047 106775713159 p9_sub_1050

private noncomputable def p9_ent_1052 : DagTree :=
  DagTree.entry 3423863182 30117724737 103351850000 [(0, .toTable 1)]

private noncomputable def p9_ent_1053 : DagTree :=
  DagTree.entry 3423863175 30117725760 103351851016 [(0, .toTable 0)]

private noncomputable def p9_sub_1054 : DagTree := DagTree.split p9_ent_1052 106775713182 p9_ent_1053

private noncomputable def p9_ent_1055 : DagTree :=
  DagTree.entry 3423863191 30117725768 103351851040 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057495, opp0 := 30117729864, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057495, opp0 := 30117729864, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 98837202504, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 98837202504, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1056 : DagTree :=
  DagTree.entry 3423863195 30117725764 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 98837202500, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 98837202500, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1057 : DagTree := DagTree.split p9_ent_1055 106775714231 p9_ent_1056

private noncomputable def p9_sub_1058 : DagTree := DagTree.split p9_sub_1054 106775714191 p9_sub_1057

private noncomputable def p9_sub_1059 : DagTree := DagTree.split p9_sub_1051 106775713181 p9_sub_1058

noncomputable def p9_chunk_1060 : DagTree := p9_sub_1059

private noncomputable def p9_ent_1061 : DagTree :=
  DagTree.entry 3423863197 30117725762 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 98837202498, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 98837202498, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1062 : DagTree :=
  DagTree.entry 3423864203 30117724756 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30121919060, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30121919060, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30386160212, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 30386160212, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 98837201492, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868299, opp0 := 98837201492, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1063 : DagTree := DagTree.split p9_ent_1061 106775714237 p9_ent_1062

private noncomputable def p9_ent_1064 : DagTree :=
  DagTree.entry 3423864205 30117724754 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30121919058, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30121919058, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30386160210, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 30386160210, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 98837201490, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868301, opp0 := 98837201490, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1065 : DagTree :=
  DagTree.entry 3423864206 30117724753 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30121919057, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30121919057, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30386160209, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 30386160209, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 98837201489, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868302, opp0 := 98837201489, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1066 : DagTree := DagTree.split p9_ent_1064 106775715245 p9_ent_1065

private noncomputable def p9_sub_1067 : DagTree := DagTree.split p9_sub_1063 106775715243 p9_sub_1066

private noncomputable def p9_ent_1068 : DagTree :=
  DagTree.entry 3423864213 30117724746 103351851040 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058517, opp0 := 30117728842, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428058517, opp0 := 30117728842, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30121919050, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30121919050, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30386160202, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 30386160202, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 98837201482, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868309, opp0 := 98837201482, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1069 : DagTree :=
  DagTree.entry 3423864214 30117724745 103351851040 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428058518, opp0 := 30117728841, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428058518, opp0 := 30117728841, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30121919049, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30121919049, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30386160201, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 30386160201, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 98837201481, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868310, opp0 := 98837201481, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1070 : DagTree := DagTree.split p9_ent_1068 106775715253 p9_ent_1069

private noncomputable def p9_ent_1071 : DagTree :=
  DagTree.entry 3423864218 30117724741 103351851040 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30121919045, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30121919045, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30386160197, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 30386160197, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 98837201477, next0 := 172071331872, footprint := 24, threats := ⟨51118080, 2097152, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 3423868314, opp0 := 98837201477, next0 := 172071331872, footprint := 103, threats := ⟨209379668163, 6158303, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1072 : DagTree :=
  DagTree.entry 3423863175 30121919040 103356044296 [(0, .toTable 0)]

private noncomputable def p9_ent_1073 : DagTree :=
  DagTree.entry 3423863191 30121919048 103356044320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30121920072, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30121923144, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30121923144, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 98841395784, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 2195976, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 98841395784, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 6059479, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1074 : DagTree := DagTree.split p9_ent_1072 106779907471 p9_ent_1073

private noncomputable def p9_sub_1075 : DagTree := DagTree.split p9_ent_1071 106775715258 p9_sub_1074

private noncomputable def p9_sub_1076 : DagTree := DagTree.split p9_sub_1070 106775715254 p9_sub_1075

private noncomputable def p9_sub_1077 : DagTree := DagTree.split p9_sub_1067 106775715246 p9_sub_1076

noncomputable def p9_chunk_1078 : DagTree := p9_sub_1077

noncomputable def p9_node_1079 : DagTree := DagTree.split p9_chunk_1060 106775714235 p9_chunk_1078

private noncomputable def p9_ent_1080 : DagTree :=
  DagTree.entry 3423863195 30121919044 103356044320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30121920068, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 98841395780, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 2195968, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 98841395780, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 6059487, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1081 : DagTree :=
  DagTree.entry 3423863197 30121919042 103356044320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 80, threats := ⟨206208761856, 6291456, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30121920066, next0 := 103356049440, footprint := 47, threats := ⟨3222024387, 1963999, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 98841395778, next0 := 172075522080, footprint := 20, threats := ⟨50343936, 2195968, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 98841395778, next0 := 172075522080, footprint := 107, threats := ⟨209380442307, 6059487, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1082 : DagTree := DagTree.split p9_ent_1080 106779907515 p9_ent_1081

private noncomputable def p9_ent_1083 : DagTree :=
  DagTree.entry 3428057474 30117724225 103356043780 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30117728321, next0 := 103356047880, footprint := 80, threats := ⟨206208761856, 2097152, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30117728321, next0 := 103356047880, footprint := 47, threats := ⟨3222024387, 6158303, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30386159681, next0 := 103624479240, footprint := 68, threats := ⟨206158442496, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 30386159681, next0 := 103624479240, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 98837200961, next0 := 172075520520, footprint := 20, threats := ⟨50343936, 2130440, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 3428057478, opp0 := 98837200961, next0 := 172075520520, footprint := 107, threats := ⟨209380442307, 6125015, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1084 : DagTree :=
  DagTree.entry 3293844366 30520378433 103624484880 []

private noncomputable def p9_sub_1085 : DagTree := DagTree.split p9_ent_1083 106784101254 p9_ent_1084

private noncomputable def p9_sub_1086 : DagTree := DagTree.split p9_sub_1082 106779907517 p9_sub_1085

private noncomputable def p9_ent_1087 : DagTree :=
  DagTree.entry 3293852566 30520378441 103624493088 []

private noncomputable def p9_ent_1088 : DagTree :=
  DagTree.entry 3390329243 30419755588 103620346912 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 72, threats := ⟨206159216640, 5242880, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30419756612, next0 := 103620413472, footprint := 55, threats := ⟨3271569603, 3012575, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30419821124, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3394523547, opp0 := 30419821124, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30423949892, next0 := 103624606752, footprint := 66, threats := ⟨206158430400, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 3390394779, opp0 := 30423949892, next0 := 103624606752, footprint := 61, threats := ⟨3272355843, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 99139232324, next0 := 172339824672, footprint := 12, threats := ⟨798720, 81984, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3390330267, opp0 := 99139232324, next0 := 172339824672, footprint := 115, threats := ⟨209429987523, 8173471, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1089 : DagTree := DagTree.split p9_ent_1087 106918345654 p9_ent_1088

private noncomputable def p9_ent_1090 : DagTree :=
  DagTree.entry 3423863175 30386160192 103620285448 [(0, .toTable 0)]

private noncomputable def p9_ent_1091 : DagTree :=
  DagTree.entry 3423863191 30386160200 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867287, opp0 := 30386161224, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30386164296, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194368, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30386164296, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061087, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259848, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 30390354504, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995607, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 99105636936, next0 := 172339763232, footprint := 12, threats := ⟨798720, 65608, 262144, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3423864215, opp0 := 99105636936, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 8189847, 536771, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1092 : DagTree :=
  DagTree.entry 3423863195 30386160196 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867291, opp0 := 30386161220, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 30390354500, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 99105636932, next0 := 172339763232, footprint := 12, threats := ⟨798720, 65600, 262144, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3423864219, opp0 := 99105636932, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 8189855, 536771, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1093 : DagTree := DagTree.split p9_ent_1091 107044148663 p9_ent_1092

private noncomputable def p9_sub_1094 : DagTree := DagTree.split p9_ent_1090 107044148623 p9_sub_1093

private noncomputable def p9_sub_1095 : DagTree := DagTree.split p9_sub_1089 107010676155 p9_sub_1094

private noncomputable def p9_sub_1096 : DagTree := DagTree.split p9_sub_1086 106918329246 p9_sub_1095

noncomputable def p9_chunk_1097 : DagTree := p9_sub_1096

private noncomputable def p9_ent_1098 : DagTree :=
  DagTree.entry 3423863197 30386160194 103620285472 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 72, threats := ⟨206159216640, 4194304, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 3423867293, opp0 := 30386161218, next0 := 103620290592, footprint := 55, threats := ⟨3271569603, 4061151, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 68, threats := ⟨206158442496, 4259840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 30390354498, next0 := 103624480800, footprint := 59, threats := ⟨3272343747, 3995615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 99105636930, next0 := 172339763232, footprint := 12, threats := ⟨798720, 65600, 262144, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 3423864221, opp0 := 99105636930, next0 := 172339763232, footprint := 115, threats := ⟨209429987523, 8189855, 536771, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1099 : DagTree :=
  DagTree.entry 3562280320 30251942464 103624484865 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p9_sub_1100 : DagTree := DagTree.split p9_ent_1098 107044148669 p9_ent_1099

private noncomputable def p9_ent_1101 : DagTree :=
  DagTree.entry 3562280322 30251942465 103624484868 [(0, .toTable 0), (6, .toTable 6)]

private noncomputable def p9_ent_1102 : DagTree :=
  DagTree.entry 3562280330 30251942469 103624484880 []

private noncomputable def p9_sub_1103 : DagTree := DagTree.split p9_ent_1101 107186765190 p9_ent_1102

private noncomputable def p9_sub_1104 : DagTree := DagTree.split p9_sub_1100 107186765185 p9_sub_1103

private noncomputable def p9_ent_1105 : DagTree :=
  DagTree.entry 3595834752 30218388035 103624484868 [(0, .toTable 0), (6, .toMirror 6)]

private noncomputable def p9_ent_1106 : DagTree :=
  DagTree.entry 3595834760 30218388039 103624484880 []

private noncomputable def p9_sub_1107 : DagTree := DagTree.split p9_ent_1105 107220319620 p9_ent_1106

private noncomputable def p9_ent_1108 : DagTree :=
  DagTree.entry 4296802702 28993126481 103100191264 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 28997320785, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296806798, opp0 := 28997320785, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 97712603217, next0 := 171836445216, footprint := 12, threats := ⟨798720, 565761, 8256, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313579918, opp0 := 97712603217, next0 := 171836445216, footprint := 115, threats := ⟨209429987523, 7689694, 790659, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1109 : DagTree :=
  DagTree.entry 4296803726 28993126993 103100192800 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 28997321297, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296807822, opp0 := 28997321297, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 97712603729, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565761, 8256, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313580942, opp0 := 97712603729, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7689694, 790659, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1110 : DagTree :=
  DagTree.entry 4296803982 28993126737 103100192800 [(3, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 97712603473, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565249, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581198, opp0 := 97712603473, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690206, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1111 : DagTree := DagTree.split p9_ent_1109 107396996526 p9_ent_1110

private noncomputable def p9_sub_1112 : DagTree := DagTree.split p9_ent_1108 107396993966 p9_sub_1111

private noncomputable def p9_sub_1113 : DagTree := DagTree.split p9_sub_1107 107220319640 p9_sub_1112

private noncomputable def p9_sub_1114 : DagTree := DagTree.split p9_sub_1104 107186765210 p9_sub_1113

noncomputable def p9_chunk_1115 : DagTree := p9_sub_1114

noncomputable def p9_node_1116 : DagTree := DagTree.split p9_chunk_1097 107044148667 p9_chunk_1115

noncomputable def p9_node_1117 : DagTree := DagTree.split p9_node_1079 106779907511 p9_node_1116

private noncomputable def p9_ent_1118 : DagTree :=
  DagTree.entry 4296804110 28993126609 103100192800 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 28997320913, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296808206, opp0 := 28997320913, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 97712603345, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565377, 8257, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581326, opp0 := 97712603345, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690078, 790658, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1119 : DagTree :=
  DagTree.entry 4296804118 28993126601 103100192800 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4300998422, opp0 := 28993130697, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4300998422, opp0 := 28993130697, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 28997320905, next0 := 103104391200, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 4296808214, opp0 := 28997320905, next0 := 103104391200, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 97712603337, next0 := 171836446752, footprint := 12, threats := ⟨798720, 565377, 8257, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4313581334, opp0 := 97712603337, next0 := 171836446752, footprint := 115, threats := ⟨209429987523, 7690078, 790658, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1120 : DagTree := DagTree.split p9_ent_1118 107396996910 p9_ent_1119

private noncomputable def p9_ent_1121 : DagTree :=
  DagTree.entry 4530655383 29279428680 103620346144 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p9_ent_1122 : DagTree :=
  DagTree.entry 6447956672 26846171392 103104390145 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 95565648128, next0 := 171840644097, footprint := 3, threats := ⟨195, 138, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 6464733888, opp0 := 95565648128, next0 := 171840644097, footprint := 124, threats := ⟨209430786048, 8255317, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1123 : DagTree := DagTree.split p9_ent_1121 108151001527 p9_ent_1122

private noncomputable def p9_sub_1124 : DagTree := DagTree.split p9_sub_1120 107396996918 p9_sub_1123

private noncomputable def p9_ent_1125 : DagTree :=
  DagTree.entry 6464734400 26846171904 103121168385 [(0, .toTable 2), (2, .toTable 2), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 26879726336, next0 := 103221831681, footprint := 65, threats := ⟨206158430211, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6531843264, opp0 := 26879726336, next0 := 103221831681, footprint := 62, threats := ⟨3272356032, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p9_ent_1126 : DagTree :=
  DagTree.entry 6464742592 26846171905 103121176578 [(0, .toTable 2), (2, .toExpr 2 (C4Expr.staticThreat (.steady 17))), (4, .toTable 4), (6, .toTable 2)]

private noncomputable def p9_sub_1127 : DagTree := DagTree.split p9_ent_1125 109585902785 p9_ent_1126

private noncomputable def p9_ent_1128 : DagTree :=
  DagTree.entry 6464750784 26846180096 103121192961 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 26846180097, next0 := 103121225730, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 26846180097, next0 := 103121225730, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 95565656832, next0 := 171840702465, footprint := 5, threats := ⟨12291, 8, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 6464783552, opp0 := 95565656832, next0 := 171840702465, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1129 : DagTree :=
  DagTree.entry 6464758976 26846171907 103121192964 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464758984, opp0 := 26846171911, next0 := 103121192976, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464758984, opp0 := 26846171911, next0 := 103121192976, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 5, threats := ⟨12291, 8, 0, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 6464791744, opp0 := 95565648643, next0 := 171840702468, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1130 : DagTree :=
  DagTree.entry 6464750785 26846212864 103121225730 [(0, .toTable 2), (2, .toTable 6), (6, .toTable 2)]

private noncomputable def p9_sub_1131 : DagTree := DagTree.split p9_ent_1129 109585951940 p9_ent_1130

private noncomputable def p9_sub_1132 : DagTree := DagTree.split p9_ent_1128 109585943745 p9_sub_1131

private noncomputable def p9_sub_1133 : DagTree := DagTree.split p9_sub_1127 109585919170 p9_sub_1132

private noncomputable def p9_sub_1134 : DagTree := DagTree.split p9_sub_1124 109552346817 p9_sub_1133

noncomputable def p9_chunk_1135 : DagTree := p9_sub_1134

private noncomputable def p9_ent_1136 : DagTree :=
  DagTree.entry 6464816321 26846212866 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464816329, opp0 := 26846212870, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464816329, opp0 := 26846212870, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p9_ent_1137 : DagTree :=
  DagTree.entry 6464816322 26846212865 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464816330, opp0 := 26846212869, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464816330, opp0 := 26846212869, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_sub_1138 : DagTree := DagTree.split p9_ent_1136 109586107589 p9_ent_1137

private noncomputable def p9_ent_1139 : DagTree :=
  DagTree.entry 6464824386 26846204801 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 26846204805, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464824394, opp0 := 26846204805, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p9_ent_1140 : DagTree :=
  DagTree.entry 6464824512 26846204675 103121291268 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6464824520, opp0 := 26846204679, next0 := 103121291280, footprint := 65, threats := ⟨206158430211, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 6464824520, opp0 := 26846204679, next0 := 103121291280, footprint := 62, threats := ⟨3272356032, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p9_sub_1141 : DagTree := DagTree.split p9_ent_1139 109586115654 p9_ent_1140

private noncomputable def p9_sub_1142 : DagTree := DagTree.split p9_sub_1138 109586107590 p9_sub_1141

private noncomputable def p9_ent_1143 : DagTree :=
  DagTree.entry 6531851456 26879726337 103221839874 []

private noncomputable def p9_ent_1144 : DagTree :=
  DagTree.entry 7655928448 25889882432 103356072961 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7655929472, opp0 := 25889882433, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7655929472, opp0 := 25889882433, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7655928449, opp0 := 25889883456, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7655928449, opp0 := 25889883456, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7655928449, opp0 := 26158317888, next0 := 103624508418, footprint := 66, threats := ⟨206158430400, 8, 524416, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7655928449, opp0 := 26158317888, next0 := 103624508418, footprint := 61, threats := ⟨3272355843, 8255447, 274499, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1145 : DagTree := DagTree.split p9_ent_1143 109753691330 p9_ent_1144

private noncomputable def p9_ent_1146 : DagTree :=
  DagTree.entry 7685296134 25860546561 103356104776 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 25860546625, next0 := 103356170376, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 25860546625, next0 := 103356170376, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 25860612097, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731590, opp0 := 25860612097, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 26128982017, next0 := 103624605768, footprint := 66, threats := ⟨206158430400, 4194312, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361670, opp0 := 26128982017, next0 := 103624605768, footprint := 61, threats := ⟨3272355843, 4061143, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 94580023297, next0 := 172075581576, footprint := 20, threats := ⟨50343936, 2195584, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 7685296198, opp0 := 94580023297, next0 := 172075581576, footprint := 107, threats := ⟨209380442307, 6059871, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1147 : DagTree :=
  DagTree.entry 7685296150 25860546569 103356104800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 25860546633, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324352, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 25860546633, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1931103, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 25860612105, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731606, opp0 := 25860612105, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 26128982025, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 4194312, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361686, opp0 := 26128982025, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 4061143, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 94580023305, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 2195584, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 7685296214, opp0 := 94580023305, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 6059871, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1148 : DagTree :=
  DagTree.entry 7685296154 25860546565 103356104800 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 25860546629, next0 := 103356170400, footprint := 80, threats := ⟨206208761856, 6324864, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 25860546629, next0 := 103356170400, footprint := 47, threats := ⟨3222024387, 1930591, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 25860612101, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953731610, opp0 := 25860612101, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 26128982021, next0 := 103624605792, footprint := 66, threats := ⟨206158430400, 4194304, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7685361690, opp0 := 26128982021, next0 := 103624605792, footprint := 61, threats := ⟨3272355843, 4061151, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 94580023301, next0 := 172075581600, footprint := 20, threats := ⟨50343936, 2196096, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 7685296218, opp0 := 94580023301, next0 := 172075581600, footprint := 107, threats := ⟨209380442307, 6059359, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1149 : DagTree := DagTree.split p9_ent_1147 111041400950 p9_ent_1148

private noncomputable def p9_sub_1150 : DagTree := DagTree.split p9_ent_1146 111041400910 p9_sub_1149

private noncomputable def p9_sub_1151 : DagTree := DagTree.split p9_sub_1145 111012001409 p9_sub_1150

private noncomputable def p9_sub_1152 : DagTree := DagTree.split p9_sub_1142 109586115780 p9_sub_1151

noncomputable def p9_chunk_1153 : DagTree := p9_sub_1152

noncomputable def p9_node_1154 : DagTree := DagTree.split p9_chunk_1135 109585976515 p9_chunk_1153

private noncomputable def p9_ent_1155 : DagTree :=
  DagTree.entry 7689482752 25856312768 103356057601 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689499136, opp0 := 25856312769, next0 := 103356073986, footprint := 80, threats := ⟨206208761856, 2129920, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 7689499136, opp0 := 25856312769, next0 := 103356073986, footprint := 47, threats := ⟨3222024387, 6125535, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689499136, opp0 := 26124748224, next0 := 103624509441, footprint := 65, threats := ⟨206158430211, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 7689499136, opp0 := 26124748224, next0 := 103624509441, footprint := 62, threats := ⟨3272356032, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1156 : DagTree :=
  DagTree.entry 7689556480 25856352704 103356171265 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7957991936, opp0 := 25856353728, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7957991936, opp0 := 25856353728, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7689557504, opp0 := 26124788160, next0 := 103624607745, footprint := 65, threats := ⟨206158430211, 2, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 6) ({ w := 7, h := 5, mine0 := 7689557504, opp0 := 26124788160, next0 := 103624607745, footprint := 62, threats := ⟨3272356032, 8255453, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1157 : DagTree := DagTree.split p9_ent_1155 111045540353 p9_ent_1156

private noncomputable def p9_ent_1158 : DagTree :=
  DagTree.entry 7555256711 26258972760 103624491552 []

private noncomputable def p9_ent_1159 : DagTree :=
  DagTree.entry 7819497495 25994731592 103624491168 [(1, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_sub_1160 : DagTree := DagTree.split p9_ent_1158 111179748263 p9_ent_1159

private noncomputable def p9_sub_1161 : DagTree := DagTree.split p9_sub_1157 111045727745 p9_sub_1160

private noncomputable def p9_ent_1162 : DagTree :=
  DagTree.entry 7819497751 25994731720 103624491552 []

private noncomputable def p9_ent_1163 : DagTree :=
  DagTree.entry 7823691783 25990537304 103624491168 [(1, .toTable 1), (6, .toTable 6)]

private noncomputable def p9_sub_1164 : DagTree := DagTree.split p9_ent_1162 111443989303 p9_ent_1163

private noncomputable def p9_ent_1165 : DagTree :=
  DagTree.entry 7823692039 25990537432 103624491552 []

private noncomputable def p9_ent_1166 : DagTree :=
  DagTree.entry 7953723904 25860506048 103624492033 [(0, .toTable 2), (1, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toTable 2)]

private noncomputable def p9_ent_1167 : DagTree :=
  DagTree.entry 7953740288 25860506049 103624508418 [(2, .toTable 0)]

private noncomputable def p9_sub_1168 : DagTree := DagTree.split p9_ent_1166 111578215937 p9_ent_1167

private noncomputable def p9_sub_1169 : DagTree := DagTree.split p9_ent_1165 111448183591 p9_sub_1168

private noncomputable def p9_sub_1170 : DagTree := DagTree.split p9_sub_1164 111448182951 p9_sub_1169

private noncomputable def p9_sub_1171 : DagTree := DagTree.split p9_sub_1161 111443988663 p9_sub_1170

noncomputable def p9_chunk_1172 : DagTree := p9_sub_1171

private noncomputable def p9_ent_1173 : DagTree :=
  DagTree.entry 7953740290 25860538817 103624541188 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953741314, opp0 := 25860538821, next0 := 103624542216, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 7953741314, opp0 := 25860538821, next0 := 103624542216, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 25860539841, next0 := 103624542216, footprint := 68, threats := ⟨206158442496, 0, 528385, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 25860539841, next0 := 103624542216, footprint := 59, threats := ⟨3272343747, 8255455, 270530, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 25860604353, next0 := 103624606728, footprint := 66, threats := ⟨206158430400, 8, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 25860604353, next0 := 103624606728, footprint := 61, threats := ⟨3272355843, 8255447, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 94580015553, next0 := 172344017928, footprint := 6, threats := ⟨12480, 8, 4097, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 7953740294, opp0 := 94580015553, next0 := 172344017928, footprint := 121, threats := ⟨209430773763, 8255447, 794818, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_ent_1174 : DagTree :=
  DagTree.entry 8590733340 24697110531 103098105952 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p9_sub_1175 : DagTree := DagTree.split p9_ent_1173 111578281478 p9_ent_1174

private noncomputable def p9_ent_1176 : DagTree :=
  DagTree.entry 8590733378 24697110529 103098105988 []

private noncomputable def p9_ent_1177 : DagTree :=
  DagTree.entry 8590733468 24697110595 103098106144 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 77310210204, opp0 := 24697110851, next0 := 171817583136, footprint := 20, threats := ⟨50343936, 17152, 8256, 98304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 77310210204, opp0 := 24697110851, next0 := 171817583136, footprint := 107, threats := ⟨209380442307, 8238303, 790659, 6293016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1178 : DagTree := DagTree.split p9_ent_1176 111688839366 p9_ent_1177

private noncomputable def p9_sub_1179 : DagTree := DagTree.split p9_sub_1175 111688839292 p9_sub_1178

private noncomputable def p9_ent_1180 : DagTree :=
  DagTree.entry 8590733404 24697126915 103098122400 [(4, .toTable 1)]

private noncomputable def p9_ent_1181 : DagTree :=
  DagTree.entry 8590733404 24699207683 103100203168 [(4, .toTable 1)]

private noncomputable def p9_sub_1182 : DagTree := DagTree.split p9_ent_1180 111688855804 p9_ent_1181

private noncomputable def p9_ent_1183 : DagTree :=
  DagTree.entry 8591769607 24698159168 103100190856 [(0, .toTable 3)]

private noncomputable def p9_ent_1184 : DagTree :=
  DagTree.entry 8591769863 24698159296 103100191240 [(0, .toTable 3)]

private noncomputable def p9_ent_1185 : DagTree :=
  DagTree.entry 8591770006 24698159177 103100191264 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24702353481, next0 := 103104389664, footprint := 80, threats := ⟨206208761856, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24702353481, next0 := 103104389664, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24714936393, next0 := 103116972576, footprint := 72, threats := ⟨206159216640, 794624, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 24714936393, next0 := 103116972576, footprint := 55, threats := ⟨3271569603, 7460831, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 93417635913, next0 := 171819672096, footprint := 24, threats := ⟨51118080, 794624, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 8591774102, opp0 := 93417635913, next0 := 171819672096, footprint := 103, threats := ⟨209379668163, 7460831, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p9_sub_1186 : DagTree := DagTree.split p9_ent_1184 111691961103 p9_ent_1185

private noncomputable def p9_sub_1187 : DagTree := DagTree.split p9_ent_1183 111691960463 p9_sub_1186

private noncomputable def p9_sub_1188 : DagTree := DagTree.split p9_sub_1182 111690936572 p9_sub_1187

private noncomputable def p9_sub_1189 : DagTree := DagTree.split p9_sub_1179 111688839612 p9_sub_1188

noncomputable def p9_chunk_1190 : DagTree := p9_sub_1189

noncomputable def p9_node_1191 : DagTree := DagTree.split p9_chunk_1172 111578248706 p9_chunk_1190

noncomputable def p9_node_1192 : DagTree := DagTree.split p9_node_1154 111041400954 p9_node_1191

noncomputable def p9_node_1193 : DagTree := DagTree.split p9_node_1117 107396996782 p9_node_1192

noncomputable def p9_node_1194 : DagTree := DagTree.split p9_node_1044 106775712694 p9_node_1193

noncomputable def p9_node_1195 : DagTree := DagTree.split p9_node_895 100958366791 p9_node_1194

noncomputable def p9_node_1196 : DagTree := DagTree.split p9_node_596 95266544055 p9_node_1195

noncomputable def part_9 : DagTree := p9_node_1196

end LeanC4PL.Exports.B7x5Draw1
