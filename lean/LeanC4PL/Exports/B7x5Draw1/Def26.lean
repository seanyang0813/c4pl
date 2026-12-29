import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p26_ent_0 : DagTree :=
  DagTree.entry 276139630616 208377778183 554327670880 [(1, .toTable 2)]

private noncomputable def p26_ent_1 : DagTree :=
  DagTree.entry 276139696152 208377778247 554327736480 [(4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 284729630744, opp0 := 212672745543, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 284729630744, opp0 := 212672745543, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p26_sub_2 : DagTree := DagTree.split p26_ent_0 830467301496 p26_ent_1

private noncomputable def p26_ent_3 : DagTree :=
  DagTree.entry 276127031438 208658764113 554596057632 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 65))), (6, .toTable 1)]

private noncomputable def p26_ent_4 : DagTree :=
  DagTree.entry 276127047822 208658764625 554596074528 [(2, .toTable 6)]

private noncomputable def p26_sub_5 : DagTree := DagTree.split p26_ent_3 830723089070 p26_ent_4

private noncomputable def p26_sub_6 : DagTree := DagTree.split p26_sub_2 830467432632 p26_sub_5

private noncomputable def p26_ent_7 : DagTree :=
  DagTree.entry 276278042632 208507801607 554596106320 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276278108168, opp0 := 208507801623, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 276278108168, opp0 := 208507801623, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276278042648, opp0 := 208507867143, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 276278042648, opp0 := 208507867143, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toMirror 6)]

private noncomputable def p26_ent_8 : DagTree :=
  DagTree.entry 276278042696 208507801735 554596106512 [(1, .toMirror 6)]

private noncomputable def p26_sub_9 : DagTree := DagTree.split p26_ent_7 830874148952 p26_ent_8

private noncomputable def p26_ent_10 : DagTree :=
  DagTree.entry 277028824142 207232734097 554071820320 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277033018446, opp0 := 207232799633, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277033018446, opp0 := 207232799633, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 207236928401, next0 := 554076080160, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 207236928401, next0 := 554076080160, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 207249511313, next0 := 554088663072, footprint := 40, threats := ⟨3222011904, 790528, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 207249511313, next0 := 554088663072, footprint := 87, threats := ⟨206208774339, 7464927, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 211527701393, next0 := 558366853152, footprint := 24, threats := ⟨51118080, 2396672, 266240, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277028889678, opp0 := 211527701393, next0 := 558366853152, footprint := 103, threats := ⟨209379668163, 5858783, 532675, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p26_ent_11 : DagTree :=
  DagTree.entry 277048217741 207234312018 554092791840 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 285638152333, opp0 := 211529279314, next0 := 566977693728, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 285638152333, opp0 := 211529279314, next0 := 566977693728, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990125906, next0 := 1108143573024, footprint := 68, threats := ⟨206158442496, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 281343185037, opp0 := 756990125906, next0 := 1108143573024, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_12 : DagTree := DagTree.split p26_ent_10 831100644462 p26_ent_11

private noncomputable def p26_sub_13 : DagTree := DagTree.split p26_sub_9 830874149208 p26_sub_12

private noncomputable def p26_sub_14 : DagTree := DagTree.split p26_sub_6 830723122350 p26_sub_13

noncomputable def p26_chunk_15 : DagTree := p26_sub_14

private noncomputable def p26_ent_16 : DagTree :=
  DagTree.entry 277048217741 207267865426 554126345248 [(1, .toTable 5), (2, .toTable 1), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p26_ent_17 : DagTree :=
  DagTree.entry 277048218765 207267930962 554126411808 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p26_sub_18 : DagTree := DagTree.split p26_ent_16 831174562989 p26_ent_17

private noncomputable def p26_ent_19 : DagTree :=
  DagTree.entry 277161443406 207351709713 554323415200 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 207355904017, next0 := 554327613600, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 207355904017, next0 := 554327613600, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 207620145169, next0 := 554591854752, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 207620145169, next0 := 554591854752, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 211646677009, next0 := 558618386592, footprint := 24, threats := ⟨51118080, 2392192, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161447502, opp0 := 211646677009, next0 := 558618386592, footprint := 103, threats := ⟨209379668163, 5863263, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p26_ent_20 : DagTree :=
  DagTree.entry 277161443662 207351709841 554323415584 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 207355904145, next0 := 554327613984, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 207355904145, next0 := 554327613984, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 207620145297, next0 := 554591855136, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 207620145297, next0 := 554591855136, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 211646677137, next0 := 558618386976, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161447758, opp0 := 211646677137, next0 := 558618386976, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_sub_21 : DagTree := DagTree.split p26_ent_19 831484858606 p26_ent_20

private noncomputable def p26_sub_22 : DagTree := DagTree.split p26_sub_18 831174630573 p26_sub_21

private noncomputable def p26_ent_23 : DagTree :=
  DagTree.entry 277161444686 207351710353 554323417120 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 207355904657, next0 := 554327615520, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 207355904657, next0 := 554327615520, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 207620145809, next0 := 554591856672, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 207620145809, next0 := 554591856672, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 211646677649, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161448782, opp0 := 211646677649, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p26_ent_24 : DagTree :=
  DagTree.entry 277161444954 207351710085 554323417120 [(3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 207355904389, next0 := 554327615520, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 207355904389, next0 := 554327615520, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 207620145541, next0 := 554591856672, footprint := 40, threats := ⟨3222011904, 794752, 262144, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 207620145541, next0 := 554591856672, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 211646677381, next0 := 558618388512, footprint := 24, threats := ⟨51118080, 2359424, 262144, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277161449050, opp0 := 211646677381, next0 := 558618388512, footprint := 103, threats := ⟨209379668163, 5896031, 536771, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p26_sub_25 : DagTree := DagTree.split p26_ent_23 831484861806 p26_ent_24

private noncomputable def p26_ent_26 : DagTree :=
  DagTree.entry 277161492507 207355916292 554327670880 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161558043, opp0 := 207355916356, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161558043, opp0 := 207355916356, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 207355981828, next0 := 554327736480, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 207355981828, next0 := 554327736480, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 207624351748, next0 := 554596106400, footprint := 36, threats := ⟨3221237760, 65536, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 207624351748, next0 := 554596106400, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 211650883588, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 2130432, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 277161492571, opp0 := 211650883588, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_27 : DagTree :=
  DagTree.entry 277161492635 207355916356 554327671072 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 207355981892, next0 := 554327736864, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 207355981892, next0 := 554327736864, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 207624351812, next0 := 554596106784, footprint := 36, threats := ⟨3221237760, 65536, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 207624351812, next0 := 554596106784, footprint := 91, threats := ⟨206209548483, 8189919, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 211650883652, next0 := 558622638624, footprint := 20, threats := ⟨50343936, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 277161492891, opp0 := 211650883652, next0 := 558622638624, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p26_ent_28 : DagTree :=
  DagTree.entry 277165637718 207620145161 554596044960 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165637974, opp0 := 207620145289, next0 := 554596045344, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165637974, opp0 := 207620145289, next0 := 554596045344, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165637846, opp0 := 211915112457, next0 := 558891012384, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 277165637846, opp0 := 211915112457, next0 := 558891012384, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_29 : DagTree := DagTree.split p26_ent_27 831489163707 p26_ent_28

private noncomputable def p26_sub_30 : DagTree := DagTree.split p26_ent_26 831489163387 p26_sub_29

private noncomputable def p26_sub_31 : DagTree := DagTree.split p26_sub_25 831484862074 p26_sub_30

private noncomputable def p26_sub_32 : DagTree := DagTree.split p26_sub_22 831484859246 p26_sub_31

noncomputable def p26_chunk_33 : DagTree := p26_sub_32

noncomputable def p26_node_34 : DagTree := DagTree.split p26_chunk_15 831141009581 p26_chunk_33

private noncomputable def p26_ent_35 : DagTree :=
  DagTree.entry 277165638411 207620145348 554596045840 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165639435, opp0 := 207620145364, next0 := 554596046880, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165639435, opp0 := 207620145364, next0 := 554596046880, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165638427, opp0 := 207620146372, next0 := 554596046880, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277165638427, opp0 := 207620146372, next0 := 554596046880, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277165638427, opp0 := 211915112644, next0 := 558891013152, footprint := 6, threats := ⟨12480, 0, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 277165638427, opp0 := 211915112644, next0 := 558891013152, footprint := 121, threats := ⟨209430773763, 8255455, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p26_ent_36 : DagTree :=
  DagTree.entry 277381177352 207400538119 554591977552 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277385371656, opp0 := 211695505415, next0 := 558891139152, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 277385371656, opp0 := 211695505415, next0 := 558891139152, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_37 : DagTree := DagTree.split p26_ent_35 831761684251 p26_ent_36

private noncomputable def p26_ent_38 : DagTree :=
  DagTree.entry 277429878870 207355904009 554596044960 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277429879126, opp0 := 207355904137, next0 := 554596045344, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 277429879126, opp0 := 207355904137, next0 := 554596045344, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277429878998, opp0 := 211650871305, next0 := 558891012384, footprint := 6, threats := ⟨12480, 8, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 277429878998, opp0 := 211650871305, next0 := 558891012384, footprint := 121, threats := ⟨209430773763, 8255447, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_39 : DagTree :=
  DagTree.entry 278100989070 206210900817 554122151968 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p26_sub_40 : DagTree := DagTree.split p26_ent_38 832025923830 p26_ent_39

private noncomputable def p26_sub_41 : DagTree := DagTree.split p26_sub_37 831973154904 p26_sub_40

private noncomputable def p26_ent_42 : DagTree :=
  DagTree.entry 278101054606 206215095121 554126411808 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272334, opp0 := 206282203985, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278235272334, opp0 := 206282203985, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p26_ent_43 : DagTree :=
  DagTree.entry 278101054618 206215095109 554126411808 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272346, opp0 := 206282203973, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278235272346, opp0 := 206282203973, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p26_sub_44 : DagTree := DagTree.split p26_ent_42 832227466414 p26_ent_43

private noncomputable def p26_ent_45 : DagTree :=
  DagTree.entry 278101054666 206215095061 554126411808 [(4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278235272394, opp0 := 206282203925, next0 := 554327738400, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278235272394, opp0 := 206282203925, next0 := 554327738400, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p26_ent_46 : DagTree :=
  DagTree.entry 278105183374 206210966353 554126411808 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p26_ent_47 : DagTree :=
  DagTree.entry 278134526227 206248608460 554193396768 [(2, .toTable 5)]

private noncomputable def p26_sub_48 : DagTree := DagTree.split p26_ent_46 832231595182 p26_ent_47

private noncomputable def p26_sub_49 : DagTree := DagTree.split p26_ent_45 832227466474 p26_sub_48

private noncomputable def p26_sub_50 : DagTree := DagTree.split p26_sub_44 832227466426 p26_sub_49

private noncomputable def p26_sub_51 : DagTree := DagTree.split p26_sub_41 832223141038 p26_sub_50

noncomputable def p26_chunk_52 : DagTree := p26_sub_51

private noncomputable def p26_ent_53 : DagTree :=
  DagTree.entry 278172275862 206613521225 554596059168 []

private noncomputable def p26_ent_54 : DagTree :=
  DagTree.entry 278268236486 206517608713 554596107280 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 206517608729, next0 := 554596108320, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 206517608729, next0 := 554596108320, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268302022, opp0 := 206517609737, next0 := 554596173840, footprint := 33, threats := ⟨3221225475, 0, 2, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 278268302022, opp0 := 206517609737, next0 := 554596173840, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 206517674249, next0 := 554596173840, footprint := 33, threats := ⟨3221225475, 65536, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 206517674249, next0 := 554596173840, footprint := 94, threats := ⟨206209560768, 8189919, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210812576009, next0 := 558891074592, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210812576009, next0 := 558891074592, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p26_sub_55 : DagTree := DagTree.split p26_ent_53 832768335030 p26_ent_54

private noncomputable def p26_ent_56 : DagTree :=
  DagTree.entry 275971366924 212635553795 558417182800 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212635553811, next0 := 558421377120, footprint := 18, threats := ⟨50331840, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212635553811, next0 := 558421377120, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212635553859, next0 := 558421377168, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212635553859, next0 := 558421377168, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275971366940, opp0 := 212639748099, next0 := 558421377120, footprint := 18, threats := ⟨50331840, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 275971366940, opp0 := 212639748099, next0 := 558421377120, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212702662659, next0 := 558488485968, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 275975561228, opp0 := 212702662659, next0 := 558488485968, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_57 : DagTree :=
  DagTree.entry 277194494426 211613688325 558618444832 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194559962, opp0 := 211613689349, next0 := 558618511392, footprint := 24, threats := ⟨51118080, 2392576, 262144, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277194559962, opp0 := 211613689349, next0 := 558618511392, footprint := 103, threats := ⟨209379668163, 5862879, 536771, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211613753861, next0 := 558618511392, footprint := 24, threats := ⟨51118080, 2392576, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211613753861, next0 := 558618511392, footprint := 103, threats := ⟨209379668163, 5862879, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211617882629, next0 := 558622640160, footprint := 20, threats := ⟨50343936, 2130432, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211617882629, next0 := 558622640160, footprint := 107, threats := ⟨209380442307, 6125023, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211882123781, next0 := 558886881312, footprint := 12, threats := ⟨798720, 282624, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 277194495450, opp0 := 211882123781, next0 := 558886881312, footprint := 115, threats := ⟨209429987523, 7972831, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 134341)))]

private noncomputable def p26_sub_58 : DagTree := DagTree.split p26_ent_56 834388549724 p26_ent_57

private noncomputable def p26_sub_59 : DagTree := DagTree.split p26_sub_55 832864343766 p26_sub_58

private noncomputable def p26_ent_60 : DagTree :=
  DagTree.entry 278268236486 210544140553 558622639120 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 210544140569, next0 := 558622640160, footprint := 20, threats := ⟨50343936, 2129920, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268237510, opp0 := 210544140569, next0 := 558622640160, footprint := 107, threats := ⟨209380442307, 6125535, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210544141577, next0 := 558622640160, footprint := 20, threats := ⟨50343936, 2130944, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210544141577, next0 := 558622640160, footprint := 107, threats := ⟨209380442307, 6124511, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210544206089, next0 := 558622704672, footprint := 18, threats := ⟨50331840, 2131592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210544206089, next0 := 558622704672, footprint := 109, threats := ⟨209380454403, 6123863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210812576009, next0 := 558891074592, footprint := 6, threats := ⟨12480, 1032, 4225, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 278268236502, opp0 := 210812576009, next0 := 558891074592, footprint := 121, threats := ⟨209430773763, 8254423, 794690, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (6, .toExpr 4 (C4Expr.staticThreat (.safePairs 32965)))]

private noncomputable def p26_ent_61 : DagTree :=
  DagTree.entry 279174758411 209385959428 558370979920 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758475, opp0 := 209385959444, next0 := 558370980000, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174758475, opp0 := 209385959444, next0 := 558370980000, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209385959492, next0 := 558370980000, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209385959492, next0 := 558370980000, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209386024964, next0 := 558371045472, footprint := 18, threats := ⟨50331840, 2098176, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209386024964, next0 := 558371045472, footprint := 109, threats := ⟨209380454403, 6157279, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209402736644, next0 := 558387757152, footprint := 6, threats := ⟨12480, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 279174758427, opp0 := 209402736644, next0 := 558387757152, footprint := 121, threats := ⟨209430773763, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p26_sub_62 : DagTree := DagTree.split p26_ent_60 836890875606 p26_ent_61

private noncomputable def p26_ent_63 : DagTree :=
  DagTree.entry 279240816348 209571561731 558622640160 [(5, .toExpr 6 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_64 : DagTree :=
  DagTree.entry 281343185037 207267866450 558421313568 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_65 : DagTree :=
  DagTree.entry 281355276998 207457101057 558622640136 [(6, .toTable 5)]

private noncomputable def p26_sub_66 : DagTree := DagTree.split p26_ent_64 839764498605 p26_ent_65

private noncomputable def p26_sub_67 : DagTree := DagTree.split p26_ent_63 837863456508 p26_sub_66

private noncomputable def p26_sub_68 : DagTree := DagTree.split p26_sub_62 837545738331 p26_sub_67

private noncomputable def p26_sub_69 : DagTree := DagTree.split p26_sub_59 835812939258 p26_sub_68

noncomputable def p26_chunk_70 : DagTree := p26_sub_69

noncomputable def p26_node_71 : DagTree := DagTree.split p26_chunk_52 832327922995 p26_chunk_70

noncomputable def p26_node_72 : DagTree := DagTree.split p26_node_34 831761682678 p26_node_71

private noncomputable def p26_ent_73 : DagTree :=
  DagTree.entry 282429493523 206248616652 558488372256 []

private noncomputable def p26_ent_74 : DagTree :=
  DagTree.entry 277194527438 220203590929 567208380448 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277198721742, opp0 := 220203656465, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277198721742, opp0 := 220203656465, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220207785233, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2629632, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220207785233, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5625823, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220472026385, next0 := 567476881440, footprint := 40, threats := ⟨3222011904, 262144, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 220472026385, next0 := 567476881440, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 237383460113, next0 := 584388315168, footprint := 24, threats := ⟨51118080, 2359296, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 277194592974, opp0 := 237383460113, next0 := 584388315168, footprint := 103, threats := ⟨209379668163, 5896159, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 98)))]

private noncomputable def p26_sub_75 : DagTree := DagTree.split p26_ent_73 840917865779 p26_ent_74

private noncomputable def p26_ent_76 : DagTree :=
  DagTree.entry 278268236494 219134075153 567212573728 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268302030, opp0 := 219134076177, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278268302030, opp0 := 219134076177, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 219134140689, next0 := 567212640288, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 219134140689, next0 := 567212640288, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 219402510609, next0 := 567481010208, footprint := 36, threats := ⟨3221237760, 65536, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 219402510609, next0 := 567481010208, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 236313944337, next0 := 584392443936, footprint := 20, threats := ⟨50343936, 2195456, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 278268237518, opp0 := 236313944337, next0 := 584392443936, footprint := 107, threats := ⟨209380442307, 6059999, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.staticThreat (.safePairs 66724)))]

private noncomputable def p26_ent_77 : DagTree :=
  DagTree.entry 279174711062 217971687625 566956660768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279178905366, opp0 := 217971691721, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 279178905366, opp0 := 217971691721, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 217975881929, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 217975881929, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 217988464841, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 217988464841, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 235151556809, next0 := 584136534048, footprint := 24, threats := ⟨51118080, 2891904, 8256, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 279174715158, opp0 := 235151556809, next0 := 584136534048, footprint := 103, threats := ⟨209379668163, 5363551, 790659, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p26_sub_78 : DagTree := DagTree.split p26_ent_76 845480810222 p26_ent_77

private noncomputable def p26_sub_79 : DagTree := DagTree.split p26_sub_75 844402907886 p26_sub_78

private noncomputable def p26_ent_80 : DagTree :=
  DagTree.entry 279174758427 217975894020 566960914528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174823963, opp0 := 217975894084, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 279174823963, opp0 := 217975894084, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 217975959556, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 217975959556, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 217992671236, next0 := 566977691808, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 217992671236, next0 := 566977691808, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 235155763204, next0 := 584140783776, footprint := 20, threats := ⟨50343936, 2195968, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 279174758491, opp0 := 235155763204, next0 := 584140783776, footprint := 107, threats := ⟨209380442307, 6059487, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p26_ent_81 : DagTree :=
  DagTree.entry 279240815324 218023084291 567074161696 [(1, .toExpr 2 (C4Expr.staticThreat (.safePairs 167108))), (2, .toExpr 1 (C4Expr.staticThreat (.safePairs 167108))), (3, .toExpr 5 (C4Expr.staticThreat (.safePairs 66756))), (4, .toExpr 6 (C4Expr.staticThreat (.safePairs 131))), (5, .toExpr 3 (C4Expr.staticThreat (.safePairs 196))), (6, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p26_sub_82 : DagTree := DagTree.split p26_ent_80 846135672955 p26_ent_81

private noncomputable def p26_ent_83 : DagTree :=
  DagTree.entry 280266285084 216930471939 567007019104 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280270479388, opp0 := 216930472003, next0 := 567011213472, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280270479388, opp0 := 216930472003, next0 := 567011213472, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216934666243, next0 := 567011213472, footprint := 48, threats := ⟨3271557120, 16384, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216934666243, next0 := 567011213472, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216997580803, next0 := 567074128032, footprint := 40, threats := ⟨3222011904, 2670592, 266241, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216997580803, next0 := 567074128032, footprint := 87, threats := ⟨206208774339, 5584863, 532674, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 234110341123, next0 := 584186888352, footprint := 24, threats := ⟨51118080, 2654208, 4225, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 234110341123, next0 := 584186888352, footprint := 103, threats := ⟨209379668163, 5601247, 794690, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_84 : DagTree :=
  DagTree.entry 280266285148 216930504707 567007051936 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 216930570243, next0 := 567011311776, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280270479452, opp0 := 216930570243, next0 := 567011311776, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 216934699011, next0 := 567011311776, footprint := 48, threats := ⟨3271557120, 16384, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 216934699011, next0 := 567011311776, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 216997613571, next0 := 567074226336, footprint := 40, threats := ⟨3222011904, 2670592, 266241, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 216997613571, next0 := 567074226336, footprint := 87, threats := ⟨206208774339, 5584863, 532674, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 234110373891, next0 := 584186986656, footprint := 24, threats := ⟨51118080, 2654208, 4225, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 280266350684, opp0 := 234110373891, next0 := 584186986656, footprint := 103, threats := ⟨209379668163, 5601247, 794690, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p26_sub_85 : DagTree := DagTree.split p26_ent_83 847273304188 p26_ent_84

private noncomputable def p26_sub_86 : DagTree := DagTree.split p26_sub_82 846314977020 p26_sub_85

private noncomputable def p26_sub_87 : DagTree := DagTree.split p26_sub_79 846131371830 p26_sub_86

noncomputable def p26_chunk_88 : DagTree := p26_sub_87

private noncomputable def p26_ent_89 : DagTree :=
  DagTree.entry 280266285084 216934649859 567011197024 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266301468, opp0 := 216934649923, next0 := 567011213472, footprint := 48, threats := ⟨3271557120, 0, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280266301468, opp0 := 216934649923, next0 := 567011213472, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216934666243, next0 := 567011213472, footprint := 48, threats := ⟨3271557120, 16384, 0, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 216934666243, next0 := 567011213472, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 217001758723, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 16384, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 217001758723, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 234114519043, next0 := 584191066272, footprint := 20, threats := ⟨50343936, 65536, 8192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 280266285148, opp0 := 234114519043, next0 := 584191066272, footprint := 107, threats := ⟨209380442307, 8189919, 790723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_90 : DagTree :=
  DagTree.entry 283469677847 213676720840 566956660768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473872151, opp0 := 213676724936, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473872151, opp0 := 213676724936, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 213680915144, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 213680915144, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 213693498056, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 213693498056, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 230856590024, next0 := 584136534048, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 283469681943, opp0 := 230856590024, next0 := 584136534048, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p26_sub_91 : DagTree := DagTree.split p26_ent_89 847277482108 p26_ent_90

private noncomputable def p26_ent_92 : DagTree :=
  DagTree.entry 283469678358 213676720329 566956660768 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473872662, opp0 := 213676724425, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473872662, opp0 := 213676724425, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 213680914633, next0 := 566960859168, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 213680914633, next0 := 566960859168, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 213693497545, next0 := 566973442080, footprint := 40, threats := ⟨3222011904, 794752, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 213693497545, next0 := 566973442080, footprint := 87, threats := ⟨206208774339, 7460703, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 230856589513, next0 := 584136534048, footprint := 24, threats := ⟨51118080, 794752, 270400, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 283469682454, opp0 := 230856589513, next0 := 584136534048, footprint := 103, threats := ⟨209379668163, 7460703, 528515, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p26_ent_93 : DagTree :=
  DagTree.entry 283469693015 213676765192 566956720288 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 213676830728, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 213676830728, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 213693542408, next0 := 566977691808, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 213693542408, next0 := 566977691808, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 230856634376, next0 := 584140783776, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 283473887319, opp0 := 230856634376, next0 := 584140783776, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_sub_94 : DagTree := DagTree.split p26_ent_92 850426339126 p26_ent_93

private noncomputable def p26_sub_95 : DagTree := DagTree.split p26_sub_91 850426338615 p26_sub_94

private noncomputable def p26_ent_96 : DagTree :=
  DagTree.entry 283469694411 213676765716 566956722208 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473888715, opp0 := 213676831252, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473888715, opp0 := 213676831252, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 213680960020, next0 := 566960982048, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 213680960020, next0 := 566960982048, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 213693542932, next0 := 566973564960, footprint := 40, threats := ⟨3222011904, 798720, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 213693542932, next0 := 566973564960, footprint := 87, threats := ⟨206208774339, 7456735, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 230856634900, next0 := 584136656928, footprint := 24, threats := ⟨51118080, 799232, 270336, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 283469759947, opp0 := 230856634900, next0 := 584136656928, footprint := 103, threats := ⟨209379668163, 7456223, 528579, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p26_ent_97 : DagTree :=
  DagTree.entry 283469693143 213680959496 566960914720 []

private noncomputable def p26_sub_98 : DagTree := DagTree.split p26_ent_96 850426416619 p26_ent_97

private noncomputable def p26_ent_99 : DagTree :=
  DagTree.entry 283473887261 213676765186 566960914528 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473952797, opp0 := 213676765250, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473952797, opp0 := 213676765250, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 213676830722, next0 := 566960980128, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 213676830722, next0 := 566960980128, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 213693542402, next0 := 566977691808, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 213693542402, next0 := 566977691808, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 230856634370, next0 := 584140783776, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 283473887325, opp0 := 230856634370, next0 := 584140783776, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p26_ent_100 : DagTree :=
  DagTree.entry 283502751942 213691940889 567004954912 [(1, .toTable 1), (2, .toTable 5), (3, .toTable 4), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p26_ent_101 : DagTree :=
  DagTree.entry 283502752454 213691941145 567004955680 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283569861318, opp0 := 213691942169, next0 := 567072065568, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 283569861318, opp0 := 213691942169, next0 := 567072065568, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_102 : DagTree := DagTree.split p26_ent_100 850507706854 p26_ent_101

private noncomputable def p26_sub_103 : DagTree := DagTree.split p26_ent_99 850434801789 p26_sub_102

private noncomputable def p26_sub_104 : DagTree := DagTree.split p26_sub_98 850430607863 p26_sub_103

private noncomputable def p26_sub_105 : DagTree := DagTree.split p26_sub_95 850426413303 p26_sub_104

noncomputable def p26_chunk_106 : DagTree := p26_sub_105

noncomputable def p26_node_107 : DagTree := DagTree.split p26_chunk_88 847273337084 p26_chunk_106

private noncomputable def p26_ent_108 : DagTree :=
  DagTree.entry 283504308252 213759590403 567074160736 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283508502556, opp0 := 213759655939, next0 := 567078420576, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 283508502556, opp0 := 213759655939, next0 := 567078420576, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 283508502556, opp0 := 230939459587, next0 := 584258224224, footprint := 6, threats := ⟨12480, 16640, 8256, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 283508502556, opp0 := 230939459587, next0 := 584258224224, footprint := 121, threats := ⟨209430773763, 8238815, 790659, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_109 : DagTree :=
  DagTree.entry 283569860806 213694038041 567074160928 [(4, .toTable 3)]

private noncomputable def p26_sub_110 : DagTree := DagTree.split p26_ent_108 850578468988 p26_ent_109

private noncomputable def p26_ent_111 : DagTree :=
  DagTree.entry 283574055110 213828255769 567212572960 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_112 : DagTree :=
  DagTree.entry 283638525980 213763784707 567212572768 [(6, .toTable 1)]

private noncomputable def p26_sub_113 : DagTree := DagTree.split p26_ent_111 850786628070 p26_ent_112

private noncomputable def p26_sub_114 : DagTree := DagTree.split p26_sub_110 850644021734 p26_sub_113

private noncomputable def p26_ent_115 : DagTree :=
  DagTree.entry 284578050388 212622934667 567011247136 [(4, .toTable 4)]

private noncomputable def p26_ent_116 : DagTree :=
  DagTree.entry 284595331096 212668518407 567074111584 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 284599525400, opp0 := 212668518471, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 284599525400, opp0 := 212668518471, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 284599525400, opp0 := 229848387591, next0 := 584258175072, footprint := 6, threats := ⟨12480, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 284599525400, opp0 := 229848387591, next0 := 584258175072, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_117 : DagTree := DagTree.split p26_ent_115 851589297524 p26_ent_116

private noncomputable def p26_ent_118 : DagTree :=
  DagTree.entry 284712268116 212690043531 567212573728 [(6, .toExpr 1 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_119 : DagTree :=
  DagTree.entry 284729548824 212672712711 567212523616 []

private noncomputable def p26_ent_120 : DagTree :=
  DagTree.entry 285638152333 211562832722 567011247136 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_121 : DagTree := DagTree.split p26_ent_119 851942072440 p26_ent_120

private noncomputable def p26_sub_122 : DagTree := DagTree.split p26_ent_118 851924841844 p26_sub_121

private noncomputable def p26_sub_123 : DagTree := DagTree.split p26_sub_117 851669442680 p26_sub_122

private noncomputable def p26_sub_124 : DagTree := DagTree.split p26_sub_114 850851098748 p26_sub_123

noncomputable def p26_chunk_125 : DagTree := p26_sub_124

private noncomputable def p26_ent_126 : DagTree :=
  DagTree.entry 285638153357 211562898258 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_127 : DagTree :=
  DagTree.entry 286690923662 210505868113 567007053856 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 131)))]

private noncomputable def p26_sub_128 : DagTree := DagTree.split p26_ent_126 852649467053 p26_ent_127

private noncomputable def p26_ent_129 : DagTree :=
  DagTree.entry 286690989198 210510062417 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_130 : DagTree :=
  DagTree.entry 286690989210 210510062405 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_sub_131 : DagTree := DagTree.split p26_ent_129 853702302894 p26_ent_130

private noncomputable def p26_sub_132 : DagTree := DagTree.split p26_sub_128 853697977518 p26_sub_131

private noncomputable def p26_ent_133 : DagTree :=
  DagTree.entry 286690989258 210510062357 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_134 : DagTree :=
  DagTree.entry 286695117966 210505933649 567011313696 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_135 : DagTree := DagTree.split p26_ent_133 853702302954 p26_ent_134

private noncomputable def p26_ent_136 : DagTree :=
  DagTree.entry 289072218375 208594277064 567476757520 []

private noncomputable def p26_ent_137 : DagTree :=
  DagTree.entry 289076412679 208594278088 567480952848 []

private noncomputable def p26_ent_138 : DagTree :=
  DagTree.entry 283502751958 230871875593 584184889632 [(1, .toTable 1), (3, .toTable 4), (6, .toTable 6)]

private noncomputable def p26_sub_139 : DagTree := DagTree.split p26_ent_137 856557365527 p26_ent_138

private noncomputable def p26_sub_140 : DagTree := DagTree.split p26_ent_136 856548975895 p26_sub_139

private noncomputable def p26_sub_141 : DagTree := DagTree.split p26_sub_135 853706431662 p26_sub_140

private noncomputable def p26_sub_142 : DagTree := DagTree.split p26_sub_132 853702302906 p26_sub_141

noncomputable def p26_chunk_143 : DagTree := p26_sub_142

noncomputable def p26_node_144 : DagTree := DagTree.split p26_chunk_125 852649399469 p26_chunk_143

noncomputable def p26_node_145 : DagTree := DagTree.split p26_node_107 850507708134 p26_node_144

noncomputable def p26_node_146 : DagTree := DagTree.split p26_node_72 839977917134 p26_node_145

private noncomputable def p26_ent_147 : DagTree :=
  DagTree.entry 283502752470 230871875849 584184890400 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_148 : DagTree :=
  DagTree.entry 283502817478 230871810073 584184889632 [(1, .toTable 1), (3, .toTable 4), (6, .toMirror 6)]

private noncomputable def p26_sub_149 : DagTree := DagTree.split p26_ent_147 867687642870 p26_ent_148

private noncomputable def p26_ent_150 : DagTree :=
  DagTree.entry 283502817990 230871810329 584184890400 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_151 : DagTree :=
  DagTree.entry 283569860822 230873972745 584254095648 [(4, .toTable 3)]

private noncomputable def p26_sub_152 : DagTree := DagTree.split p26_ent_150 867687708390 p26_ent_151

private noncomputable def p26_sub_153 : DagTree := DagTree.split p26_sub_149 867687707110 p26_sub_152

private noncomputable def p26_ent_154 : DagTree :=
  DagTree.entry 283569926342 230873907225 584254095648 [(4, .toTable 3)]

private noncomputable def p26_ent_155 : DagTree :=
  DagTree.entry 283574055126 231008190473 584392507680 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_156 : DagTree := DagTree.split p26_ent_154 867824021990 p26_ent_155

private noncomputable def p26_ent_157 : DagTree :=
  DagTree.entry 283574120646 231008124953 584392507680 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_158 : DagTree :=
  DagTree.entry 283844649097 231006031942 584660943120 []

private noncomputable def p26_sub_159 : DagTree := DagTree.split p26_ent_157 867966628326 p26_ent_158

private noncomputable def p26_sub_160 : DagTree := DagTree.split p26_sub_156 867966562806 p26_sub_159

private noncomputable def p26_sub_161 : DagTree := DagTree.split p26_sub_153 867823956470 p26_sub_160

noncomputable def p26_chunk_162 : DagTree := p26_sub_161

private noncomputable def p26_ent_163 : DagTree :=
  DagTree.entry 283859296457 230991384582 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_164 : DagTree :=
  DagTree.entry 284918362184 229932318855 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_165 : DagTree := DagTree.split p26_ent_163 868520239577 p26_ent_164

private noncomputable def p26_ent_166 : DagTree :=
  DagTree.entry 285635567690 228745351173 584191180944 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_ent_167 : DagTree :=
  DagTree.entry 286858179079 227724001736 584392442896 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 286858180103, opp0 := 227724001752, next0 := 584392443936, footprint := 20, threats := ⟨50343936, 65664, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 286858180103, opp0 := 227724001752, next0 := 584392443936, footprint := 107, threats := ⟨209380442307, 8189791, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 286858179095, opp0 := 227724002760, next0 := 584392443936, footprint := 20, threats := ⟨50343936, 66688, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 286858179095, opp0 := 227724002760, next0 := 584392443936, footprint := 107, threats := ⟨209380442307, 8188767, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.safePairs 32))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 286858244615, opp0 := 227992437192, next0 := 584660943888, footprint := 3, threats := ⟨195, 8, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 286858244615, opp0 := 227992437192, next0 := 584660943888, footprint := 124, threats := ⟨209430786048, 8255447, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.safePairs 196)))]

private noncomputable def p26_sub_168 : DagTree := DagTree.split p26_ent_166 869826748634 p26_ent_167

private noncomputable def p26_sub_169 : DagTree := DagTree.split p26_sub_165 869579305304 p26_sub_168

private noncomputable def p26_ent_170 : DagTree :=
  DagTree.entry 293151236108 221225488387 584186986576 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221225488403, next0 := 584191180896, footprint := 18, threats := ⟨50331840, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221225488403, next0 := 584191180896, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221225488451, next0 := 584191180944, footprint := 17, threats := ⟨50331651, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221225488451, next0 := 584191180944, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 293151236124, opp0 := 221229682691, next0 := 584191180896, footprint := 18, threats := ⟨50331840, 1024, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 293151236124, opp0 := 221229682691, next0 := 584191180896, footprint := 109, threats := ⟨209380454403, 8254431, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221292597251, next0 := 584258289744, footprint := 3, threats := ⟨195, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 293155430412, opp0 := 221292597251, next0 := 584258289744, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_171 : DagTree :=
  DagTree.entry 299581648904 214765715655 584157626640 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 299581649416, opp0 := 214765715911, next0 := 584157627408, footprint := 3, threats := ⟨195, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 299581649416, opp0 := 214765715911, next0 := 584157627408, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_172 : DagTree := DagTree.split p26_ent_170 877338222684 p26_ent_171

private noncomputable def p26_ent_173 : DagTree :=
  DagTree.entry 300682621126 213692006425 584184889632 [(1, .toTable 1), (3, .toTable 4), (6, .toMirror 6)]

private noncomputable def p26_ent_174 : DagTree :=
  DagTree.entry 300682621638 213692006681 584184890400 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_175 : DagTree :=
  DagTree.entry 300749729990 213694103577 584254095648 [(4, .toTable 3)]

private noncomputable def p26_sub_176 : DagTree := DagTree.split p26_ent_174 884867512038 p26_ent_175

private noncomputable def p26_sub_177 : DagTree := DagTree.split p26_ent_173 884867510758 p26_sub_176

private noncomputable def p26_sub_178 : DagTree := DagTree.split p26_sub_172 883739275544 p26_sub_177

private noncomputable def p26_sub_179 : DagTree := DagTree.split p26_sub_169 871250621975 p26_sub_178

noncomputable def p26_chunk_180 : DagTree := p26_sub_179

noncomputable def p26_node_181 : DagTree := DagTree.split p26_chunk_162 868505592217 p26_chunk_180

private noncomputable def p26_ent_182 : DagTree :=
  DagTree.entry 300753924294 213828321305 584392507680 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_183 : DagTree :=
  DagTree.entry 300756082825 214094598214 584660943120 []

private noncomputable def p26_sub_184 : DagTree := DagTree.split p26_ent_182 885146431974 p26_ent_183

private noncomputable def p26_ent_185 : DagTree :=
  DagTree.entry 300770730186 214079950853 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_186 : DagTree :=
  DagTree.entry 302815436810 211565482053 584191180944 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_sub_187 : DagTree := DagTree.split p26_ent_185 885431673306 p26_ent_186

private noncomputable def p26_sub_188 : DagTree := DagTree.split p26_sub_184 885417025945 p26_sub_187

private noncomputable def p26_ent_189 : DagTree :=
  DagTree.entry 302815436872 211565481991 584191180944 [(0, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_ent_190 : DagTree :=
  DagTree.entry 304176459786 210674221253 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_191 : DagTree := DagTree.split p26_ent_189 887006617816 p26_ent_190

private noncomputable def p26_ent_192 : DagTree :=
  DagTree.entry 343632847623 137462076632 550905186336 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 893388661511, opp0 := 137529185496, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 893388661511, opp0 := 137529185496, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343699956487, opp0 := 687217890520, next0 := 1100728109088, footprint := 96, threats := ⟨209379655680, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 343699956487, opp0 := 687217890520, next0 := 1100728109088, footprint := 31, threats := ⟨51130563, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_193 : DagTree :=
  DagTree.entry 343705661448 137590587399 551106510928 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661512, opp0 := 137590587415, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 343705661512, opp0 := 137590587415, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137590587463, next0 := 551106511008, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137590587463, next0 := 551106511008, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137859022855, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137859022855, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p26_ent_194 : DagTree :=
  DagTree.entry 343705726984 137590522055 551106511120 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_195 : DagTree := DagTree.split p26_ent_193 894812172376 p26_ent_194

private noncomputable def p26_sub_196 : DagTree := DagTree.split p26_ent_192 894538033959 p26_sub_195

private noncomputable def p26_sub_197 : DagTree := DagTree.split p26_sub_191 888837402906 p26_sub_196

private noncomputable def p26_sub_198 : DagTree := DagTree.split p26_sub_188 887006617754 p26_sub_197

noncomputable def p26_chunk_199 : DagTree := p26_sub_198

private noncomputable def p26_ent_200 : DagTree :=
  DagTree.entry 343705661448 137858957319 551374880848 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661512, opp0 := 137858957335, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 343705661512, opp0 := 137858957335, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137858957383, next0 := 551374880928, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137858957383, next0 := 551374880928, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137859022855, next0 := 551374946400, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 343705661464, opp0 := 137859022855, next0 := 551374946400, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p26_ent_201 : DagTree :=
  DagTree.entry 343923777544 140862066695 554596106320 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343923843080, opp0 := 140862066711, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343923843080, opp0 := 140862066711, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 343923777560, opp0 := 140862132231, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 343923777560, opp0 := 140862132231, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p26_sub_202 : DagTree := DagTree.split p26_ent_200 895080542296 p26_ent_201

private noncomputable def p26_ent_203 : DagTree :=
  DagTree.entry 346987696328 137798098951 554596057360 [(0, .toTable 5), (1, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_204 : DagTree :=
  DagTree.entry 344844406984 143967920135 558622589200 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 344844423368, opp0 := 143967920151, next0 := 558622605600, footprint := 18, threats := ⟨50331840, 2663042, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 344844423368, opp0 := 143967920151, next0 := 558622605600, footprint := 109, threats := ⟨209380454403, 5592413, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 344844407000, opp0 := 144236355591, next0 := 558891024672, footprint := 6, threats := ⟨12480, 2, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 344844407000, opp0 := 144236355591, next0 := 558891024672, footprint := 121, threats := ⟨209430773763, 8255453, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p26_sub_205 : DagTree := DagTree.split p26_ent_203 901583753688 p26_ent_204

private noncomputable def p26_sub_206 : DagTree := DagTree.split p26_sub_202 898519883864 p26_sub_205

private noncomputable def p26_ent_207 : DagTree :=
  DagTree.entry 346987712712 142093066247 558891041040 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 346987712968, opp0 := 142093099015, next0 := 558891074064, footprint := 5, threats := ⟨12291, 8, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 346987712968, opp0 := 142093099015, next0 := 558891074064, footprint := 122, threats := ⟨209430773952, 8255447, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_208 : DagTree :=
  DagTree.entry 351282663624 137798098967 558891024672 []

private noncomputable def p26_sub_209 : DagTree := DagTree.split p26_ent_207 905878753752 p26_ent_208

private noncomputable def p26_ent_210 : DagTree :=
  DagTree.entry 351282663624 137798099207 558891024912 []

private noncomputable def p26_ent_211 : DagTree :=
  DagTree.entry 352239001800 144957788167 567007052048 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 32898)))]

private noncomputable def p26_ent_212 : DagTree :=
  DagTree.entry 354338308296 142824992775 566973563152 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_sub_213 : DagTree := DagTree.split p26_ent_211 919246053848 p26_ent_212

private noncomputable def p26_sub_214 : DagTree := DagTree.split p26_ent_210 910173688536 p26_sub_213

private noncomputable def p26_sub_215 : DagTree := DagTree.split p26_sub_209 910173688296 p26_sub_214

private noncomputable def p26_sub_216 : DagTree := DagTree.split p26_sub_206 903466996184 p26_sub_215

noncomputable def p26_chunk_217 : DagTree := p26_sub_216

noncomputable def p26_node_218 : DagTree := DagTree.split p26_chunk_199 894812238104 p26_chunk_217

noncomputable def p26_node_219 : DagTree := DagTree.split p26_node_181 885003825638 p26_node_218

private noncomputable def p26_ent_220 : DagTree :=
  DagTree.entry 352295690377 162554990662 584660943120 []

private noncomputable def p26_ent_221 : DagTree :=
  DagTree.entry 352564125705 162286555334 584660943120 []

private noncomputable def p26_sub_222 : DagTree := DagTree.split p26_ent_220 936956633497 p26_ent_221

private noncomputable def p26_ent_223 : DagTree :=
  DagTree.entry 352578707658 162271973381 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_224 : DagTree :=
  DagTree.entry 355548311689 159302369350 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_225 : DagTree := DagTree.split p26_ent_223 937239650778 p26_ent_224

private noncomputable def p26_sub_226 : DagTree := DagTree.split p26_sub_222 937225068825 p26_sub_225

private noncomputable def p26_ent_227 : DagTree :=
  DagTree.entry 355548344458 159302336581 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_228 : DagTree :=
  DagTree.entry 355548377224 159302303815 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_229 : DagTree := DagTree.split p26_ent_227 940209287578 p26_ent_228

private noncomputable def p26_ent_230 : DagTree :=
  DagTree.entry 362024276168 152557854727 584392392976 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 362024292552, opp0 := 152557854743, next0 := 584392409376, footprint := 18, threats := ⟨50331840, 2663042, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 362024292552, opp0 := 152557854743, next0 := 584392409376, footprint := 109, threats := ⟨209380454403, 5592413, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 362024276184, opp0 := 152826290183, next0 := 584660828448, footprint := 6, threats := ⟨12480, 2, 4225, 66048⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 362024276184, opp0 := 152826290183, next0 := 584660828448, footprint := 121, threats := ⟨209430773763, 8255453, 794690, 6325272⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p26_ent_231 : DagTree :=
  DagTree.entry 369490141386 145360539653 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_232 : DagTree :=
  DagTree.entry 369758576840 145092104199 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_233 : DagTree := DagTree.split p26_ent_231 954151084506 p26_ent_232

private noncomputable def p26_sub_234 : DagTree := DagTree.split p26_ent_230 946416669144 p26_sub_233

private noncomputable def p26_sub_235 : DagTree := DagTree.split p26_sub_229 940209320344 p26_sub_234

private noncomputable def p26_sub_236 : DagTree := DagTree.split p26_sub_226 940209254809 p26_sub_235

noncomputable def p26_chunk_237 : DagTree := p26_sub_236

private noncomputable def p26_ent_238 : DagTree :=
  DagTree.entry 412420943880 68736794823 550968000784 [(1, .toTable 1)]

private noncomputable def p26_ent_239 : DagTree :=
  DagTree.entry 412420944392 68736795079 550968001552 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_240 : DagTree := DagTree.split p26_ent_238 963388944664 p26_ent_239

private noncomputable def p26_ent_241 : DagTree :=
  DagTree.entry 412335472648 69795315719 551941050448 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412335476744, opp0 := 69795315783, next0 := 551941054608, footprint := 9, threats := ⟨786435, 8330, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 412335476744, opp0 := 69795315783, next0 := 551941054608, footprint := 118, threats := ⟨209429999808, 8247125, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412335472712, opp0 := 69795319815, next0 := 551941054608, footprint := 9, threats := ⟨786435, 8330, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 412335472712, opp0 := 69795319815, next0 := 551941054608, footprint := 118, threats := ⟨209429999808, 8247125, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toMirror 6)]

private noncomputable def p26_ent_242 : DagTree :=
  DagTree.entry 412335472712 69795315735 551941050528 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_sub_243 : DagTree := DagTree.split p26_ent_241 964276523096 p26_ent_242

private noncomputable def p26_sub_244 : DagTree := DagTree.split p26_sub_240 963388945944 p26_sub_243

private noncomputable def p26_ent_245 : DagTree :=
  DagTree.entry 412335472664 69799510023 551945244768 [(1, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412402581528, opp0 := 69833064455, next0 := 552045908064, footprint := 6, threats := ⟨12480, 512, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 412402581528, opp0 := 69833064455, next0 := 552045908064, footprint := 121, threats := ⟨209430773763, 8254943, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 416630439960, opp0 := 71946993671, next0 := 558387695712, footprint := 6, threats := ⟨12480, 0, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 416630439960, opp0 := 71946993671, next0 := 558387695712, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_246 : DagTree :=
  DagTree.entry 412335472712 69828870151 551974604944 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412402581576, opp0 := 69828874247, next0 := 552041717904, footprint := 9, threats := ⟨786435, 8322, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 412402581576, opp0 := 69828874247, next0 := 552041717904, footprint := 118, threats := ⟨209429999808, 8247133, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_247 : DagTree := DagTree.split p26_ent_245 964280717432 p26_ent_246

private noncomputable def p26_ent_248 : DagTree :=
  DagTree.entry 412488049306 70150263109 552448574496 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 414635532954, opp0 := 70150264133, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 66560, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 414635532954, opp0 := 70150264133, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8188895, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412488050330, opp0 := 72297746757, next0 := 554596059168, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 412488050330, opp0 := 72297746757, next0 := 554596059168, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p26_ent_249 : DagTree :=
  DagTree.entry 412555169800 70083158023 552448589904 [(0, .toTable 2), (1, .toTable 1), (2, .toTable 5), (6, .toTable 0)]

private noncomputable def p26_ent_250 : DagTree :=
  DagTree.entry 412555169928 70083158087 552448590096 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412555202696, opp0 := 70083158343, next0 := 552448623120, footprint := 5, threats := ⟨12291, 0, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 412555202696, opp0 := 70083158343, next0 := 552448623120, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_251 : DagTree := DagTree.split p26_ent_249 965003759704 p26_ent_250

private noncomputable def p26_sub_252 : DagTree := DagTree.split p26_ent_248 964936623802 p26_sub_251

private noncomputable def p26_sub_253 : DagTree := DagTree.split p26_sub_247 964310077656 p26_sub_252

private noncomputable def p26_sub_254 : DagTree := DagTree.split p26_sub_244 964276523240 p26_sub_253

noncomputable def p26_chunk_255 : DagTree := p26_sub_254

noncomputable def p26_node_256 : DagTree := DagTree.split p26_chunk_237 954419519960 p26_chunk_255

private noncomputable def p26_ent_257 : DagTree :=
  DagTree.entry 412555202568 70083158039 552448622688 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 412555202696, opp0 := 70083158103, next0 := 552448622880, footprint := 6, threats := ⟨12480, 1042, 2, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 412555202696, opp0 := 70083158103, next0 := 552448622880, footprint := 121, threats := ⟨209430773763, 8254413, 798913, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p26_ent_258 : DagTree :=
  DagTree.entry 413442252808 68720005319 551972520208 [(1, .toTable 1)]

private noncomputable def p26_sub_259 : DagTree := DagTree.split p26_ent_257 965003825256 p26_ent_258

private noncomputable def p26_ent_260 : DagTree :=
  DagTree.entry 413442253320 68720005575 551972520976 [(0, .toTable 4), (1, .toTable 4), (3, .toTable 2), (4, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p26_ent_261 : DagTree :=
  DagTree.entry 413442269704 68722102727 551974634512 [(2, .toTable 3)]

private noncomputable def p26_sub_262 : DagTree := DagTree.split p26_ent_260 965414774296 p26_ent_261

private noncomputable def p26_sub_263 : DagTree := DagTree.split p26_sub_259 965414773016 p26_sub_262

private noncomputable def p26_ent_264 : DagTree :=
  DagTree.entry 413446464008 68722135495 551978861584 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722135511, next0 := 552045970464, footprint := 6, threats := ⟨12480, 514, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722135511, next0 := 552045970464, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722136519, next0 := 552045971472, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722136519, next0 := 552045971472, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722201031, next0 := 552046035984, footprint := 3, threats := ⟨195, 520, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 413513572872, opp0 := 68722201031, next0 := 552046035984, footprint := 124, threats := ⟨209430786048, 8254935, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_265 : DagTree :=
  DagTree.entry 413442269704 68787114439 552039646224 [(2, .toMirror 6)]

private noncomputable def p26_sub_266 : DagTree := DagTree.split p26_ent_264 965425325592 p26_ent_265

private noncomputable def p26_ent_267 : DagTree :=
  DagTree.entry 413444349960 68787114183 552041726224 [(1, .toTable 1)]

private noncomputable def p26_ent_268 : DagTree :=
  DagTree.entry 413444350472 68787114439 552041726992 [(0, .toMirror 6), (1, .toMirror 6), (3, .toMirror 6), (4, .toMirror 6), (5, .toMirror 6), (6, .toTable 3)]

private noncomputable def p26_ent_269 : DagTree :=
  DagTree.entry 413509362184 68720005591 552039629856 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413509378568, opp0 := 68854223319, next0 := 552173863968, footprint := 18, threats := ⟨50331840, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 413509378568, opp0 := 68854223319, next0 := 552173863968, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_270 : DagTree := DagTree.split p26_ent_268 965486077464 p26_ent_269

private noncomputable def p26_sub_271 : DagTree := DagTree.split p26_ent_267 965486076184 p26_sub_270

private noncomputable def p26_sub_272 : DagTree := DagTree.split p26_sub_266 965481915928 p26_sub_271

private noncomputable def p26_sub_273 : DagTree := DagTree.split p26_sub_263 965416904216 p26_sub_272

noncomputable def p26_chunk_274 : DagTree := p26_sub_273

private noncomputable def p26_ent_275 : DagTree :=
  DagTree.entry 413509362184 68720006599 552039630864 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413509378568, opp0 := 68854224327, next0 := 552173864976, footprint := 17, threats := ⟨50331651, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 413509378568, opp0 := 68854224327, next0 := 552173864976, footprint := 110, threats := ⟨209380454592, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_276 : DagTree :=
  DagTree.entry 413444349960 68921331783 552175943824 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (5, .toMirror 6), (6, .toMirror 6)]

private noncomputable def p26_sub_277 : DagTree := DagTree.split p26_ent_275 965548993048 p26_ent_276

private noncomputable def p26_ent_278 : DagTree :=
  DagTree.entry 413463740566 68906125129 552180127776 [(4, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_279 : DagTree :=
  DagTree.entry 413463744662 69174560585 552448567328 [(2, .toTable 5)]

private noncomputable def p26_sub_280 : DagTree := DagTree.split p26_ent_278 965643868342 p26_ent_279

private noncomputable def p26_sub_281 : DagTree := DagTree.split p26_sub_277 965620293784 p26_sub_280

private noncomputable def p26_ent_282 : DagTree :=
  DagTree.entry 413494685704 69139480583 552444428368 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413494685768, opp0 := 69139480599, next0 := 552444428448, footprint := 12, threats := ⟨798720, 2, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 413494685768, opp0 := 69139480599, next0 := 552444428448, footprint := 115, threats := ⟨209429987523, 8255453, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69139480647, next0 := 552444428448, footprint := 12, threats := ⟨798720, 67, 193, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69139480647, next0 := 552444428448, footprint := 115, threats := ⟨209429987523, 8255388, 798722, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69139546119, next0 := 552444493920, footprint := 10, threats := ⟨786624, 1540, 131, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69139546119, next0 := 552444493920, footprint := 117, threats := ⟨209429999619, 8253915, 798784, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69143674887, next0 := 552448622688, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 413494685720, opp0 := 69143674887, next0 := 552448622688, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p26_ent_283 : DagTree :=
  DagTree.entry 413712801800 68925624327 552448688208 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415860285448, opp0 := 68925624343, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 16, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 415860285448, opp0 := 68925624343, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255439, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p26_sub_284 : DagTree := DagTree.split p26_ent_282 965939114072 p26_ent_283

private noncomputable def p26_ent_285 : DagTree :=
  DagTree.entry 412335472664 71942799367 554088534112 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 22))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 22))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 416630439960, opp0 := 71946993671, next0 := 558387695712, footprint := 6, threats := ⟨12480, 0, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 416630439960, opp0 := 71946993671, next0 := 558387695712, footprint := 121, threats := ⟨209430773763, 8255455, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p26_ent_286 : DagTree :=
  DagTree.entry 412402581528 71976353799 554189197408 [(5, .toTable 5)]

private noncomputable def p26_ent_287 : DagTree :=
  DagTree.entry 412708315848 72077595911 554596173840 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_288 : DagTree := DagTree.split p26_ent_286 966591778936 p26_ent_287

private noncomputable def p26_sub_289 : DagTree := DagTree.split p26_ent_285 966424006776 p26_sub_288

private noncomputable def p26_sub_290 : DagTree := DagTree.split p26_sub_284 966161490008 p26_sub_289

private noncomputable def p26_sub_291 : DagTree := DagTree.split p26_sub_281 965912311990 p26_sub_290

noncomputable def p26_chunk_292 : DagTree := p26_sub_291

noncomputable def p26_node_293 : DagTree := DagTree.split p26_chunk_274 965548992040 p26_chunk_292

noncomputable def p26_node_294 : DagTree := DagTree.split p26_node_256 965003760024 p26_node_293

noncomputable def p26_node_295 : DagTree := DagTree.split p26_node_219 921311871448 p26_node_294

noncomputable def p26_node_296 : DagTree := DagTree.split p26_node_146 867687641590 p26_node_295

private noncomputable def p26_ent_297 : DagTree :=
  DagTree.entry 413410271240 70901567495 554122100816 [(0, .toTable 1), (1, .toExpr 2 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p26_ent_298 : DagTree :=
  DagTree.entry 413410271304 70901567511 554122100896 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413414465608, opp0 := 70901583895, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413414465608, opp0 := 70901583895, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 70905761815, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 70905761815, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 70968676375, next0 := 554189226144, footprint := 40, threats := ⟨3222011904, 2129920, 266240, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 70968676375, next0 := 554189226144, footprint := 87, threats := ⟨206208774339, 6125535, 532675, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 75196534807, next0 := 558417084576, footprint := 24, threats := ⟨51118080, 2129920, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 413410287688, opp0 := 75196534807, next0 := 558417084576, footprint := 103, threats := ⟨209379668163, 6125535, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_sub_299 : DagTree := DagTree.split p26_ent_297 967532372056 p26_ent_298

private noncomputable def p26_ent_300 : DagTree :=
  DagTree.entry 413410271256 70901583879 554122117216 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413414465560, opp0 := 70901583943, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413414465560, opp0 := 70901583943, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70905778183, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70905778183, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417705238552, opp0 := 70968692743, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130693, 4099, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 417705238552, opp0 := 70968692743, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6124762, 794816, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380120, opp0 := 75196551175, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130437, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413477380120, opp0 := 75196551175, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_301 : DagTree :=
  DagTree.entry 413410271320 70901616647 554122150048 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 70901682183, next0 := 554126409888, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413414465624, opp0 := 70901682183, next0 := 554126409888, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410336856, opp0 := 70905810951, next0 := 554126409888, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410336856, opp0 := 70905810951, next0 := 554126409888, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 70968725511, next0 := 558484226208, footprint := 12, threats := ⟨798720, 2138242, 4097, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 417705238616, opp0 := 70968725511, next0 := 558484226208, footprint := 115, threats := ⟨209429987523, 6117213, 794818, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 75196583943, next0 := 558484226208, footprint := 12, threats := ⟨798720, 2138242, 262145, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 413477380184, opp0 := 75196583943, next0 := 558484226208, footprint := 115, threats := ⟨209429987523, 6117213, 536770, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_sub_302 : DagTree := DagTree.split p26_ent_300 967532388472 p26_ent_301

private noncomputable def p26_sub_303 : DagTree := DagTree.split p26_sub_299 967532372200 p26_sub_302

private noncomputable def p26_ent_304 : DagTree :=
  DagTree.entry 413410271256 70905761799 554126295136 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 70905761863, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 0, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 70905761863, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8255455, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70905778183, next0 := 554126311584, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70905778183, next0 := 554126311584, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70972870663, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70972870663, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 75200729095, next0 := 558421262496, footprint := 20, threats := ⟨50343936, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 75200729095, next0 := 558421262496, footprint := 107, threats := ⟨209380442307, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_305 : DagTree :=
  DagTree.entry 413442252808 70867488839 554120003728 [(0, .toTable 4), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p26_sub_306 : DagTree := DagTree.split p26_ent_304 967536566392 p26_ent_305

private noncomputable def p26_ent_307 : DagTree :=
  DagTree.entry 413410271256 70968676359 554189209696 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 70968676423, next0 := 554189226144, footprint := 40, threats := ⟨3222011904, 2129921, 266240, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 70968676423, next0 := 554189226144, footprint := 87, threats := ⟨206208774339, 6125534, 532675, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417705238552, opp0 := 70968692743, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130693, 4099, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 417705238552, opp0 := 70968692743, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6124762, 794816, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70972870663, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 70972870663, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75263643655, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130433, 266242, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75263643655, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6125022, 532673, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_308 : DagTree :=
  DagTree.entry 413444349960 70934597703 554189209744 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413448544264, opp0 := 70934597719, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413448544264, opp0 := 70934597719, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toTable 0)]

private noncomputable def p26_sub_309 : DagTree := DagTree.split p26_ent_307 967599480952 p26_ent_308

private noncomputable def p26_sub_310 : DagTree := DagTree.split p26_sub_306 967562256536 p26_sub_309

private noncomputable def p26_sub_311 : DagTree := DagTree.split p26_sub_303 967532421368 p26_sub_310

noncomputable def p26_chunk_312 : DagTree := p26_sub_311

private noncomputable def p26_ent_313 : DagTree :=
  DagTree.entry 413444349960 70938791943 554193403984 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444350024, opp0 := 70938791959, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444350024, opp0 := 70938791959, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413444349976, opp0 := 70938792007, next0 := 554193404064, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toMirror 6), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p26_ent_314 : DagTree :=
  DagTree.entry 413509361672 70867488855 554187112608 []

private noncomputable def p26_sub_315 : DagTree := DagTree.split p26_ent_313 967637753944 p26_ent_314

private noncomputable def p26_ent_316 : DagTree :=
  DagTree.entry 413509362184 70867489223 554187113488 []

private noncomputable def p26_ent_317 : DagTree :=
  DagTree.entry 413509361672 70869585991 554189209744 []

private noncomputable def p26_sub_318 : DagTree := DagTree.split p26_ent_316 967696475672 p26_ent_317

private noncomputable def p26_sub_319 : DagTree := DagTree.split p26_sub_315 967696474280 p26_sub_318

private noncomputable def p26_ent_320 : DagTree :=
  DagTree.entry 413578567688 70938792007 554327621776 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413847003144, opp0 := 70938792023, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413847003144, opp0 := 70938792023, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 413578567704, opp0 := 71207227463, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (6, .toMirror 6)]

private noncomputable def p26_ent_321 : DagTree :=
  DagTree.entry 413678706712 71102894087 554591862880 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678723096, opp0 := 71102894151, next0 := 554591879328, footprint := 40, threats := ⟨3222011904, 2129921, 266240, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 413678723096, opp0 := 71102894151, next0 := 554591879328, footprint := 87, threats := ⟨206208774339, 6125534, 532675, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 417973674008, opp0 := 71102910471, next0 := 558886846560, footprint := 10, threats := ⟨786624, 2130693, 4099, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 417973674008, opp0 := 71102910471, next0 := 558886846560, footprint := 117, threats := ⟨209429999619, 6124762, 794816, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678706776, opp0 := 71107088391, next0 := 554596057248, footprint := 36, threats := ⟨3221237760, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 413678706776, opp0 := 71107088391, next0 := 554596057248, footprint := 91, threats := ⟨206209548483, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413678723096, opp0 := 75397861383, next0 := 558886846560, footprint := 10, threats := ⟨786624, 2130433, 266242, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413678723096, opp0 := 75397861383, next0 := 558886846560, footprint := 117, threats := ⟨209429999619, 6125022, 532673, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_sub_322 : DagTree := DagTree.split p26_ent_320 967906189464 p26_ent_321

private noncomputable def p26_ent_323 : DagTree :=
  DagTree.entry 413712801800 71068913671 554591977552 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413716996104, opp0 := 71068913687, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413716996104, opp0 := 71068913687, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p26_ent_324 : DagTree :=
  DagTree.entry 413712801800 71073042439 554596106320 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712867336, opp0 := 71073042455, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712867336, opp0 := 71073042455, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 413712801816, opp0 := 71073107975, next0 := 554596171872, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p26_ent_325 : DagTree :=
  DagTree.entry 414501347336 69810540551 554122149968 [(0, .toTable 4), (1, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (2, .toTable 5), (3, .toTable 4), (4, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 4)]

private noncomputable def p26_sub_326 : DagTree := DagTree.split p26_ent_324 968308908120 p26_ent_325

private noncomputable def p26_sub_327 : DagTree := DagTree.split p26_ent_323 968304779352 p26_sub_326

private noncomputable def p26_sub_328 : DagTree := DagTree.split p26_sub_322 968270569592 p26_sub_327

private noncomputable def p26_sub_329 : DagTree := DagTree.split p26_sub_319 967698571416 p26_sub_328

noncomputable def p26_chunk_330 : DagTree := p26_sub_329

noncomputable def p26_node_331 : DagTree := DagTree.split p26_chunk_312 967633559704 p26_chunk_330

private noncomputable def p26_ent_332 : DagTree :=
  DagTree.entry 414568456200 69810540567 554189258848 []

private noncomputable def p26_ent_333 : DagTree :=
  DagTree.entry 414568456200 69814734855 554193453136 []

private noncomputable def p26_sub_334 : DagTree := DagTree.split p26_ent_332 968757715048 p26_ent_333

private noncomputable def p26_ent_335 : DagTree :=
  DagTree.entry 414702653448 70083190791 554596106320 []

private noncomputable def p26_ent_336 : DagTree :=
  DagTree.entry 415541538824 68770349255 554122150160 []

private noncomputable def p26_sub_337 : DagTree := DagTree.split p26_ent_335 969298759768 p26_ent_336

private noncomputable def p26_sub_338 : DagTree := DagTree.split p26_sub_334 968761909336 p26_sub_337

private noncomputable def p26_ent_339 : DagTree :=
  DagTree.entry 415593947656 68789244359 554193454096 [(0, .toMirror 6), (1, .toMirror 6), (2, .toMirror 6), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toTable 4)]

private noncomputable def p26_ent_340 : DagTree :=
  DagTree.entry 415611228310 69174568777 554596059168 []

private noncomputable def p26_sub_341 : DagTree := DagTree.split p26_ent_339 969787401752 p26_ent_340

private noncomputable def p26_ent_342 : DagTree :=
  DagTree.entry 415707173064 69078622215 554596057360 [(0, .toTable 5), (1, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_343 : DagTree :=
  DagTree.entry 413410271256 75196534791 558417068128 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75196534855, next0 := 558417084576, footprint := 24, threats := ⟨51118080, 2129985, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75196534855, next0 := 558417084576, footprint := 103, threats := ⟨209379668163, 6125470, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413477380120, opp0 := 75196551175, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130437, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413477380120, opp0 := 75196551175, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 75200729095, next0 := 558421262496, footprint := 20, threats := ⟨50343936, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 413410271320, opp0 := 75200729095, next0 := 558421262496, footprint := 107, threats := ⟨209380442307, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75263643655, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130433, 266242, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 413410287640, opp0 := 75263643655, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6125022, 532673, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p26_ent_344 : DagTree :=
  DagTree.entry 413509361672 75162456135 558482079888 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p26_sub_345 : DagTree := DagTree.split p26_ent_343 971827339384 p26_ent_344

private noncomputable def p26_sub_346 : DagTree := DagTree.split p26_ent_342 970303230424 p26_sub_345

private noncomputable def p26_sub_347 : DagTree := DagTree.split p26_sub_341 970207287478 p26_sub_346

private noncomputable def p26_sub_348 : DagTree := DagTree.split p26_sub_338 969663688984 p26_sub_347

noncomputable def p26_chunk_349 : DagTree := p26_sub_348

private noncomputable def p26_ent_350 : DagTree :=
  DagTree.entry 415623290888 73048543239 558482096208 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388040, opp0 := 73048543255, next0 := 558484193376, footprint := 10, threats := ⟨786624, 2130437, 262147, 1040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 415625388040, opp0 := 73048543255, next0 := 558484193376, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388040, opp0 := 73048543303, next0 := 558484193424, footprint := 9, threats := ⟨786435, 2129921, 262145, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 415625388040, opp0 := 73048543303, next0 := 558484193424, footprint := 118, threats := ⟨209429999808, 6125534, 536770, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toMirror 6), (4, .toTable 3), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p26_ent_351 : DagTree :=
  DagTree.entry 415623290904 73048576007 558482128992 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73048576071, next0 := 558484226208, footprint := 12, threats := ⟨798720, 2130051, 262209, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73048576071, next0 := 558484226208, footprint := 115, threats := ⟨209429987523, 6125404, 536706, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73048641543, next0 := 558484291680, footprint := 10, threats := ⟨786624, 2130437, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73048641543, next0 := 558484291680, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 4), (6, .toTable 3)]

private noncomputable def p26_sub_352 : DagTree := DagTree.split p26_ent_350 974105387096 p26_ent_351

private noncomputable def p26_ent_353 : DagTree :=
  DagTree.entry 415623307272 73050656775 558484226128 [(0, .toTable 1), (1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 5), (5, .toTable 4), (6, .toTable 0)]

private noncomputable def p26_ent_354 : DagTree :=
  DagTree.entry 415623307336 73050656791 558484226208 [(4, .toTable 5)]

private noncomputable def p26_sub_355 : DagTree := DagTree.split p26_ent_353 974107533400 p26_ent_354

private noncomputable def p26_sub_356 : DagTree := DagTree.split p26_sub_352 974105419896 p26_sub_355

private noncomputable def p26_ent_357 : DagTree :=
  DagTree.entry 415623307288 73050722311 558484291680 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73050722375, next0 := 558618509472, footprint := 24, threats := ⟨51118080, 2129985, 266240, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73050722375, next0 := 558618509472, footprint := 103, threats := ⟨209379668163, 6125470, 532675, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054916615, next0 := 558622703712, footprint := 18, threats := ⟨50331840, 2131456, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054916615, next0 := 558622703712, footprint := 109, threats := ⟨209380454403, 6123999, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_ent_358 : DagTree :=
  DagTree.entry 415623307288 73054851079 558488420448 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054851143, next0 := 558622638240, footprint := 20, threats := ⟨50343936, 2130050, 4225, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054851143, next0 := 558622638240, footprint := 107, threats := ⟨209380442307, 6125405, 794690, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054916615, next0 := 558622703712, footprint := 18, threats := ⟨50331840, 2131456, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 415757525016, opp0 := 73054916615, next0 := 558622703712, footprint := 109, threats := ⟨209380454403, 6123999, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_sub_359 : DagTree := DagTree.split p26_ent_357 974107598968 p26_ent_358

private noncomputable def p26_ent_360 : DagTree :=
  DagTree.entry 415625388040 73182760967 558618411088 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388104, opp0 := 73182760983, next0 := 558618411168, footprint := 24, threats := ⟨51118080, 2146304, 266369, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 415625388104, opp0 := 73182760983, next0 := 558618411168, footprint := 103, threats := ⟨209379668163, 6109151, 532546, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73182761031, next0 := 558618411168, footprint := 24, threats := ⟨51118080, 2146369, 266369, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73182761031, next0 := 558618411168, footprint := 103, threats := ⟨209379668163, 6109086, 532546, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73186955271, next0 := 558622605408, footprint := 18, threats := ⟨50331840, 0, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73186955271, next0 := 558622605408, footprint := 109, threats := ⟨209380454403, 8255455, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73451196423, next0 := 558886846560, footprint := 10, threats := ⟨786624, 2130437, 262275, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 415625388056, opp0 := 73451196423, next0 := 558886846560, footprint := 117, threats := ⟨209429999619, 6125018, 536640, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 70))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p26_ent_361 : DagTree :=
  DagTree.entry 415625388056 73182793735 558618443872 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 73182859271, next0 := 558618509472, footprint := 24, threats := ⟨51118080, 2146304, 266369, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 415625388120, opp0 := 73182859271, next0 := 558618509472, footprint := 103, threats := ⟨209379668163, 6109151, 532546, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_362 : DagTree :=
  DagTree.entry 415757508632 73050673159 558618443872 [(1, .toTable 1)]

private noncomputable def p26_sub_363 : DagTree := DagTree.split p26_ent_361 974243831928 p26_ent_362

private noncomputable def p26_sub_364 : DagTree := DagTree.split p26_ent_360 974243799128 p26_sub_363

private noncomputable def p26_sub_365 : DagTree := DagTree.split p26_sub_359 974111727736 p26_sub_364

private noncomputable def p26_sub_366 : DagTree := DagTree.split p26_sub_356 974107533544 p26_sub_365

noncomputable def p26_chunk_367 : DagTree := p26_sub_366

noncomputable def p26_node_368 : DagTree := DagTree.split p26_chunk_349 971991441560 p26_chunk_367

noncomputable def p26_node_369 : DagTree := DagTree.split p26_node_331 968623497304 p26_node_368

private noncomputable def p26_ent_370 : DagTree :=
  DagTree.entry 415757508760 73050673223 558618444064 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_371 : DagTree :=
  DagTree.entry 415707189448 73373589511 558891041040 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 415707189704, opp0 := 73373622279, next0 := 558891074064, footprint := 5, threats := ⟨12291, 8, 4096, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 415707189704, opp0 := 73373622279, next0 := 558891074064, footprint := 122, threats := ⟨209430773952, 8255447, 794819, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_372 : DagTree := DagTree.split p26_ent_370 974375952824 p26_ent_371

private noncomputable def p26_ent_373 : DagTree :=
  DagTree.entry 418796314632 69810606087 558417182800 []

private noncomputable def p26_ent_374 : DagTree :=
  DagTree.entry 420002140360 69078622231 558891024672 []

private noncomputable def p26_sub_375 : DagTree := DagTree.split p26_ent_373 977213497432 p26_ent_374

private noncomputable def p26_sub_376 : DagTree := DagTree.split p26_sub_372 974598230488 p26_sub_375

private noncomputable def p26_ent_377 : DagTree :=
  DagTree.entry 420002140360 69078622471 558891024912 []

private noncomputable def p26_ent_378 : DagTree :=
  DagTree.entry 415757508616 81638477831 567206248528 []

private noncomputable def p26_sub_379 : DagTree := DagTree.split p26_ent_377 978893165272 p26_ent_378

private noncomputable def p26_ent_380 : DagTree :=
  DagTree.entry 415757508632 81638510599 567206281312 []

private noncomputable def p26_ent_381 : DagTree :=
  DagTree.entry 415757525000 81640591367 567208378448 []

private noncomputable def p26_ent_382 : DagTree :=
  DagTree.entry 415757525016 81640656903 567208444000 []

private noncomputable def p26_sub_383 : DagTree := DagTree.split p26_ent_381 982965903448 p26_ent_382

private noncomputable def p26_sub_384 : DagTree := DagTree.split p26_ent_380 982963789944 p26_sub_383

private noncomputable def p26_sub_385 : DagTree := DagTree.split p26_sub_379 982963757144 p26_sub_384

private noncomputable def p26_sub_386 : DagTree := DagTree.split p26_sub_376 978893165032 p26_sub_385

noncomputable def p26_chunk_387 : DagTree := p26_sub_386

private noncomputable def p26_ent_388 : DagTree :=
  DagTree.entry 415757525016 81644785671 567212572768 []

private noncomputable def p26_ent_389 : DagTree :=
  DagTree.entry 419836473352 77326729415 566973464848 [(1, .toTable 1)]

private noncomputable def p26_sub_390 : DagTree := DagTree.split p26_ent_388 982970097784 p26_ent_389

private noncomputable def p26_ent_391 : DagTree :=
  DagTree.entry 419836473864 77326729671 566973465616 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_392 : DagTree :=
  DagTree.entry 420925407256 76237766663 566973436000 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 76237766727, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 8322, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 76237766727, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420925407320, opp0 := 76237770759, next0 := 566973440160, footprint := 40, threats := ⟨3222011904, 2138242, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 420925407320, opp0 := 76237770759, next0 := 566973440160, footprint := 87, threats := ⟨206208774339, 6117213, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 76241960967, next0 := 566977634400, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 76241960967, next0 := 566977634400, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 93417635847, next0 := 584153309280, footprint := 10, threats := ⟨786624, 8322, 262146, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 420925411352, opp0 := 93417635847, next0 := 584153309280, footprint := 117, threats := ⟨209429999619, 8247133, 536769, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_sub_393 : DagTree := DagTree.split p26_ent_391 986809939480 p26_ent_392

private noncomputable def p26_sub_394 : DagTree := DagTree.split p26_sub_390 986809938200 p26_sub_393

private noncomputable def p26_ent_395 : DagTree :=
  DagTree.entry 420992516120 76271321095 567074099296 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 420992516184, opp0 := 76271325191, next0 := 567074103456, footprint := 40, threats := ⟨3222011904, 2138242, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 420992516184, opp0 := 76271325191, next0 := 567074103456, footprint := 87, threats := ⟨206208774339, 6117213, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_396 : DagTree :=
  DagTree.entry 422034284552 75233759239 567078305872 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034284616, opp0 := 75233759255, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 422034284616, opp0 := 75233759255, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034284568, opp0 := 75233759303, next0 := 567078305952, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 422034284568, opp0 := 75233759303, next0 := 567078305952, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034284568, opp0 := 92413628423, next0 := 584258175072, footprint := 6, threats := ⟨12480, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 422034284568, opp0 := 92413628423, next0 := 584258175072, footprint := 121, threats := ⟨209430773763, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_sub_397 : DagTree := DagTree.split p26_ent_395 988066615416 p26_ent_396

private noncomputable def p26_ent_398 : DagTree :=
  DagTree.entry 422034284568 75367976967 567212523616 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034300952, opp0 := 75367977031, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 422034300952, opp0 := 75367977031, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034284632, opp0 := 75636412423, next0 := 567480959136, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 422034284632, opp0 := 75636412423, next0 := 567480959136, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422034284632, opp0 := 92547846151, next0 := 584392392864, footprint := 20, threats := ⟨50343936, 73858, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 422034284632, opp0 := 92547846151, next0 := 584392392864, footprint := 107, threats := ⟨209380442307, 8181597, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_399 : DagTree :=
  DagTree.entry 422302736392 75363880967 567476879440 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736456, opp0 := 75363880983, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 422302736456, opp0 := 75363880983, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 75368075271, next0 := 567481073760, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 75368075271, next0 := 567481073760, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 92543750151, next0 := 584656748640, footprint := 10, threats := ⟨786624, 513, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 92543750151, next0 := 584656748640, footprint := 117, threats := ⟨209429999619, 8254942, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p26_ent_400 : DagTree :=
  DagTree.entry 422302736392 75368009735 567481008208 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736456, opp0 := 75368009751, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 422302736456, opp0 := 75368009751, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 75368075271, next0 := 567481073760, footprint := 34, threats := ⟨3221225664, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 75368075271, next0 := 567481073760, footprint := 93, threats := ⟨206209560579, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 92547878919, next0 := 584660877408, footprint := 6, threats := ⟨12480, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 422302736408, opp0 := 92547878919, next0 := 584660877408, footprint := 121, threats := ⟨209430773763, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p26_sub_401 : DagTree := DagTree.split p26_ent_399 989779615832 p26_ent_400

private noncomputable def p26_sub_402 : DagTree := DagTree.split p26_ent_398 989246808184 p26_sub_401

private noncomputable def p26_sub_403 : DagTree := DagTree.split p26_sub_397 989112590424 p26_sub_402

private noncomputable def p26_sub_404 : DagTree := DagTree.split p26_sub_394 987898843256 p26_sub_403

noncomputable def p26_chunk_405 : DagTree := p26_sub_404

noncomputable def p26_node_406 : DagTree := DagTree.split p26_chunk_387 982965969016 p26_chunk_405

private noncomputable def p26_ent_407 : DagTree :=
  DagTree.entry 423057785032 74105516039 566973563152 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 18))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p26_ent_408 : DagTree :=
  DagTree.entry 424213241864 73184874503 567208378448 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 66))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_409 : DagTree := DagTree.split p26_ent_407 990031348184 p26_ent_408

private noncomputable def p26_ent_410 : DagTree :=
  DagTree.entry 424213241928 73184874519 567208378528 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436232, opp0 := 73184940055, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424217436232, opp0 := 73184940055, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 73189068823, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 73189068823, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 73453309975, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 2129920, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 73453309975, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 6125535, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 90364743703, next0 := 584388313248, footprint := 24, threats := ⟨51118080, 0, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424213307464, opp0 := 90364743703, next0 := 584388313248, footprint := 103, threats := ⟨209379668163, 8255455, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_411 : DagTree :=
  DagTree.entry 424213241880 73184940039 567208444000 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424217436184, opp0 := 73184940103, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424217436184, opp0 := 73184940103, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73189134343, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2195456, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73189134343, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6059999, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73453375495, next0 := 567476879520, footprint := 40, threats := ⟨3222011904, 2195456, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73453375495, next0 := 567476879520, footprint := 87, threats := ⟨206208774339, 6059999, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 90364809223, next0 := 584388313248, footprint := 24, threats := ⟨51118080, 65536, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 90364809223, next0 := 584388313248, footprint := 103, threats := ⟨209379668163, 8189919, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_sub_412 : DagTree := DagTree.split p26_ent_410 991421620456 p26_ent_411

private noncomputable def p26_sub_413 : DagTree := DagTree.split p26_sub_409 991421620312 p26_sub_412

private noncomputable def p26_ent_414 : DagTree :=
  DagTree.entry 424213241880 73189068807 567212572768 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213307416, opp0 := 73189068871, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2129920, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213307416, opp0 := 73189068871, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6125535, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73189134343, next0 := 567212638368, footprint := 48, threats := ⟨3271557120, 2195456, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73189134343, next0 := 567212638368, footprint := 79, threats := ⟨206159229123, 6059999, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73457504263, next0 := 567481008288, footprint := 36, threats := ⟨3221237760, 2203778, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 73457504263, next0 := 567481008288, footprint := 91, threats := ⟨206209548483, 6051677, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 90368937991, next0 := 584392442016, footprint := 20, threats := ⟨50343936, 65666, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 424213241944, opp0 := 90368937991, next0 := 584392442016, footprint := 107, threats := ⟨209380442307, 8189789, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_415 : DagTree :=
  DagTree.entry 424213258440 73189052679 567212573200 [(0, .toExpr 1 (C4Expr.staticThreat (.safePairs 66724))), (1, .toTable 0), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73189118215, next0 := 567212638752, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73189118215, next0 := 567212638752, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73457488135, next0 := 567481008672, footprint := 36, threats := ⟨3221237760, 2204160, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73457488135, next0 := 567481008672, footprint := 91, threats := ⟨206209548483, 6051295, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 90368921863, next0 := 584392442400, footprint := 20, threats := ⟨50343936, 66048, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 90368921863, next0 := 584392442400, footprint := 107, threats := ⟨209380442307, 8189407, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.safePairs 133317)))]

private noncomputable def p26_sub_416 : DagTree := DagTree.split p26_ent_414 991425814648 p26_ent_415

private noncomputable def p26_ent_417 : DagTree :=
  DagTree.entry 424213258456 73189053191 567212573728 [(1, .toExpr 2 (C4Expr.staticThreat (.safePairs 164))), (2, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213259480, opp0 := 73457488647, next0 := 567481010208, footprint := 36, threats := ⟨3221237760, 2204160, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 424213259480, opp0 := 73457488647, next0 := 567481010208, footprint := 91, threats := ⟨206209548483, 6051295, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213259480, opp0 := 90368922375, next0 := 584392443936, footprint := 20, threats := ⟨50343936, 66048, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 424213259480, opp0 := 90368922375, next0 := 584392443936, footprint := 107, threats := ⟨209380442307, 8189407, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_418 : DagTree :=
  DagTree.entry 424213258440 73189117959 567212638480 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73189118215, next0 := 567212638752, footprint := 48, threats := ⟨3271557120, 2162688, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 73189118215, next0 := 567212638752, footprint := 79, threats := ⟨206159229123, 6092767, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_419 : DagTree :=
  DagTree.entry 424215322632 73186955271 567212539984 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322696, opp0 := 73186955287, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424215322696, opp0 := 73186955287, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 73186955335, next0 := 567212540064, footprint := 48, threats := ⟨3271557120, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 73186955335, next0 := 567212540064, footprint := 79, threats := ⟨206159229123, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 73455390727, next0 := 567480975456, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 73455390727, next0 := 567480975456, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90366824455, next0 := 584392409184, footprint := 18, threats := ⟨50331840, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90366824455, next0 := 584392409184, footprint := 109, threats := ⟨209380454403, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p26_sub_420 : DagTree := DagTree.split p26_ent_418 991425896920 p26_ent_419

private noncomputable def p26_sub_421 : DagTree := DagTree.split p26_ent_417 991425832184 p26_sub_420

private noncomputable def p26_sub_422 : DagTree := DagTree.split p26_sub_416 991425831640 p26_sub_421

private noncomputable def p26_sub_423 : DagTree := DagTree.split p26_sub_413 991421685880 p26_sub_422

noncomputable def p26_chunk_424 : DagTree := p26_sub_423

private noncomputable def p26_ent_425 : DagTree :=
  DagTree.entry 415675822218 99174858821 584660943120 []

private noncomputable def p26_ent_426 : DagTree :=
  DagTree.entry 415680016393 99170664646 584660943120 []

private noncomputable def p26_sub_427 : DagTree := DagTree.split p26_ent_425 1000336765338 p26_ent_426

private noncomputable def p26_ent_428 : DagTree :=
  DagTree.entry 415944257672 98906423367 584660943120 []

private noncomputable def p26_ent_429 : DagTree :=
  DagTree.entry 415948451848 98902229191 584660943120 []

private noncomputable def p26_sub_430 : DagTree := DagTree.split p26_ent_428 1000605200792 p26_ent_429

private noncomputable def p26_sub_431 : DagTree := DagTree.split p26_sub_427 1000340959513 p26_sub_430

private noncomputable def p26_ent_432 : DagTree :=
  DagTree.entry 421298249928 93552431111 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_433 : DagTree :=
  DagTree.entry 424213225480 90228412423 584251899984 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322632, opp0 := 90228412439, next0 := 584253997152, footprint := 10, threats := ⟨786624, 517, 262147, 1040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 424215322632, opp0 := 90228412439, next0 := 584253997152, footprint := 117, threats := ⟨209429999619, 8254938, 536768, 6390280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322632, opp0 := 90228412487, next0 := 584253997200, footprint := 9, threats := ⟨786435, 1, 262145, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 424215322632, opp0 := 90228412487, next0 := 584253997200, footprint := 118, threats := ⟨209429999808, 8255454, 536770, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toTable 4), (4, .toTable 3), (6, .toMirror 6)]

private noncomputable def p26_sub_434 : DagTree := DagTree.split p26_ent_432 1005959193048 p26_ent_433

private noncomputable def p26_ent_435 : DagTree :=
  DagTree.entry 424213225496 90228445191 584251932768 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90228445255, next0 := 584254029984, footprint := 12, threats := ⟨798720, 131, 270401, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90228445255, next0 := 584254029984, footprint := 115, threats := ⟨209429987523, 8255324, 528514, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90228510727, next0 := 584254095456, footprint := 10, threats := ⟨786624, 517, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90228510727, next0 := 584254095456, footprint := 117, threats := ⟨209429999619, 8254938, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toTable 3), (6, .toTable 3)]

private noncomputable def p26_ent_436 : DagTree :=
  DagTree.entry 424215322632 90362630151 584388214864 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322696, opp0 := 90362630167, next0 := 584388214944, footprint := 24, threats := ⟨51118080, 16384, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424215322696, opp0 := 90362630167, next0 := 584388214944, footprint := 103, threats := ⟨209379668163, 8239071, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90362630215, next0 := 584388214944, footprint := 24, threats := ⟨51118080, 16449, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90362630215, next0 := 584388214944, footprint := 103, threats := ⟨209379668163, 8239006, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90366824455, next0 := 584392409184, footprint := 18, threats := ⟨50331840, 0, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90366824455, next0 := 584392409184, footprint := 109, threats := ⟨209380454403, 8255455, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90631065607, next0 := 584656650336, footprint := 10, threats := ⟨786624, 517, 262275, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 424215322648, opp0 := 90631065607, next0 := 584656650336, footprint := 117, threats := ⟨209429999619, 8254938, 536640, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p26_ent_437 : DagTree :=
  DagTree.entry 424215322648 90362662919 584388247648 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 90362728455, next0 := 584388313248, footprint := 24, threats := ⟨51118080, 81920, 262273, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 424215322712, opp0 := 90362728455, next0 := 584388313248, footprint := 103, threats := ⟨209379668163, 8173535, 536642, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_438 : DagTree := DagTree.split p26_ent_436 1008603537496 p26_ent_437

private noncomputable def p26_sub_439 : DagTree := DagTree.split p26_ent_435 1008465158264 p26_sub_438

private noncomputable def p26_sub_440 : DagTree := DagTree.split p26_sub_434 1008465125464 p26_sub_439

private noncomputable def p26_sub_441 : DagTree := DagTree.split p26_sub_431 1000609394968 p26_sub_440

noncomputable def p26_chunk_442 : DagTree := p26_sub_441

noncomputable def p26_node_443 : DagTree := DagTree.split p26_chunk_424 991427862616 p26_chunk_442

noncomputable def p26_node_444 : DagTree := DagTree.split p26_node_406 989783744600 p26_node_443

noncomputable def p26_node_445 : DagTree := DagTree.split p26_node_369 974375952504 p26_node_444

private noncomputable def p26_ent_446 : DagTree :=
  DagTree.entry 424213258440 90368921607 584392442128 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 90368921863, next0 := 584392442400, footprint := 20, threats := ⟨50343936, 66048, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 424213258456, opp0 := 90368921863, next0 := 584392442400, footprint := 107, threats := ⟨209380442307, 8189407, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_447 : DagTree :=
  DagTree.entry 424347443208 90230509575 584388214864 [(1, .toTable 1)]

private noncomputable def p26_sub_448 : DagTree := DagTree.split p26_ent_446 1008605700568 p26_ent_447

private noncomputable def p26_ent_449 : DagTree :=
  DagTree.entry 424347443336 90230509639 584388215056 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 32)))]

private noncomputable def p26_ent_450 : DagTree :=
  DagTree.entry 424347443224 90230542343 584388247648 [(1, .toTable 1)]

private noncomputable def p26_sub_451 : DagTree := DagTree.split p26_ent_449 1008735658392 p26_ent_450

private noncomputable def p26_sub_452 : DagTree := DagTree.split p26_sub_448 1008735658072 p26_sub_451

private noncomputable def p26_ent_453 : DagTree :=
  DagTree.entry 424347443352 90230542407 584388247840 [(1, .toExpr 3 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_454 : DagTree :=
  DagTree.entry 424481693896 90368987143 584660943120 [(1, .toExpr 0 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_455 : DagTree := DagTree.split p26_ent_453 1008735691192 p26_ent_454

private noncomputable def p26_ent_456 : DagTree :=
  DagTree.entry 430590140440 83786469383 584186871904 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590156824, opp0 := 83786469447, next0 := 584186888352, footprint := 24, threats := ⟨51118080, 2129985, 266240, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 430590156824, opp0 := 83786469447, next0 := 584186888352, footprint := 103, threats := ⟨209379668163, 6125470, 532675, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430657249304, opp0 := 83786485767, next0 := 584253997152, footprint := 10, threats := ⟨786624, 2130437, 262147, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 430657249304, opp0 := 83786485767, next0 := 584253997152, footprint := 117, threats := ⟨209429999619, 6125018, 536768, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590140504, opp0 := 83790663687, next0 := 584191066272, footprint := 20, threats := ⟨50343936, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 430590140504, opp0 := 83790663687, next0 := 584191066272, footprint := 107, threats := ⟨209380442307, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 430590156824, opp0 := 83853578247, next0 := 584253997152, footprint := 10, threats := ⟨786624, 2130433, 266242, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 430590156824, opp0 := 83853578247, next0 := 584253997152, footprint := 117, threats := ⟨209429999619, 6125022, 532673, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p26_ent_457 : DagTree :=
  DagTree.entry 433061146632 81789534407 584660943120 []

private noncomputable def p26_sub_458 : DagTree := DagTree.split p26_ent_456 1014777012344 p26_ent_457

private noncomputable def p26_sub_459 : DagTree := DagTree.split p26_sub_455 1009142637016 p26_sub_458

private noncomputable def p26_sub_460 : DagTree := DagTree.split p26_sub_452 1008735690872 p26_sub_459

noncomputable def p26_chunk_461 : DagTree := p26_sub_460

private noncomputable def p26_ent_462 : DagTree :=
  DagTree.entry 438209683656 76640997383 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_463 : DagTree :=
  DagTree.entry 438478053576 76372627463 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_464 : DagTree := DagTree.split p26_ent_462 1022870626776 p26_ent_463

private noncomputable def p26_ent_465 : DagTree :=
  DagTree.entry 441393127624 73457553415 584660943120 [(1, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_466 : DagTree :=
  DagTree.entry 441665724552 73184956487 584660943120 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_467 : DagTree := DagTree.split p26_ent_465 1026054070744 p26_ent_466

private noncomputable def p26_sub_468 : DagTree := DagTree.split p26_sub_464 1023138996696 p26_sub_467

private noncomputable def p26_ent_469 : DagTree :=
  DagTree.entry 482111414791 57184712 551978861584 [(6, .toTable 4)]

private noncomputable def p26_ent_470 : DagTree :=
  DagTree.entry 481038181127 3227538648 554075981856 [(6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333148423, opp0 := 552983352536, next0 := 1108126763040, footprint := 80, threats := ⟨206208761856, 2129920, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333148423, opp0 := 552983352536, next0 := 1108126763040, footprint := 47, threats := ⟨3222024387, 6125535, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_471 : DagTree := DagTree.split p26_ent_469 1034090276375 p26_ent_470

private noncomputable def p26_ent_472 : DagTree :=
  DagTree.entry 481038246663 3227571416 554076080160 [(6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 485333213959, opp0 := 552983385304, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2129920, 128, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 485333213959, opp0 := 552983385304, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125535, 798787, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_473 : DagTree :=
  DagTree.entry 481122058248 3256877079 554189197408 []

private noncomputable def p26_ent_474 : DagTree :=
  DagTree.entry 481122058248 3261071367 554193391696 []

private noncomputable def p26_sub_475 : DagTree := DagTree.split p26_ent_473 1035311255656 p26_ent_474

private noncomputable def p26_sub_476 : DagTree := DagTree.split p26_ent_472 1035114326823 p26_sub_475

private noncomputable def p26_sub_477 : DagTree := DagTree.split p26_sub_471 1035114162983 p26_sub_476

private noncomputable def p26_sub_478 : DagTree := DagTree.split p26_sub_468 1026326667672 p26_sub_477

noncomputable def p26_chunk_479 : DagTree := p26_sub_478

noncomputable def p26_node_480 : DagTree := DagTree.split p26_chunk_461 1017722089752 p26_chunk_479

private noncomputable def p26_ent_481 : DagTree :=
  DagTree.entry 481122058248 3391094791 554323415120 []

private noncomputable def p26_ent_482 : DagTree :=
  DagTree.entry 485333139464 11813257223 566956658768 [(6, .toTable 0)]

private noncomputable def p26_sub_483 : DagTree := DagTree.split p26_ent_481 1035445473368 p26_ent_482

private noncomputable def p26_ent_484 : DagTree :=
  DagTree.entry 137543102548 894444290059 1101797654688 []

private noncomputable def p26_ent_485 : DagTree :=
  DagTree.entry 138564346008 893353726023 1101728334112 [(1, .toTable 4)]

private noncomputable def p26_sub_486 : DagTree := DagTree.split p26_ent_484 1239340757236 p26_ent_485

private noncomputable def p26_sub_487 : DagTree := DagTree.split p26_sub_483 1052289798232 p26_sub_486

private noncomputable def p26_ent_488 : DagTree :=
  DagTree.entry 138631454872 893353726279 1101795443232 [(4, .toTable 2)]

private noncomputable def p26_ent_489 : DagTree :=
  DagTree.entry 138631471256 893487944007 1101929677344 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 40)))]

private noncomputable def p26_sub_490 : DagTree := DagTree.split p26_ent_488 1240426898104 p26_ent_489

private noncomputable def p26_ent_491 : DagTree :=
  DagTree.entry 138720055446 893405628233 1101935945760 [(2, .toTable 4)]

private noncomputable def p26_ent_492 : DagTree :=
  DagTree.entry 138834894936 893555150855 1102200307872 []

private noncomputable def p26_ent_493 : DagTree :=
  DagTree.entry 138834894936 893559279623 1102204436640 []

private noncomputable def p26_sub_494 : DagTree := DagTree.split p26_ent_492 1241035202808 p26_ent_493

private noncomputable def p26_sub_495 : DagTree := DagTree.split p26_ent_491 1240656001206 p26_sub_494

private noncomputable def p26_sub_496 : DagTree := DagTree.split p26_sub_490 1240561148600 p26_sub_495

private noncomputable def p26_sub_497 : DagTree := DagTree.split p26_sub_487 1240292680120 p26_sub_496

noncomputable def p26_chunk_498 : DagTree := p26_sub_497

private noncomputable def p26_ent_499 : DagTree :=
  DagTree.entry 138988490902 893405636425 1102204389408 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138988523670, opp0 := 893405652809, next0 := 1102204438560, footprint := 68, threats := ⟨206158442496, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 138988523670, opp0 := 893405652809, next0 := 1102204438560, footprint := 59, threats := ⟨3272343747, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 141135974550, opp0 := 1992917264201, next0 := 2203863500832, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 141135974550, opp0 := 1992917264201, next0 := 2203863500832, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_500 : DagTree :=
  DagTree.entry 137626935962 896642093381 1104079291424 [(4, .toTable 3)]

private noncomputable def p26_sub_501 : DagTree := DagTree.split p26_ent_499 1241192880310 p26_ent_500

private noncomputable def p26_ent_502 : DagTree :=
  DagTree.entry 137626936986 896642158917 1104079357984 [(4, .toTable 3)]

private noncomputable def p26_ent_503 : DagTree :=
  DagTree.entry 137627001498 896642094405 1104079357984 [(4, .toTable 3)]

private noncomputable def p26_sub_504 : DagTree := DagTree.split p26_ent_502 1241706294970 p26_ent_503

private noncomputable def p26_sub_505 : DagTree := DagTree.split p26_sub_501 1241706227386 p26_sub_504

private noncomputable def p26_ent_506 : DagTree :=
  DagTree.entry 137626927830 896910504201 1104347694112 [(2, .toTable 3)]

private noncomputable def p26_ent_507 : DagTree :=
  DagTree.entry 137626927834 896910504197 1104347694112 [(2, .toTable 3)]

private noncomputable def p26_sub_508 : DagTree := DagTree.split p26_ent_506 1241974621942 p26_ent_507

private noncomputable def p26_ent_509 : DagTree :=
  DagTree.entry 137631122134 896910536969 1104351921184 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_510 : DagTree :=
  DagTree.entry 137631122138 896910536965 1104351921184 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_511 : DagTree :=
  DagTree.entry 137631130266 896910528837 1104351921184 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_512 : DagTree := DagTree.split p26_ent_510 1241983043322 p26_ent_511

private noncomputable def p26_sub_513 : DagTree := DagTree.split p26_ent_509 1241983043318 p26_sub_512

private noncomputable def p26_sub_514 : DagTree := DagTree.split p26_sub_508 1241974621946 p26_sub_513

private noncomputable def p26_sub_515 : DagTree := DagTree.split p26_sub_505 1241706359482 p26_sub_514

noncomputable def p26_chunk_516 : DagTree := p26_sub_515

noncomputable def p26_node_517 : DagTree := DagTree.split p26_chunk_498 1241039331576 p26_chunk_516

noncomputable def p26_node_518 : DagTree := DagTree.split p26_node_480 1035315449944 p26_node_517

private noncomputable def p26_ent_519 : DagTree :=
  DagTree.entry 137631131290 896910594373 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_520 : DagTree :=
  DagTree.entry 137631195802 896910529861 1104351987744 [(5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_sub_521 : DagTree := DagTree.split p26_ent_519 1241983119034 p26_ent_520

private noncomputable def p26_ent_522 : DagTree :=
  DagTree.entry 138564345944 895501209607 1103875817632 [(3, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p26_ent_523 : DagTree :=
  DagTree.entry 138564347592 895501209879 1103875819552 [(3, .toTable 4), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138631456456, opp0 := 1995012837655, next0 := 2203454556192, footprint := 36, threats := ⟨3221237760, 2129920, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138631456456, opp0 := 1995012837655, next0 := 2203454556192, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_524 : DagTree := DagTree.split p26_ent_522 1242440163576 p26_ent_523

private noncomputable def p26_sub_525 : DagTree := DagTree.split p26_sub_521 1241983183546 p26_sub_524

private noncomputable def p26_ent_526 : DagTree :=
  DagTree.entry 138564362904 895501209927 1103875834912 [(2, .toTable 4)]

private noncomputable def p26_ent_527 : DagTree :=
  DagTree.entry 138566443096 895568318471 1103945023648 [(4, .toTable 1)]

private noncomputable def p26_sub_528 : DagTree := DagTree.split p26_ent_526 1242440197816 p26_ent_527

private noncomputable def p26_ent_529 : DagTree :=
  DagTree.entry 138570637976 895568318791 1103949218848 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1238082265752, opp0 := 895568319815, next0 := 2203460847648, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1238082265752, opp0 := 895568319815, next0 := 2203460847648, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.safePairs 0))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 138570639000, opp0 := 1995079946567, next0 := 2203460847648, footprint := 36, threats := ⟨3221237760, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 138570639000, opp0 := 1995079946567, next0 := 2203460847648, footprint := 91, threats := ⟨206209548483, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_530 : DagTree :=
  DagTree.entry 138631471768 895501242695 1103942976544 []

private noncomputable def p26_ent_531 : DagTree :=
  DagTree.entry 138631454808 895503306759 1103945023648 [(4, .toTable 2)]

private noncomputable def p26_sub_532 : DagTree := DagTree.split p26_ent_530 1242574448312 p26_ent_531

private noncomputable def p26_sub_533 : DagTree := DagTree.split p26_ent_529 1242519856824 p26_sub_532

private noncomputable def p26_sub_534 : DagTree := DagTree.split p26_sub_528 1242511466744 p26_sub_533

private noncomputable def p26_sub_535 : DagTree := DagTree.split p26_sub_525 1242440167144 p26_sub_534

noncomputable def p26_chunk_536 : DagTree := p26_sub_535

private noncomputable def p26_ent_537 : DagTree :=
  DagTree.entry 138631456456 895503307031 1103945025568 [(4, .toTable 2)]

private noncomputable def p26_ent_538 : DagTree :=
  DagTree.entry 138566443162 895702536261 1104079241504 [(1, .toTable 2)]

private noncomputable def p26_sub_539 : DagTree := DagTree.split p26_ent_537 1242576482024 p26_ent_538

private noncomputable def p26_ent_540 : DagTree :=
  DagTree.entry 138566443224 895702536199 1104079241504 [(1, .toTable 2)]

private noncomputable def p26_ent_541 : DagTree :=
  DagTree.entry 138566459546 895702536517 1104079258144 []

private noncomputable def p26_sub_542 : DagTree := DagTree.split p26_ent_540 1242645684728 p26_ent_541

private noncomputable def p26_sub_543 : DagTree := DagTree.split p26_sub_539 1242645684666 p26_sub_542

private noncomputable def p26_ent_544 : DagTree :=
  DagTree.entry 138566459608 895702536455 1104079258144 []

private noncomputable def p26_ent_545 : DagTree :=
  DagTree.entry 138570654360 895702536519 1104083452960 []

private noncomputable def p26_sub_546 : DagTree := DagTree.split p26_ent_544 1242645717752 p26_ent_545

private noncomputable def p26_ent_547 : DagTree :=
  DagTree.entry 138585837571 895687327808 1104083427460 [(0, .toTable 0), (1, .toTable 1), (2, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p26_ent_548 : DagTree :=
  DagTree.entry 138585837579 895687327812 1104083427472 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 2), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p26_ent_549 : DagTree :=
  DagTree.entry 138585837707 895687327828 1104083427616 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p26_sub_550 : DagTree := DagTree.split p26_ent_548 1242669265051 p26_ent_549

private noncomputable def p26_sub_551 : DagTree := DagTree.split p26_ent_547 1242669265031 p26_sub_550

private noncomputable def p26_sub_552 : DagTree := DagTree.split p26_sub_546 1242654107320 p26_sub_551

private noncomputable def p26_sub_553 : DagTree := DagTree.split p26_sub_543 1242645717690 p26_sub_552

noncomputable def p26_chunk_554 : DagTree := p26_sub_553

noncomputable def p26_node_555 : DagTree := DagTree.split p26_chunk_536 1242576478456 p26_chunk_554

private noncomputable def p26_ent_556 : DagTree :=
  DagTree.entry 138585837827 895687327936 1104083427844 [(0, .toTable 2), (1, .toTable 0), (4, .toMirror 6), (6, .toTable 0)]

private noncomputable def p26_ent_557 : DagTree :=
  DagTree.entry 138585837835 895687327940 1104083427856 []

private noncomputable def p26_sub_558 : DagTree := DagTree.split p26_ent_556 1242669265671 p26_ent_557

private noncomputable def p26_ent_559 : DagTree :=
  DagTree.entry 138585837831 895687328448 1104083428360 [(0, .toTable 2)]

private noncomputable def p26_ent_560 : DagTree :=
  DagTree.entry 138585837575 895687336000 1104083435656 [(0, .toTable 2)]

private noncomputable def p26_sub_561 : DagTree := DagTree.split p26_ent_559 1242669266191 p26_ent_560

private noncomputable def p26_sub_562 : DagTree := DagTree.split p26_sub_558 1242669265691 p26_sub_561

private noncomputable def p26_ent_563 : DagTree :=
  DagTree.entry 138585846019 895687327940 1104083436040 []

private noncomputable def p26_ent_564 : DagTree :=
  DagTree.entry 138585846023 895687328456 1104083436560 []

private noncomputable def p26_sub_565 : DagTree := DagTree.split p26_ent_563 1242669282059 p26_ent_564

private noncomputable def p26_ent_566 : DagTree :=
  DagTree.entry 138585853959 895687336008 1104083452048 []

private noncomputable def p26_ent_567 : DagTree :=
  DagTree.entry 138585853963 895687336004 1104083452048 []

private noncomputable def p26_ent_568 : DagTree :=
  DagTree.entry 138631471192 895637524487 1104079257760 []

private noncomputable def p26_sub_569 : DagTree := DagTree.split p26_ent_567 1242669306011 p26_ent_568

private noncomputable def p26_sub_570 : DagTree := DagTree.split p26_ent_566 1242669306007 p26_sub_569

private noncomputable def p26_sub_571 : DagTree := DagTree.split p26_sub_565 1242669282583 p26_sub_570

private noncomputable def p26_sub_572 : DagTree := DagTree.split p26_sub_562 1242669273231 p26_sub_571

noncomputable def p26_chunk_573 : DagTree := p26_sub_572

private noncomputable def p26_ent_574 : DagTree :=
  DagTree.entry 138631472840 895637524759 1104079259680 []

private noncomputable def p26_ent_575 : DagTree :=
  DagTree.entry 138585837575 895955763264 1104351862920 [(0, .toTable 1)]

private noncomputable def p26_sub_576 : DagTree := DagTree.split p26_ent_574 1242710732520 p26_ent_575

private noncomputable def p26_ent_577 : DagTree :=
  DagTree.entry 138585837595 895955763268 1104351862944 [(1, .toTable 1), (2, .toTable 2), (6, .toTable 1)]

private noncomputable def p26_ent_578 : DagTree :=
  DagTree.entry 138585837703 895955763272 1104351863056 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p26_sub_579 : DagTree := DagTree.split p26_ent_577 1242937700539 p26_ent_578

private noncomputable def p26_sub_580 : DagTree := DagTree.split p26_sub_576 1242937700495 p26_sub_579

private noncomputable def p26_ent_581 : DagTree :=
  DagTree.entry 138585837851 895955763396 1104351863328 []

private noncomputable def p26_ent_582 : DagTree :=
  DagTree.entry 138585853979 895955771460 1104351887520 []

private noncomputable def p26_sub_583 : DagTree := DagTree.split p26_ent_581 1242937701179 p26_ent_582

private noncomputable def p26_ent_584 : DagTree :=
  DagTree.entry 138834894936 895702568967 1104347725984 []

private noncomputable def p26_ent_585 : DagTree :=
  DagTree.entry 138969096856 895572513095 1104351872032 []

private noncomputable def p26_ent_586 : DagTree :=
  DagTree.entry 139591464092 894430102339 1103831828512 [(2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1239103091868, opp0 := 894430167875, next0 := 2203343521824, footprint := 48, threats := ⟨3271557120, 3162368, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 1239103091868, opp0 := 894430167875, next0 := 2203343521824, footprint := 79, threats := ⟨206159229123, 5093087, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_587 : DagTree := DagTree.split p26_ent_585 1243320968888 p26_ent_586

private noncomputable def p26_sub_588 : DagTree := DagTree.split p26_ent_584 1243182620920 p26_sub_587

private noncomputable def p26_sub_589 : DagTree := DagTree.split p26_sub_583 1242937741499 p26_sub_588

private noncomputable def p26_sub_590 : DagTree := DagTree.split p26_sub_580 1242937700759 p26_sub_589

noncomputable def p26_chunk_591 : DagTree := p26_sub_590

noncomputable def p26_node_592 : DagTree := DagTree.split p26_chunk_573 1242710728952 p26_chunk_591

noncomputable def p26_node_593 : DagTree := DagTree.split p26_node_555 1242669265323 p26_node_592

noncomputable def p26_node_594 : DagTree := DagTree.split p26_node_518 1241983051450 p26_node_593

noncomputable def p26_node_595 : DagTree := DagTree.split p26_node_445 1008603570296 p26_node_594

noncomputable def p26_node_596 : DagTree := DagTree.split p26_node_296 967304489688 p26_node_595

private noncomputable def p26_ent_597 : DagTree :=
  DagTree.entry 139592488078 894429078353 1103831828512 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 894429143889, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 894429143889, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 1993940706129, next0 := 2207638423584, footprint := 20, threats := ⟨50343936, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 143887455374, opp0 := 1993940706129, next0 := 2207638423584, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_598 : DagTree :=
  DagTree.entry 139592553614 894445855569 1103848671264 [(4, .toTable 5)]

private noncomputable def p26_sub_599 : DagTree := DagTree.split p26_ent_597 1243424316590 p26_ent_598

private noncomputable def p26_ent_600 : DagTree :=
  DagTree.entry 139806377235 894466785996 1104083425312 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140074812691, opp0 := 894466790092, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 140074812691, opp0 := 894466790092, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 894735221452, next0 := 1104351864864, footprint := 96, threats := ⟨209379655680, 4194304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 894735221452, next0 := 1104351864864, footprint := 31, threats := ⟨51130563, 4061151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 898761753292, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 898761753292, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 1993978413772, next0 := 2203595057184, footprint := 48, threats := ⟨3271557120, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 139806381331, opp0 := 1993978413772, next0 := 2203595057184, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_601 : DagTree :=
  DagTree.entry 140662101134 893376308049 1103848671264 [(4, .toTable 5)]

private noncomputable def p26_sub_602 : DagTree := DagTree.split p26_ent_600 1243889802547 p26_ent_601

private noncomputable def p26_sub_603 : DagTree := DagTree.split p26_sub_599 1243441224878 p26_sub_602

private noncomputable def p26_ent_604 : DagTree :=
  DagTree.entry 140666229902 893372179281 1103848671264 [(4, .toTable 5)]

private noncomputable def p26_ent_605 : DagTree :=
  DagTree.entry 138564362328 899796176903 1108170801312 [(2, .toTable 4)]

private noncomputable def p26_sub_606 : DagTree := DagTree.split p26_ent_604 1244514901166 p26_ent_605

private noncomputable def p26_ent_607 : DagTree :=
  DagTree.entry 138564363976 899796177175 1108170803232 [(2, .toTable 4)]

private noncomputable def p26_ent_608 : DagTree :=
  DagTree.entry 138631471192 899796209671 1108237942944 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p26_sub_609 : DagTree := DagTree.split p26_ent_607 1246735167208 p26_ent_608

private noncomputable def p26_sub_610 : DagTree := DagTree.split p26_sub_606 1246735163640 p26_sub_609

private noncomputable def p26_sub_611 : DagTree := DagTree.split p26_sub_603 1244510772398 p26_sub_610

noncomputable def p26_chunk_612 : DagTree := p26_sub_611

private noncomputable def p26_ent_613 : DagTree :=
  DagTree.entry 138631472840 899796209943 1108237944864 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p26_ent_614 : DagTree :=
  DagTree.entry 139609265294 898724045649 1108143573024 [(4, .toTable 5)]

private noncomputable def p26_sub_615 : DagTree := DagTree.split p26_ent_613 1246869417704 p26_ent_614

private noncomputable def p26_ent_616 : DagTree :=
  DagTree.entry 141775089750 896591773833 1108177125664 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 164))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1241286717526, opp0 := 896591839369, next0 := 2207688818976, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1241286717526, opp0 := 896591839369, next0 := 2207688818976, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p26_ent_617 : DagTree :=
  DagTree.entry 141775155284 896591773707 1108177191072 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1241286783060, opp0 := 896591773835, next0 := 2207688818976, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1241286783060, opp0 := 896591773835, next0 := 2207688818976, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 6), (6, .toTable 5)]

private noncomputable def p26_sub_618 : DagTree := DagTree.split p26_ent_616 1249952215414 p26_ent_617

private noncomputable def p26_sub_619 : DagTree := DagTree.split p26_sub_615 1247752838318 p26_sub_618

private noncomputable def p26_ent_620 : DagTree :=
  DagTree.entry 143887520910 894479410001 1108177192992 []

private noncomputable def p26_ent_621 : DagTree :=
  DagTree.entry 144957068430 893409862481 1108177192992 []

private noncomputable def p26_sub_622 : DagTree := DagTree.split p26_ent_620 1252064713902 p26_ent_621

private noncomputable def p26_ent_623 : DagTree :=
  DagTree.entry 144961197198 893405733713 1108177192992 []

private noncomputable def p26_ent_624 : DagTree :=
  DagTree.entry 146070122582 900886741129 1116767125792 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1245581750358, opp0 := 918066610313, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1245581750358, opp0 := 918066610313, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249991766, opp0 := 2000398368905, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249991766, opp0 := 2000398368905, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_625 : DagTree :=
  DagTree.entry 146133000285 901025124354 1116968386720 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146401435741, opp0 := 901025189890, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146401435741, opp0 := 901025189890, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 901293559810, next0 := 1117236887712, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 901293559810, next0 := 1117236887712, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 918204993538, next0 := 1134148321440, footprint := 80, threats := ⟨206208761856, 4718592, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 918204993538, next0 := 1134148321440, footprint := 47, threats := ⟨3222024387, 3536863, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 2000536752130, next0 := 2216480080032, footprint := 48, threats := ⟨3271557120, 4194304, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 146133065821, opp0 := 2000536752130, next0 := 2216480080032, footprint := 79, threats := ⟨206159229123, 4061151, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_626 : DagTree := DagTree.split p26_ent_624 1262837248374 p26_ent_625

private noncomputable def p26_sub_627 : DagTree := DagTree.split p26_ent_623 1253138390190 p26_sub_626

private noncomputable def p26_sub_628 : DagTree := DagTree.split p26_sub_622 1253134261422 p26_sub_627

private noncomputable def p26_sub_629 : DagTree := DagTree.split p26_sub_619 1249952346356 p26_sub_628

noncomputable def p26_chunk_630 : DagTree := p26_sub_629

noncomputable def p26_node_631 : DagTree := DagTree.split p26_chunk_612 1246869414136 p26_chunk_630

private noncomputable def p26_ent_632 : DagTree :=
  DagTree.entry 148199199886 898757600081 1116767062048 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 0)))]

private noncomputable def p26_ent_633 : DagTree :=
  DagTree.entry 152557061395 894601003724 1116968327200 []

private noncomputable def p26_sub_634 : DagTree := DagTree.split p26_ent_632 1264966261934 p26_ent_633

private noncomputable def p26_ent_635 : DagTree :=
  DagTree.entry 163249926356 900886741003 1133946929440 [(1, .toExpr 1 (C4Expr.staticThreat (.safePairs 0))), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1262761554132, opp0 := 900886806539, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 1262761554132, opp0 := 900886806539, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 163249991892, opp0 := 2000398368779, next0 := 2233458622752, footprint := 18, threats := ⟨50331840, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 4) ({ w := 7, h := 5, mine0 := 163249991892, opp0 := 2000398368779, next0 := 2233458622752, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_636 : DagTree :=
  DagTree.entry 206262587416 825053716487 1101126565984 [(1, .toTable 1), (3, .toTable 5), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266781720, opp0 := 1924565344263, next0 := 2200642388064, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 206266781720, opp0 := 1924565344263, next0 := 2200642388064, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_637 : DagTree := DagTree.split p26_ent_635 1297196855796 p26_ent_636

private noncomputable def p26_sub_638 : DagTree := DagTree.split p26_sub_634 1269525388595 p26_sub_637

private noncomputable def p26_ent_639 : DagTree :=
  DagTree.entry 206262587544 825053716551 1101126566176 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 206266781848, opp0 := 825053716807, next0 := 1101130760736, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 206266781848, opp0 := 825053716807, next0 := 1101130760736, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_640 : DagTree :=
  DagTree.entry 207336251397 825053728770 1102200242248 [(5, .toTable 0)]

private noncomputable def p26_sub_641 : DagTree := DagTree.split p26_ent_639 1307389153720 p26_ent_640

private noncomputable def p26_ent_642 : DagTree :=
  DagTree.entry 207336329240 825057910791 1102204502112 []

private noncomputable def p26_ent_643 : DagTree :=
  DagTree.entry 206244151384 827890597895 1103945011360 [(2, .toTable 1)]

private noncomputable def p26_ent_644 : DagTree :=
  DagTree.entry 206244151512 827890601991 1103945015584 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p26_sub_645 : DagTree := DagTree.split p26_ent_643 1310189162744 p26_ent_644

private noncomputable def p26_sub_646 : DagTree := DagTree.split p26_ent_642 1309540831352 p26_sub_645

private noncomputable def p26_sub_647 : DagTree := DagTree.split p26_sub_641 1309536493645 p26_sub_646

private noncomputable def p26_sub_648 : DagTree := DagTree.split p26_sub_638 1307389153400 p26_sub_647

noncomputable def p26_chunk_649 : DagTree := p26_sub_648

private noncomputable def p26_ent_650 : DagTree :=
  DagTree.entry 206244151768 827890610183 1103945024032 []

private noncomputable def p26_ent_651 : DagTree :=
  DagTree.entry 206244159704 827890602247 1103945024032 [(4, .toTable 2)]

private noncomputable def p26_sub_652 : DagTree := DagTree.split p26_ent_650 1310189175800 p26_ent_651

private noncomputable def p26_ent_653 : DagTree :=
  DagTree.entry 206244151768 827894796295 1103949210144 []

private noncomputable def p26_ent_654 : DagTree :=
  DagTree.entry 206244151768 828024819719 1104079233568 []

private noncomputable def p26_sub_655 : DagTree := DagTree.split p26_ent_653 1310193361912 p26_ent_654

private noncomputable def p26_sub_656 : DagTree := DagTree.split p26_sub_652 1310189183736 p26_sub_655

private noncomputable def p26_ent_657 : DagTree :=
  DagTree.entry 206244176088 828024819975 1104079258144 []

private noncomputable def p26_ent_658 : DagTree :=
  DagTree.entry 207336251405 827201212418 1104347725904 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 5), (3, .toTable 5), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 0)]

private noncomputable def p26_sub_659 : DagTree := DagTree.split p26_ent_657 1310323434232 p26_ent_658

private noncomputable def p26_ent_660 : DagTree :=
  DagTree.entry 207336251469 827201212434 1104347725984 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207340445773, opp0 := 827201277970, next0 := 1104351985824, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 207340445773, opp0 := 827201277970, next0 := 1104351985824, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 827205406738, next0 := 1104351985824, footprint := 96, threats := ⟨209379655680, 4194304, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 827205406738, next0 := 1104351985824, footprint := 31, threats := ⟨51130563, 4061151, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 831496179730, next0 := 1108642758816, footprint := 72, threats := ⟨206159216640, 2129920, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 831496179730, next0 := 1108642758816, footprint := 55, threats := ⟨3271569603, 6125535, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 1926712840210, next0 := 2203859419296, footprint := 40, threats := ⟨3222011904, 6328320, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 207336317005, opp0 := 1926712840210, next0 := 2203859419296, footprint := 87, threats := ⟨206208774339, 1927135, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_661 : DagTree :=
  DagTree.entry 208374862154 825898303621 1104083427856 []

private noncomputable def p26_ent_662 : DagTree :=
  DagTree.entry 208643297610 825898304133 1104351863824 []

private noncomputable def p26_sub_663 : DagTree := DagTree.split p26_ent_661 1312458290010 p26_ent_662

private noncomputable def p26_sub_664 : DagTree := DagTree.split p26_ent_660 1311683977453 p26_sub_663

private noncomputable def p26_sub_665 : DagTree := DagTree.split p26_sub_659 1311683977309 p26_sub_664

private noncomputable def p26_sub_666 : DagTree := DagTree.split p26_sub_656 1310323385336 p26_sub_665

noncomputable def p26_chunk_667 : DagTree := p26_sub_666

noncomputable def p26_node_668 : DagTree := DagTree.split p26_chunk_649 1310189167096 p26_chunk_667

noncomputable def p26_node_669 : DagTree := DagTree.split p26_node_631 1263101387005 p26_node_668

private noncomputable def p26_ent_670 : DagTree :=
  DagTree.entry 210455232580 827857043459 1108122538120 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 5), (3, .toTable 2), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_671 : DagTree :=
  DagTree.entry 210455232716 827857047571 1108122542368 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_672 : DagTree := DagTree.split p26_ent_670 1318577770700 p26_ent_671

private noncomputable def p26_ent_673 : DagTree :=
  DagTree.entry 210455236676 827857043467 1108122542224 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p26_ent_674 : DagTree :=
  DagTree.entry 210455236676 827857043587 1108122542344 [(4, .toTable 1)]

private noncomputable def p26_sub_675 : DagTree := DagTree.split p26_ent_673 1318577778900 p26_ent_674

private noncomputable def p26_sub_676 : DagTree := DagTree.split p26_sub_672 1318577775084 p26_sub_675

private noncomputable def p26_ent_677 : DagTree :=
  DagTree.entry 210455232972 827857055763 1108122550816 []

private noncomputable def p26_ent_678 : DagTree :=
  DagTree.entry 210455240908 827857047827 1108122550816 [(1, .toTable 2), (2, .toTable 4), (3, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p26_sub_679 : DagTree := DagTree.split p26_ent_677 1318577783788 p26_ent_678

private noncomputable def p26_ent_680 : DagTree :=
  DagTree.entry 210455245460 827857044811 1108122552352 [(2, .toTable 4)]

private noncomputable def p26_ent_681 : DagTree :=
  DagTree.entry 210455257292 827857048339 1108122567712 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 827857049363, next0 := 1108126763040, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 827857049363, next0 := 1108126763040, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toTable 2), (5, .toTable 1), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 1927368676115, next0 := 2207638389792, footprint := 18, threats := ⟨50331840, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 1927368676115, next0 := 2207638389792, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_682 : DagTree :=
  DagTree.entry 210455232724 827861237771 1108126732576 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_683 : DagTree := DagTree.split p26_ent_681 1318577825004 p26_ent_682

private noncomputable def p26_sub_684 : DagTree := DagTree.split p26_ent_680 1318577797812 p26_sub_683

private noncomputable def p26_sub_685 : DagTree := DagTree.split p26_sub_679 1318577791724 p26_sub_684

private noncomputable def p26_sub_686 : DagTree := DagTree.split p26_sub_676 1318577779020 p26_sub_685

noncomputable def p26_chunk_687 : DagTree := p26_sub_686

private noncomputable def p26_ent_688 : DagTree :=
  DagTree.entry 210455233236 827861238027 1108126733344 [(1, .toTable 2), (2, .toTable 5), (4, .toTable 4), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p26_ent_689 : DagTree :=
  DagTree.entry 210455233428 827861237835 1108126733344 [(1, .toTable 5)]

private noncomputable def p26_sub_690 : DagTree := DagTree.split p26_ent_688 1318581966580 p26_ent_689

private noncomputable def p26_ent_691 : DagTree :=
  DagTree.entry 210455232972 827861241875 1108126736928 []

private noncomputable def p26_ent_692 : DagTree :=
  DagTree.entry 210455232980 827861241867 1108126736928 [(1, .toTable 5)]

private noncomputable def p26_sub_693 : DagTree := DagTree.split p26_ent_691 1318581969900 p26_ent_692

private noncomputable def p26_sub_694 : DagTree := DagTree.split p26_sub_690 1318581966772 p26_sub_693

private noncomputable def p26_ent_695 : DagTree :=
  DagTree.entry 210455236676 827861237763 1108126736520 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171268, opp0 := 827878014979, next0 := 1116733448328, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171268, opp0 := 827878014979, next0 := 1116733448328, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_696 : DagTree :=
  DagTree.entry 210455236948 827861237899 1108126736928 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171540, opp0 := 827878015115, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171540, opp0 := 827878015115, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_697 : DagTree := DagTree.split p26_ent_695 1318581973196 p26_ent_696

private noncomputable def p26_ent_698 : DagTree :=
  DagTree.entry 210455237332 827861239051 1108126738464 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171924, opp0 := 827878016267, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171924, opp0 := 827878016267, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_699 : DagTree :=
  DagTree.entry 210455237972 827861238411 1108126738464 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172564, opp0 := 827878015627, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045172564, opp0 := 827878015627, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_700 : DagTree :=
  DagTree.entry 210455290060 827861242643 1108126794784 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455291084, opp0 := 827861308179, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210455291084, opp0 := 827861308179, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_701 : DagTree := DagTree.split p26_ent_699 1318581976436 p26_ent_700

private noncomputable def p26_sub_702 : DagTree := DagTree.split p26_ent_698 1318581975796 p26_sub_701

private noncomputable def p26_sub_703 : DagTree := DagTree.split p26_sub_697 1318581973876 p26_sub_702

private noncomputable def p26_sub_704 : DagTree := DagTree.split p26_sub_694 1318581969908 p26_sub_703

noncomputable def p26_chunk_705 : DagTree := p26_sub_704

noncomputable def p26_node_706 : DagTree := DagTree.split p26_chunk_687 1318581965300 p26_chunk_705

private noncomputable def p26_ent_707 : DagTree :=
  DagTree.entry 210459426888 827857043463 1108126732432 [(0, .toTable 2), (1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_708 : DagTree :=
  DagTree.entry 210459426968 827857043527 1108126732576 [(1, .toTable 5), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (4, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_sub_709 : DagTree := DagTree.split p26_ent_707 1318586159320 p26_ent_708

private noncomputable def p26_ent_710 : DagTree :=
  DagTree.entry 210459430984 827857043479 1108126736544 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049365576, opp0 := 827873820695, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219049365576, opp0 := 827873820695, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_711 : DagTree :=
  DagTree.entry 210459451596 827857081107 1108126794784 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 827857082131, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 827857082131, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 827857146643, next0 := 1108126861344, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 827857146643, next0 := 1108126861344, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 1927368708883, next0 := 2207638423584, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 1927368708883, next0 := 2207638423584, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_712 : DagTree := DagTree.split p26_ent_710 1318586167528 p26_ent_711

private noncomputable def p26_sub_713 : DagTree := DagTree.split p26_sub_709 1318586159544 p26_sub_712

private noncomputable def p26_ent_714 : DagTree :=
  DagTree.entry 210455232668 827873820739 1108139315488 [(1, .toTable 6), (2, .toTable 2), (3, .toTable 6), (4, .toTable 4), (5, .toTable 2), (6, .toTable 5)]

private noncomputable def p26_ent_715 : DagTree :=
  DagTree.entry 210455232724 827873820683 1108139315488 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_sub_716 : DagTree := DagTree.split p26_ent_714 1318594548156 p26_ent_715

private noncomputable def p26_ent_717 : DagTree :=
  DagTree.entry 210455233308 827873820867 1108139316256 [(1, .toTable 2), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_ent_718 : DagTree :=
  DagTree.entry 210455232604 827873824771 1108139319456 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 827873832963, next0 := 1108139344032, footprint := 72, threats := ⟨206159216640, 798850, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 210455248988, opp0 := 827873832963, next0 := 1108139344032, footprint := 55, threats := ⟨3271569603, 7456605, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 827878019075, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 827878019075, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 1), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927385452547, next0 := 2216240881824, footprint := 40, threats := ⟨3222011904, 2109570, 270336, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045167196, opp0 := 1927385452547, next0 := 2216240881824, footprint := 87, threats := ⟨206208774339, 6145885, 528579, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_719 : DagTree :=
  DagTree.entry 210455232860 827873824899 1108139319840 []

private noncomputable def p26_sub_720 : DagTree := DagTree.split p26_ent_718 1318594552060 p26_ent_719

private noncomputable def p26_sub_721 : DagTree := DagTree.split p26_ent_717 1318594549564 p26_sub_720

private noncomputable def p26_sub_722 : DagTree := DagTree.split p26_sub_716 1318594548212 p26_sub_721

private noncomputable def p26_sub_723 : DagTree := DagTree.split p26_sub_713 1318586246380 p26_sub_722

noncomputable def p26_chunk_724 : DagTree := p26_sub_723

private noncomputable def p26_ent_725 : DagTree :=
  DagTree.entry 210455232972 827873824787 1108139319840 []

private noncomputable def p26_ent_726 : DagTree :=
  DagTree.entry 210455232980 827873824779 1108139319840 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p26_sub_727 : DagTree := DagTree.split p26_ent_725 1318594552812 p26_ent_726

private noncomputable def p26_ent_728 : DagTree :=
  DagTree.entry 210455236932 827873820803 1108139319816 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (1, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171524, opp0 := 827878015107, next0 := 1116733448712, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045171524, opp0 := 827878015107, next0 := 1116733448712, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toTable 0), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045171524, opp0 := 1927385448579, next0 := 2216240882184, footprint := 40, threats := ⟨3222011904, 8322, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045171524, opp0 := 1927385448579, next0 := 2216240882184, footprint := 87, threats := ⟨206208774339, 8247133, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_729 : DagTree :=
  DagTree.entry 210455237404 827873821891 1108139321376 []

private noncomputable def p26_sub_730 : DagTree := DagTree.split p26_ent_728 1318594556748 p26_ent_729

private noncomputable def p26_sub_731 : DagTree := DagTree.split p26_sub_727 1318594552820 p26_sub_730

private noncomputable def p26_ent_732 : DagTree :=
  DagTree.entry 210455237916 827873821379 1108139321376 []

private noncomputable def p26_ent_733 : DagTree :=
  DagTree.entry 210455237964 827873821331 1108139321376 []

private noncomputable def p26_sub_734 : DagTree := DagTree.split p26_ent_732 1318594559292 p26_ent_733

private noncomputable def p26_ent_735 : DagTree :=
  DagTree.entry 210455238292 827873821003 1108139321376 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 827878015307, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 827878015307, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 1927385448779, next0 := 2216240883744, footprint := 40, threats := ⟨3222011904, 8192, 262144, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219045172884, opp0 := 1927385448779, next0 := 2216240883744, footprint := 87, threats := ⟨206208774339, 8247263, 536771, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_736 : DagTree :=
  DagTree.entry 210455240860 827873824835 1108139327776 []

private noncomputable def p26_ent_737 : DagTree :=
  DagTree.entry 210455232972 827878014995 1108143510048 [(1, .toTable 1)]

private noncomputable def p26_sub_738 : DagTree := DagTree.split p26_ent_736 1318594568636 p26_ent_737

private noncomputable def p26_sub_739 : DagTree := DagTree.split p26_ent_735 1318594559668 p26_sub_738

private noncomputable def p26_sub_740 : DagTree := DagTree.split p26_sub_734 1318594559340 p26_sub_739

private noncomputable def p26_sub_741 : DagTree := DagTree.split p26_sub_731 1318594558780 p26_sub_740

noncomputable def p26_chunk_742 : DagTree := p26_sub_741

noncomputable def p26_node_743 : DagTree := DagTree.split p26_chunk_724 1318594552700 p26_chunk_742

noncomputable def p26_node_744 : DagTree := DagTree.split p26_node_706 1318582084844 p26_node_743

noncomputable def p26_node_745 : DagTree := DagTree.split p26_node_669 1312995161434 p26_node_744

private noncomputable def p26_ent_746 : DagTree :=
  DagTree.entry 210455232980 827878014987 1108143510048 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p26_ent_747 : DagTree :=
  DagTree.entry 210455233996 827878015507 1108143511584 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966861772, opp0 := 827911569939, next0 := 2207688693792, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966861772, opp0 := 827911569939, next0 := 2207688693792, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 1927389643283, next0 := 2207688693792, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788428, opp0 := 1927389643283, next0 := 2207688693792, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_748 : DagTree := DagTree.split p26_ent_746 1318598743028 p26_ent_747

private noncomputable def p26_ent_749 : DagTree :=
  DagTree.entry 210455234204 827878015299 1108143511584 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 827878019395, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 827878019395, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927389643075, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219045168796, opp0 := 1927389643075, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_750 : DagTree :=
  DagTree.entry 210455234332 827878015171 1108143511584 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966862108, opp0 := 827911569603, next0 := 2207688693792, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966862108, opp0 := 827911569603, next0 := 2207688693792, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 1927389642947, next0 := 2207688693792, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 210488788764, opp0 := 1927389642947, next0 := 2207688693792, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_751 : DagTree := DagTree.split p26_ent_749 1318598745788 p26_ent_750

private noncomputable def p26_sub_752 : DagTree := DagTree.split p26_sub_748 1318598745580 p26_sub_751

private noncomputable def p26_ent_753 : DagTree :=
  DagTree.entry 210455245004 827878015251 1108143522336 [(4, .toTable 4)]

private noncomputable def p26_ent_754 : DagTree :=
  DagTree.entry 210459426904 827873820679 1108143509664 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219049361496, opp0 := 827873824775, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219049361496, opp0 := 827873824775, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p26_sub_755 : DagTree := DagTree.split p26_ent_753 1318598767340 p26_ent_754

private noncomputable def p26_ent_756 : DagTree :=
  DagTree.entry 210459427160 827873820807 1108143510048 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_757 : DagTree :=
  DagTree.entry 210472009748 827857043467 1108139315296 [(1, .toTable 1), (2, .toTable 5), (3, .toTable 2), (4, .toTable 1), (5, .toTable 4), (6, .toTable 2)]

private noncomputable def p26_sub_758 : DagTree := DagTree.split p26_ent_756 1318602937208 p26_ent_757

private noncomputable def p26_sub_759 : DagTree := DagTree.split p26_sub_755 1318602936568 p26_sub_758

private noncomputable def p26_sub_760 : DagTree := DagTree.split p26_sub_752 1318598745916 p26_sub_759

noncomputable def p26_chunk_761 : DagTree := p26_sub_760

private noncomputable def p26_ent_762 : DagTree :=
  DagTree.entry 210472009876 827857043531 1108139315488 [(1, .toTable 4), (2, .toTable 1), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p26_ent_763 : DagTree :=
  DagTree.entry 210472010388 827857043787 1108139316256 [(1, .toTable 5), (2, .toExpr 5 (C4Expr.staticThreat (.steady 20))), (3, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p26_sub_764 : DagTree := DagTree.split p26_ent_762 1318611325364 p26_ent_763

private noncomputable def p26_ent_765 : DagTree :=
  DagTree.entry 210472010132 827857047627 1108139319840 [(1, .toExpr 5 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944724, opp0 := 827861241931, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061944724, opp0 := 827861241931, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 2), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061944724, opp0 := 1927368675403, next0 := 2216240882208, footprint := 40, threats := ⟨3222011904, 2105345, 270400, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 219061944724, opp0 := 1927368675403, next0 := 2216240882208, footprint := 87, threats := ⟨206208774339, 6150110, 528515, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_766 : DagTree :=
  DagTree.entry 210472018124 827857064211 1108139344416 [(4, .toTable 4)]

private noncomputable def p26_sub_767 : DagTree := DagTree.split p26_ent_765 1318611329972 p26_ent_766

private noncomputable def p26_sub_768 : DagTree := DagTree.split p26_sub_764 1318611326644 p26_sub_767

private noncomputable def p26_ent_769 : DagTree :=
  DagTree.entry 210472022676 827857061195 1108139345952 [(4, .toTable 4)]

private noncomputable def p26_ent_770 : DagTree :=
  DagTree.entry 210472011156 827861238347 1108143511584 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945748, opp0 := 827861242443, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061945748, opp0 := 827861242443, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061945748, opp0 := 1927372866123, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2130440, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061945748, opp0 := 1927372866123, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_771 : DagTree := DagTree.split p26_ent_769 1318611368628 p26_ent_770

private noncomputable def p26_ent_772 : DagTree :=
  DagTree.entry 210472011412 827861238091 1108143511584 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 827861242187, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 827861242187, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toTable 4), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927372865867, next0 := 2216245073952, footprint := 36, threats := ⟨3221237760, 2129920, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 219061946004, opp0 := 1927372865867, next0 := 2216245073952, footprint := 91, threats := ⟨206209548483, 6125535, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_773 : DagTree :=
  DagTree.entry 210472013844 827861237771 1108143513696 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219061948436, opp0 := 827861237835, next0 := 1116733448352, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219061948436, opp0 := 827861237835, next0 := 1116733448352, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_774 : DagTree :=
  DagTree.entry 210472018124 827861242131 1108143522336 [(4, .toTable 4)]

private noncomputable def p26_sub_775 : DagTree := DagTree.split p26_ent_773 1318615527540 p26_ent_774

private noncomputable def p26_sub_776 : DagTree := DagTree.split p26_ent_772 1318615522996 p26_sub_775

private noncomputable def p26_sub_777 : DagTree := DagTree.split p26_sub_771 1318615522740 p26_sub_776

private noncomputable def p26_sub_778 : DagTree := DagTree.split p26_sub_768 1318611362540 p26_sub_777

noncomputable def p26_chunk_779 : DagTree := p26_sub_778

noncomputable def p26_node_780 : DagTree := DagTree.split p26_chunk_761 1318611325044 p26_chunk_779

private noncomputable def p26_ent_781 : DagTree :=
  DagTree.entry 210476204172 827857043795 1108143510048 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066138764, opp0 := 827857047891, next0 := 1116733448736, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219066138764, opp0 := 827857047891, next0 := 1116733448736, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_782 : DagTree :=
  DagTree.entry 210476205196 827857044307 1108143511584 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219066139788, opp0 := 827857048403, next0 := 1116733450272, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 219066139788, opp0 := 827857048403, next0 := 1116733450272, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 4 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 4 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_sub_783 : DagTree := DagTree.split p26_ent_781 1318619714220 p26_ent_782

private noncomputable def p26_ent_784 : DagTree :=
  DagTree.entry 210476246156 827857064787 1108143573024 [(4, .toExpr 4 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_ent_785 : DagTree :=
  DagTree.entry 210455232972 827907375123 1108172870176 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_sub_786 : DagTree := DagTree.split p26_ent_784 1318619819180 p26_ent_785

private noncomputable def p26_sub_787 : DagTree := DagTree.split p26_sub_783 1318619716780 p26_sub_786

private noncomputable def p26_ent_788 : DagTree :=
  DagTree.entry 210455236940 827907375235 1108172874256 []

private noncomputable def p26_ent_789 : DagTree :=
  DagTree.entry 210455246484 827907375435 1108172884000 [(2, .toTable 4)]

private noncomputable def p26_sub_790 : DagTree := DagTree.split p26_ent_788 1318628111196 p26_ent_789

private noncomputable def p26_ent_791 : DagTree :=
  DagTree.entry 210459427032 827907375111 1108177064224 [(1, .toTable 4), (2, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_792 : DagTree :=
  DagTree.entry 210472009812 827890597899 1108172869792 [(2, .toTable 4)]

private noncomputable def p26_ent_793 : DagTree :=
  DagTree.entry 210472018324 827890602059 1108172882464 [(2, .toTable 1)]

private noncomputable def p26_sub_794 : DagTree := DagTree.split p26_ent_792 1318644879604 p26_ent_793

private noncomputable def p26_sub_795 : DagTree := DagTree.split p26_ent_791 1318636491256 p26_sub_794

private noncomputable def p26_sub_796 : DagTree := DagTree.split p26_sub_790 1318628130484 p26_sub_795

private noncomputable def p26_sub_797 : DagTree := DagTree.split p26_sub_787 1318628103148 p26_sub_796

noncomputable def p26_chunk_798 : DagTree := p26_sub_797

private noncomputable def p26_ent_799 : DagTree :=
  DagTree.entry 210472018836 827890618443 1108172899360 [(1, .toTable 4)]

private noncomputable def p26_ent_800 : DagTree :=
  DagTree.entry 210488787156 827873820939 1108172870176 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_sub_801 : DagTree := DagTree.split p26_ent_799 1318644918196 p26_ent_800

private noncomputable def p26_ent_802 : DagTree :=
  DagTree.entry 210488787668 827878015243 1108177064992 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_ent_803 : DagTree :=
  DagTree.entry 210488791764 827878016267 1108177070112 []

private noncomputable def p26_sub_804 : DagTree := DagTree.split p26_ent_802 1318665852660 p26_ent_803

private noncomputable def p26_sub_805 : DagTree := DagTree.split p26_sub_801 1318661657332 p26_sub_804

private noncomputable def p26_ent_806 : DagTree :=
  DagTree.entry 210505564308 827857043787 1108172870176 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_807 : DagTree :=
  DagTree.entry 210505564308 827861237835 1108177064224 [(1, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_808 : DagTree := DagTree.split p26_ent_806 1318678434484 p26_ent_807

private noncomputable def p26_ent_809 : DagTree :=
  DagTree.entry 210505564820 827861238091 1108177064992 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_ent_810 : DagTree :=
  DagTree.entry 210505568916 827861239115 1108177070112 []

private noncomputable def p26_ent_811 : DagTree :=
  DagTree.entry 210488791252 827940929803 1108239983136 [(2, .toTable 1)]

private noncomputable def p26_sub_812 : DagTree := DagTree.split p26_ent_810 1318682639028 p26_ent_811

private noncomputable def p26_sub_813 : DagTree := DagTree.split p26_ent_809 1318682629812 p26_sub_812

private noncomputable def p26_sub_814 : DagTree := DagTree.split p26_sub_808 1318682628532 p26_sub_813

private noncomputable def p26_sub_815 : DagTree := DagTree.split p26_sub_805 1318665861876 p26_sub_814

noncomputable def p26_chunk_816 : DagTree := p26_sub_815

noncomputable def p26_node_817 : DagTree := DagTree.split p26_chunk_798 1318644900788 p26_chunk_816

noncomputable def p26_node_818 : DagTree := DagTree.split p26_node_780 1318615540460 p26_node_817

private noncomputable def p26_ent_819 : DagTree :=
  DagTree.entry 210488791764 827940937995 1108239991840 [(2, .toTable 3)]

private noncomputable def p26_ent_820 : DagTree :=
  DagTree.entry 210488788692 827945124107 1108244174880 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623006420, opp0 := 1927456751883, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210623006420, opp0 := 1927456751883, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_821 : DagTree := DagTree.split p26_ent_819 1318728783604 p26_ent_820

private noncomputable def p26_ent_822 : DagTree :=
  DagTree.entry 210492986068 827940954379 1108244202528 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p26_ent_823 : DagTree :=
  DagTree.entry 210505568404 827924152651 1108239983136 [(2, .toTable 1)]

private noncomputable def p26_sub_824 : DagTree := DagTree.split p26_ent_822 1318737188596 p26_ent_823

private noncomputable def p26_sub_825 : DagTree := DagTree.split p26_sub_821 1318732963572 p26_sub_824

private noncomputable def p26_ent_826 : DagTree :=
  DagTree.entry 210505568916 827924160843 1108239991840 [(2, .toTable 3)]

private noncomputable def p26_ent_827 : DagTree :=
  DagTree.entry 210505564564 827928346699 1108244173344 [(1, .toTable 1), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639782292, opp0 := 1927439974475, next0 := 2207890018848, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_828 : DagTree := DagTree.split p26_ent_826 1318745560756 p26_ent_827

private noncomputable def p26_ent_829 : DagTree :=
  DagTree.entry 210505565588 827928347211 1108244174880 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639783316, opp0 := 1927439974987, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_830 : DagTree :=
  DagTree.entry 210505565844 827928346955 1108244174880 [(4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639783572, opp0 := 1927439974731, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210639783572, opp0 := 1927439974731, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_831 : DagTree :=
  DagTree.entry 210509763220 827924177227 1108244202528 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p26_sub_832 : DagTree := DagTree.split p26_ent_830 1318749740724 p26_ent_831

private noncomputable def p26_sub_833 : DagTree := DagTree.split p26_ent_829 1318749740468 p26_sub_832

private noncomputable def p26_sub_834 : DagTree := DagTree.split p26_sub_828 1318749737908 p26_sub_833

private noncomputable def p26_sub_835 : DagTree := DagTree.split p26_sub_825 1318745551540 p26_sub_834

noncomputable def p26_chunk_836 : DagTree := p26_sub_835

private noncomputable def p26_ent_837 : DagTree :=
  DagTree.entry 210522341404 827907375107 1108239978592 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_ent_838 : DagTree :=
  DagTree.entry 210522341532 827907375171 1108239978784 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_sub_839 : DagTree := DagTree.split p26_ent_837 1318762319996 p26_ent_838

private noncomputable def p26_ent_840 : DagTree :=
  DagTree.entry 210522341588 827907375115 1108239978784 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_ent_841 : DagTree :=
  DagTree.entry 210522342228 827907375243 1108239979552 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_sub_842 : DagTree := DagTree.split p26_ent_840 1318762320372 p26_ent_841

private noncomputable def p26_sub_843 : DagTree := DagTree.split p26_sub_839 1318762320316 p26_sub_842

private noncomputable def p26_ent_844 : DagTree :=
  DagTree.entry 210522341468 827907379203 1108239982752 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 827911573507, next0 := 1108378394784, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 827911573507, next0 := 1108378394784, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927419006979, next0 := 2207885828256, footprint := 24, threats := ⟨51118080, 2109570, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210656559196, opp0 := 1927419006979, next0 := 2207885828256, footprint := 103, threats := ⟨209379668163, 6145885, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_845 : DagTree :=
  DagTree.entry 210522345756 827907375299 1108239983136 []

private noncomputable def p26_sub_846 : DagTree := DagTree.split p26_ent_844 1318762324220 p26_ent_845

private noncomputable def p26_ent_847 : DagTree :=
  DagTree.entry 210522346836 827907375755 1108239984672 [(5, .toTable 4)]

private noncomputable def p26_ent_848 : DagTree :=
  DagTree.entry 210522347036 827907375555 1108239984672 [(5, .toTable 4)]

private noncomputable def p26_ent_849 : DagTree :=
  DagTree.entry 210522355348 827907391819 1108240009248 [(5, .toTable 4)]

private noncomputable def p26_sub_850 : DagTree := DagTree.split p26_ent_848 1318762331708 p26_ent_849

private noncomputable def p26_sub_851 : DagTree := DagTree.split p26_ent_847 1318762331508 p26_sub_850

private noncomputable def p26_sub_852 : DagTree := DagTree.split p26_sub_846 1318762328892 p26_sub_851

private noncomputable def p26_sub_853 : DagTree := DagTree.split p26_sub_843 1318762321780 p26_sub_852

noncomputable def p26_chunk_854 : DagTree := p26_sub_853

noncomputable def p26_node_855 : DagTree := DagTree.split p26_chunk_836 1318753965748 p26_chunk_854

private noncomputable def p26_ent_856 : DagTree :=
  DagTree.entry 210522343068 827911569731 1108244174880 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 827911573827, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 827911573827, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 1927423197507, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560796, opp0 := 1927423197507, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_857 : DagTree :=
  DagTree.entry 210522343124 827911569675 1108244174880 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 827911573771, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 827911573771, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 1927423197451, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210656560852, opp0 := 1927423197451, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_858 : DagTree := DagTree.split p26_ent_856 1318766517948 p26_ent_857

private noncomputable def p26_ent_859 : DagTree :=
  DagTree.entry 210522353868 827911569683 1108244185632 []

private noncomputable def p26_ent_860 : DagTree :=
  DagTree.entry 210522386636 827911586067 1108244234784 []

private noncomputable def p26_sub_861 : DagTree := DagTree.split p26_ent_859 1318766539500 p26_ent_860

private noncomputable def p26_sub_862 : DagTree := DagTree.split p26_sub_858 1318766518004 p26_sub_861

private noncomputable def p26_ent_863 : DagTree :=
  DagTree.entry 210526535896 827907375367 1108244173344 [(4, .toTable 5)]

private noncomputable def p26_ent_864 : DagTree :=
  DagTree.entry 210539118740 827890597963 1108239978784 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_sub_865 : DagTree := DagTree.split p26_ent_863 1318770709240 p26_ent_864

private noncomputable def p26_ent_866 : DagTree :=
  DagTree.entry 210539119252 827890598219 1108239979552 [(1, .toTable 5), (2, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toTable 5), (4, .toTable 5), (5, .toTable 4), (6, .toTable 1)]

private noncomputable def p26_ent_867 : DagTree :=
  DagTree.entry 210539118676 827890601995 1108239982752 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 36))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336404, opp0 := 827894796299, next0 := 1108378394784, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210673336404, opp0 := 827894796299, next0 := 1108378394784, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673336404, opp0 := 1927402229771, next0 := 2207885828256, footprint := 24, threats := ⟨51118080, 2109570, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 210673336404, opp0 := 1927402229771, next0 := 2207885828256, footprint := 103, threats := ⟨209379668163, 6145885, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_868 : DagTree :=
  DagTree.entry 210539122968 827890598087 1108239983136 []

private noncomputable def p26_sub_869 : DagTree := DagTree.split p26_ent_867 1318779101428 p26_ent_868

private noncomputable def p26_sub_870 : DagTree := DagTree.split p26_ent_866 1318779098804 p26_sub_869

private noncomputable def p26_sub_871 : DagTree := DagTree.split p26_sub_865 1318779097524 p26_sub_870

private noncomputable def p26_sub_872 : DagTree := DagTree.split p26_sub_862 1318766621420 p26_sub_871

noncomputable def p26_chunk_873 : DagTree := p26_sub_872

private noncomputable def p26_ent_874 : DagTree :=
  DagTree.entry 210539126988 827890618643 1108240007712 [(4, .toTable 5)]

private noncomputable def p26_ent_875 : DagTree :=
  DagTree.entry 210539127700 827890619467 1108240009248 [(2, .toExpr 2 (C4Expr.staticThreat (.safePairs 168131))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673345428, opp0 := 827894813771, next0 := 1108378421280, footprint := 80, threats := ⟨206208761856, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210673345428, opp0 := 827894813771, next0 := 1108378421280, footprint := 47, threats := ⟨3222024387, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.safePairs 131))), (5, .toExpr 4 (C4Expr.staticThreat (.safePairs 131))), (6, .toExpr 3 (C4Expr.staticThreat (.safePairs 164)))]

private noncomputable def p26_sub_876 : DagTree := DagTree.split p26_ent_874 1318779134700 p26_ent_875

private noncomputable def p26_ent_877 : DagTree :=
  DagTree.entry 210539131540 827890615627 1108240009248 [(5, .toTable 4)]

private noncomputable def p26_ent_878 : DagTree :=
  DagTree.entry 210539120020 827894792779 1108244174880 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 827894796875, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 827894796875, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 1927406420555, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2130440, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673337748, opp0 := 1927406420555, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_879 : DagTree := DagTree.split p26_ent_877 1318779140788 p26_ent_878

private noncomputable def p26_sub_880 : DagTree := DagTree.split p26_sub_876 1318779136948 p26_sub_879

private noncomputable def p26_ent_881 : DagTree :=
  DagTree.entry 210539120276 827894792523 1108244174880 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 827894796619, next0 := 1108378396704, footprint := 80, threats := ⟨206208761856, 2097152, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 827894796619, next0 := 1108378396704, footprint := 47, threats := ⟨3222024387, 6158303, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 5), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927406420299, next0 := 2207890020384, footprint := 20, threats := ⟨50343936, 2129920, 2, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 210673338004, opp0 := 1927406420299, next0 := 2207890020384, footprint := 107, threats := ⟨209380442307, 6125535, 798913, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_882 : DagTree :=
  DagTree.entry 210539126988 827894796563 1108244185632 []

private noncomputable def p26_sub_883 : DagTree := DagTree.split p26_ent_881 1318783295156 p26_ent_882

private noncomputable def p26_ent_884 : DagTree :=
  DagTree.entry 210543313036 827890598227 1108244173344 [(4, .toTable 5)]

private noncomputable def p26_ent_885 : DagTree :=
  DagTree.entry 210543314060 827890598739 1108244174880 [(4, .toTable 5)]

private noncomputable def p26_ent_886 : DagTree :=
  DagTree.entry 210555900108 827878023443 1108244185632 []

private noncomputable def p26_sub_887 : DagTree := DagTree.split p26_ent_885 1318787488940 p26_ent_886

private noncomputable def p26_sub_888 : DagTree := DagTree.split p26_ent_884 1318787486380 p26_sub_887

private noncomputable def p26_sub_889 : DagTree := DagTree.split p26_sub_883 1318783312620 p26_sub_888

private noncomputable def p26_sub_890 : DagTree := DagTree.split p26_sub_880 1318783294900 p26_sub_889

noncomputable def p26_chunk_891 : DagTree := p26_sub_890

noncomputable def p26_node_892 : DagTree := DagTree.split p26_chunk_873 1318779106104 p26_chunk_891

noncomputable def p26_node_893 : DagTree := DagTree.split p26_node_855 1318762364596 p26_node_892

noncomputable def p26_node_894 : DagTree := DagTree.split p26_node_818 1318728774388 p26_node_893

noncomputable def p26_node_895 : DagTree := DagTree.split p26_node_745 1318598743020 p26_node_894

private noncomputable def p26_ent_896 : DagTree :=
  DagTree.entry 211631218701 827201277954 1108642758736 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218765, opp0 := 827201277970, next0 := 1108642758816, footprint := 72, threats := ⟨206159216640, 2129920, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 211631218765, opp0 := 827201277970, next0 := 1108642758816, footprint := 55, threats := ⟨3271569603, 6125535, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827201278018, next0 := 1108642758816, footprint := 72, threats := ⟨206159216640, 2129984, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827201278018, next0 := 1108642758816, footprint := 55, threats := ⟨3271569603, 6125471, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205472258, next0 := 1108646953056, footprint := 66, threats := ⟨206158430400, 1024, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205472258, next0 := 1108646953056, footprint := 61, threats := ⟨3272355843, 8254431, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 1926712905730, next0 := 2208154386528, footprint := 10, threats := ⟨786624, 2131520, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 1926712905730, next0 := 2208154386528, footprint := 117, threats := ⟨209429999619, 6123935, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_897 : DagTree :=
  DagTree.entry 211631218701 827205406722 1108646887504 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218765, opp0 := 827205406738, next0 := 1108646887584, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 211631218765, opp0 := 827205406738, next0 := 1108646887584, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205406786, next0 := 1108646887584, footprint := 68, threats := ⟨206158442496, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205406786, next0 := 1108646887584, footprint := 59, threats := ⟨3272343747, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205472258, next0 := 1108646953056, footprint := 66, threats := ⟨206158430400, 1024, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 827205472258, next0 := 1108646953056, footprint := 61, threats := ⟨3272355843, 8254431, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 1926717034498, next0 := 2208158515296, footprint := 6, threats := ⟨12480, 1026, 2, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 211631218717, opp0 := 1926717034498, next0 := 2208158515296, footprint := 121, threats := ⟨209430773763, 8254429, 798913, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_898 : DagTree := DagTree.split p26_ent_896 1320273977437 p26_ent_897

private noncomputable def p26_ent_899 : DagTree :=
  DagTree.entry 210455232964 836446978059 1116712473104 [(1, .toTable 2)]

private noncomputable def p26_ent_900 : DagTree :=
  DagTree.entry 210455232972 836446982163 1116712477216 []

private noncomputable def p26_sub_901 : DagTree := DagTree.split p26_ent_899 1327167706068 p26_ent_900

private noncomputable def p26_sub_902 : DagTree := DagTree.split p26_sub_898 1320278106205 p26_sub_901

private noncomputable def p26_ent_903 : DagTree :=
  DagTree.entry 210455236676 836446978051 1116712476808 [(4, .toTable 2)]

private noncomputable def p26_ent_904 : DagTree :=
  DagTree.entry 210455236820 836446978315 1116712477216 [(4, .toTable 2)]

private noncomputable def p26_sub_905 : DagTree := DagTree.split p26_ent_903 1327167713484 p26_ent_904

private noncomputable def p26_ent_906 : DagTree :=
  DagTree.entry 210455237060 836446978571 1116712477712 [(4, .toTable 2)]

private noncomputable def p26_ent_907 : DagTree :=
  DagTree.entry 210455237844 836446978827 1116712478752 [(4, .toTable 4)]

private noncomputable def p26_sub_908 : DagTree := DagTree.split p26_ent_906 1327167714772 p26_ent_907

private noncomputable def p26_sub_909 : DagTree := DagTree.split p26_sub_905 1327167714036 p26_sub_908

private noncomputable def p26_sub_910 : DagTree := DagTree.split p26_sub_902 1327167710188 p26_sub_909

noncomputable def p26_chunk_911 : DagTree := p26_sub_910

private noncomputable def p26_ent_912 : DagTree :=
  DagTree.entry 210455238084 836446978587 1116712478752 [(4, .toTable 2)]

private noncomputable def p26_ent_913 : DagTree :=
  DagTree.entry 210455257292 836446982419 1116712501792 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 853626851603, next0 := 1133896565280, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 853626851603, next0 := 1133896565280, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 1935958610195, next0 := 2216228323872, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459451596, opp0 := 1935958610195, next0 := 2216228323872, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_914 : DagTree := DagTree.split p26_ent_912 1327167716836 p26_ent_913

private noncomputable def p26_ent_915 : DagTree :=
  DagTree.entry 210455258316 836446982931 1116712503328 [(2, .toTable 3), (3, .toTable 2), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 853626852115, next0 := 1133896566816, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 853626852115, next0 := 1133896566816, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 1935958610707, next0 := 2216228325408, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459452620, opp0 := 1935958610707, next0 := 2216228325408, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_916 : DagTree :=
  DagTree.entry 210455232860 836451172483 1116716667424 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966860636, opp0 := 853631041667, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966860636, opp0 := 853631041667, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635102044, opp0 := 1935962800259, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635102044, opp0 := 1935962800259, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_917 : DagTree := DagTree.split p26_ent_915 1327167761644 p26_ent_916

private noncomputable def p26_sub_918 : DagTree := DagTree.split p26_sub_914 1327167759084 p26_sub_917

private noncomputable def p26_ent_919 : DagTree :=
  DagTree.entry 210455232924 836451172419 1116716667424 [(1, .toTable 1), (4, .toTable 6), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966860700, opp0 := 853631041603, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966860700, opp0 := 853631041603, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635102108, opp0 := 1935962800195, next0 := 2233408164384, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635102108, opp0 := 1935962800195, next0 := 2233408164384, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_920 : DagTree :=
  DagTree.entry 210455232972 836451172371 1116716667424 [(1, .toTable 2)]

private noncomputable def p26_sub_921 : DagTree := DagTree.split p26_ent_919 1327171900348 p26_ent_920

private noncomputable def p26_ent_922 : DagTree :=
  DagTree.entry 210455232980 836451172363 1116716667424 [(1, .toTable 2)]

private noncomputable def p26_ent_923 : DagTree :=
  DagTree.entry 210455233948 836451172931 1116716668960 [(4, .toTable 6), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966861724, opp0 := 853631042115, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 2195968, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966861724, opp0 := 853631042115, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 6059487, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103132, opp0 := 1935962800707, next0 := 2233408165920, footprint := 20, threats := ⟨50343936, 2130432, 0, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103132, opp0 := 1935962800707, next0 := 2233408165920, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_924 : DagTree :=
  DagTree.entry 210455236684 836451172355 1116716671120 [(4, .toTable 2)]

private noncomputable def p26_sub_925 : DagTree := DagTree.split p26_ent_923 1327171902908 p26_ent_924

private noncomputable def p26_sub_926 : DagTree := DagTree.split p26_ent_922 1327171900404 p26_sub_925

private noncomputable def p26_sub_927 : DagTree := DagTree.split p26_sub_921 1327171900396 p26_sub_926

private noncomputable def p26_sub_928 : DagTree := DagTree.split p26_sub_918 1327171900284 p26_sub_927

noncomputable def p26_chunk_929 : DagTree := p26_sub_928

noncomputable def p26_node_930 : DagTree := DagTree.split p26_chunk_911 1327167716596 p26_chunk_929

private noncomputable def p26_ent_931 : DagTree :=
  DagTree.entry 210455236956 836451172995 1116716672032 []

private noncomputable def p26_ent_932 : DagTree :=
  DagTree.entry 210455237068 836451172883 1116716672032 []

private noncomputable def p26_sub_933 : DagTree := DagTree.split p26_ent_931 1327171908988 p26_ent_932

private noncomputable def p26_ent_934 : DagTree :=
  DagTree.entry 210455237076 836451172875 1116716672032 [(4, .toTable 2)]

private noncomputable def p26_ent_935 : DagTree :=
  DagTree.entry 210455237332 836451172619 1116716672032 [(4, .toTable 2)]

private noncomputable def p26_sub_936 : DagTree := DagTree.split p26_ent_934 1327171909108 p26_ent_935

private noncomputable def p26_sub_937 : DagTree := DagTree.split p26_sub_933 1327171909100 p26_sub_936

private noncomputable def p26_ent_938 : DagTree :=
  DagTree.entry 210455290060 836451176723 1116716728864 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472067276, opp0 := 836451242259, next0 := 1116733571616, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210472067276, opp0 := 836451242259, next0 := 1116733571616, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_939 : DagTree :=
  DagTree.entry 210455291084 836451177235 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472068300, opp0 := 836451242771, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210472068300, opp0 := 836451242771, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_940 : DagTree := DagTree.split p26_ent_938 1327172018924 p26_ent_939

private noncomputable def p26_ent_941 : DagTree :=
  DagTree.entry 210459430984 836446978055 1116716671120 [(4, .toTable 2)]

private noncomputable def p26_ent_942 : DagTree :=
  DagTree.entry 210459431624 836446978327 1116716672032 [(4, .toTable 2)]

private noncomputable def p26_ent_943 : DagTree :=
  DagTree.entry 210459451596 836447015187 1116716728864 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210476228812, opp0 := 836447080723, next0 := 1116733571616, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210476228812, opp0 := 836447080723, next0 := 1116733571616, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 853626884371, next0 := 1133896663584, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 853626884371, next0 := 1133896663584, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 1935958642963, next0 := 2216228422176, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459517132, opp0 := 1935958642963, next0 := 2216228422176, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_944 : DagTree := DagTree.split p26_ent_942 1327176103656 p26_ent_943

private noncomputable def p26_sub_945 : DagTree := DagTree.split p26_ent_941 1327176102104 p26_sub_944

private noncomputable def p26_sub_946 : DagTree := DagTree.split p26_sub_940 1327172021484 p26_sub_945

private noncomputable def p26_sub_947 : DagTree := DagTree.split p26_sub_937 1327171909364 p26_sub_946

noncomputable def p26_chunk_948 : DagTree := p26_sub_947

private noncomputable def p26_ent_949 : DagTree :=
  DagTree.entry 210459452620 836447015699 1116716730400 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210476229836, opp0 := 836447081235, next0 := 1116733573152, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210476229836, opp0 := 836447081235, next0 := 1116733573152, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459518156, opp0 := 853626884883, next0 := 1133896665120, footprint := 80, threats := ⟨206208761856, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210459518156, opp0 := 853626884883, next0 := 1133896665120, footprint := 47, threats := ⟨3222024387, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459518156, opp0 := 1935958643475, next0 := 2216228423712, footprint := 48, threats := ⟨3271557120, 2130432, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210459518156, opp0 := 1935958643475, next0 := 2216228423712, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_950 : DagTree :=
  DagTree.entry 210455232972 836463755283 1116729250336 [(1, .toTable 1)]

private noncomputable def p26_sub_951 : DagTree := DagTree.split p26_ent_949 1327176183020 p26_ent_950

private noncomputable def p26_ent_952 : DagTree :=
  DagTree.entry 210455233996 836463755795 1116729251872 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_953 : DagTree :=
  DagTree.entry 210455234332 836463755459 1116729251872 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_sub_954 : DagTree := DagTree.split p26_ent_952 1327184485868 p26_ent_953

private noncomputable def p26_sub_955 : DagTree := DagTree.split p26_sub_951 1327184483308 p26_sub_954

private noncomputable def p26_ent_956 : DagTree :=
  DagTree.entry 210455234380 836463755411 1116729251872 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_957 : DagTree :=
  DagTree.entry 210455232732 836463759363 1116729254176 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 4), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_958 : DagTree := DagTree.split p26_ent_956 1327184486252 p26_ent_957

private noncomputable def p26_ent_959 : DagTree :=
  DagTree.entry 210455236764 836463755331 1116729254176 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 2), (4, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_960 : DagTree :=
  DagTree.entry 210455236940 836463755395 1116729254416 []

private noncomputable def p26_ent_961 : DagTree :=
  DagTree.entry 210455232988 836463767555 1116729262624 []

private noncomputable def p26_sub_962 : DagTree := DagTree.split p26_ent_960 1327184491356 p26_ent_961

private noncomputable def p26_sub_963 : DagTree := DagTree.split p26_ent_959 1327184490940 p26_sub_962

private noncomputable def p26_sub_964 : DagTree := DagTree.split p26_sub_958 1327184486908 p26_sub_963

private noncomputable def p26_sub_965 : DagTree := DagTree.split p26_sub_955 1327184486204 p26_sub_964

noncomputable def p26_chunk_966 : DagTree := p26_sub_965

noncomputable def p26_node_967 : DagTree := DagTree.split p26_chunk_948 1327176180460 p26_chunk_966

noncomputable def p26_node_968 : DagTree := DagTree.split p26_node_930 1327171907804 p26_node_967

private noncomputable def p26_ent_969 : DagTree :=
  DagTree.entry 210455240924 836463759619 1116729262624 [(4, .toTable 2)]

private noncomputable def p26_ent_970 : DagTree :=
  DagTree.entry 210455244868 836463755267 1116729262216 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 18))), (1, .toTable 2), (2, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 836467949571, next0 := 1116733472904, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 836467949571, next0 := 1116733472904, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 853643624451, next0 := 1133909147784, footprint := 72, threats := ⟨206159216640, 786432, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 6) ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 853643624451, next0 := 1133909147784, footprint := 55, threats := ⟨3271569603, 7469023, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 1935975383043, next0 := 2216240906376, footprint := 40, threats := ⟨3222011904, 0, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 210455261252, opp0 := 1935975383043, next0 := 2216240906376, footprint := 87, threats := ⟨206208774339, 8255455, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_971 : DagTree := DagTree.split p26_ent_969 1327184503548 p26_ent_970

private noncomputable def p26_ent_972 : DagTree :=
  DagTree.entry 210455244956 836463755587 1116729262624 [(4, .toTable 2)]

private noncomputable def p26_ent_973 : DagTree :=
  DagTree.entry 210455245012 836463755531 1116729262624 [(4, .toTable 2)]

private noncomputable def p26_sub_974 : DagTree := DagTree.split p26_ent_972 1327184507580 p26_ent_973

private noncomputable def p26_sub_975 : DagTree := DagTree.split p26_sub_971 1327184507084 p26_sub_974

private noncomputable def p26_ent_976 : DagTree :=
  DagTree.entry 210455245252 836463755787 1116729263120 []

private noncomputable def p26_ent_977 : DagTree :=
  DagTree.entry 210455245468 836463756611 1116729264160 []

private noncomputable def p26_sub_978 : DagTree := DagTree.split p26_ent_976 1327184508372 p26_ent_977

private noncomputable def p26_ent_979 : DagTree :=
  DagTree.entry 210455245524 836463756555 1116729264160 []

private noncomputable def p26_ent_980 : DagTree :=
  DagTree.entry 210455246276 836463755803 1116729264160 []

private noncomputable def p26_ent_981 : DagTree :=
  DagTree.entry 210455246484 836463755595 1116729264160 []

private noncomputable def p26_sub_982 : DagTree := DagTree.split p26_ent_980 1327184510436 p26_ent_981

private noncomputable def p26_sub_983 : DagTree := DagTree.split p26_ent_979 1327184509684 p26_sub_982

private noncomputable def p26_sub_984 : DagTree := DagTree.split p26_sub_978 1327184509628 p26_sub_983

private noncomputable def p26_sub_985 : DagTree := DagTree.split p26_sub_975 1327184507636 p26_sub_984

noncomputable def p26_chunk_986 : DagTree := p26_sub_985

private noncomputable def p26_ent_987 : DagTree :=
  DagTree.entry 210455244996 836463771651 1116729278728 [(4, .toTable 1)]

private noncomputable def p26_ent_988 : DagTree :=
  DagTree.entry 210455253148 836463763523 1116729278752 []

private noncomputable def p26_sub_989 : DagTree := DagTree.split p26_ent_987 1327184523724 p26_ent_988

private noncomputable def p26_ent_990 : DagTree :=
  DagTree.entry 210455261252 836463755395 1116729278728 []

private noncomputable def p26_ent_991 : DagTree :=
  DagTree.entry 210455233372 836467949699 1116733445152 [(1, .toTable 2), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_992 : DagTree := DagTree.split p26_ent_990 1327184539980 p26_ent_991

private noncomputable def p26_sub_993 : DagTree := DagTree.split p26_sub_989 1327184531900 p26_sub_992

private noncomputable def p26_ent_994 : DagTree :=
  DagTree.entry 210455237468 836467950723 1116733450272 []

private noncomputable def p26_ent_995 : DagTree :=
  DagTree.entry 210455238092 836467950099 1116733450272 []

private noncomputable def p26_sub_996 : DagTree := DagTree.split p26_ent_994 1327188687740 p26_ent_995

private noncomputable def p26_ent_997 : DagTree :=
  DagTree.entry 210455238428 836467949763 1116733450272 []

private noncomputable def p26_ent_998 : DagTree :=
  DagTree.entry 210455238476 836467949715 1116733450272 []

private noncomputable def p26_ent_999 : DagTree :=
  DagTree.entry 210455244876 836467949571 1116733456528 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 836467949587, next0 := 1116733472928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 836467949587, next0 := 1116733472928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 853647818755, next0 := 1133913342096, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 853647818755, next0 := 1133913342096, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 1935979577347, next0 := 2216245100688, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 210455261260, opp0 := 1935979577347, next0 := 2216245100688, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1000 : DagTree := DagTree.split p26_ent_998 1327188688748 p26_ent_999

private noncomputable def p26_sub_1001 : DagTree := DagTree.split p26_ent_997 1327188688700 p26_sub_1000

private noncomputable def p26_sub_1002 : DagTree := DagTree.split p26_sub_996 1327188688364 p26_sub_1001

private noncomputable def p26_sub_1003 : DagTree := DagTree.split p26_sub_993 1327188678524 p26_sub_1002

noncomputable def p26_chunk_1004 : DagTree := p26_sub_1003

noncomputable def p26_node_1005 : DagTree := DagTree.split p26_chunk_986 1327184510644 p26_chunk_1004

private noncomputable def p26_ent_1006 : DagTree :=
  DagTree.entry 210455244956 836467949635 1116733456672 []

private noncomputable def p26_ent_1007 : DagTree :=
  DagTree.entry 210455245268 836467950091 1116733457440 []

private noncomputable def p26_sub_1008 : DagTree := DagTree.split p26_ent_1006 1327188701628 p26_ent_1007

private noncomputable def p26_ent_1009 : DagTree :=
  DagTree.entry 210455245524 836467949835 1116733457440 []

private noncomputable def p26_ent_1010 : DagTree :=
  DagTree.entry 210455245004 836467965955 1116733473040 []

private noncomputable def p26_sub_1011 : DagTree := DagTree.split p26_ent_1009 1327188702964 p26_ent_1010

private noncomputable def p26_sub_1012 : DagTree := DagTree.split p26_sub_1008 1327188702708 p26_sub_1011

private noncomputable def p26_ent_1013 : DagTree :=
  DagTree.entry 210459439176 836463755271 1116733456528 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 836463755287, next0 := 1116733472928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 836463755287, next0 := 1116733472928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 853643624455, next0 := 1133913342096, footprint := 65, threats := ⟨206158430211, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 6) ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 853643624455, next0 := 1133913342096, footprint := 62, threats := ⟨3272356032, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 1935975383047, next0 := 2216245100688, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 210459455560, opp0 := 1935975383047, next0 := 2216245100688, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1014 : DagTree :=
  DagTree.entry 210459439816 836463755543 1116733457440 [(4, .toTable 2)]

private noncomputable def p26_sub_1015 : DagTree := DagTree.split p26_ent_1013 1327192895704 p26_ent_1014

private noncomputable def p26_ent_1016 : DagTree :=
  DagTree.entry 210459439304 836463771655 1116733473040 []

private noncomputable def p26_ent_1017 : DagTree :=
  DagTree.entry 210472018324 836446982219 1116729262624 []

private noncomputable def p26_ent_1018 : DagTree :=
  DagTree.entry 210472022676 836446979403 1116729264160 []

private noncomputable def p26_sub_1019 : DagTree := DagTree.split p26_ent_1017 1327201280948 p26_ent_1018

private noncomputable def p26_sub_1020 : DagTree := DagTree.split p26_ent_1016 1327192912344 p26_sub_1019

private noncomputable def p26_sub_1021 : DagTree := DagTree.split p26_sub_1015 1327192897256 p26_sub_1020

private noncomputable def p26_sub_1022 : DagTree := DagTree.split p26_sub_1012 1327188718044 p26_sub_1021

noncomputable def p26_chunk_1023 : DagTree := p26_sub_1022

private noncomputable def p26_ent_1024 : DagTree :=
  DagTree.entry 210472010444 836451172627 1116733445152 [(2, .toTable 2)]

private noncomputable def p26_ent_1025 : DagTree :=
  DagTree.entry 210472017948 836451176451 1116733456480 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 836451176515, next0 := 1116733472928, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 836451176515, next0 := 1116733472928, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 4), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 853631045635, next0 := 1133913342048, footprint := 66, threats := ⟨206158430400, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 853631045635, next0 := 1133913342048, footprint := 61, threats := ⟨3272355843, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 1935962804227, next0 := 2216245100640, footprint := 34, threats := ⟨3221225664, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 210472034332, opp0 := 1935962804227, next0 := 2216245100640, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1026 : DagTree := DagTree.split p26_ent_1024 1327205455596 p26_ent_1025

private noncomputable def p26_ent_1027 : DagTree :=
  DagTree.entry 210472018636 836451176723 1116733457440 []

private noncomputable def p26_ent_1028 : DagTree :=
  DagTree.entry 210455232988 836497313795 1116762808864 []

private noncomputable def p26_sub_1029 : DagTree := DagTree.split p26_ent_1027 1327205476076 p26_ent_1028

private noncomputable def p26_sub_1030 : DagTree := DagTree.split p26_sub_1026 1327205474428 p26_sub_1029

private noncomputable def p26_ent_1031 : DagTree :=
  DagTree.entry 210455237020 836497309763 1116762808864 []

private noncomputable def p26_ent_1032 : DagTree :=
  DagTree.entry 210455245252 836497326083 1116762833416 []

private noncomputable def p26_sub_1033 : DagTree := DagTree.split p26_ent_1031 1327218045884 p26_ent_1032

private noncomputable def p26_ent_1034 : DagTree :=
  DagTree.entry 210455257308 836497314051 1116762833440 []

private noncomputable def p26_ent_1035 : DagTree :=
  DagTree.entry 210455261252 836497309699 1116762833032 []

private noncomputable def p26_ent_1036 : DagTree :=
  DagTree.entry 210455261340 836497310019 1116762833440 []

private noncomputable def p26_sub_1037 : DagTree := DagTree.split p26_ent_1035 1327218094284 p26_ent_1036

private noncomputable def p26_sub_1038 : DagTree := DagTree.split p26_ent_1034 1327218090748 p26_sub_1037

private noncomputable def p26_sub_1039 : DagTree := DagTree.split p26_sub_1033 1327218078668 p26_sub_1038

private noncomputable def p26_sub_1040 : DagTree := DagTree.split p26_sub_1030 1327218041852 p26_sub_1039

noncomputable def p26_chunk_1041 : DagTree := p26_sub_1040

noncomputable def p26_node_1042 : DagTree := DagTree.split p26_chunk_1023 1327201286836 p26_chunk_1041

noncomputable def p26_node_1043 : DagTree := DagTree.split p26_node_1005 1327188701404 p26_node_1042

noncomputable def p26_node_1044 : DagTree := DagTree.split p26_node_968 1327184495612 p26_node_1043

private noncomputable def p26_ent_1045 : DagTree :=
  DagTree.entry 210455261396 836497309963 1116762833440 []

private noncomputable def p26_ent_1046 : DagTree :=
  DagTree.entry 210455234396 836501504131 1116767000608 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309966862172, opp0 := 853681373315, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2195456, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1309966862172, opp0 := 853681373315, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6059999, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227635103580, opp0 := 1936013131907, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2129920, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227635103580, opp0 := 1936013131907, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6125535, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1047 : DagTree := DagTree.split p26_ent_1045 1327218094836 p26_ent_1046

private noncomputable def p26_ent_1048 : DagTree :=
  DagTree.entry 210455261260 836501504003 1116767027344 []

private noncomputable def p26_ent_1049 : DagTree :=
  DagTree.entry 210459455560 836497309703 1116767027344 []

private noncomputable def p26_sub_1050 : DagTree := DagTree.split p26_ent_1048 1327222288604 p26_ent_1049

private noncomputable def p26_sub_1051 : DagTree := DagTree.split p26_sub_1047 1327222235004 p26_sub_1050

private noncomputable def p26_ent_1052 : DagTree :=
  DagTree.entry 210459456200 836497309975 1116767028256 []

private noncomputable def p26_ent_1053 : DagTree :=
  DagTree.entry 210472034332 836484730883 1116767027296 [(4, .toTable 4)]

private noncomputable def p26_sub_1054 : DagTree := DagTree.split p26_ent_1052 1327226484456 p26_ent_1053

private noncomputable def p26_ent_1055 : DagTree :=
  DagTree.entry 210488787156 836463755275 1116762804512 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_ent_1056 : DagTree :=
  DagTree.entry 210488787612 836463755587 1116762805280 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_sub_1057 : DagTree := DagTree.split p26_ent_1055 1327251591668 p26_ent_1056

private noncomputable def p26_sub_1058 : DagTree := DagTree.split p26_sub_1054 1327239061628 p26_sub_1057

private noncomputable def p26_sub_1059 : DagTree := DagTree.split p26_sub_1051 1327226482904 p26_sub_1058

noncomputable def p26_chunk_1060 : DagTree := p26_sub_1059

private noncomputable def p26_ent_1061 : DagTree :=
  DagTree.entry 210488787668 836463755531 1116762805280 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_ent_1062 : DagTree :=
  DagTree.entry 210488792276 836463756043 1116762810400 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_sub_1063 : DagTree := DagTree.split p26_ent_1061 1327251592948 p26_ent_1062

private noncomputable def p26_ent_1064 : DagTree :=
  DagTree.entry 210488787036 836467949571 1116766998688 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_ent_1065 : DagTree :=
  DagTree.entry 210488787292 836467949699 1116766999072 [(1, .toTable 1), (4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310000415068, opp0 := 853647818883, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1310000415068, opp0 := 853647818883, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227668656476, opp0 := 1935979577475, next0 := 2233458496032, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227668656476, opp0 := 1935979577475, next0 := 2233458496032, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1066 : DagTree := DagTree.split p26_ent_1064 1327255785724 p26_ent_1065

private noncomputable def p26_sub_1067 : DagTree := DagTree.split p26_sub_1063 1327251602676 p26_sub_1066

private noncomputable def p26_ent_1068 : DagTree :=
  DagTree.entry 210488787412 836467949579 1116766999072 [(1, .toTable 1)]

private noncomputable def p26_ent_1069 : DagTree :=
  DagTree.entry 210488788316 836467950211 1116767000608 [(4, .toTable 4), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1310000416092, opp0 := 853647819395, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2195968, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 1310000416092, opp0 := 853647819395, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6059487, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 227668657500, opp0 := 1935979577987, next0 := 2233458497568, footprint := 20, threats := ⟨50343936, 2130432, 129, 65536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 4) ({ w := 7, h := 5, mine0 := 227668657500, opp0 := 1935979577987, next0 := 2233458497568, footprint := 107, threats := ⟨209380442307, 6125023, 798786, 6325784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1070 : DagTree := DagTree.split p26_ent_1068 1327255786484 p26_ent_1069

private noncomputable def p26_ent_1071 : DagTree :=
  DagTree.entry 210488788436 836467950091 1116767000608 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_1072 : DagTree :=
  DagTree.entry 210488788636 836467949891 1116767000608 [(4, .toTable 4), (5, .toTable 6), (6, .toTable 2)]

private noncomputable def p26_ent_1073 : DagTree :=
  DagTree.entry 210488788692 836467949835 1116767000608 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_sub_1074 : DagTree := DagTree.split p26_ent_1072 1327255789244 p26_ent_1073

private noncomputable def p26_sub_1075 : DagTree := DagTree.split p26_ent_1071 1327255789044 p26_sub_1074

private noncomputable def p26_sub_1076 : DagTree := DagTree.split p26_sub_1070 1327255788924 p26_sub_1075

private noncomputable def p26_sub_1077 : DagTree := DagTree.split p26_sub_1067 1327255786364 p26_sub_1076

noncomputable def p26_chunk_1078 : DagTree := p26_sub_1077

noncomputable def p26_node_1079 : DagTree := DagTree.split p26_chunk_1060 1327251592892 p26_chunk_1078

private noncomputable def p26_ent_1080 : DagTree :=
  DagTree.entry 210488787164 836467953667 1116767002912 [(2, .toTable 1)]

private noncomputable def p26_ent_1081 : DagTree :=
  DagTree.entry 210488787420 836467961859 1116767011360 []

private noncomputable def p26_sub_1082 : DagTree := DagTree.split p26_ent_1080 1327255790076 p26_ent_1081

private noncomputable def p26_ent_1083 : DagTree :=
  DagTree.entry 210492981336 836463755271 1116766998688 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (2, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_ent_1084 : DagTree :=
  DagTree.entry 210492981464 836463759367 1116767002912 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p26_sub_1085 : DagTree := DagTree.split p26_ent_1083 1327259980024 p26_ent_1084

private noncomputable def p26_sub_1086 : DagTree := DagTree.split p26_sub_1082 1327255798780 p26_sub_1085

private noncomputable def p26_ent_1087 : DagTree :=
  DagTree.entry 210505564180 836446978059 1116762804320 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_ent_1088 : DagTree :=
  DagTree.entry 210505564308 836446978123 1116762804512 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_sub_1089 : DagTree := DagTree.split p26_ent_1087 1327268368500 p26_ent_1088

private noncomputable def p26_ent_1090 : DagTree :=
  DagTree.entry 210505564820 836446978379 1116762805280 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (3, .toTable 1), (4, .toTable 4), (5, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p26_ent_1091 : DagTree :=
  DagTree.entry 210505564244 836451172363 1116766998688 [(2, .toTable 1)]

private noncomputable def p26_ent_1092 : DagTree :=
  DagTree.entry 210505564564 836451172427 1116766999072 [(1, .toTable 1), (4, .toTable 4), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p26_sub_1093 : DagTree := DagTree.split p26_ent_1091 1327272562932 p26_ent_1092

private noncomputable def p26_sub_1094 : DagTree := DagTree.split p26_ent_1090 1327268370100 p26_sub_1093

private noncomputable def p26_sub_1095 : DagTree := DagTree.split p26_sub_1089 1327268368820 p26_sub_1094

private noncomputable def p26_sub_1096 : DagTree := DagTree.split p26_sub_1086 1327259984376 p26_sub_1095

noncomputable def p26_chunk_1097 : DagTree := p26_sub_1096

private noncomputable def p26_ent_1098 : DagTree :=
  DagTree.entry 210505565588 836451172939 1116767000608 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_1099 : DagTree :=
  DagTree.entry 210505565844 836451172683 1116767000608 [(4, .toTable 4), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_sub_1100 : DagTree := DagTree.split p26_ent_1098 1327272566196 p26_ent_1099

private noncomputable def p26_ent_1101 : DagTree :=
  DagTree.entry 210505564372 836451176459 1116767002912 [(2, .toTable 1)]

private noncomputable def p26_ent_1102 : DagTree :=
  DagTree.entry 210505564628 836451184651 1116767011360 []

private noncomputable def p26_sub_1103 : DagTree := DagTree.split p26_ent_1101 1327272567284 p26_ent_1102

private noncomputable def p26_sub_1104 : DagTree := DagTree.split p26_sub_1100 1327272566452 p26_sub_1103

private noncomputable def p26_ent_1105 : DagTree :=
  DagTree.entry 210505572380 836451192835 1116767027296 [(2, .toTable 2), (4, .toTable 4), (5, .toTable 6), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_ent_1106 : DagTree :=
  DagTree.entry 210505637916 836451225603 1116767125600 [(4, .toTable 4), (5, .toTable 6), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p26_sub_1107 : DagTree := DagTree.split p26_ent_1105 1327272599676 p26_ent_1106

private noncomputable def p26_ent_1108 : DagTree :=
  DagTree.entry 210509758484 836446982155 1116767002720 [(1, .toTable 1), (2, .toExpr 2 (C4Expr.staticThreat (.steady 22))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p26_ent_1109 : DagTree :=
  DagTree.entry 210509758612 836446982219 1116767002912 [(2, .toExpr 2 (C4Expr.staticThreat (.steady 22)))]

private noncomputable def p26_ent_1110 : DagTree :=
  DagTree.entry 210589452124 836568612995 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 836837048451, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 836837048451, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 853748482179, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 853748482179, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 1936080240771, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210589456220, opp0 := 1936080240771, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1111 : DagTree := DagTree.split p26_ent_1109 1327276761524 p26_ent_1110

private noncomputable def p26_sub_1112 : DagTree := DagTree.split p26_ent_1108 1327276761204 p26_sub_1111

private noncomputable def p26_sub_1113 : DagTree := DagTree.split p26_sub_1107 1327272763516 p26_sub_1112

private noncomputable def p26_sub_1114 : DagTree := DagTree.split p26_sub_1104 1327272575988 p26_sub_1113

noncomputable def p26_chunk_1115 : DagTree := p26_sub_1114

noncomputable def p26_node_1116 : DagTree := DagTree.split p26_chunk_1097 1327272563636 p26_chunk_1115

noncomputable def p26_node_1117 : DagTree := DagTree.split p26_node_1079 1327255789300 p26_node_1116

private noncomputable def p26_ent_1118 : DagTree :=
  DagTree.entry 210606252060 836551839747 1116968353888 []

private noncomputable def p26_ent_1119 : DagTree :=
  DagTree.entry 210623004884 836530864139 1116964131104 [(3, .toTable 1)]

private noncomputable def p26_sub_1120 : DagTree := DagTree.split p26_ent_1118 1327574605948 p26_ent_1119

private noncomputable def p26_ent_1121 : DagTree :=
  DagTree.entry 210623005340 836530864451 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_ent_1122 : DagTree :=
  DagTree.entry 210623005396 836530864395 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_sub_1123 : DagTree := DagTree.split p26_ent_1121 1327587137212 p26_ent_1122

private noncomputable def p26_sub_1124 : DagTree := DagTree.split p26_sub_1120 1327587135988 p26_sub_1123

private noncomputable def p26_ent_1125 : DagTree :=
  DagTree.entry 210623004764 836535058435 1116968325280 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 836803493891, next0 := 1117236764832, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 836803493891, next0 := 1117236764832, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 853714927619, next0 := 1134148198560, footprint := 80, threats := ⟨206208761856, 6324224, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 853714927619, next0 := 1134148198560, footprint := 47, threats := ⟨3222024387, 1931231, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 1936046686211, next0 := 2216479957152, footprint := 48, threats := ⟨3271557120, 6324224, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623008860, opp0 := 1936046686211, next0 := 2216479957152, footprint := 79, threats := ⟨206159229123, 1931231, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1126 : DagTree :=
  DagTree.entry 210623005020 836535058563 1116968325664 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 836803494019, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 836803494019, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 853714927747, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 853714927747, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 1936046686339, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623009116, opp0 := 1936046686339, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1127 : DagTree := DagTree.split p26_ent_1125 1327591330044 p26_ent_1126

private noncomputable def p26_ent_1128 : DagTree :=
  DagTree.entry 210623005140 836535058443 1116968325664 [(1, .toTable 1)]

private noncomputable def p26_ent_1129 : DagTree :=
  DagTree.entry 210623006044 836535059075 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 836803494531, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 836803494531, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 853714928259, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 853714928259, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 1936046686851, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623010140, opp0 := 1936046686851, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1130 : DagTree :=
  DagTree.entry 210623006164 836535058955 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 836803494411, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 836803494411, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 853714928139, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 853714928139, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 1936046686731, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623010260, opp0 := 1936046686731, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1131 : DagTree := DagTree.split p26_ent_1129 1327591333244 p26_ent_1130

private noncomputable def p26_sub_1132 : DagTree := DagTree.split p26_ent_1128 1327591330804 p26_sub_1131

private noncomputable def p26_sub_1133 : DagTree := DagTree.split p26_sub_1127 1327591330684 p26_sub_1132

private noncomputable def p26_sub_1134 : DagTree := DagTree.split p26_sub_1124 1327587137268 p26_sub_1133

noncomputable def p26_chunk_1135 : DagTree := p26_sub_1134

private noncomputable def p26_ent_1136 : DagTree :=
  DagTree.entry 210623006364 836535058755 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 836803494211, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 836803494211, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 853714927939, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 853714927939, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 1936046686531, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623010460, opp0 := 1936046686531, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1137 : DagTree :=
  DagTree.entry 210623006420 836535058699 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 836803494155, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 836803494155, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 853714927883, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 853714927883, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 1936046686475, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210623010516, opp0 := 1936046686475, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1138 : DagTree := DagTree.split p26_ent_1136 1327591333564 p26_ent_1137

private noncomputable def p26_ent_1139 : DagTree :=
  DagTree.entry 210639781908 836514086923 1116964130912 [(3, .toTable 1)]

private noncomputable def p26_ent_1140 : DagTree :=
  DagTree.entry 210639782036 836514086987 1116964131104 [(3, .toTable 1)]

private noncomputable def p26_sub_1141 : DagTree := DagTree.split p26_ent_1139 1327603912820 p26_ent_1140

private noncomputable def p26_sub_1142 : DagTree := DagTree.split p26_sub_1138 1327591333620 p26_sub_1141

private noncomputable def p26_ent_1143 : DagTree :=
  DagTree.entry 210639782548 836514087243 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_ent_1144 : DagTree :=
  DagTree.entry 210639781972 836518281227 1116968325280 []

private noncomputable def p26_sub_1145 : DagTree := DagTree.split p26_ent_1143 1327603914420 p26_ent_1144

private noncomputable def p26_ent_1146 : DagTree :=
  DagTree.entry 210639782292 836518281291 1116968325664 [(1, .toTable 1), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 836786716747, next0 := 1117236765216, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 836786716747, next0 := 1117236765216, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 853698150475, next0 := 1134148198944, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 853698150475, next0 := 1134148198944, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 1936029909067, next0 := 2216479957536, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210639786388, opp0 := 1936029909067, next0 := 2216479957536, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1147 : DagTree :=
  DagTree.entry 210639783316 836518281803 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 836786717259, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 836786717259, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 853698150987, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 853698150987, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 1936029909579, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210639787412, opp0 := 1936029909579, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1148 : DagTree :=
  DagTree.entry 210639783572 836518281547 1116968327200 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 836786717003, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 4194304, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 836786717003, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 4061151, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 853698150731, next0 := 1134148200480, footprint := 80, threats := ⟨206208761856, 6291456, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 6) ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 853698150731, next0 := 1134148200480, footprint := 47, threats := ⟨3222024387, 1963999, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 1936029909323, next0 := 2216479959072, footprint := 48, threats := ⟨3271557120, 6291456, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 210639787668, opp0 := 1936029909323, next0 := 2216479959072, footprint := 79, threats := ⟨206159229123, 1963999, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1149 : DagTree := DagTree.split p26_ent_1147 1327608110516 p26_ent_1148

private noncomputable def p26_sub_1150 : DagTree := DagTree.split p26_ent_1146 1327608107956 p26_sub_1149

private noncomputable def p26_sub_1151 : DagTree := DagTree.split p26_sub_1145 1327608107252 p26_sub_1150

private noncomputable def p26_sub_1152 : DagTree := DagTree.split p26_sub_1142 1327603913140 p26_sub_1151

noncomputable def p26_chunk_1153 : DagTree := p26_sub_1152

noncomputable def p26_node_1154 : DagTree := DagTree.split p26_chunk_1135 1327591333364 p26_chunk_1153

private noncomputable def p26_ent_1155 : DagTree :=
  DagTree.entry 210639790108 836518301699 1116968353888 []

private noncomputable def p26_ent_1156 : DagTree :=
  DagTree.entry 210639855644 836518334467 1116968452192 []

private noncomputable def p26_sub_1157 : DagTree := DagTree.split p26_ent_1155 1327608143996 p26_ent_1156

private noncomputable def p26_ent_1158 : DagTree :=
  DagTree.entry 210656559132 836497309699 1116964130912 [(3, .toTable 1)]

private noncomputable def p26_ent_1159 : DagTree :=
  DagTree.entry 210656559260 836497309763 1116964131104 [(3, .toTable 1)]

private noncomputable def p26_sub_1160 : DagTree := DagTree.split p26_ent_1158 1327620690044 p26_ent_1159

private noncomputable def p26_sub_1161 : DagTree := DagTree.split p26_sub_1157 1327608307836 p26_sub_1160

private noncomputable def p26_ent_1162 : DagTree :=
  DagTree.entry 210656559316 836497309707 1116964131104 [(3, .toTable 1)]

private noncomputable def p26_ent_1163 : DagTree :=
  DagTree.entry 210656559772 836497310019 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_sub_1164 : DagTree := DagTree.split p26_ent_1162 1327620690420 p26_ent_1163

private noncomputable def p26_ent_1165 : DagTree :=
  DagTree.entry 210656559820 836497309971 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_ent_1166 : DagTree :=
  DagTree.entry 210656559828 836497309963 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_ent_1167 : DagTree :=
  DagTree.entry 210656559900 836497309891 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_sub_1168 : DagTree := DagTree.split p26_ent_1166 1327620691700 p26_ent_1167

private noncomputable def p26_sub_1169 : DagTree := DagTree.split p26_ent_1165 1327620691692 p26_sub_1168

private noncomputable def p26_sub_1170 : DagTree := DagTree.split p26_sub_1164 1327620691644 p26_sub_1169

private noncomputable def p26_sub_1171 : DagTree := DagTree.split p26_sub_1161 1327620690364 p26_sub_1170

noncomputable def p26_chunk_1172 : DagTree := p26_sub_1171

private noncomputable def p26_ent_1173 : DagTree :=
  DagTree.entry 210656559956 836497309835 1116964131872 [(3, .toTable 1)]

private noncomputable def p26_ent_1174 : DagTree :=
  DagTree.entry 210656559196 836497313795 1116964135072 []

private noncomputable def p26_sub_1175 : DagTree := DagTree.split p26_ent_1173 1327620691828 p26_ent_1174

private noncomputable def p26_ent_1176 : DagTree :=
  DagTree.entry 210656563868 836497311043 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210924999324, opp0 := 836501505347, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210924999324, opp0 := 836501505347, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_ent_1177 : DagTree :=
  DagTree.entry 210656563916 836497310995 1116964136992 []

private noncomputable def p26_sub_1178 : DagTree := DagTree.split p26_ent_1176 1327620700860 p26_ent_1177

private noncomputable def p26_sub_1179 : DagTree := DagTree.split p26_sub_1175 1327620694268 p26_sub_1178

private noncomputable def p26_ent_1180 : DagTree :=
  DagTree.entry 210656563924 836497310987 1116964136992 []

private noncomputable def p26_ent_1181 : DagTree :=
  DagTree.entry 210656564428 836497310483 1116964136992 []

private noncomputable def p26_sub_1182 : DagTree := DagTree.split p26_ent_1180 1327620700916 p26_ent_1181

private noncomputable def p26_ent_1183 : DagTree :=
  DagTree.entry 210656564436 836497310475 1116964136992 []

private noncomputable def p26_ent_1184 : DagTree :=
  DagTree.entry 210656564564 836497310347 1116964136992 []

private noncomputable def p26_ent_1185 : DagTree :=
  DagTree.entry 210656564764 836497310147 1116964136992 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 210925000220, opp0 := 836501504451, next0 := 1117236766752, footprint := 96, threats := ⟨209379655680, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 210925000220, opp0 := 836501504451, next0 := 1117236766752, footprint := 31, threats := ⟨51130563, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p26_sub_1186 : DagTree := DagTree.split p26_ent_1184 1327620701556 p26_ent_1185

private noncomputable def p26_sub_1187 : DagTree := DagTree.split p26_ent_1183 1327620701428 p26_sub_1186

private noncomputable def p26_sub_1188 : DagTree := DagTree.split p26_sub_1182 1327620701420 p26_sub_1187

private noncomputable def p26_sub_1189 : DagTree := DagTree.split p26_sub_1179 1327620700908 p26_sub_1188

noncomputable def p26_chunk_1190 : DagTree := p26_sub_1189

noncomputable def p26_node_1191 : DagTree := DagTree.split p26_chunk_1172 1327620691772 p26_chunk_1190

noncomputable def p26_node_1192 : DagTree := DagTree.split p26_node_1154 1327608110772 p26_node_1191

noncomputable def p26_node_1193 : DagTree := DagTree.split p26_node_1117 1327557779324 p26_node_1192

noncomputable def p26_node_1194 : DagTree := DagTree.split p26_node_1044 1327218094780 p26_node_1193

noncomputable def p26_node_1195 : DagTree := DagTree.split p26_node_895 1318800085740 p26_node_1194

noncomputable def p26_node_1196 : DagTree := DagTree.split p26_node_596 1243423292604 p26_node_1195

noncomputable def part_26 : DagTree := p26_node_1196

end LeanC4PL.Exports.B7x5Draw1
