import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p12_ent_0 : DagTree :=
  DagTree.entry 68944026 68771905605 138651111712 [(1, .toTable 3), (3, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944282, opp0 := 69845647429, next0 := 139724853792, footprint := 12, threats := ⟨798720, 832065, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944282, opp0 := 69845647429, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7423390, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_1 : DagTree :=
  DagTree.entry 68944074 68771905557 138651111712 [(1, .toTable 3), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944330, opp0 := 69845647381, next0 := 139724853792, footprint := 12, threats := ⟨798720, 832000, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944330, opp0 := 69845647381, next0 := 139724853792, footprint := 115, threats := ⟨209429987523, 7423455, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_2 : DagTree := DagTree.split p12_ent_0 138720055738 p12_ent_1

private noncomputable def p12_ent_3 : DagTree :=
  DagTree.entry 68944470 68771905929 138651112480 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686294, opp0 := 68771906953, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565376, 1, 1032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686294, opp0 := 68771906953, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7690079, 798914, 6390288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686294, opp0 := 68776100233, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686294, opp0 := 68776100233, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945494, opp0 := 69845647753, next0 := 139724855328, footprint := 12, threats := ⟨798720, 831616, 1, 32776⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68945494, opp0 := 69845647753, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7423839, 798914, 6358544⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_4 : DagTree :=
  DagTree.entry 68944662 68771905737 138651112480 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68771906761, next0 := 139724855328, footprint := 12, threats := ⟨798720, 565441, 65, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68771906761, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7690014, 798850, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68776100041, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686486, opp0 := 68776100041, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68945686, opp0 := 69845647561, next0 := 139724855328, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68945686, opp0 := 69845647561, next0 := 139724855328, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_5 : DagTree := DagTree.split p12_ent_3 138720056950 p12_ent_4

private noncomputable def p12_sub_6 : DagTree := DagTree.split p12_sub_2 138720055786 p12_sub_5

private noncomputable def p12_ent_7 : DagTree :=
  DagTree.entry 68948032 68771905537 138651115650 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68964416, opp0 := 68771913729, next0 := 138651140226, footprint := 40, threats := ⟨3222011904, 2924674, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68964416, opp0 := 68771913729, next0 := 138651140226, footprint := 87, threats := ⟨206208774339, 5330781, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203165760, opp0 := 68776099841, next0 := 138789527682, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203165760, opp0 := 68776099841, next0 := 138789527682, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948034, opp0 := 69845647361, next0 := 139724857476, footprint := 9, threats := ⟨786435, 794754, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 68948034, opp0 := 69845647361, next0 := 139724857476, footprint := 118, threats := ⟨209429999808, 7460701, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p12_ent_8 : DagTree :=
  DagTree.entry 68948118 68771905865 138651116064 [(2, .toTable 2)]

private noncomputable def p12_sub_9 : DagTree := DagTree.split p12_ent_7 138720063682 p12_ent_8

private noncomputable def p12_ent_10 : DagTree :=
  DagTree.entry 68948122 68771913797 138651124000 [(1, .toTable 2), (2, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 48))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_11 : DagTree :=
  DagTree.entry 68964494 68771914065 138651140640 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 69845655889, next0 := 139724882976, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 69845655889, next0 := 139724882976, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_12 : DagTree := DagTree.split p12_ent_10 138720072122 p12_ent_11

private noncomputable def p12_sub_13 : DagTree := DagTree.split p12_sub_9 138720064182 p12_sub_12

private noncomputable def p12_sub_14 : DagTree := DagTree.split p12_sub_6 138720057142 p12_sub_13

noncomputable def p12_chunk_15 : DagTree := p12_sub_14

private noncomputable def p12_ent_16 : DagTree :=
  DagTree.entry 68964502 68771914057 138651140640 [(1, .toTable 2)]

private noncomputable def p12_ent_17 : DagTree :=
  DagTree.entry 68964506 68771914053 138651140640 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p12_sub_18 : DagTree := DagTree.split p12_ent_16 138720105142 p12_ent_17

private noncomputable def p12_ent_19 : DagTree :=
  DagTree.entry 68964554 68771914005 138651140640 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 68))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 68776108309, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965066, opp0 := 69845655829, next0 := 139724882976, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 68965066, opp0 := 69845655829, next0 := 139724882976, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_20 : DagTree :=
  DagTree.entry 68965518 68771914577 138651142176 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998286, opp0 := 68776108881, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998286, opp0 := 68776108881, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998286, opp0 := 69845656401, next0 := 139724916768, footprint := 12, threats := ⟨798720, 799297, 64, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998286, opp0 := 69845656401, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456158, 798851, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_21 : DagTree := DagTree.split p12_ent_19 138720105194 p12_ent_20

private noncomputable def p12_sub_22 : DagTree := DagTree.split p12_sub_18 138720105146 p12_sub_21

private noncomputable def p12_ent_23 : DagTree :=
  DagTree.entry 68965530 68771914565 138651142176 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998298, opp0 := 68776108869, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998298, opp0 := 68776108869, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998298, opp0 := 69845656389, next0 := 139724916768, footprint := 12, threats := ⟨798720, 799301, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998298, opp0 := 69845656389, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456154, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_24 : DagTree :=
  DagTree.entry 68965578 68771914517 138651142176 [(2, .toTable 4), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998346, opp0 := 68776108821, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998346, opp0 := 68776108821, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998346, opp0 := 69845656341, next0 := 139724916768, footprint := 12, threats := ⟨798720, 799236, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998346, opp0 := 69845656341, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456219, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_25 : DagTree := DagTree.split p12_ent_23 138720107706 p12_ent_24

private noncomputable def p12_ent_26 : DagTree :=
  DagTree.entry 68965006 68771946833 138651173920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030542, opp0 := 68771947857, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69030542, opp0 := 68771947857, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68772012369, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68772012369, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68776141137, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68776141137, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69845688657, next0 := 139724916768, footprint := 12, threats := ⟨798720, 798785, 64, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69845688657, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456670, 798851, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_27 : DagTree :=
  DagTree.entry 68965066 68771946773 138651173920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030602, opp0 := 68771947797, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69030602, opp0 := 68771947797, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68772012309, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68772012309, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68776141077, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2129920, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68776141077, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125535, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69845688597, next0 := 139724916768, footprint := 12, threats := ⟨798720, 798724, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69845688597, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456731, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_28 : DagTree :=
  DagTree.entry 68997270 68771914569 138651173920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062806, opp0 := 68771915593, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062806, opp0 := 68771915593, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68771980105, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68771980105, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68776108873, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 68776108873, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998294, opp0 := 69845656393, next0 := 139724916768, footprint := 12, threats := ⟨798720, 799305, 64, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998294, opp0 := 69845656393, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7456150, 798851, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_29 : DagTree := DagTree.split p12_ent_27 138720138986 p12_ent_28

private noncomputable def p12_sub_30 : DagTree := DagTree.split p12_ent_26 138720138926 p12_sub_29

private noncomputable def p12_sub_31 : DagTree := DagTree.split p12_sub_25 138720107754 p12_sub_30

private noncomputable def p12_sub_32 : DagTree := DagTree.split p12_sub_22 138720107694 p12_sub_31

noncomputable def p12_chunk_33 : DagTree := p12_sub_32

noncomputable def p12_node_34 : DagTree := DagTree.split p12_chunk_15 138720105134 p12_chunk_33

private noncomputable def p12_ent_35 : DagTree :=
  DagTree.entry 68943886 68776099841 138655305808 [(0, .toTable 1)]

private noncomputable def p12_ent_36 : DagTree :=
  DagTree.entry 68943950 68776099857 138655305888 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203161678, opp0 := 68776103953, next0 := 138789527712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203161678, opp0 := 68776103953, next0 := 138789527712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toTable 6)]

private noncomputable def p12_sub_37 : DagTree := DagTree.split p12_ent_35 138724249694 p12_ent_36

private noncomputable def p12_ent_38 : DagTree :=
  DagTree.entry 68943958 68776099849 138655305888 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203161686, opp0 := 68776103945, next0 := 138789527712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203161686, opp0 := 68776103945, next0 := 138789527712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p12_ent_39 : DagTree :=
  DagTree.entry 68943962 68776099845 138655305888 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203161690, opp0 := 68776103941, next0 := 138789527712, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203161690, opp0 := 68776103941, next0 := 138789527712, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 48))), (6, .toTable 6)]

private noncomputable def p12_sub_40 : DagTree := DagTree.split p12_ent_38 138724249846 p12_ent_39

private noncomputable def p12_sub_41 : DagTree := DagTree.split p12_sub_37 138724249838 p12_sub_40

private noncomputable def p12_ent_42 : DagTree :=
  DagTree.entry 68944206 68776099985 138655306272 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68776100497, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68776100497, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944718, opp0 := 69849841809, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68944718, opp0 := 69849841809, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851150, opp0 := 206215053457, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_43 : DagTree :=
  DagTree.entry 68944214 68776099977 138655306272 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68776100489, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68776100489, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203161942, opp0 := 68776104073, next0 := 138789528096, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203161942, opp0 := 68776104073, next0 := 138789528096, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944726, opp0 := 69849841801, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68944726, opp0 := 69849841801, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130440, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851158, opp0 := 206215053449, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125015, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_44 : DagTree := DagTree.split p12_ent_42 138724250478 p12_ent_43

private noncomputable def p12_ent_45 : DagTree :=
  DagTree.entry 68944218 68776099973 138655306272 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68776100485, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68776100485, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944730, opp0 := 69849841797, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68944730, opp0 := 69849841797, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946851162, opp0 := 206215053445, next0 := 550972166688, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_46 : DagTree :=
  DagTree.entry 68944330 68776099861 138655306272 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686154, opp0 := 68776100373, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33296, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686154, opp0 := 68776100373, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222159, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_47 : DagTree :=
  DagTree.entry 68945242 68776100485 138655307808 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852186, opp0 := 206215053957, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2130432, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852186, opp0 := 206215053957, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125023, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_48 : DagTree := DagTree.split p12_ent_46 138724250602 p12_ent_47

private noncomputable def p12_sub_49 : DagTree := DagTree.split p12_ent_45 138724250490 p12_sub_48

private noncomputable def p12_sub_50 : DagTree := DagTree.split p12_sub_44 138724250486 p12_sub_49

private noncomputable def p12_sub_51 : DagTree := DagTree.split p12_sub_41 138724249850 p12_sub_50

noncomputable def p12_chunk_52 : DagTree := p12_sub_51

private noncomputable def p12_ent_53 : DagTree :=
  DagTree.entry 68945738 68776099989 138655307808 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 274946852682, opp0 := 206215053461, next0 := 550972168224, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_54 : DagTree :=
  DagTree.entry 68948110 68776099921 138655310112 [(2, .toTable 2)]

private noncomputable def p12_sub_55 : DagTree := DagTree.split p12_ent_53 138724253546 p12_ent_54

private noncomputable def p12_ent_56 : DagTree :=
  DagTree.entry 68948755 68776100044 138655310880 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203166483, opp0 := 68776101068, next0 := 138789529632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203166483, opp0 := 68776101068, next0 := 138789529632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142690579, opp0 := 68910317772, next0 := 139863270432, footprint := 18, threats := ⟨50331840, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1142690579, opp0 := 68910317772, next0 := 139863270432, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p12_ent_57 : DagTree :=
  DagTree.entry 68949275 68776108740 138655320096 [(2, .toTable 2)]

private noncomputable def p12_sub_58 : DagTree := DagTree.split p12_ent_56 138724259635 p12_ent_57

private noncomputable def p12_sub_59 : DagTree := DagTree.split p12_sub_55 138724258222 p12_sub_58

private noncomputable def p12_ent_60 : DagTree :=
  DagTree.entry 68964494 68776108113 138655334688 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965006, opp0 := 68776108369, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_61 : DagTree :=
  DagTree.entry 68982043 68776125124 138655369248 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (4, .toTable 4), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 48)))]

private noncomputable def p12_sub_62 : DagTree := DagTree.split p12_ent_60 138724299182 p12_ent_61

private noncomputable def p12_ent_63 : DagTree :=
  DagTree.entry 73138318 68771905873 138655306272 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_64 : DagTree :=
  DagTree.entry 73138330 68771905861 138655306272 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73138842, opp0 := 69845647685, next0 := 139729048608, footprint := 6, threats := ⟨12480, 33280, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 73138842, opp0 := 69845647685, next0 := 139729048608, footprint := 121, threats := ⟨209430773763, 8222175, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_65 : DagTree :=
  DagTree.entry 73138378 68771905813 138655306272 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_66 : DagTree := DagTree.split p12_ent_64 138728444602 p12_ent_65

private noncomputable def p12_sub_67 : DagTree := DagTree.split p12_ent_63 138728444590 p12_sub_66

private noncomputable def p12_sub_68 : DagTree := DagTree.split p12_sub_62 138724351291 p12_sub_67

private noncomputable def p12_sub_69 : DagTree := DagTree.split p12_sub_59 138724269371 p12_sub_68

noncomputable def p12_chunk_70 : DagTree := p12_sub_69

noncomputable def p12_node_71 : DagTree := DagTree.split p12_chunk_52 138724253050 p12_chunk_70

noncomputable def p12_node_72 : DagTree := DagTree.split p12_node_34 138720171190 p12_node_71

private noncomputable def p12_ent_73 : DagTree :=
  DagTree.entry 85221376 68753592320 138649075777 [(0, .toExpr 6 (C4Expr.staticThreat (.steady 8))), (1, .toExpr 6 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 6 (C4Expr.staticThreat (.steady 8))), (3, .toTable 1), (4, .toExpr 6 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (6, .toTable 3)]

private noncomputable def p12_ent_74 : DagTree :=
  DagTree.entry 85221440 68755656705 138651140226 [(4, .toTable 2)]

private noncomputable def p12_sub_75 : DagTree := DagTree.split p12_ent_73 138734297153 p12_ent_74

private noncomputable def p12_ent_76 : DagTree :=
  DagTree.entry 85221440 68755656832 138651140353 []

private noncomputable def p12_ent_77 : DagTree :=
  DagTree.entry 85221440 68755689472 138651172993 [(4, .toMirror 6)]

private noncomputable def p12_sub_78 : DagTree := DagTree.split p12_ent_76 138736361793 p12_ent_77

private noncomputable def p12_sub_79 : DagTree := DagTree.split p12_sub_75 138736361666 p12_sub_78

private noncomputable def p12_ent_80 : DagTree :=
  DagTree.entry 85237952 68755673344 138651173377 [(4, .toMirror 6)]

private noncomputable def p12_ent_81 : DagTree :=
  DagTree.entry 85770382 68755141457 138651173920 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85835918, opp0 := 68755142481, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2629633, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 85835918, opp0 := 68755142481, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5625822, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85771406, opp0 := 68755206993, next0 := 138651240480, footprint := 40, threats := ⟨3222011904, 2629633, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 85771406, opp0 := 68755206993, next0 := 138651240480, footprint := 87, threats := ⟨206208774339, 5625822, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85771406, opp0 := 68759335761, next0 := 138655369248, footprint := 36, threats := ⟨3221237760, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 85771406, opp0 := 68759335761, next0 := 138655369248, footprint := 91, threats := ⟨206209548483, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 85771406, opp0 := 69828883281, next0 := 139724916768, footprint := 12, threats := ⟨798720, 532993, 64, 32784⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 85771406, opp0 := 69828883281, next0 := 139724916768, footprint := 115, threats := ⟨209429987523, 7722462, 798851, 6358536⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_82 : DagTree := DagTree.split p12_ent_80 138736411329 p12_ent_81

private noncomputable def p12_ent_83 : DagTree :=
  DagTree.entry 85221440 68759851008 138655334529 [(4, .toTable 2)]

private noncomputable def p12_ent_84 : DagTree :=
  DagTree.entry 85238208 68759867904 138655368193 [(4, .toMirror 6)]

private noncomputable def p12_sub_85 : DagTree := DagTree.split p12_ent_83 138740555969 p12_ent_84

private noncomputable def p12_sub_86 : DagTree := DagTree.split p12_sub_82 138736944302 p12_sub_85

private noncomputable def p12_sub_87 : DagTree := DagTree.split p12_sub_79 138736394433 p12_sub_86

noncomputable def p12_chunk_88 : DagTree := p12_sub_87

private noncomputable def p12_ent_89 : DagTree :=
  DagTree.entry 85721741 68759327058 138655310880 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219939469, opp0 := 68759328082, next0 := 138789529632, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219939469, opp0 := 68759328082, next0 := 138789529632, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1159463565, opp0 := 68893544786, next0 := 139863270432, footprint := 18, threats := ⟨50331840, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1159463565, opp0 := 68893544786, next0 := 139863270432, footprint := 109, threats := ⟨209380454403, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p12_ent_90 : DagTree :=
  DagTree.entry 85755533 68759351634 138655369248 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 219973261, opp0 := 68759417170, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 219973261, opp0 := 68759417170, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1159497357, opp0 := 68893569362, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 32768, 2, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1159497357, opp0 := 68893569362, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8222687, 798913, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_sub_91 : DagTree := DagTree.split p12_ent_89 138741032621 p12_ent_90

private noncomputable def p12_ent_92 : DagTree :=
  DagTree.entry 89923859 68755134156 138655320096 []

private noncomputable def p12_ent_93 : DagTree :=
  DagTree.entry 101986368 68736778625 138649027074 [(4, .toTable 2)]

private noncomputable def p12_sub_94 : DagTree := DagTree.split p12_ent_92 138745243955 p12_ent_93

private noncomputable def p12_sub_95 : DagTree := DagTree.split p12_sub_91 138741124781 p12_sub_94

private noncomputable def p12_ent_96 : DagTree :=
  DagTree.entry 101994560 68736819201 138649075842 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 68736884737, next0 := 138649141380, footprint := 33, threats := ⟨3221225475, 2129922, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 68736884737, next0 := 138649141380, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 0 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69810561025, next0 := 139722817668, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 101994562, opp0 := 69810561025, next0 := 139722817668, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p12_ent_97 : DagTree :=
  DagTree.entry 101994712 68736819463 138649076256 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 68736884999, next0 := 138649142304, footprint := 34, threats := ⟨3221225664, 2130434, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 68736884999, next0 := 138649142304, footprint := 93, threats := ⟨206209560579, 6125021, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 3), (4, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69810561287, next0 := 139722818592, footprint := 6, threats := ⟨12480, 514, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 101995224, opp0 := 69810561287, next0 := 139722818592, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p12_sub_98 : DagTree := DagTree.split p12_ent_96 138751070402 p12_ent_97

private noncomputable def p12_ent_99 : DagTree :=
  DagTree.entry 102002756 68736811395 138649076232 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p12_ent_100 : DagTree :=
  DagTree.entry 101478720 68739498113 138651238914 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (1, .toTable 4), (3, .toTable 0), (4, .toTable 1), (6, .toTable 0)]

private noncomputable def p12_ent_101 : DagTree :=
  DagTree.entry 101978176 68738875393 138651115650 [(0, .toTable 2), (1, .toTable 4), (2, .toTable 4), (3, .toTable 4), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101978178, opp0 := 69812617217, next0 := 139724857476, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_102 : DagTree := DagTree.split p12_ent_100 138752717634 p12_ent_101

private noncomputable def p12_sub_103 : DagTree := DagTree.split p12_ent_99 138751078988 p12_sub_102

private noncomputable def p12_sub_104 : DagTree := DagTree.split p12_sub_98 138751070968 p12_sub_103

private noncomputable def p12_sub_105 : DagTree := DagTree.split p12_sub_95 138751013442 p12_sub_104

noncomputable def p12_chunk_106 : DagTree := p12_sub_105

noncomputable def p12_node_107 : DagTree := DagTree.split p12_chunk_88 138740606401 p12_chunk_106

private noncomputable def p12_ent_108 : DagTree :=
  DagTree.entry 101978115 68738883648 138651123844 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68738883652, next0 := 138651140232, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68738883652, next0 := 138651140232, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (2, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68743077952, next0 := 138655334532, footprint := 33, threats := ⟨3221225475, 2129922, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 68743077952, next0 := 138655334532, footprint := 94, threats := ⟨206209560768, 6125533, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994499, opp0 := 69812625472, next0 := 139724882052, footprint := 9, threats := ⟨786435, 262146, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 101994499, opp0 := 69812625472, next0 := 139724882052, footprint := 118, threats := ⟨209429999808, 7993309, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p12_ent_109 : DagTree :=
  DagTree.entry 101986368 68738875395 138651123844 [(4, .toTable 2)]

private noncomputable def p12_sub_110 : DagTree := DagTree.split p12_ent_108 138753101959 p12_ent_109

private noncomputable def p12_ent_111 : DagTree :=
  DagTree.entry 101986376 68738875399 138651123856 [(4, .toTable 2)]

private noncomputable def p12_ent_112 : DagTree :=
  DagTree.entry 101994499 68738883776 138651140356 [(1, .toTable 1)]

private noncomputable def p12_sub_113 : DagTree := DagTree.split p12_ent_111 138753110232 p12_ent_112

private noncomputable def p12_sub_114 : DagTree := DagTree.split p12_sub_110 138753110212 p12_sub_113

private noncomputable def p12_ent_115 : DagTree :=
  DagTree.entry 101995011 68738884032 138651141124 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996035, opp0 := 68738884036, next0 := 138651142152, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996035, opp0 := 68738884036, next0 := 138651142152, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68738885056, next0 := 138651142152, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68738885056, next0 := 138651142152, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68743078336, next0 := 138655335432, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 68743078336, next0 := 138655335432, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995015, opp0 := 69812625856, next0 := 139724882952, footprint := 10, threats := ⟨786624, 262664, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 101995015, opp0 := 69812625856, next0 := 139724882952, footprint := 117, threats := ⟨209429999619, 7992791, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_116 : DagTree :=
  DagTree.entry 101994562 68738916353 138651172996 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060098, opp0 := 68738916357, next0 := 138651238536, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 102060098, opp0 := 68738916357, next0 := 138651238536, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68738981889, next0 := 138651238536, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68738981889, next0 := 138651238536, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68743110657, next0 := 138655367304, footprint := 36, threats := ⟨3221237760, 2129920, 1, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 68743110657, next0 := 138655367304, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994566, opp0 := 69812658177, next0 := 139724914824, footprint := 12, threats := ⟨798720, 266240, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101994566, opp0 := 69812658177, next0 := 139724914824, footprint := 115, threats := ⟨209429987523, 7989215, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_117 : DagTree := DagTree.split p12_ent_115 138753136135 p12_ent_116

private noncomputable def p12_ent_118 : DagTree :=
  DagTree.entry 101994586 68738916485 138651173152 [(1, .toTable 4)]

private noncomputable def p12_ent_119 : DagTree :=
  DagTree.entry 102002752 68738908289 138651173122 []

private noncomputable def p12_ent_120 : DagTree :=
  DagTree.entry 102010883 68738900032 138651172996 [(5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106205187, opp0 := 69812641856, next0 := 139729109124, footprint := 5, threats := ⟨12291, 32770, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 106205187, opp0 := 69812641856, next0 := 139729109124, footprint := 122, threats := ⟨209430773952, 8222685, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_121 : DagTree := DagTree.split p12_ent_119 138753175874 p12_ent_120

private noncomputable def p12_sub_122 : DagTree := DagTree.split p12_ent_118 138753167738 p12_sub_121

private noncomputable def p12_sub_123 : DagTree := DagTree.split p12_sub_117 138753167558 p12_sub_122

private noncomputable def p12_sub_124 : DagTree := DagTree.split p12_sub_114 138753134855 p12_sub_123

noncomputable def p12_chunk_125 : DagTree := p12_sub_124

private noncomputable def p12_ent_126 : DagTree :=
  DagTree.entry 104075776 68736778688 138651116545 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 5), (3, .toTable 4), (4, .toTable 2), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p12_ent_127 : DagTree :=
  DagTree.entry 104075778 68736778689 138651116548 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076802, opp0 := 68736778693, next0 := 138651117576, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104076802, opp0 := 68736778693, next0 := 138651117576, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104075782, opp0 := 68736779713, next0 := 138651117576, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104075782, opp0 := 68736779713, next0 := 138651117576, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104075782, opp0 := 68740972993, next0 := 138655310856, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104075782, opp0 := 68740972993, next0 := 138655310856, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104075782, opp0 := 69810520513, next0 := 139724858376, footprint := 10, threats := ⟨786624, 262664, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104075782, opp0 := 69810520513, next0 := 139724858376, footprint := 117, threats := ⟨209429999619, 7992791, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_128 : DagTree := DagTree.split p12_ent_126 138755192321 p12_ent_127

private noncomputable def p12_ent_129 : DagTree :=
  DagTree.entry 104075396 68736786499 138651123976 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 2), (3, .toTable 0), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091780, opp0 := 69810528323, next0 := 139724882184, footprint := 10, threats := ⟨786624, 262666, 66, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091780, opp0 := 69810528323, next0 := 139724882184, footprint := 117, threats := ⟨209429999619, 7992789, 798849, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_130 : DagTree :=
  DagTree.entry 104075412 68736786507 138651124000 [(1, .toTable 4), (2, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091796, opp0 := 69810528331, next0 := 139724882208, footprint := 10, threats := ⟨786624, 262666, 66, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091796, opp0 := 69810528331, next0 := 139724882208, footprint := 117, threats := ⟨209429999619, 7992789, 798849, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_131 : DagTree := DagTree.split p12_ent_129 138755199372 p12_ent_130

private noncomputable def p12_sub_132 : DagTree := DagTree.split p12_sub_128 138755192326 p12_sub_131

private noncomputable def p12_ent_133 : DagTree :=
  DagTree.entry 104075416 68736786503 138651124000 [(1, .toTable 4), (2, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104091800, opp0 := 69810528327, next0 := 139724882208, footprint := 10, threats := ⟨786624, 262658, 66, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104091800, opp0 := 69810528327, next0 := 139724882208, footprint := 117, threats := ⟨209429999619, 7992797, 798849, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_134 : DagTree :=
  DagTree.entry 104083968 68736778689 138651124738 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108278272, opp0 := 68736779713, next0 := 138655320066, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 108278272, opp0 := 68736779713, next0 := 138655320066, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108278272, opp0 := 68736795073, next0 := 138655335426, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 108278272, opp0 := 68736795073, next0 := 138655335426, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 4), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_135 : DagTree := DagTree.split p12_ent_133 138755199416 p12_ent_134

private noncomputable def p12_ent_136 : DagTree :=
  DagTree.entry 104099840 68736778435 138651140356 []

private noncomputable def p12_ent_137 : DagTree :=
  DagTree.entry 104083520 68736827521 138651173122 [(4, .toTable 2)]

private noncomputable def p12_ent_138 : DagTree :=
  DagTree.entry 104108164 68736802883 138651173128 [(5, .toTable 0)]

private noncomputable def p12_sub_139 : DagTree := DagTree.split p12_ent_137 138755256642 p12_ent_138

private noncomputable def p12_sub_140 : DagTree := DagTree.split p12_ent_136 138755240196 p12_sub_139

private noncomputable def p12_sub_141 : DagTree := DagTree.split p12_sub_135 138755208706 p12_sub_140

private noncomputable def p12_sub_142 : DagTree := DagTree.split p12_sub_132 138755199412 p12_sub_141

noncomputable def p12_chunk_143 : DagTree := p12_sub_142

noncomputable def p12_node_144 : DagTree := DagTree.split p12_chunk_125 138753183879 p12_chunk_143

noncomputable def p12_node_145 : DagTree := DagTree.split p12_node_107 138753093826 p12_node_144

noncomputable def p12_node_146 : DagTree := DagTree.split p12_node_72 138728444650 p12_node_145

private noncomputable def p12_ent_147 : DagTree :=
  DagTree.entry 104108180 68736802891 138651173152 [(5, .toTable 2)]

private noncomputable def p12_ent_148 : DagTree :=
  DagTree.entry 104108184 68736802887 138651173152 [(5, .toTable 2)]

private noncomputable def p12_sub_149 : DagTree := DagTree.split p12_ent_147 138755281332 p12_ent_148

private noncomputable def p12_ent_150 : DagTree :=
  DagTree.entry 101478720 68743626881 138655367682 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 49))), (1, .toTable 4), (2, .toTable 0), (4, .toTable 1), (6, .toTable 0)]

private noncomputable def p12_ent_151 : DagTree :=
  DagTree.entry 101478722 68743692417 138655433220 [(1, .toTable 4), (4, .toTable 1), (6, .toExpr 1 (C4Expr.staticThreat (.steady 49)))]

private noncomputable def p12_sub_152 : DagTree := DagTree.split p12_ent_150 138756846402 p12_ent_151

private noncomputable def p12_sub_153 : DagTree := DagTree.split p12_sub_149 138755281336 p12_sub_152

private noncomputable def p12_ent_154 : DagTree :=
  DagTree.entry 104075404 68740980803 138655318288 [(0, .toTable 1), (1, .toTable 1), (2, .toTable 2), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_155 : DagTree :=
  DagTree.entry 104075660 68740980819 138655318560 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076172, opp0 := 68740997203, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2, 2, 4194832⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104076172, opp0 := 68740997203, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 8255453, 798913, 2196488⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_156 : DagTree := DagTree.split p12_ent_154 138759393692 p12_ent_155

private noncomputable def p12_ent_157 : DagTree :=
  DagTree.entry 104075668 68740980811 138655318560 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076180, opp0 := 68740997195, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104076180, opp0 := 68740997195, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 8255453, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_158 : DagTree :=
  DagTree.entry 104075672 68740980807 138655318560 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104076184, opp0 := 68740997191, next0 := 138655335456, footprint := 34, threats := ⟨3221225664, 2, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104076184, opp0 := 68740997191, next0 := 138655335456, footprint := 93, threats := ⟨206209560579, 8255453, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_159 : DagTree := DagTree.split p12_ent_157 138759394228 p12_ent_158

private noncomputable def p12_sub_160 : DagTree := DagTree.split p12_sub_156 138759394220 p12_sub_159

private noncomputable def p12_sub_161 : DagTree := DagTree.split p12_sub_153 138756911942 p12_sub_160

noncomputable def p12_chunk_162 : DagTree := p12_sub_161

private noncomputable def p12_ent_163 : DagTree :=
  DagTree.entry 104075916 68740981059 138655319056 [(0, .toTable 4), (1, .toTable 4), (4, .toTable 4), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p12_ent_164 : DagTree :=
  DagTree.entry 104099840 68740972737 138655334658 []

private noncomputable def p12_sub_165 : DagTree := DagTree.split p12_ent_163 138759394972 p12_ent_164

private noncomputable def p12_ent_166 : DagTree :=
  DagTree.entry 104083522 68741021825 138655367428 [(4, .toTable 2)]

private noncomputable def p12_ent_167 : DagTree :=
  DagTree.entry 104108172 68740997187 138655367440 [(5, .toTable 0)]

private noncomputable def p12_sub_168 : DagTree := DagTree.split p12_ent_166 138759450950 p12_ent_167

private noncomputable def p12_sub_169 : DagTree := DagTree.split p12_sub_165 138759434498 p12_sub_168

private noncomputable def p12_ent_170 : DagTree :=
  DagTree.entry 106189016 68738916615 138655367712 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189528, opp0 := 68738982151, next0 := 138655433760, footprint := 34, threats := ⟨3221225664, 2130434, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 106189528, opp0 := 68738982151, next0 := 138655433760, footprint := 93, threats := ⟨206209560579, 6125021, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189528, opp0 := 69812658439, next0 := 139729110048, footprint := 6, threats := ⟨12480, 514, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 106189528, opp0 := 69812658439, next0 := 139729110048, footprint := 121, threats := ⟨209430773763, 8254941, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_171 : DagTree :=
  DagTree.entry 118235399 68726837448 138655334928 [(4, .toTable 4)]

private noncomputable def p12_sub_172 : DagTree := DagTree.split p12_ent_170 138761556728 p12_ent_171

private noncomputable def p12_ent_173 : DagTree :=
  DagTree.entry 118268167 68726837960 138655368208 [(4, .toTable 4)]

private noncomputable def p12_ent_174 : DagTree :=
  DagTree.entry 119283987 68725774028 138655320096 []

private noncomputable def p12_ent_175 : DagTree :=
  DagTree.entry 34885826 68938113025 138783260932 [(0, .toTable 0), (1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p12_sub_176 : DagTree := DagTree.split p12_ent_174 138774604083 p12_ent_175

private noncomputable def p12_sub_177 : DagTree := DagTree.split p12_ent_173 138773636375 p12_sub_176

private noncomputable def p12_sub_178 : DagTree := DagTree.split p12_sub_172 138773570327 p12_sub_177

private noncomputable def p12_sub_179 : DagTree := DagTree.split p12_sub_169 138759475612 p12_sub_178

noncomputable def p12_chunk_180 : DagTree := p12_sub_179

noncomputable def p12_node_181 : DagTree := DagTree.split p12_chunk_162 138759394232 p12_chunk_180

private noncomputable def p12_ent_182 : DagTree :=
  DagTree.entry 34885834 68938113029 138783260944 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 3), (3, .toTable 1), (4, .toTable 0), (5, .toExpr 3 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_ent_183 : DagTree :=
  DagTree.entry 34885850 68938113285 138783261216 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983002, opp0 := 69206548741, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36983002, opp0 := 69206548741, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983002, opp0 := 70011855109, next0 := 139859100192, footprint := 24, threats := ⟨51118080, 2925056, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36983002, opp0 := 70011855109, next0 := 139859100192, footprint := 103, threats := ⟨209379668163, 5330399, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_184 : DagTree := DagTree.split p12_ent_182 138818146778 p12_ent_183

private noncomputable def p12_ent_185 : DagTree :=
  DagTree.entry 34886090 68938113045 138783261216 [(1, .toTable 2)]

private noncomputable def p12_ent_186 : DagTree :=
  DagTree.entry 34886104 68938113031 138783261216 [(1, .toTable 2)]

private noncomputable def p12_sub_187 : DagTree := DagTree.split p12_ent_185 138818147306 p12_ent_186

private noncomputable def p12_sub_188 : DagTree := DagTree.split p12_sub_184 138818147066 p12_sub_187

private noncomputable def p12_ent_189 : DagTree :=
  DagTree.entry 34893888 68938104833 138783260802 [(2, .toTable 3)]

private noncomputable def p12_ent_190 : DagTree :=
  DagTree.entry 34886082 68938145793 138783293956 []

private noncomputable def p12_sub_191 : DagTree := DagTree.split p12_ent_189 138818154690 p12_ent_190

private noncomputable def p12_ent_192 : DagTree :=
  DagTree.entry 34918618 68938113797 138783294496 []

private noncomputable def p12_ent_193 : DagTree :=
  DagTree.entry 34918858 68938113557 138783294496 []

private noncomputable def p12_ent_194 : DagTree :=
  DagTree.entry 34918872 68938113543 138783294496 []

private noncomputable def p12_sub_195 : DagTree := DagTree.split p12_ent_193 138818213354 p12_ent_194

private noncomputable def p12_sub_196 : DagTree := DagTree.split p12_ent_192 138818213114 p12_sub_195

private noncomputable def p12_sub_197 : DagTree := DagTree.split p12_sub_191 138818180038 p12_sub_196

private noncomputable def p12_sub_198 : DagTree := DagTree.split p12_sub_188 138818147320 p12_sub_197

noncomputable def p12_chunk_199 : DagTree := p12_sub_198

private noncomputable def p12_ent_200 : DagTree :=
  DagTree.entry 34919104 68938113281 138783294466 []

private noncomputable def p12_ent_201 : DagTree :=
  DagTree.entry 34370370 68940759169 138785391620 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_202 : DagTree := DagTree.split p12_ent_200 138818213570 p12_ent_201

private noncomputable def p12_ent_203 : DagTree :=
  DagTree.entry 34886082 68940210177 138785358340 []

private noncomputable def p12_ent_204 : DagTree :=
  DagTree.entry 34886090 68940210181 138785358352 [(1, .toTable 2)]

private noncomputable def p12_sub_205 : DagTree := DagTree.split p12_ent_203 138820244422 p12_ent_204

private noncomputable def p12_sub_206 : DagTree := DagTree.split p12_sub_202 138819761990 p12_sub_205

private noncomputable def p12_ent_207 : DagTree :=
  DagTree.entry 34918618 68940210437 138785391136 [(5, .toTable 5)]

private noncomputable def p12_ent_208 : DagTree :=
  DagTree.entry 34918858 68940210693 138785391632 []

private noncomputable def p12_sub_209 : DagTree := DagTree.split p12_ent_207 138820309754 p12_ent_208

private noncomputable def p12_ent_210 : DagTree :=
  DagTree.entry 36442190 68938637441 138785341712 [(0, .toTable 1)]

private noncomputable def p12_ent_211 : DagTree :=
  DagTree.entry 36442446 68938637457 138785341984 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40636750, opp0 := 68938653841, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40636750, opp0 := 68938653841, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458830, opp0 := 68942831761, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36458830, opp0 := 68942831761, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458830, opp0 := 69207072913, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36458830, opp0 := 69207072913, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458830, opp0 := 70012379281, next0 := 139859100192, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36458830, opp0 := 70012379281, next0 := 139859100192, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_ent_212 : DagTree :=
  DagTree.entry 36442454 68938637449 138785341984 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40636758, opp0 := 68938653833, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40636758, opp0 := 68938653833, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458838, opp0 := 68942831753, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36458838, opp0 := 68942831753, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458838, opp0 := 69207072905, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36458838, opp0 := 69207072905, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458838, opp0 := 70012379273, next0 := 139859100192, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36458838, opp0 := 70012379273, next0 := 139859100192, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_sub_213 : DagTree := DagTree.split p12_ent_211 138821784430 p12_ent_212

private noncomputable def p12_sub_214 : DagTree := DagTree.split p12_ent_210 138821783902 p12_sub_213

private noncomputable def p12_sub_215 : DagTree := DagTree.split p12_sub_209 138820310490 p12_sub_214

private noncomputable def p12_sub_216 : DagTree := DagTree.split p12_sub_206 138820244442 p12_sub_215

noncomputable def p12_chunk_217 : DagTree := p12_sub_216

noncomputable def p12_node_218 : DagTree := DagTree.split p12_chunk_199 138818213368 p12_chunk_217

noncomputable def p12_node_219 : DagTree := DagTree.split p12_node_181 138818146758 p12_node_218

private noncomputable def p12_ent_220 : DagTree :=
  DagTree.entry 36442458 68938637445 138785341984 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40636762, opp0 := 68938653829, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40636762, opp0 := 68938653829, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458842, opp0 := 68942831749, next0 := 138789552672, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36458842, opp0 := 68942831749, next0 := 138789552672, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458842, opp0 := 69207072901, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36458842, opp0 := 69207072901, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36458842, opp0 := 70012379269, next0 := 139859100192, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36458842, opp0 := 70012379269, next0 := 139859100192, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_ent_221 : DagTree :=
  DagTree.entry 36443470 68938637969 138785343520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40637774, opp0 := 68938654353, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40637774, opp0 := 68938654353, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459854, opp0 := 68942832273, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36459854, opp0 := 68942832273, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459854, opp0 := 69207073425, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36459854, opp0 := 69207073425, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459854, opp0 := 70012379793, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36459854, opp0 := 70012379793, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_sub_222 : DagTree := DagTree.split p12_ent_220 138821784442 p12_ent_221

private noncomputable def p12_ent_223 : DagTree :=
  DagTree.entry 36443478 68938637961 138785343520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40637782, opp0 := 68938654345, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40637782, opp0 := 68938654345, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459862, opp0 := 68942832265, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36459862, opp0 := 68942832265, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459862, opp0 := 69207073417, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36459862, opp0 := 69207073417, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459862, opp0 := 70012379785, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 2925192, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36459862, opp0 := 70012379785, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 5330263, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_ent_224 : DagTree :=
  DagTree.entry 36443482 68938637957 138785343520 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40637786, opp0 := 68938654341, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 16384, 8192, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 40637786, opp0 := 68938654341, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8239071, 790723, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459866, opp0 := 68942832261, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 0, 8192, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36459866, opp0 := 68942832261, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 8255455, 790723, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459866, opp0 := 69207073413, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36459866, opp0 := 69207073413, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36459866, opp0 := 70012379781, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 2925184, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36459866, opp0 := 70012379781, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 5330271, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_sub_225 : DagTree := DagTree.split p12_ent_223 138821786998 p12_ent_224

private noncomputable def p12_sub_226 : DagTree := DagTree.split p12_sub_222 138821786990 p12_sub_225

private noncomputable def p12_ent_227 : DagTree :=
  DagTree.entry 36974680 68938104839 138785341600 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168984, opp0 := 68938121223, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 41168984, opp0 := 68938121223, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 68942299143, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 68942299143, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 69206540295, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2392064, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 69206540295, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5863391, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991064, opp0 := 70011846663, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 2916352, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 36991064, opp0 := 70011846663, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 5339103, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_ent_228 : DagTree :=
  DagTree.entry 36982918 68938113089 138785358088 []

private noncomputable def p12_sub_229 : DagTree := DagTree.split p12_ent_227 138822316280 p12_ent_228

private noncomputable def p12_ent_230 : DagTree :=
  DagTree.entry 36982978 68938113281 138785358340 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36982982, opp0 := 69206548737, next0 := 139053793800, footprint := 40, threats := ⟨3222011904, 2392584, 8192, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36982982, opp0 := 69206548737, next0 := 139053793800, footprint := 87, threats := ⟨206208774339, 5862871, 790723, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_231 : DagTree :=
  DagTree.entry 36983490 68938114305 138785359876 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69206549761, next0 := 139053795336, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 6291464⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36983494, opp0 := 69206549761, next0 := 139053795336, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 99856⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_232 : DagTree :=
  DagTree.entry 36990980 68938104835 138785357896 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_233 : DagTree := DagTree.split p12_ent_231 138822343366 p12_ent_232

private noncomputable def p12_sub_234 : DagTree := DagTree.split p12_ent_230 138822341318 p12_sub_233

private noncomputable def p12_sub_235 : DagTree := DagTree.split p12_sub_229 138822341006 p12_sub_234

private noncomputable def p12_sub_236 : DagTree := DagTree.split p12_sub_226 138821787002 p12_sub_235

noncomputable def p12_chunk_237 : DagTree := p12_sub_236

private noncomputable def p12_ent_238 : DagTree :=
  DagTree.entry 36990996 68938104843 138785357920 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_239 : DagTree :=
  DagTree.entry 36982986 68938145797 138785390864 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_240 : DagTree := DagTree.split p12_ent_238 138822348916 p12_ent_239

private noncomputable def p12_ent_241 : DagTree :=
  DagTree.entry 36983002 68938146053 138785391136 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048538, opp0 := 69206581509, next0 := 139053892128, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 37048538, opp0 := 69206581509, next0 := 139053892128, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_242 : DagTree :=
  DagTree.entry 36986893 68938141698 138785390672 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_sub_243 : DagTree := DagTree.split p12_ent_241 138822374138 p12_ent_242

private noncomputable def p12_sub_244 : DagTree := DagTree.split p12_sub_240 138822373850 p12_sub_243

private noncomputable def p12_ent_245 : DagTree :=
  DagTree.entry 36986945 68938141696 138785390722 [(1, .toTable 1)]

private noncomputable def p12_ent_246 : DagTree :=
  DagTree.entry 36986957 68938141714 138785390752 []

private noncomputable def p12_sub_247 : DagTree := DagTree.split p12_ent_245 138822377667 p12_ent_246

private noncomputable def p12_ent_248 : DagTree :=
  DagTree.entry 36986965 68938141706 138785390752 []

private noncomputable def p12_ent_249 : DagTree :=
  DagTree.entry 36987201 68938141824 138785391106 [(1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_250 : DagTree :=
  DagTree.entry 36987203 68938142336 138785391620 []

private noncomputable def p12_sub_251 : DagTree := DagTree.split p12_ent_249 138822378307 p12_ent_250

private noncomputable def p12_sub_252 : DagTree := DagTree.split p12_ent_248 138822377717 p12_sub_251

private noncomputable def p12_sub_253 : DagTree := DagTree.split p12_sub_247 138822377709 p12_sub_252

private noncomputable def p12_sub_254 : DagTree := DagTree.split p12_sub_244 138822377565 p12_sub_253

noncomputable def p12_chunk_255 : DagTree := p12_sub_254

noncomputable def p12_node_256 : DagTree := DagTree.split p12_chunk_237 138822348876 p12_chunk_255

private noncomputable def p12_ent_257 : DagTree :=
  DagTree.entry 36991040 68938137601 138785390722 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41185344, opp0 := 68938203137, next0 := 138789650562, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 41185344, opp0 := 68938203137, next0 := 138789650562, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056576, opp0 := 68942331905, next0 := 138789650562, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37056576, opp0 := 68942331905, next0 := 138789650562, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056576, opp0 := 69206573057, next0 := 139053891714, footprint := 40, threats := ⟨3222011904, 2392576, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 37056576, opp0 := 69206573057, next0 := 139053891714, footprint := 87, threats := ⟨206208774339, 5862879, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_258 : DagTree :=
  DagTree.entry 37019648 68938108928 138785390657 []

private noncomputable def p12_sub_259 : DagTree := DagTree.split p12_ent_257 138822381762 p12_ent_258

private noncomputable def p12_ent_260 : DagTree :=
  DagTree.entry 36986909 68938207234 138785456224 [(3, .toTable 1), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_261 : DagTree :=
  DagTree.entry 36987203 68938207360 138785456644 []

private noncomputable def p12_sub_262 : DagTree := DagTree.split p12_ent_260 138822443133 p12_ent_261

private noncomputable def p12_sub_263 : DagTree := DagTree.split p12_sub_259 138822410305 p12_sub_262

private noncomputable def p12_ent_264 : DagTree :=
  DagTree.entry 36963997 68942303554 138789529632 [(4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_ent_265 : DagTree :=
  DagTree.entry 36966403 68942299136 138789527620 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966407, opp0 := 68942299200, next0 := 138789527688, footprint := 48, threats := ⟨3271557120, 532608, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966407, opp0 := 68942299200, next0 := 138789527688, footprint := 79, threats := ⟨206159229123, 7722847, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_266 : DagTree := DagTree.split p12_ent_264 138826493629 p12_ent_265

private noncomputable def p12_ent_267 : DagTree :=
  DagTree.entry 36966413 68942299138 138789527632 [(1, .toTable 1)]

private noncomputable def p12_ent_268 : DagTree :=
  DagTree.entry 36966541 68942299202 138789527824 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966797, opp0 := 68942299218, next0 := 138789528096, footprint := 48, threats := ⟨3271557120, 532480, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966797, opp0 := 68942299218, next0 := 138789528096, footprint := 79, threats := ⟨206159229123, 7722975, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966557, opp0 := 68942299458, next0 := 138789528096, footprint := 48, threats := ⟨3271557120, 532480, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36966557, opp0 := 68942299458, next0 := 138789528096, footprint := 79, threats := ⟨206159229123, 7722975, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966557, opp0 := 69210734658, next0 := 139057963296, footprint := 34, threats := ⟨3221225664, 2, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 36966557, opp0 := 69210734658, next0 := 139057963296, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36966557, opp0 := 70016041026, next0 := 139863269664, footprint := 18, threats := ⟨50331840, 532610, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 36966557, opp0 := 70016041026, next0 := 139863269664, footprint := 109, threats := ⟨209380454403, 7722845, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p12_ent_269 : DagTree :=
  DagTree.entry 36970699 68942303252 138789536032 []

private noncomputable def p12_sub_270 : DagTree := DagTree.split p12_ent_268 138826494365 p12_ent_269

private noncomputable def p12_sub_271 : DagTree := DagTree.split p12_ent_267 138826494045 p12_sub_270

private noncomputable def p12_sub_272 : DagTree := DagTree.split p12_sub_266 138826494023 p12_sub_271

private noncomputable def p12_sub_273 : DagTree := DagTree.split p12_sub_263 138822443847 p12_sub_272

noncomputable def p12_chunk_274 : DagTree := p12_sub_273

private noncomputable def p12_ent_275 : DagTree :=
  DagTree.entry 36970701 68942303250 138789536032 []

private noncomputable def p12_ent_276 : DagTree :=
  DagTree.entry 36986883 68942303232 138789552196 [(0, .toTable 0), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p12_sub_277 : DagTree := DagTree.split p12_ent_275 138826506733 p12_ent_276

private noncomputable def p12_ent_278 : DagTree :=
  DagTree.entry 36986891 68942303236 138789552208 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 2)]

private noncomputable def p12_ent_279 : DagTree :=
  DagTree.entry 36986893 68942303234 138789552208 [(0, .toTable 2), (2, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_sub_280 : DagTree := DagTree.split p12_ent_278 138826539099 p12_ent_279

private noncomputable def p12_sub_281 : DagTree := DagTree.split p12_sub_277 138826539079 p12_sub_280

private noncomputable def p12_ent_282 : DagTree :=
  DagTree.entry 36986903 68942303304 138789552288 []

private noncomputable def p12_ent_283 : DagTree :=
  DagTree.entry 36986965 68942303242 138789552288 []

private noncomputable def p12_sub_284 : DagTree := DagTree.split p12_ent_282 138826539191 p12_ent_283

private noncomputable def p12_ent_285 : DagTree :=
  DagTree.entry 36986887 68942336000 138789584968 [(0, .toTable 0)]

private noncomputable def p12_ent_286 : DagTree :=
  DagTree.entry 36986903 68942336008 138789584992 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_287 : DagTree :=
  DagTree.entry 36986907 68942336004 138789584992 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_sub_288 : DagTree := DagTree.split p12_ent_286 138826571895 p12_ent_287

private noncomputable def p12_sub_289 : DagTree := DagTree.split p12_ent_285 138826571855 p12_sub_288

private noncomputable def p12_sub_290 : DagTree := DagTree.split p12_sub_284 138826539253 p12_sub_289

private noncomputable def p12_sub_291 : DagTree := DagTree.split p12_sub_281 138826539101 p12_sub_290

noncomputable def p12_chunk_292 : DagTree := p12_sub_291

noncomputable def p12_node_293 : DagTree := DagTree.split p12_chunk_274 138826506731 p12_chunk_292

noncomputable def p12_node_294 : DagTree := DagTree.split p12_node_256 138822378823 p12_node_293

noncomputable def p12_node_295 : DagTree := DagTree.split p12_node_219 138821784438 p12_node_294

noncomputable def p12_node_296 : DagTree := DagTree.split p12_node_146 138755281292 p12_node_295

private noncomputable def p12_ent_297 : DagTree :=
  DagTree.entry 36986909 68942336002 138789584992 [(2, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_298 : DagTree :=
  DagTree.entry 36987203 68942336128 138789585412 []

private noncomputable def p12_sub_299 : DagTree := DagTree.split p12_ent_297 138826571901 p12_ent_298

private noncomputable def p12_ent_300 : DagTree :=
  DagTree.entry 36991004 68942331907 138789584992 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37056540, opp0 := 68942331971, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 37056540, opp0 := 68942331971, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 68942397443, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 68942397443, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 69210767363, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 69210767363, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36991068, opp0 := 70016073731, next0 := 139863326880, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 36991068, opp0 := 70016073731, next0 := 139863326880, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_301 : DagTree :=
  DagTree.entry 37003291 68942319620 138789584992 [(5, .toTable 1)]

private noncomputable def p12_sub_302 : DagTree := DagTree.split p12_ent_300 138826575996 p12_ent_301

private noncomputable def p12_sub_303 : DagTree := DagTree.split p12_sub_299 138826572615 p12_sub_302

private noncomputable def p12_ent_304 : DagTree :=
  DagTree.entry 37003293 68942319618 138789584992 [(5, .toTable 1)]

private noncomputable def p12_ent_305 : DagTree :=
  DagTree.entry 37019653 68942303234 138789584968 []

private noncomputable def p12_sub_306 : DagTree := DagTree.split p12_ent_304 138826588285 p12_ent_305

private noncomputable def p12_ent_307 : DagTree :=
  DagTree.entry 37019659 68942303252 138789584992 []

private noncomputable def p12_ent_308 : DagTree :=
  DagTree.entry 37019661 68942303250 138789584992 []

private noncomputable def p12_sub_309 : DagTree := DagTree.split p12_ent_307 138826604651 p12_ent_308

private noncomputable def p12_sub_310 : DagTree := DagTree.split p12_sub_306 138826604621 p12_sub_309

private noncomputable def p12_sub_311 : DagTree := DagTree.split p12_sub_303 138826588283 p12_sub_310

noncomputable def p12_chunk_312 : DagTree := p12_sub_311

private noncomputable def p12_ent_313 : DagTree :=
  DagTree.entry 36986967 68942401544 138789650592 []

private noncomputable def p12_ent_314 : DagTree :=
  DagTree.entry 36986971 68942401540 138789650592 []

private noncomputable def p12_sub_315 : DagTree := DagTree.split p12_ent_313 138826637559 p12_ent_314

private noncomputable def p12_ent_316 : DagTree :=
  DagTree.entry 36986973 68942401538 138789650592 []

private noncomputable def p12_ent_317 : DagTree :=
  DagTree.entry 68943886 68906123265 138785329232 [(0, .toTable 1)]

private noncomputable def p12_sub_318 : DagTree := DagTree.split p12_ent_316 138826637565 p12_ent_317

private noncomputable def p12_sub_319 : DagTree := DagTree.split p12_sub_315 138826637563 p12_sub_318

private noncomputable def p12_ent_320 : DagTree :=
  DagTree.entry 68943879 68906123328 138785329288 [(0, .toTable 0)]

private noncomputable def p12_ent_321 : DagTree :=
  DagTree.entry 68943895 68906123336 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68947991, opp0 := 69979865160, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68947991, opp0 := 69979865160, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_322 : DagTree := DagTree.split p12_ent_320 138854273167 p12_ent_321

private noncomputable def p12_ent_323 : DagTree :=
  DagTree.entry 68943899 68906123332 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68947995, opp0 := 69979865156, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68947995, opp0 := 69979865156, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_324 : DagTree :=
  DagTree.entry 68943950 68906123281 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948046, opp0 := 69979865105, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948046, opp0 := 69979865105, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_325 : DagTree :=
  DagTree.entry 68943958 68906123273 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948054, opp0 := 69979865097, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948054, opp0 := 69979865097, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_326 : DagTree := DagTree.split p12_ent_324 138854273262 p12_ent_325

private noncomputable def p12_sub_327 : DagTree := DagTree.split p12_ent_323 138854273211 p12_sub_326

private noncomputable def p12_sub_328 : DagTree := DagTree.split p12_sub_322 138854273207 p12_sub_327

private noncomputable def p12_sub_329 : DagTree := DagTree.split p12_sub_319 138854273118 p12_sub_328

noncomputable def p12_chunk_330 : DagTree := p12_sub_329

noncomputable def p12_node_331 : DagTree := DagTree.split p12_chunk_312 138826604653 p12_chunk_330

private noncomputable def p12_ent_332 : DagTree :=
  DagTree.entry 68943962 68906123269 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948058, opp0 := 69979865093, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948058, opp0 := 69979865093, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_333 : DagTree :=
  DagTree.entry 68944151 68906123464 138785329696 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68910317768, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 68910317768, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 69174558920, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565960, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685975, opp0 := 69174558920, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689495, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948247, opp0 := 69979865288, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948247, opp0 := 69979865288, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_334 : DagTree := DagTree.split p12_ent_332 138854273274 p12_ent_333

private noncomputable def p12_ent_335 : DagTree :=
  DagTree.entry 68944155 68906123460 138785329696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 68910317764, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 68910317764, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 69174558916, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565952, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142685979, opp0 := 69174558916, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689503, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948251, opp0 := 69979865284, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948251, opp0 := 69979865284, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_336 : DagTree :=
  DagTree.entry 68944206 68906123409 138785329696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 68910317713, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 69174558865, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565888, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686030, opp0 := 69174558865, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948302, opp0 := 69979865233, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948302, opp0 := 69979865233, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_337 : DagTree := DagTree.split p12_ent_335 138854273851 p12_ent_336

private noncomputable def p12_sub_338 : DagTree := DagTree.split p12_sub_334 138854273847 p12_sub_337

private noncomputable def p12_ent_339 : DagTree :=
  DagTree.entry 68944214 68906123401 138785329696 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 68910317705, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 69174558857, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565896, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686038, opp0 := 69174558857, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689559, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948310, opp0 := 69979865225, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948310, opp0 := 69979865225, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_340 : DagTree :=
  DagTree.entry 68944218 68906123397 138785329696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 68910317701, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 69174558853, next0 := 140127506976, footprint := 12, threats := ⟨798720, 565888, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686042, opp0 := 69174558853, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68948314, opp0 := 69979865221, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68948314, opp0 := 69979865221, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_341 : DagTree := DagTree.split p12_ent_339 138854273910 p12_ent_340

private noncomputable def p12_ent_342 : DagTree :=
  DagTree.entry 68945175 68906123976 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 68910318280, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33288, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 68910318280, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222167, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 69174559432, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565960, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142686999, opp0 := 69174559432, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689495, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949271, opp0 := 69979865800, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949271, opp0 := 69979865800, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_343 : DagTree :=
  DagTree.entry 68945179 68906123972 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 68910318276, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 68910318276, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 69174559428, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565952, 192, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687003, opp0 := 69174559428, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689503, 798723, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949275, opp0 := 69979865796, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949275, opp0 := 69979865796, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_344 : DagTree :=
  DagTree.entry 68945230 68906123921 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 68910318225, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 68910318225, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 69174559377, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565888, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687054, opp0 := 69174559377, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949326, opp0 := 69979865745, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949326, opp0 := 69979865745, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_345 : DagTree := DagTree.split p12_ent_343 138854276411 p12_ent_344

private noncomputable def p12_sub_346 : DagTree := DagTree.split p12_ent_342 138854276407 p12_sub_345

private noncomputable def p12_sub_347 : DagTree := DagTree.split p12_sub_341 138854273914 p12_sub_346

private noncomputable def p12_sub_348 : DagTree := DagTree.split p12_sub_338 138854273902 p12_sub_347

noncomputable def p12_chunk_349 : DagTree := p12_sub_348

private noncomputable def p12_ent_350 : DagTree :=
  DagTree.entry 68945238 68906123913 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 68910318217, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33288, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 68910318217, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222167, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 69174559369, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565896, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687062, opp0 := 69174559369, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689559, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949334, opp0 := 69979865737, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949334, opp0 := 69979865737, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_351 : DagTree :=
  DagTree.entry 68945242 68906123909 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 33280, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 68910318213, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222175, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 69174559365, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565888, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687066, opp0 := 69174559365, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7689567, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949338, opp0 := 69979865733, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949338, opp0 := 69979865733, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_352 : DagTree := DagTree.split p12_ent_350 138854276470 p12_ent_351

private noncomputable def p12_ent_353 : DagTree :=
  DagTree.entry 68945435 68906123716 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 68910318020, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 68910318020, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 69174559172, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565444, 192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687259, opp0 := 69174559172, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690011, 798723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949531, opp0 := 69979865540, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949531, opp0 := 69979865540, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_354 : DagTree :=
  DagTree.entry 68945494 68906123657 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687318, opp0 := 68910317961, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687318, opp0 := 68910317961, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687318, opp0 := 69174559113, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565376, 129, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687318, opp0 := 69174559113, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690079, 798786, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949590, opp0 := 69979865481, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949590, opp0 := 69979865481, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294160⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_355 : DagTree := DagTree.split p12_ent_353 138854276667 p12_ent_354

private noncomputable def p12_sub_356 : DagTree := DagTree.split p12_sub_352 138854276474 p12_sub_355

private noncomputable def p12_ent_357 : DagTree :=
  DagTree.entry 68945671 68906123480 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 68910317784, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 68910317784, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 69174558936, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565440, 192, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687495, opp0 := 69174558936, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690015, 798723, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949767, opp0 := 69979865304, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949767, opp0 := 69979865304, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_358 : DagTree :=
  DagTree.entry 68945678 68906123473 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687502, opp0 := 68910317777, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687502, opp0 := 68910317777, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139982, opp0 := 69174558929, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73139982, opp0 := 69174558929, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949774, opp0 := 69979865297, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949774, opp0 := 69979865297, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_359 : DagTree := DagTree.split p12_ent_357 138854276903 p12_ent_358

private noncomputable def p12_ent_360 : DagTree :=
  DagTree.entry 68945686 68906123465 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 68910317769, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 68910317769, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 69174558921, next0 := 140127508512, footprint := 12, threats := ⟨798720, 565441, 193, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1142687510, opp0 := 69174558921, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7690014, 798722, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949782, opp0 := 69979865289, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949782, opp0 := 69979865289, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_361 : DagTree :=
  DagTree.entry 68945690 68906123461 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687514, opp0 := 68910317765, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687514, opp0 := 68910317765, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73139994, opp0 := 69174558917, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73139994, opp0 := 69174558917, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949786, opp0 := 69979865285, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949786, opp0 := 69979865285, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_362 : DagTree :=
  DagTree.entry 68945738 68906123413 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 32768, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1142687562, opp0 := 68910317717, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 8222687, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73140042, opp0 := 69174558869, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 2129920, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 73140042, opp0 := 69174558869, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 6125535, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68949834, opp0 := 69979865237, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68949834, opp0 := 69979865237, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_363 : DagTree := DagTree.split p12_ent_361 138854276922 p12_ent_362

private noncomputable def p12_sub_364 : DagTree := DagTree.split p12_ent_360 138854276918 p12_sub_363

private noncomputable def p12_sub_365 : DagTree := DagTree.split p12_sub_359 138854276910 p12_sub_364

private noncomputable def p12_sub_366 : DagTree := DagTree.split p12_sub_356 138854276726 p12_sub_365

noncomputable def p12_chunk_367 : DagTree := p12_sub_366

noncomputable def p12_node_368 : DagTree := DagTree.split p12_chunk_349 138854276462 p12_chunk_367

noncomputable def p12_node_369 : DagTree := DagTree.split p12_node_331 138854273270 p12_node_368

private noncomputable def p12_ent_370 : DagTree :=
  DagTree.entry 68965003 68906131796 138785358880 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159307, opp0 := 68906132820, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73159307, opp0 := 68906132820, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 68910326100, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 68910326100, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69174567252, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69174567252, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69979873620, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 794624, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68966027, opp0 := 69979873620, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_371 : DagTree :=
  DagTree.entry 68965006 68906131793 138785358880 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159310, opp0 := 68906132817, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73159310, opp0 := 68906132817, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68910326097, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 68910326097, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69174567249, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270400, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69174567249, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528515, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69979873617, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 794624, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68966030, opp0 := 69979873617, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_372 : DagTree := DagTree.split p12_ent_370 138854323883 p12_ent_371

private noncomputable def p12_ent_373 : DagTree :=
  DagTree.entry 68965066 68906131733 138785358880 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73159370, opp0 := 68906132757, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73159370, opp0 := 68906132757, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68910326037, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 68910326037, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69174567189, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69174567189, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69979873557, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 794624, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 68966090, opp0 := 69979873557, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_374 : DagTree :=
  DagTree.entry 68998286 68906132305 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192590, opp0 := 68906197841, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73192590, opp0 := 68906197841, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 68910326609, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 68910326609, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 69174567761, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 69174567761, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063822, opp0 := 69979874129, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 69063822, opp0 := 69979874129, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_375 : DagTree := DagTree.split p12_ent_373 138854323946 p12_ent_374

private noncomputable def p12_sub_376 : DagTree := DagTree.split p12_sub_372 138854323886 p12_sub_375

private noncomputable def p12_ent_377 : DagTree :=
  DagTree.entry 68998298 68906132293 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192602, opp0 := 68906197829, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73192602, opp0 := 68906197829, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 68910326597, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 68910326597, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 69174567749, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 69174567749, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063834, opp0 := 69979874117, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 69063834, opp0 := 69979874117, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_378 : DagTree :=
  DagTree.entry 68998346 68906132245 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 73192650, opp0 := 68906197781, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 73192650, opp0 := 68906197781, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 68910326549, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 68910326549, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 69174567701, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 69174567701, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69063882, opp0 := 69979874069, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 794624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 69063882, opp0 := 69979874069, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_379 : DagTree := DagTree.split p12_ent_377 138854390970 p12_ent_378

private noncomputable def p12_ent_380 : DagTree :=
  DagTree.entry 68944023 68910317640 138789523744 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944279, opp0 := 69984059464, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68944279, opp0 := 69984059464, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_381 : DagTree :=
  DagTree.entry 68944027 68910317636 138789523744 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944283, opp0 := 69984059460, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68944283, opp0 := 69984059460, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_382 : DagTree :=
  DagTree.entry 68944078 68910317585 138789523744 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944334, opp0 := 69984059409, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68944334, opp0 := 69984059409, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_383 : DagTree := DagTree.split p12_ent_381 138858467771 p12_ent_382

private noncomputable def p12_sub_384 : DagTree := DagTree.split p12_ent_380 138858467767 p12_sub_383

private noncomputable def p12_sub_385 : DagTree := DagTree.split p12_sub_379 138854391018 p12_sub_384

private noncomputable def p12_sub_386 : DagTree := DagTree.split p12_sub_376 138854390958 p12_sub_385

noncomputable def p12_chunk_387 : DagTree := p12_sub_386

private noncomputable def p12_ent_388 : DagTree :=
  DagTree.entry 68944086 68910317577 138789523744 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944342, opp0 := 69984059401, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68944342, opp0 := 69984059401, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_389 : DagTree :=
  DagTree.entry 68944090 68910317573 138789523744 [(1, .toTable 2), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944346, opp0 := 69984059397, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 33280, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68944346, opp0 := 69984059397, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 8222175, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_390 : DagTree := DagTree.split p12_ent_388 138858467830 p12_ent_389

private noncomputable def p12_ent_391 : DagTree :=
  DagTree.entry 68948119 68910317896 138789528096 [(2, .toTable 2)]

private noncomputable def p12_ent_392 : DagTree :=
  DagTree.entry 68948123 68910317892 138789528096 [(2, .toTable 2)]

private noncomputable def p12_sub_393 : DagTree := DagTree.split p12_ent_391 138858476215 p12_ent_392

private noncomputable def p12_sub_394 : DagTree := DagTree.split p12_sub_390 138858467834 p12_sub_393

private noncomputable def p12_ent_395 : DagTree :=
  DagTree.entry 68948174 68910317841 138789528096 [(2, .toTable 2)]

private noncomputable def p12_ent_396 : DagTree :=
  DagTree.entry 68948182 68910317833 138789528096 [(2, .toTable 2)]

private noncomputable def p12_sub_397 : DagTree := DagTree.split p12_ent_395 138858476270 p12_ent_396

private noncomputable def p12_ent_398 : DagTree :=
  DagTree.entry 68948186 68910317829 138789528096 [(2, .toTable 2)]

private noncomputable def p12_ent_399 : DagTree :=
  DagTree.entry 68964503 68910326088 138789552672 [(1, .toTable 2)]

private noncomputable def p12_ent_400 : DagTree :=
  DagTree.entry 68964507 68910326084 138789552672 [(1, .toTable 2)]

private noncomputable def p12_sub_401 : DagTree := DagTree.split p12_ent_399 138858517175 p12_ent_400

private noncomputable def p12_sub_402 : DagTree := DagTree.split p12_ent_398 138858476282 p12_sub_401

private noncomputable def p12_sub_403 : DagTree := DagTree.split p12_sub_397 138858476278 p12_sub_402

private noncomputable def p12_sub_404 : DagTree := DagTree.split p12_sub_394 138858476219 p12_sub_403

noncomputable def p12_chunk_405 : DagTree := p12_sub_404

noncomputable def p12_node_406 : DagTree := DagTree.split p12_chunk_387 138858467822 p12_chunk_405

private noncomputable def p12_ent_407 : DagTree :=
  DagTree.entry 68964558 68910326033 138789552672 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69984067857, next0 := 139863295008, footprint := 18, threats := ⟨50331840, 512, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69984067857, next0 := 139863295008, footprint := 109, threats := ⟨209380454403, 8254943, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_408 : DagTree :=
  DagTree.entry 68964566 68910326025 138789552672 [(1, .toTable 2)]

private noncomputable def p12_sub_409 : DagTree := DagTree.split p12_ent_407 138858517230 p12_ent_408

private noncomputable def p12_ent_410 : DagTree :=
  DagTree.entry 68964570 68910326021 138789552672 [(1, .toTable 2)]

private noncomputable def p12_ent_411 : DagTree :=
  DagTree.entry 68965070 68910358801 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030606, opp0 := 68910359825, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2129920, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69030606, opp0 := 68910359825, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 68910424337, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2195456, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 68910424337, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6059999, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69984100625, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69984100625, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_412 : DagTree := DagTree.split p12_ent_410 138858517242 p12_ent_411

private noncomputable def p12_sub_413 : DagTree := DagTree.split p12_sub_409 138858517238 p12_sub_412

private noncomputable def p12_ent_414 : DagTree :=
  DagTree.entry 68993051 68910329860 138789584992 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69058587, opp0 := 68910329924, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69058587, opp0 := 68910329924, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 68910395396, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 68910395396, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69178765316, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 2195456, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69178765316, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 6059999, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69984071684, next0 := 139863326880, footprint := 20, threats := ⟨50343936, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68993115, opp0 := 69984071684, next0 := 139863326880, footprint := 107, threats := ⟨209380442307, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_415 : DagTree :=
  DagTree.entry 68997271 68910326600 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062807, opp0 := 68910327624, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062807, opp0 := 68910327624, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 68910392136, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 68910392136, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69984068424, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 520, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69984068424, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_416 : DagTree := DagTree.split p12_ent_414 138858578043 p12_ent_415

private noncomputable def p12_ent_417 : DagTree :=
  DagTree.entry 68997275 68910326596 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062811, opp0 := 68910327620, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062811, opp0 := 68910327620, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 68910392132, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 68910392132, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69984068420, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69984068420, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_418 : DagTree :=
  DagTree.entry 68997326 68910326545 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062862, opp0 := 68910327569, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062862, opp0 := 68910327569, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 68910392081, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 68910392081, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69984068369, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69984068369, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_419 : DagTree :=
  DagTree.entry 68997334 68910326537 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062870, opp0 := 68910327561, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062870, opp0 := 68910327561, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 68910392073, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 68910392073, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69984068361, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 520, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69984068361, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8254935, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_420 : DagTree := DagTree.split p12_ent_418 138858583278 p12_ent_419

private noncomputable def p12_sub_421 : DagTree := DagTree.split p12_ent_417 138858583227 p12_sub_420

private noncomputable def p12_sub_422 : DagTree := DagTree.split p12_sub_416 138858583223 p12_sub_421

private noncomputable def p12_sub_423 : DagTree := DagTree.split p12_sub_413 138858551022 p12_sub_422

noncomputable def p12_chunk_424 : DagTree := p12_sub_423

private noncomputable def p12_ent_425 : DagTree :=
  DagTree.entry 68997338 68910326533 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062874, opp0 := 68910327557, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 69062874, opp0 := 68910327557, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 68910392069, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 68910392069, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69984068357, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 512, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69984068357, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 8254943, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_426 : DagTree :=
  DagTree.entry 72148550 68907241857 138789652488 [(4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137511102022, opp0 := 69175677313, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137511102022, opp0 := 69175677313, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 340584006, opp0 := 206346195329, next0 := 276497041416, footprint := 96, threats := ⟨209379655680, 2097152, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 340584006, opp0 := 206346195329, next0 := 276497041416, footprint := 31, threats := ⟨51130563, 6158303, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_427 : DagTree := DagTree.split p12_ent_425 138858583290 p12_ent_426

private noncomputable def p12_ent_428 : DagTree :=
  DagTree.entry 85254208 68889874433 138785390722 [(2, .toTable 1)]

private noncomputable def p12_ent_429 : DagTree :=
  DagTree.entry 85254336 68889939969 138785456386 [(1, .toMirror 6)]

private noncomputable def p12_sub_430 : DagTree := DagTree.split p12_ent_428 138870644930 p12_ent_429

private noncomputable def p12_sub_431 : DagTree := DagTree.split p12_sub_427 138861801038 p12_sub_430

private noncomputable def p12_ent_432 : DagTree :=
  DagTree.entry 85254208 68894068736 138789585025 [(2, .toTable 1)]

private noncomputable def p12_ent_433 : DagTree :=
  DagTree.entry 85254336 68894134272 138789650689 [(1, .toMirror 6)]

private noncomputable def p12_sub_434 : DagTree := DagTree.split p12_ent_432 138874839233 p12_ent_433

private noncomputable def p12_ent_435 : DagTree :=
  DagTree.entry 102002752 68870996353 138783261186 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p12_ent_436 : DagTree :=
  DagTree.entry 101479232 68873715841 138785457154 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_437 : DagTree :=
  DagTree.entry 101479234 68873716865 138785458180 [(3, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_438 : DagTree := DagTree.split p12_ent_436 138886936386 p12_ent_437

private noncomputable def p12_sub_439 : DagTree := DagTree.split p12_ent_435 138885263938 p12_sub_438

private noncomputable def p12_sub_440 : DagTree := DagTree.split p12_sub_434 138874905025 p12_sub_439

private noncomputable def p12_sub_441 : DagTree := DagTree.split p12_sub_431 138870710722 p12_sub_440

noncomputable def p12_chunk_442 : DagTree := p12_sub_441

noncomputable def p12_node_443 : DagTree := DagTree.split p12_chunk_424 138858583286 p12_chunk_442

noncomputable def p12_node_444 : DagTree := DagTree.split p12_node_406 138858517179 p12_node_443

noncomputable def p12_node_445 : DagTree := DagTree.split p12_node_369 138854276970 p12_node_444

private noncomputable def p12_ent_446 : DagTree :=
  DagTree.entry 101974106 68873093125 138785329312 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978202, opp0 := 69946834949, next0 := 139859075232, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978202, opp0 := 69946834949, next0 := 139859075232, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_447 : DagTree :=
  DagTree.entry 101974342 68873093249 138785329672 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 68877287553, next0 := 139863265800, footprint := 20, threats := ⟨50343936, 565896, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 68877287553, next0 := 139863265800, footprint := 107, threats := ⟨209380442307, 7689559, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 69141528705, next0 := 140127506952, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716166, opp0 := 69141528705, next0 := 140127506952, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978438, opp0 := 69946835073, next0 := 139859075592, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978438, opp0 := 69946835073, next0 := 139859075592, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_448 : DagTree := DagTree.split p12_ent_446 138887303418 p12_ent_447

private noncomputable def p12_ent_449 : DagTree :=
  DagTree.entry 101974358 68873093257 138785329696 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 68877287561, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 565896, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 68877287561, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 7689559, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 69141528713, next0 := 140127506976, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716182, opp0 := 69141528713, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978454, opp0 := 69946835081, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978454, opp0 := 69946835081, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_450 : DagTree :=
  DagTree.entry 101974362 68873093253 138785329696 [(1, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 68877287557, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 68877287557, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 69141528709, next0 := 140127506976, footprint := 12, threats := ⟨798720, 33280, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716186, opp0 := 69141528709, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978458, opp0 := 69946835077, next0 := 139859075616, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978458, opp0 := 69946835077, next0 := 139859075616, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_451 : DagTree := DagTree.split p12_ent_449 138887304054 p12_ent_450

private noncomputable def p12_sub_452 : DagTree := DagTree.split p12_sub_448 138887304014 p12_sub_451

private noncomputable def p12_ent_453 : DagTree :=
  DagTree.entry 101974474 68873093141 138785329696 [(1, .toTable 1)]

private noncomputable def p12_ent_454 : DagTree :=
  DagTree.entry 101974350 68873093761 138785330192 [(0, .toTable 1)]

private noncomputable def p12_sub_455 : DagTree := DagTree.split p12_ent_453 138887304170 p12_ent_454

private noncomputable def p12_ent_456 : DagTree :=
  DagTree.entry 101974403 68873093696 138785330180 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_ent_457 : DagTree :=
  DagTree.entry 101974411 68873093700 138785330192 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_sub_458 : DagTree := DagTree.split p12_ent_456 138887304583 p12_ent_457

private noncomputable def p12_sub_459 : DagTree := DagTree.split p12_sub_455 138887304542 p12_sub_458

private noncomputable def p12_sub_460 : DagTree := DagTree.split p12_sub_452 138887304058 p12_sub_459

noncomputable def p12_chunk_461 : DagTree := p12_sub_460

private noncomputable def p12_ent_462 : DagTree :=
  DagTree.entry 101974413 68873093698 138785330192 [(0, .toTable 1), (1, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_ent_463 : DagTree :=
  DagTree.entry 101974407 68873094720 138785331208 [(0, .toTable 0)]

private noncomputable def p12_sub_464 : DagTree := DagTree.split p12_ent_462 138887304605 p12_ent_463

private noncomputable def p12_ent_465 : DagTree :=
  DagTree.entry 101974423 68873094728 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566792, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688663, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34376, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221079, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978519, opp0 := 69946836552, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978519, opp0 := 69946836552, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_466 : DagTree :=
  DagTree.entry 101974427 68873094724 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978523, opp0 := 69946836548, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978523, opp0 := 69946836548, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_467 : DagTree := DagTree.split p12_ent_465 138887305655 p12_ent_466

private noncomputable def p12_sub_468 : DagTree := DagTree.split p12_sub_464 138887305615 p12_sub_467

private noncomputable def p12_ent_469 : DagTree :=
  DagTree.entry 101974429 68873094722 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978525, opp0 := 69946836546, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978525, opp0 := 69946836546, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_470 : DagTree :=
  DagTree.entry 101975374 68873093777 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 68877288081, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 68877288081, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 69141529233, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 129, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717198, opp0 := 69141529233, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979470, opp0 := 69946835601, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979470, opp0 := 69946835601, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_471 : DagTree := DagTree.split p12_ent_469 138887305661 p12_ent_470

private noncomputable def p12_ent_472 : DagTree :=
  DagTree.entry 101975382 68873093769 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 68877288073, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565896, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 68877288073, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689559, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 69141529225, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33288, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717206, opp0 := 69141529225, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222167, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979478, opp0 := 69946835593, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979478, opp0 := 69946835593, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_473 : DagTree :=
  DagTree.entry 101975386 68873093765 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 68877288069, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565888, 4225, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 68877288069, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689567, 794690, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 69141529221, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717210, opp0 := 69141529221, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979482, opp0 := 69946835589, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979482, opp0 := 69946835589, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_474 : DagTree :=
  DagTree.entry 101975435 68873093716 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 68877288020, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 68877288020, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 69141529172, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33344, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717259, opp0 := 69141529172, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222111, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979531, opp0 := 69946835540, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979531, opp0 := 69946835540, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_475 : DagTree := DagTree.split p12_ent_473 138887306618 p12_ent_474

private noncomputable def p12_sub_476 : DagTree := DagTree.split p12_ent_472 138887306614 p12_sub_475

private noncomputable def p12_sub_477 : DagTree := DagTree.split p12_sub_471 138887306606 p12_sub_476

private noncomputable def p12_sub_478 : DagTree := DagTree.split p12_sub_468 138887305659 p12_sub_477

noncomputable def p12_chunk_479 : DagTree := p12_sub_478

noncomputable def p12_node_480 : DagTree := DagTree.split p12_chunk_461 138887304603 p12_chunk_479

private noncomputable def p12_ent_481 : DagTree :=
  DagTree.entry 101975437 68873093714 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 68877288018, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 68877288018, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 69141529170, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33344, 64, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717261, opp0 := 69141529170, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222111, 798851, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979533, opp0 := 69946835538, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979533, opp0 := 69946835538, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_482 : DagTree :=
  DagTree.entry 101975445 68873093706 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 68877288010, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565768, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 68877288010, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689687, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 69141529162, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33352, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717269, opp0 := 69141529162, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222103, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979541, opp0 := 69946835530, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979541, opp0 := 69946835530, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_483 : DagTree := DagTree.split p12_ent_481 138887306669 p12_ent_482

private noncomputable def p12_ent_484 : DagTree :=
  DagTree.entry 101975498 68873093653 138785331232 [(3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 68877287957, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163216⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 68877287957, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228104⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 69141529109, next0 := 140127508512, footprint := 12, threats := ⟨798720, 33280, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175717322, opp0 := 69141529109, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8222175, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979594, opp0 := 69946835477, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794624, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979594, opp0 := 69946835477, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_485 : DagTree :=
  DagTree.entry 101975642 68873093509 138785331232 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 2), (4, .toTable 2), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101979738, opp0 := 69946835333, next0 := 139859077152, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101979738, opp0 := 69946835333, next0 := 139859077152, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_486 : DagTree := DagTree.split p12_ent_484 138887306730 p12_ent_485

private noncomputable def p12_sub_487 : DagTree := DagTree.split p12_sub_483 138887306677 p12_sub_486

private noncomputable def p12_ent_488 : DagTree :=
  DagTree.entry 101978176 68873093120 138785333377 [(0, .toTable 0)]

private noncomputable def p12_ent_489 : DagTree :=
  DagTree.entry 101978178 68873093121 138785333380 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68873093125, next0 := 139859075208, footprint := 24, threats := ⟨51118080, 532608, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68873093125, next0 := 139859075208, footprint := 103, threats := ⟨209379668163, 7722847, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (2, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68877287425, next0 := 139863269508, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720002, opp0 := 68877287425, next0 := 139863269508, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978182, opp0 := 69946834945, next0 := 139859075208, footprint := 24, threats := ⟨51118080, 794752, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978182, opp0 := 69946834945, next0 := 139859075208, footprint := 103, threats := ⟨209379668163, 7460703, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p12_sub_490 : DagTree := DagTree.split p12_ent_488 138887311553 p12_ent_489

private noncomputable def p12_ent_491 : DagTree :=
  DagTree.entry 101978496 68873093184 138785333761 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175720320, opp0 := 68877287488, next0 := 139863269889, footprint := 17, threats := ⟨50331651, 532480, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175720320, opp0 := 68877287488, next0 := 139863269889, footprint := 110, threats := ⟨209380454592, 7722975, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101978497, opp0 := 69946835008, next0 := 139859075586, footprint := 24, threats := ⟨51118080, 794624, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101978497, opp0 := 69946835008, next0 := 139859075586, footprint := 103, threats := ⟨209379668163, 7460831, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p12_ent_492 : DagTree :=
  DagTree.entry 101978306 68873101313 138785341700 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 1), (5, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (6, .toTable 1)]

private noncomputable def p12_ent_493 : DagTree :=
  DagTree.entry 101978562 68873101317 138785341960 []

private noncomputable def p12_sub_494 : DagTree := DagTree.split p12_ent_492 138887320006 p12_ent_493

private noncomputable def p12_sub_495 : DagTree := DagTree.split p12_ent_491 138887312257 p12_sub_494

private noncomputable def p12_sub_496 : DagTree := DagTree.split p12_sub_490 138887311558 p12_sub_495

private noncomputable def p12_sub_497 : DagTree := DagTree.split p12_sub_487 138887306874 p12_sub_496

noncomputable def p12_chunk_498 : DagTree := p12_sub_497

private noncomputable def p12_ent_499 : DagTree :=
  DagTree.entry 101994499 68873101376 138785357956 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106188803, opp0 := 68873101380, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2662528, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106188803, opp0 := 68873101380, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994503, opp0 := 68877295680, next0 := 138789552264, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101994503, opp0 := 68877295680, next0 := 138789552264, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994503, opp0 := 69141536832, next0 := 139053793416, footprint := 40, threats := ⟨3222011904, 2392064, 8256, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101994503, opp0 := 69141536832, next0 := 139053793416, footprint := 87, threats := ⟨206208774339, 5863391, 790659, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101994503, opp0 := 69946843200, next0 := 139859099784, footprint := 24, threats := ⟨51118080, 794752, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101994503, opp0 := 69946843200, next0 := 139859099784, footprint := 103, threats := ⟨209379668163, 7460703, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_500 : DagTree :=
  DagTree.entry 101994690 68873101569 138785358340 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_sub_501 : DagTree := DagTree.split p12_ent_499 138887352455 p12_ent_500

private noncomputable def p12_ent_502 : DagTree :=
  DagTree.entry 101994698 68873101573 138785358352 [(0, .toTable 1), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 36))), (6, .toTable 0)]

private noncomputable def p12_ent_503 : DagTree :=
  DagTree.entry 101995210 68873101589 138785358880 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 106189514, opp0 := 68873102613, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2662400, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 106189514, opp0 := 68873102613, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 68877295893, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 68877295893, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69141537045, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69141537045, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69946843413, next0 := 139859101728, footprint := 24, threats := ⟨51118080, 794624, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 101996234, opp0 := 69946843413, next0 := 139859101728, footprint := 103, threats := ⟨209379668163, 7460831, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_504 : DagTree := DagTree.split p12_ent_502 138887353050 p12_ent_503

private noncomputable def p12_sub_505 : DagTree := DagTree.split p12_sub_501 138887353030 p12_sub_504

private noncomputable def p12_ent_506 : DagTree :=
  DagTree.entry 102002752 68873093123 138785357956 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_507 : DagTree :=
  DagTree.entry 102002760 68873093127 138785357968 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_508 : DagTree := DagTree.split p12_ent_506 138887360708 p12_ent_507

private noncomputable def p12_ent_509 : DagTree :=
  DagTree.entry 101995202 68873134337 138785391620 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_510 : DagTree :=
  DagTree.entry 101995210 68873134341 138785391632 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_511 : DagTree :=
  DagTree.entry 102011074 68873117697 138785390852 [(5, .toTable 3)]

private noncomputable def p12_sub_512 : DagTree := DagTree.split p12_ent_510 138887386842 p12_ent_511

private noncomputable def p12_sub_513 : DagTree := DagTree.split p12_ent_509 138887386822 p12_sub_512

private noncomputable def p12_sub_514 : DagTree := DagTree.split p12_sub_508 138887360728 p12_sub_513

private noncomputable def p12_sub_515 : DagTree := DagTree.split p12_sub_505 138887354090 p12_sub_514

noncomputable def p12_chunk_516 : DagTree := p12_sub_515

noncomputable def p12_node_517 : DagTree := DagTree.split p12_chunk_498 138887320522 p12_chunk_516

noncomputable def p12_node_518 : DagTree := DagTree.split p12_node_480 138887306667 p12_node_517

private noncomputable def p12_ent_519 : DagTree :=
  DagTree.entry 102027458 68873102081 138785391620 []

private noncomputable def p12_ent_520 : DagTree :=
  DagTree.entry 102027466 68873102085 138785391632 []

private noncomputable def p12_sub_521 : DagTree := DagTree.split p12_ent_519 138887419078 p12_ent_520

private noncomputable def p12_ent_522 : DagTree :=
  DagTree.entry 104083968 68870996416 138785342465 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_523 : DagTree :=
  DagTree.entry 104079365 68871016450 138785357896 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_sub_524 : DagTree := DagTree.split p12_ent_522 138889426433 p12_ent_523

private noncomputable def p12_sub_525 : DagTree := DagTree.split p12_sub_521 138887419098 p12_sub_524

private noncomputable def p12_ent_526 : DagTree :=
  DagTree.entry 104079385 68871016454 138785357920 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273689, opp0 := 68871016518, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273689, opp0 := 68871016518, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 68875210758, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 68875210758, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69139451910, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69139451910, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69944758278, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 823296, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104079449, opp0 := 69944758278, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_527 : DagTree :=
  DagTree.entry 104079373 68871016514 138785357968 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273677, opp0 := 68871016530, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273677, opp0 := 68871016530, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69944758338, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 823360, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69944758338, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 7432095, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_sub_528 : DagTree := DagTree.split p12_ent_526 138889437305 p12_ent_527

private noncomputable def p12_ent_529 : DagTree :=
  DagTree.entry 104083480 68871012359 138785357920 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277784, opp0 := 68871012423, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108277784, opp0 := 68871012423, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 68875206663, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 68875206663, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69139447815, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2392064, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69139447815, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69944754183, next0 := 139859099808, footprint := 24, threats := ⟨51118080, 819200, 129, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104083544, opp0 := 69944754183, next0 := 139859099808, footprint := 103, threats := ⟨209379668163, 7436255, 798786, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_530 : DagTree :=
  DagTree.entry 104091780 68871004227 138785358088 []

private noncomputable def p12_ent_531 : DagTree :=
  DagTree.entry 104091796 68871004235 138785358112 []

private noncomputable def p12_sub_532 : DagTree := DagTree.split p12_ent_530 138889449868 p12_ent_531

private noncomputable def p12_sub_533 : DagTree := DagTree.split p12_ent_529 138889441400 p12_sub_532

private noncomputable def p12_sub_534 : DagTree := DagTree.split p12_sub_528 138889437341 p12_sub_533

private noncomputable def p12_sub_535 : DagTree := DagTree.split p12_sub_525 138889437261 p12_sub_534

noncomputable def p12_chunk_536 : DagTree := p12_sub_535

private noncomputable def p12_ent_537 : DagTree :=
  DagTree.entry 104091800 68871004231 138785358112 []

private noncomputable def p12_ent_538 : DagTree :=
  DagTree.entry 104099840 68870996161 138785358082 []

private noncomputable def p12_sub_539 : DagTree := DagTree.split p12_ent_537 138889449912 p12_ent_538

private noncomputable def p12_ent_540 : DagTree :=
  DagTree.entry 104079373 68871049218 138785390672 [(0, .toTable 1), (1, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toTable 6)]

private noncomputable def p12_ent_541 : DagTree :=
  DagTree.entry 104079437 68871049234 138785390752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273741, opp0 := 68871114770, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273741, opp0 := 68871114770, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 68875243538, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 68875243538, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69139484690, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69139484690, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69944791058, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 823296, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104144973, opp0 := 69944791058, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_sub_542 : DagTree := DagTree.split p12_ent_540 138889470045 p12_ent_541

private noncomputable def p12_sub_543 : DagTree := DagTree.split p12_sub_539 138889457922 p12_sub_542

private noncomputable def p12_ent_544 : DagTree :=
  DagTree.entry 104079449 68871049222 138785390752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273753, opp0 := 68871114758, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273753, opp0 := 68871114758, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 68875243526, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 68875243526, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69139484678, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69139484678, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69944791046, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 823296, 4224, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104144985, opp0 := 69944791046, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_ent_545 : DagTree :=
  DagTree.entry 104083544 68871045127 138785390752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108277848, opp0 := 68871110663, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108277848, opp0 := 68871110663, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2392064, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69944786951, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 819200, 129, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69944786951, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 7436255, 798786, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_sub_546 : DagTree := DagTree.split p12_ent_544 138889470201 p12_ent_545

private noncomputable def p12_ent_547 : DagTree :=
  DagTree.entry 104112133 68871016458 138785390672 [(5, .toTable 2)]

private noncomputable def p12_ent_548 : DagTree :=
  DagTree.entry 104112149 68871016522 138785390752 [(5, .toTable 2)]

private noncomputable def p12_ent_549 : DagTree :=
  DagTree.entry 104124424 68871004167 138785390672 [(5, .toTable 5)]

private noncomputable def p12_sub_550 : DagTree := DagTree.split p12_ent_548 138889502901 p12_ent_549

private noncomputable def p12_sub_551 : DagTree := DagTree.split p12_ent_547 138889502805 p12_sub_550

private noncomputable def p12_sub_552 : DagTree := DagTree.split p12_sub_546 138889474296 p12_sub_551

private noncomputable def p12_sub_553 : DagTree := DagTree.split p12_sub_543 138889470189 p12_sub_552

noncomputable def p12_chunk_554 : DagTree := p12_sub_553

noncomputable def p12_node_555 : DagTree := DagTree.split p12_chunk_536 138889449908 p12_chunk_554

private noncomputable def p12_ent_556 : DagTree :=
  DagTree.entry 104079389 68871114754 138785456224 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273693, opp0 := 68871114818, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108273693, opp0 := 68871114818, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2461696, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5793759, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69944856578, next0 := 139859198112, footprint := 24, threats := ⟨51118080, 823296, 4224, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69944856578, next0 := 139859198112, footprint := 103, threats := ⟨209379668163, 7432159, 794691, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_557 : DagTree :=
  DagTree.entry 104149064 68871045127 138785456272 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 68875239431, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2392064, 129, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104149080, opp0 := 69139480583, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5863391, 798786, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_sub_558 : DagTree := DagTree.split p12_ent_556 138889535613 p12_ent_557

private noncomputable def p12_ent_559 : DagTree :=
  DagTree.entry 104149056 68871045249 138785456386 [(0, .toTable 5), (1, .toTable 1), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343360, opp0 := 69139480705, next0 := 139058086146, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108343360, opp0 := 69139480705, next0 := 139058086146, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_560 : DagTree :=
  DagTree.entry 104149568 68871045505 138785457154 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343872, opp0 := 68871046529, next0 := 138789652482, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108343872, opp0 := 68871046529, next0 := 138789652482, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343872, opp0 := 69139480961, next0 := 139058086914, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 108343872, opp0 := 69139480961, next0 := 139058086914, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_561 : DagTree := DagTree.split p12_ent_559 138889605442 p12_ent_560

private noncomputable def p12_sub_562 : DagTree := DagTree.split p12_sub_558 138889605336 p12_sub_561

private noncomputable def p12_ent_563 : DagTree :=
  DagTree.entry 101479232 68877844609 138789585922 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_564 : DagTree :=
  DagTree.entry 101479234 68877845633 138789586948 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_565 : DagTree := DagTree.split p12_ent_563 138891065154 p12_ent_564

private noncomputable def p12_ent_566 : DagTree :=
  DagTree.entry 101479234 68877910145 138789651460 [(1, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_567 : DagTree :=
  DagTree.entry 101974234 68877287429 138789523744 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.staticThreat (.steady 36))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101974490, opp0 := 69951029253, next0 := 139863265824, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101974490, opp0 := 69951029253, next0 := 139863265824, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_568 : DagTree :=
  DagTree.entry 101974407 68877288000 138789524488 [(0, .toTable 0)]

private noncomputable def p12_sub_569 : DagTree := DagTree.split p12_ent_567 138891497978 p12_ent_568

private noncomputable def p12_sub_570 : DagTree := DagTree.split p12_ent_566 138891130694 p12_sub_569

private noncomputable def p12_sub_571 : DagTree := DagTree.split p12_sub_565 138891066182 p12_sub_570

private noncomputable def p12_sub_572 : DagTree := DagTree.split p12_sub_562 138889606722 p12_sub_571

noncomputable def p12_chunk_573 : DagTree := p12_sub_572

private noncomputable def p12_ent_574 : DagTree :=
  DagTree.entry 101974423 68877288008 138789524512 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566792, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877289032, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688663, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877292104, next0 := 139863270432, footprint := 18, threats := ⟨50331840, 532608, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 68877292104, next0 := 139863270432, footprint := 109, threats := ⟨209380454403, 7722847, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975447, opp0 := 69951029832, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565768, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101975447, opp0 := 69951029832, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689687, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_575 : DagTree :=
  DagTree.entry 101974427 68877288004 138789524512 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 68877289028, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975451, opp0 := 69951029828, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101975451, opp0 := 69951029828, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_576 : DagTree := DagTree.split p12_ent_574 138891498935 p12_ent_575

private noncomputable def p12_ent_577 : DagTree :=
  DagTree.entry 101974429 68877288002 138789524512 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 566784, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 68877289026, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7688671, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34306, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221149, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975453, opp0 := 69951029826, next0 := 139863267360, footprint := 20, threats := ⟨50343936, 565760, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101975453, opp0 := 69951029826, next0 := 139863267360, footprint := 107, threats := ⟨209380442307, 7689695, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_578 : DagTree :=
  DagTree.entry 101974746 68877287685 138789524512 [(1, .toTable 2), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716570, opp0 := 68877291781, next0 := 139863270432, footprint := 18, threats := ⟨50331840, 533120, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1175716570, opp0 := 68877291781, next0 := 139863270432, footprint := 109, threats := ⟨209380454403, 7722335, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toTable 6)]

private noncomputable def p12_sub_579 : DagTree := DagTree.split p12_ent_577 138891498941 p12_ent_578

private noncomputable def p12_sub_580 : DagTree := DagTree.split p12_sub_576 138891498939 p12_sub_579

private noncomputable def p12_ent_581 : DagTree :=
  DagTree.entry 101978842 68877288709 138789529632 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 68877296901, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 68877296901, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p12_ent_582 : DagTree :=
  DagTree.entry 101979738 68877287813 138789529632 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996122, opp0 := 68877296005, next0 := 138789554208, footprint := 48, threats := ⟨3271557120, 2662528, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101996122, opp0 := 68877296005, next0 := 138789554208, footprint := 79, threats := ⟨206159229123, 5592927, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p12_sub_583 : DagTree := DagTree.split p12_ent_581 138891508474 p12_ent_582

private noncomputable def p12_ent_584 : DagTree :=
  DagTree.entry 101978562 68877295617 138789536260 []

private noncomputable def p12_ent_585 : DagTree :=
  DagTree.entry 101994694 68877295873 138789552648 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69951037697, next0 := 139863294984, footprint := 18, threats := ⟨50331840, 533128, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69951037697, next0 := 139863294984, footprint := 109, threats := ⟨209380454403, 7722327, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_586 : DagTree :=
  DagTree.entry 101994710 68877295881 138789552672 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69951037705, next0 := 139863295008, footprint := 18, threats := ⟨50331840, 533128, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69951037705, next0 := 139863295008, footprint := 109, threats := ⟨209380454403, 7722327, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_587 : DagTree := DagTree.split p12_ent_585 138891547342 p12_ent_586

private noncomputable def p12_sub_588 : DagTree := DagTree.split p12_ent_584 138891514822 p12_sub_587

private noncomputable def p12_sub_589 : DagTree := DagTree.split p12_sub_583 138891509370 p12_sub_588

private noncomputable def p12_sub_590 : DagTree := DagTree.split p12_sub_580 138891499258 p12_sub_589

noncomputable def p12_chunk_591 : DagTree := p12_sub_590

noncomputable def p12_node_592 : DagTree := DagTree.split p12_chunk_573 138891498895 p12_chunk_591

noncomputable def p12_node_593 : DagTree := DagTree.split p12_node_555 138889515096 p12_node_592

noncomputable def p12_node_594 : DagTree := DagTree.split p12_node_518 138887401926 p12_node_593

noncomputable def p12_node_595 : DagTree := DagTree.split p12_node_445 138886937414 p12_node_594

noncomputable def p12_node_596 : DagTree := DagTree.split p12_node_296 138826571899 p12_node_595

private noncomputable def p12_ent_597 : DagTree :=
  DagTree.entry 101994714 68877295877 138789552672 [(1, .toTable 2), (2, .toTable 1), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69951037701, next0 := 139863295008, footprint := 18, threats := ⟨50331840, 533120, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69951037701, next0 := 139863295008, footprint := 109, threats := ⟨209380454403, 7722335, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_598 : DagTree :=
  DagTree.entry 101995206 68877328641 138789585928 [(0, .toTable 0), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060742, opp0 := 68877329665, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 102060742, opp0 := 68877329665, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 68877394177, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 68877394177, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69951070465, next0 := 139863328776, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69951070465, next0 := 139863328776, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_599 : DagTree := DagTree.split p12_ent_597 138891547386 p12_ent_598

private noncomputable def p12_ent_600 : DagTree :=
  DagTree.entry 101995222 68877328649 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060758, opp0 := 68877329673, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 102060758, opp0 := 68877329673, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 68877394185, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 68877394185, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69951070473, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69951070473, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_601 : DagTree :=
  DagTree.entry 101995226 68877328645 138789585952 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060762, opp0 := 68877329669, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2662400, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 102060762, opp0 := 68877329669, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 5593055, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 68877394181, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2727936, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 68877394181, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 5527519, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69951070469, next0 := 139863328800, footprint := 20, threats := ⟨50343936, 532480, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69951070469, next0 := 139863328800, footprint := 107, threats := ⟨209380442307, 7722975, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_602 : DagTree := DagTree.split p12_ent_600 138891581174 p12_ent_601

private noncomputable def p12_sub_603 : DagTree := DagTree.split p12_sub_599 138891581134 p12_sub_602

private noncomputable def p12_ent_604 : DagTree :=
  DagTree.entry 102027462 68877296385 138789585928 []

private noncomputable def p12_ent_605 : DagTree :=
  DagTree.entry 102027478 68877296393 138789585952 []

private noncomputable def p12_sub_606 : DagTree := DagTree.split p12_ent_604 138891613390 p12_ent_605

private noncomputable def p12_ent_607 : DagTree :=
  DagTree.entry 102027482 68877296389 138789585952 []

private noncomputable def p12_ent_608 : DagTree :=
  DagTree.entry 104079373 68875210754 138789552208 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079437, opp0 := 68875210770, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079437, opp0 := 68875210770, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 68875210818, next0 := 138789552288, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 18, threats := ⟨50331840, 524288, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69948952578, next0 := 139863294048, footprint := 109, threats := ⟨209380454403, 7731167, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_609 : DagTree := DagTree.split p12_ent_607 138891613434 p12_ent_608

private noncomputable def p12_sub_610 : DagTree := DagTree.split p12_sub_606 138891613430 p12_sub_609

private noncomputable def p12_sub_611 : DagTree := DagTree.split p12_sub_603 138891581178 p12_sub_610

noncomputable def p12_chunk_612 : DagTree := p12_sub_611

private noncomputable def p12_ent_613 : DagTree :=
  DagTree.entry 104091788 68875198531 138789552400 []

private noncomputable def p12_ent_614 : DagTree :=
  DagTree.entry 104099840 68875190464 138789552385 []

private noncomputable def p12_sub_615 : DagTree := DagTree.split p12_ent_613 138893644188 p12_ent_614

private noncomputable def p12_ent_616 : DagTree :=
  DagTree.entry 104100352 68875190720 138789553153 [(2, .toTable 2)]

private noncomputable def p12_ent_617 : DagTree :=
  DagTree.entry 104079389 68875243522 138789584992 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144925, opp0 := 68875243586, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104144925, opp0 := 68875243586, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 589824, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 68875309058, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7665631, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69948985346, next0 := 139863326880, footprint := 20, threats := ⟨50343936, 532610, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69948985346, next0 := 139863326880, footprint := 107, threats := ⟨209380442307, 7722845, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_618 : DagTree := DagTree.split p12_ent_616 138893653505 p12_ent_617

private noncomputable def p12_sub_619 : DagTree := DagTree.split p12_sub_615 138893652225 p12_sub_618

private noncomputable def p12_ent_620 : DagTree :=
  DagTree.entry 104124440 68875198471 138789584992 [(5, .toTable 5)]

private noncomputable def p12_ent_621 : DagTree :=
  DagTree.entry 104149058 68875239553 138789650692 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372584514, opp0 := 68875239557, next0 := 139058086152, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 372584514, opp0 := 68875239557, next0 := 139058086152, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149062, opp0 := 69143675009, next0 := 139058086152, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 104149062, opp0 := 69143675009, next0 := 139058086152, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_622 : DagTree := DagTree.split p12_ent_620 138893709432 p12_ent_621

private noncomputable def p12_ent_623 : DagTree :=
  DagTree.entry 104149570 68875239809 138789651460 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104150594, opp0 := 68875239813, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104150594, opp0 := 68875239813, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149574, opp0 := 68875240833, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104149574, opp0 := 68875240833, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104149574, opp0 := 69143675265, next0 := 139058086920, footprint := 34, threats := ⟨3221225664, 0, 0, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104149574, opp0 := 69143675265, next0 := 139058086920, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_ent_624 : DagTree :=
  DagTree.entry 104165888 68875223488 138789651457 [(0, .toTable 0), (1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 372601344, opp0 := 68875224512, next0 := 139058087937, footprint := 33, threats := ⟨3221225475, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 372601344, opp0 := 68875224512, next0 := 139058087937, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104166912, opp0 := 69143658944, next0 := 139058087937, footprint := 33, threats := ⟨3221225475, 0, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 104166912, opp0 := 69143658944, next0 := 139058087937, footprint := 94, threats := ⟨206209560768, 8255455, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_625 : DagTree :=
  DagTree.entry 104165890 68875223489 138789651460 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104166914, opp0 := 68875223493, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104166914, opp0 := 68875223493, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104165894, opp0 := 68875224513, next0 := 138789652488, footprint := 48, threats := ⟨3271557120, 524288, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 104165894, opp0 := 68875224513, next0 := 138789652488, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104165894, opp0 := 69143658945, next0 := 139058086920, footprint := 34, threats := ⟨3221225664, 0, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104165894, opp0 := 69143658945, next0 := 139058086920, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_sub_626 : DagTree := DagTree.split p12_ent_624 138893817345 p12_ent_625

private noncomputable def p12_sub_627 : DagTree := DagTree.split p12_ent_623 138893801030 p12_sub_626

private noncomputable def p12_sub_628 : DagTree := DagTree.split p12_sub_622 138893799750 p12_sub_627

private noncomputable def p12_sub_629 : DagTree := DagTree.split p12_sub_619 138893664381 p12_sub_628

noncomputable def p12_chunk_630 : DagTree := p12_sub_629

noncomputable def p12_node_631 : DagTree := DagTree.split p12_chunk_612 138893631581 p12_chunk_630

private noncomputable def p12_ent_632 : DagTree :=
  DagTree.entry 108339221 68871049290 138789650592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 376774677, opp0 := 68871049418, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 376774677, opp0 := 68871049418, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108339349, opp0 := 69139484746, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108339349, opp0 := 69139484746, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_633 : DagTree :=
  DagTree.entry 108343296 68871045123 138789650500 [(0, .toTable 0), (1, .toMirror 4), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343300, opp0 := 69139480579, next0 := 139058085960, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108343300, opp0 := 69139480579, next0 := 139058085960, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_634 : DagTree := DagTree.split p12_ent_632 138897989813 p12_ent_633

private noncomputable def p12_ent_635 : DagTree :=
  DagTree.entry 108343304 68871045127 138789650512 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108343368, opp0 := 68871045143, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343320, opp0 := 68871045191, next0 := 138789650592, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 108343320, opp0 := 68871045191, next0 := 138789650592, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343320, opp0 := 69139480583, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 108343320, opp0 := 69139480583, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p12_ent_636 : DagTree :=
  DagTree.entry 108343296 68871045312 138789650689 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 376778752, opp0 := 68871045313, next0 := 139058086146, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 376778752, opp0 := 68871045313, next0 := 139058086146, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108343297, opp0 := 69139480768, next0 := 139058086146, footprint := 34, threats := ⟨3221225664, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 108343297, opp0 := 69139480768, next0 := 139058086146, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_637 : DagTree := DagTree.split p12_ent_635 138897993816 p12_ent_636

private noncomputable def p12_sub_638 : DagTree := DagTree.split p12_sub_634 138897993796 p12_sub_637

private noncomputable def p12_ent_639 : DagTree :=
  DagTree.entry 136052822 68839014409 138785329312 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p12_ent_640 : DagTree :=
  DagTree.entry 136053078 68839014537 138785329696 [(1, .toTable 1), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p12_sub_641 : DagTree := DagTree.split p12_ent_639 138921382134 p12_ent_640

private noncomputable def p12_ent_642 : DagTree :=
  DagTree.entry 136053142 68839014473 138785329696 [(1, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p12_ent_643 : DagTree :=
  DagTree.entry 136053146 68839014469 138785329696 [(1, .toTable 2), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404488602, opp0 := 68843208773, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404488602, opp0 := 68843208773, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140247450, opp0 := 69107449925, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140247450, opp0 := 69107449925, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p12_ent_644 : DagTree :=
  DagTree.entry 136053518 68839014593 138785330192 [(0, .toTable 1)]

private noncomputable def p12_sub_645 : DagTree := DagTree.split p12_ent_643 138921382842 p12_ent_644

private noncomputable def p12_sub_646 : DagTree := DagTree.split p12_ent_642 138921382838 p12_sub_645

private noncomputable def p12_sub_647 : DagTree := DagTree.split p12_sub_641 138921382774 p12_sub_646

private noncomputable def p12_sub_648 : DagTree := DagTree.split p12_sub_638 138897993985 p12_sub_647

noncomputable def p12_chunk_649 : DagTree := p12_sub_648

private noncomputable def p12_ent_650 : DagTree :=
  DagTree.entry 136054102 68839015049 138785331232 [(3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p12_ent_651 : DagTree :=
  DagTree.entry 136054166 68839014985 138785331232 [(3, .toTable 2), (4, .toTable 2), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p12_sub_652 : DagTree := DagTree.split p12_ent_650 138921385334 p12_ent_651

private noncomputable def p12_ent_653 : DagTree :=
  DagTree.entry 136054542 68839014609 138785331232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404489998, opp0 := 68843208913, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404489998, opp0 := 68843208913, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248846, opp0 := 69107450065, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248846, opp0 := 69107450065, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p12_ent_654 : DagTree :=
  DagTree.entry 136054554 68839014597 138785331232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404490010, opp0 := 68843208901, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404490010, opp0 := 68843208901, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p12_sub_655 : DagTree := DagTree.split p12_ent_653 138921385774 p12_ent_654

private noncomputable def p12_sub_656 : DagTree := DagTree.split p12_sub_652 138921385398 p12_sub_655

private noncomputable def p12_ent_657 : DagTree :=
  DagTree.entry 136054602 68839014549 138785331232 [(3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404490058, opp0 := 68843208853, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404490058, opp0 := 68843208853, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248906, opp0 := 69107450005, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248906, opp0 := 69107450005, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p12_ent_658 : DagTree :=
  DagTree.entry 136057242 68839014981 138785334304 [(2, .toTable 3)]

private noncomputable def p12_sub_659 : DagTree := DagTree.split p12_ent_657 138921385834 p12_ent_658

private noncomputable def p12_ent_660 : DagTree :=
  DagTree.entry 136101915 68839026756 138785390752 [(1, .toTable 1), (2, .toTable 3), (3, .toTable 1), (4, .toTable 3), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p12_ent_661 : DagTree :=
  DagTree.entry 136102171 68839026884 138785391136 []

private noncomputable def p12_ent_662 : DagTree :=
  DagTree.entry 136053654 68843208777 138789524512 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404489110, opp0 := 68843209801, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 404489110, opp0 := 68843209801, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_663 : DagTree := DagTree.split p12_ent_661 138921493307 p12_ent_662

private noncomputable def p12_sub_664 : DagTree := DagTree.split p12_ent_660 138921492667 p12_sub_663

private noncomputable def p12_sub_665 : DagTree := DagTree.split p12_sub_659 138921391546 p12_sub_664

private noncomputable def p12_sub_666 : DagTree := DagTree.split p12_sub_656 138921385786 p12_sub_665

noncomputable def p12_chunk_667 : DagTree := p12_sub_666

noncomputable def p12_node_668 : DagTree := DagTree.split p12_chunk_649 138921383710 p12_chunk_667

noncomputable def p12_node_669 : DagTree := DagTree.split p12_node_631 138893817350 p12_node_668

private noncomputable def p12_ent_670 : DagTree :=
  DagTree.entry 136058262 68843209289 138789529632 []

private noncomputable def p12_ent_671 : DagTree :=
  DagTree.entry 136102043 68843221060 138789585184 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404537499, opp0 := 68843286596, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404537499, opp0 := 68843286596, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136167579, opp0 := 69111656516, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136167579, opp0 := 69111656516, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p12_sub_672 : DagTree := DagTree.split p12_ent_670 138925587894 p12_ent_671

private noncomputable def p12_ent_673 : DagTree :=
  DagTree.entry 136102102 68843221001 138789585184 []

private noncomputable def p12_ent_674 : DagTree :=
  DagTree.entry 136134747 68843253764 138789650592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404570203, opp0 := 68843253892, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404570203, opp0 := 68843253892, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136134875, opp0 := 69111689220, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136134875, opp0 := 69111689220, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 69916995588, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283618395, opp0 := 69916995588, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_675 : DagTree := DagTree.split p12_ent_673 138925687286 p12_ent_674

private noncomputable def p12_sub_676 : DagTree := DagTree.split p12_sub_672 138925687227 p12_sub_675

private noncomputable def p12_ent_677 : DagTree :=
  DagTree.entry 136167514 68843220997 138789650592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404602970, opp0 := 68843221125, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404602970, opp0 := 68843221125, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 136167642, opp0 := 69111656453, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 136167642, opp0 := 69111656453, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 69916962821, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2283651162, opp0 := 69916962821, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_678 : DagTree :=
  DagTree.entry 140247299 68839014592 138789523972 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p12_sub_679 : DagTree := DagTree.split p12_ent_677 138925818106 p12_ent_678

private noncomputable def p12_ent_680 : DagTree :=
  DagTree.entry 140247307 68839014596 138789523984 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408682763, opp0 := 68839014612, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408682763, opp0 := 68839014612, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 2), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140247323, opp0 := 69107450052, next0 := 139057959456, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140247323, opp0 := 69107450052, next0 := 139057959456, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p12_ent_681 : DagTree :=
  DagTree.entry 140247303 68839015104 138789524488 [(0, .toTable 4)]

private noncomputable def p12_ent_682 : DagTree :=
  DagTree.entry 140247834 68839014597 138789524512 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408683290, opp0 := 68839015621, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408683290, opp0 := 68839015621, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248858, opp0 := 69107450053, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p12_sub_683 : DagTree := DagTree.split p12_ent_681 138929771791 p12_ent_682

private noncomputable def p12_sub_684 : DagTree := DagTree.split p12_ent_680 138929771291 p12_sub_683

private noncomputable def p12_sub_685 : DagTree := DagTree.split p12_sub_679 138929771271 p12_sub_684

private noncomputable def p12_sub_686 : DagTree := DagTree.split p12_sub_676 138925785339 p12_sub_685

noncomputable def p12_chunk_687 : DagTree := p12_sub_686

private noncomputable def p12_ent_688 : DagTree :=
  DagTree.entry 140247811 68839018688 138789528580 [(0, .toTable 0), (1, .toTable 4), (2, .toTable 0), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 0)]

private noncomputable def p12_ent_689 : DagTree :=
  DagTree.entry 140247819 68839018692 138789528592 [(2, .toTable 2)]

private noncomputable def p12_sub_690 : DagTree := DagTree.split p12_ent_688 138929776391 p12_ent_689

private noncomputable def p12_ent_691 : DagTree :=
  DagTree.entry 140251403 68839015108 138789528592 [(2, .toTable 4)]

private noncomputable def p12_ent_692 : DagTree :=
  DagTree.entry 140247815 68839026880 138789536776 []

private noncomputable def p12_sub_693 : DagTree := DagTree.split p12_ent_691 138929779995 p12_ent_692

private noncomputable def p12_sub_694 : DagTree := DagTree.split p12_sub_690 138929776411 p12_sub_693

private noncomputable def p12_ent_695 : DagTree :=
  DagTree.entry 140251546 68839023173 138789536800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408687002, opp0 := 68839024197, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408687002, opp0 := 68839024197, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140252570, opp0 := 69107458629, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140252570, opp0 := 69107458629, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p12_ent_696 : DagTree :=
  DagTree.entry 140264203 68839026884 138789553168 []

private noncomputable def p12_sub_697 : DagTree := DagTree.split p12_ent_695 138929788346 p12_ent_696

private noncomputable def p12_ent_698 : DagTree :=
  DagTree.entry 140296219 68839092292 138789650592 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140296347, opp0 := 69107527748, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140296347, opp0 := 69107527748, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 69912834116, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 69912834116, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_699 : DagTree :=
  DagTree.entry 140328987 68839059524 138789650592 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408764443, opp0 := 68839059652, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 408764443, opp0 := 68839059652, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140329115, opp0 := 69107494980, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140329115, opp0 := 69107494980, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287812635, opp0 := 69912801348, next0 := 142010876064, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2287812635, opp0 := 69912801348, next0 := 142010876064, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p12_ent_700 : DagTree :=
  DagTree.entry 168587586 68806541953 138785391620 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_701 : DagTree := DagTree.split p12_ent_699 138929979579 p12_ent_700

private noncomputable def p12_sub_702 : DagTree := DagTree.split p12_ent_698 138929946811 p12_sub_701

private noncomputable def p12_sub_703 : DagTree := DagTree.split p12_sub_697 138929817371 p12_sub_702

private noncomputable def p12_sub_704 : DagTree := DagTree.split p12_sub_694 138929784591 p12_sub_703

noncomputable def p12_chunk_705 : DagTree := p12_sub_704

noncomputable def p12_node_706 : DagTree := DagTree.split p12_chunk_687 138929772346 p12_chunk_705

private noncomputable def p12_ent_707 : DagTree :=
  DagTree.entry 168588545 68806542016 138785392642 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_708 : DagTree :=
  DagTree.entry 168588608 68806541953 138785392642 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_709 : DagTree := DagTree.split p12_ent_707 138953981187 p12_ent_708

private noncomputable def p12_ent_710 : DagTree :=
  DagTree.entry 168649025 68806546048 138785457154 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (3, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_711 : DagTree :=
  DagTree.entry 169087040 68805984256 138785333377 []

private noncomputable def p12_sub_712 : DagTree := DagTree.split p12_ent_710 138954106179 p12_ent_711

private noncomputable def p12_sub_713 : DagTree := DagTree.split p12_sub_709 138953981250 p12_sub_712

private noncomputable def p12_ent_714 : DagTree :=
  DagTree.entry 171188354 68803891265 138785341700 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 0), (4, .toTable 1), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_715 : DagTree :=
  DagTree.entry 171188362 68803891269 138785341712 [(1, .toTable 0)]

private noncomputable def p12_sub_716 : DagTree := DagTree.split p12_ent_714 138956530054 p12_ent_715

private noncomputable def p12_ent_717 : DagTree :=
  DagTree.entry 171188358 68803891521 138785341960 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toTable 0), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_718 : DagTree :=
  DagTree.entry 171188374 68803891529 138785341984 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_719 : DagTree :=
  DagTree.entry 171188378 68803891525 138785341984 [(1, .toTable 2), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_sub_720 : DagTree := DagTree.split p12_ent_718 138956530358 p12_ent_719

private noncomputable def p12_sub_721 : DagTree := DagTree.split p12_ent_717 138956530318 p12_sub_720

private noncomputable def p12_sub_722 : DagTree := DagTree.split p12_sub_716 138956530074 p12_sub_721

private noncomputable def p12_sub_723 : DagTree := DagTree.split p12_sub_713 138954420417 p12_sub_722

noncomputable def p12_chunk_724 : DagTree := p12_sub_723

private noncomputable def p12_ent_725 : DagTree :=
  DagTree.entry 171188612 68803891267 138785341960 []

private noncomputable def p12_ent_726 : DagTree :=
  DagTree.entry 171188870 68803907905 138785358856 [(2, .toTable 3)]

private noncomputable def p12_sub_727 : DagTree := DagTree.split p12_ent_725 138956530572 p12_ent_726

private noncomputable def p12_ent_728 : DagTree :=
  DagTree.entry 171188886 68803907913 138785358880 [(2, .toTable 3)]

private noncomputable def p12_ent_729 : DagTree :=
  DagTree.entry 171188890 68803907909 138785358880 [(2, .toTable 3)]

private noncomputable def p12_sub_730 : DagTree := DagTree.split p12_ent_728 138956547766 p12_ent_729

private noncomputable def p12_sub_731 : DagTree := DagTree.split p12_sub_727 138956547726 p12_sub_730

private noncomputable def p12_ent_732 : DagTree :=
  DagTree.entry 171204742 68803892033 138785358856 [(4, .toTable 2)]

private noncomputable def p12_ent_733 : DagTree :=
  DagTree.entry 171204758 68803892041 138785358880 [(4, .toTable 2)]

private noncomputable def p12_sub_734 : DagTree := DagTree.split p12_ent_732 138956563598 p12_ent_733

private noncomputable def p12_ent_735 : DagTree :=
  DagTree.entry 171204762 68803892037 138785358880 [(4, .toTable 2)]

private noncomputable def p12_ent_736 : DagTree :=
  DagTree.entry 171205248 68803891521 138785358850 []

private noncomputable def p12_ent_737 : DagTree :=
  DagTree.entry 171205252 68803891523 138785358856 []

private noncomputable def p12_sub_738 : DagTree := DagTree.split p12_ent_736 138956564098 p12_ent_737

private noncomputable def p12_sub_739 : DagTree := DagTree.split p12_ent_735 138956563642 p12_sub_738

private noncomputable def p12_sub_740 : DagTree := DagTree.split p12_sub_734 138956563638 p12_sub_739

private noncomputable def p12_sub_741 : DagTree := DagTree.split p12_sub_731 138956547770 p12_sub_740

noncomputable def p12_chunk_742 : DagTree := p12_sub_741

noncomputable def p12_node_743 : DagTree := DagTree.split p12_chunk_724 138956530362 p12_chunk_742

noncomputable def p12_node_744 : DagTree := DagTree.split p12_node_706 138953979206 p12_node_743

noncomputable def p12_node_745 : DagTree := DagTree.split p12_node_669 138925578166 p12_node_744

private noncomputable def p12_ent_746 : DagTree :=
  DagTree.entry 168650049 68810740352 138789652482 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_747 : DagTree :=
  DagTree.entry 168654081 68810736320 138789652482 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_748 : DagTree := DagTree.split p12_ent_746 138958302531 p12_ent_747

private noncomputable def p12_ent_749 : DagTree :=
  DagTree.entry 171188358 68808085569 138789536008 [(0, .toTable 2), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (4, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_750 : DagTree :=
  DagTree.entry 171188366 68808085825 138789536272 [(0, .toTable 1)]

private noncomputable def p12_sub_751 : DagTree := DagTree.split p12_ent_749 138960724366 p12_ent_750

private noncomputable def p12_sub_752 : DagTree := DagTree.split p12_sub_748 138958306563 p12_sub_751

private noncomputable def p12_ent_753 : DagTree :=
  DagTree.entry 171188878 68808085841 138789536800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 439624334, opp0 := 68808086865, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 439624334, opp0 := 68808086865, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 171189902, opp0 := 69076521297, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 171189902, opp0 := 69076521297, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_ent_754 : DagTree :=
  DagTree.entry 171188886 68808085833 138789536800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 439624342, opp0 := 68808086857, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 439624342, opp0 := 68808086857, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 171189910, opp0 := 69076521289, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 171189910, opp0 := 69076521289, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_sub_755 : DagTree := DagTree.split p12_ent_753 138960725678 p12_ent_754

private noncomputable def p12_ent_756 : DagTree :=
  DagTree.entry 171188890 68808085829 138789536800 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 439624346, opp0 := 68808086853, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 439624346, opp0 := 68808086853, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 171189914, opp0 := 69076521285, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 171189914, opp0 := 69076521285, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_ent_757 : DagTree :=
  DagTree.entry 171204742 68808085577 138789552400 []

private noncomputable def p12_sub_758 : DagTree := DagTree.split p12_ent_756 138960725690 p12_ent_757

private noncomputable def p12_sub_759 : DagTree := DagTree.split p12_sub_755 138960725686 p12_sub_758

private noncomputable def p12_sub_760 : DagTree := DagTree.split p12_sub_752 138960724638 p12_sub_759

noncomputable def p12_chunk_761 : DagTree := p12_sub_760

private noncomputable def p12_ent_762 : DagTree :=
  DagTree.entry 171254427 68808136004 138789652512 [(4, .toTable 6), (5, .toTable 4), (6, .toTable 4)]

private noncomputable def p12_ent_763 : DagTree :=
  DagTree.entry 172777793 68806546048 138789585922 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 33))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (4, .toExpr 0 (C4Expr.staticThreat (.steady 33))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_764 : DagTree := DagTree.split p12_ent_762 138960906939 p12_ent_763

private noncomputable def p12_ent_765 : DagTree :=
  DagTree.entry 172778817 68806611584 138789652482 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_766 : DagTree :=
  DagTree.entry 172782849 68806607552 138789652482 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_767 : DagTree := DagTree.split p12_ent_765 138962431299 p12_ent_766

private noncomputable def p12_sub_768 : DagTree := DagTree.split p12_sub_764 138962363715 p12_sub_767

private noncomputable def p12_ent_769 : DagTree :=
  DagTree.entry 172843329 68806547072 138789652482 [(0, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (4, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_770 : DagTree :=
  DagTree.entry 172844352 68806546049 138789652482 [(4, .toExpr 0 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p12_sub_771 : DagTree := DagTree.split p12_ent_769 138962495811 p12_ent_770

private noncomputable def p12_ent_772 : DagTree :=
  DagTree.entry 175383174 68803940673 138789585928 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toTable 0)]

private noncomputable def p12_ent_773 : DagTree :=
  DagTree.entry 175383190 68803940681 138789585952 [(1, .toTable 6), (2, .toTable 6), (4, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toTable 2)]

private noncomputable def p12_ent_774 : DagTree :=
  DagTree.entry 175383194 68803940677 138789585952 [(1, .toTable 6), (2, .toTable 6), (4, .toTable 2), (5, .toExpr 6 (C4Expr.staticThreat (.steady 32))), (6, .toTable 2)]

private noncomputable def p12_sub_775 : DagTree := DagTree.split p12_ent_773 138964969142 p12_ent_774

private noncomputable def p12_sub_776 : DagTree := DagTree.split p12_ent_772 138964969102 p12_sub_775

private noncomputable def p12_sub_777 : DagTree := DagTree.split p12_sub_771 138962496834 p12_sub_776

private noncomputable def p12_sub_778 : DagTree := DagTree.split p12_sub_768 138962435331 p12_sub_777

noncomputable def p12_chunk_779 : DagTree := p12_sub_778

noncomputable def p12_node_780 : DagTree := DagTree.split p12_chunk_761 138960757142 p12_chunk_779

private noncomputable def p12_ent_781 : DagTree :=
  DagTree.entry 175383182 68803941697 138789586960 [(0, .toTable 6)]

private noncomputable def p12_ent_782 : DagTree :=
  DagTree.entry 175383182 68804006209 138789651472 [(0, .toTable 6)]

private noncomputable def p12_sub_783 : DagTree := DagTree.split p12_ent_781 138964970142 p12_ent_782

private noncomputable def p12_ent_784 : DagTree :=
  DagTree.entry 203183246 68771947345 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207377550, opp0 := 68772012881, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 207377550, opp0 := 68772012881, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 68776141649, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 68776141649, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 69040382801, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 69040382801, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248782, opp0 := 69845689169, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 795136, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 203248782, opp0 := 69845689169, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460319, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_785 : DagTree :=
  DagTree.entry 203183258 68771947333 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207377562, opp0 := 68772012869, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 207377562, opp0 := 68772012869, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 68776141637, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 68776141637, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 69040382789, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 69040382789, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248794, opp0 := 69845689157, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 795136, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 203248794, opp0 := 69845689157, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460319, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_786 : DagTree := DagTree.split p12_ent_784 138988575918 p12_ent_785

private noncomputable def p12_sub_787 : DagTree := DagTree.split p12_sub_783 138965034654 p12_sub_786

private noncomputable def p12_ent_788 : DagTree :=
  DagTree.entry 203183306 68771947285 138785392672 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 207377610, opp0 := 68772012821, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 207377610, opp0 := 68772012821, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 68776141589, next0 := 138789652512, footprint := 48, threats := ⟨3271557120, 2130432, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 68776141589, next0 := 138789652512, footprint := 79, threats := ⟨206159229123, 6125023, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 69040382741, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 794624, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 69040382741, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 7460831, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 203248842, opp0 := 69845689109, next0 := 139859200032, footprint := 24, threats := ⟨51118080, 795136, 0, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 203248842, opp0 := 69845689109, next0 := 139859200032, footprint := 103, threats := ⟨209379668163, 7460319, 798915, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_789 : DagTree :=
  DagTree.entry 218931333 68756197450 138785390864 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (4, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (5, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_790 : DagTree := DagTree.split p12_ent_788 138988575978 p12_ent_789

private noncomputable def p12_ent_791 : DagTree :=
  DagTree.entry 218947584 68756246592 138785456257 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 223141888, opp0 := 68756246593, next0 := 138789650562, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 223141888, opp0 := 68756246593, next0 := 138789650562, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 68760440896, next0 := 138789650562, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 68760440896, next0 := 138789650562, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 69024682048, next0 := 139053891714, footprint := 40, threats := ⟨3222011904, 589824, 262144, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 69024682048, next0 := 139053891714, footprint := 87, threats := ⟨206208774339, 7665631, 536771, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947585, opp0 := 69829988416, next0 := 139859198082, footprint := 24, threats := ⟨51118080, 2887744, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 218947585, opp0 := 69829988416, next0 := 139859198082, footprint := 103, threats := ⟨209379668163, 5367711, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_792 : DagTree :=
  DagTree.entry 218947648 68760440960 138789650689 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947904, opp0 := 68760440961, next0 := 138789650946, footprint := 48, threats := ⟨3271557120, 2162688, 0, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 218947904, opp0 := 68760440961, next0 := 138789650946, footprint := 79, threats := ⟨206159229123, 6092767, 798915, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947649, opp0 := 69028876416, next0 := 139058086146, footprint := 34, threats := ⟨3221225664, 66560, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 218947649, opp0 := 69028876416, next0 := 139058086146, footprint := 93, threats := ⟨206209560579, 8188895, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 218947649, opp0 := 69834182784, next0 := 139863392514, footprint := 18, threats := ⟨50331840, 2098176, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 218947649, opp0 := 69834182784, next0 := 139863392514, footprint := 109, threats := ⟨209380454403, 6157279, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_793 : DagTree :=
  DagTree.entry 236195848 68736778247 138783236176 [(4, .toTable 2)]

private noncomputable def p12_sub_794 : DagTree := DagTree.split p12_ent_792 139008598337 p12_ent_793

private noncomputable def p12_sub_795 : DagTree := DagTree.split p12_ent_791 139004403841 p12_sub_794

private noncomputable def p12_sub_796 : DagTree := DagTree.split p12_sub_790 139004322197 p12_sub_795

private noncomputable def p12_sub_797 : DagTree := DagTree.split p12_sub_787 138988575930 p12_sub_796

noncomputable def p12_chunk_798 : DagTree := p12_sub_797

private noncomputable def p12_ent_799 : DagTree :=
  DagTree.entry 235696448 68739498625 138785457154 [(4, .toTable 0)]

private noncomputable def p12_ent_800 : DagTree :=
  DagTree.entry 236191872 68738875456 138785329409 [(4, .toTable 1)]

private noncomputable def p12_sub_801 : DagTree := DagTree.split p12_ent_799 139021153602 p12_ent_800

private noncomputable def p12_ent_802 : DagTree :=
  DagTree.entry 236195904 68738875521 138785333506 []

private noncomputable def p12_ent_803 : DagTree :=
  DagTree.entry 236195904 68738883585 138785341570 [(4, .toTable 2)]

private noncomputable def p12_sub_804 : DagTree := DagTree.split p12_ent_802 139021529410 p12_ent_803

private noncomputable def p12_sub_805 : DagTree := DagTree.split p12_sub_801 139021521281 p12_sub_804

private noncomputable def p12_ent_806 : DagTree :=
  DagTree.entry 236212314 68738916741 138785391136 [(4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236277850, opp0 := 69007352197, next0 := 139053892128, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236277850, opp0 := 69007352197, next0 := 139053892128, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_807 : DagTree :=
  DagTree.entry 238293504 68736779712 138785335297 [(4, .toTable 2)]

private noncomputable def p12_sub_808 : DagTree := DagTree.split p12_ent_806 139021603450 p12_ent_807

private noncomputable def p12_ent_809 : DagTree :=
  DagTree.entry 238293000 68736786439 138785341520 [(4, .toTable 2)]

private noncomputable def p12_ent_810 : DagTree :=
  DagTree.entry 238293124 68736786755 138785341960 [(4, .toTable 3)]

private noncomputable def p12_ent_811 : DagTree :=
  DagTree.entry 238293140 68736786763 138785341984 [(4, .toTable 3)]

private noncomputable def p12_sub_812 : DagTree := DagTree.split p12_ent_810 139023635084 p12_ent_811

private noncomputable def p12_sub_813 : DagTree := DagTree.split p12_ent_809 139023634520 p12_sub_812

private noncomputable def p12_sub_814 : DagTree := DagTree.split p12_sub_808 139023628801 p12_sub_813

private noncomputable def p12_sub_815 : DagTree := DagTree.split p12_sub_805 139021537474 p12_sub_814

noncomputable def p12_chunk_816 : DagTree := p12_sub_815

noncomputable def p12_node_817 : DagTree := DagTree.split p12_chunk_798 139019432024 p12_chunk_816

noncomputable def p12_node_818 : DagTree := DagTree.split p12_node_780 138964969146 p12_node_817

private noncomputable def p12_ent_819 : DagTree :=
  DagTree.entry 238293144 68736786759 138785341984 [(4, .toTable 5)]

private noncomputable def p12_ent_820 : DagTree :=
  DagTree.entry 235696448 68743627393 138789585922 [(4, .toTable 0)]

private noncomputable def p12_sub_821 : DagTree := DagTree.split p12_ent_819 139023635128 p12_ent_820

private noncomputable def p12_ent_822 : DagTree :=
  DagTree.entry 235696450 68743692929 138789651460 [(4, .toExpr 1 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p12_ent_823 : DagTree :=
  DagTree.entry 236193408 68743070016 138789525505 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309935232, opp0 := 69011505472, next0 := 140131702785, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1309935232, opp0 := 69011505472, next0 := 140131702785, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_824 : DagTree := DagTree.split p12_ent_822 139025347910 p12_ent_823

private noncomputable def p12_sub_825 : DagTree := DagTree.split p12_sub_821 139025282370 p12_sub_824

private noncomputable def p12_ent_826 : DagTree :=
  DagTree.entry 236195904 68743069697 138789527682 []

private noncomputable def p12_ent_827 : DagTree :=
  DagTree.entry 238293504 68740972992 138789528577 [(4, .toTable 2)]

private noncomputable def p12_sub_828 : DagTree := DagTree.split p12_ent_826 139025723586 p12_ent_827

private noncomputable def p12_ent_829 : DagTree :=
  DagTree.entry 238293644 68740981075 138789536800 [(4, .toTable 1)]

private noncomputable def p12_ent_830 : DagTree :=
  DagTree.entry 238293644 68740982083 138789537808 [(4, .toTable 0)]

private noncomputable def p12_ent_831 : DagTree :=
  DagTree.entry 238301696 68740972993 138789536770 [(4, .toExpr 0 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_832 : DagTree := DagTree.split p12_ent_830 139027831452 p12_ent_831

private noncomputable def p12_sub_833 : DagTree := DagTree.split p12_ent_829 139027830444 p12_sub_832

private noncomputable def p12_sub_834 : DagTree := DagTree.split p12_sub_828 139027822081 p12_sub_833

private noncomputable def p12_sub_835 : DagTree := DagTree.split p12_sub_825 139025718913 p12_sub_834

noncomputable def p12_chunk_836 : DagTree := p12_sub_835

private noncomputable def p12_ent_837 : DagTree :=
  DagTree.entry 34885850 69206548485 139051696416 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983002, opp0 := 69206548741, next0 := 139053793824, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36983002, opp0 := 69206548741, next0 := 139053793824, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (3, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36983002, opp0 := 70280290309, next0 := 140127535392, footprint := 10, threats := ⟨786624, 2392576, 64, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 36983002, opp0 := 70280290309, next0 := 140127535392, footprint := 117, threats := ⟨209429999619, 5862879, 798851, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_838 : DagTree :=
  DagTree.entry 34886082 69206548481 139051696644 []

private noncomputable def p12_sub_839 : DagTree := DagTree.split p12_ent_837 139086582266 p12_ent_838

private noncomputable def p12_ent_840 : DagTree :=
  DagTree.entry 34886106 69206581253 139051729440 [(1, .toTable 3)]

private noncomputable def p12_ent_841 : DagTree :=
  DagTree.entry 34886106 69208645637 139053793824 [(1, .toTable 2)]

private noncomputable def p12_sub_842 : DagTree := DagTree.split p12_ent_840 139086615546 p12_ent_841

private noncomputable def p12_sub_843 : DagTree := DagTree.split p12_sub_839 139086582726 p12_sub_842

private noncomputable def p12_ent_844 : DagTree :=
  DagTree.entry 34918874 69208646149 139053827104 []

private noncomputable def p12_ent_845 : DagTree :=
  DagTree.entry 36983258 69206581765 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 37048794, opp0 := 69206582789, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2392576, 8192, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 37048794, opp0 := 69206582789, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5862879, 790723, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984282, opp0 := 69206647301, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2458112, 8192, 6356992⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 36984282, opp0 := 69206647301, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5797343, 790723, 34328⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984282, opp0 := 69210776069, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 65536, 4096, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 36984282, opp0 := 69210776069, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 36984282, opp0 := 70280323589, next0 := 140127569952, footprint := 12, threats := ⟨798720, 2396672, 4096, 2163200⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 36984282, opp0 := 70280323589, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 5858783, 794819, 4228120⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_846 : DagTree := DagTree.split p12_ent_844 139088745978 p12_ent_845

private noncomputable def p12_ent_847 : DagTree :=
  DagTree.entry 36986909 69206577154 139053826144 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41181213, opp0 := 69206642690, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_848 : DagTree :=
  DagTree.entry 36987203 69206577280 139053826564 []

private noncomputable def p12_ent_849 : DagTree :=
  DagTree.entry 36972189 69210739010 139057973280 []

private noncomputable def p12_sub_850 : DagTree := DagTree.split p12_ent_848 139090813767 p12_ent_849

private noncomputable def p12_sub_851 : DagTree := DagTree.split p12_ent_847 139090813053 p12_sub_850

private noncomputable def p12_sub_852 : DagTree := DagTree.split p12_sub_846 139090810362 p12_sub_851

private noncomputable def p12_sub_853 : DagTree := DagTree.split p12_sub_843 139088679930 p12_sub_852

noncomputable def p12_chunk_854 : DagTree := p12_sub_853

noncomputable def p12_node_855 : DagTree := DagTree.split p12_chunk_836 139027838466 p12_chunk_854

private noncomputable def p12_ent_856 : DagTree :=
  DagTree.entry 36986967 69210771464 139058020512 []

private noncomputable def p12_ent_857 : DagTree :=
  DagTree.entry 36986971 69210771460 139058020512 []

private noncomputable def p12_sub_858 : DagTree := DagTree.split p12_ent_856 139095007479 p12_ent_857

private noncomputable def p12_ent_859 : DagTree :=
  DagTree.entry 36986973 69210771458 139058020512 []

private noncomputable def p12_ent_860 : DagTree :=
  DagTree.entry 37019651 69210738688 139058020420 []

private noncomputable def p12_sub_861 : DagTree := DagTree.split p12_ent_859 139095007485 p12_ent_860

private noncomputable def p12_sub_862 : DagTree := DagTree.split p12_sub_858 139095007483 p12_sub_861

private noncomputable def p12_ent_863 : DagTree :=
  DagTree.entry 37019659 69210738692 139058020432 []

private noncomputable def p12_ent_864 : DagTree :=
  DagTree.entry 37019661 69210738690 139058020432 []

private noncomputable def p12_sub_865 : DagTree := DagTree.split p12_ent_863 139095040091 p12_ent_864

private noncomputable def p12_ent_866 : DagTree :=
  DagTree.entry 68944023 69174558792 139053764896 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944279, opp0 := 70248300616, next0 := 140127506976, footprint := 12, threats := ⟨798720, 832072, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944279, opp0 := 70248300616, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7423383, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_867 : DagTree :=
  DagTree.entry 68944027 69174558788 139053764896 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944283, opp0 := 70248300612, next0 := 140127506976, footprint := 12, threats := ⟨798720, 832064, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944283, opp0 := 70248300612, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7423391, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_868 : DagTree :=
  DagTree.entry 68944078 69174558737 139053764896 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944334, opp0 := 70248300561, next0 := 140127506976, footprint := 12, threats := ⟨798720, 832000, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944334, opp0 := 70248300561, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7423455, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_869 : DagTree := DagTree.split p12_ent_867 139122708923 p12_ent_868

private noncomputable def p12_sub_870 : DagTree := DagTree.split p12_ent_866 139122708919 p12_sub_869

private noncomputable def p12_sub_871 : DagTree := DagTree.split p12_sub_865 139095040093 p12_sub_870

private noncomputable def p12_sub_872 : DagTree := DagTree.split p12_sub_862 139095040071 p12_sub_871

noncomputable def p12_chunk_873 : DagTree := p12_sub_872

private noncomputable def p12_ent_874 : DagTree :=
  DagTree.entry 68944086 69174558729 139053764896 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944342, opp0 := 70248300553, next0 := 140127506976, footprint := 12, threats := ⟨798720, 832008, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944342, opp0 := 70248300553, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7423447, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_875 : DagTree :=
  DagTree.entry 68944090 69174558725 139053764896 [(1, .toTable 2), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944346, opp0 := 70248300549, next0 := 140127506976, footprint := 12, threats := ⟨798720, 832000, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68944346, opp0 := 70248300549, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7423455, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_876 : DagTree := DagTree.split p12_ent_874 139122708982 p12_ent_875

private noncomputable def p12_ent_877 : DagTree :=
  DagTree.entry 68948119 69174559048 139053769248 [(2, .toTable 2)]

private noncomputable def p12_ent_878 : DagTree :=
  DagTree.entry 68948123 69174559044 139053769248 [(2, .toTable 2)]

private noncomputable def p12_sub_879 : DagTree := DagTree.split p12_ent_877 139122717367 p12_ent_878

private noncomputable def p12_sub_880 : DagTree := DagTree.split p12_sub_876 139122708986 p12_sub_879

private noncomputable def p12_ent_881 : DagTree :=
  DagTree.entry 68948174 69174558993 139053769248 [(2, .toTable 2)]

private noncomputable def p12_ent_882 : DagTree :=
  DagTree.entry 68948182 69174558985 139053769248 [(2, .toTable 2)]

private noncomputable def p12_sub_883 : DagTree := DagTree.split p12_ent_881 139122717422 p12_ent_882

private noncomputable def p12_ent_884 : DagTree :=
  DagTree.entry 68948186 69174558981 139053769248 [(2, .toTable 2)]

private noncomputable def p12_ent_885 : DagTree :=
  DagTree.entry 68964503 69174567240 139053793824 [(1, .toTable 2)]

private noncomputable def p12_ent_886 : DagTree :=
  DagTree.entry 68964507 69174567236 139053793824 [(1, .toTable 2)]

private noncomputable def p12_sub_887 : DagTree := DagTree.split p12_ent_885 139122758327 p12_ent_886

private noncomputable def p12_sub_888 : DagTree := DagTree.split p12_ent_884 139122717434 p12_sub_887

private noncomputable def p12_sub_889 : DagTree := DagTree.split p12_sub_883 139122717430 p12_sub_888

private noncomputable def p12_sub_890 : DagTree := DagTree.split p12_sub_880 139122717371 p12_sub_889

noncomputable def p12_chunk_891 : DagTree := p12_sub_890

noncomputable def p12_node_892 : DagTree := DagTree.split p12_chunk_873 139122708974 p12_chunk_891

noncomputable def p12_node_893 : DagTree := DagTree.split p12_node_855 139094945469 p12_node_892

noncomputable def p12_node_894 : DagTree := DagTree.split p12_node_818 139023635124 p12_node_893

noncomputable def p12_node_895 : DagTree := DagTree.split p12_node_745 138956564108 p12_node_894

private noncomputable def p12_ent_896 : DagTree :=
  DagTree.entry 68964558 69174567185 139053793824 [(1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 69178761489, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68965070, opp0 := 70248309009, next0 := 140127536160, footprint := 10, threats := ⟨786624, 795264, 64, 33792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 68965070, opp0 := 70248309009, next0 := 140127536160, footprint := 117, threats := ⟨209429999619, 7460191, 798851, 6357528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_897 : DagTree :=
  DagTree.entry 68964566 69174567177 139053793824 [(1, .toTable 2)]

private noncomputable def p12_sub_898 : DagTree := DagTree.split p12_ent_896 139122758382 p12_ent_897

private noncomputable def p12_ent_899 : DagTree :=
  DagTree.entry 68964570 69174567173 139053793824 [(1, .toTable 2)]

private noncomputable def p12_ent_900 : DagTree :=
  DagTree.entry 68965070 69174599953 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69030606, opp0 := 69174600977, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2924544, 270336, 4228096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69030606, opp0 := 69174600977, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5330911, 528579, 2163224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69174665489, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2990080, 270336, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69174665489, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5265375, 528579, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 69178794257, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68966094, opp0 := 70248341777, next0 := 140127569952, footprint := 12, threats := ⟨798720, 798720, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68966094, opp0 := 70248341777, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456735, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_901 : DagTree := DagTree.split p12_ent_899 139122758394 p12_ent_900

private noncomputable def p12_sub_902 : DagTree := DagTree.split p12_sub_898 139122758390 p12_sub_901

private noncomputable def p12_ent_903 : DagTree :=
  DagTree.entry 68997271 69174567752 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062807, opp0 := 69174568776, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062807, opp0 := 69174568776, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69174633288, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2957312, 270400, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69174633288, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5298143, 528515, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 69178762056, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998295, opp0 := 70248309576, next0 := 140127569952, footprint := 12, threats := ⟨798720, 799304, 64, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998295, opp0 := 70248309576, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456151, 798851, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_904 : DagTree :=
  DagTree.entry 68997275 69174567748 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062811, opp0 := 69174568772, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062811, opp0 := 69174568772, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69174633284, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2957312, 270400, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69174633284, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5298143, 528515, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 69178762052, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998299, opp0 := 70248309572, next0 := 140127569952, footprint := 12, threats := ⟨798720, 799300, 64, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998299, opp0 := 70248309572, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456155, 798851, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_905 : DagTree := DagTree.split p12_ent_903 139122824375 p12_ent_904

private noncomputable def p12_ent_906 : DagTree :=
  DagTree.entry 68997326 69174567697 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062862, opp0 := 69174568721, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062862, opp0 := 69174568721, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69174633233, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2957312, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69174633233, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5298143, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 69178762001, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998350, opp0 := 70248309521, next0 := 140127569952, footprint := 12, threats := ⟨798720, 799232, 0, 33296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998350, opp0 := 70248309521, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456223, 798915, 6358024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_907 : DagTree :=
  DagTree.entry 68997334 69174567689 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062870, opp0 := 69174568713, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062870, opp0 := 69174568713, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69174633225, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2957312, 270336, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69174633225, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5298143, 528579, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195976, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 69178761993, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059479, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998358, opp0 := 70248309513, next0 := 140127569952, footprint := 12, threats := ⟨798720, 799240, 0, 33288⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998358, opp0 := 70248309513, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456215, 798915, 6358032⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_908 : DagTree := DagTree.split p12_ent_906 139122824430 p12_ent_907

private noncomputable def p12_sub_909 : DagTree := DagTree.split p12_sub_905 139122824379 p12_sub_908

private noncomputable def p12_sub_910 : DagTree := DagTree.split p12_sub_902 139122792174 p12_sub_909

noncomputable def p12_chunk_911 : DagTree := p12_sub_910

private noncomputable def p12_ent_912 : DagTree :=
  DagTree.entry 68997338 69174567685 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 69062874, opp0 := 69174568709, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2891776, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 69062874, opp0 := 69174568709, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5363679, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69174633221, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2957312, 270336, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69174633221, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5298143, 528579, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195968, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 69178761989, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059487, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68998362, opp0 := 70248309509, next0 := 140127569952, footprint := 12, threats := ⟨798720, 799236, 0, 33280⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 68998362, opp0 := 70248309509, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7456219, 798915, 6358040⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_913 : DagTree :=
  DagTree.entry 68944279 69178753096 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686103, opp0 := 69178753608, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686103, opp0 := 69178753608, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944791, opp0 := 70252494920, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68944791, opp0 := 70252494920, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_sub_914 : DagTree := DagTree.split p12_ent_912 139122824442 p12_ent_913

private noncomputable def p12_ent_915 : DagTree :=
  DagTree.entry 68944283 69178753092 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686107, opp0 := 69178753604, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686107, opp0 := 69178753604, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 68944795, opp0 := 70252494916, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 68944795, opp0 := 70252494916, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_ent_916 : DagTree :=
  DagTree.entry 68944334 69178753041 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686158, opp0 := 69178753553, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34320, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686158, opp0 := 69178753553, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221135, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_917 : DagTree := DagTree.split p12_ent_915 139126903739 p12_ent_916

private noncomputable def p12_sub_918 : DagTree := DagTree.split p12_sub_914 139126903735 p12_sub_917

private noncomputable def p12_ent_919 : DagTree :=
  DagTree.entry 68944342 69178753033 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686166, opp0 := 69178753545, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686166, opp0 := 69178753545, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_920 : DagTree :=
  DagTree.entry 68944346 69178753029 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1142686170, opp0 := 69178753541, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1142686170, opp0 := 69178753541, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_921 : DagTree := DagTree.split p12_ent_919 139126903798 p12_ent_920

private noncomputable def p12_ent_922 : DagTree :=
  DagTree.entry 101479234 69142151297 139053892612 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_923 : DagTree :=
  DagTree.entry 101974234 69141528581 139053764896 [(1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101974490, opp0 := 70215270405, next0 := 140127506976, footprint := 12, threats := ⟨798720, 299520, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101974490, opp0 := 70215270405, next0 := 140127506976, footprint := 115, threats := ⟨209429987523, 7955935, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_924 : DagTree :=
  DagTree.entry 101974407 69141529152 139053765640 [(0, .toTable 0)]

private noncomputable def p12_sub_925 : DagTree := DagTree.split p12_ent_923 139155739130 p12_ent_924

private noncomputable def p12_sub_926 : DagTree := DagTree.split p12_ent_922 139155371846 p12_sub_925

private noncomputable def p12_sub_927 : DagTree := DagTree.split p12_sub_921 139126903802 p12_sub_926

private noncomputable def p12_sub_928 : DagTree := DagTree.split p12_sub_918 139126903790 p12_sub_927

noncomputable def p12_chunk_929 : DagTree := p12_sub_928

noncomputable def p12_node_930 : DagTree := DagTree.split p12_chunk_911 139122824438 p12_chunk_929

private noncomputable def p12_ent_931 : DagTree :=
  DagTree.entry 101974423 69141529160 139053765664 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34376, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69141530184, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221079, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34312, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716247, opp0 := 69145723464, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221143, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975447, opp0 := 70215270984, next0 := 140127508512, footprint := 12, threats := ⟨798720, 299592, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101975447, opp0 := 70215270984, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7955863, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_932 : DagTree :=
  DagTree.entry 101974427 69141529156 139053765664 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69141530180, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716251, opp0 := 69145723460, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975451, opp0 := 70215270980, next0 := 140127508512, footprint := 12, threats := ⟨798720, 299584, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101975451, opp0 := 70215270980, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7955871, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_933 : DagTree := DagTree.split p12_ent_931 139155740087 p12_ent_932

private noncomputable def p12_ent_934 : DagTree :=
  DagTree.entry 101974429 69141529154 139053765664 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 12, threats := ⟨798720, 34368, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69141530178, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8221087, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34306, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716253, opp0 := 69145723458, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221149, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101975453, opp0 := 70215270978, next0 := 140127508512, footprint := 12, threats := ⟨798720, 299584, 64, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101975453, opp0 := 70215270978, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 7955871, 798851, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_935 : DagTree :=
  DagTree.entry 101974746 69141528837 139053765664 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (5, .toExpr 1 (C4Expr.staticThreat (.steady 32))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_936 : DagTree := DagTree.split p12_ent_934 139155740093 p12_ent_935

private noncomputable def p12_sub_937 : DagTree := DagTree.split p12_sub_933 139155740091 p12_sub_936

private noncomputable def p12_ent_938 : DagTree :=
  DagTree.entry 101979738 69141528965 139053770784 [(2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996122, opp0 := 69141537157, next0 := 139053795360, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996122, opp0 := 69141537157, next0 := 139053795360, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p12_ent_939 : DagTree :=
  DagTree.entry 101978562 69141536769 139053777412 []

private noncomputable def p12_sub_940 : DagTree := DagTree.split p12_ent_938 139155750522 p12_ent_939

private noncomputable def p12_ent_941 : DagTree :=
  DagTree.entry 101978570 69141536773 139053777424 []

private noncomputable def p12_ent_942 : DagTree :=
  DagTree.entry 101994694 69141537025 139053793800 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 69145731329, next0 := 139057988616, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995206, opp0 := 70215278849, next0 := 140127536136, footprint := 10, threats := ⟨786624, 262664, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 101995206, opp0 := 70215278849, next0 := 140127536136, footprint := 117, threats := ⟨209429999619, 7992791, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_943 : DagTree :=
  DagTree.entry 101994710 69141537033 139053793824 [(1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130440, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 69145731337, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125015, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995222, opp0 := 70215278857, next0 := 140127536160, footprint := 10, threats := ⟨786624, 262664, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 101995222, opp0 := 70215278857, next0 := 140127536160, footprint := 117, threats := ⟨209429999619, 7992791, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_944 : DagTree := DagTree.split p12_ent_942 139155788494 p12_ent_943

private noncomputable def p12_sub_945 : DagTree := DagTree.split p12_ent_941 139155755994 p12_sub_944

private noncomputable def p12_sub_946 : DagTree := DagTree.split p12_sub_940 139155755974 p12_sub_945

private noncomputable def p12_sub_947 : DagTree := DagTree.split p12_sub_937 139155740410 p12_sub_946

noncomputable def p12_chunk_948 : DagTree := p12_sub_947

private noncomputable def p12_ent_949 : DagTree :=
  DagTree.entry 101994714 69141537029 139053793824 [(1, .toTable 2), (2, .toTable 1), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2130432, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 69145731333, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 6125023, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101995226, opp0 := 70215278853, next0 := 140127536160, footprint := 10, threats := ⟨786624, 262656, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 101995226, opp0 := 70215278853, next0 := 140127536160, footprint := 117, threats := ⟨209429999619, 7992799, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_950 : DagTree :=
  DagTree.entry 101995206 69141569793 139053827080 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060742, opp0 := 69141570817, next0 := 139053893640, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 102060742, opp0 := 69141570817, next0 := 139053893640, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69141635329, next0 := 139053893640, footprint := 40, threats := ⟨3222011904, 2457600, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69141635329, next0 := 139053893640, footprint := 87, threats := ⟨206208774339, 5797855, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 69145764097, next0 := 139058022408, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996230, opp0 := 70215311617, next0 := 140127569928, footprint := 12, threats := ⟨798720, 266240, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101996230, opp0 := 70215311617, next0 := 140127569928, footprint := 115, threats := ⟨209429987523, 7989215, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_951 : DagTree := DagTree.split p12_ent_949 139155788538 p12_ent_950

private noncomputable def p12_ent_952 : DagTree :=
  DagTree.entry 101995222 69141569801 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060758, opp0 := 69141570825, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 102060758, opp0 := 69141570825, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69141635337, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2457600, 8192, 4194312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69141635337, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5797855, 790723, 2197008⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 69145764105, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996246, opp0 := 70215311625, next0 := 140127569952, footprint := 12, threats := ⟨798720, 266240, 0, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101996246, opp0 := 70215311625, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7989215, 798915, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_953 : DagTree :=
  DagTree.entry 101995226 69141569797 139053827104 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 102060762, opp0 := 69141570821, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2392064, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 102060762, opp0 := 69141570821, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5863391, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69141635333, next0 := 139053893664, footprint := 40, threats := ⟨3222011904, 2457600, 8192, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69141635333, next0 := 139053893664, footprint := 87, threats := ⟨206208774339, 5797855, 790723, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 36, threats := ⟨3221237760, 2195456, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 69145764101, next0 := 139058022432, footprint := 91, threats := ⟨206209548483, 6059999, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 101996250, opp0 := 70215311621, next0 := 140127569952, footprint := 12, threats := ⟨798720, 266244, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 101996250, opp0 := 70215311621, next0 := 140127569952, footprint := 115, threats := ⟨209429987523, 7989211, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_954 : DagTree := DagTree.split p12_ent_952 139155822326 p12_ent_953

private noncomputable def p12_sub_955 : DagTree := DagTree.split p12_sub_951 139155822286 p12_sub_954

private noncomputable def p12_ent_956 : DagTree :=
  DagTree.entry 102027462 69141537537 139053827080 []

private noncomputable def p12_ent_957 : DagTree :=
  DagTree.entry 102027478 69141537545 139053827104 []

private noncomputable def p12_sub_958 : DagTree := DagTree.split p12_ent_956 139155854542 p12_ent_957

private noncomputable def p12_ent_959 : DagTree :=
  DagTree.entry 102027482 69141537541 139053827104 []

private noncomputable def p12_ent_960 : DagTree :=
  DagTree.entry 104079373 69139451906 139053793360 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079437, opp0 := 69139451922, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396160, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079437, opp0 := 69139451922, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859295, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69139451970, next0 := 139053793440, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 34, threats := ⟨3221225664, 0, 2, 4194816⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 69143646210, next0 := 139057987680, footprint := 93, threats := ⟨206209560579, 8255455, 798913, 2196504⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079389, opp0 := 70213193730, next0 := 140127535200, footprint := 10, threats := ⟨786624, 299584, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 104079389, opp0 := 70213193730, next0 := 140127535200, footprint := 117, threats := ⟨209429999619, 7955871, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_961 : DagTree :=
  DagTree.entry 104099840 69139431616 139053793537 []

private noncomputable def p12_sub_962 : DagTree := DagTree.split p12_ent_960 139157872733 p12_ent_961

private noncomputable def p12_sub_963 : DagTree := DagTree.split p12_ent_959 139155854586 p12_sub_962

private noncomputable def p12_sub_964 : DagTree := DagTree.split p12_sub_958 139155854582 p12_sub_963

private noncomputable def p12_sub_965 : DagTree := DagTree.split p12_sub_955 139155822330 p12_sub_964

noncomputable def p12_chunk_966 : DagTree := p12_sub_965

noncomputable def p12_node_967 : DagTree := DagTree.split p12_chunk_948 139155788534 p12_chunk_966

noncomputable def p12_node_968 : DagTree := DagTree.split p12_node_930 139155740047 p12_node_967

private noncomputable def p12_ent_969 : DagTree :=
  DagTree.entry 104079389 69139484674 139053826144 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104144925, opp0 := 69139484738, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2396224, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104144925, opp0 := 69139484738, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5859231, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 40, threats := ⟨3222011904, 2461696, 128, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69139550210, next0 := 139053891744, footprint := 87, threats := ⟨206208774339, 5793759, 798787, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 36, threats := ⟨3221237760, 65538, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 69143678978, next0 := 139058020512, footprint := 91, threats := ⟨206209548483, 8189917, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 104079453, opp0 := 70213226498, next0 := 140127568032, footprint := 12, threats := ⟨798720, 299010, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 104079453, opp0 := 70213226498, next0 := 140127568032, footprint := 115, threats := ⟨209429987523, 7956445, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_970 : DagTree :=
  DagTree.entry 104112149 69139451914 139053826144 [(5, .toTable 2)]

private noncomputable def p12_sub_971 : DagTree := DagTree.split p12_ent_969 139157905533 p12_ent_970

private noncomputable def p12_ent_972 : DagTree :=
  DagTree.entry 104112277 69139451978 139053826336 [(5, .toTable 5)]

private noncomputable def p12_ent_973 : DagTree :=
  DagTree.entry 104124440 69139439623 139053826144 [(5, .toTable 5)]

private noncomputable def p12_sub_974 : DagTree := DagTree.split p12_ent_972 139157938613 p12_ent_973

private noncomputable def p12_sub_975 : DagTree := DagTree.split p12_sub_971 139157938293 p12_sub_974

private noncomputable def p12_ent_976 : DagTree :=
  DagTree.entry 101479234 69146280065 139058021380 [(1, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_977 : DagTree :=
  DagTree.entry 101974490 69145722885 139057959456 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175716314, opp0 := 69145723397, next0 := 140131701792, footprint := 6, threats := ⟨12480, 34304, 129, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1175716314, opp0 := 69145723397, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8221151, 798786, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_978 : DagTree := DagTree.split p12_ent_976 139159500614 p12_ent_977

private noncomputable def p12_ent_979 : DagTree :=
  DagTree.entry 101975770 69145723141 139057960992 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_ent_980 : DagTree :=
  DagTree.entry 136053654 69107449929 139053765664 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140247958, opp0 := 69107450953, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140247958, opp0 := 69107450953, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_981 : DagTree :=
  DagTree.entry 136058262 69107450441 139053770784 []

private noncomputable def p12_sub_982 : DagTree := DagTree.split p12_ent_980 139189819318 p12_ent_981

private noncomputable def p12_sub_983 : DagTree := DagTree.split p12_ent_979 139159936762 p12_sub_982

private noncomputable def p12_sub_984 : DagTree := DagTree.split p12_sub_978 139159933946 p12_sub_983

private noncomputable def p12_sub_985 : DagTree := DagTree.split p12_sub_975 139157950584 p12_sub_984

noncomputable def p12_chunk_986 : DagTree := p12_sub_985

private noncomputable def p12_ent_987 : DagTree :=
  DagTree.entry 140247126 69107449865 139057959072 [(1, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p12_ent_988 : DagTree :=
  DagTree.entry 140247382 69107449993 139057959456 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287731030, opp0 := 70181191817, next0 := 142279184928, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287731030, opp0 := 70181191817, next0 := 142279184928, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_989 : DagTree := DagTree.split p12_ent_987 139198206198 p12_ent_988

private noncomputable def p12_ent_990 : DagTree :=
  DagTree.entry 140247811 69107450048 139057959940 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 1), (5, .toTable 5), (6, .toMirror 6)]

private noncomputable def p12_ent_991 : DagTree :=
  DagTree.entry 140247819 69107450052 139057959952 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140248843, opp0 := 69107450068, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140248843, opp0 := 69107450068, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140247835, opp0 := 69107451076, next0 := 139057960992, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 140247835, opp0 := 69107451076, next0 := 139057960992, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p12_sub_992 : DagTree := DagTree.split p12_ent_990 139198207751 p12_ent_991

private noncomputable def p12_sub_993 : DagTree := DagTree.split p12_sub_989 139198206838 p12_sub_992

private noncomputable def p12_ent_994 : DagTree :=
  DagTree.entry 140248406 69107450505 139057960992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732054, opp0 := 70181192329, next0 := 142279186464, footprint := 36, threats := ⟨3221237760, 8, 129, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287732054, opp0 := 70181192329, next0 := 142279186464, footprint := 91, threats := ⟨206209548483, 8255447, 798786, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_995 : DagTree :=
  DagTree.entry 140248835 69107454144 139057965060 [(0, .toTable 0), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287732483, opp0 := 70181195968, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2287732483, opp0 := 70181195968, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p12_sub_996 : DagTree := DagTree.split p12_ent_994 139198209398 p12_ent_995

private noncomputable def p12_ent_997 : DagTree :=
  DagTree.entry 140248843 69107454148 139057965072 [(2, .toTable 2)]

private noncomputable def p12_ent_998 : DagTree :=
  DagTree.entry 140251907 69107451072 139057965060 [(0, .toTable 0), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287735555, opp0 := 70181192896, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2287735555, opp0 := 70181192896, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toMirror 6)]

private noncomputable def p12_ent_999 : DagTree :=
  DagTree.entry 140251915 69107451076 139057965072 [(2, .toTable 2)]

private noncomputable def p12_sub_1000 : DagTree := DagTree.split p12_ent_998 139198216967 p12_ent_999

private noncomputable def p12_sub_1001 : DagTree := DagTree.split p12_ent_997 139198213915 p12_sub_1000

private noncomputable def p12_sub_1002 : DagTree := DagTree.split p12_sub_996 139198213895 p12_sub_1001

private noncomputable def p12_sub_1003 : DagTree := DagTree.split p12_sub_993 139198207771 p12_sub_1002

noncomputable def p12_chunk_1004 : DagTree := p12_sub_1003

noncomputable def p12_node_1005 : DagTree := DagTree.split p12_chunk_986 139189829046 p12_chunk_1004

private noncomputable def p12_ent_1006 : DagTree :=
  DagTree.entry 140265219 69107462336 139057989636 []

private noncomputable def p12_ent_1007 : DagTree :=
  DagTree.entry 140265227 69107462340 139057989648 []

private noncomputable def p12_sub_1008 : DagTree := DagTree.split p12_ent_1006 139198254855 p12_ent_1007

private noncomputable def p12_ent_1009 : DagTree :=
  DagTree.entry 140268291 69107459264 139057989636 []

private noncomputable def p12_ent_1010 : DagTree :=
  DagTree.entry 140268299 69107459268 139057989648 []

private noncomputable def p12_sub_1011 : DagTree := DagTree.split p12_ent_1009 139198257927 p12_ent_1010

private noncomputable def p12_sub_1012 : DagTree := DagTree.split p12_sub_1008 139198254875 p12_sub_1011

private noncomputable def p12_ent_1013 : DagTree :=
  DagTree.entry 140296219 69107462212 139058020512 [(2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 140296347, opp0 := 69107527748, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 140296347, opp0 := 69107527748, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 70181204036, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 0, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2287779867, opp0 := 70181204036, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8255455, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_1014 : DagTree :=
  DagTree.entry 171188366 69072326977 139053777424 [(0, .toTable 3)]

private noncomputable def p12_sub_1015 : DagTree := DagTree.split p12_ent_1013 139198316731 p12_ent_1014

private noncomputable def p12_ent_1016 : DagTree :=
  DagTree.entry 171188610 69072326721 139053777412 [(1, .toTable 2), (2, .toTable 1), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 171204994, opp0 := 69076521025, next0 := 139057988100, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 171204994, opp0 := 69076521025, next0 := 139057988100, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_1017 : DagTree :=
  DagTree.entry 171189122 69072343105 139053794308 []

private noncomputable def p12_ent_1018 : DagTree :=
  DagTree.entry 171204758 69072326985 139053793824 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_sub_1019 : DagTree := DagTree.split p12_ent_1017 139224983430 p12_ent_1018

private noncomputable def p12_sub_1020 : DagTree := DagTree.split p12_ent_1016 139224966022 p12_sub_1019

private noncomputable def p12_sub_1021 : DagTree := DagTree.split p12_sub_1015 139224965790 p12_sub_1020

private noncomputable def p12_sub_1022 : DagTree := DagTree.split p12_sub_1012 139198257947 p12_sub_1021

noncomputable def p12_chunk_1023 : DagTree := p12_sub_1022

private noncomputable def p12_ent_1024 : DagTree :=
  DagTree.entry 171204762 69072326981 139053793824 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_ent_1025 : DagTree :=
  DagTree.entry 171204994 69072327233 139053794308 []

private noncomputable def p12_sub_1026 : DagTree := DagTree.split p12_ent_1024 139224998586 p12_ent_1025

private noncomputable def p12_ent_1027 : DagTree :=
  DagTree.entry 171237510 69072327489 139053827080 []

private noncomputable def p12_ent_1028 : DagTree :=
  DagTree.entry 171237526 69072327497 139053827104 []

private noncomputable def p12_sub_1029 : DagTree := DagTree.split p12_ent_1027 139225064590 p12_ent_1028

private noncomputable def p12_sub_1030 : DagTree := DagTree.split p12_sub_1026 139224999302 p12_sub_1029

private noncomputable def p12_ent_1031 : DagTree :=
  DagTree.entry 171237530 69072327493 139053827104 []

private noncomputable def p12_ent_1032 : DagTree :=
  DagTree.entry 171188366 69076521025 139057971472 []

private noncomputable def p12_sub_1033 : DagTree := DagTree.split p12_ent_1031 139225064634 p12_ent_1032

private noncomputable def p12_ent_1034 : DagTree :=
  DagTree.entry 171237526 69076521289 139058020896 []

private noncomputable def p12_ent_1035 : DagTree :=
  DagTree.entry 171237530 69076521285 139058020896 []

private noncomputable def p12_ent_1036 : DagTree :=
  DagTree.entry 175382670 69072326993 139057971744 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 1), (6, .toTable 5)]

private noncomputable def p12_sub_1037 : DagTree := DagTree.split p12_ent_1035 139229258426 p12_ent_1036

private noncomputable def p12_sub_1038 : DagTree := DagTree.split p12_ent_1034 139229258422 p12_sub_1037

private noncomputable def p12_sub_1039 : DagTree := DagTree.split p12_sub_1033 139229159838 p12_sub_1038

private noncomputable def p12_sub_1040 : DagTree := DagTree.split p12_sub_1030 139225064630 p12_sub_1039

noncomputable def p12_chunk_1041 : DagTree := p12_sub_1040

noncomputable def p12_node_1042 : DagTree := DagTree.split p12_chunk_1023 139224998582 p12_chunk_1041

noncomputable def p12_node_1043 : DagTree := DagTree.split p12_node_1005 139198216987 p12_node_1042

noncomputable def p12_node_1044 : DagTree := DagTree.split p12_node_968 139157893377 p12_node_1043

private noncomputable def p12_ent_1045 : DagTree :=
  DagTree.entry 175383182 69072343377 139057988640 [(2, .toTable 6)]

private noncomputable def p12_ent_1046 : DagTree :=
  DagTree.entry 175399054 69072327505 139057988640 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352526, opp0 := 69072328529, next0 := 276496943136, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614352526, opp0 := 69072328529, next0 := 276496943136, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 6), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352526, opp0 := 70146069329, next0 := 277570683936, footprint := 66, threats := ⟨206158430400, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 6) ({ w := 7, h := 5, mine0 := 137614352526, opp0 := 70146069329, next0 := 277570683936, footprint := 61, threats := ⟨3272355843, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p12_sub_1047 : DagTree := DagTree.split p12_ent_1045 139233371822 p12_ent_1046

private noncomputable def p12_ent_1048 : DagTree :=
  DagTree.entry 175383182 69072376129 139058021392 [(0, .toTable 6)]

private noncomputable def p12_ent_1049 : DagTree :=
  DagTree.entry 175399062 69072359753 139058020896 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352534, opp0 := 69072425289, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614352534, opp0 := 69072425289, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352534, opp0 := 70146101577, next0 := 277570716192, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614352534, opp0 := 70146101577, next0 := 277570716192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_1050 : DagTree := DagTree.split p12_ent_1048 139233404574 p12_ent_1049

private noncomputable def p12_sub_1051 : DagTree := DagTree.split p12_sub_1047 139233387694 p12_sub_1050

private noncomputable def p12_ent_1052 : DagTree :=
  DagTree.entry 175399066 69072359749 139058020896 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 69072425285, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 69072425285, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 70146101573, next0 := 277570716192, footprint := 68, threats := ⟨206158442496, 0, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 6) ({ w := 7, h := 5, mine0 := 137614352538, opp0 := 70146101573, next0 := 277570716192, footprint := 59, threats := ⟨3272343747, 8255455, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_ent_1053 : DagTree :=
  DagTree.entry 175448726 69072376137 139058086944 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69072377161, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402198, opp0 := 69072377161, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_1054 : DagTree := DagTree.split p12_ent_1052 139233419962 p12_ent_1053

private noncomputable def p12_ent_1055 : DagTree :=
  DagTree.entry 175448730 69072376133 139058086944 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69072377157, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614402202, opp0 := 69072377157, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1056 : DagTree :=
  DagTree.entry 175464598 69072360265 139058086944 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614418070, opp0 := 69072361289, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614418070, opp0 := 69072361289, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_1057 : DagTree := DagTree.split p12_ent_1055 139233535674 p12_ent_1056

private noncomputable def p12_sub_1058 : DagTree := DagTree.split p12_sub_1054 139233535670 p12_sub_1057

private noncomputable def p12_sub_1059 : DagTree := DagTree.split p12_sub_1051 139233419958 p12_sub_1058

noncomputable def p12_chunk_1060 : DagTree := p12_sub_1059

private noncomputable def p12_ent_1061 : DagTree :=
  DagTree.entry 175464602 69072360261 139058086944 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137614418074, opp0 := 69072361285, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 0, 528384, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 5 6) ({ w := 7, h := 5, mine0 := 137614418074, opp0 := 69072361285, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 8255455, 270531, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1062 : DagTree :=
  DagTree.entry 236191872 69005213760 139051667713 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192128, opp0 := 69005213761, next0 := 139051667970, footprint := 36, threats := ⟨3221237760, 8, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236192128, opp0 := 69005213761, next0 := 139051667970, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 4))), (3, .toTable 1), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192128, opp0 := 70078955584, next0 := 140125409793, footprint := 5, threats := ⟨12291, 8, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 236192128, opp0 := 70078955584, next0 := 140125409793, footprint := 122, threats := ⟨209430773952, 8255447, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p12_sub_1063 : DagTree := DagTree.split p12_ent_1061 139233551546 p12_ent_1062

private noncomputable def p12_ent_1064 : DagTree :=
  DagTree.entry 236204040 69005213703 139051679824 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236220424, opp0 := 69005213767, next0 := 139051696272, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 236220424, opp0 := 69005213767, next0 := 139051696272, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1065 : DagTree :=
  DagTree.entry 235668225 69007835328 139053765634 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235672321, opp0 := 69007836352, next0 := 139053770754, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 235672321, opp0 := 69007836352, next0 := 139053770754, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 69012029632, next0 := 139057960962, footprint := 36, threats := ⟨3221237760, 65536, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 69012029632, next0 := 139057960962, footprint := 91, threats := ⟨206209548483, 8189919, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235669249, opp0 := 70081577152, next0 := 140127508482, footprint := 12, threats := ⟨798720, 266306, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 235669249, opp0 := 70081577152, next0 := 140127508482, footprint := 115, threats := ⟨209429987523, 7989149, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_sub_1066 : DagTree := DagTree.split p12_ent_1064 139287883864 p12_ent_1065

private noncomputable def p12_sub_1067 : DagTree := DagTree.split p12_sub_1063 139287859585 p12_sub_1066

private noncomputable def p12_ent_1068 : DagTree :=
  DagTree.entry 235671686 69007843393 139053777160 [(0, .toTable 6), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865990, opp0 := 69007843649, next0 := 139057971720, footprint := 36, threats := ⟨3221237760, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 239865990, opp0 := 69007843649, next0 := 139057971720, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 235671942, opp0 := 69012037697, next0 := 139057971720, footprint := 36, threats := ⟨3221237760, 65544, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 235671942, opp0 := 69012037697, next0 := 139057971720, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 239865990, opp0 := 70081585217, next0 := 140131713288, footprint := 6, threats := ⟨12480, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 2) ({ w := 7, h := 5, mine0 := 239865990, opp0 := 70081585217, next0 := 140131713288, footprint := 121, threats := ⟨209430773763, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_1069 : DagTree :=
  DagTree.entry 235696450 69007934081 139053892612 [(1, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_sub_1070 : DagTree := DagTree.split p12_ent_1068 139289448846 p12_ent_1069

private noncomputable def p12_ent_1071 : DagTree :=
  DagTree.entry 236191808 69007310848 139053764737 [(0, .toTable 0), (1, .toTable 2), (3, .toExpr 2 (C4Expr.staticThreat (.steady 70))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 38))), (6, .toTable 2)]

private noncomputable def p12_ent_1072 : DagTree :=
  DagTree.entry 236191810 69007310849 139053764740 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 69007310853, next0 := 139053768840, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 69007310853, next0 := 139053768840, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 69011505153, next0 := 139057963140, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 69011505153, next0 := 139057963140, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236195906, opp0 := 70081052673, next0 := 140127510660, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 236195906, opp0 := 70081052673, next0 := 140127510660, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 3)]

private noncomputable def p12_ent_1073 : DagTree :=
  DagTree.entry 236192128 69007310912 139053765121 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236196224, opp0 := 69007310913, next0 := 139053769218, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236196224, opp0 := 69007310913, next0 := 139053769218, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69007315008, next0 := 139053769218, footprint := 40, threats := ⟨3222011904, 266304, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69007315008, next0 := 139053769218, footprint := 87, threats := ⟨206208774339, 7989151, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69011505216, next0 := 139057959426, footprint := 36, threats := ⟨3221237760, 65544, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 69011505216, next0 := 139057959426, footprint := 91, threats := ⟨206209548483, 8189911, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236192129, opp0 := 70081052736, next0 := 140127506946, footprint := 12, threats := ⟨798720, 266312, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236192129, opp0 := 70081052736, next0 := 140127506946, footprint := 115, threats := ⟨209429987523, 7989143, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_sub_1074 : DagTree := DagTree.split p12_ent_1072 139289956550 p12_ent_1073

private noncomputable def p12_sub_1075 : DagTree := DagTree.split p12_ent_1071 139289956545 p12_sub_1074

private noncomputable def p12_sub_1076 : DagTree := DagTree.split p12_sub_1070 139289589062 p12_sub_1075

private noncomputable def p12_sub_1077 : DagTree := DagTree.split p12_sub_1067 139289433859 p12_sub_1076

noncomputable def p12_chunk_1078 : DagTree := p12_sub_1077

noncomputable def p12_node_1079 : DagTree := DagTree.split p12_chunk_1060 139233551542 p12_chunk_1078

private noncomputable def p12_ent_1080 : DagTree :=
  DagTree.entry 236195904 69007310976 139053768961 []

private noncomputable def p12_ent_1081 : DagTree :=
  DagTree.entry 236212288 69007319041 139053793410 [(0, .toTable 1), (2, .toTable 0), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212290, opp0 := 69011513345, next0 := 139057987716, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 236212290, opp0 := 69011513345, next0 := 139057987716, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212290, opp0 := 70081060865, next0 := 140127535236, footprint := 9, threats := ⟨786435, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 236212290, opp0 := 70081060865, next0 := 140127535236, footprint := 118, threats := ⟨209429999808, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p12_sub_1082 : DagTree := DagTree.split p12_ent_1080 139289964865 p12_ent_1081

private noncomputable def p12_ent_1083 : DagTree :=
  DagTree.entry 236212416 69007319043 139053793540 [(1, .toTable 2)]

private noncomputable def p12_ent_1084 : DagTree :=
  DagTree.entry 236212290 69007351809 139053826180 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236277826, opp0 := 69007351813, next0 := 139053891720, footprint := 40, threats := ⟨3222011904, 262144, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236277826, opp0 := 69007351813, next0 := 139053891720, footprint := 87, threats := ⟨206208774339, 7993311, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212294, opp0 := 69007417345, next0 := 139053891720, footprint := 40, threats := ⟨3222011904, 327680, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 236212294, opp0 := 69007417345, next0 := 139053891720, footprint := 87, threats := ⟨206208774339, 7927775, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212294, opp0 := 69011546113, next0 := 139058020488, footprint := 36, threats := ⟨3221237760, 65536, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 236212294, opp0 := 69011546113, next0 := 139058020488, footprint := 91, threats := ⟨206209548483, 8189919, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236212294, opp0 := 70081093633, next0 := 140127568008, footprint := 12, threats := ⟨798720, 266240, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236212294, opp0 := 70081093633, next0 := 140127568008, footprint := 115, threats := ⟨209429987523, 7989215, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_1085 : DagTree := DagTree.split p12_ent_1083 139290005956 p12_ent_1084

private noncomputable def p12_sub_1086 : DagTree := DagTree.split p12_sub_1082 139290005698 p12_sub_1085

private noncomputable def p12_ent_1087 : DagTree :=
  DagTree.entry 236245184 69007319299 139053826564 [(5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 236245188, opp0 := 70081061123, next0 := 140127568392, footprint := 12, threats := ⟨798720, 266248, 2, 520⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 236245188, opp0 := 70081061123, next0 := 140127568392, footprint := 115, threats := ⟨209429987523, 7989207, 798913, 6390800⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1088 : DagTree :=
  DagTree.entry 238297344 69005217984 139053777409 [(2, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_1089 : DagTree := DagTree.split p12_ent_1087 139290071748 p12_ent_1088

private noncomputable def p12_ent_1090 : DagTree :=
  DagTree.entry 238301696 69005215168 139053778945 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1312043520, opp0 := 69009409472, next0 := 140131715073, footprint := 5, threats := ⟨12291, 1042, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1312043520, opp0 := 69009409472, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8254413, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242496000, opp0 := 70078956992, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 242496000, opp0 := 70078956992, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_1091 : DagTree :=
  DagTree.entry 238309384 69005221895 139053793360 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (1, .toTable 1), (2, .toTable 2), (3, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (5, .toTable 0), (6, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p12_ent_1092 : DagTree :=
  DagTree.entry 238309504 69005221955 139053793540 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_1093 : DagTree := DagTree.split p12_ent_1091 139292102744 p12_ent_1092

private noncomputable def p12_sub_1094 : DagTree := DagTree.split p12_ent_1090 139292080641 p12_sub_1093

private noncomputable def p12_sub_1095 : DagTree := DagTree.split p12_sub_1089 139292074753 p12_sub_1094

private noncomputable def p12_sub_1096 : DagTree := DagTree.split p12_sub_1086 139290038470 p12_sub_1095

noncomputable def p12_chunk_1097 : DagTree := p12_sub_1096

private noncomputable def p12_ent_1098 : DagTree :=
  DagTree.entry 238309512 69005221959 139053793552 [(1, .toExpr 2 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_1099 : DagTree :=
  DagTree.entry 238309888 69005222336 139053794305 [(2, .toTable 2)]

private noncomputable def p12_sub_1100 : DagTree := DagTree.split p12_ent_1098 139292103064 p12_ent_1099

private noncomputable def p12_ent_1101 : DagTree :=
  DagTree.entry 238374912 69005254659 139053891652 [(0, .toTable 0), (1, .toTable 1), (3, .toMirror 5), (6, .toTable 0)]

private noncomputable def p12_ent_1102 : DagTree :=
  DagTree.entry 238374920 69005254663 139053891664 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569224, opp0 := 69005254679, next0 := 139058085984, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 242569224, opp0 := 69005254679, next0 := 139058085984, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (3, .toTable 5), (6, .toTable 0)]

private noncomputable def p12_sub_1103 : DagTree := DagTree.split p12_ent_1101 139292266564 p12_ent_1102

private noncomputable def p12_sub_1104 : DagTree := DagTree.split p12_sub_1100 139292104193 p12_sub_1103

private noncomputable def p12_ent_1105 : DagTree :=
  DagTree.entry 238375040 69005254723 139053891844 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569344, opp0 := 69005254979, next0 := 139058086404, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 242569344, opp0 := 69005254979, next0 := 139058086404, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1106 : DagTree :=
  DagTree.entry 238375048 69005254727 139053891856 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569352, opp0 := 69005254983, next0 := 139058086416, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 242569352, opp0 := 69005254983, next0 := 139058086416, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_1107 : DagTree := DagTree.split p12_ent_1105 139292266884 p12_ent_1106

private noncomputable def p12_ent_1108 : DagTree :=
  DagTree.entry 238375424 69005255104 139053892609 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242569728, opp0 := 69005256128, next0 := 139058087937, footprint := 33, threats := ⟨3221225475, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 242569728, opp0 := 69005256128, next0 := 139058087937, footprint := 94, threats := ⟨206209560768, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238376448, opp0 := 69009449408, next0 := 139058087937, footprint := 33, threats := ⟨3221225475, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 238376448, opp0 := 69009449408, next0 := 139058087937, footprint := 94, threats := ⟨206209560768, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_1109 : DagTree :=
  DagTree.entry 235696450 69012062849 139058021380 [(1, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 1 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 33)))]

private noncomputable def p12_ent_1110 : DagTree :=
  DagTree.entry 238293660 69009417539 139057973280 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p12_sub_1111 : DagTree := DagTree.split p12_ent_1109 139293717830 p12_ent_1110

private noncomputable def p12_sub_1112 : DagTree := DagTree.split p12_ent_1108 139292268033 p12_sub_1111

private noncomputable def p12_sub_1113 : DagTree := DagTree.split p12_sub_1107 139292266904 p12_sub_1112

private noncomputable def p12_sub_1114 : DagTree := DagTree.split p12_sub_1104 139292266584 p12_sub_1113

noncomputable def p12_chunk_1115 : DagTree := p12_sub_1114

noncomputable def p12_node_1116 : DagTree := DagTree.split p12_chunk_1097 139292103044 p12_chunk_1115

noncomputable def p12_node_1117 : DagTree := DagTree.split p12_node_1079 139289957249 p12_node_1116

private noncomputable def p12_ent_1118 : DagTree :=
  DagTree.entry 238294668 69009416531 139057973280 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p12_ent_1119 : DagTree :=
  DagTree.entry 238294676 69009416523 139057973280 [(5, .toTable 6), (6, .toTable 5)]

private noncomputable def p12_sub_1120 : DagTree := DagTree.split p12_ent_1118 139296267948 p12_ent_1119

private noncomputable def p12_ent_1121 : DagTree :=
  DagTree.entry 238301696 69009408448 139057972225 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1312043520, opp0 := 69009409472, next0 := 140131715073, footprint := 5, threats := ⟨12291, 1042, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1312043520, opp0 := 69009409472, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8254413, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 238302720, opp0 := 70083150272, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 238302720, opp0 := 70083150272, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p12_ent_1122 : DagTree :=
  DagTree.entry 242487428 69005222211 139057971720 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242503812, opp0 := 69005222723, next0 := 139057988616, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 242503812, opp0 := 69005222723, next0 := 139057988616, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487940, opp0 := 69005238595, next0 := 139057988616, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 242487940, opp0 := 69005238595, next0 := 139057988616, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487940, opp0 := 70078964035, next0 := 140131714056, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 242487940, opp0 := 70078964035, next0 := 140131714056, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_sub_1123 : DagTree := DagTree.split p12_ent_1121 139296273921 p12_ent_1122

private noncomputable def p12_sub_1124 : DagTree := DagTree.split p12_sub_1120 139296267956 p12_sub_1123

private noncomputable def p12_ent_1125 : DagTree :=
  DagTree.entry 242487444 69005222219 139057971744 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242503828, opp0 := 69005222731, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 242503828, opp0 := 69005222731, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487956, opp0 := 69005238603, next0 := 139057988640, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 242487956, opp0 := 69005238603, next0 := 139057988640, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 242487956, opp0 := 70078964043, next0 := 140131714080, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 242487956, opp0 := 70078964043, next0 := 140131714080, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p12_ent_1126 : DagTree :=
  DagTree.entry 337417499 68910342852 139058022432 [(2, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 2 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_sub_1127 : DagTree := DagTree.split p12_ent_1125 139300459188 p12_ent_1126

private noncomputable def p12_ent_1128 : DagTree :=
  DagTree.entry 370415232 68877287744 139057965057 [(0, .toTable 0), (2, .toTable 5), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p12_ent_1129 : DagTree :=
  DagTree.entry 370415234 68877287745 139057965060 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (2, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 370431618, opp0 := 68877295937, next0 := 139057989636, footprint := 33, threats := ⟨3221225475, 2129920, 2, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 370431618, opp0 := 68877295937, next0 := 139057989636, footprint := 94, threats := ⟨206209560768, 6125535, 798913, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 32)))]

private noncomputable def p12_ent_1130 : DagTree :=
  DagTree.entry 372511372 68875198787 139057972240 []

private noncomputable def p12_sub_1131 : DagTree := DagTree.split p12_ent_1129 139428380294 p12_ent_1130

private noncomputable def p12_sub_1132 : DagTree := DagTree.split p12_ent_1128 139428380289 p12_sub_1131

private noncomputable def p12_sub_1133 : DagTree := DagTree.split p12_sub_1127 139395439931 p12_sub_1132

private noncomputable def p12_sub_1134 : DagTree := DagTree.split p12_sub_1124 139300459148 p12_sub_1133

noncomputable def p12_chunk_1135 : DagTree := p12_sub_1134

private noncomputable def p12_ent_1136 : DagTree :=
  DagTree.entry 386670855 68861055176 139057988112 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (6, .toTable 2)]

private noncomputable def p12_ent_1137 : DagTree :=
  DagTree.entry 386671367 68861087944 139058021392 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (6, .toTable 2)]

private noncomputable def p12_sub_1138 : DagTree := DagTree.split p12_ent_1136 139444658967 p12_ent_1137

private noncomputable def p12_ent_1139 : DagTree :=
  DagTree.entry 386703623 68861055192 139058020896 [(1, .toTable 2), (2, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137825657095, opp0 := 68861120728, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137825657095, opp0 := 68861120728, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386769159, opp0 := 206300008664, next0 := 276497039904, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386769159, opp0 := 206300008664, next0 := 276497039904, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1140 : DagTree :=
  DagTree.entry 386703623 68861055688 139058021392 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 1), (6, .toTable 2)]

private noncomputable def p12_sub_1141 : DagTree := DagTree.split p12_ent_1139 139444724519 p12_ent_1140

private noncomputable def p12_sub_1142 : DagTree := DagTree.split p12_sub_1138 139444692759 p12_sub_1141

private noncomputable def p12_ent_1143 : DagTree :=
  DagTree.entry 386672391 68861153480 139058087952 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p12_ent_1144 : DagTree :=
  DagTree.entry 386704647 68861121224 139058087952 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137825658119, opp0 := 68861121240, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137825658119, opp0 := 68861121240, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386704663, opp0 := 206300074696, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386704663, opp0 := 206300074696, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_1145 : DagTree := DagTree.split p12_ent_1143 139444760343 p12_ent_1144

private noncomputable def p12_ent_1146 : DagTree :=
  DagTree.entry 386736903 68861087960 139058086944 [(1, .toTable 6), (6, .toTable 1)]

private noncomputable def p12_ent_1147 : DagTree :=
  DagTree.entry 386736903 68861088968 139058087952 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p12_ent_1148 : DagTree :=
  DagTree.entry 386769159 68861055704 139058086944 [(1, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137825722631, opp0 := 68861056728, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137825722631, opp0 := 68861056728, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386770183, opp0 := 206300009176, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386770183, opp0 := 206300009176, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_sub_1149 : DagTree := DagTree.split p12_ent_1147 139444824855 p12_ent_1148

private noncomputable def p12_sub_1150 : DagTree := DagTree.split p12_ent_1146 139444823847 p12_sub_1149

private noncomputable def p12_sub_1151 : DagTree := DagTree.split p12_sub_1145 139444792599 p12_sub_1150

private noncomputable def p12_sub_1152 : DagTree := DagTree.split p12_sub_1142 139444725015 p12_sub_1151

noncomputable def p12_chunk_1153 : DagTree := p12_sub_1152

noncomputable def p12_node_1154 : DagTree := DagTree.split p12_chunk_1135 139430483612 p12_chunk_1153

private noncomputable def p12_ent_1155 : DagTree :=
  DagTree.entry 386769159 68861056712 139058087952 [(0, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137825722631, opp0 := 68861056728, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137825722631, opp0 := 68861056728, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 386769175, opp0 := 206300010184, next0 := 276497041440, footprint := 96, threats := ⟨209379655680, 2097152, 0, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 386769175, opp0 := 206300010184, next0 := 276497041440, footprint := 31, threats := ⟨51130563, 6158303, 798915, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p12_ent_1156 : DagTree :=
  DagTree.entry 404488278 68843208713 139057959072 [(1, .toTable 1), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p12_sub_1157 : DagTree := DagTree.split p12_ent_1155 139444857111 p12_ent_1156

private noncomputable def p12_ent_1158 : DagTree :=
  DagTree.entry 404488534 68843208841 139057959456 [(1, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551972182, opp0 := 69916950665, next0 := 142279184928, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2551972182, opp0 := 69916950665, next0 := 142279184928, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_ent_1159 : DagTree :=
  DagTree.entry 404489558 68843209353 139057960992 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2551973206, opp0 := 69916951177, next0 := 142279186464, footprint := 36, threats := ⟨3221237760, 8, 1, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2551973206, opp0 := 69916951177, next0 := 142279186464, footprint := 91, threats := ⟨206209548483, 8255447, 798914, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_1160 : DagTree := DagTree.split p12_ent_1158 139462447990 p12_ent_1159

private noncomputable def p12_sub_1161 : DagTree := DagTree.split p12_sub_1157 139462447350 p12_sub_1160

private noncomputable def p12_ent_1162 : DagTree :=
  DagTree.entry 404537427 68843221004 139058020512 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404602963, opp0 := 68843221132, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404602963, opp0 := 68843221132, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 404537555, opp0 := 68843286540, next0 := 139058086176, footprint := 34, threats := ⟨3221225664, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 404537555, opp0 := 68843286540, next0 := 139058086176, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 69916962828, next0 := 142279245984, footprint := 36, threats := ⟨3221237760, 8, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 2552021075, opp0 := 69916962828, next0 := 142279245984, footprint := 91, threats := ⟨206209548483, 8255447, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_1163 : DagTree :=
  DagTree.entry 408682759 68839015112 139057959952 [(0, .toTable 2), (1, .toTable 2), (2, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p12_sub_1164 : DagTree := DagTree.split p12_ent_1162 139462557939 p12_ent_1163

private noncomputable def p12_ent_1165 : DagTree :=
  DagTree.entry 408682775 68839019208 139057964064 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556166423, opp0 := 69912761032, next0 := 142279189536, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2556166423, opp0 := 69912761032, next0 := 142279189536, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p12_ent_1166 : DagTree :=
  DagTree.entry 408683267 68839019712 139057965060 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408691459, opp0 := 68839019716, next0 := 139057973256, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408691459, opp0 := 68839019716, next0 := 139057973256, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408683271, opp0 := 68839027904, next0 := 139057973256, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408683271, opp0 := 68839027904, next0 := 139057973256, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556166915, opp0 := 69912761536, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2556166915, opp0 := 69912761536, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_1167 : DagTree :=
  DagTree.entry 408686855 68839015128 139057964064 [(1, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556170503, opp0 := 69912756952, next0 := 142279189536, footprint := 34, threats := ⟨3221225664, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2556170503, opp0 := 69912756952, next0 := 142279189536, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p12_sub_1168 : DagTree := DagTree.split p12_ent_1166 139466648327 p12_ent_1167

private noncomputable def p12_sub_1169 : DagTree := DagTree.split p12_ent_1165 139466646839 p12_sub_1168

private noncomputable def p12_sub_1170 : DagTree := DagTree.split p12_sub_1164 139466642711 p12_sub_1169

private noncomputable def p12_sub_1171 : DagTree := DagTree.split p12_sub_1161 139462450550 p12_sub_1170

noncomputable def p12_chunk_1172 : DagTree := p12_sub_1171

private noncomputable def p12_ent_1173 : DagTree :=
  DagTree.entry 408686855 68839016136 139057965072 [(0, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2556170503, opp0 := 69912757960, next0 := 142279190544, footprint := 33, threats := ⟨3221225475, 0, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 2556170503, opp0 := 69912757960, next0 := 142279190544, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p12_ent_1174 : DagTree :=
  DagTree.entry 408686859 68839023300 139057972240 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408687883, opp0 := 68839023316, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408687883, opp0 := 68839023316, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 408686875, opp0 := 68839024324, next0 := 139057973280, footprint := 36, threats := ⟨3221237760, 0, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 408686875, opp0 := 68839024324, next0 := 139057973280, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 6)]

private noncomputable def p12_sub_1175 : DagTree := DagTree.split p12_ent_1173 139466651927 p12_ent_1174

private noncomputable def p12_ent_1176 : DagTree :=
  DagTree.entry 408690967 68839020232 139057973280 []

private noncomputable def p12_ent_1177 : DagTree :=
  DagTree.entry 408695047 68839016152 139057973280 []

private noncomputable def p12_sub_1178 : DagTree := DagTree.split p12_ent_1176 139466664247 p12_ent_1177

private noncomputable def p12_sub_1179 : DagTree := DagTree.split p12_sub_1175 139466659099 p12_sub_1178

private noncomputable def p12_ent_1180 : DagTree :=
  DagTree.entry 790592 69794267136 139605319809 []

private noncomputable def p12_ent_1181 : DagTree :=
  DagTree.entry 798722 69794267137 139605327940 [(0, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (4, .toTable 2), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 18)))]

private noncomputable def p12_sub_1182 : DagTree := DagTree.split p12_ent_1180 139606110401 p12_ent_1181

private noncomputable def p12_ent_1183 : DagTree :=
  DagTree.entry 798732 69794267139 139605327952 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p12_ent_1184 : DagTree :=
  DagTree.entry 798748 69794267203 139605328032 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p12_ent_1185 : DagTree :=
  DagTree.entry 798796 69794267155 139605328032 [(4, .toTable 1)]

private noncomputable def p12_sub_1186 : DagTree := DagTree.split p12_ent_1184 139606126780 p12_ent_1185

private noncomputable def p12_sub_1187 : DagTree := DagTree.split p12_ent_1183 139606126684 p12_sub_1186

private noncomputable def p12_sub_1188 : DagTree := DagTree.split p12_sub_1182 139606126662 p12_sub_1187

private noncomputable def p12_sub_1189 : DagTree := DagTree.split p12_sub_1179 139466668327 p12_sub_1188

noncomputable def p12_chunk_1190 : DagTree := p12_sub_1189

noncomputable def p12_node_1191 : DagTree := DagTree.split p12_chunk_1172 139466650919 p12_chunk_1190

noncomputable def p12_node_1192 : DagTree := DagTree.split p12_node_1154 139444856103 p12_node_1191

noncomputable def p12_node_1193 : DagTree := DagTree.split p12_node_1117 139296266940 p12_node_1192

noncomputable def p12_node_1194 : DagTree := DagTree.split p12_node_1044 139233354414 p12_node_1193

noncomputable def p12_node_1195 : DagTree := DagTree.split p12_node_895 139122758331 p12_node_1194

noncomputable def p12_node_1196 : DagTree := DagTree.split p12_node_596 138891547382 p12_node_1195

noncomputable def part_12 : DagTree := p12_node_1196

end LeanC4PL.Exports.B7x5Draw1
