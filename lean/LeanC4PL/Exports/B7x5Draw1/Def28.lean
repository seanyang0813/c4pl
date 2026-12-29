import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p28_ent_0 : DagTree :=
  DagTree.entry 274879758551 759137611784 1103827632416 []

private noncomputable def p28_ent_1 : DagTree :=
  DagTree.entry 274879758557 759137611778 1103827632416 []

private noncomputable def p28_sub_2 : DagTree := DagTree.split p28_ent_0 1378707390967 p28_ent_1

private noncomputable def p28_ent_3 : DagTree :=
  DagTree.entry 274879791195 759141773316 1103831826592 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759141838852, next0 := 1108126859424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759141838852, next0 := 1108126859424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759158550532, next0 := 1108143571104, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759158550532, next0 := 1108143571104, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 1858653401092, next0 := 2207638421664, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 1858653401092, next0 := 2207638421664, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_4 : DagTree :=
  DagTree.entry 274879791451 759141773444 1103831826976 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_5 : DagTree := DagTree.split p28_ent_3 1378711617787 p28_ent_4

private noncomputable def p28_sub_6 : DagTree := DagTree.split p28_sub_2 1378707390973 p28_sub_5

private noncomputable def p28_ent_7 : DagTree :=
  DagTree.entry 275065864666 759471550469 1104347677216 [(1, .toTable 1)]

private noncomputable def p28_ent_8 : DagTree :=
  DagTree.entry 275065865690 759471550981 1104347678752 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1374577493466, opp0 := 759475745285, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1374577493466, opp0 := 759475745285, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070059994, opp0 := 1858983178757, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070059994, opp0 := 1858983178757, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_9 : DagTree := DagTree.split p28_ent_7 1379413541882 p28_ent_8

private noncomputable def p28_ent_10 : DagTree :=
  DagTree.entry 275070059226 759471550725 1104351872032 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1374581687002, opp0 := 759471551749, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1374581687002, opp0 := 759471551749, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275070060250, opp0 := 1858983178501, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 275070060250, opp0 := 1858983178501, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_11 : DagTree :=
  DagTree.entry 276005396568 758129364999 1103945023648 [(4, .toTable 1)]

private noncomputable def p28_sub_12 : DagTree := DagTree.split p28_ent_10 1379421931258 p28_ent_11

private noncomputable def p28_sub_13 : DagTree := DagTree.split p28_sub_9 1379413544442 p28_sub_12

private noncomputable def p28_sub_14 : DagTree := DagTree.split p28_sub_6 1378711618427 p28_sub_13

noncomputable def p28_chunk_15 : DagTree := p28_sub_14

private noncomputable def p28_ent_16 : DagTree :=
  DagTree.entry 276005396696 758263582727 1104079241504 [(1, .toTable 2)]

private noncomputable def p28_ent_17 : DagTree :=
  DagTree.entry 276005413080 758263582983 1104079258144 []

private noncomputable def p28_sub_18 : DagTree := DagTree.split p28_ent_16 1380084638200 p28_ent_17

private noncomputable def p28_ent_19 : DagTree :=
  DagTree.entry 276127031950 758414578001 1104351872032 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1375638659726, opp0 := 758414579025, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1375638659726, opp0 := 758414579025, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276127032974, opp0 := 1857926205777, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 276127032974, opp0 := 1857926205777, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_20 : DagTree :=
  DagTree.entry 276408131608 758133592135 1104351985824 []

private noncomputable def p28_sub_21 : DagTree := DagTree.split p28_ent_19 1380478903982 p28_ent_20

private noncomputable def p28_sub_22 : DagTree := DagTree.split p28_sub_18 1380084671224 p28_sub_21

private noncomputable def p28_ent_23 : DagTree :=
  DagTree.entry 277028889678 756988547985 1103827699744 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277045666894, opp0 := 756992742289, next0 := 1103848671264, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277045666894, opp0 := 756992742289, next0 := 1103848671264, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 757005325201, next0 := 1103848671264, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 757005325201, next0 := 1103848671264, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 761283515281, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 761283515281, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 1856500175761, next0 := 2203343521824, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277033083982, opp0 := 1856500175761, next0 := 2203343521824, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_24 : DagTree :=
  DagTree.entry 277048217741 756990124882 1103848604704 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990125906, next0 := 1108143573024, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990125906, next0 := 1108143573024, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990190418, next0 := 1108143637536, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990190418, next0 := 1108143637536, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 1856501752658, next0 := 2207655199776, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 1856501752658, next0 := 2207655199776, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_25 : DagTree := DagTree.split p28_ent_23 1380856589422 p28_ent_24

private noncomputable def p28_ent_26 : DagTree :=
  DagTree.entry 277048218765 756990190418 1103848671264 [(4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 285638153357, opp0 := 761285157714, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 285638153357, opp0 := 761285157714, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p28_ent_27 : DagTree :=
  DagTree.entry 277161444174 757107523729 1104079229984 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_ent_28 : DagTree :=
  DagTree.entry 277161444186 757107523717 1104079229984 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_sub_29 : DagTree := DagTree.split p28_ent_27 1381240674158 p28_ent_28

private noncomputable def p28_sub_30 : DagTree := DagTree.split p28_ent_26 1380896890029 p28_sub_29

private noncomputable def p28_sub_31 : DagTree := DagTree.split p28_sub_25 1380896822445 p28_sub_30

private noncomputable def p28_sub_32 : DagTree := DagTree.split p28_sub_22 1380760117432 p28_sub_31

noncomputable def p28_chunk_33 : DagTree := p28_sub_32

noncomputable def p28_node_34 : DagTree := DagTree.split p28_chunk_15 1379950420216 p28_chunk_33

private noncomputable def p28_ent_35 : DagTree :=
  DagTree.entry 277161448270 757107524753 1104079235104 []

private noncomputable def p28_ent_36 : DagTree :=
  DagTree.entry 277161448282 757107524741 1104079235104 []

private noncomputable def p28_sub_37 : DagTree := DagTree.split p28_ent_35 1381240683374 p28_ent_36

private noncomputable def p28_ent_38 : DagTree :=
  DagTree.entry 277161448782 757107524241 1104079235104 []

private noncomputable def p28_ent_39 : DagTree :=
  DagTree.entry 277161449050 757107523973 1104079235104 []

private noncomputable def p28_sub_40 : DagTree := DagTree.split p28_ent_38 1381240683886 p28_ent_39

private noncomputable def p28_sub_41 : DagTree := DagTree.split p28_sub_37 1381240683386 p28_sub_40

private noncomputable def p28_ent_42 : DagTree :=
  DagTree.entry 277161444814 757111718417 1104083425312 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 757380153873, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 757380153873, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 761406685713, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 761406685713, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856623346193, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161448910, opp0 := 1856623346193, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_43 : DagTree :=
  DagTree.entry 277161444822 757111718409 1104083425312 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 757380153865, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 757380153865, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 761406685705, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 761406685705, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 1856623346185, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161448918, opp0 := 1856623346185, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_44 : DagTree := DagTree.split p28_ent_42 1381244870126 p28_ent_43

private noncomputable def p28_ent_45 : DagTree :=
  DagTree.entry 277161445198 757111718033 1104083425312 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 757380153489, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 757380153489, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 761406685329, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 761406685329, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856623345809, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856623345809, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_46 : DagTree :=
  DagTree.entry 277161445210 757111718021 1104083425312 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 757380153477, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 757380153477, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 761406685317, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 761406685317, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856623345797, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856623345797, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_47 : DagTree :=
  DagTree.entry 277161558043 757111730180 1104083550304 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 196))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 757380165636, next0 := 1104351985824, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 757380165636, next0 := 1104351985824, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 761406697476, next0 := 1108378517664, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 761406697476, next0 := 1108378517664, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 1856623357956, next0 := 2203595178144, footprint := 48, threats := ⟨3271557120, 6291456, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161558107, opp0 := 1856623357956, next0 := 2203595178144, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_48 : DagTree := DagTree.split p28_ent_46 1381244870522 p28_ent_47

private noncomputable def p28_sub_49 : DagTree := DagTree.split p28_ent_45 1381244870510 p28_sub_48

private noncomputable def p28_sub_50 : DagTree := DagTree.split p28_sub_44 1381244870134 p28_sub_49

private noncomputable def p28_sub_51 : DagTree := DagTree.split p28_sub_41 1381240684154 p28_sub_50

noncomputable def p28_chunk_52 : DagTree := p28_sub_51

private noncomputable def p28_ent_53 : DagTree :=
  DagTree.entry 277165639002 757107524229 1104083425312 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 757375959685, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 757375959685, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 761402491525, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 761402491525, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 1856619152005, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277165643098, opp0 := 1856619152005, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_54 : DagTree :=
  DagTree.entry 277161445198 757375959185 1104347666464 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 757380153489, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 757380153489, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 761670926481, next0 := 1108642637856, footprint := 72, threats := ⟨206159216640, 1310848, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 761670926481, next0 := 1108642637856, footprint := 55, threats := ⟨3271569603, 6944607, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856887586961, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 4989056, 786432, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161449294, opp0 := 1856887586961, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 3266399, 12483, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_55 : DagTree := DagTree.split p28_ent_53 1381249064314 p28_ent_54

private noncomputable def p28_ent_56 : DagTree :=
  DagTree.entry 277161445210 757375959173 1104347666464 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 757380153477, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 757380153477, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 761670926469, next0 := 1108642637856, footprint := 72, threats := ⟨206159216640, 1310848, 786432, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 761670926469, next0 := 1108642637856, footprint := 55, threats := ⟨3271569603, 6944607, 12483, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856887586949, next0 := 2203859298336, footprint := 40, threats := ⟨3222011904, 4989056, 786432, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161449306, opp0 := 1856887586949, next0 := 2203859298336, footprint := 87, threats := ⟨206208774339, 3266399, 12483, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_57 : DagTree :=
  DagTree.entry 277165638427 757375959236 1104351859744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165642523, opp0 := 757375960260, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 277165642523, opp0 := 757375960260, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165639451, opp0 := 761670926532, next0 := 1108646828064, footprint := 68, threats := ⟨206158442496, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 277165639451, opp0 := 761670926532, next0 := 1108646828064, footprint := 59, threats := ⟨3272343747, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165639451, opp0 := 1856887587012, next0 := 2203863488544, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165639451, opp0 := 1856887587012, next0 := 2203863488544, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_58 : DagTree := DagTree.split p28_ent_56 1381509111674 p28_ent_57

private noncomputable def p28_sub_59 : DagTree := DagTree.split p28_sub_55 1381509111662 p28_sub_58

private noncomputable def p28_ent_60 : DagTree :=
  DagTree.entry 278101054606 755966714705 1103878031392 [(3, .toTable 5), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p28_ent_61 : DagTree :=
  DagTree.entry 278100989134 755970908945 1103882160160 [(2, .toTable 5), (4, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p28_sub_62 : DagTree := DagTree.split p28_ent_60 1381979085998 p28_ent_61

private noncomputable def p28_ent_63 : DagTree :=
  DagTree.entry 278235206862 756038017809 1104083486752 [(2, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 756306453265, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 756306453265, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.safePairs 196))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 1855549645585, next0 := 2203595180064, footprint := 48, threats := ⟨3271557120, 6324736, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278235272398, opp0 := 1855549645585, next0 := 2203595180064, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_64 : DagTree :=
  DagTree.entry 279174710551 759137567432 1108122540064 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178904855, opp0 := 759137571528, next0 := 1108126738464, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279178904855, opp0 := 759137571528, next0 := 1108126738464, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 759141761736, next0 := 1108126738464, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 759141761736, next0 := 1108126738464, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 759154344648, next0 := 1108139321376, footprint := 72, threats := ⟨206159216640, 794752, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 759154344648, next0 := 1108139321376, footprint := 55, threats := ⟨3271569603, 7460703, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 1858649195208, next0 := 2207634171936, footprint := 24, threats := ⟨51118080, 2891904, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174714647, opp0 := 1858649195208, next0 := 2207634171936, footprint := 103, threats := ⟨209379668163, 5363551, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_65 : DagTree :=
  DagTree.entry 279174711062 759137566921 1108122540064 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178905366, opp0 := 759137571017, next0 := 1108126738464, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279178905366, opp0 := 759137571017, next0 := 1108126738464, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 759141761225, next0 := 1108126738464, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 759141761225, next0 := 1108126738464, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 759154344137, next0 := 1108139321376, footprint := 72, threats := ⟨206159216640, 794752, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 759154344137, next0 := 1108139321376, footprint := 55, threats := ⟨3271569603, 7460703, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 1858649194697, next0 := 2207634171936, footprint := 24, threats := ⟨51118080, 2891904, 524352, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 1858649194697, next0 := 2207634171936, footprint := 103, threats := ⟨209379668163, 5363551, 274563, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_66 : DagTree := DagTree.split p28_ent_64 1387297250615 p28_ent_65

private noncomputable def p28_sub_67 : DagTree := DagTree.split p28_ent_63 1382318693614 p28_sub_66

private noncomputable def p28_sub_68 : DagTree := DagTree.split p28_sub_62 1381983149294 p28_sub_67

private noncomputable def p28_sub_69 : DagTree := DagTree.split p28_sub_59 1381517498171 p28_sub_68

noncomputable def p28_chunk_70 : DagTree := p28_sub_69

noncomputable def p28_node_71 : DagTree := DagTree.split p28_chunk_52 1381245108347 p28_chunk_70

noncomputable def p28_node_72 : DagTree := DagTree.split p28_node_34 1381240674170 p28_node_71

private noncomputable def p28_ent_73 : DagTree :=
  DagTree.entry 279174758427 759141773316 1108126793824 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174823963, opp0 := 759141773380, next0 := 1108126859424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174823963, opp0 := 759141773380, next0 := 1108126859424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759141838852, next0 := 1108126859424, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759141838852, next0 := 1108126859424, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759158550532, next0 := 1108143571104, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 759158550532, next0 := 1108143571104, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 1858653401092, next0 := 2207638421664, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 1858653401092, next0 := 2207638421664, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_74 : DagTree :=
  DagTree.entry 279240816348 759189029123 1108240107552 [(5, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p28_sub_75 : DagTree := DagTree.split p28_ent_73 1387301552251 p28_ent_74

private noncomputable def p28_ent_76 : DagTree :=
  DagTree.entry 279240816348 759193157891 1108244236320 [(5, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p28_ent_77 : DagTree :=
  DagTree.entry 280283083092 758083781259 1108177126432 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283148628, opp0 := 758083782283, next0 := 1108177192992, footprint := 80, threats := ⟨206208761856, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 280283148628, opp0 := 758083782283, next0 := 1108177192992, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 758083846795, next0 := 1108177192992, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 758083846795, next0 := 1108177192992, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 758150890123, next0 := 1108244236320, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 758150890123, next0 := 1108244236320, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.safePairs 197))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 1857595409035, next0 := 2207688755232, footprint := 20, threats := ⟨50343936, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280283084116, opp0 := 1857595409035, next0 := 2207688755232, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_78 : DagTree := DagTree.split p28_ent_76 1387485052668 p28_ent_77

private noncomputable def p28_sub_79 : DagTree := DagTree.split p28_sub_75 1387480923900 p28_sub_78

private noncomputable def p28_ent_80 : DagTree :=
  DagTree.entry 281343185037 757023679314 1108177126432 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_ent_81 : DagTree :=
  DagTree.entry 281343186061 757023744850 1108177192992 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_82 : DagTree := DagTree.split p28_ent_80 1389520311469 p28_ent_81

private noncomputable def p28_ent_83 : DagTree :=
  DagTree.entry 282395956430 755970974481 1108177192992 []

private noncomputable def p28_ent_84 : DagTree :=
  DagTree.entry 282396021902 755970909009 1108177192992 []

private noncomputable def p28_sub_85 : DagTree := DagTree.split p28_ent_83 1390573149422 p28_ent_84

private noncomputable def p28_sub_86 : DagTree := DagTree.split p28_sub_82 1389520379053 p28_sub_85

private noncomputable def p28_sub_87 : DagTree := DagTree.split p28_sub_79 1388460209524 p28_sub_86

noncomputable def p28_chunk_88 : DagTree := p28_sub_87

private noncomputable def p28_ent_89 : DagTree :=
  DagTree.entry 282400150670 755966780241 1108177192992 []

private noncomputable def p28_ent_90 : DagTree :=
  DagTree.entry 279174715158 767727501513 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279191492374, opp0 := 767731695817, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 279191492374, opp0 := 767731695817, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 767744278729, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 767744278729, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 784907370697, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 784907370697, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 1867239129289, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 279178909462, opp0 := 1867239129289, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_91 : DagTree := DagTree.split p28_ent_89 1390577343662 p28_ent_90

private noncomputable def p28_ent_92 : DagTree :=
  DagTree.entry 280266285148 766686285827 1116762833056 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280333394012, opp0 := 766690480131, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 280333394012, opp0 := 766690480131, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 783866155011, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 783866155011, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 1866197913603, next0 := 2216278655136, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 1866197913603, next0 := 2216278655136, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_93 : DagTree :=
  DagTree.entry 280266285148 766690463747 1116767010976 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280333394012, opp0 := 766690480131, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 280333394012, opp0 := 766690480131, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 766757572611, next0 := 1116834136224, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 766757572611, next0 := 1116834136224, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 783870332931, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 783870332931, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 1866202091523, next0 := 2216278655136, footprint := 48, threats := ⟨3271557120, 4194304, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280266301532, opp0 := 1866202091523, next0 := 2216278655136, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_94 : DagTree := DagTree.split p28_ent_92 1397029118204 p28_ent_93

private noncomputable def p28_sub_95 : DagTree := DagTree.split p28_sub_91 1395887193910 p28_sub_94

private noncomputable def p28_ent_96 : DagTree :=
  DagTree.entry 282395934987 764523053764 1116729250832 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_97 : DagTree :=
  DagTree.entry 283469693143 763432579080 1116712534304 []

private noncomputable def p28_sub_98 : DagTree := DagTree.split p28_ent_96 1399125185819 p28_ent_97

private noncomputable def p28_ent_99 : DagTree :=
  DagTree.entry 283469725787 763436740612 1116716728480 [(1, .toTable 1), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 763436806148, next0 := 2216228421792, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 763436806148, next0 := 2216228421792, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 763453517828, next0 := 2216245133472, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 763453517828, next0 := 2216245133472, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 780616609796, next0 := 2233408225440, footprint := 20, threats := ⟨50343936, 66048, 128, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1382981353563, opp0 := 780616609796, next0 := 2233408225440, footprint := 107, threats := ⟨209380442307, 8189407, 798787, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_100 : DagTree :=
  DagTree.entry 283469726043 763436740740 1116716728864 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_101 : DagTree :=
  DagTree.entry 283473872151 763432534728 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283490649367, opp0 := 763432538824, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 283490649367, opp0 := 763432538824, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 763449311944, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 763449311944, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 780612403912, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 780612403912, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 1862944162504, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473876247, opp0 := 1862944162504, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_102 : DagTree := DagTree.split p28_ent_100 1400186454907 p28_ent_101

private noncomputable def p28_sub_103 : DagTree := DagTree.split p28_ent_99 1400186454267 p28_sub_102

private noncomputable def p28_sub_104 : DagTree := DagTree.split p28_sub_98 1400182227447 p28_sub_103

private noncomputable def p28_sub_105 : DagTree := DagTree.split p28_sub_95 1397033296124 p28_sub_104

noncomputable def p28_chunk_106 : DagTree := p28_sub_105

noncomputable def p28_node_107 : DagTree := DagTree.split p28_chunk_88 1390573214894 p28_chunk_106

private noncomputable def p28_ent_108 : DagTree :=
  DagTree.entry 283473872662 763432534217 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283490649878, opp0 := 763432538313, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 283490649878, opp0 := 763432538313, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 763449311433, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 763449311433, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 780612403401, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 780612403401, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 1862944161993, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473876758, opp0 := 1862944161993, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_109 : DagTree :=
  DagTree.entry 283638526044 763519598595 1116968386720 []

private noncomputable def p28_sub_110 : DagTree := DagTree.split p28_ent_108 1400190541622 p28_ent_109

private noncomputable def p28_ent_111 : DagTree :=
  DagTree.entry 283655800282 763766518277 1117232580640 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283655816666, opp0 := 763770712581, next0 := 1117236791328, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 283655816666, opp0 := 763770712581, next0 := 1117236791328, footprint := 31, threats := ⟨51130563, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283655816666, opp0 := 780946387461, next0 := 1134412466208, footprint := 72, threats := ⟨206159216640, 5242880, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 283655816666, opp0 := 780946387461, next0 := 1134412466208, footprint := 55, threats := ⟨3271569603, 3012575, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 163)))]

private noncomputable def p28_ent_112 : DagTree :=
  DagTree.entry 286690989198 760261682001 1116762933280 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p28_sub_113 : DagTree := DagTree.split p28_ent_111 1400888380922 p28_ent_112

private noncomputable def p28_sub_114 : DagTree := DagTree.split p28_sub_110 1400606912764 p28_sub_113

private noncomputable def p28_ent_115 : DagTree :=
  DagTree.entry 286690923726 760265876241 1116767062048 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p28_ent_116 : DagTree :=
  DagTree.entry 289945211590 757212914945 1116968388616 [(5, .toExpr 2 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p28_sub_117 : DagTree := DagTree.split p28_ent_115 1403457985774 p28_ent_116

private noncomputable def p28_ent_118 : DagTree :=
  DagTree.entry 300682621126 763447754777 1133940637984 [(1, .toTable 1), (2, .toMirror 6), (3, .toTable 4), (6, .toTable 2)]

private noncomputable def p28_ent_119 : DagTree :=
  DagTree.entry 300682621638 763447755033 1133940638752 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 300749730502, opp0 := 763447756057, next0 := 1134007748640, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 300749730502, opp0 := 763447756057, next0 := 1134007748640, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_120 : DagTree :=
  DagTree.entry 300749729990 763449851929 1134009844000 [(4, .toTable 3)]

private noncomputable def p28_sub_121 : DagTree := DagTree.split p28_ent_119 1434623260390 p28_ent_120

private noncomputable def p28_sub_122 : DagTree := DagTree.split p28_ent_118 1434623259110 p28_sub_121

private noncomputable def p28_sub_123 : DagTree := DagTree.split p28_sub_117 1406913600206 p28_sub_122

private noncomputable def p28_sub_124 : DagTree := DagTree.split p28_sub_114 1403453922478 p28_sub_123

noncomputable def p28_chunk_125 : DagTree := p28_sub_124

private noncomputable def p28_ent_126 : DagTree :=
  DagTree.entry 300753924294 763584069657 1134148256032 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_ent_127 : DagTree :=
  DagTree.entry 343634370571 687413497860 1100858130512 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p28_sub_128 : DagTree := DagTree.split p28_ent_126 1434902180326 p28_ent_127

private noncomputable def p28_ent_129 : DagTree :=
  DagTree.entry 343634370635 687413497876 1100858130592 []

private noncomputable def p28_ent_130 : DagTree :=
  DagTree.entry 343634370587 687417692164 1100862324832 [(4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_131 : DagTree := DagTree.split p28_ent_129 1444492501227 p28_ent_130

private noncomputable def p28_sub_132 : DagTree := DagTree.split p28_sub_128 1444492501083 p28_sub_131

private noncomputable def p28_ent_133 : DagTree :=
  DagTree.entry 343634370587 687681933316 1101126565984 [(3, .toTable 1), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343638564891, opp0 := 1787193561092, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343638564891, opp0 := 1787193561092, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_134 : DagTree :=
  DagTree.entry 343634370651 687686127620 1101130760352 []

private noncomputable def p28_sub_135 : DagTree := DagTree.split p28_ent_133 1444760936571 p28_ent_134

private noncomputable def p28_ent_136 : DagTree :=
  DagTree.entry 343634370587 688487239684 1101931872352 [(3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_137 : DagTree :=
  DagTree.entry 343634370651 688491433988 1101936066720 []

private noncomputable def p28_ent_138 : DagTree :=
  DagTree.entry 343634370651 688755675140 1102200307872 []

private noncomputable def p28_sub_139 : DagTree := DagTree.split p28_ent_137 1445570437371 p28_ent_138

private noncomputable def p28_sub_140 : DagTree := DagTree.split p28_ent_136 1445566242939 p28_sub_139

private noncomputable def p28_sub_141 : DagTree := DagTree.split p28_sub_135 1444765131003 p28_sub_140

private noncomputable def p28_sub_142 : DagTree := DagTree.split p28_sub_132 1444496695419 p28_sub_141

noncomputable def p28_chunk_143 : DagTree := p28_sub_142

noncomputable def p28_node_144 : DagTree := DagTree.split p28_chunk_125 1434759573990 p28_chunk_143

noncomputable def p28_node_145 : DagTree := DagTree.split p28_node_107 1400190541111 p28_node_144

noncomputable def p28_node_146 : DagTree := DagTree.split p28_node_72 1387297251126 p28_node_145

private noncomputable def p28_ent_147 : DagTree :=
  DagTree.entry 343634370651 690634723332 1104079356064 []

private noncomputable def p28_ent_148 : DagTree :=
  DagTree.entry 343923777560 690617880583 1104351920224 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1443435405336, opp0 := 690617946119, next0 := 2203863613536, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1443435405336, opp0 := 690617946119, next0 := 2203863613536, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343923843096, opp0 := 1790129508359, next0 := 2203863613536, footprint := 34, threats := ⟨3221225664, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343923843096, opp0 := 1790129508359, next0 := 2203863613536, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_149 : DagTree := DagTree.split p28_ent_147 1447713726715 p28_ent_148

private noncomputable def p28_ent_150 : DagTree :=
  DagTree.entry 345913446474 688355581957 1104079290512 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 100548))), (1, .toExpr 1 (C4Expr.staticThreat (.safePairs 100548))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_151 : DagTree :=
  DagTree.entry 345913512010 688359776261 1104083550352 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 196))), (1, .toExpr 1 (C4Expr.staticThreat (.safePairs 196))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 688628211717, next0 := 1104351985824, footprint := 96, threats := ⟨209379655680, 5242880, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 688628211717, next0 := 1104351985824, footprint := 31, threats := ⟨51130563, 3012575, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 692654743557, next0 := 1108378517664, footprint := 80, threats := ⟨206208761856, 3179008, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 692654743557, next0 := 1108378517664, footprint := 47, threats := ⟨3222024387, 5076447, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1787871404037, next0 := 2203595178144, footprint := 48, threats := ⟨3271557120, 6324736, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 345913512026, opp0 := 1787871404037, next0 := 2203595178144, footprint := 79, threats := ⟨206159229123, 1930719, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_152 : DagTree := DagTree.split p28_ent_150 1449992736986 p28_ent_151

private noncomputable def p28_sub_153 : DagTree := DagTree.split p28_sub_149 1448275697784 p28_sub_152

private noncomputable def p28_ent_154 : DagTree :=
  DagTree.entry 345913446858 688624017925 1104347726864 [(0, .toExpr 2 (C4Expr.staticThreat (.safePairs 195))), (1, .toExpr 2 (C4Expr.staticThreat (.safePairs 195))), (2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0))), (3, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_ent_155 : DagTree :=
  DagTree.entry 345913512394 688628212229 1104351986704 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 688628212245, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 5242880, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 345913513418, opp0 := 688628212245, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 3012575, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 688628213253, next0 := 1104351987744, footprint := 96, threats := ⟨209379655680, 5242880, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 688628213253, next0 := 1104351987744, footprint := 31, threats := ⟨51130563, 3012575, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 692923179525, next0 := 1108646954016, footprint := 66, threats := ⟨206158430400, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 692923179525, next0 := 1108646954016, footprint := 61, threats := ⟨3272355843, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 34, threats := ⟨3221225664, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 345913512410, opp0 := 1788139840005, next0 := 2203863614496, footprint := 93, threats := ⟨206209560579, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_156 : DagTree := DagTree.split p28_ent_154 1450261173722 p28_ent_155

private noncomputable def p28_ent_157 : DagTree :=
  DagTree.entry 346987712712 687553912839 1104351887632 [(2, .toTable 1)]

private noncomputable def p28_ent_158 : DagTree :=
  DagTree.entry 346987712968 687553945607 1104351920656 [(1, .toMirror 6)]

private noncomputable def p28_sub_159 : DagTree := DagTree.split p28_ent_157 1451339600344 p28_ent_158

private noncomputable def p28_sub_160 : DagTree := DagTree.split p28_sub_156 1450265499098 p28_sub_159

private noncomputable def p28_sub_161 : DagTree := DagTree.split p28_sub_153 1449997062362 p28_sub_160

noncomputable def p28_chunk_162 : DagTree := p28_sub_161

private noncomputable def p28_ent_163 : DagTree :=
  DagTree.entry 349139374280 689697202183 1108646838544 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1448651002056, opp0 := 689697202199, next0 := 2208158466336, footprint := 6, threats := ⟨12480, 2, 4225, 66064⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 1448651002056, opp0 := 689697202199, next0 := 2208158466336, footprint := 121, threats := ⟨209430773763, 8255453, 794690, 6325256⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (5, .toMirror 6), (6, .toTable 5)]

private noncomputable def p28_ent_164 : DagTree :=
  DagTree.entry 349139374792 689697202439 1108646839312 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 6 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_sub_165 : DagTree := DagTree.split p28_ent_163 1457786212824 p28_ent_164

private noncomputable def p28_ent_166 : DagTree :=
  DagTree.entry 412335472728 619555323911 1101701058720 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p28_ent_167 : DagTree :=
  DagTree.entry 412555169816 619838971911 1102204403808 [(1, .toTable 1), (2, .toTable 5), (6, .toTable 2)]

private noncomputable def p28_sub_168 : DagTree := DagTree.split p28_ent_166 1514036531448 p28_ent_167

private noncomputable def p28_sub_169 : DagTree := DagTree.split p28_sub_165 1457786214104 p28_sub_168

private noncomputable def p28_ent_170 : DagTree :=
  DagTree.entry 412555169944 619838971975 1102204404000 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412555202712, opp0 := 619838972231, next0 := 1102204437024, footprint := 68, threats := ⟨206158442496, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 412555202712, opp0 := 619838972231, next0 := 1102204437024, footprint := 59, threats := ⟨3272343747, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_171 : DagTree :=
  DagTree.entry 413448544264 618542928071 1101801734416 [(1, .toTable 1)]

private noncomputable def p28_sub_172 : DagTree := DagTree.split p28_ent_170 1514759573944 p28_ent_171

private noncomputable def p28_ent_173 : DagTree :=
  DagTree.entry 413448544776 618542928327 1101801735184 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (4, .toTable 1), (5, .toTable 4), (6, .toExpr 4 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p28_ent_174 : DagTree :=
  DagTree.entry 413509362184 618475819463 1101795443728 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p28_ent_175 : DagTree :=
  DagTree.entry 413448545800 618677146055 1101935953936 [(0, .toMirror 6), (4, .toTable 0), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p28_sub_176 : DagTree := DagTree.split p28_ent_174 1515304805912 p28_ent_175

private noncomputable def p28_sub_177 : DagTree := DagTree.split p28_ent_173 1515250279960 p28_sub_176

private noncomputable def p28_sub_178 : DagTree := DagTree.split p28_sub_172 1515250278680 p28_sub_177

private noncomputable def p28_sub_179 : DagTree := DagTree.split p28_sub_169 1514759573624 p28_sub_178

noncomputable def p28_chunk_180 : DagTree := p28_sub_179

noncomputable def p28_node_181 : DagTree := DagTree.split p28_chunk_162 1451339633624 p28_chunk_180

private noncomputable def p28_ent_182 : DagTree :=
  DagTree.entry 413463744662 618661939017 1101935945760 [(2, .toTable 4)]

private noncomputable def p28_ent_183 : DagTree :=
  DagTree.entry 413448545816 618945581511 1102204389408 [(5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1512960173592, opp0 := 621093065159, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1512960173592, opp0 := 621093065159, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415596029464, opp0 := 1718457209287, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 415596029464, opp0 := 1718457209287, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_184 : DagTree := DagTree.split p28_ent_182 1515399690422 p28_ent_183

private noncomputable def p28_ent_185 : DagTree :=
  DagTree.entry 413732180118 618661947209 1102204389408 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413732212886, opp0 := 618661963593, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 413732212886, opp0 := 618661963593, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p28_ent_186 : DagTree :=
  DagTree.entry 412335476760 621698613255 1103844352096 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p28_sub_187 : DagTree := DagTree.split p28_ent_185 1515936569526 p28_ent_186

private noncomputable def p28_sub_188 : DagTree := DagTree.split p28_sub_184 1515652935224 p28_sub_187

private noncomputable def p28_ent_189 : DagTree :=
  DagTree.entry 412374851594 622166872069 1104351985744 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1511886479370, opp0 := 622166872085, next0 := 2203863613536, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 1511886479370, opp0 := 622166872085, next0 := 2203863613536, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412374851610, opp0 := 1721678499845, next0 := 2203863613536, footprint := 34, threats := ⟨3221225664, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412374851610, opp0 := 1721678499845, next0 := 2203863613536, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_190 : DagTree :=
  DagTree.entry 412374851610 622166872133 1104351985824 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420964786202, opp0 := 626461839429, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 420964786202, opp0 := 626461839429, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412374851738, opp0 := 1721678499909, next0 := 2203863613728, footprint := 34, threats := ⟨3221225664, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 412374851738, opp0 := 1721678499909, next0 := 2203863613728, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_191 : DagTree := DagTree.split p28_ent_189 1516726837338 p28_ent_190

private noncomputable def p28_ent_192 : DagTree :=
  DagTree.entry 413410271256 620657381383 1103877914720 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_193 : DagTree :=
  DagTree.entry 413410271320 620657397767 1103877931168 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 620661592071, next0 := 1103949234336, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 620661592071, next0 := 1103949234336, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 620724506631, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 620724506631, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 624952365063, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 624952365063, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 1720169025543, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 1720169025543, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_194 : DagTree :=
  DagTree.entry 413410271320 620661575687 1103882109088 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 620661592071, next0 := 1103949234336, footprint := 96, threats := ⟨209379655680, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 620661592071, next0 := 1103949234336, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 620728684551, next0 := 1103949234336, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 620728684551, next0 := 1103949234336, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 624956542983, next0 := 1108177092768, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 624956542983, next0 := 1108177092768, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720173203463, next0 := 2203393753248, footprint := 48, threats := ⟨3271557120, 4194304, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720173203463, next0 := 2203393753248, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_195 : DagTree := DagTree.split p28_ent_193 1517288202488 p28_ent_194

private noncomputable def p28_sub_196 : DagTree := DagTree.split p28_ent_192 1517288185976 p28_sub_195

private noncomputable def p28_sub_197 : DagTree := DagTree.split p28_sub_191 1516726837434 p28_sub_196

private noncomputable def p28_sub_198 : DagTree := DagTree.split p28_sub_188 1516179828856 p28_sub_197

noncomputable def p28_chunk_199 : DagTree := p28_sub_198

private noncomputable def p28_ent_200 : DagTree :=
  DagTree.entry 413410271320 620724490247 1103945023648 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 620724506631, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 620724506631, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 620728684551, next0 := 1103949234336, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 620728684551, next0 := 1103949234336, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 625019457543, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 3702784, 790528, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 625019457543, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 4552671, 8387, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720236118023, next0 := 2203456667808, footprint := 40, threats := ⟨3222011904, 2129920, 790528, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1720236118023, next0 := 2203456667808, footprint := 87, threats := ⟨206208774339, 6125535, 8387, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_201 : DagTree :=
  DagTree.entry 413444349976 620690411591 1103945023648 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1512955977752, opp0 := 620694605895, next0 := 2203460845728, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1512955977752, opp0 := 620694605895, next0 := 2203460845728, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 1720202039367, next0 := 2203460845728, footprint := 36, threats := ⟨3221237760, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544280, opp0 := 1720202039367, next0 := 2203460845728, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_202 : DagTree := DagTree.split p28_ent_200 1517355294968 p28_ent_201

private noncomputable def p28_ent_203 : DagTree :=
  DagTree.entry 413509361672 620623302727 1103942926480 []

private noncomputable def p28_ent_204 : DagTree :=
  DagTree.entry 413444350104 620824629319 1104079241504 [(1, .toTable 2)]

private noncomputable def p28_sub_205 : DagTree := DagTree.split p28_ent_203 1517452288152 p28_ent_204

private noncomputable def p28_sub_206 : DagTree := DagTree.split p28_sub_202 1517389373624 p28_sub_205

private noncomputable def p28_ent_207 : DagTree :=
  DagTree.entry 413444366488 620824629575 1104079258144 []

private noncomputable def p28_ent_208 : DagTree :=
  DagTree.entry 413582762504 620690411975 1104083436560 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_209 : DagTree := DagTree.split p28_ent_207 1517523624632 p28_ent_208

private noncomputable def p28_ent_210 : DagTree :=
  DagTree.entry 413678706776 620858707975 1104347676832 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417973674072, opp0 := 620858724359, next0 := 1108642660512, footprint := 72, threats := ⟨206159216640, 2654208, 528385, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 417973674072, opp0 := 620858724359, next0 := 1108642660512, footprint := 55, threats := ⟨3271569603, 5601247, 270530, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 620862902279, next0 := 1104351887520, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 620862902279, next0 := 1104351887520, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 625153675271, next0 := 1108642660512, footprint := 72, threats := ⟨206159216640, 3702784, 790528, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 625153675271, next0 := 1108642660512, footprint := 55, threats := ⟨3271569603, 4552671, 8387, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 1720370335751, next0 := 2203859320992, footprint := 40, threats := ⟨3222011904, 2129920, 790528, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413678723160, opp0 := 1720370335751, next0 := 2203859320992, footprint := 87, threats := ⟨206208774339, 6125535, 8387, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_211 : DagTree :=
  DagTree.entry 413716981256 620824629703 1104351873040 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1513228609032, opp0 := 620824629719, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1513228609032, opp0 := 620824629719, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413716981272, opp0 := 1720336257479, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 2, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413716981272, opp0 := 1720336257479, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_212 : DagTree :=
  DagTree.entry 414568456200 619566354439 1103945072720 []

private noncomputable def p28_sub_213 : DagTree := DagTree.split p28_ent_211 1518068854296 p28_ent_212

private noncomputable def p28_sub_214 : DagTree := DagTree.split p28_ent_210 1518026383608 p28_sub_213

private noncomputable def p28_sub_215 : DagTree := DagTree.split p28_sub_209 1517666199064 p28_sub_214

private noncomputable def p28_sub_216 : DagTree := DagTree.split p28_sub_206 1517523591608 p28_sub_215

noncomputable def p28_chunk_217 : DagTree := p28_sub_216

noncomputable def p28_node_218 : DagTree := DagTree.split p28_chunk_199 1517292380408 p28_chunk_217

noncomputable def p28_node_219 : DagTree := DagTree.split p28_node_181 1515384499736 p28_node_218

private noncomputable def p28_ent_220 : DagTree :=
  DagTree.entry 414702653464 619839004679 1104351920224 []

private noncomputable def p28_ent_221 : DagTree :=
  DagTree.entry 415589736456 618475819207 1103875817744 [(1, .toTable 1)]

private noncomputable def p28_sub_222 : DagTree := DagTree.split p28_ent_220 1519054573688 p28_ent_221

private noncomputable def p28_ent_223 : DagTree :=
  DagTree.entry 415589736968 618475819463 1103875818512 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 2), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p28_ent_224 : DagTree :=
  DagTree.entry 415589753352 618477916615 1103877932048 [(2, .toTable 3)]

private noncomputable def p28_sub_225 : DagTree := DagTree.split p28_ent_223 1519465555480 p28_ent_224

private noncomputable def p28_sub_226 : DagTree := DagTree.split p28_sub_222 1519465554200 p28_sub_225

private noncomputable def p28_ent_227 : DagTree :=
  DagTree.entry 415593947656 618477949383 1103882159120 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 164))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_228 : DagTree :=
  DagTree.entry 415656845832 618475819479 1103942927392 []

private noncomputable def p28_sub_229 : DagTree := DagTree.split p28_ent_227 1519476106776 p28_ent_228

private noncomputable def p28_ent_230 : DagTree :=
  DagTree.entry 415656845832 618475820487 1103942928400 []

private noncomputable def p28_ent_231 : DagTree :=
  DagTree.entry 415723954184 618542928071 1104077144336 [(1, .toTable 1)]

private noncomputable def p28_ent_232 : DagTree :=
  DagTree.entry 415723954696 618542928327 1104077145104 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 2), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p28_sub_233 : DagTree := DagTree.split p28_ent_231 1519801098520 p28_ent_232

private noncomputable def p28_sub_234 : DagTree := DagTree.split p28_ent_230 1519599774232 p28_sub_233

private noncomputable def p28_sub_235 : DagTree := DagTree.split p28_sub_229 1519599773224 p28_sub_234

private noncomputable def p28_sub_236 : DagTree := DagTree.split p28_sub_226 1519467685400 p28_sub_235

noncomputable def p28_chunk_237 : DagTree := p28_sub_236

private noncomputable def p28_ent_238 : DagTree :=
  DagTree.entry 415723971080 618545025479 1104079258640 [(2, .toTable 3)]

private noncomputable def p28_ent_239 : DagTree :=
  DagTree.entry 415728165384 618545058247 1104083485712 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_240 : DagTree := DagTree.split p28_ent_238 1519803229720 p28_ent_239

private noncomputable def p28_ent_241 : DagTree :=
  DagTree.entry 415707189448 618834436103 1104351887632 [(2, .toTable 1)]

private noncomputable def p28_ent_242 : DagTree :=
  DagTree.entry 415707189704 618834468871 1104351920656 [(1, .toMirror 6)]

private noncomputable def p28_sub_243 : DagTree := DagTree.split p28_ent_241 1520059077080 p28_ent_242

private noncomputable def p28_sub_244 : DagTree := DagTree.split p28_sub_240 1519811651096 p28_sub_243

private noncomputable def p28_ent_245 : DagTree :=
  DagTree.entry 415723954712 618811363783 1104345580576 [(1, .toTable 6), (3, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p28_ent_246 : DagTree :=
  DagTree.entry 415723955720 618811363783 1104345581584 [(0, .toMirror 6), (3, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p28_sub_247 : DagTree := DagTree.split p28_ent_245 1520069535288 p28_ent_246

private noncomputable def p28_ent_248 : DagTree :=
  DagTree.entry 415723971096 618813460935 1104347694112 [(2, .toTable 3)]

private noncomputable def p28_ent_249 : DagTree :=
  DagTree.entry 415723972104 618813460935 1104347695120 [(2, .toTable 3)]

private noncomputable def p28_ent_250 : DagTree :=
  DagTree.entry 415728165400 618813493703 1104351921184 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_251 : DagTree := DagTree.split p28_ent_249 1520071667224 p28_ent_250

private noncomputable def p28_sub_252 : DagTree := DagTree.split p28_ent_248 1520071665208 p28_sub_251

private noncomputable def p28_sub_253 : DagTree := DagTree.split p28_sub_247 1520069537304 p28_sub_252

private noncomputable def p28_sub_254 : DagTree := DagTree.split p28_sub_244 1520059110360 p28_sub_253

noncomputable def p28_chunk_255 : DagTree := p28_sub_254

noncomputable def p28_node_256 : DagTree := DagTree.split p28_chunk_237 1519801099800 p28_chunk_255

private noncomputable def p28_ent_257 : DagTree :=
  DagTree.entry 415728166408 618813493703 1104351922192 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_ent_258 : DagTree :=
  DagTree.entry 415992390152 618542928343 1104345580576 [(1, .toMirror 6), (3, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p28_sub_259 : DagTree := DagTree.split p28_ent_257 1520080088600 p28_ent_258

private noncomputable def p28_ent_260 : DagTree :=
  DagTree.entry 415992390152 618542929351 1104345581584 [(0, .toMirror 6), (3, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p28_ent_261 : DagTree :=
  DagTree.entry 415992406536 618545025495 1104347694112 [(2, .toTable 3)]

private noncomputable def p28_sub_262 : DagTree := DagTree.split p28_ent_260 1520337971736 p28_ent_261

private noncomputable def p28_sub_263 : DagTree := DagTree.split p28_sub_259 1520337970728 p28_sub_262

private noncomputable def p28_ent_264 : DagTree :=
  DagTree.entry 415992406536 618545026503 1104347695120 [(2, .toTable 3)]

private noncomputable def p28_ent_265 : DagTree :=
  DagTree.entry 415996600840 618545058263 1104351921184 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_266 : DagTree := DagTree.split p28_ent_264 1520340101656 p28_ent_265

private noncomputable def p28_ent_267 : DagTree :=
  DagTree.entry 415996600840 618545059271 1104351922192 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_ent_268 : DagTree :=
  DagTree.entry 413410271320 624952348679 1108172882080 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 624952365063, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2654208, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 624952365063, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 5601247, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 624956542983, next0 := 1108177092768, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 624956542983, next0 := 1108177092768, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 625019457543, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 3702784, 790528, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 625019457543, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 4552671, 8387, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1724463976455, next0 := 2207684526240, footprint := 24, threats := ⟨51118080, 2129920, 790528, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 413410287704, opp0 := 1724463976455, next0 := 2207684526240, footprint := 103, threats := ⟨209379668163, 6125535, 8387, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_269 : DagTree :=
  DagTree.entry 415623290904 622804357127 1108237910112 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 622804357191, next0 := 1108240007328, footprint := 72, threats := ⟨206159216640, 2129921, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 622804357191, next0 := 1108240007328, footprint := 55, threats := ⟨3271569603, 6125534, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 1722315984903, next0 := 2207751635040, footprint := 10, threats := ⟨786624, 2130437, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 1722315984903, next0 := 2207751635040, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_270 : DagTree := DagTree.split p28_ent_268 1521583153400 p28_ent_269

private noncomputable def p28_sub_271 : DagTree := DagTree.split p28_ent_267 1520348523032 p28_sub_270

private noncomputable def p28_sub_272 : DagTree := DagTree.split p28_sub_266 1520348522024 p28_sub_271

private noncomputable def p28_sub_273 : DagTree := DagTree.split p28_sub_263 1520340100648 p28_sub_272

noncomputable def p28_chunk_274 : DagTree := p28_sub_273

private noncomputable def p28_ent_275 : DagTree :=
  DagTree.entry 415623307288 622806470663 1108240040032 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (2, .toTable 1), (3, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p28_ent_276 : DagTree :=
  DagTree.entry 415623307352 622806536199 1108240105632 [(4, .toTable 5)]

private noncomputable def p28_sub_277 : DagTree := DagTree.split p28_ent_275 1523863347320 p28_ent_276

private noncomputable def p28_ent_278 : DagTree :=
  DagTree.entry 415625388056 622804389895 1108240040032 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 622804455431, next0 := 1108240105632, footprint := 72, threats := ⟨206159216640, 2129920, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 622804455431, next0 := 1108240105632, footprint := 55, threats := ⟨3271569603, 6125535, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_279 : DagTree :=
  DagTree.entry 415623307352 622810664967 1108244234400 [(4, .toTable 5)]

private noncomputable def p28_sub_280 : DagTree := DagTree.split p28_ent_278 1523865428088 p28_ent_279

private noncomputable def p28_sub_281 : DagTree := DagTree.split p28_sub_277 1523863412984 p28_sub_280

private noncomputable def p28_ent_282 : DagTree :=
  DagTree.entry 415656845832 622770786759 1108237894672 [(4, .toTable 2)]

private noncomputable def p28_ent_283 : DagTree :=
  DagTree.entry 415625388056 622938574855 1108374224992 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 134209))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 622942769159, next0 := 1108378419360, footprint := 80, threats := ⟨206208761856, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 622942769159, next0 := 1108378419360, footprint := 47, threats := ⟨3222024387, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 623207010311, next0 := 1108642660512, footprint := 72, threats := ⟨206159216640, 2129920, 262273, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 623207010311, next0 := 1108642660512, footprint := 55, threats := ⟨3271569603, 6125535, 536642, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 1722450202631, next0 := 2207885852832, footprint := 24, threats := ⟨51118080, 2146304, 790657, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 1722450202631, next0 := 2207885852832, footprint := 103, threats := ⟨209379668163, 6109151, 8258, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_284 : DagTree := DagTree.split p28_ent_282 1523894740504 p28_ent_283

private noncomputable def p28_ent_285 : DagTree :=
  DagTree.entry 415656862216 622905004487 1108372128784 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p28_ent_286 : DagTree :=
  DagTree.entry 415757508632 622806454279 1108374224992 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 134209)))]

private noncomputable def p28_ent_287 : DagTree :=
  DagTree.entry 415757508632 631394291719 1116962062432 []

private noncomputable def p28_sub_288 : DagTree := DagTree.split p28_ent_286 1524131733624 p28_ent_287

private noncomputable def p28_sub_289 : DagTree := DagTree.split p28_ent_285 1524028991000 p28_sub_288

private noncomputable def p28_sub_290 : DagTree := DagTree.split p28_sub_284 1523999613048 p28_sub_289

private noncomputable def p28_sub_291 : DagTree := DagTree.split p28_sub_281 1523867541752 p28_sub_290

noncomputable def p28_chunk_292 : DagTree := p28_sub_291

noncomputable def p28_node_293 : DagTree := DagTree.split p28_chunk_274 1523861201016 p28_chunk_292

noncomputable def p28_node_294 : DagTree := DagTree.split p28_node_256 1520080086584 p28_node_293

noncomputable def p28_node_295 : DagTree := DagTree.split p28_node_219 1518513528920 p28_node_294

noncomputable def p28_node_296 : DagTree := DagTree.split p28_node_146 1445834678523 p28_node_295

private noncomputable def p28_ent_297 : DagTree :=
  DagTree.entry 415757525016 631396405255 1116964192352 []

private noncomputable def p28_ent_298 : DagTree :=
  DagTree.entry 420925407320 625993580551 1116729249952 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420929601624, opp0 := 625993584647, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 420929601624, opp0 := 625993584647, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_299 : DagTree := DagTree.split p28_ent_297 1532721717368 p28_ent_298

private noncomputable def p28_ent_300 : DagTree :=
  DagTree.entry 422034284632 625123790855 1116968337568 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 625392226311, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 625392226311, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 642303660039, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 642303660039, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 1724635418631, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 422034301016, opp0 := 1724635418631, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_301 : DagTree :=
  DagTree.entry 424179671048 622770786503 1116760719632 [(1, .toTable 1)]

private noncomputable def p28_sub_302 : DagTree := DagTree.split p28_ent_300 1539002622200 p28_ent_301

private noncomputable def p28_sub_303 : DagTree := DagTree.split p28_sub_299 1537654657272 p28_sub_302

private noncomputable def p28_ent_304 : DagTree :=
  DagTree.entry 424179671560 622770786759 1116760720400 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p28_ent_305 : DagTree :=
  DagTree.entry 424179687944 622772883911 1116762833936 [(2, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p28_sub_306 : DagTree := DagTree.split p28_ent_304 1540940391960 p28_ent_305

private noncomputable def p28_ent_307 : DagTree :=
  DagTree.entry 424213241880 622940688391 1116964192352 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_308 : DagTree :=
  DagTree.entry 424213241944 622940753927 1116964257952 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424481677400, opp0 := 622944948231, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 2654208, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424481677400, opp0 := 622944948231, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 5601247, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 623209189383, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 2654208, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 623209189383, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 5601247, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 640120623111, next0 := 1134148321440, footprint := 80, threats := ⟨206208761856, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 640120623111, next0 := 1134148321440, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 1722452381703, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 2129920, 528384, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424217436248, opp0 := 1722452381703, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 6125535, 270531, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_309 : DagTree := DagTree.split p28_ent_307 1541177434232 p28_ent_308

private noncomputable def p28_sub_310 : DagTree := DagTree.split p28_sub_306 1540942521880 p28_sub_309

private noncomputable def p28_sub_311 : DagTree := DagTree.split p28_sub_303 1540940390680 p28_sub_310

noncomputable def p28_chunk_312 : DagTree := p28_sub_311

private noncomputable def p28_ent_313 : DagTree :=
  DagTree.entry 424213241944 622944882695 1116968386720 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424481677400, opp0 := 622944948231, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 2654208, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424481677400, opp0 := 622944948231, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 5601247, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 623213318151, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 6848512, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 623213318151, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 1406943, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 640124751879, next0 := 1134148321440, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 640124751879, next0 := 1134148321440, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722456510471, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 6324224, 528384, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213307480, opp0 := 1722456510471, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 1931231, 270531, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_314 : DagTree :=
  DagTree.entry 424213258452 622944931851 1116968452384 [(1, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 441393127636, opp0 := 623213367307, next0 := 1134416757024, footprint := 66, threats := ⟨206158430400, 1024, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 441393127636, opp0 := 623213367307, next0 := 1134416757024, footprint := 61, threats := ⟨3272355843, 8254431, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258708, opp0 := 1722456559627, next0 := 2216480080416, footprint := 48, threats := ⟨3271557120, 6356992, 528384, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213258708, opp0 := 1722456559627, next0 := 2216480080416, footprint := 79, threats := ⟨206159229123, 1898463, 270531, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_315 : DagTree := DagTree.split p28_ent_313 1541181628664 p28_ent_314

private noncomputable def p28_ent_316 : DagTree :=
  DagTree.entry 424215322648 622942769159 1116968353888 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424483758104, opp0 := 622942769223, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424483758104, opp0 := 622942769223, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 623211204615, next0 := 1117236789408, footprint := 96, threats := ⟨209379655680, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 623211204615, next0 := 1117236789408, footprint := 31, threats := ⟨51130563, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 640122638343, next0 := 1134148223136, footprint := 80, threats := ⟨206208761856, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 640122638343, next0 := 1134148223136, footprint := 47, threats := ⟨3222024387, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 1722454396935, next0 := 2216479981728, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 1722454396935, next0 := 2216479981728, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_317 : DagTree :=
  DagTree.entry 424313889288 622837895623 1116962046992 [(5, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p28_sub_318 : DagTree := DagTree.split p28_ent_316 1541183676536 p28_ent_317

private noncomputable def p28_sub_319 : DagTree := DagTree.split p28_sub_315 1541181710836 p28_sub_318

private noncomputable def p28_ent_320 : DagTree :=
  DagTree.entry 424313889304 623106331079 1117230482464 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424313905688, opp0 := 640286200263, next0 := 1134410368032, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 424313905688, opp0 := 640286200263, next0 := 1134410368032, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_321 : DagTree :=
  DagTree.entry 424313890312 623106331079 1117230483472 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424313906696, opp0 := 640286200263, next0 := 1134410369040, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 424313906696, opp0 := 640286200263, next0 := 1134410369040, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_322 : DagTree := DagTree.split p28_ent_320 1541544371768 p28_ent_321

private noncomputable def p28_ent_323 : DagTree :=
  DagTree.entry 424582324744 622837895639 1117230482464 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 640017764823, next0 := 1134410368032, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 640017764823, next0 := 1134410368032, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_324 : DagTree :=
  DagTree.entry 424582324744 622837896647 1117230483472 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 640017765831, next0 := 1134410369040, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 424582341128, opp0 := 640017765831, next0 := 1134410369040, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_325 : DagTree :=
  DagTree.entry 424215322648 639984259079 1134009843808 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 639984324615, next0 := 1134009909408, footprint := 72, threats := ⟨206159216640, 0, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 639984324615, next0 := 1134009909408, footprint := 55, threats := ⟨3271569603, 8255455, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_326 : DagTree := DagTree.split p28_ent_324 1541812808216 p28_ent_325

private noncomputable def p28_sub_327 : DagTree := DagTree.split p28_ent_323 1541812807208 p28_sub_326

private noncomputable def p28_sub_328 : DagTree := DagTree.split p28_sub_322 1541544373784 p28_sub_327

private noncomputable def p28_sub_329 : DagTree := DagTree.split p28_sub_319 1541275936280 p28_sub_328

noncomputable def p28_chunk_330 : DagTree := p28_sub_329

noncomputable def p28_node_331 : DagTree := DagTree.split p28_chunk_312 1541177499896 p28_chunk_330

private noncomputable def p28_ent_332 : DagTree :=
  DagTree.entry 430590140504 633542283271 1133942685856 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430657249368, opp0 := 633542299655, next0 := 1134009811104, footprint := 72, threats := ⟨206159216640, 2654208, 262145, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 430657249368, opp0 := 633542299655, next0 := 1134009811104, footprint := 55, threats := ⟨3271569603, 5601247, 536770, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 633546477575, next0 := 1133946896544, footprint := 80, threats := ⟨206208761856, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 633546477575, next0 := 1133946896544, footprint := 47, threats := ⟨3222024387, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 633609392135, next0 := 1134009811104, footprint := 72, threats := ⟨206159216640, 3702784, 790528, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 633609392135, next0 := 1134009811104, footprint := 55, threats := ⟨3271569603, 4552671, 8387, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 1733053911047, next0 := 2233454330016, footprint := 24, threats := ⟨51118080, 2129920, 790528, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 430590156888, opp0 := 1733053911047, next0 := 2233454330016, footprint := 103, threats := ⟨209379668163, 6125535, 8387, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_333 : DagTree :=
  DagTree.entry 481389977675 551000068228 1102200307984 [(1, .toTable 1)]

private noncomputable def p28_sub_334 : DagTree := DagTree.split p28_ent_332 1564532826360 p28_ent_333

private noncomputable def p28_ent_335 : DagTree :=
  DagTree.entry 481389978187 551000068484 1102200308752 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 551000068500, next0 := 1102200309792, footprint := 72, threats := ⟨206159216640, 524292, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 551000068500, next0 := 1102200309792, footprint := 55, threats := ⟨3271569603, 7731163, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551000069508, next0 := 1102200309792, footprint := 72, threats := ⟨206159216640, 524292, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551000069508, next0 := 1102200309792, footprint := 55, threats := ⟨3271569603, 7731163, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004262788, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 524800, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004262788, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 7730655, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511696260, next0 := 2201711936544, footprint := 10, threats := ⟨786624, 516, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650511696260, next0 := 2201711936544, footprint := 117, threats := ⟨209429999619, 8254939, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_336 : DagTree :=
  DagTree.entry 481389977675 551004196996 1102204436752 [(1, .toTable 1)]

private noncomputable def p28_sub_337 : DagTree := DagTree.split p28_ent_335 1583590286939 p28_ent_336

private noncomputable def p28_sub_338 : DagTree := DagTree.split p28_sub_334 1583590285659 p28_sub_337

private noncomputable def p28_ent_339 : DagTree :=
  DagTree.entry 481389978187 551004197252 1102204437520 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 551004197268, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 481389979211, opp0 := 551004197268, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004198276, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004198276, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004262788, next0 := 1102204503072, footprint := 66, threats := ⟨206158430400, 524800, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 551004262788, next0 := 1102204503072, footprint := 61, threats := ⟨3272355843, 7730655, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650515825028, next0 := 2201716065312, footprint := 6, threats := ⟨12480, 8832, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 481389978203, opp0 := 1650515825028, next0 := 2201716065312, footprint := 121, threats := ⟨209430773763, 8246623, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_340 : DagTree :=
  DagTree.entry 481394171977 551000002694 1102204436752 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p28_sub_341 : DagTree := DagTree.split p28_ent_339 1583594415707 p28_ent_340

private noncomputable def p28_ent_342 : DagTree :=
  DagTree.entry 482178523655 549812998600 1101801784336 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 482178524679, opp0 := 549812998616, next0 := 1101801785376, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 482178524679, opp0 := 549812998616, next0 := 1101801785376, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 549812999624, next0 := 1101801785376, footprint := 68, threats := ⟨206158442496, 532608, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 549812999624, next0 := 1101801785376, footprint := 59, threats := ⟨3272343747, 7722847, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 549813064136, next0 := 1101801849888, footprint := 66, threats := ⟨206158430400, 524808, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 549813064136, next0 := 1101801849888, footprint := 61, threats := ⟨3272355843, 7730647, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 1649324626376, next0 := 2201313412128, footprint := 6, threats := ⟨12480, 8840, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 482178523671, opp0 := 1649324626376, next0 := 2201313412128, footprint := 121, threats := ⟨209430773763, 8246615, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_343 : DagTree :=
  DagTree.entry 485337432072 552979165191 1108126859344 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toMirror 6), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p28_ent_344 : DagTree :=
  DagTree.entry 485354209288 552979165207 1108143636576 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485354209416, opp0 := 552979165271, next0 := 1108143636768, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 485354209416, opp0 := 552979165271, next0 := 1108143636768, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p28_sub_345 : DagTree := DagTree.split p28_ent_343 1593464291416 p28_ent_344

private noncomputable def p28_sub_346 : DagTree := DagTree.split p28_ent_342 1583980307991 p28_sub_345

private noncomputable def p28_sub_347 : DagTree := DagTree.split p28_sub_341 1583598608729 p28_sub_346

private noncomputable def p28_sub_348 : DagTree := DagTree.split p28_sub_338 1583594414427 p28_sub_347

noncomputable def p28_chunk_349 : DagTree := p28_sub_348

private noncomputable def p28_ent_350 : DagTree :=
  DagTree.entry 485499957256 553068298247 1108378517584 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485499957320, opp0 := 553068298263, next0 := 1108378517664, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485499957320, opp0 := 553068298263, next0 := 1108378517664, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485499957272, opp0 := 553336733703, next0 := 1108646953056, footprint := 66, threats := ⟨206158430400, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 485499957272, opp0 := 553336733703, next0 := 1108646953056, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485499957272, opp0 := 1652579926023, next0 := 2207890145376, footprint := 18, threats := ⟨50331840, 2130432, 2, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 485499957272, opp0 := 1652579926023, next0 := 2207890145376, footprint := 109, threats := ⟨209380454403, 6125023, 798913, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_351 : DagTree :=
  DagTree.entry 485333139480 561569071111 1116712472672 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_352 : DagTree := DagTree.split p28_ent_350 1593878474840 p28_ent_351

private noncomputable def p28_ent_353 : DagTree :=
  DagTree.entry 485333139608 561569071175 1116712472864 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_354 : DagTree :=
  DagTree.entry 485333140120 561569071431 1116712473632 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_355 : DagTree := DagTree.split p28_ent_353 1602045612472 p28_ent_354

private noncomputable def p28_sub_356 : DagTree := DagTree.split p28_sub_352 1602045612152 p28_sub_355

private noncomputable def p28_ent_357 : DagTree :=
  DagTree.entry 485333144216 561569072455 1116712478752 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485349921432, opp0 := 561573266759, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485349921432, opp0 := 561573266759, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 561585849671, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 561585849671, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 578748941639, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 578748941639, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 1661080700231, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485337338520, opp0 := 1661080700231, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_358 : DagTree :=
  DagTree.entry 485333139544 561573265415 1116716667040 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485349916760, opp0 := 561573269511, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485349916760, opp0 := 561573269511, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 561590042631, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 561590042631, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578753134599, next0 := 1133896540320, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578753134599, next0 := 1133896540320, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661084893191, next0 := 2216228298912, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661084893191, next0 := 2216228298912, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_359 : DagTree := DagTree.split p28_ent_357 1602045622968 p28_ent_358

private noncomputable def p28_ent_360 : DagTree :=
  DagTree.entry 485333139800 561573265543 1116716667424 [(1, .toTable 2), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 561590042759, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 561590042759, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578753134727, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578753134727, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661084893319, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661084893319, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_361 : DagTree :=
  DagTree.entry 485333139864 561573265479 1116716667424 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 578753134663, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 578753134663, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1661084893255, next0 := 2216228299296, footprint := 48, threats := ⟨3271557120, 6324736, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1661084893255, next0 := 2216228299296, footprint := 79, threats := ⟨206159229123, 1930719, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_362 : DagTree :=
  DagTree.entry 485333141144 561573265735 1116716668960 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485349918360, opp0 := 561573269831, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485349918360, opp0 := 561573269831, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 561590042951, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 561590042951, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578753134919, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578753134919, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661084893511, next0 := 2216228300832, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1661084893511, next0 := 2216228300832, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_363 : DagTree := DagTree.split p28_ent_361 1602049807288 p28_ent_362

private noncomputable def p28_sub_364 : DagTree := DagTree.split p28_ent_360 1602049807224 p28_sub_363

private noncomputable def p28_sub_365 : DagTree := DagTree.split p28_sub_359 1602049806584 p28_sub_364

private noncomputable def p28_sub_366 : DagTree := DagTree.split p28_sub_356 1602045613752 p28_sub_365

noncomputable def p28_chunk_367 : DagTree := p28_sub_366

noncomputable def p28_node_368 : DagTree := DagTree.split p28_chunk_349 1593497845864 p28_chunk_367

noncomputable def p28_node_369 : DagTree := DagTree.split p28_node_331 1558225166456 p28_node_368

private noncomputable def p28_ent_370 : DagTree :=
  DagTree.entry 485333143896 561573266055 1116716672032 []

private noncomputable def p28_ent_371 : DagTree :=
  DagTree.entry 485333139544 561585848327 1116729249952 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 561585852423, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 561585852423, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 561590042631, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 561590042631, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578765717511, next0 := 1133909123232, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578765717511, next0 := 1133909123232, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661097476103, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1661097476103, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_372 : DagTree := DagTree.split p28_ent_370 1602049815928 p28_ent_371

private noncomputable def p28_ent_373 : DagTree :=
  DagTree.entry 485333139800 561585848455 1116729250336 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 561590042759, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 561590042759, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578765717639, next0 := 1133909123616, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578765717639, next0 := 1133909123616, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661097476231, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1661097476231, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_374 : DagTree :=
  DagTree.entry 485354209288 561569099783 1116733571152 [(0, .toTable 4), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p28_sub_375 : DagTree := DagTree.split p28_ent_373 1602062390136 p28_ent_374

private noncomputable def p28_sub_376 : DagTree := DagTree.split p28_sub_372 1602062389496 p28_sub_375

private noncomputable def p28_ent_377 : DagTree :=
  DagTree.entry 485387763720 561569099799 1116767125600 []

private noncomputable def p28_ent_378 : DagTree :=
  DagTree.entry 485768392712 561658232839 1117236887632 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485768392776, opp0 := 561658232855, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 1048576, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 485768392776, opp0 := 561658232855, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 7206879, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485768392728, opp0 := 578838102023, next0 := 1134416756832, footprint := 66, threats := ⟨206158430400, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 485768392728, opp0 := 578838102023, next0 := 1134416756832, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485768392728, opp0 := 1661169860615, next0 := 2216748515424, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 485768392728, opp0 := 1661169860615, next0 := 2216748515424, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_379 : DagTree := DagTree.split p28_ent_377 1602154889320 p28_ent_378

private noncomputable def p28_ent_380 : DagTree :=
  DagTree.entry 494224109576 553202515975 1117236887632 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 494224109640, opp0 := 553202515991, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 3178496, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 494224109640, opp0 := 553202515991, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 5076959, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 494224109592, opp0 := 570382385159, next0 := 1134416756832, footprint := 66, threats := ⟨206158430400, 512, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 494224109592, opp0 := 570382385159, next0 := 1134416756832, footprint := 61, threats := ⟨3272355843, 8254943, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 494224109592, opp0 := 1652714143751, next0 := 2216748515424, footprint := 34, threats := ⟨3221225664, 2130432, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 494224109592, opp0 := 1652714143751, next0 := 2216748515424, footprint := 93, threats := ⟨206209560579, 6125023, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_381 : DagTree :=
  DagTree.entry 485333139544 578748940295 1133892341920 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 578748944391, next0 := 1133896540320, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485337333848, opp0 := 578748944391, next0 := 1133896540320, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578753134599, next0 := 1133896540320, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578753134599, next0 := 1133896540320, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578765717511, next0 := 1133909123232, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 578765717511, next0 := 1133909123232, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1678260568071, next0 := 2233403973792, footprint := 24, threats := ⟨51118080, 6333058, 532480, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143640, opp0 := 1678260568071, next0 := 2233403973792, footprint := 103, threats := ⟨209379668163, 1922397, 266435, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_382 : DagTree :=
  DagTree.entry 485333139800 578748940423 1133892342304 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578753134727, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578753134727, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578765717639, next0 := 1133909123616, footprint := 72, threats := ⟨206159216640, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 578765717639, next0 := 1133909123616, footprint := 55, threats := ⟨3271569603, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1678260568199, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 6333058, 532480, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143896, opp0 := 1678260568199, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 1922397, 266435, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_383 : DagTree := DagTree.split p28_ent_381 1619225481464 p28_ent_382

private noncomputable def p28_sub_384 : DagTree := DagTree.split p28_ent_380 1611460997208 p28_sub_383

private noncomputable def p28_sub_385 : DagTree := DagTree.split p28_sub_379 1603005280344 p28_sub_384

private noncomputable def p28_sub_386 : DagTree := DagTree.split p28_sub_376 1602087780440 p28_sub_385

noncomputable def p28_chunk_387 : DagTree := p28_sub_386

private noncomputable def p28_ent_388 : DagTree :=
  DagTree.entry 485333139864 578748940359 1133892342304 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 578753134663, next0 := 1133896540704, footprint := 80, threats := ⟨206208761856, 6324736, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 578753134663, next0 := 1133896540704, footprint := 47, threats := ⟨3222024387, 1930719, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1678260568135, next0 := 2233403974176, footprint := 24, threats := ⟨51118080, 6332928, 532544, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333143960, opp0 := 1678260568135, next0 := 2233403974176, footprint := 103, threats := ⟨209379668163, 1922527, 266371, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_389 : DagTree :=
  DagTree.entry 485333141144 578748940615 1133892343840 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485337335448, opp0 := 578748944711, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485337335448, opp0 := 578748944711, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578753134919, next0 := 1133896542240, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578753134919, next0 := 1133896542240, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578765717831, next0 := 1133909125152, footprint := 72, threats := ⟨206159216640, 794624, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 578765717831, next0 := 1133909125152, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1678260568391, next0 := 2233403975712, footprint := 24, threats := ⟨51118080, 6299648, 532544, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 485333145240, opp0 := 1678260568391, next0 := 2233403975712, footprint := 103, threats := ⟨209379668163, 1955807, 266371, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_390 : DagTree := DagTree.split p28_ent_388 1619225482168 p28_ent_389

private noncomputable def p28_ent_391 : DagTree :=
  DagTree.entry 485336342728 578750058503 1133896663312 [(1, .toTable 1)]

private noncomputable def p28_ent_392 : DagTree :=
  DagTree.entry 485336343240 578750058759 1133896664080 []

private noncomputable def p28_sub_393 : DagTree := DagTree.split p28_ent_391 1619233006040 p28_ent_392

private noncomputable def p28_sub_394 : DagTree := DagTree.split p28_sub_390 1619225484984 p28_sub_393

private noncomputable def p28_ent_395 : DagTree :=
  DagTree.entry 485354209304 578748968967 1133913440352 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485354209432, opp0 := 578748969031, next0 := 1133913440544, footprint := 66, threats := ⟨206158430400, 0, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 485354209432, opp0 := 578748969031, next0 := 1133913440544, footprint := 61, threats := ⟨3272355843, 8255455, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p28_ent_396 : DagTree :=
  DagTree.entry 492987232392 571619147847 1134416642320 [(1, .toExpr 0 (C4Expr.staticThreat (.safePairs 65)))]

private noncomputable def p28_sub_397 : DagTree := DagTree.split p28_ent_395 1619267649656 p28_ent_396

private noncomputable def p28_ent_398 : DagTree :=
  DagTree.entry 549757649165 481038434498 1100606345744 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p28_ent_399 : DagTree :=
  DagTree.entry 549757649179 481038435012 1100606346272 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_400 : DagTree :=
  DagTree.entry 549757649181 481038435010 1100606346272 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_401 : DagTree := DagTree.split p28_ent_399 1650363995451 p28_ent_400

private noncomputable def p28_sub_402 : DagTree := DagTree.split p28_ent_398 1650363994909 p28_sub_401

private noncomputable def p28_sub_403 : DagTree := DagTree.split p28_sub_397 1627403874712 p28_sub_402

private noncomputable def p28_sub_404 : DagTree := DagTree.split p28_sub_394 1619233007320 p28_sub_403

noncomputable def p28_chunk_405 : DagTree := p28_sub_404

noncomputable def p28_node_406 : DagTree := DagTree.split p28_chunk_387 1619225482104 p28_chunk_405

private noncomputable def p28_ent_407 : DagTree :=
  DagTree.entry 549757649677 481038434514 1100606346272 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_408 : DagTree :=
  DagTree.entry 549757649685 481038434506 1100606346272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_409 : DagTree := DagTree.split p28_ent_407 1650363995949 p28_ent_408

private noncomputable def p28_ent_410 : DagTree :=
  DagTree.entry 549757649686 481038434505 1100606346272 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_411 : DagTree :=
  DagTree.entry 549757648919 481038438472 1100606349472 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426135, opp0 := 482112180296, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629760, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774426135, opp0 := 482112180296, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625695, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_sub_412 : DagTree := DagTree.split p28_ent_410 1650363995958 p28_ent_411

private noncomputable def p28_sub_413 : DagTree := DagTree.split p28_sub_409 1650363995957 p28_sub_412

private noncomputable def p28_ent_414 : DagTree :=
  DagTree.entry 549757648925 481038438466 1100606349472 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426141, opp0 := 482112180290, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629762, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774426141, opp0 := 482112180290, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625693, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_415 : DagTree :=
  DagTree.entry 549757648982 481038438409 1100606349472 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426198, opp0 := 482112180233, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629760, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774426198, opp0 := 482112180233, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625695, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_sub_416 : DagTree := DagTree.split p28_ent_414 1650363998397 p28_ent_415

private noncomputable def p28_ent_417 : DagTree :=
  DagTree.entry 549757648986 481038438405 1100606349472 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426202, opp0 := 482112180229, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629760, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774426202, opp0 := 482112180229, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625695, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_418 : DagTree :=
  DagTree.entry 549757649175 481038438600 1100606349856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426391, opp0 := 481042632904, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774426391, opp0 := 481042632904, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 481055215816, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 481055215816, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 482112180424, next0 := 1101684285984, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 482112180424, next0 := 1101684285984, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 1580550066376, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761843479, opp0 := 1580550066376, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_419 : DagTree :=
  DagTree.entry 549757649181 481038438594 1100606349856 []

private noncomputable def p28_sub_420 : DagTree := DagTree.split p28_ent_418 1650363999031 p28_ent_419

private noncomputable def p28_sub_421 : DagTree := DagTree.split p28_ent_417 1650363998458 p28_sub_420

private noncomputable def p28_sub_422 : DagTree := DagTree.split p28_sub_416 1650363998454 p28_sub_421

private noncomputable def p28_sub_423 : DagTree := DagTree.split p28_sub_413 1650363998391 p28_sub_422

noncomputable def p28_chunk_424 : DagTree := p28_sub_423

private noncomputable def p28_ent_425 : DagTree :=
  DagTree.entry 549757649238 481038438537 1100606349856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426454, opp0 := 481042632841, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774426454, opp0 := 481042632841, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 481055215753, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 481055215753, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 482112180361, next0 := 1101684285984, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 482112180361, next0 := 1101684285984, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 1580550066313, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 1580550066313, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_426 : DagTree :=
  DagTree.entry 549757649242 481038438533 1100606349856 [(2, .toTable 2)]

private noncomputable def p28_sub_427 : DagTree := DagTree.split p28_ent_425 1650363999094 p28_ent_426

private noncomputable def p28_ent_428 : DagTree :=
  DagTree.entry 549757650199 481038439112 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427415, opp0 := 481042633416, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427415, opp0 := 481042633416, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 481055216328, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 481055216328, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 482112180936, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 482112180936, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 1580550066888, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761844503, opp0 := 1580550066888, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_429 : DagTree :=
  DagTree.entry 549757650262 481038439049 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427478, opp0 := 481042633353, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427478, opp0 := 481042633353, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 481055216265, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 481055216265, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 482112180873, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 482112180873, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 1580550066825, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 1580550066825, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_430 : DagTree := DagTree.split p28_ent_428 1650364001591 p28_ent_429

private noncomputable def p28_sub_431 : DagTree := DagTree.split p28_sub_427 1650363999098 p28_sub_430

private noncomputable def p28_ent_432 : DagTree :=
  DagTree.entry 549757650459 481038438852 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427675, opp0 := 481042633156, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427675, opp0 := 481042633156, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 481055216068, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 481055216068, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 482112180676, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 482112180676, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 1580550066628, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761844763, opp0 := 1580550066628, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_433 : DagTree :=
  DagTree.entry 549757650461 481038438850 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427677, opp0 := 481042633154, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427677, opp0 := 481042633154, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 481055216066, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 481055216066, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 482112180674, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 482112180674, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 1580550066626, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761844765, opp0 := 1580550066626, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_434 : DagTree := DagTree.split p28_ent_432 1650364001851 p28_ent_433

private noncomputable def p28_ent_435 : DagTree :=
  DagTree.entry 549757650707 481038438604 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427923, opp0 := 481042632908, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427923, opp0 := 481042632908, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 481055215820, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 481055215820, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 482112180428, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 482112180428, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 1580550066380, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761845011, opp0 := 1580550066380, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_436 : DagTree :=
  DagTree.entry 549757650709 481038438602 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427925, opp0 := 481042632906, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427925, opp0 := 481042632906, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 481055215818, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 481055215818, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 482112180426, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 482112180426, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 1580550066378, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761845013, opp0 := 1580550066378, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_437 : DagTree :=
  DagTree.entry 549757650710 481038438601 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427926, opp0 := 481042632905, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427926, opp0 := 481042632905, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 481055215817, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 481055215817, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 482112180425, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 482112180425, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 1580550066377, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 1580550066377, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_438 : DagTree := DagTree.split p28_ent_436 1650364002101 p28_ent_437

private noncomputable def p28_sub_439 : DagTree := DagTree.split p28_ent_435 1650364002099 p28_sub_438

private noncomputable def p28_sub_440 : DagTree := DagTree.split p28_sub_434 1650364001853 p28_sub_439

private noncomputable def p28_sub_441 : DagTree := DagTree.split p28_sub_431 1650364001654 p28_sub_440

noncomputable def p28_chunk_442 : DagTree := p28_sub_441

noncomputable def p28_node_443 : DagTree := DagTree.split p28_chunk_424 1650363999037 p28_chunk_442

noncomputable def p28_node_444 : DagTree := DagTree.split p28_node_406 1650363995453 p28_node_443

noncomputable def p28_node_445 : DagTree := DagTree.split p28_node_369 1602049810104 p28_node_444

private noncomputable def p28_ent_446 : DagTree :=
  DagTree.entry 549757653014 481038434377 1100606349472 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774430230, opp0 := 482112176201, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629760, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774430230, opp0 := 482112176201, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625695, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_447 : DagTree :=
  DagTree.entry 549757653018 481038434373 1100606349472 [(1, .toTable 1), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774430234, opp0 := 482112176197, next0 := 1101696868512, footprint := 72, threats := ⟨206159216640, 2629760, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774430234, opp0 := 482112176197, next0 := 1101696868512, footprint := 55, threats := ⟨3271569603, 5625695, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_sub_448 : DagTree := DagTree.split p28_ent_446 1650364002486 p28_ent_447

private noncomputable def p28_ent_449 : DagTree :=
  DagTree.entry 549757653270 481038434505 1100606349856 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774430486, opp0 := 481042628809, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774430486, opp0 := 481042628809, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 481055211721, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 481055211721, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 482112176329, next0 := 1101684285984, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 482112176329, next0 := 1101684285984, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 1580550062281, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761847574, opp0 := 1580550062281, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_450 : DagTree :=
  DagTree.entry 549757653274 481038434501 1100606349856 [(2, .toTable 2)]

private noncomputable def p28_sub_451 : DagTree := DagTree.split p28_ent_449 1650364003126 p28_ent_450

private noncomputable def p28_sub_452 : DagTree := DagTree.split p28_sub_448 1650364002490 p28_sub_451

private noncomputable def p28_ent_453 : DagTree :=
  DagTree.entry 549757653275 481038436036 1100606351392 [(2, .toTable 2)]

private noncomputable def p28_ent_454 : DagTree :=
  DagTree.entry 549757653277 481038436034 1100606351392 []

private noncomputable def p28_sub_455 : DagTree := DagTree.split p28_ent_453 1650364004667 p28_ent_454

private noncomputable def p28_ent_456 : DagTree :=
  DagTree.entry 549757653773 481038435538 1100606351392 []

private noncomputable def p28_ent_457 : DagTree :=
  DagTree.entry 549757653781 481038435530 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774430997, opp0 := 481042629834, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774430997, opp0 := 481042629834, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 481055212746, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 481055212746, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 482112177354, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 482112177354, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 1580550063306, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761848085, opp0 := 1580550063306, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_458 : DagTree := DagTree.split p28_ent_456 1650364005165 p28_ent_457

private noncomputable def p28_sub_459 : DagTree := DagTree.split p28_sub_455 1650364004669 p28_sub_458

private noncomputable def p28_sub_460 : DagTree := DagTree.split p28_sub_452 1650364003130 p28_sub_459

noncomputable def p28_chunk_461 : DagTree := p28_sub_460

private noncomputable def p28_ent_462 : DagTree :=
  DagTree.entry 549757653782 481038435529 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774430998, opp0 := 481042629833, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774430998, opp0 := 481042629833, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 481055212745, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 481055212745, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 482112177353, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 482112177353, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 1580550063305, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761848086, opp0 := 1580550063305, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_463 : DagTree :=
  DagTree.entry 549757654293 481038435018 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774431509, opp0 := 481042629322, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774431509, opp0 := 481042629322, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 481055212234, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 481055212234, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 482112176842, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 482112176842, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 1580550062794, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761848597, opp0 := 1580550062794, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_464 : DagTree := DagTree.split p28_ent_462 1650364005174 p28_ent_463

private noncomputable def p28_ent_465 : DagTree :=
  DagTree.entry 549757654294 481038435017 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774431510, opp0 := 481042629321, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774431510, opp0 := 481042629321, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 481055212233, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 481055212233, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 482112176841, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 482112176841, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 1580550062793, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761848598, opp0 := 1580550062793, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_466 : DagTree :=
  DagTree.entry 549757654554 481038434757 1100606351392 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774431770, opp0 := 481042629061, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774431770, opp0 := 481042629061, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 481055211973, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 481055211973, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 482112176581, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 482112176581, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 1580550062533, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761848858, opp0 := 1580550062533, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_467 : DagTree := DagTree.split p28_ent_465 1650364005686 p28_ent_466

private noncomputable def p28_sub_468 : DagTree := DagTree.split p28_sub_464 1650364005685 p28_sub_467

private noncomputable def p28_ent_469 : DagTree :=
  DagTree.entry 549757649047 481038446664 1100606357792 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_470 : DagTree :=
  DagTree.entry 549757649053 481038446658 1100606357792 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_471 : DagTree := DagTree.split p28_ent_469 1650364006839 p28_ent_470

private noncomputable def p28_ent_472 : DagTree :=
  DagTree.entry 549757665303 481038446664 1100606374048 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269293079, opp0 := 481042640968, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269293079, opp0 := 481042640968, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442519, opp0 := 482112188488, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442519, opp0 := 482112188488, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761859607, opp0 := 1580550074440, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761859607, opp0 := 1580550074440, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_473 : DagTree :=
  DagTree.entry 549757665307 481038446660 1100606374048 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442523, opp0 := 482112188484, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442523, opp0 := 482112188484, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_474 : DagTree :=
  DagTree.entry 549757665309 481038446658 1100606374048 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269293085, opp0 := 481042640962, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269293085, opp0 := 481042640962, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442525, opp0 := 482112188482, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442525, opp0 := 482112188482, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761859613, opp0 := 1580550074434, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761859613, opp0 := 1580550074434, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_475 : DagTree := DagTree.split p28_ent_473 1650364039355 p28_ent_474

private noncomputable def p28_sub_476 : DagTree := DagTree.split p28_ent_472 1650364039351 p28_sub_475

private noncomputable def p28_sub_477 : DagTree := DagTree.split p28_sub_471 1650364006845 p28_sub_476

private noncomputable def p28_sub_478 : DagTree := DagTree.split p28_sub_468 1650364005946 p28_sub_477

noncomputable def p28_chunk_479 : DagTree := p28_sub_478

noncomputable def p28_node_480 : DagTree := DagTree.split p28_chunk_461 1650364005173 p28_chunk_479

private noncomputable def p28_ent_481 : DagTree :=
  DagTree.entry 549757665366 481038446601 1100606374048 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269293142, opp0 := 481042640905, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269293142, opp0 := 481042640905, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442582, opp0 := 482112188425, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442582, opp0 := 482112188425, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761859670, opp0 := 1580550074377, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761859670, opp0 := 1580550074377, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_482 : DagTree :=
  DagTree.entry 549757665370 481038446597 1100606374048 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442586, opp0 := 482112188421, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442586, opp0 := 482112188421, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_sub_483 : DagTree := DagTree.split p28_ent_481 1650364039414 p28_ent_482

private noncomputable def p28_ent_484 : DagTree :=
  DagTree.entry 549757665431 481038446920 1100606374432 [(1, .toTable 2)]

private noncomputable def p28_ent_485 : DagTree :=
  DagTree.entry 549757665437 481038446914 1100606374432 [(1, .toTable 2)]

private noncomputable def p28_sub_486 : DagTree := DagTree.split p28_ent_484 1650364039863 p28_ent_485

private noncomputable def p28_sub_487 : DagTree := DagTree.split p28_sub_483 1650364039418 p28_sub_486

private noncomputable def p28_ent_488 : DagTree :=
  DagTree.entry 549757665563 481038446788 1100606374432 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_489 : DagTree :=
  DagTree.entry 549757665626 481038446725 1100606374432 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_490 : DagTree := DagTree.split p28_ent_488 1650364039995 p28_ent_489

private noncomputable def p28_ent_491 : DagTree :=
  DagTree.entry 549757669398 481038442569 1100606374048 [(2, .toTable 1), (3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269297174, opp0 := 481042636873, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269297174, opp0 := 481042636873, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446614, opp0 := 482112184393, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774446614, opp0 := 482112184393, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863702, opp0 := 1580550070345, next0 := 2200122196128, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863702, opp0 := 1580550070345, next0 := 2200122196128, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_492 : DagTree :=
  DagTree.entry 549757669402 481038442565 1100606374048 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446618, opp0 := 482112184389, next0 := 1101696893088, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774446618, opp0 := 482112184389, next0 := 1101696893088, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_493 : DagTree :=
  DagTree.entry 549757669387 481038442692 1100606374160 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 4), (3, .toTable 0), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 52))), (6, .toTable 0)]

private noncomputable def p28_sub_494 : DagTree := DagTree.split p28_ent_492 1650364043450 p28_ent_493

private noncomputable def p28_sub_495 : DagTree := DagTree.split p28_ent_491 1650364043446 p28_sub_494

private noncomputable def p28_sub_496 : DagTree := DagTree.split p28_sub_490 1650364040058 p28_sub_495

private noncomputable def p28_sub_497 : DagTree := DagTree.split p28_sub_487 1650364039869 p28_sub_496

noncomputable def p28_chunk_498 : DagTree := p28_sub_497

private noncomputable def p28_ent_499 : DagTree :=
  DagTree.entry 549757669643 481038442708 1100606374432 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446859, opp0 := 481042637012, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774446859, opp0 := 481042637012, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863947, opp0 := 482112184532, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761863947, opp0 := 482112184532, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863947, opp0 := 1580550070484, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 33280, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863947, opp0 := 1580550070484, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_500 : DagTree :=
  DagTree.entry 549757669658 481038442693 1100606374432 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_501 : DagTree := DagTree.split p28_ent_499 1650364044075 p28_ent_500

private noncomputable def p28_ent_502 : DagTree :=
  DagTree.entry 549757669770 481038442581 1100606374432 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446986, opp0 := 481042636885, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774446986, opp0 := 481042636885, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761864074, opp0 := 482112184405, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761864074, opp0 := 482112184405, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761864074, opp0 := 1580550070357, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 33280, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761864074, opp0 := 1580550070357, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_503 : DagTree :=
  DagTree.entry 549757669899 481038442948 1100606374928 []

private noncomputable def p28_sub_504 : DagTree := DagTree.split p28_ent_502 1650364044202 p28_ent_503

private noncomputable def p28_sub_505 : DagTree := DagTree.split p28_sub_501 1650364044090 p28_sub_504

private noncomputable def p28_ent_506 : DagTree :=
  DagTree.entry 549757669659 481038444228 1100606375968 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446875, opp0 := 481042638532, next0 := 1100627347488, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774446875, opp0 := 481042638532, next0 := 1100627347488, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863963, opp0 := 482112186052, next0 := 1101684312096, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761863963, opp0 := 482112186052, next0 := 1101684312096, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863963, opp0 := 1580550072004, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 33280, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863963, opp0 := 1580550072004, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_507 : DagTree :=
  DagTree.entry 549757665307 481038479364 1100606406752 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_508 : DagTree := DagTree.split p28_ent_506 1650364045627 p28_ent_507

private noncomputable def p28_ent_509 : DagTree :=
  DagTree.entry 549757665309 481038479362 1100606406752 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_ent_510 : DagTree :=
  DagTree.entry 549757665431 481038479432 1100606406944 []

private noncomputable def p28_ent_511 : DagTree :=
  DagTree.entry 549757665435 481038479428 1100606406944 [(2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_512 : DagTree := DagTree.split p28_ent_510 1650364072375 p28_ent_511

private noncomputable def p28_sub_513 : DagTree := DagTree.split p28_ent_509 1650364072061 p28_sub_512

private noncomputable def p28_sub_514 : DagTree := DagTree.split p28_sub_508 1650364072059 p28_sub_513

private noncomputable def p28_sub_515 : DagTree := DagTree.split p28_sub_505 1650364044827 p28_sub_514

noncomputable def p28_chunk_516 : DagTree := p28_sub_515

noncomputable def p28_node_517 : DagTree := DagTree.split p28_chunk_498 1650364043547 p28_chunk_516

noncomputable def p28_node_518 : DagTree := DagTree.split p28_node_480 1650364039357 p28_node_517

private noncomputable def p28_ent_519 : DagTree :=
  DagTree.entry 549757665437 481038479426 1100606406944 []

private noncomputable def p28_ent_520 : DagTree :=
  DagTree.entry 549757665483 481038479380 1100606406944 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_521 : DagTree := DagTree.split p28_ent_519 1650364072381 p28_ent_520

private noncomputable def p28_ent_522 : DagTree :=
  DagTree.entry 549757665494 481038479369 1100606406944 []

private noncomputable def p28_ent_523 : DagTree :=
  DagTree.entry 549757665498 481038479365 1100606406944 [(2, .toTable 1), (3, .toTable 1), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_524 : DagTree := DagTree.split p28_ent_522 1650364072438 p28_ent_523

private noncomputable def p28_sub_525 : DagTree := DagTree.split p28_sub_521 1650364072427 p28_sub_524

private noncomputable def p28_ent_526 : DagTree :=
  DagTree.entry 549757665995 481038479636 1100606407712 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_527 : DagTree :=
  DagTree.entry 549757669389 481038475330 1100606406800 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 50))), (6, .toTable 0)]

private noncomputable def p28_sub_528 : DagTree := DagTree.split p28_ent_526 1650364073707 p28_ent_527

private noncomputable def p28_ent_529 : DagTree :=
  DagTree.entry 549757669517 481038475346 1100606406944 [(1, .toTable 3)]

private noncomputable def p28_ent_530 : DagTree :=
  DagTree.entry 549757669526 481038475337 1100606406944 []

private noncomputable def p28_ent_531 : DagTree :=
  DagTree.entry 549757669530 481038475333 1100606406944 [(2, .toTable 4), (3, .toTable 4), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 4)]

private noncomputable def p28_sub_532 : DagTree := DagTree.split p28_ent_530 1650364076470 p28_ent_531

private noncomputable def p28_sub_533 : DagTree := DagTree.split p28_ent_529 1650364076461 p28_sub_532

private noncomputable def p28_sub_534 : DagTree := DagTree.split p28_sub_528 1650364076189 p28_sub_533

private noncomputable def p28_sub_535 : DagTree := DagTree.split p28_sub_525 1650364072442 p28_sub_534

noncomputable def p28_chunk_536 : DagTree := p28_sub_535

private noncomputable def p28_ent_537 : DagTree :=
  DagTree.entry 549757681815 481038463048 1100606406944 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_538 : DagTree :=
  DagTree.entry 549757681819 481038463044 1100606406944 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_539 : DagTree := DagTree.split p28_ent_537 1650364088759 p28_ent_538

private noncomputable def p28_ent_540 : DagTree :=
  DagTree.entry 549757681821 481038463042 1100606406944 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_541 : DagTree :=
  DagTree.entry 549757682327 481038463304 1100606407712 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_542 : DagTree := DagTree.split p28_ent_540 1650364088765 p28_ent_541

private noncomputable def p28_sub_543 : DagTree := DagTree.split p28_sub_539 1650364088763 p28_sub_542

private noncomputable def p28_ent_544 : DagTree :=
  DagTree.entry 549757682331 481038463300 1100606407712 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_545 : DagTree :=
  DagTree.entry 549757682333 481038463298 1100606407712 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_546 : DagTree := DagTree.split p28_ent_544 1650364090043 p28_ent_545

private noncomputable def p28_ent_547 : DagTree :=
  DagTree.entry 549757698202 481038446661 1100606406944 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p28_ent_548 : DagTree :=
  DagTree.entry 549757698199 481038447432 1100606407712 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_549 : DagTree :=
  DagTree.entry 549757698205 481038447426 1100606407712 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_550 : DagTree := DagTree.split p28_ent_548 1650364105911 p28_ent_549

private noncomputable def p28_sub_551 : DagTree := DagTree.split p28_ent_547 1650364105146 p28_sub_550

private noncomputable def p28_sub_552 : DagTree := DagTree.split p28_sub_546 1650364090045 p28_sub_551

private noncomputable def p28_sub_553 : DagTree := DagTree.split p28_sub_543 1650364090039 p28_sub_552

noncomputable def p28_chunk_554 : DagTree := p28_sub_553

noncomputable def p28_node_555 : DagTree := DagTree.split p28_chunk_536 1650364076474 p28_chunk_554

private noncomputable def p28_ent_556 : DagTree :=
  DagTree.entry 549757665371 481038544900 1100606472352 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 482112286724, next0 := 1101696991392, footprint := 72, threats := ⟨206159216640, 532608, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 482112286724, next0 := 1101696991392, footprint := 55, threats := ⟨3271569603, 7722847, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_557 : DagTree :=
  DagTree.entry 549757665373 481038544898 1100606472352 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269293149, opp0 := 481042739202, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269293149, opp0 := 481042739202, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 482112286722, next0 := 1101696991392, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 482112286722, next0 := 1101696991392, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761859677, opp0 := 1580550172674, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761859677, opp0 := 1580550172674, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_558 : DagTree := DagTree.split p28_ent_556 1650364137723 p28_ent_557

private noncomputable def p28_ent_559 : DagTree :=
  DagTree.entry 549757665627 481038545028 1100606472736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_560 : DagTree :=
  DagTree.entry 549757665691 481038544964 1100606472736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_561 : DagTree := DagTree.split p28_ent_559 1650364138363 p28_ent_560

private noncomputable def p28_sub_562 : DagTree := DagTree.split p28_sub_558 1650364137725 p28_sub_561

private noncomputable def p28_ent_563 : DagTree :=
  DagTree.entry 549757665739 481038544916 1100606472736 [(1, .toTable 1)]

private noncomputable def p28_ent_564 : DagTree :=
  DagTree.entry 549757665754 481038544901 1100606472736 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_565 : DagTree := DagTree.split p28_ent_563 1650364138475 p28_ent_564

private noncomputable def p28_ent_566 : DagTree :=
  DagTree.entry 549757666763 481038545428 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774443979, opp0 := 481042739732, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774443979, opp0 := 481042739732, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 481055322644, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 481055322644, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 482112287252, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 482112287252, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 1580550173204, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761861067, opp0 := 1580550173204, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_567 : DagTree :=
  DagTree.entry 549757669399 481038540872 1100606472352 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269297175, opp0 := 481042735176, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269297175, opp0 := 481042735176, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446615, opp0 := 482112282696, next0 := 1101696991392, footprint := 72, threats := ⟨206159216640, 532608, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774446615, opp0 := 482112282696, next0 := 1101696991392, footprint := 55, threats := ⟨3271569603, 7722847, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863703, opp0 := 1580550168648, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863703, opp0 := 1580550168648, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_568 : DagTree :=
  DagTree.entry 549757669405 481038540866 1100606472352 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269297181, opp0 := 481042735170, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269297181, opp0 := 481042735170, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 482112282690, next0 := 1101696991392, footprint := 72, threats := ⟨206159216640, 532610, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 482112282690, next0 := 1101696991392, footprint := 55, threats := ⟨3271569603, 7722845, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761863709, opp0 := 1580550168642, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761863709, opp0 := 1580550168642, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_569 : DagTree := DagTree.split p28_ent_567 1650364141751 p28_ent_568

private noncomputable def p28_sub_570 : DagTree := DagTree.split p28_ent_566 1650364141035 p28_sub_569

private noncomputable def p28_sub_571 : DagTree := DagTree.split p28_sub_565 1650364138490 p28_sub_570

private noncomputable def p28_sub_572 : DagTree := DagTree.split p28_sub_562 1650364138427 p28_sub_571

noncomputable def p28_chunk_573 : DagTree := p28_sub_572

private noncomputable def p28_ent_574 : DagTree :=
  DagTree.entry 549757682071 481038528584 1100606472736 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459287, opp0 := 481042722888, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459287, opp0 := 481042722888, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_575 : DagTree :=
  DagTree.entry 549757682075 481038528580 1100606472736 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459291, opp0 := 481042722884, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459291, opp0 := 481042722884, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_576 : DagTree := DagTree.split p28_ent_574 1650364154807 p28_ent_575

private noncomputable def p28_ent_577 : DagTree :=
  DagTree.entry 549757682077 481038528578 1100606472736 [(1, .toTable 1), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459293, opp0 := 481042722882, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459293, opp0 := 481042722882, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 481055305794, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 481055305794, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 482112270402, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 482112270402, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 1580550156354, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761876381, opp0 := 1580550156354, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_578 : DagTree :=
  DagTree.entry 549757683101 481038529090 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460317, opp0 := 481042723394, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460317, opp0 := 481042723394, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 482112270914, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 482112270914, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 1580550156866, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877405, opp0 := 1580550156866, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_579 : DagTree := DagTree.split p28_ent_577 1650364154813 p28_ent_578

private noncomputable def p28_sub_580 : DagTree := DagTree.split p28_sub_576 1650364154811 p28_sub_579

private noncomputable def p28_ent_581 : DagTree :=
  DagTree.entry 549757683351 481038528840 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460567, opp0 := 481042723144, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460567, opp0 := 481042723144, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 482112270664, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 482112270664, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 1580550156616, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877655, opp0 := 1580550156616, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_582 : DagTree :=
  DagTree.entry 549757683355 481038528836 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460571, opp0 := 481042723140, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460571, opp0 := 481042723140, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 482112270660, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 482112270660, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 1580550156612, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877659, opp0 := 1580550156612, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_583 : DagTree := DagTree.split p28_ent_581 1650364157623 p28_ent_582

private noncomputable def p28_ent_584 : DagTree :=
  DagTree.entry 549757683357 481038528834 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460573, opp0 := 481042723138, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460573, opp0 := 481042723138, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 482112270658, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 482112270658, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 1580550156610, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877661, opp0 := 1580550156610, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_585 : DagTree :=
  DagTree.entry 549757683485 481038528706 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460701, opp0 := 481042723010, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460701, opp0 := 481042723010, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877789, opp0 := 482112270530, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761877789, opp0 := 482112270530, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761877789, opp0 := 1580550156482, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761877789, opp0 := 1580550156482, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_586 : DagTree :=
  DagTree.entry 549757699223 481038512968 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774476439, opp0 := 481042707272, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774476439, opp0 := 481042707272, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 482112254792, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 482112254792, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 1580550140744, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761893527, opp0 := 1580550140744, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_587 : DagTree := DagTree.split p28_ent_585 1650364157757 p28_ent_586

private noncomputable def p28_sub_588 : DagTree := DagTree.split p28_ent_584 1650364157629 p28_sub_587

private noncomputable def p28_sub_589 : DagTree := DagTree.split p28_sub_583 1650364157627 p28_sub_588

private noncomputable def p28_sub_590 : DagTree := DagTree.split p28_sub_580 1650364157373 p28_sub_589

noncomputable def p28_chunk_591 : DagTree := p28_sub_590

noncomputable def p28_node_592 : DagTree := DagTree.split p28_chunk_573 1650364141757 p28_chunk_591

noncomputable def p28_node_593 : DagTree := DagTree.split p28_node_555 1650364105917 p28_node_592

noncomputable def p28_node_594 : DagTree := DagTree.split p28_node_518 1650364072379 p28_node_593

noncomputable def p28_node_595 : DagTree := DagTree.split p28_node_445 1650364002102 p28_node_594

noncomputable def p28_node_596 : DagTree := DagTree.split p28_node_296 1532719571064 p28_node_595

private noncomputable def p28_ent_597 : DagTree :=
  DagTree.entry 549757699229 481038512962 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774476445, opp0 := 481042707266, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774476445, opp0 := 481042707266, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 482112254786, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 482112254786, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 1580550140738, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761893533, opp0 := 1580550140738, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_598 : DagTree :=
  DagTree.entry 549757730893 481038479378 1100606472352 [(3, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269358669, opp0 := 481042673682, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269358669, opp0 := 481042673682, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774508109, opp0 := 482112221202, next0 := 1101696991392, footprint := 72, threats := ⟨206159216640, 532610, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774508109, opp0 := 482112221202, next0 := 1101696991392, footprint := 55, threats := ⟨3271569603, 7722845, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761925197, opp0 := 1580550107154, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 32768, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761925197, opp0 := 1580550107154, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8222687, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_599 : DagTree := DagTree.split p28_ent_597 1650364173501 p28_ent_598

private noncomputable def p28_ent_600 : DagTree :=
  DagTree.entry 549757747863 481038464328 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774525079, opp0 := 481042658632, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774525079, opp0 := 481042658632, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 481055241544, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 481055241544, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 482112206152, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 482112206152, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 1580550092104, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761942167, opp0 := 1580550092104, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_601 : DagTree :=
  DagTree.entry 549757747867 481038464324 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774525083, opp0 := 481042658628, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774525083, opp0 := 481042658628, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 481055241540, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 481055241540, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 482112206148, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 482112206148, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 1580550092100, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761942171, opp0 := 1580550092100, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_602 : DagTree := DagTree.split p28_ent_600 1650364222135 p28_ent_601

private noncomputable def p28_sub_603 : DagTree := DagTree.split p28_sub_599 1650364203245 p28_sub_602

private noncomputable def p28_ent_604 : DagTree :=
  DagTree.entry 549757747869 481038464322 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774525085, opp0 := 481042658626, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774525085, opp0 := 481042658626, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 481055241538, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 481055241538, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 482112206146, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 482112206146, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 1580550092098, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761942173, opp0 := 1580550092098, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_605 : DagTree :=
  DagTree.entry 549757748621 481038463570 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774525837, opp0 := 481042657874, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774525837, opp0 := 481042657874, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942925, opp0 := 482112205394, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761942925, opp0 := 482112205394, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761942925, opp0 := 1580550091346, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761942925, opp0 := 1580550091346, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_606 : DagTree := DagTree.split p28_ent_604 1650364222141 p28_ent_605

private noncomputable def p28_ent_607 : DagTree :=
  DagTree.entry 549757748875 481038463316 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774526091, opp0 := 481042657620, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774526091, opp0 := 481042657620, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761943179, opp0 := 482112205140, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761943179, opp0 := 482112205140, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761943179, opp0 := 1580550091092, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761943179, opp0 := 1580550091092, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_608 : DagTree :=
  DagTree.entry 549757748877 481038463314 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774526093, opp0 := 481042657618, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774526093, opp0 := 481042657618, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761943181, opp0 := 482112205138, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761943181, opp0 := 482112205138, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761943181, opp0 := 1580550091090, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761943181, opp0 := 1580550091090, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_609 : DagTree := DagTree.split p28_ent_607 1650364223147 p28_ent_608

private noncomputable def p28_sub_610 : DagTree := DagTree.split p28_sub_606 1650364222893 p28_sub_609

private noncomputable def p28_sub_611 : DagTree := DagTree.split p28_sub_603 1650364222139 p28_sub_610

noncomputable def p28_chunk_612 : DagTree := p28_sub_611

private noncomputable def p28_ent_613 : DagTree :=
  DagTree.entry 549757755927 481038456264 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774533143, opp0 := 481042650568, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774533143, opp0 := 481042650568, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 481055233480, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 481055233480, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 482112198088, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 482112198088, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 1580550084040, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761950231, opp0 := 1580550084040, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_614 : DagTree :=
  DagTree.entry 549757755931 481038456260 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774533147, opp0 := 481042650564, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774533147, opp0 := 481042650564, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 481055233476, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 481055233476, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 482112198084, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 482112198084, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 1580550084036, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761950235, opp0 := 1580550084036, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_615 : DagTree := DagTree.split p28_ent_613 1650364230199 p28_ent_614

private noncomputable def p28_ent_616 : DagTree :=
  DagTree.entry 549757755933 481038456258 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774533149, opp0 := 481042650562, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774533149, opp0 := 481042650562, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 481055233474, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 481055233474, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 482112198082, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 482112198082, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 1580550084034, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761950237, opp0 := 1580550084034, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_617 : DagTree :=
  DagTree.entry 549757756181 481038456010 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774533397, opp0 := 481042650314, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774533397, opp0 := 481042650314, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 481055233226, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 481055233226, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 482112197834, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 482112197834, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 1580550083786, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761950485, opp0 := 1580550083786, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_618 : DagTree := DagTree.split p28_ent_616 1650364230205 p28_ent_617

private noncomputable def p28_sub_619 : DagTree := DagTree.split p28_sub_615 1650364230203 p28_sub_618

private noncomputable def p28_ent_620 : DagTree :=
  DagTree.entry 549757756939 481038455252 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774534155, opp0 := 481042649556, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774534155, opp0 := 481042649556, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761951243, opp0 := 482112197076, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761951243, opp0 := 482112197076, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761951243, opp0 := 1580550083028, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761951243, opp0 := 1580550083028, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_621 : DagTree :=
  DagTree.entry 549757759765 481038452426 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774536981, opp0 := 481042646730, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774536981, opp0 := 481042646730, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 481055229642, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 481055229642, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 482112194250, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 482112194250, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 1580550080202, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761954069, opp0 := 1580550080202, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_622 : DagTree := DagTree.split p28_ent_620 1650364231211 p28_ent_621

private noncomputable def p28_ent_623 : DagTree :=
  DagTree.entry 549757763735 481038448456 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774540951, opp0 := 481042642760, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774540951, opp0 := 481042642760, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 481055225672, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 481055225672, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 482112190280, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 482112190280, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 1580550076232, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761958039, opp0 := 1580550076232, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_624 : DagTree :=
  DagTree.entry 549757763741 481038448450 1100606474272 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774540957, opp0 := 481042642754, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774540957, opp0 := 481042642754, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 481055225666, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 481055225666, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 482112190274, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 482112190274, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 1580550076226, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761958045, opp0 := 1580550076226, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_625 : DagTree :=
  DagTree.entry 549757649181 481042628802 1100610540064 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 481059406018, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 481059406018, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 482116370626, next0 := 1101684285984, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 482116370626, next0 := 1101684285984, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580554256578, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757653277, opp0 := 1580554256578, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_626 : DagTree := DagTree.split p28_ent_624 1650364238013 p28_ent_625

private noncomputable def p28_sub_627 : DagTree := DagTree.split p28_ent_623 1650364238007 p28_sub_626

private noncomputable def p28_sub_628 : DagTree := DagTree.split p28_sub_622 1650364234037 p28_sub_627

private noncomputable def p28_sub_629 : DagTree := DagTree.split p28_sub_619 1650364230453 p28_sub_628

noncomputable def p28_chunk_630 : DagTree := p28_sub_629

noncomputable def p28_node_631 : DagTree := DagTree.split p28_chunk_612 1650364223149 p28_chunk_630

private noncomputable def p28_ent_632 : DagTree :=
  DagTree.entry 549757650203 481042629316 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654299, opp0 := 481059406532, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654299, opp0 := 481059406532, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831392027, opp0 := 1580554257092, next0 := 2201195911200, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 550831392027, opp0 := 1580554257092, next0 := 2201195911200, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_633 : DagTree :=
  DagTree.entry 549757650205 481042629314 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 481059406530, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 481059406530, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 482116371138, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 482116371138, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580554257090, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654301, opp0 := 1580554257090, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_634 : DagTree := DagTree.split p28_ent_632 1650368191803 p28_ent_633

private noncomputable def p28_ent_635 : DagTree :=
  DagTree.entry 549757650701 481042628818 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 481059406034, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 481059406034, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 482116370642, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 482116370642, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580554256594, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654797, opp0 := 1580554256594, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_636 : DagTree :=
  DagTree.entry 549757650702 481042628817 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 481059406033, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 481059406033, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 482116370641, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 482116370641, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 1580554256593, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 1580554256593, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_637 : DagTree := DagTree.split p28_ent_635 1650368192301 p28_ent_636

private noncomputable def p28_sub_638 : DagTree := DagTree.split p28_sub_634 1650368191805 p28_sub_637

private noncomputable def p28_ent_639 : DagTree :=
  DagTree.entry 549757650709 481042628810 1100610541600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427925, opp0 := 481042632906, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427925, opp0 := 481042632906, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 481059406026, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 481059406026, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 482116370634, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 482116370634, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580554256586, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654805, opp0 := 1580554256586, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_640 : DagTree :=
  DagTree.entry 549757650710 481042628809 1100610541600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774427926, opp0 := 481042632905, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774427926, opp0 := 481042632905, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 481059406025, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 481059406025, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 482116370633, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 482116370633, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580554256585, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580554256585, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_641 : DagTree := DagTree.split p28_ent_639 1650368192309 p28_ent_640

private noncomputable def p28_ent_642 : DagTree :=
  DagTree.entry 549757650714 481042628805 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 481059406021, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 481059406021, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 482116370629, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 482116370629, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 1580554256581, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 1580554256581, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_643 : DagTree :=
  DagTree.entry 549757649047 481042632776 1100610543904 [(2, .toTable 1)]

private noncomputable def p28_ent_644 : DagTree :=
  DagTree.entry 549757649053 481042632770 1100610543904 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 481059409986, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 481059409986, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 482116374594, next0 := 1101684285984, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 482116374594, next0 := 1101684285984, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580554260546, next0 := 2200122171936, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757649309, opp0 := 1580554260546, next0 := 2200122171936, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_645 : DagTree := DagTree.split p28_ent_643 1650368192951 p28_ent_644

private noncomputable def p28_sub_646 : DagTree := DagTree.split p28_ent_642 1650368192314 p28_sub_645

private noncomputable def p28_sub_647 : DagTree := DagTree.split p28_sub_641 1650368192310 p28_sub_646

private noncomputable def p28_sub_648 : DagTree := DagTree.split p28_sub_638 1650368192302 p28_sub_647

noncomputable def p28_chunk_649 : DagTree := p28_sub_648

private noncomputable def p28_ent_650 : DagTree :=
  DagTree.entry 549757649110 481042632713 1100610543904 [(2, .toTable 1)]

private noncomputable def p28_ent_651 : DagTree :=
  DagTree.entry 549757649114 481042632709 1100610543904 [(2, .toTable 1)]

private noncomputable def p28_sub_652 : DagTree := DagTree.split p28_ent_650 1650368193014 p28_ent_651

private noncomputable def p28_ent_653 : DagTree :=
  DagTree.entry 549757649565 481042633026 1100610544672 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774426781, opp0 := 481042634050, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774426781, opp0 := 481042634050, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 481059410242, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 481059410242, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 482116374850, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 482116374850, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580554260802, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757650589, opp0 := 1580554260802, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_654 : DagTree :=
  DagTree.entry 549757653142 481042628681 1100610543904 [(2, .toTable 1)]

private noncomputable def p28_sub_655 : DagTree := DagTree.split p28_ent_653 1650368194237 p28_ent_654

private noncomputable def p28_sub_656 : DagTree := DagTree.split p28_sub_652 1650368193018 p28_sub_655

private noncomputable def p28_ent_657 : DagTree :=
  DagTree.entry 549757653146 481042628677 1100610543904 [(2, .toTable 2)]

private noncomputable def p28_ent_658 : DagTree :=
  DagTree.entry 549757649303 481042640968 1100610552352 [(2, .toTable 2)]

private noncomputable def p28_sub_659 : DagTree := DagTree.split p28_ent_657 1650368197050 p28_ent_658

private noncomputable def p28_ent_660 : DagTree :=
  DagTree.entry 549757649309 481042640962 1100610552352 [(2, .toTable 2)]

private noncomputable def p28_ent_661 : DagTree :=
  DagTree.entry 549757649366 481042640905 1100610552352 []

private noncomputable def p28_ent_662 : DagTree :=
  DagTree.entry 549757649370 481042640901 1100610552352 [(1, .toTable 2)]

private noncomputable def p28_sub_663 : DagTree := DagTree.split p28_ent_661 1650368201718 p28_ent_662

private noncomputable def p28_sub_664 : DagTree := DagTree.split p28_ent_660 1650368201661 p28_sub_663

private noncomputable def p28_sub_665 : DagTree := DagTree.split p28_sub_659 1650368201655 p28_sub_664

private noncomputable def p28_sub_666 : DagTree := DagTree.split p28_sub_656 1650368197046 p28_sub_665

noncomputable def p28_chunk_667 : DagTree := p28_sub_666

noncomputable def p28_node_668 : DagTree := DagTree.split p28_chunk_649 1650368192957 p28_chunk_667

noncomputable def p28_node_669 : DagTree := DagTree.split p28_node_631 1650368189245 p28_node_668

private noncomputable def p28_ent_670 : DagTree :=
  DagTree.entry 549757653398 481042636873 1100610552352 [(2, .toTable 4)]

private noncomputable def p28_ent_671 : DagTree :=
  DagTree.entry 549757665435 481042640964 1100610568480 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 481059418180, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 481059418180, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 482116382788, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 482116382788, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580554268740, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665691, opp0 := 1580554268740, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_672 : DagTree := DagTree.split p28_ent_670 1650368205750 p28_ent_671

private noncomputable def p28_ent_673 : DagTree :=
  DagTree.entry 549757665498 481042640901 1100610568480 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 481059418117, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 481059418117, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 482116382725, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 482116382725, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580554268677, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665754, opp0 := 1580554268677, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_674 : DagTree :=
  DagTree.entry 549757665754 481042641413 1100610569248 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442970, opp0 := 481042642437, next0 := 1100627347488, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774442970, opp0 := 481042642437, next0 := 1100627347488, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 481059418629, next0 := 1100627347488, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 481059418629, next0 := 1100627347488, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 482116383237, next0 := 1101684312096, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 482116383237, next0 := 1101684312096, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580554269189, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757666778, opp0 := 1580554269189, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_675 : DagTree := DagTree.split p28_ent_673 1650368233978 p28_ent_674

private noncomputable def p28_sub_676 : DagTree := DagTree.split p28_sub_672 1650368233915 p28_sub_675

private noncomputable def p28_ent_677 : DagTree :=
  DagTree.entry 549757669403 481042636996 1100610568480 [(2, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 481059414212, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 481059414212, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 482116378820, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 482116378820, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580554264772, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757669659, opp0 := 1580554264772, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_678 : DagTree :=
  DagTree.entry 549757669530 481042636869 1100610568480 [(2, .toTable 4), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 481059414085, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 481059414085, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 482116378693, next0 := 1101684310560, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 482116378693, next0 := 1101684310560, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580554264645, next0 := 2200122196512, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757669786, opp0 := 1580554264645, next0 := 2200122196512, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_679 : DagTree := DagTree.split p28_ent_677 1650368237883 p28_ent_678

private noncomputable def p28_ent_680 : DagTree :=
  DagTree.entry 549757665371 481042673668 1100610601120 [(1, .toTable 1), (2, .toTable 1), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831407195, opp0 := 481059450884, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550831407195, opp0 := 481059450884, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 482116415492, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774442587, opp0 := 482116415492, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_ent_681 : DagTree :=
  DagTree.entry 549757665373 481042673666 1100610601120 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269293149, opp0 := 481042739202, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269293149, opp0 := 481042739202, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831407197, opp0 := 481059450882, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550831407197, opp0 := 481059450882, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 482116415490, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774442589, opp0 := 482116415490, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757730909, opp0 := 1580554301442, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757730909, opp0 := 1580554301442, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_682 : DagTree :=
  DagTree.entry 549757665627 481042673796 1100610601504 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_683 : DagTree := DagTree.split p28_ent_681 1650368266493 p28_ent_682

private noncomputable def p28_sub_684 : DagTree := DagTree.split p28_ent_680 1650368266491 p28_sub_683

private noncomputable def p28_sub_685 : DagTree := DagTree.split p28_sub_679 1650368238010 p28_sub_684

private noncomputable def p28_sub_686 : DagTree := DagTree.split p28_sub_676 1650368235002 p28_sub_685

noncomputable def p28_chunk_687 : DagTree := p28_sub_686

private noncomputable def p28_ent_688 : DagTree :=
  DagTree.entry 549757665691 481042673732 1100610601504 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_689 : DagTree :=
  DagTree.entry 549757665739 481042673684 1100610601504 [(1, .toTable 1)]

private noncomputable def p28_sub_690 : DagTree := DagTree.split p28_ent_688 1650368267195 p28_ent_689

private noncomputable def p28_ent_691 : DagTree :=
  DagTree.entry 549757665754 481042673669 1100610601504 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_ent_692 : DagTree :=
  DagTree.entry 549757666763 481042674196 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774443979, opp0 := 481042739732, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774443979, opp0 := 481042739732, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 481059451412, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 481059451412, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 482116416020, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 482116416020, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580554301972, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4227584, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757732299, opp0 := 1580554301972, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4027871, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_693 : DagTree := DagTree.split p28_ent_691 1650368267258 p28_ent_692

private noncomputable def p28_sub_694 : DagTree := DagTree.split p28_sub_690 1650368267243 p28_sub_693

private noncomputable def p28_ent_695 : DagTree :=
  DagTree.entry 549757669399 481042669640 1100610601120 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269297175, opp0 := 481042735176, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269297175, opp0 := 481042735176, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831411223, opp0 := 481059446856, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550831411223, opp0 := 481059446856, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446615, opp0 := 482116411464, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774446615, opp0 := 482116411464, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757734935, opp0 := 1580554297416, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757734935, opp0 := 1580554297416, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_696 : DagTree :=
  DagTree.entry 549757669405 481042669634 1100610601120 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649269297181, opp0 := 481042735170, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 98304, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1649269297181, opp0 := 481042735170, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 8157151, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831411229, opp0 := 481059446850, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 550831411229, opp0 := 481059446850, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 482116411458, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774446621, opp0 := 482116411458, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757734941, opp0 := 1580554297410, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4227072, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757734941, opp0 := 1580554297410, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4028383, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_697 : DagTree := DagTree.split p28_ent_695 1650368270519 p28_ent_696

private noncomputable def p28_ent_698 : DagTree :=
  DagTree.entry 549757682071 481042657352 1100610601504 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459287, opp0 := 481042722888, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459287, opp0 := 481042722888, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 481059434568, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 481059434568, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 482116399176, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 482116399176, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 1580554285128, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747607, opp0 := 1580554285128, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_699 : DagTree :=
  DagTree.entry 549757682075 481042657348 1100610601504 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459291, opp0 := 481042722884, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459291, opp0 := 481042722884, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 481059434564, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 481059434564, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 482116399172, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 482116399172, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 1580554285124, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747611, opp0 := 1580554285124, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_700 : DagTree :=
  DagTree.entry 549757682077 481042657346 1100610601504 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774459293, opp0 := 481042722882, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774459293, opp0 := 481042722882, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 481059434562, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 481059434562, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 482116399170, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 482116399170, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580554285122, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757747613, opp0 := 1580554285122, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_701 : DagTree := DagTree.split p28_ent_699 1650368283579 p28_ent_700

private noncomputable def p28_sub_702 : DagTree := DagTree.split p28_ent_698 1650368283575 p28_sub_701

private noncomputable def p28_sub_703 : DagTree := DagTree.split p28_sub_697 1650368270525 p28_sub_702

private noncomputable def p28_sub_704 : DagTree := DagTree.split p28_sub_694 1650368269803 p28_sub_703

noncomputable def p28_chunk_705 : DagTree := p28_sub_704

noncomputable def p28_node_706 : DagTree := DagTree.split p28_chunk_687 1650368267131 p28_chunk_705

private noncomputable def p28_ent_707 : DagTree :=
  DagTree.entry 549757683095 481042657864 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460311, opp0 := 481042723400, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460311, opp0 := 481042723400, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748631, opp0 := 482116399688, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748631, opp0 := 482116399688, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748631, opp0 := 1580554285640, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748631, opp0 := 1580554285640, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_708 : DagTree :=
  DagTree.entry 549757683099 481042657860 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460315, opp0 := 481042723396, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460315, opp0 := 481042723396, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748635, opp0 := 482116399684, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748635, opp0 := 482116399684, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748635, opp0 := 1580554285636, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748635, opp0 := 1580554285636, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_709 : DagTree := DagTree.split p28_ent_707 1650368286135 p28_ent_708

private noncomputable def p28_ent_710 : DagTree :=
  DagTree.entry 549757683101 481042657858 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460317, opp0 := 481042723394, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460317, opp0 := 481042723394, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 482116399682, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 482116399682, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1580554285634, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748637, opp0 := 1580554285634, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_711 : DagTree :=
  DagTree.entry 549757683351 481042657608 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460567, opp0 := 481042723144, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460567, opp0 := 481042723144, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 482116399432, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 482116399432, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1580554285384, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748887, opp0 := 1580554285384, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_712 : DagTree := DagTree.split p28_ent_710 1650368286141 p28_ent_711

private noncomputable def p28_sub_713 : DagTree := DagTree.split p28_sub_709 1650368286139 p28_sub_712

private noncomputable def p28_ent_714 : DagTree :=
  DagTree.entry 549757683355 481042657604 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460571, opp0 := 481042723140, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460571, opp0 := 481042723140, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 482116399428, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 482116399428, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1580554285380, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748891, opp0 := 1580554285380, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_715 : DagTree :=
  DagTree.entry 549757683357 481042657602 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460573, opp0 := 481042723138, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460573, opp0 := 481042723138, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 482116399426, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 482116399426, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1580554285378, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748893, opp0 := 1580554285378, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_716 : DagTree := DagTree.split p28_ent_714 1650368286395 p28_ent_715

private noncomputable def p28_ent_717 : DagTree :=
  DagTree.entry 549757683418 481042657541 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460634, opp0 := 481042723077, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460634, opp0 := 481042723077, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748954, opp0 := 482116399365, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757748954, opp0 := 482116399365, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757748954, opp0 := 1580554285317, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757748954, opp0 := 1580554285317, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_718 : DagTree :=
  DagTree.entry 549757683479 481042657480 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460695, opp0 := 481042723016, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460695, opp0 := 481042723016, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749015, opp0 := 482116399304, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757749015, opp0 := 482116399304, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749015, opp0 := 1580554285256, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757749015, opp0 := 1580554285256, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_719 : DagTree :=
  DagTree.entry 549757683483 481042657476 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460699, opp0 := 481042723012, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460699, opp0 := 481042723012, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749019, opp0 := 482116399300, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757749019, opp0 := 482116399300, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749019, opp0 := 1580554285252, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757749019, opp0 := 1580554285252, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_720 : DagTree := DagTree.split p28_ent_718 1650368286519 p28_ent_719

private noncomputable def p28_sub_721 : DagTree := DagTree.split p28_ent_717 1650368286458 p28_sub_720

private noncomputable def p28_sub_722 : DagTree := DagTree.split p28_sub_716 1650368286397 p28_sub_721

private noncomputable def p28_sub_723 : DagTree := DagTree.split p28_sub_713 1650368286391 p28_sub_722

noncomputable def p28_chunk_724 : DagTree := p28_sub_723

private noncomputable def p28_ent_725 : DagTree :=
  DagTree.entry 549757683485 481042657474 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774460701, opp0 := 481042723010, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774460701, opp0 := 481042723010, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749021, opp0 := 482116399298, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757749021, opp0 := 482116399298, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757749021, opp0 := 1580554285250, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757749021, opp0 := 1580554285250, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_726 : DagTree :=
  DagTree.entry 549757686043 481042653380 1100610601504 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774463259, opp0 := 481042718916, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774463259, opp0 := 481042718916, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 481059430596, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 481059430596, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 482116395204, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 482116395204, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 1580554281156, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757751579, opp0 := 1580554281156, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_727 : DagTree := DagTree.split p28_ent_725 1650368286525 p28_ent_726

private noncomputable def p28_ent_728 : DagTree :=
  DagTree.entry 549757687067 481042653892 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774464283, opp0 := 481042719428, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774464283, opp0 := 481042719428, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757752603, opp0 := 482116395716, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757752603, opp0 := 482116395716, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757752603, opp0 := 1580554281668, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757752603, opp0 := 1580554281668, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_729 : DagTree :=
  DagTree.entry 549757687563 481042653396 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774464779, opp0 := 481042718932, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774464779, opp0 := 481042718932, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757753099, opp0 := 482116395220, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757753099, opp0 := 482116395220, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757753099, opp0 := 1580554281172, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 128, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757753099, opp0 := 1580554281172, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798787, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_730 : DagTree := DagTree.split p28_ent_728 1650368290107 p28_ent_729

private noncomputable def p28_sub_731 : DagTree := DagTree.split p28_sub_727 1650368287547 p28_sub_730

private noncomputable def p28_ent_732 : DagTree :=
  DagTree.entry 549757698059 481042640900 1100610601040 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p28_ent_733 : DagTree :=
  DagTree.entry 549757698075 481042640964 1100610601120 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774475291, opp0 := 481042706500, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774475291, opp0 := 481042706500, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 481059418180, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 481059418180, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 482116382788, next0 := 1101684408480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 482116382788, next0 := 1101684408480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 1580554268740, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 1580554268740, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_734 : DagTree := DagTree.split p28_ent_732 1650368299099 p28_ent_733

private noncomputable def p28_ent_735 : DagTree :=
  DagTree.entry 549757698123 481042640916 1100610601120 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774475339, opp0 := 481042706452, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774475339, opp0 := 481042706452, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 481059418132, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 481059418132, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 482116382740, next0 := 1101684408480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 482116382740, next0 := 1101684408480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 1580554268692, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757763659, opp0 := 1580554268692, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_736 : DagTree :=
  DagTree.entry 549757698379 481042641044 1100610601504 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774475595, opp0 := 481042706580, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774475595, opp0 := 481042706580, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 481059418260, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 481059418260, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 482116382868, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 482116382868, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 1580554268820, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757763915, opp0 := 1580554268820, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_737 : DagTree :=
  DagTree.entry 549757699223 481042641736 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774476439, opp0 := 481042707272, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774476439, opp0 := 481042707272, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 482116383560, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 482116383560, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1580554269512, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757764759, opp0 := 1580554269512, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_738 : DagTree := DagTree.split p28_ent_736 1650368299883 p28_ent_737

private noncomputable def p28_sub_739 : DagTree := DagTree.split p28_ent_735 1650368299243 p28_sub_738

private noncomputable def p28_sub_740 : DagTree := DagTree.split p28_sub_734 1650368299195 p28_sub_739

private noncomputable def p28_sub_741 : DagTree := DagTree.split p28_sub_731 1650368290603 p28_sub_740

noncomputable def p28_chunk_742 : DagTree := p28_sub_741

noncomputable def p28_node_743 : DagTree := DagTree.split p28_chunk_724 1650368286523 p28_chunk_742

noncomputable def p28_node_744 : DagTree := DagTree.split p28_node_706 1650368283581 p28_node_743

noncomputable def p28_node_745 : DagTree := DagTree.split p28_node_669 1650368201722 p28_node_744

private noncomputable def p28_ent_746 : DagTree :=
  DagTree.entry 549757699229 481042641730 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774476445, opp0 := 481042707266, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774476445, opp0 := 481042707266, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 482116383554, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 482116383554, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1580554269506, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757764765, opp0 := 1580554269506, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_747 : DagTree :=
  DagTree.entry 549757699403 481042641556 1100610603040 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774476619, opp0 := 481042707092, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774476619, opp0 := 481042707092, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764939, opp0 := 482116383380, next0 := 1101684410400, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757764939, opp0 := 482116383380, next0 := 1101684410400, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757764939, opp0 := 1580554269332, next0 := 2200122296352, footprint := 48, threats := ⟨3271557120, 4194304, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757764939, opp0 := 1580554269332, next0 := 2200122296352, footprint := 79, threats := ⟨206159229123, 4061151, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_748 : DagTree := DagTree.split p28_ent_746 1650368302269 p28_ent_747

private noncomputable def p28_ent_749 : DagTree :=
  DagTree.entry 549757665499 481042739204 1100610666784 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 481059516420, next0 := 1100627444256, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 481059516420, next0 := 1100627444256, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 482116481028, next0 := 1101684408864, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 482116481028, next0 := 1101684408864, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 48, threats := ⟨3271557120, 4293120, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757665755, opp0 := 1580554366980, next0 := 2200122294816, footprint := 79, threats := ⟨206159229123, 3962335, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_750 : DagTree :=
  DagTree.entry 549757698075 481042706436 1100610666592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774475291, opp0 := 481042706500, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774475291, opp0 := 481042706500, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 481059483652, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 481059483652, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 482116448260, next0 := 1101684408480, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 482116448260, next0 := 1101684408480, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580554334212, next0 := 2200122294432, footprint := 48, threats := ⟨3271557120, 4259840, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580554334212, next0 := 2200122294432, footprint := 79, threats := ⟨206159229123, 3995615, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_751 : DagTree := DagTree.split p28_ent_749 1650368332283 p28_ent_750

private noncomputable def p28_sub_752 : DagTree := DagTree.split p28_sub_748 1650368302443 p28_sub_751

private noncomputable def p28_ent_753 : DagTree :=
  DagTree.entry 549760884822 481039519881 1100610666784 [(4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 5)]

private noncomputable def p28_ent_754 : DagTree :=
  DagTree.entry 549761843482 481038434501 1100610540064 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761847578, opp0 := 481055211717, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761847578, opp0 := 481055211717, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649273471258, opp0 := 482112176325, next0 := 2201195909664, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1649273471258, opp0 := 482112176325, next0 := 2201195909664, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550835585306, opp0 := 1580550062277, next0 := 2201195909664, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 550835585306, opp0 := 1580550062277, next0 := 2201195909664, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_755 : DagTree := DagTree.split p28_ent_753 1650371551606 p28_ent_754

private noncomputable def p28_ent_756 : DagTree :=
  DagTree.entry 549761844506 481038435013 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761848602, opp0 := 481055212229, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761848602, opp0 := 481055212229, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649273472282, opp0 := 482112176837, next0 := 2201195911200, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1649273472282, opp0 := 482112176837, next0 := 2201195911200, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550835586330, opp0 := 1580550062789, next0 := 2201195911200, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 550835586330, opp0 := 1580550062789, next0 := 2201195911200, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_757 : DagTree :=
  DagTree.entry 549761845002 481038434517 1100610541600 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761849098, opp0 := 481055211733, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761849098, opp0 := 481055211733, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778622218, opp0 := 482112176341, next0 := 1101701060640, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549778622218, opp0 := 482112176341, next0 := 1101701060640, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778622218, opp0 := 1580550062293, next0 := 2200138946592, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549778622218, opp0 := 1580550062293, next0 := 2200138946592, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_758 : DagTree := DagTree.split p28_ent_756 1650372386106 p28_ent_757

private noncomputable def p28_sub_759 : DagTree := DagTree.split p28_sub_755 1650372383546 p28_sub_758

private noncomputable def p28_sub_760 : DagTree := DagTree.split p28_sub_752 1650368364667 p28_sub_759

noncomputable def p28_chunk_761 : DagTree := p28_sub_760

private noncomputable def p28_ent_762 : DagTree :=
  DagTree.entry 549761845010 481038434509 1100610541600 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778622226, opp0 := 481038438605, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549778622226, opp0 := 481038438605, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 481055211725, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 481055211725, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 482112176333, next0 := 1101684287520, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 482112176333, next0 := 1101684287520, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 1580550062285, next0 := 2200122173472, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761849106, opp0 := 1580550062285, next0 := 2200122173472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_763 : DagTree :=
  DagTree.entry 549761843853 481038438738 1100610544672 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 481038439762, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 481038439762, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 482112180562, next0 := 1101701063712, footprint := 66, threats := ⟨206158430400, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 482112180562, next0 := 1101701063712, footprint := 61, threats := ⟨3272355843, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 1580550066514, next0 := 2200138949664, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549778621069, opp0 := 1580550066514, next0 := 2200138949664, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_764 : DagTree := DagTree.split p28_ent_762 1650372386610 p28_ent_763

private noncomputable def p28_ent_765 : DagTree :=
  DagTree.entry 549761848587 481038443220 1100610553888 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 481055220436, next0 := 1100627347488, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 481055220436, next0 := 1100627347488, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 482112185044, next0 := 1101684312096, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 482112185044, next0 := 1101684312096, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 1580550070996, next0 := 2200122198048, footprint := 48, threats := ⟨3271557120, 33280, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549761864971, opp0 := 1580550070996, next0 := 2200122198048, footprint := 79, threats := ⟨206159229123, 8222175, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_766 : DagTree :=
  DagTree.entry 549761863821 481038475602 1100610601504 [(1, .toTable 4), (2, .toTable 4), (4, .toExpr 1 (C4Expr.staticThreat (.steady 16))), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p28_sub_767 : DagTree := DagTree.split p28_ent_765 1650372402475 p28_ent_766

private noncomputable def p28_sub_768 : DagTree := DagTree.split p28_sub_764 1650372388525 p28_sub_767

private noncomputable def p28_ent_769 : DagTree :=
  DagTree.entry 549757648982 481055211529 1100623122592 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_770 : DagTree :=
  DagTree.entry 549757648986 481055211525 1100623122592 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_771 : DagTree := DagTree.split p28_ent_769 1650380771574 p28_ent_770

private noncomputable def p28_ent_772 : DagTree :=
  DagTree.entry 549757649238 481055211657 1100623122976 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 481055215753, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761843542, opp0 := 481055215753, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 481059405961, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 481059405961, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 482128953481, next0 := 1101696868896, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 482128953481, next0 := 1101696868896, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 1580566839433, next0 := 2200134754848, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757653334, opp0 := 1580566839433, next0 := 2200134754848, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_773 : DagTree :=
  DagTree.entry 549757649242 481055211653 1100623122976 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 481059405957, next0 := 1100627321376, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 481059405957, next0 := 1100627321376, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 482128953477, next0 := 1101696868896, footprint := 72, threats := ⟨206159216640, 2891904, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 482128953477, next0 := 1101696868896, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 1580566839429, next0 := 2200134754848, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757653338, opp0 := 1580566839429, next0 := 2200134754848, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_774 : DagTree :=
  DagTree.entry 549757650262 481055212169 1100623124512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 481055216265, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761844566, opp0 := 481055216265, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 481059406473, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 481059406473, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 482128953993, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 482128953993, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 1580566839945, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654358, opp0 := 1580566839945, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_775 : DagTree := DagTree.split p28_ent_773 1650380772218 p28_ent_774

private noncomputable def p28_sub_776 : DagTree := DagTree.split p28_ent_772 1650380772214 p28_sub_775

private noncomputable def p28_sub_777 : DagTree := DagTree.split p28_sub_771 1650380771578 p28_sub_776

private noncomputable def p28_sub_778 : DagTree := DagTree.split p28_sub_768 1650372465325 p28_sub_777

noncomputable def p28_chunk_779 : DagTree := p28_sub_778

noncomputable def p28_node_780 : DagTree := DagTree.split p28_chunk_761 1650372386602 p28_chunk_779

private noncomputable def p28_ent_781 : DagTree :=
  DagTree.entry 549757650266 481055212165 1100623124512 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 481059406469, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 481059406469, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 482128953989, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 482128953989, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 1580566839941, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654362, opp0 := 1580566839941, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_782 : DagTree :=
  DagTree.entry 549757650702 481055211729 1100623124512 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 481059406033, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 481059406033, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 482128953553, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 482128953553, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 1580566839505, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654798, opp0 := 1580566839505, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_783 : DagTree := DagTree.split p28_ent_781 1650380774778 p28_ent_782

private noncomputable def p28_ent_784 : DagTree :=
  DagTree.entry 549757650710 481055211721 1100623124512 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 481055215817, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549761845014, opp0 := 481055215817, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 481059406025, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 481059406025, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 482128953545, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 482128953545, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580566839497, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654806, opp0 := 1580566839497, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_785 : DagTree :=
  DagTree.entry 549757650714 481055211717 1100623124512 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 481059406021, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 481059406021, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 482128953541, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 482128953541, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 1580566839493, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654810, opp0 := 1580566839493, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_786 : DagTree := DagTree.split p28_ent_784 1650380775222 p28_ent_785

private noncomputable def p28_sub_787 : DagTree := DagTree.split p28_sub_783 1650380775214 p28_sub_786

private noncomputable def p28_ent_788 : DagTree :=
  DagTree.entry 549757650762 481055211669 1100623124512 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 481059405973, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 481059405973, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 482128953493, next0 := 1101696870432, footprint := 72, threats := ⟨206159216640, 2891904, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 482128953493, next0 := 1101696870432, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 1580566839445, next0 := 2200134756384, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549757654858, opp0 := 1580566839445, next0 := 2200134756384, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_789 : DagTree :=
  DagTree.entry 549757670090 481055219989 1100623152160 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550831411914, opp0 := 481059414293, next0 := 1101701088288, footprint := 66, threats := ⟨206158430400, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 550831411914, opp0 := 481059414293, next0 := 1101701088288, footprint := 61, threats := ⟨3272355843, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757671114, opp0 := 482128961813, next0 := 1101696895008, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549757671114, opp0 := 482128961813, next0 := 1101696895008, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p28_sub_790 : DagTree := DagTree.split p28_ent_788 1650380775274 p28_ent_789

private noncomputable def p28_ent_791 : DagTree :=
  DagTree.entry 549757649102 481059405841 1100627317024 [(1, .toTable 1), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649358, opp0 := 482133147665, next0 := 1101701059104, footprint := 68, threats := ⟨206158442496, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757649358, opp0 := 482133147665, next0 := 1101701059104, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649358, opp0 := 1580571033617, next0 := 2200138945056, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757649358, opp0 := 1580571033617, next0 := 2200138945056, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_792 : DagTree :=
  DagTree.entry 549757649110 481059405833 1100627317024 [(1, .toTable 2), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 482133147657, next0 := 1101701059104, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 482133147657, next0 := 1101701059104, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1580571033609, next0 := 2200138945056, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757649366, opp0 := 1580571033609, next0 := 2200138945056, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_793 : DagTree :=
  DagTree.entry 549757649114 481059405829 1100627317024 [(1, .toTable 2), (4, .toTable 4), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p28_sub_794 : DagTree := DagTree.split p28_ent_792 1650384966134 p28_ent_793

private noncomputable def p28_sub_795 : DagTree := DagTree.split p28_ent_791 1650384966126 p28_sub_794

private noncomputable def p28_sub_796 : DagTree := DagTree.split p28_sub_790 1650380822250 p28_sub_795

private noncomputable def p28_sub_797 : DagTree := DagTree.split p28_sub_787 1650380775226 p28_sub_796

noncomputable def p28_chunk_798 : DagTree := p28_sub_797

private noncomputable def p28_ent_799 : DagTree :=
  DagTree.entry 549757649614 481059406097 1100627317792 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_800 : DagTree :=
  DagTree.entry 549757649742 481059405969 1100627317792 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757653838, opp0 := 481059406993, next0 := 1100627322912, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757653838, opp0 := 481059406993, next0 := 1100627322912, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650766, opp0 := 482133147793, next0 := 1101701060640, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757650766, opp0 := 482133147793, next0 := 1101701060640, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757650766, opp0 := 1580571033745, next0 := 2200138946592, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757650766, opp0 := 1580571033745, next0 := 2200138946592, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_801 : DagTree := DagTree.split p28_ent_799 1650384967406 p28_ent_800

private noncomputable def p28_ent_802 : DagTree :=
  DagTree.entry 549757653206 481059406089 1100627321376 [(2, .toTable 2)]

private noncomputable def p28_ent_803 : DagTree :=
  DagTree.entry 549757653210 481059406085 1100627321376 [(2, .toTable 2)]

private noncomputable def p28_sub_804 : DagTree := DagTree.split p28_ent_802 1650384974582 p28_ent_803

private noncomputable def p28_sub_805 : DagTree := DagTree.split p28_sub_801 1650384967534 p28_sub_804

private noncomputable def p28_ent_806 : DagTree :=
  DagTree.entry 549757653710 481059407121 1100627322912 [(2, .toTable 2)]

private noncomputable def p28_ent_807 : DagTree :=
  DagTree.entry 549757669590 481059414281 1100627345952 [(1, .toTable 2)]

private noncomputable def p28_sub_808 : DagTree := DagTree.split p28_ent_806 1650384976622 p28_ent_807

private noncomputable def p28_ent_809 : DagTree :=
  DagTree.entry 549757669594 481059414277 1100627345952 [(1, .toTable 1)]

private noncomputable def p28_ent_810 : DagTree :=
  DagTree.entry 549757670094 481059415313 1100627347488 [(2, .toTable 2), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 481092969745, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 481092969745, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p28_ent_811 : DagTree :=
  DagTree.entry 549757670618 481059414789 1100627347488 [(2, .toTable 5), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 482133156613, next0 := 1101701122080, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 482133156613, next0 := 1101701122080, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1580571042565, next0 := 2200139008032, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757703386, opp0 := 1580571042565, next0 := 2200139008032, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_812 : DagTree := DagTree.split p28_ent_810 1650385017582 p28_ent_811

private noncomputable def p28_sub_813 : DagTree := DagTree.split p28_ent_809 1650385015546 p28_sub_812

private noncomputable def p28_sub_814 : DagTree := DagTree.split p28_sub_808 1650385015542 p28_sub_813

private noncomputable def p28_sub_815 : DagTree := DagTree.split p28_sub_805 1650384974586 p28_sub_814

noncomputable def p28_chunk_816 : DagTree := p28_sub_815

noncomputable def p28_node_817 : DagTree := DagTree.split p28_chunk_798 1650384966138 p28_chunk_816

noncomputable def p28_node_818 : DagTree := DagTree.split p28_node_780 1650380774774 p28_node_817

private noncomputable def p28_ent_819 : DagTree :=
  DagTree.entry 549757698075 481059418116 1100627378272 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 481059418180, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757763611, opp0 := 481059418180, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 481059483652, next0 := 1100627443872, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 481059483652, next0 := 1100627443872, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 482133159940, next0 := 1101701120160, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 482133159940, next0 := 1101701120160, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580571045892, next0 := 2200139006112, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757698139, opp0 := 1580571045892, next0 := 2200139006112, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_820 : DagTree :=
  DagTree.entry 549757702358 481059414793 1100627379232 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757767894, opp0 := 481059415817, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757767894, opp0 := 481059415817, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 481059480329, next0 := 1100627445792, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 481059480329, next0 := 1100627445792, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 482133156617, next0 := 1101701122080, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 482133156617, next0 := 1101701122080, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580571042569, next0 := 2200139008032, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549757703382, opp0 := 1580571042569, next0 := 2200139008032, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_821 : DagTree := DagTree.split p28_ent_819 1650385076347 p28_ent_820

private noncomputable def p28_ent_822 : DagTree :=
  DagTree.entry 549757735630 481059448081 1100627445792 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824844494, opp0 := 481093002513, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824844494, opp0 := 481093002513, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p28_ent_823 : DagTree :=
  DagTree.entry 549761864858 481055220549 1100627347488 [(4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761897626, opp0 := 482128962373, next0 := 1101701122080, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549761897626, opp0 := 482128962373, next0 := 1101701122080, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549761897626, opp0 := 1580566848325, next0 := 2200139008032, footprint := 36, threats := ⟨3221237760, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549761897626, opp0 := 1580566848325, next0 := 2200139008032, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_824 : DagTree := DagTree.split p28_ent_822 1650385181422 p28_ent_823

private noncomputable def p28_sub_825 : DagTree := DagTree.split p28_sub_821 1650385081590 p28_sub_824

private noncomputable def p28_ent_826 : DagTree :=
  DagTree.entry 549774442635 481038446676 1100623151392 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 481042640980, next0 := 1100627345952, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 481042640980, next0 := 1100627345952, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 482112188500, next0 := 1101696893472, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 482112188500, next0 := 1101696893472, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 1580550074452, next0 := 2200134779424, footprint := 40, threats := ⟨3222011904, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549774442891, opp0 := 1580550074452, next0 := 2200134779424, footprint := 87, threats := ⟨206208774339, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_827 : DagTree :=
  DagTree.entry 549774446603 481038475460 1100623184144 [(5, .toExpr 0 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p28_sub_828 : DagTree := DagTree.split p28_ent_826 1650397594027 p28_ent_827

private noncomputable def p28_ent_829 : DagTree :=
  DagTree.entry 549774446746 481038540869 1100623249696 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 482112282693, next0 := 1101696991776, footprint := 72, threats := ⟨206159216640, 532480, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 482112282693, next0 := 1101696991776, footprint := 55, threats := ⟨3271569603, 7722975, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_830 : DagTree :=
  DagTree.entry 549774430614 481042653257 1100627345952 [(5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774463382, opp0 := 482116395081, next0 := 1101701120544, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774463382, opp0 := 482116395081, next0 := 1101701120544, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_831 : DagTree :=
  DagTree.entry 549774446619 481042669764 1100627378464 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774446875, opp0 := 482116411588, next0 := 1101701120544, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774446875, opp0 := 482116411588, next0 := 1101701120544, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_832 : DagTree := DagTree.split p28_ent_830 1650401776566 p28_ent_831

private noncomputable def p28_sub_833 : DagTree := DagTree.split p28_ent_829 1650397696442 p28_sub_832

private noncomputable def p28_sub_834 : DagTree := DagTree.split p28_sub_828 1650397630747 p28_sub_833

private noncomputable def p28_sub_835 : DagTree := DagTree.split p28_sub_825 1650389212346 p28_sub_834

noncomputable def p28_chunk_836 : DagTree := p28_sub_835

private noncomputable def p28_ent_837 : DagTree :=
  DagTree.entry 549774446746 481042669637 1100627378464 [(5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 482116411461, next0 := 1101701120544, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549774447002, opp0 := 482116411461, next0 := 1101701120544, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_838 : DagTree :=
  DagTree.entry 549778628883 481038439116 1100627330080 [(1, .toTable 4), (4, .toTable 4), (5, .toTable 1), (6, .toTable 4)]

private noncomputable def p28_sub_839 : DagTree := DagTree.split p28_ent_837 1650401825210 p28_ent_838

private noncomputable def p28_ent_840 : DagTree :=
  DagTree.entry 549778641037 481038476114 1100627379232 [(5, .toTable 2)]

private noncomputable def p28_ent_841 : DagTree :=
  DagTree.entry 549778641037 481038541138 1100627444256 []

private noncomputable def p28_sub_842 : DagTree := DagTree.split p28_ent_840 1650406020269 p28_ent_841

private noncomputable def p28_sub_843 : DagTree := DagTree.split p28_sub_839 1650405958963 p28_sub_842

private noncomputable def p28_ent_844 : DagTree :=
  DagTree.entry 549757654798 481088766161 1100656683040 []

private noncomputable def p28_ent_845 : DagTree :=
  DagTree.entry 549757654810 481088766149 1100656683040 []

private noncomputable def p28_sub_846 : DagTree := DagTree.split p28_ent_844 1650414337838 p28_ent_845

private noncomputable def p28_ent_847 : DagTree :=
  DagTree.entry 549757650382 481092960785 1100660873248 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759246, opp0 := 482166702609, next0 := 1101801723936, footprint := 68, threats := ⟨206158442496, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824759246, opp0 := 482166702609, next0 := 1101801723936, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759246, opp0 := 1580604588561, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824759246, opp0 := 1580604588561, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_848 : DagTree :=
  DagTree.entry 549757650638 481092960529 1100660873248 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759502, opp0 := 1580604588305, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824759502, opp0 := 1580604588305, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_849 : DagTree :=
  DagTree.entry 549757650766 481092960401 1100660873248 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759630, opp0 := 482166702225, next0 := 1101801723936, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824759630, opp0 := 482166702225, next0 := 1101801723936, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824759630, opp0 := 1580604588177, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 32768, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824759630, opp0 := 1580604588177, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_850 : DagTree := DagTree.split p28_ent_848 1650418523886 p28_ent_849

private noncomputable def p28_sub_851 : DagTree := DagTree.split p28_ent_847 1650418523630 p28_sub_850

private noncomputable def p28_sub_852 : DagTree := DagTree.split p28_sub_846 1650414337850 p28_sub_851

private noncomputable def p28_sub_853 : DagTree := DagTree.split p28_sub_843 1650406085293 p28_sub_852

noncomputable def p28_chunk_854 : DagTree := p28_sub_853

noncomputable def p28_node_855 : DagTree := DagTree.split p28_chunk_836 1650401825083 p28_chunk_854

private noncomputable def p28_ent_856 : DagTree :=
  DagTree.entry 549757698139 481092972548 1100660932768 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 481093038084, next0 := 1100728107168, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 481093038084, next0 := 1100728107168, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 482166714372, next0 := 1101801783456, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 482166714372, next0 := 1101801783456, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 1580604600324, next0 := 2200239669408, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824807003, opp0 := 1580604600324, next0 := 2200239669408, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_857 : DagTree :=
  DagTree.entry 549757698395 481092972676 1100660933152 []

private noncomputable def p28_sub_858 : DagTree := DagTree.split p28_ent_856 1650418630907 p28_ent_857

private noncomputable def p28_ent_859 : DagTree :=
  DagTree.entry 549761845018 481088766149 1100660873248 [(4, .toTable 4), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953882, opp0 := 482162507973, next0 := 1101801723936, footprint := 68, threats := ⟨206158442496, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549828953882, opp0 := 482162507973, next0 := 1101801723936, footprint := 59, threats := ⟨3272343747, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953882, opp0 := 1580600393925, next0 := 2200239609888, footprint := 36, threats := ⟨3221237760, 32768, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549828953882, opp0 := 1580600393925, next0 := 2200239609888, footprint := 91, threats := ⟨206209548483, 8222687, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_860 : DagTree :=
  DagTree.entry 549761897626 481088774981 1100660934688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549829006490, opp0 := 481088840517, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549829006490, opp0 := 481088840517, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_861 : DagTree := DagTree.split p28_ent_859 1650422718266 p28_ent_860

private noncomputable def p28_sub_862 : DagTree := DagTree.split p28_sub_858 1650418631547 p28_sub_861

private noncomputable def p28_ent_863 : DagTree :=
  DagTree.entry 549774442891 481072001108 1100656706080 []

private noncomputable def p28_ent_864 : DagTree :=
  DagTree.entry 549776056394 481074679813 1100660998288 [(0, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p28_sub_865 : DagTree := DagTree.split p28_ent_863 1650431148971 p28_ent_864

private noncomputable def p28_ent_866 : DagTree :=
  DagTree.entry 549776056522 481074679829 1100660998432 []

private noncomputable def p28_ent_867 : DagTree :=
  DagTree.entry 549790700122 481053647237 1100654609440 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857808986, opp0 := 481053648261, next0 := 1100721719328, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549857808986, opp0 := 481053648261, next0 := 1100721719328, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857808986, opp0 := 1580565275013, next0 := 2200233346080, footprint := 34, threats := ⟨3221225664, 33280, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549857808986, opp0 := 1580565275013, next0 := 2200233346080, footprint := 93, threats := ⟨206209560579, 8222175, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_868 : DagTree :=
  DagTree.entry 549790700248 481053647111 1100654609440 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 481053648135, next0 := 1100721719328, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 481053648135, next0 := 1100721719328, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 482127388935, next0 := 1101795460128, footprint := 66, threats := ⟨206158430400, 514, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 482127388935, next0 := 1101795460128, footprint := 61, threats := ⟨3272355843, 8254941, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 1580565274887, next0 := 2200233346080, footprint := 34, threats := ⟨3221225664, 33282, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549857809112, opp0 := 1580565274887, next0 := 2200233346080, footprint := 93, threats := ⟨206209560579, 8222173, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_869 : DagTree := DagTree.split p28_ent_867 1650445309562 p28_ent_868

private noncomputable def p28_sub_870 : DagTree := DagTree.split p28_ent_866 1650437054954 p28_sub_869

private noncomputable def p28_sub_871 : DagTree := DagTree.split p28_sub_865 1650437054682 p28_sub_870

private noncomputable def p28_sub_872 : DagTree := DagTree.split p28_sub_862 1650422832314 p28_sub_871

noncomputable def p28_chunk_873 : DagTree := p28_sub_872

private noncomputable def p28_ent_874 : DagTree :=
  DagTree.entry 549790732890 481055744389 1100656739360 []

private noncomputable def p28_ent_875 : DagTree :=
  DagTree.entry 549790733016 481055744263 1100656739360 []

private noncomputable def p28_sub_876 : DagTree := DagTree.split p28_ent_874 1650447472250 p28_ent_875

private noncomputable def p28_ent_877 : DagTree :=
  DagTree.entry 549792256090 481054171269 1100656689440 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 1)]

private noncomputable def p28_ent_878 : DagTree :=
  DagTree.entry 549792256346 481054187653 1100656706080 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (2, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859365210, opp0 := 481058381957, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859365210, opp0 := 481058381957, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 481121296517, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 1064960, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 481121296517, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 7190495, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 1580565815429, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 1064960, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 1580565815429, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 7190495, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_879 : DagTree := DagTree.split p28_ent_877 1650448945530 p28_ent_878

private noncomputable def p28_sub_880 : DagTree := DagTree.split p28_sub_876 1650447472376 p28_sub_879

private noncomputable def p28_ent_881 : DagTree :=
  DagTree.entry 549792272474 481054171525 1100656706080 [(1, .toTable 1)]

private noncomputable def p28_ent_882 : DagTree :=
  DagTree.entry 549792273498 481054172037 1100656707616 [(2, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859382362, opp0 := 481058366341, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859382362, opp0 := 481058366341, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796467802, opp0 := 481121280901, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796467802, opp0 := 481121280901, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 7206879, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796467802, opp0 := 1580565799813, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 1048576, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796467802, opp0 := 1580565799813, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 7206879, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_883 : DagTree := DagTree.split p28_ent_881 1650448978554 p28_ent_882

private noncomputable def p28_ent_884 : DagTree :=
  DagTree.entry 549792280854 481054196425 1100656739360 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_885 : DagTree :=
  DagTree.entry 549792281878 481054261961 1100656805920 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859390742, opp0 := 481058456265, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859390742, opp0 := 481058456265, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 481121370825, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 481121370825, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 1580565889737, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1048576, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796476182, opp0 := 1580565889737, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7206879, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_886 : DagTree :=
  DagTree.entry 549792321882 481054220421 1100656804384 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859430746, opp0 := 481058414725, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859430746, opp0 := 481058414725, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796516186, opp0 := 481121329285, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 1064960, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796516186, opp0 := 481121329285, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 7190495, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796516186, opp0 := 1580565848197, next0 := 2200172626464, footprint := 48, threats := ⟨3271557120, 1064960, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796516186, opp0 := 1580565848197, next0 := 2200172626464, footprint := 79, threats := ⟨206159229123, 7190495, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_887 : DagTree := DagTree.split p28_ent_885 1650449087798 p28_ent_886

private noncomputable def p28_sub_888 : DagTree := DagTree.split p28_ent_884 1650449020214 p28_sub_887

private noncomputable def p28_sub_889 : DagTree := DagTree.split p28_sub_883 1650448981114 p28_sub_888

private noncomputable def p28_sub_890 : DagTree := DagTree.split p28_sub_880 1650448962426 p28_sub_889

noncomputable def p28_chunk_891 : DagTree := p28_sub_890

noncomputable def p28_node_892 : DagTree := DagTree.split p28_chunk_873 1650445309688 p28_chunk_891

noncomputable def p28_node_893 : DagTree := DagTree.split p28_node_855 1650418524014 p28_node_892

noncomputable def p28_node_894 : DagTree := DagTree.split p28_node_818 1650385018106 p28_node_893

noncomputable def p28_node_895 : DagTree := DagTree.split p28_node_745 1650368302263 p28_node_894

private noncomputable def p28_ent_896 : DagTree :=
  DagTree.entry 549792346390 481054197449 1100656805920 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859455254, opp0 := 481058391753, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859455254, opp0 := 481058391753, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796540694, opp0 := 481121306313, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1048576, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796540694, opp0 := 481121306313, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7206879, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796540694, opp0 := 1580565825225, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1048576, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796540694, opp0 := 1580565825225, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7206879, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_897 : DagTree :=
  DagTree.entry 549792788564 481053655051 1100656705696 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 2), (5, .toTable 3), (6, .toTable 1)]

private noncomputable def p28_sub_898 : DagTree := DagTree.split p28_ent_896 1650449152310 p28_ent_897

private noncomputable def p28_ent_899 : DagTree :=
  DagTree.entry 549792788556 481053687811 1100656738448 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p28_ent_900 : DagTree :=
  DagTree.entry 549792821332 481053655179 1100656738592 [(5, .toTable 3)]

private noncomputable def p28_sub_901 : DagTree := DagTree.split p28_ent_899 1650449527004 p28_ent_900

private noncomputable def p28_sub_902 : DagTree := DagTree.split p28_sub_898 1650449494260 p28_sub_901

private noncomputable def p28_ent_903 : DagTree :=
  DagTree.entry 549792256346 481058365573 1100660884000 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859365210, opp0 := 481058381957, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859365210, opp0 := 481058381957, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 481125474437, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 481125474437, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 7206879, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580569993349, next0 := 2200172528160, footprint := 48, threats := ⟨3271557120, 5242880, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580569993349, next0 := 2200172528160, footprint := 79, threats := ⟨206159229123, 3012575, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_904 : DagTree :=
  DagTree.entry 549792257370 481058366085 1100660885536 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859366234, opp0 := 481058382469, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 0, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859366234, opp0 := 481058382469, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 8255455, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 481125474949, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 481125474949, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 7206879, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 482132107909, next0 := 1101734643744, footprint := 80, threats := ⟨206208761856, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 482132107909, next0 := 1101734643744, footprint := 47, threats := ⟨3222024387, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580569993861, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 5242880, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792273754, opp0 := 1580569993861, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 3012575, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_905 : DagTree := DagTree.split p28_ent_903 1650453140346 p28_ent_904

private noncomputable def p28_ent_906 : DagTree :=
  DagTree.entry 549792281878 481058390729 1100660934688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859390742, opp0 := 481058456265, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859390742, opp0 := 481058456265, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 481125499593, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 481125499593, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580570018505, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792347414, opp0 := 1580570018505, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_907 : DagTree :=
  DagTree.entry 549792281940 481058390667 1100660934688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859390804, opp0 := 481058456203, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859390804, opp0 := 481058456203, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347476, opp0 := 481125499531, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1048576, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792347476, opp0 := 481125499531, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7206879, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792347476, opp0 := 1580570018443, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 5242880, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792347476, opp0 := 1580570018443, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 3012575, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_908 : DagTree := DagTree.split p28_ent_906 1650453216566 p28_ent_907

private noncomputable def p28_sub_909 : DagTree := DagTree.split p28_sub_905 1650453142906 p28_sub_908

private noncomputable def p28_sub_910 : DagTree := DagTree.split p28_sub_902 1650449559924 p28_sub_909

noncomputable def p28_chunk_911 : DagTree := p28_sub_910

private noncomputable def p28_ent_912 : DagTree :=
  DagTree.entry 549792788554 481057849349 1100660899984 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859897418, opp0 := 481057849365, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859897418, opp0 := 481057849365, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788570, opp0 := 482131591173, next0 := 1101734641824, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792788570, opp0 := 482131591173, next0 := 1101734641824, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788570, opp0 := 1580569477125, next0 := 2200172527776, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792788570, opp0 := 1580569477125, next0 := 2200172527776, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_913 : DagTree :=
  DagTree.entry 549792788556 481057849347 1100660899984 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859897420, opp0 := 481057849363, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859897420, opp0 := 481057849363, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482131591171, next0 := 1101734641824, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482131591171, next0 := 1101734641824, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580569477123, next0 := 2200172527776, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580569477123, next0 := 2200172527776, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_914 : DagTree := DagTree.split p28_ent_912 1650453688538 p28_ent_913

private noncomputable def p28_ent_915 : DagTree :=
  DagTree.entry 549792788566 481057849481 1100660900128 [(1, .toTable 1), (2, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1649304416342, opp0 := 482131591305, next0 := 2201246269728, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1649304416342, opp0 := 482131591305, next0 := 2201246269728, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550866530390, opp0 := 1580569477257, next0 := 2201246269728, footprint := 18, threats := ⟨50331840, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 550866530390, opp0 := 1580569477257, next0 := 2201246269728, footprint := 109, threats := ⟨209380454403, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_916 : DagTree :=
  DagTree.entry 549792789078 481057849737 1100660900896 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859897942, opp0 := 481057850761, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859897942, opp0 := 481057850761, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792790102, opp0 := 482131591561, next0 := 1101734643744, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792790102, opp0 := 482131591561, next0 := 1101734643744, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792790102, opp0 := 1580569477513, next0 := 2200172529696, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792790102, opp0 := 1580569477513, next0 := 2200172529696, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_917 : DagTree := DagTree.split p28_ent_915 1650453688694 p28_ent_916

private noncomputable def p28_sub_918 : DagTree := DagTree.split p28_sub_914 1650453688540 p28_sub_917

private noncomputable def p28_ent_919 : DagTree :=
  DagTree.entry 549792788558 481057882241 1100660932880 []

private noncomputable def p28_ent_920 : DagTree :=
  DagTree.entry 549792790102 481057882505 1100660934688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549859898966, opp0 := 481057948041, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549859898966, opp0 := 481057948041, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792855638, opp0 := 482131624329, next0 := 1101734742048, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792855638, opp0 := 482131624329, next0 := 1101734742048, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792855638, opp0 := 1580569510281, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792855638, opp0 := 1580569510281, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_921 : DagTree := DagTree.split p28_ent_919 1650453721438 p28_ent_920

private noncomputable def p28_ent_922 : DagTree :=
  DagTree.entry 549792821332 481057849355 1100660932768 [(5, .toMirror 6)]

private noncomputable def p28_ent_923 : DagTree :=
  DagTree.entry 549809037591 481037439688 1100656739360 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_924 : DagTree :=
  DagTree.entry 549809038615 481037505224 1100656805920 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549876147479, opp0 := 481041699528, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549876147479, opp0 := 481041699528, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 481104614088, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1064960, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 481104614088, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7190495, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 1580549133000, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1064960, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813232919, opp0 := 1580549133000, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7190495, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_925 : DagTree := DagTree.split p28_ent_923 1650465776951 p28_ent_924

private noncomputable def p28_sub_926 : DagTree := DagTree.split p28_ent_922 1650453754100 p28_sub_925

private noncomputable def p28_sub_927 : DagTree := DagTree.split p28_sub_921 1650453724790 p28_sub_926

private noncomputable def p28_sub_928 : DagTree := DagTree.split p28_sub_918 1650453689974 p28_sub_927

noncomputable def p28_chunk_929 : DagTree := p28_sub_928

noncomputable def p28_node_930 : DagTree := DagTree.split p28_chunk_911 1650453216628 p28_chunk_929

private noncomputable def p28_ent_931 : DagTree :=
  DagTree.entry 549809103127 481037440712 1100656805920 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549876211991, opp0 := 481041635016, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549876211991, opp0 := 481041635016, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813297431, opp0 := 481104549576, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1064960, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813297431, opp0 := 481104549576, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7190495, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813297431, opp0 := 1580549068488, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 1064960, 0, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813297431, opp0 := 1580549068488, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 7190495, 798915, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_932 : DagTree :=
  DagTree.entry 549809038615 481041633992 1100660934688 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549876147479, opp0 := 481041699528, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549876147479, opp0 := 481041699528, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 481108742856, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 1064960, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 481108742856, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 7190495, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580553261768, next0 := 2200172628000, footprint := 48, threats := ⟨3271557120, 5259264, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549809104151, opp0 := 1580553261768, next0 := 2200172628000, footprint := 79, threats := ⟨206159229123, 2996191, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_933 : DagTree := DagTree.split p28_ent_931 1650465909047 p28_ent_932

private noncomputable def p28_ent_934 : DagTree :=
  DagTree.entry 549812183315 481038440140 1100660885536 [(4, .toExpr 6 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p28_ent_935 : DagTree :=
  DagTree.entry 549790699722 481120755717 1100721717520 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 3), (3, .toTable 1), (4, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 32))), (6, .toTable 0)]

private noncomputable def p28_sub_936 : DagTree := DagTree.split p28_ent_934 1650473068851 p28_ent_935

private noncomputable def p28_sub_937 : DagTree := DagTree.split p28_sub_933 1650469973303 p28_sub_936

private noncomputable def p28_ent_938 : DagTree :=
  DagTree.entry 549790699734 481120755977 1100721717792 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796886, opp0 := 482194497801, next0 := 1101797556768, footprint := 72, threats := ⟨206159216640, 262664, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792796886, opp0 := 482194497801, next0 := 1101797556768, footprint := 55, threats := ⟨3271569603, 7992791, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796886, opp0 := 1580632383753, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 1344008, 532480, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792796886, opp0 := 1580632383753, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 6911447, 266435, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_939 : DagTree :=
  DagTree.entry 549790699738 481120755973 1100721717792 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 482194497797, next0 := 1101797556768, footprint := 72, threats := ⟨206159216640, 262656, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 482194497797, next0 := 1101797556768, footprint := 55, threats := ⟨3271569603, 7992799, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1580632383749, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792796890, opp0 := 1580632383749, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_940 : DagTree := DagTree.split p28_ent_938 1650512417526 p28_ent_939

private noncomputable def p28_ent_941 : DagTree :=
  DagTree.entry 549790699978 481120755733 1100721717792 [(1, .toTable 2)]

private noncomputable def p28_ent_942 : DagTree :=
  DagTree.entry 549790700246 481120757001 1100721719328 [(2, .toTable 3), (3, .toTable 2), (4, .toTable 3), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797398, opp0 := 482194498825, next0 := 1101797558304, footprint := 72, threats := ⟨206159216640, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792797398, opp0 := 482194498825, next0 := 1101797558304, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797398, opp0 := 1580632384777, next0 := 2200235444256, footprint := 40, threats := ⟨3222011904, 1343488, 532480, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792797398, opp0 := 1580632384777, next0 := 2200235444256, footprint := 87, threats := ⟨206208774339, 6911967, 266435, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_943 : DagTree :=
  DagTree.entry 549790732502 481120756489 1100721751072 []

private noncomputable def p28_sub_944 : DagTree := DagTree.split p28_ent_942 1650512419574 p28_ent_943

private noncomputable def p28_sub_945 : DagTree := DagTree.split p28_ent_941 1650512417770 p28_sub_944

private noncomputable def p28_sub_946 : DagTree := DagTree.split p28_sub_940 1650512417530 p28_sub_945

private noncomputable def p28_sub_947 : DagTree := DagTree.split p28_sub_937 1650512417242 p28_sub_946

noncomputable def p28_chunk_948 : DagTree := p28_sub_947

private noncomputable def p28_ent_949 : DagTree :=
  DagTree.entry 549790732506 481120756485 1100721751072 []

private noncomputable def p28_ent_950 : DagTree :=
  DagTree.entry 549790732746 481120756245 1100721751072 []

private noncomputable def p28_sub_951 : DagTree := DagTree.split p28_ent_949 1650512483578 p28_ent_950

private noncomputable def p28_ent_952 : DagTree :=
  DagTree.entry 549790732890 481120756101 1100721751072 []

private noncomputable def p28_ent_953 : DagTree :=
  DagTree.entry 549790733016 481120755975 1100721751072 []

private noncomputable def p28_sub_954 : DagTree := DagTree.split p28_ent_952 1650512483962 p28_ent_953

private noncomputable def p28_sub_955 : DagTree := DagTree.split p28_sub_951 1650512483818 p28_sub_954

private noncomputable def p28_ent_956 : DagTree :=
  DagTree.entry 549790699726 481122853121 1100723814928 [(0, .toTable 2)]

private noncomputable def p28_ent_957 : DagTree :=
  DagTree.entry 549790699978 481122852869 1100723814928 [(1, .toTable 2)]

private noncomputable def p28_sub_958 : DagTree := DagTree.split p28_ent_956 1650514514654 p28_ent_957

private noncomputable def p28_ent_959 : DagTree :=
  DagTree.entry 549790732494 481122853137 1100723847712 [(5, .toTable 5)]

private noncomputable def p28_ent_960 : DagTree :=
  DagTree.entry 549790732502 481122853129 1100723847712 [(5, .toTable 5)]

private noncomputable def p28_ent_961 : DagTree :=
  DagTree.entry 549790732506 481122853125 1100723847712 [(5, .toTable 5)]

private noncomputable def p28_sub_962 : DagTree := DagTree.split p28_ent_960 1650514580214 p28_ent_961

private noncomputable def p28_sub_963 : DagTree := DagTree.split p28_ent_959 1650514580206 p28_sub_962

private noncomputable def p28_sub_964 : DagTree := DagTree.split p28_sub_958 1650514514906 p28_sub_963

private noncomputable def p28_sub_965 : DagTree := DagTree.split p28_sub_955 1650512484088 p28_sub_964

noncomputable def p28_chunk_966 : DagTree := p28_sub_965

noncomputable def p28_node_967 : DagTree := DagTree.split p28_chunk_948 1650512483574 p28_chunk_966

noncomputable def p28_node_968 : DagTree := DagTree.split p28_node_930 1650465844535 p28_node_967

private noncomputable def p28_ent_969 : DagTree :=
  DagTree.entry 549790732746 481122853381 1100723848208 []

private noncomputable def p28_ent_970 : DagTree :=
  DagTree.entry 549790733014 481122854153 1100723849248 [(5, .toTable 5)]

private noncomputable def p28_sub_971 : DagTree := DagTree.split p28_ent_969 1650514580954 p28_ent_970

private noncomputable def p28_ent_972 : DagTree :=
  DagTree.entry 549792256346 481121280133 1100723798560 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 481121296517, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 1064960, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796450650, opp0 := 481121296517, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 7190495, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 481125474437, next0 := 1100728009248, footprint := 96, threats := ⟨209379655680, 1048576, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 481125474437, next0 := 1100728009248, footprint := 31, threats := ⟨51130563, 7206879, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580632907909, next0 := 2200235442720, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792272730, opp0 := 1580632907909, next0 := 2200235442720, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_973 : DagTree :=
  DagTree.entry 549792788492 481120747523 1100723798096 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p28_sub_974 : DagTree := DagTree.split p28_ent_972 1650516054906 p28_ent_973

private noncomputable def p28_sub_975 : DagTree := DagTree.split p28_sub_971 1650514582262 p28_sub_974

private noncomputable def p28_ent_976 : DagTree :=
  DagTree.entry 549792788556 481120747539 1100723798176 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p28_ent_977 : DagTree :=
  DagTree.entry 549792788508 481120763907 1100723814496 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982812, opp0 := 481120763971, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796982812, opp0 := 481120763971, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 481124958211, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 481124958211, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482194505731, next0 := 1101797556384, footprint := 72, threats := ⟨206159216640, 262144, 1, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482194505731, next0 := 1101797556384, footprint := 55, threats := ⟨3271569603, 7993311, 798914, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580632391683, next0 := 2200235442336, footprint := 40, threats := ⟨3222011904, 1359872, 524289, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580632391683, next0 := 2200235442336, footprint := 87, threats := ⟨206208774339, 6895583, 274626, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_978 : DagTree := DagTree.split p28_ent_976 1650516586732 p28_ent_977

private noncomputable def p28_ent_979 : DagTree :=
  DagTree.entry 549792788572 481120796675 1100723847328 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p28_ent_980 : DagTree :=
  DagTree.entry 549792796874 481120788485 1100723847440 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (5, .toExpr 0 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_981 : DagTree :=
  DagTree.entry 549792796878 481120788753 1100723847712 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991182, opp0 := 481120854289, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991182, opp0 := 481120854289, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 481124983057, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 481124983057, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 482194530577, next0 := 1101797655072, footprint := 72, threats := ⟨206159216640, 262656, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 482194530577, next0 := 1101797655072, footprint := 55, threats := ⟨3271569603, 7992799, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 1580632416529, next0 := 2200235541024, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792862414, opp0 := 1580632416529, next0 := 2200235541024, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_982 : DagTree := DagTree.split p28_ent_980 1650516644314 p28_ent_981

private noncomputable def p28_sub_983 : DagTree := DagTree.split p28_ent_979 1650516635900 p28_sub_982

private noncomputable def p28_sub_984 : DagTree := DagTree.split p28_sub_978 1650516603004 p28_sub_983

private noncomputable def p28_sub_985 : DagTree := DagTree.split p28_sub_975 1650516586588 p28_sub_984

noncomputable def p28_chunk_986 : DagTree := p28_sub_985

private noncomputable def p28_ent_987 : DagTree :=
  DagTree.entry 549792796886 481120788745 1100723847712 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991190, opp0 := 481120854281, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991190, opp0 := 481120854281, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862422, opp0 := 481124983049, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792862422, opp0 := 481124983049, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862422, opp0 := 1580632416521, next0 := 2200235541024, footprint := 40, threats := ⟨3222011904, 1344008, 532480, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792862422, opp0 := 1580632416521, next0 := 2200235541024, footprint := 87, threats := ⟨206208774339, 6911447, 266435, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_988 : DagTree :=
  DagTree.entry 549792796890 481120788741 1100723847712 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991194, opp0 := 481120854277, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991194, opp0 := 481120854277, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 481124983045, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 481124983045, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 1580632416517, next0 := 2200235541024, footprint := 40, threats := ⟨3222011904, 1344000, 532480, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 1580632416517, next0 := 2200235541024, footprint := 87, threats := ⟨206208774339, 6911455, 266435, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_989 : DagTree := DagTree.split p28_ent_987 1650516644598 p28_ent_988

private noncomputable def p28_ent_990 : DagTree :=
  DagTree.entry 549792797398 481120789769 1100723849248 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991702, opp0 := 481120855305, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991702, opp0 := 481120855305, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 481124984073, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 481124984073, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 482194531593, next0 := 1101797656608, footprint := 72, threats := ⟨206159216640, 262144, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 482194531593, next0 := 1101797656608, footprint := 55, threats := ⟨3271569603, 7993311, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 1580632417545, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 1343488, 532480, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549792862934, opp0 := 1580632417545, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 6911967, 266435, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_991 : DagTree :=
  DagTree.entry 549792776215 481124941832 1100727980128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780311, opp0 := 481124941896, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792780311, opp0 := 481124941896, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 481124945928, next0 := 1100727984288, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 481124945928, next0 := 1100727984288, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 482198683656, next0 := 1101801722016, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 482198683656, next0 := 1101801722016, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 1580636569608, next0 := 2200239607968, footprint := 36, threats := ⟨3221237760, 0, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792776279, opp0 := 1580636569608, next0 := 2200239607968, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_992 : DagTree := DagTree.split p28_ent_990 1650516646646 p28_ent_991

private noncomputable def p28_sub_993 : DagTree := DagTree.split p28_sub_989 1650516644602 p28_sub_992

private noncomputable def p28_ent_994 : DagTree :=
  DagTree.entry 549792776221 481124941826 1100727980128 [(1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_ent_995 : DagTree :=
  DagTree.entry 549792776349 481124941890 1100727980320 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780445, opp0 := 481124942146, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792780445, opp0 := 481124942146, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 481124945986, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 481124945986, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 482198683714, next0 := 1101801722400, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 482198683714, next0 := 1101801722400, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 1580636569666, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 0, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792776605, opp0 := 1580636569666, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_996 : DagTree := DagTree.split p28_ent_994 1650520756349 p28_ent_995

private noncomputable def p28_ent_997 : DagTree :=
  DagTree.entry 549792784407 481124945928 1100727992416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 481124945992, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 481124945992, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 482198687752, next0 := 1101801750624, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 482198687752, next0 := 1101801750624, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 1580636573704, next0 := 2200239636576, footprint := 34, threats := ⟨3221225664, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549792800791, opp0 := 1580636573704, next0 := 2200239636576, footprint := 93, threats := ⟨206209560579, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_998 : DagTree :=
  DagTree.entry 549792784411 481124945924 1100727992416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800795, opp0 := 481124945988, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800795, opp0 := 481124945988, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 481124962308, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 481124962308, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 482198687748, next0 := 1101801734304, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 482198687748, next0 := 1101801734304, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 1580636573700, next0 := 2200239620256, footprint := 36, threats := ⟨3221237760, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792784475, opp0 := 1580636573700, next0 := 2200239620256, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_999 : DagTree :=
  DagTree.entry 549792784413 481124945922 1100727992416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800797, opp0 := 481124945986, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800797, opp0 := 481124945986, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 481124962306, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 481124962306, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 482198687746, next0 := 1101801734304, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 482198687746, next0 := 1101801734304, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 1580636573698, next0 := 2200239620256, footprint := 36, threats := ⟨3221237760, 2, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792784477, opp0 := 1580636573698, next0 := 2200239620256, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1000 : DagTree := DagTree.split p28_ent_998 1650520776827 p28_ent_999

private noncomputable def p28_sub_1001 : DagTree := DagTree.split p28_ent_997 1650520776823 p28_sub_1000

private noncomputable def p28_sub_1002 : DagTree := DagTree.split p28_sub_996 1650520756669 p28_sub_1001

private noncomputable def p28_sub_1003 : DagTree := DagTree.split p28_sub_993 1650520756343 p28_sub_1002

noncomputable def p28_chunk_1004 : DagTree := p28_sub_1003

noncomputable def p28_node_1005 : DagTree := DagTree.split p28_chunk_986 1650516644590 p28_chunk_1004

private noncomputable def p28_ent_1006 : DagTree :=
  DagTree.entry 549792788508 481124941827 1100727992416 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804892, opp0 := 481124941891, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792804892, opp0 := 481124941891, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 481124958211, next0 := 1100728008864, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 481124958211, next0 := 1100728008864, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482198683651, next0 := 1101801734304, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 482198683651, next0 := 1101801734304, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580636569603, next0 := 2200239620256, footprint := 36, threats := ⟨3221237760, 2, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792788572, opp0 := 1580636569603, next0 := 2200239620256, footprint := 91, threats := ⟨206209548483, 8255453, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1007 : DagTree :=
  DagTree.entry 549792796890 481124982789 1100728041760 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 481124983045, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792862426, opp0 := 481124983045, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 481125048325, next0 := 1100728107552, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 481125048325, next0 := 1100728107552, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 482198724613, next0 := 1101801783840, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 482198724613, next0 := 1101801783840, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580636610565, next0 := 2200239669792, footprint := 36, threats := ⟨3221237760, 0, 528384, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549792797146, opp0 := 1580636610565, next0 := 2200239669792, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1008 : DagTree := DagTree.split p28_ent_1006 1650520780924 p28_ent_1007

private noncomputable def p28_ent_1009 : DagTree :=
  DagTree.entry 549792817175 481124962312 1100728041568 [(5, .toTable 4)]

private noncomputable def p28_ent_1010 : DagTree :=
  DagTree.entry 549824757838 481088765969 1100723785888 [(1, .toTable 4), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824761934, opp0 := 482162507793, next0 := 1101797531808, footprint := 72, threats := ⟨206159216640, 2891904, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824761934, opp0 := 482162507793, next0 := 1101797531808, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p28_sub_1011 : DagTree := DagTree.split p28_ent_1009 1650520858743 p28_ent_1010

private noncomputable def p28_sub_1012 : DagTree := DagTree.split p28_sub_1008 1650520838650 p28_sub_1011

private noncomputable def p28_ent_1013 : DagTree :=
  DagTree.entry 549824757846 481088765961 1100723785888 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_ent_1014 : DagTree :=
  DagTree.entry 549824757850 481088765957 1100723785888 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 1)]

private noncomputable def p28_sub_1015 : DagTree := DagTree.split p28_ent_1013 1650548543734 p28_ent_1014

private noncomputable def p28_ent_1016 : DagTree :=
  DagTree.entry 549824758102 481088766089 1100723786272 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828952406, opp0 := 481088770185, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828952406, opp0 := 481088770185, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 481092960393, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 481092960393, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 482162507913, next0 := 1101797532192, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 482162507913, next0 := 1101797532192, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 1580600393865, next0 := 2200235418144, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824762198, opp0 := 1580600393865, next0 := 2200235418144, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1017 : DagTree :=
  DagTree.entry 549824758106 481088766085 1100723786272 [(1, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 481092960389, next0 := 1100727984672, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 481092960389, next0 := 1100727984672, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 482162507909, next0 := 1101797532192, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 482162507909, next0 := 1101797532192, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 1580600393861, next0 := 2200235418144, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824762202, opp0 := 1580600393861, next0 := 2200235418144, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1018 : DagTree :=
  DagTree.entry 549824759126 481088766601 1100723787808 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953430, opp0 := 481088770697, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828953430, opp0 := 481088770697, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 481092960905, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 481092960905, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 482162508425, next0 := 1101797533728, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 482162508425, next0 := 1101797533728, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 1580600394377, next0 := 2200235419680, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763222, opp0 := 1580600394377, next0 := 2200235419680, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1019 : DagTree := DagTree.split p28_ent_1017 1650548544378 p28_ent_1018

private noncomputable def p28_sub_1020 : DagTree := DagTree.split p28_ent_1016 1650548544374 p28_sub_1019

private noncomputable def p28_sub_1021 : DagTree := DagTree.split p28_sub_1015 1650548543738 p28_sub_1020

private noncomputable def p28_sub_1022 : DagTree := DagTree.split p28_sub_1012 1650548543726 p28_sub_1021

noncomputable def p28_chunk_1023 : DagTree := p28_sub_1022

private noncomputable def p28_ent_1024 : DagTree :=
  DagTree.entry 549824759130 481088766597 1100723787808 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 481092960901, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 481092960901, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 482162508421, next0 := 1101797533728, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 482162508421, next0 := 1101797533728, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 1580600394373, next0 := 2200235419680, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763226, opp0 := 1580600394373, next0 := 2200235419680, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1025 : DagTree :=
  DagTree.entry 549824759574 481088766153 1100723787808 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828953878, opp0 := 481088770249, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828953878, opp0 := 481088770249, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 481092960457, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 481092960457, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 482162507977, next0 := 1101797533728, footprint := 72, threats := ⟨206159216640, 2891904, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 482162507977, next0 := 1101797533728, footprint := 55, threats := ⟨3271569603, 5363551, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 1580600393929, next0 := 2200235419680, footprint := 40, threats := ⟨3222011904, 794752, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763670, opp0 := 1580600393929, next0 := 2200235419680, footprint := 87, threats := ⟨206208774339, 7460703, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1026 : DagTree := DagTree.split p28_ent_1024 1650548546938 p28_ent_1025

private noncomputable def p28_ent_1027 : DagTree :=
  DagTree.entry 549824759626 481088766101 1100723787808 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 481092960405, next0 := 1100727986208, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 481092960405, next0 := 1100727986208, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 482162507925, next0 := 1101797533728, footprint := 72, threats := ⟨206159216640, 2891904, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 482162507925, next0 := 1101797533728, footprint := 55, threats := ⟨3271569603, 5363551, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 1580600393877, next0 := 2200235419680, footprint := 40, threats := ⟨3222011904, 794752, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824763722, opp0 := 1580600393877, next0 := 2200235419680, footprint := 87, threats := ⟨206208774339, 7460703, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1028 : DagTree :=
  DagTree.entry 549824778894 481088774481 1100723815456 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828973198, opp0 := 481088775505, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828973198, opp0 := 481088775505, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 481092968785, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 481092968785, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 482162516305, next0 := 1101797558304, footprint := 72, threats := ⟨206159216640, 794624, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 482162516305, next0 := 1101797558304, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 1580600402257, next0 := 2200235444256, footprint := 40, threats := ⟨3222011904, 827392, 8256, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824779918, opp0 := 1580600402257, next0 := 2200235444256, footprint := 87, threats := ⟨206208774339, 7428063, 790659, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1029 : DagTree := DagTree.split p28_ent_1027 1650548547434 p28_ent_1028

private noncomputable def p28_sub_1030 : DagTree := DagTree.split p28_sub_1026 1650548547382 p28_sub_1029

private noncomputable def p28_ent_1031 : DagTree :=
  DagTree.entry 549824778954 481088774421 1100723815456 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828973258, opp0 := 481088775445, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828973258, opp0 := 481088775445, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 481092968725, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 481092968725, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 482162516245, next0 := 1101797558304, footprint := 72, threats := ⟨206159216640, 794624, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 482162516245, next0 := 1101797558304, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 1580600402197, next0 := 2200235444256, footprint := 40, threats := ⟨3222011904, 827392, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824779978, opp0 := 1580600402197, next0 := 2200235444256, footprint := 87, threats := ⟨206208774339, 7428063, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1032 : DagTree :=
  DagTree.entry 549824812186 481088774981 1100723849248 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549829006490, opp0 := 481088840517, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549829006490, opp0 := 481088840517, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 481092969285, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 481092969285, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 482162516805, next0 := 1101797656608, footprint := 72, threats := ⟨206159216640, 794624, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 482162516805, next0 := 1101797656608, footprint := 55, threats := ⟨3271569603, 7460831, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 1580600402757, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 794624, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824877722, opp0 := 1580600402757, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 7460831, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1033 : DagTree := DagTree.split p28_ent_1031 1650548594410 p28_ent_1032

private noncomputable def p28_ent_1034 : DagTree :=
  DagTree.entry 549824812234 481088774933 1100723849248 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549829006538, opp0 := 481088840469, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549829006538, opp0 := 481088840469, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 481092969237, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 481092969237, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 482162516757, next0 := 1101797656608, footprint := 72, threats := ⟨206159216640, 794624, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 482162516757, next0 := 1101797656608, footprint := 55, threats := ⟨3271569603, 7460831, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 1580600402709, next0 := 2200235542560, footprint := 40, threats := ⟨3222011904, 794624, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 549824877770, opp0 := 1580600402709, next0 := 2200235542560, footprint := 87, threats := ⟨206208774339, 7460831, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1035 : DagTree :=
  DagTree.entry 549824757966 481092960273 1100727980320 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 482166702097, next0 := 1101801722400, footprint := 68, threats := ⟨206158442496, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 482166702097, next0 := 1101801722400, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1580604588049, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758222, opp0 := 1580604588049, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1036 : DagTree :=
  DagTree.entry 549824757974 481092960265 1100727980320 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 482166702089, next0 := 1101801722400, footprint := 68, threats := ⟨206158442496, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 482166702089, next0 := 1101801722400, footprint := 59, threats := ⟨3272343747, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1580604588041, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758230, opp0 := 1580604588041, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1037 : DagTree := DagTree.split p28_ent_1035 1650552738286 p28_ent_1036

private noncomputable def p28_sub_1038 : DagTree := DagTree.split p28_ent_1034 1650548661482 p28_sub_1037

private noncomputable def p28_sub_1039 : DagTree := DagTree.split p28_sub_1033 1650548661434 p28_sub_1038

private noncomputable def p28_sub_1040 : DagTree := DagTree.split p28_sub_1030 1650548594350 p28_sub_1039

noncomputable def p28_chunk_1041 : DagTree := p28_sub_1040

noncomputable def p28_node_1042 : DagTree := DagTree.split p28_chunk_1023 1650548546934 p28_chunk_1041

noncomputable def p28_node_1043 : DagTree := DagTree.split p28_node_1005 1650520776829 p28_node_1042

noncomputable def p28_node_1044 : DagTree := DagTree.split p28_node_968 1650514580218 p28_node_1043

private noncomputable def p28_ent_1045 : DagTree :=
  DagTree.entry 549824757978 481092960261 1100727980320 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 482166702085, next0 := 1101801722400, footprint := 68, threats := ⟨206158442496, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 482166702085, next0 := 1101801722400, footprint := 59, threats := ⟨3272343747, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1580604588037, next0 := 2200239608352, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824758234, opp0 := 1580604588037, next0 := 2200239608352, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1046 : DagTree :=
  DagTree.entry 549824762062 481092960529 1100727984672 [(2, .toTable 1)]

private noncomputable def p28_sub_1047 : DagTree := DagTree.split p28_ent_1045 1650552738298 p28_ent_1046

private noncomputable def p28_ent_1048 : DagTree :=
  DagTree.entry 549824762070 481092960521 1100727984672 [(2, .toTable 2)]

private noncomputable def p28_ent_1049 : DagTree :=
  DagTree.entry 549824762074 481092960517 1100727984672 [(2, .toTable 1)]

private noncomputable def p28_sub_1050 : DagTree := DagTree.split p28_ent_1048 1650552746742 p28_ent_1049

private noncomputable def p28_sub_1051 : DagTree := DagTree.split p28_sub_1047 1650552746734 p28_sub_1050

private noncomputable def p28_ent_1052 : DagTree :=
  DagTree.entry 549824762574 481092968721 1100727993376 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 481092969745, next0 := 1100728010784, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 481092969745, next0 := 1100728010784, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 1580604596497, next0 := 2200239637536, footprint := 34, threats := ⟨3221225664, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 549824778958, opp0 := 1580604596497, next0 := 2200239637536, footprint := 93, threats := ⟨206209560579, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1053 : DagTree :=
  DagTree.entry 549824762586 481092968709 1100727993376 [(2, .toTable 2)]

private noncomputable def p28_sub_1054 : DagTree := DagTree.split p28_ent_1052 1650552755950 p28_ent_1053

private noncomputable def p28_ent_1055 : DagTree :=
  DagTree.entry 549824778454 481092968713 1100728009248 [(1, .toTable 2)]

private noncomputable def p28_ent_1056 : DagTree :=
  DagTree.entry 549824779482 481092969221 1100728010784 [(2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 482166711045, next0 := 1101801785376, footprint := 68, threats := ⟨206158442496, 512, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 482166711045, next0 := 1101801785376, footprint := 59, threats := ⟨3272343747, 8254943, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1580604596997, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 33280, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824812250, opp0 := 1580604596997, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 8222175, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1057 : DagTree := DagTree.split p28_ent_1055 1650552787702 p28_ent_1056

private noncomputable def p28_sub_1058 : DagTree := DagTree.split p28_sub_1054 1650552755962 p28_sub_1057

private noncomputable def p28_sub_1059 : DagTree := DagTree.split p28_sub_1051 1650552746746 p28_sub_1058

noncomputable def p28_chunk_1060 : DagTree := p28_sub_1059

private noncomputable def p28_ent_1061 : DagTree :=
  DagTree.entry 549824795354 481092985093 1100728042528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824860890, opp0 := 481092986117, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824860890, opp0 := 481092986117, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 481093050629, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 481093050629, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 482166726917, next0 := 1101801785376, footprint := 68, threats := ⟨206158442496, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 482166726917, next0 := 1101801785376, footprint := 59, threats := ⟨3272343747, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 1580604612869, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 32768, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824796378, opp0 := 1580604612869, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 8222687, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1062 : DagTree :=
  DagTree.entry 549824811222 481092969225 1100728042528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824876758, opp0 := 481092970249, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824876758, opp0 := 481092970249, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 481093034761, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 481093034761, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 482166711049, next0 := 1101801785376, footprint := 68, threats := ⟨206158442496, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 482166711049, next0 := 1101801785376, footprint := 59, threats := ⟨3272343747, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580604597001, next0 := 2200239671328, footprint := 36, threats := ⟨3221237760, 33288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 549824812246, opp0 := 1580604597001, next0 := 2200239671328, footprint := 91, threats := ⟨206209548483, 8222167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1063 : DagTree := DagTree.split p28_ent_1061 1650552837882 p28_ent_1062

private noncomputable def p28_ent_1064 : DagTree :=
  DagTree.entry 549843165194 481070485573 1100723912848 [(0, .toTable 1), (3, .toTable 0), (4, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p28_ent_1065 : DagTree :=
  DagTree.entry 549843165322 481070485589 1100723912992 []

private noncomputable def p28_sub_1066 : DagTree := DagTree.split p28_ent_1064 1650567078042 p28_ent_1065

private noncomputable def p28_sub_1067 : DagTree := DagTree.split p28_sub_1063 1650552853750 p28_sub_1066

private noncomputable def p28_ent_1068 : DagTree :=
  DagTree.entry 549843165206 481074679881 1100728107168 [(4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p28_ent_1069 : DagTree :=
  DagTree.entry 549843165210 481074679877 1100728107168 [(4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p28_sub_1070 : DagTree := DagTree.split p28_ent_1068 1650571272374 p28_ent_1069

private noncomputable def p28_ent_1071 : DagTree :=
  DagTree.entry 549845737747 481071993548 1100727993376 []

private noncomputable def p28_ent_1072 : DagTree :=
  DagTree.entry 549859889292 481053646915 1100723798288 [(0, .toTable 1), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p28_ent_1073 : DagTree :=
  DagTree.entry 549859889548 481053646931 1100723798560 [(2, .toTable 1)]

private noncomputable def p28_sub_1074 : DagTree := DagTree.split p28_ent_1072 1650583687580 p28_ent_1073

private noncomputable def p28_sub_1075 : DagTree := DagTree.split p28_ent_1071 1650573731123 p28_sub_1074

private noncomputable def p28_sub_1076 : DagTree := DagTree.split p28_sub_1070 1650571272378 p28_sub_1075

private noncomputable def p28_sub_1077 : DagTree := DagTree.split p28_sub_1067 1650567078314 p28_sub_1076

noncomputable def p28_chunk_1078 : DagTree := p28_sub_1077

noncomputable def p28_node_1079 : DagTree := DagTree.split p28_chunk_1060 1650552790266 p28_chunk_1078

private noncomputable def p28_ent_1080 : DagTree :=
  DagTree.entry 549859890060 481053663315 1100723815456 []

private noncomputable def p28_ent_1081 : DagTree :=
  DagTree.entry 549859897428 481053687819 1100723847328 [(4, .toTable 2)]

private noncomputable def p28_sub_1082 : DagTree := DagTree.split p28_ent_1080 1650583705516 p28_ent_1081

private noncomputable def p28_ent_1083 : DagTree :=
  DagTree.entry 549859922060 481053663299 1100723847440 [(5, .toTable 0)]

private noncomputable def p28_ent_1084 : DagTree :=
  DagTree.entry 549859889308 481057841219 1100727992608 [(1, .toTable 4), (2, .toTable 2), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p28_sub_1085 : DagTree := DagTree.split p28_ent_1083 1650583769500 p28_ent_1084

private noncomputable def p28_sub_1086 : DagTree := DagTree.split p28_sub_1082 1650583744756 p28_sub_1085

private noncomputable def p28_ent_1087 : DagTree :=
  DagTree.entry 549859897430 481057882249 1100728041760 [(4, .toTable 2)]

private noncomputable def p28_ent_1088 : DagTree :=
  DagTree.entry 549859922076 481057857603 1100728041760 [(5, .toTable 5)]

private noncomputable def p28_sub_1089 : DagTree := DagTree.split p28_ent_1087 1650587939190 p28_ent_1088

private noncomputable def p28_ent_1090 : DagTree :=
  DagTree.entry 549790699738 481254973445 1100855935264 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_ent_1091 : DagTree :=
  DagTree.entry 549790700238 481254973713 1100855936032 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p28_ent_1092 : DagTree :=
  DagTree.entry 549790700250 481254973701 1100855936032 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 2)]

private noncomputable def p28_sub_1093 : DagTree := DagTree.split p28_ent_1091 1650646636270 p28_ent_1092

private noncomputable def p28_sub_1094 : DagTree := DagTree.split p28_ent_1090 1650646635002 p28_sub_1093

private noncomputable def p28_sub_1095 : DagTree := DagTree.split p28_sub_1089 1650587963836 p28_sub_1094

private noncomputable def p28_sub_1096 : DagTree := DagTree.split p28_sub_1086 1650587881916 p28_sub_1095

noncomputable def p28_chunk_1097 : DagTree := p28_sub_1096

private noncomputable def p28_ent_1098 : DagTree :=
  DagTree.entry 549790733006 481254974737 1100855969824 []

private noncomputable def p28_ent_1099 : DagTree :=
  DagTree.entry 549790733018 481254974725 1100855969824 []

private noncomputable def p28_sub_1100 : DagTree := DagTree.split p28_ent_1098 1650646702830 p28_ent_1099

private noncomputable def p28_ent_1101 : DagTree :=
  DagTree.entry 549790699994 481257070597 1100858032672 [(1, .toTable 2)]

private noncomputable def p28_ent_1102 : DagTree :=
  DagTree.entry 549790732762 481257071109 1100858065952 []

private noncomputable def p28_sub_1103 : DagTree := DagTree.split p28_ent_1101 1650648732666 p28_ent_1102

private noncomputable def p28_sub_1104 : DagTree := DagTree.split p28_sub_1100 1650646702842 p28_sub_1103

private noncomputable def p28_ent_1105 : DagTree :=
  DagTree.entry 549790733006 481257070865 1100858065952 []

private noncomputable def p28_ent_1106 : DagTree :=
  DagTree.entry 549790733018 481257070853 1100858065952 []

private noncomputable def p28_sub_1107 : DagTree := DagTree.split p28_ent_1105 1650648798958 p28_ent_1106

private noncomputable def p28_ent_1108 : DagTree :=
  DagTree.entry 549792788508 481254965251 1100858015840 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p28_ent_1109 : DagTree :=
  DagTree.entry 549792788572 481254981635 1100858032288 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550061224028, opp0 := 481259175939, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550061224028, opp0 := 481259175939, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 481523417091, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 481523417091, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 1580766609411, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 524288, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549796982876, opp0 := 1580766609411, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 7731167, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1110 : DagTree :=
  DagTree.entry 549792796886 481254973705 1100858032672 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991190, opp0 := 481523409161, next0 := 1101130662432, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991190, opp0 := 481523409161, next0 := 1101130662432, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1111 : DagTree := DagTree.split p28_ent_1109 1650650820860 p28_ent_1110

private noncomputable def p28_sub_1112 : DagTree := DagTree.split p28_ent_1108 1650650804348 p28_sub_1111

private noncomputable def p28_sub_1113 : DagTree := DagTree.split p28_sub_1107 1650648798970 p28_sub_1112

private noncomputable def p28_sub_1114 : DagTree := DagTree.split p28_sub_1104 1650648798714 p28_sub_1113

noncomputable def p28_chunk_1115 : DagTree := p28_sub_1114

noncomputable def p28_node_1116 : DagTree := DagTree.split p28_chunk_1097 1650646636282 p28_chunk_1115

noncomputable def p28_node_1117 : DagTree := DagTree.split p28_node_1079 1650583688108 p28_node_1116

private noncomputable def p28_ent_1118 : DagTree :=
  DagTree.entry 549792797398 481254974729 1100858034208 [(4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549796991702, opp0 := 481523410185, next0 := 1101130663968, footprint := 96, threats := ⟨209379655680, 0, 524288, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549796991702, opp0 := 481523410185, next0 := 1101130663968, footprint := 31, threats := ⟨51130563, 8255455, 274627, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1119 : DagTree :=
  DagTree.entry 549792796890 481255006213 1100858065184 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_sub_1120 : DagTree := DagTree.split p28_ent_1118 1650650831606 p28_ent_1119

private noncomputable def p28_ent_1121 : DagTree :=
  DagTree.entry 549792797390 481255006481 1100858065952 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_1122 : DagTree :=
  DagTree.entry 549792797402 481255006469 1100858065952 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_sub_1123 : DagTree := DagTree.split p28_ent_1121 1650650863342 p28_ent_1122

private noncomputable def p28_sub_1124 : DagTree := DagTree.split p28_sub_1120 1650650862074 p28_sub_1123

private noncomputable def p28_ent_1125 : DagTree :=
  DagTree.entry 549792800797 481255002114 1100858064992 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 1)]

private noncomputable def p28_ent_1126 : DagTree :=
  DagTree.entry 549792800861 481255067650 1100858130592 []

private noncomputable def p28_sub_1127 : DagTree := DagTree.split p28_ent_1125 1650650865789 p28_ent_1126

private noncomputable def p28_ent_1128 : DagTree :=
  DagTree.entry 549792776279 481259159560 1100862197920 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550061211735, opp0 := 481259163656, next0 := 1101130637472, footprint := 96, threats := ⟨209379655680, 0, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550061211735, opp0 := 481259163656, next0 := 1101130637472, footprint := 31, threats := ⟨51130563, 8255455, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1129 : DagTree :=
  DagTree.entry 549792780317 481259159554 1100862201952 [(1, .toTable 1)]

private noncomputable def p28_ent_1130 : DagTree :=
  DagTree.entry 549792780445 481259159618 1100862202144 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550061215901, opp0 := 481259159874, next0 := 1101130637856, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550061215901, opp0 := 481259159874, next0 := 1101130637856, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 481527595074, next0 := 1101130637856, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 481527595074, next0 := 1101130637856, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 482332901442, next0 := 1101935944224, footprint := 80, threats := ⟨206208761856, 532480, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 482332901442, next0 := 1101935944224, footprint := 47, threats := ⟨3222024387, 7722975, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 1580770787394, next0 := 2200373830176, footprint := 48, threats := ⟨3271557120, 4726784, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792780701, opp0 := 1580770787394, next0 := 2200373830176, footprint := 79, threats := ⟨206159229123, 3528671, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1131 : DagTree := DagTree.split p28_ent_1129 1650654982269 p28_ent_1130

private noncomputable def p28_sub_1132 : DagTree := DagTree.split p28_ent_1128 1650654974199 p28_sub_1131

private noncomputable def p28_sub_1133 : DagTree := DagTree.split p28_sub_1127 1650650931453 p28_sub_1132

private noncomputable def p28_sub_1134 : DagTree := DagTree.split p28_sub_1124 1650650863354 p28_sub_1133

noncomputable def p28_chunk_1135 : DagTree := p28_sub_1134

private noncomputable def p28_ent_1136 : DagTree :=
  DagTree.entry 549792788572 481259159555 1100862210208 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550061224028, opp0 := 481259175939, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 0, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550061224028, opp0 := 481259175939, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 8255455, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 481527595011, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 4194304, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 481527595011, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 4061151, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 482332901379, next0 := 1101935968416, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 482332901379, next0 := 1101935968416, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1580770787331, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 524288, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792804956, opp0 := 1580770787331, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 274627, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1137 : DagTree :=
  DagTree.entry 549792800791 481259163656 1100862226528 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 481527599112, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 481527599112, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 482332905480, next0 := 1101935968416, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 482332905480, next0 := 1101935968416, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 1580770791432, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792800855, opp0 := 1580770791432, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1138 : DagTree := DagTree.split p28_ent_1136 1650654998780 p28_ent_1137

private noncomputable def p28_ent_1139 : DagTree :=
  DagTree.entry 549792800795 481259163652 1100862226528 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 481527599108, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 481527599108, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 482332905476, next0 := 1101935968416, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 482332905476, next0 := 1101935968416, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 1580770791428, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792800859, opp0 := 1580770791428, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1140 : DagTree :=
  DagTree.entry 549792800797 481259163650 1100862226528 [(2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 481527599106, next0 := 1101130662048, footprint := 96, threats := ⟨209379655680, 4194304, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 481527599106, next0 := 1101130662048, footprint := 31, threats := ⟨51130563, 4061151, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 482332905474, next0 := 1101935968416, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 482332905474, next0 := 1101935968416, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 1580770791426, next0 := 2200373854368, footprint := 48, threats := ⟨3271557120, 4718592, 528384, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549792800861, opp0 := 1580770791426, next0 := 2200373854368, footprint := 79, threats := ⟨206159229123, 3536863, 270531, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1141 : DagTree := DagTree.split p28_ent_1139 1650655027323 p28_ent_1140

private noncomputable def p28_sub_1142 : DagTree := DagTree.split p28_sub_1138 1650655027319 p28_sub_1141

private noncomputable def p28_ent_1143 : DagTree :=
  DagTree.entry 549792800855 481259196424 1100862259360 []

private noncomputable def p28_ent_1144 : DagTree :=
  DagTree.entry 549792800859 481259196420 1100862259360 []

private noncomputable def p28_sub_1145 : DagTree := DagTree.split p28_ent_1143 1650655060215 p28_ent_1144

private noncomputable def p28_ent_1146 : DagTree :=
  DagTree.entry 549792800861 481259196418 1100862259360 []

private noncomputable def p28_ent_1147 : DagTree :=
  DagTree.entry 549809578058 481238224901 1100858065040 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 5 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p28_ent_1148 : DagTree :=
  DagTree.entry 549813772366 481238225297 1100862259744 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 481238290833, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550082207822, opp0 := 481238290833, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 481506660753, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 481506660753, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 1580749853073, next0 := 2200373953056, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813837902, opp0 := 1580749853073, next0 := 2200373953056, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1149 : DagTree := DagTree.split p28_ent_1147 1650667643098 p28_ent_1148

private noncomputable def p28_sub_1150 : DagTree := DagTree.split p28_ent_1146 1650655060221 p28_sub_1149

private noncomputable def p28_sub_1151 : DagTree := DagTree.split p28_sub_1145 1650655060219 p28_sub_1150

private noncomputable def p28_sub_1152 : DagTree := DagTree.split p28_sub_1142 1650655027325 p28_sub_1151

noncomputable def p28_chunk_1153 : DagTree := p28_sub_1152

noncomputable def p28_node_1154 : DagTree := DagTree.split p28_chunk_1135 1650654982589 p28_chunk_1153

private noncomputable def p28_ent_1155 : DagTree :=
  DagTree.entry 549813773390 481238225809 1100862261280 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550082208846, opp0 := 481238291345, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550082208846, opp0 := 481238291345, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 481506661265, next0 := 1101130762272, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 481506661265, next0 := 1101130762272, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 482311967633, next0 := 1101936068640, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 482311967633, next0 := 1101936068640, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 1580749853585, next0 := 2200373954592, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813838926, opp0 := 1580749853585, next0 := 2200373954592, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1156 : DagTree :=
  DagTree.entry 549813772309 481238290442 1100862324832 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 481506725898, next0 := 1101130760352, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 481506725898, next0 := 1101130760352, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 482312032266, next0 := 1101936066720, footprint := 80, threats := ⟨206208761856, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 482312032266, next0 := 1101936066720, footprint := 47, threats := ⟨3222024387, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 1580749918218, next0 := 2200373952672, footprint := 48, threats := ⟨3271557120, 524288, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549813772373, opp0 := 1580749918218, next0 := 2200373952672, footprint := 79, threats := ⟨206159229123, 7731167, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_sub_1157 : DagTree := DagTree.split p28_ent_1155 1650676034670 p28_ent_1156

private noncomputable def p28_ent_1158 : DagTree :=
  DagTree.entry 549824757911 481222983752 1100858003744 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_1159 : DagTree :=
  DagTree.entry 549824757915 481222983748 1100858003744 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_sub_1160 : DagTree := DagTree.split p28_ent_1158 1650682761655 p28_ent_1159

private noncomputable def p28_sub_1161 : DagTree := DagTree.split p28_sub_1157 1650676097141 p28_sub_1160

private noncomputable def p28_ent_1162 : DagTree :=
  DagTree.entry 549824757966 481222983697 1100858003744 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_1163 : DagTree :=
  DagTree.entry 549824757974 481222983689 1100858003744 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_sub_1164 : DagTree := DagTree.split p28_ent_1162 1650682761710 p28_ent_1163

private noncomputable def p28_ent_1165 : DagTree :=
  DagTree.entry 549824757978 481222983685 1100858003744 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p28_ent_1166 : DagTree :=
  DagTree.entry 549824758551 481222983880 1100858004512 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_ent_1167 : DagTree :=
  DagTree.entry 549824758555 481222983876 1100858004512 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_sub_1168 : DagTree := DagTree.split p28_ent_1166 1650682763063 p28_ent_1167

private noncomputable def p28_sub_1169 : DagTree := DagTree.split p28_ent_1165 1650682761722 p28_sub_1168

private noncomputable def p28_sub_1170 : DagTree := DagTree.split p28_sub_1164 1650682761718 p28_sub_1169

private noncomputable def p28_sub_1171 : DagTree := DagTree.split p28_sub_1161 1650682761659 p28_sub_1170

noncomputable def p28_chunk_1172 : DagTree := p28_sub_1171

private noncomputable def p28_ent_1173 : DagTree :=
  DagTree.entry 549824758614 481222983817 1100858004512 [(1, .toTable 2), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_ent_1174 : DagTree :=
  DagTree.entry 549824758618 481222983813 1100858004512 [(1, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p28_sub_1175 : DagTree := DagTree.split p28_ent_1173 1650682763126 p28_ent_1174

private noncomputable def p28_ent_1176 : DagTree :=
  DagTree.entry 549824762007 481222984008 1100858008096 [(2, .toTable 2)]

private noncomputable def p28_ent_1177 : DagTree :=
  DagTree.entry 549824762011 481222984004 1100858008096 [(2, .toTable 2)]

private noncomputable def p28_sub_1178 : DagTree := DagTree.split p28_ent_1176 1650682770103 p28_ent_1177

private noncomputable def p28_sub_1179 : DagTree := DagTree.split p28_sub_1175 1650682763130 p28_sub_1178

private noncomputable def p28_ent_1180 : DagTree :=
  DagTree.entry 549824762062 481222983953 1100858008096 [(2, .toTable 2)]

private noncomputable def p28_ent_1181 : DagTree :=
  DagTree.entry 549824762070 481222983945 1100858008096 [(2, .toTable 2)]

private noncomputable def p28_sub_1182 : DagTree := DagTree.split p28_ent_1180 1650682770158 p28_ent_1181

private noncomputable def p28_ent_1183 : DagTree :=
  DagTree.entry 549824762074 481222983941 1100858008096 [(2, .toTable 2)]

private noncomputable def p28_ent_1184 : DagTree :=
  DagTree.entry 549824762647 481222984904 1100858009632 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 550093198103, opp0 := 481227179208, next0 := 1101130639392, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 550093198103, opp0 := 481227179208, next0 := 1101130639392, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 481491420360, next0 := 1101130639392, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 481491420360, next0 := 1101130639392, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 482296726728, next0 := 1101935945760, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 482296726728, next0 := 1101935945760, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 1580734612680, next0 := 2200373831712, footprint := 48, threats := ⟨3271557120, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 549828956951, opp0 := 1580734612680, next0 := 2200373831712, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p28_ent_1185 : DagTree :=
  DagTree.entry 549824762651 481222984900 1100858009632 []

private noncomputable def p28_sub_1186 : DagTree := DagTree.split p28_ent_1184 1650682772279 p28_ent_1185

private noncomputable def p28_sub_1187 : DagTree := DagTree.split p28_ent_1183 1650682770170 p28_sub_1186

private noncomputable def p28_sub_1188 : DagTree := DagTree.split p28_sub_1182 1650682770166 p28_sub_1187

private noncomputable def p28_sub_1189 : DagTree := DagTree.split p28_sub_1179 1650682770107 p28_sub_1188

noncomputable def p28_chunk_1190 : DagTree := p28_sub_1189

noncomputable def p28_node_1191 : DagTree := DagTree.split p28_chunk_1172 1650682763067 p28_chunk_1190

noncomputable def p28_node_1192 : DagTree := DagTree.split p28_node_1154 1650676032110 p28_node_1191

noncomputable def p28_node_1193 : DagTree := DagTree.split p28_node_1117 1650650829558 p28_node_1192

noncomputable def p28_node_1194 : DagTree := DagTree.split p28_node_1044 1650552738294 p28_node_1193

noncomputable def p28_node_1195 : DagTree := DagTree.split p28_node_895 1650449126266 p28_node_1194

noncomputable def p28_node_1196 : DagTree := DagTree.split p28_node_596 1650364173495 p28_node_1195

noncomputable def part_28 : DagTree := p28_node_1196

end LeanC4PL.Exports.B7x5Draw1
