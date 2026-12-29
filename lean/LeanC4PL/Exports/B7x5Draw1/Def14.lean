import LeanC4PL.Soundness

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private noncomputable def p14_ent_0 : DagTree :=
  DagTree.entry 1110729239 68808086984 139729078304 [(2, .toTable 2)]

private noncomputable def p14_ent_1 : DagTree :=
  DagTree.entry 1110794775 68808119752 139729176608 [(4, .toTable 6), (5, .toTable 6), (6, .toTable 4)]

private noncomputable def p14_sub_2 : DagTree := DagTree.split p14_ent_0 140839807543 p14_ent_1

private noncomputable def p14_ent_3 : DagTree :=
  DagTree.entry 1127489544 68787113991 139724865616 [(0, .toTable 1), (1, .toTable 3), (3, .toTable 0), (4, .toTable 4), (5, .toTable 6), (6, .toTable 0)]

private noncomputable def p14_ent_4 : DagTree :=
  DagTree.entry 1127489608 68787114007 139724865696 [(4, .toTable 4)]

private noncomputable def p14_sub_5 : DagTree := DagTree.split p14_ent_3 140852355160 p14_ent_4

private noncomputable def p14_sub_6 : DagTree := DagTree.split p14_sub_2 140839971383 p14_sub_5

private noncomputable def p14_ent_7 : DagTree :=
  DagTree.entry 1127489560 68791308295 139729059936 [(1, .toTable 4), (4, .toTable 4), (5, .toTable 6), (6, .toTable 1)]

private noncomputable def p14_ent_8 : DagTree :=
  DagTree.entry 1131683848 68787114055 139729059984 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3279167496, opp0 := 68787114071, next0 := 141876543648, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3279167496, opp0 := 68787114071, next0 := 141876543648, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1131683864, opp0 := 70934597703, next0 := 141876543648, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1131683864, opp0 := 70934597703, next0 := 141876543648, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p14_sub_9 : DagTree := DagTree.split p14_ent_7 140856549496 p14_ent_8

private noncomputable def p14_ent_10 : DagTree :=
  DagTree.entry 1146380352 68772466688 139729109121 [(4, .toExpr 5 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_11 : DagTree :=
  DagTree.entry 1146880150 68771906377 139729048608 [(1, .toTable 6), (4, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5441847446, opp0 := 70919390025, next0 := 146171499552, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5441847446, opp0 := 70919390025, next0 := 146171499552, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p14_sub_12 : DagTree := DagTree.split p14_ent_10 140875489473 p14_ent_11

private noncomputable def p14_sub_13 : DagTree := DagTree.split p14_sub_9 140860743832 p14_sub_12

private noncomputable def p14_sub_14 : DagTree := DagTree.split p14_sub_6 140852355304 p14_sub_13

noncomputable def p14_chunk_15 : DagTree := p14_sub_14

private noncomputable def p14_ent_16 : DagTree :=
  DagTree.entry 1158979776 68755738880 139724980737 [(4, .toMirror 6)]

private noncomputable def p14_ent_17 : DagTree :=
  DagTree.entry 1158963264 68759883776 139729109121 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_sub_18 : DagTree := DagTree.split p14_ent_16 140883960513 p14_ent_17

private noncomputable def p14_ent_19 : DagTree :=
  DagTree.entry 1175728640 68738875840 139724866561 [(0, .toTable 2), (1, .toTable 2), (3, .toTable 1), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_ent_20 : DagTree :=
  DagTree.entry 1175745024 68738875841 139724882946 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738908609, next0 := 139729110018, footprint := 6, threats := ⟨12480, 522, 1, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738908609, next0 := 139729110018, footprint := 121, threats := ⟨209430773763, 8254933, 798914, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_21 : DagTree := DagTree.split p14_ent_19 140900595201 p14_ent_20

private noncomputable def p14_sub_22 : DagTree := DagTree.split p14_sub_18 140888072385 p14_sub_21

private noncomputable def p14_ent_23 : DagTree :=
  DagTree.entry 1175745024 68738876864 139724883969 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738909632, next0 := 139729111041, footprint := 5, threats := ⟨12291, 2, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1179939328, opp0 := 68738909632, next0 := 139729111041, footprint := 122, threats := ⟨209430773952, 8255453, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_24 : DagTree :=
  DagTree.entry 1177817600 68736786880 139724866561 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1182011904, opp0 := 68736787904, next0 := 139729061889, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1182011904, opp0 := 68736787904, next0 := 139729061889, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1177818624, opp0 := 68740981184, next0 := 139729061889, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1177818624, opp0 := 68740981184, next0 := 139729061889, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toTable 2), (6, .toTable 1)]

private noncomputable def p14_sub_25 : DagTree := DagTree.split p14_ent_23 140900628993 p14_ent_24

private noncomputable def p14_ent_26 : DagTree :=
  DagTree.entry 1175729664 68743070144 139729061889 [(0, .toTable 2), (4, .toTable 4), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p14_ent_27 : DagTree :=
  DagTree.entry 1175746048 68743070145 139729078274 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175746050, opp0 := 68743102913, next0 := 139729111044, footprint := 5, threats := ⟨12291, 2, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1175746050, opp0 := 68743102913, next0 := 139729111044, footprint := 122, threats := ⟨209430773952, 8255453, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_28 : DagTree :=
  DagTree.entry 1197228098 68721619101 139729109280 []

private noncomputable def p14_sub_29 : DagTree := DagTree.split p14_ent_27 140904824322 p14_ent_28

private noncomputable def p14_sub_30 : DagTree := DagTree.split p14_ent_26 140904791553 p14_sub_29

private noncomputable def p14_sub_31 : DagTree := DagTree.split p14_sub_25 140902684161 p14_sub_30

private noncomputable def p14_sub_32 : DagTree := DagTree.split p14_sub_22 140900627970 p14_sub_31

noncomputable def p14_chunk_33 : DagTree := p14_sub_32

noncomputable def p14_node_34 : DagTree := DagTree.split p14_chunk_15 140875928758 p14_chunk_33

private noncomputable def p14_ent_35 : DagTree :=
  DagTree.entry 1197228098 68721684621 139729174800 []

private noncomputable def p14_ent_36 : DagTree :=
  DagTree.entry 1110712405 68942303242 139863277728 [(1, .toTable 2), (4, .toTable 2), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_sub_37 : DagTree := DagTree.split p14_ent_35 140926402898 p14_ent_36

private noncomputable def p14_ent_38 : DagTree :=
  DagTree.entry 1110728727 68942303432 139863294240 []

private noncomputable def p14_ent_39 : DagTree :=
  DagTree.entry 1110728789 68942303370 139863294240 []

private noncomputable def p14_sub_40 : DagTree := DagTree.split p14_ent_38 140974022967 p14_ent_39

private noncomputable def p14_sub_41 : DagTree := DagTree.split p14_sub_37 140973990133 p14_sub_40

private noncomputable def p14_ent_42 : DagTree :=
  DagTree.entry 1131683864 68921331783 139863277728 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3279167512, opp0 := 69189767239, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3279167512, opp0 := 69189767239, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1400119320, opp0 := 71068815431, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1400119320, opp0 := 71068815431, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_43 : DagTree :=
  DagTree.entry 1175715843 68871008256 139856986180 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008260, next0 := 139857002568, footprint := 18, threats := ⟨50331840, 533128, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008260, next0 := 139857002568, footprint := 109, threats := ⟨209380454403, 7722327, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008320, next0 := 139857002628, footprint := 17, threats := ⟨50331651, 532610, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 68871008320, next0 := 139857002628, footprint := 110, threats := ⟨209380454592, 7722845, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.staticThreat (.steady 36))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 69139443712, next0 := 140125438020, footprint := 3, threats := ⟨195, 522, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1175732227, opp0 := 69139443712, next0 := 140125438020, footprint := 124, threats := ⟨209430786048, 8254933, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 8))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p14_sub_44 : DagTree := DagTree.split p14_ent_42 140994961592 p14_ent_43

private noncomputable def p14_ent_45 : DagTree :=
  DagTree.entry 1175740992 68873097600 139859100673 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_46 : DagTree :=
  DagTree.entry 1175745024 68873093568 139859100673 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_47 : DagTree :=
  DagTree.entry 1177818624 68871004608 139859085313 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (3, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1446254080, opp0 := 68875198912, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1446254080, opp0 := 68875198912, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1182012928, opp0 := 69139440064, next0 := 140131715073, footprint := 5, threats := ⟨12291, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1182012928, opp0 := 69139440064, next0 := 140131715073, footprint := 122, threats := ⟨209430773952, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_sub_48 : DagTree := DagTree.split p14_ent_46 141034845697 p14_ent_47

private noncomputable def p14_sub_49 : DagTree := DagTree.split p14_ent_45 141034841665 p14_sub_48

private noncomputable def p14_sub_50 : DagTree := DagTree.split p14_sub_44 141032702023 p14_sub_49

private noncomputable def p14_sub_51 : DagTree := DagTree.split p14_sub_41 140974023029 p14_sub_50

noncomputable def p14_chunk_52 : DagTree := p14_sub_51

private noncomputable def p14_ent_53 : DagTree :=
  DagTree.entry 1177890880 68871045251 139859198212 [(5, .toTable 3)]

private noncomputable def p14_ent_54 : DagTree :=
  DagTree.entry 1244946560 68808085569 139863294210 []

private noncomputable def p14_sub_55 : DagTree := DagTree.split p14_ent_53 141037089092 p14_ent_54

private noncomputable def p14_ent_56 : DagTree :=
  DagTree.entry 1261707288 68791308359 139863277728 [(4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3409190936, opp0 := 69059743815, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 65538, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 3409190936, opp0 := 69059743815, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8189917, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1530142744, opp0 := 70938792007, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1530142744, opp0 := 70938792007, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_57 : DagTree :=
  DagTree.entry 1276904598 68776100681 139863267360 [(4, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5571871894, opp0 := 70923584329, next0 := 146305718304, footprint := 20, threats := ⟨50343936, 33288, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5571871894, opp0 := 70923584329, next0 := 146305718304, footprint := 107, threats := ⟨209380442307, 8222167, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p14_sub_58 : DagTree := DagTree.split p14_ent_56 141124985016 p14_ent_57

private noncomputable def p14_sub_59 : DagTree := DagTree.split p14_sub_55 141108240770 p14_sub_58

private noncomputable def p14_ent_60 : DagTree :=
  DagTree.entry 1293180936 68753559623 139857002640 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3440664584, opp0 := 68753559639, next0 := 142004486304, footprint := 48, threats := ⟨3271557120, 2654208, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 3440664584, opp0 := 68753559639, next0 := 142004486304, footprint := 79, threats := ⟨206159229123, 5601247, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.staticThreat (.steady 8))), (3, .toExpr 5 (C4Expr.staticThreat (.steady 70))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 3440664584, opp0 := 69021995079, next0 := 142272921744, footprint := 33, threats := ⟨3221225475, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 3440664584, opp0 := 69021995079, next0 := 142272921744, footprint := 94, threats := ⟨206209560768, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_ent_61 : DagTree :=
  DagTree.entry 1110728789 69210738698 140131729568 []

private noncomputable def p14_sub_62 : DagTree := DagTree.split p14_ent_60 141150183576 p14_ent_61

private noncomputable def p14_ent_63 : DagTree :=
  DagTree.entry 1175729792 69145723200 140131715073 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276053636736, opp0 := 206584676672, next0 := 552448575489, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 276053636736, opp0 := 206584676672, next0 := 552448575489, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_64 : DagTree :=
  DagTree.entry 1244946818 69076553793 140131762692 []

private noncomputable def p14_ent_65 : DagTree :=
  DagTree.entry 1309409539 69007835840 140127507460 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 5), (3, .toTable 5), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p14_sub_66 : DagTree := DagTree.split p14_ent_64 141376709510 p14_ent_65

private noncomputable def p14_sub_67 : DagTree := DagTree.split p14_ent_63 141307444865 p14_sub_66

private noncomputable def p14_sub_68 : DagTree := DagTree.split p14_sub_62 141242458357 p14_sub_67

private noncomputable def p14_sub_69 : DagTree := DagTree.split p14_sub_59 141140171958 p14_sub_68

noncomputable def p14_chunk_70 : DagTree := p14_sub_69

noncomputable def p14_node_71 : DagTree := DagTree.split p14_chunk_52 141036903937 p14_chunk_70

noncomputable def p14_node_72 : DagTree := DagTree.split p14_node_34 140926337378 p14_node_71

private noncomputable def p14_ent_73 : DagTree :=
  DagTree.entry 1309409547 69007835844 140127507472 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309410571, opp0 := 69007835860, next0 := 140127508512, footprint := 12, threats := ⟨798720, 64, 128, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1309410571, opp0 := 69007835860, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8255391, 798787, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309409563, opp0 := 69007836868, next0 := 140127508512, footprint := 12, threats := ⟨798720, 1088, 128, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 1309409563, opp0 := 69007836868, next0 := 140127508512, footprint := 115, threats := ⟨209429987523, 8254367, 798787, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309409563, opp0 := 69012030148, next0 := 140131701792, footprint := 6, threats := ⟨12480, 1028, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1309409563, opp0 := 69012030148, next0 := 140131701792, footprint := 121, threats := ⟨209430773763, 8254427, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.staticThreat (.steady 68))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 36)))]

private noncomputable def p14_ent_74 : DagTree :=
  DagTree.entry 1309409543 69007836864 140127508488 [(0, .toTable 3)]

private noncomputable def p14_sub_75 : DagTree := DagTree.split p14_ent_73 141436917019 p14_ent_74

private noncomputable def p14_ent_76 : DagTree :=
  DagTree.entry 1312034968 69005222215 140127519264 [(1, .toTable 2), (3, .toTable 1), (5, .toTable 2), (6, .toTable 3)]

private noncomputable def p14_ent_77 : DagTree :=
  DagTree.entry 1312051328 69005222211 140127535620 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316245632, opp0 := 69005254979, next0 := 140131762692, footprint := 5, threats := ⟨12291, 0, 0, 528⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 1316245632, opp0 := 69005254979, next0 := 140131762692, footprint := 122, threats := ⟨209430773952, 8255455, 798915, 6390792⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_78 : DagTree := DagTree.split p14_ent_76 141439554232 p14_ent_77

private noncomputable def p14_sub_79 : DagTree := DagTree.split p14_sub_75 141436918031 p14_sub_78

private noncomputable def p14_ent_80 : DagTree :=
  DagTree.entry 1312051352 69005222727 140127536160 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316245656, opp0 := 69005255495, next0 := 140131763232, footprint := 6, threats := ⟨12480, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1316245656, opp0 := 69005255495, next0 := 140131763232, footprint := 121, threats := ⟨209430773763, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_81 : DagTree :=
  DagTree.entry 1312034840 69009416199 140131713120 [(1, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_sub_82 : DagTree := DagTree.split p14_ent_80 141439587512 p14_ent_81

private noncomputable def p14_ent_83 : DagTree :=
  DagTree.entry 1312034968 69009416263 140131713312 [(1, .toTable 1), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_ent_84 : DagTree :=
  DagTree.entry 1312035480 69009416519 140131714080 [(1, .toTable 6), (5, .toTable 1), (6, .toTable 1)]

private noncomputable def p14_sub_85 : DagTree := DagTree.split p14_ent_83 141443748280 p14_ent_84

private noncomputable def p14_sub_86 : DagTree := DagTree.split p14_sub_82 141443747960 p14_sub_85

private noncomputable def p14_sub_87 : DagTree := DagTree.split p14_sub_79 141439586948 p14_sub_86

noncomputable def p14_chunk_88 : DagTree := p14_sub_87

private noncomputable def p14_ent_89 : DagTree :=
  DagTree.entry 1312036480 69009416515 140131715076 [(0, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p14_ent_90 : DagTree :=
  DagTree.entry 1312036488 69009416519 140131715088 [(0, .toTable 6), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p14_sub_91 : DagTree := DagTree.split p14_ent_89 141443751556 p14_ent_90

private noncomputable def p14_ent_92 : DagTree :=
  DagTree.entry 1312051328 69009416259 140131729668 []

private noncomputable def p14_ent_93 : DagTree :=
  DagTree.entry 1312116744 69009448967 140131827792 []

private noncomputable def p14_sub_94 : DagTree := DagTree.split p14_ent_92 141443780996 p14_ent_93

private noncomputable def p14_sub_95 : DagTree := DagTree.split p14_sub_91 141443751576 p14_sub_94

private noncomputable def p14_ent_96 : DagTree :=
  DagTree.entry 1313603847 69007836872 140131702800 [(0, .toTable 5), (2, .toTable 5), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p14_ent_97 : DagTree :=
  DagTree.entry 1313604864 69007835840 140131702785 [(0, .toTable 0), (2, .toTable 5), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313608960, opp0 := 71155319488, next0 := 142279190529, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313608960, opp0 := 71155319488, next0 := 142279190529, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p14_sub_98 : DagTree := DagTree.split p14_ent_96 141445306647 p14_ent_97

private noncomputable def p14_ent_99 : DagTree :=
  DagTree.entry 1313604866 69007835841 140131702788 [(0, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313604874, opp0 := 69007835845, next0 := 140131702800, footprint := 5, threats := ⟨12291, 8, 129, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1313604874, opp0 := 69007835845, next0 := 140131702800, footprint := 122, threats := ⟨209430773952, 8255447, 798786, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1313608962, opp0 := 71155319489, next0 := 142279190532, footprint := 33, threats := ⟨3221225475, 8, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1313608962, opp0 := 71155319489, next0 := 142279190532, footprint := 94, threats := ⟨206209560768, 8255447, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 5)]

private noncomputable def p14_ent_100 : DagTree :=
  DagTree.entry 1395925000 68921331719 140127518800 [(0, .toTable 1), (1, .toTable 1), (3, .toTable 0), (5, .toTable 0), (6, .toTable 0)]

private noncomputable def p14_ent_101 : DagTree :=
  DagTree.entry 1395925064 68921331735 140127518880 [(3, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1400119368, opp0 := 71068815383, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1400119368, opp0 := 71068815383, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_102 : DagTree := DagTree.split p14_ent_100 141523443800 p14_ent_101

private noncomputable def p14_sub_103 : DagTree := DagTree.split p14_ent_99 141445307654 p14_sub_102

private noncomputable def p14_sub_104 : DagTree := DagTree.split p14_sub_98 141445307649 p14_sub_103

private noncomputable def p14_sub_105 : DagTree := DagTree.split p14_sub_95 141443944536 p14_sub_104

noncomputable def p14_chunk_106 : DagTree := p14_sub_105

noncomputable def p14_node_107 : DagTree := DagTree.split p14_chunk_88 141443749560 p14_chunk_106

private noncomputable def p14_ent_108 : DagTree :=
  DagTree.entry 1395925128 68921331783 140127518992 []

private noncomputable def p14_ent_109 : DagTree :=
  DagTree.entry 1395941384 68921364487 140127567952 [(0, .toTable 1), (2, .toTable 6), (3, .toTable 6), (5, .toTable 6), (6, .toTable 0)]

private noncomputable def p14_sub_110 : DagTree := DagTree.split p14_ent_108 141523444120 p14_ent_109

private noncomputable def p14_ent_111 : DagTree :=
  DagTree.entry 1395941448 68921364503 140127568032 []

private noncomputable def p14_ent_112 : DagTree :=
  DagTree.entry 1395925016 68925526023 140131713120 [(1, .toTable 1), (5, .toTable 6), (6, .toTable 2)]

private noncomputable def p14_sub_113 : DagTree := DagTree.split p14_ent_111 141523509480 p14_ent_112

private noncomputable def p14_sub_114 : DagTree := DagTree.split p14_sub_110 141523509336 p14_sub_113

private noncomputable def p14_ent_115 : DagTree :=
  DagTree.entry 1395925144 68925526087 140131713312 []

private noncomputable def p14_ent_116 : DagTree :=
  DagTree.entry 1395925192 68925526039 140131713312 []

private noncomputable def p14_sub_117 : DagTree := DagTree.split p14_ent_115 141527638456 p14_ent_116

private noncomputable def p14_ent_118 : DagTree :=
  DagTree.entry 1415315606 68906124105 140131701792 [(1, .toTable 5), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5710282902, opp0 := 71053607753, next0 := 146574152736, footprint := 6, threats := ⟨12480, 33288, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5710282902, opp0 := 71053607753, next0 := 146574152736, footprint := 121, threats := ⟨209430773763, 8222167, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_119 : DagTree :=
  DagTree.entry 1444157056 68877295936 140131715073 [(0, .toExpr 0 (C4Expr.staticThreat (.steady 32))), (5, .toTable 2), (6, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 276322064000, opp0 := 206316249408, next0 := 552448575489, footprint := 5, threats := ⟨12291, 0, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 2) ({ w := 7, h := 5, mine0 := 276322064000, opp0 := 206316249408, next0 := 552448575489, footprint := 122, threats := ⟨209430773952, 8255455, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_120 : DagTree :=
  DagTree.entry 1444161088 68877291904 140131715073 [(0, .toTable 2), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p14_sub_121 : DagTree := DagTree.split p14_ent_119 141575872129 p14_ent_120

private noncomputable def p14_sub_122 : DagTree := DagTree.split p14_ent_118 141547017398 p14_sub_121

private noncomputable def p14_sub_123 : DagTree := DagTree.split p14_sub_117 141527638504 p14_sub_122

private noncomputable def p14_sub_124 : DagTree := DagTree.split p14_sub_114 141527638136 p14_sub_123

noncomputable def p14_chunk_125 : DagTree := p14_sub_124

private noncomputable def p14_ent_126 : DagTree :=
  DagTree.entry 1444165120 68877287872 140131715073 [(0, .toTable 2), (5, .toTable 2), (6, .toMirror 6)]

private noncomputable def p14_ent_127 : DagTree :=
  DagTree.entry 1444177472 68877291905 140131731458 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444177474, opp0 := 68877324673, next0 := 140131764228, footprint := 5, threats := ⟨12291, 2, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1444177474, opp0 := 68877324673, next0 := 140131764228, footprint := 122, threats := ⟨209430773952, 8255453, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_128 : DagTree := DagTree.split p14_ent_126 141575880193 p14_ent_127

private noncomputable def p14_ent_129 : DagTree :=
  DagTree.entry 1444181504 68877287873 140131731458 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1444181506, opp0 := 68877320641, next0 := 140131764228, footprint := 5, threats := ⟨12291, 2, 3, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 1444181506, opp0 := 68877320641, next0 := 140131764228, footprint := 122, threats := ⟨209430773952, 8255453, 798912, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_130 : DagTree :=
  DagTree.entry 798748 71941750787 141752811616 [(1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_131 : DagTree := DagTree.split p14_ent_129 141575912962 p14_ent_130

private noncomputable def p14_sub_132 : DagTree := DagTree.split p14_sub_128 141575908930 p14_sub_131

private noncomputable def p14_ent_133 : DagTree :=
  DagTree.entry 798786 71941750785 141752811652 []

private noncomputable def p14_ent_134 : DagTree :=
  DagTree.entry 798876 71941750851 141752811808 [(1, .toTable 2)]

private noncomputable def p14_sub_135 : DagTree := DagTree.split p14_ent_133 141753610438 p14_ent_134

private noncomputable def p14_ent_136 : DagTree :=
  DagTree.entry 798812 71941767171 141752828064 [(4, .toTable 1)]

private noncomputable def p14_ent_137 : DagTree :=
  DagTree.entry 815260 71941751107 141752828448 []

private noncomputable def p14_ent_138 : DagTree :=
  DagTree.entry 798812 71943847939 141754908832 [(4, .toTable 1)]

private noncomputable def p14_sub_139 : DagTree := DagTree.split p14_ent_137 141753643708 p14_ent_138

private noncomputable def p14_sub_140 : DagTree := DagTree.split p14_ent_136 141753626876 p14_sub_139

private noncomputable def p14_sub_141 : DagTree := DagTree.split p14_sub_135 141753610684 p14_sub_140

private noncomputable def p14_sub_142 : DagTree := DagTree.split p14_sub_132 141753610364 p14_sub_141

noncomputable def p14_chunk_143 : DagTree := p14_sub_142

noncomputable def p14_node_144 : DagTree := DagTree.split p14_chunk_125 141575876161 p14_chunk_143

noncomputable def p14_node_145 : DagTree := DagTree.split p14_node_107 141523443944 p14_node_144

noncomputable def p14_node_146 : DagTree := DagTree.split p14_node_72 141436916999 p14_node_145

private noncomputable def p14_ent_147 : DagTree :=
  DagTree.entry 1835015 71942799424 141754896520 [(0, .toTable 5)]

private noncomputable def p14_ent_148 : DagTree :=
  DagTree.entry 1835271 71942799552 141754896904 [(0, .toTable 5)]

private noncomputable def p14_sub_149 : DagTree := DagTree.split p14_ent_147 141756731535 p14_ent_148

private noncomputable def p14_ent_150 : DagTree :=
  DagTree.entry 1835414 71942799433 141754896928 [(1, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_151 : DagTree :=
  DagTree.entry 1835790 71942799553 141754897424 [(0, .toTable 1)]

private noncomputable def p14_sub_152 : DagTree := DagTree.split p14_ent_150 141756732342 p14_ent_151

private noncomputable def p14_sub_153 : DagTree := DagTree.split p14_sub_149 141756732175 p14_sub_152

private noncomputable def p14_ent_154 : DagTree :=
  DagTree.entry 1836317 71942800066 141754898464 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_155 : DagTree :=
  DagTree.entry 1836438 71942799945 141754898464 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_sub_156 : DagTree := DagTree.split p14_ent_154 141756734781 p14_ent_155

private noncomputable def p14_ent_157 : DagTree :=
  DagTree.entry 1836814 71942799569 141754898464 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031118, opp0 := 71959576785, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031118, opp0 := 71959576785, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_158 : DagTree :=
  DagTree.entry 1836822 71942799561 141754898464 [(2, .toTable 5), (3, .toTable 5), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 12, threats := ⟨798720, 831681, 65, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 3) ({ w := 7, h := 5, mine0 := 4296804118, opp0 := 71959576777, next0 := 146066642976, footprint := 115, threats := ⟨209429987523, 7423774, 798850, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p14_sub_159 : DagTree := DagTree.split p14_ent_157 141756735278 p14_ent_158

private noncomputable def p14_sub_160 : DagTree := DagTree.split p14_sub_156 141756734902 p14_sub_159

private noncomputable def p14_sub_161 : DagTree := DagTree.split p14_sub_153 141756733214 p14_sub_160

noncomputable def p14_chunk_162 : DagTree := p14_sub_161

private noncomputable def p14_ent_163 : DagTree :=
  DagTree.entry 1836826 71942799557 141754898464 [(3, .toTable 2), (4, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_164 : DagTree :=
  DagTree.entry 1835159 71942803528 141754900768 [(2, .toTable 1)]

private noncomputable def p14_sub_165 : DagTree := DagTree.split p14_ent_163 141756735290 p14_ent_164

private noncomputable def p14_ent_166 : DagTree :=
  DagTree.entry 1835163 71942803524 141754900768 [(2, .toTable 2)]

private noncomputable def p14_ent_167 : DagTree :=
  DagTree.entry 1835925 71942803530 141754901536 [(1, .toTable 2)]

private noncomputable def p14_sub_168 : DagTree := DagTree.split p14_ent_166 141756735931 p14_ent_167

private noncomputable def p14_sub_169 : DagTree := DagTree.split p14_sub_165 141756735927 p14_sub_168

private noncomputable def p14_ent_170 : DagTree :=
  DagTree.entry 1839246 71942799441 141754900768 [(2, .toTable 2)]

private noncomputable def p14_ent_171 : DagTree :=
  DagTree.entry 1835415 71942811720 141754909216 [(2, .toTable 2)]

private noncomputable def p14_sub_172 : DagTree := DagTree.split p14_ent_170 141756740014 p14_ent_171

private noncomputable def p14_ent_173 : DagTree :=
  DagTree.entry 1844117 71942804554 141754910752 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6038421, opp0 := 71942820938, next0 := 141759121440, footprint := 48, threats := ⟨3271557120, 2129920, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6038421, opp0 := 71942820938, next0 := 141759121440, footprint := 79, threats := ⟨206159229123, 6125535, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_174 : DagTree :=
  DagTree.entry 1851547 71942811716 141754925344 [(2, .toTable 1), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818843, opp0 := 71947006020, next0 := 146054086944, footprint := 18, threats := ⟨50331840, 2130432, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4296818843, opp0 := 71947006020, next0 := 146054086944, footprint := 109, threats := ⟨209380454403, 6125023, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1851803, opp0 := 71959588932, next0 := 141771702816, footprint := 40, threats := ⟨3222011904, 798784, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 3 5) ({ w := 7, h := 5, mine0 := 1851803, opp0 := 71959588932, next0 := 141771702816, footprint := 87, threats := ⟨206208774339, 7456671, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_175 : DagTree :=
  DagTree.entry 1855630 71942807633 141754925344 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296822926, opp0 := 71942807889, next0 := 146049892896, footprint := 24, threats := ⟨51118080, 2925056, 64, 2129920⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296822926, opp0 := 71942807889, next0 := 146049892896, footprint := 103, threats := ⟨209379668163, 5330399, 798851, 4261400⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_176 : DagTree := DagTree.split p14_ent_174 141756776891 p14_ent_175

private noncomputable def p14_sub_177 : DagTree := DagTree.split p14_ent_173 141756754869 p14_sub_176

private noncomputable def p14_sub_178 : DagTree := DagTree.split p14_sub_172 141756744631 p14_sub_177

private noncomputable def p14_sub_179 : DagTree := DagTree.split p14_sub_169 141756737461 p14_sub_178

noncomputable def p14_chunk_180 : DagTree := p14_sub_179

noncomputable def p14_node_181 : DagTree := DagTree.split p14_chunk_162 141756735286 p14_chunk_180

private noncomputable def p14_ent_182 : DagTree :=
  DagTree.entry 1851479 71942844424 141754957984 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928768, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71942909960, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326687, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818775, opp0 := 71947038728, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 6)]

private noncomputable def p14_ent_183 : DagTree :=
  DagTree.entry 1851483 71942844420 141754957984 [(1, .toTable 1), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71942909956, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2929280, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71942909956, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326175, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71947038724, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2130432, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818779, opp0 := 71947038724, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125023, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 5)]

private noncomputable def p14_sub_184 : DagTree := DagTree.split p14_ent_182 141756809463 p14_ent_183

private noncomputable def p14_ent_185 : DagTree :=
  DagTree.entry 1851485 71942844418 141754957984 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71942909954, next0 := 146049990816, footprint := 24, threats := ⟨51118080, 2928770, 4096, 2195456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71942909954, next0 := 146049990816, footprint := 103, threats := ⟨209379668163, 5326685, 794819, 4195864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71947038722, next0 := 146054119584, footprint := 20, threats := ⟨50343936, 2129920, 128, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296818781, opp0 := 71947038722, next0 := 146054119584, footprint := 107, threats := ⟨209380442307, 6125535, 798787, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_186 : DagTree :=
  DagTree.entry 1851739 71942844548 141754958368 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p14_sub_187 : DagTree := DagTree.split p14_ent_185 141756809469 p14_ent_186

private noncomputable def p14_sub_188 : DagTree := DagTree.split p14_sub_184 141756809467 p14_sub_187

private noncomputable def p14_ent_189 : DagTree :=
  DagTree.entry 1851803 71942844484 141754958368 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p14_ent_190 : DagTree :=
  DagTree.entry 1851851 71942844436 141754958368 [(1, .toTable 5)]

private noncomputable def p14_sub_191 : DagTree := DagTree.split p14_ent_189 141756810171 p14_ent_190

private noncomputable def p14_ent_192 : DagTree :=
  DagTree.entry 1868183 71942828104 141754958368 [(3, .toTable 1)]

private noncomputable def p14_ent_193 : DagTree :=
  DagTree.entry 1884563 71942811724 141754958368 []

private noncomputable def p14_ent_194 : DagTree :=
  DagTree.entry 1889430 71942808393 141754959904 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6083734, opp0 := 71942873929, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2097152, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 6083734, opp0 := 71942873929, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 71947002697, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130440, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 4296856726, opp0 := 71947002697, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125015, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_sub_195 : DagTree := DagTree.split p14_ent_193 141756842931 p14_ent_194

private noncomputable def p14_sub_196 : DagTree := DagTree.split p14_ent_192 141756826551 p14_sub_195

private noncomputable def p14_sub_197 : DagTree := DagTree.split p14_sub_191 141756810219 p14_sub_196

private noncomputable def p14_sub_198 : DagTree := DagTree.split p14_sub_188 141756810107 p14_sub_197

noncomputable def p14_chunk_199 : DagTree := p14_sub_198

private noncomputable def p14_ent_200 : DagTree :=
  DagTree.entry 2940928 71941754880 141754957889 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 64)))]

private noncomputable def p14_ent_201 : DagTree :=
  DagTree.entry 3432461 71941263362 141754957904 [(0, .toTable 1), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_202 : DagTree := DagTree.split p14_ent_200 141757898817 p14_ent_201

private noncomputable def p14_ent_203 : DagTree :=
  DagTree.entry 3432525 71941263378 141754957984 []

private noncomputable def p14_ent_204 : DagTree :=
  DagTree.entry 3432533 71941263370 141754957984 []

private noncomputable def p14_sub_205 : DagTree := DagTree.split p14_ent_203 141758390509 p14_ent_204

private noncomputable def p14_sub_206 : DagTree := DagTree.split p14_sub_202 141758390365 p14_sub_205

private noncomputable def p14_ent_207 : DagTree :=
  DagTree.entry 3465216 71941230592 141754957889 [(2, .toMirror 6)]

private noncomputable def p14_ent_208 : DagTree :=
  DagTree.entry 3432477 71941328898 141755023456 [(3, .toTable 1), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_209 : DagTree := DagTree.split p14_ent_207 141758423105 p14_ent_208

private noncomputable def p14_ent_210 : DagTree :=
  DagTree.entry 3432771 71941329024 141755023876 []

private noncomputable def p14_ent_211 : DagTree :=
  DagTree.entry 3465602 71941296193 141755023876 []

private noncomputable def p14_ent_212 : DagTree :=
  DagTree.entry 898716 71948058947 141759219744 [(5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 76243026243, next0 := 154644121632, footprint := 48, threats := ⟨3271557120, 2113792, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8590833308, opp0 := 76243026243, next0 := 154644121632, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4295866012, opp0 := 209387012419, next0 := 283493140512, footprint := 80, threats := ⟨206208761856, 2097408, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 6) ({ w := 7, h := 5, mine0 := 4295866012, opp0 := 209387012419, next0 := 283493140512, footprint := 47, threats := ⟨3222024387, 6158047, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_213 : DagTree := DagTree.split p14_ent_211 141758489478 p14_ent_212

private noncomputable def p14_sub_214 : DagTree := DagTree.split p14_ent_210 141758456647 p14_sub_213

private noncomputable def p14_sub_215 : DagTree := DagTree.split p14_sub_209 141758455933 p14_sub_214

private noncomputable def p14_sub_216 : DagTree := DagTree.split p14_sub_206 141758390517 p14_sub_215

noncomputable def p14_chunk_217 : DagTree := p14_sub_216

noncomputable def p14_node_218 : DagTree := DagTree.split p14_chunk_199 141756849334 p14_chunk_217

noncomputable def p14_node_219 : DagTree := DagTree.split p14_node_181 141756780974 p14_node_218

private noncomputable def p14_ent_220 : DagTree :=
  DagTree.entry 1835926 71946993737 141759091744 [(1, .toTable 2)]

private noncomputable def p14_ent_221 : DagTree :=
  DagTree.entry 1840022 71946994761 141759096864 []

private noncomputable def p14_sub_222 : DagTree := DagTree.split p14_ent_220 141760927670 p14_ent_221

private noncomputable def p14_ent_223 : DagTree :=
  DagTree.entry 1840413 71946994370 141759096864 []

private noncomputable def p14_ent_224 : DagTree :=
  DagTree.entry 1840534 71946994249 141759096864 []

private noncomputable def p14_sub_225 : DagTree := DagTree.split p14_ent_223 141760937277 p14_ent_224

private noncomputable def p14_sub_226 : DagTree := DagTree.split p14_sub_222 141760936886 p14_sub_225

private noncomputable def p14_ent_227 : DagTree :=
  DagTree.entry 1840910 71946993873 141759096864 []

private noncomputable def p14_ent_228 : DagTree :=
  DagTree.entry 1840915 71946993868 141759096864 [(4, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 76241961164, next0 := 154643998752, footprint := 48, threats := ⟨3271557120, 2097152, 0, 6291456⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8591775507, opp0 := 76241961164, next0 := 154643998752, footprint := 79, threats := ⟨206159229123, 6158303, 798915, 99864⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p14_sub_229 : DagTree := DagTree.split p14_ent_227 141760937774 p14_ent_228

private noncomputable def p14_ent_230 : DagTree :=
  DagTree.entry 1840922 71946993861 141759096864 []

private noncomputable def p14_ent_231 : DagTree :=
  DagTree.entry 1868695 71947022408 141759153184 [(1, .toTable 5)]

private noncomputable def p14_ent_232 : DagTree :=
  DagTree.entry 3432477 71945457666 141759152224 [(2, .toTable 1), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_233 : DagTree := DagTree.split p14_ent_231 141761021879 p14_ent_232

private noncomputable def p14_sub_234 : DagTree := DagTree.split p14_ent_230 141760937786 p14_sub_233

private noncomputable def p14_sub_235 : DagTree := DagTree.split p14_sub_229 141760937779 p14_sub_234

private noncomputable def p14_sub_236 : DagTree := DagTree.split p14_sub_226 141760937398 p14_sub_235

noncomputable def p14_chunk_237 : DagTree := p14_sub_236

private noncomputable def p14_ent_238 : DagTree :=
  DagTree.entry 3432771 71945457792 141759152644 []

private noncomputable def p14_ent_239 : DagTree :=
  DagTree.entry 3432541 71945523202 141759217824 []

private noncomputable def p14_sub_240 : DagTree := DagTree.split p14_ent_238 141762585415 p14_ent_239

private noncomputable def p14_ent_241 : DagTree :=
  DagTree.entry 3465229 71945490434 141759217744 [(0, .toTable 1), (4, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 18))), (6, .toTable 0)]

private noncomputable def p14_ent_242 : DagTree :=
  DagTree.entry 3465281 71945490432 141759217794 [(1, .toTable 1)]

private noncomputable def p14_sub_243 : DagTree := DagTree.split p14_ent_241 141762682973 p14_ent_242

private noncomputable def p14_sub_244 : DagTree := DagTree.split p14_sub_240 141762650365 p14_sub_243

private noncomputable def p14_ent_245 : DagTree :=
  DagTree.entry 3465293 71945490450 141759217824 []

private noncomputable def p14_ent_246 : DagTree :=
  DagTree.entry 3465301 71945490442 141759217824 []

private noncomputable def p14_sub_247 : DagTree := DagTree.split p14_ent_245 141762683117 p14_ent_246

private noncomputable def p14_ent_248 : DagTree :=
  DagTree.entry 3465537 71945490560 141759218178 [(1, .toTable 0), (4, .toExpr 6 (C4Expr.frame ({ w := 7, h := 5, mine0 := 137442419009, opp0 := 71962267776, next0 := 279214948866, footprint := 96, threats := ⟨209379655680, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 5 6) ({ w := 7, h := 5, mine0 := 137442419009, opp0 := 71962267776, next0 := 279214948866, footprint := 31, threats := ⟨51130563, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_249 : DagTree :=
  DagTree.entry 3465539 71945491072 141759218692 []

private noncomputable def p14_ent_250 : DagTree :=
  DagTree.entry 6030106 71942799557 141759091744 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 22807322, opp0 := 71942800581, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 22807322, opp0 := 71942800581, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 36, threats := ⟨3221237760, 2129920, 1, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 6031130, opp0 := 71959576773, next0 := 141775869984, footprint := 91, threats := ⟨206209548483, 6125535, 798914, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_251 : DagTree := DagTree.split p14_ent_249 141762684231 p14_ent_250

private noncomputable def p14_sub_252 : DagTree := DagTree.split p14_ent_248 141762683715 p14_sub_251

private noncomputable def p14_sub_253 : DagTree := DagTree.split p14_sub_247 141762683125 p14_sub_252

private noncomputable def p14_sub_254 : DagTree := DagTree.split p14_sub_244 141762683075 p14_sub_253

noncomputable def p14_chunk_255 : DagTree := p14_sub_254

noncomputable def p14_node_256 : DagTree := DagTree.split p14_chunk_237 141762584701 p14_chunk_255

private noncomputable def p14_ent_257 : DagTree :=
  DagTree.entry 6034714 71942800069 141759096864 [(2, .toTable 2)]

private noncomputable def p14_ent_258 : DagTree :=
  DagTree.entry 6051098 71942808261 141759121440 []

private noncomputable def p14_sub_259 : DagTree := DagTree.split p14_ent_257 141765131578 p14_ent_258

private noncomputable def p14_ent_260 : DagTree :=
  DagTree.entry 798734 71958528001 141769588816 [(0, .toTable 1)]

private noncomputable def p14_ent_261 : DagTree :=
  DagTree.entry 798798 71958528017 141769588896 []

private noncomputable def p14_sub_262 : DagTree := DagTree.split p14_ent_260 141770387550 p14_ent_261

private noncomputable def p14_sub_263 : DagTree := DagTree.split p14_sub_259 141765172538 p14_sub_262

private noncomputable def p14_ent_264 : DagTree :=
  DagTree.entry 798940 71958544387 141769605408 []

private noncomputable def p14_ent_265 : DagTree :=
  DagTree.entry 815132 71958528003 141769605216 [(2, .toTable 4)]

private noncomputable def p14_sub_266 : DagTree := DagTree.split p14_ent_264 141770404348 p14_ent_265

private noncomputable def p14_ent_267 : DagTree :=
  DagTree.entry 831580 71958544387 141769638048 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 4), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_268 : DagTree :=
  DagTree.entry 831708 71958609923 141769703712 []

private noncomputable def p14_ent_269 : DagTree :=
  DagTree.entry 798940 71960625155 141771686176 []

private noncomputable def p14_sub_270 : DagTree := DagTree.split p14_ent_268 141770535420 p14_ent_269

private noncomputable def p14_sub_271 : DagTree := DagTree.split p14_ent_267 141770469628 p14_sub_270

private noncomputable def p14_sub_272 : DagTree := DagTree.split p14_sub_266 141770420348 p14_sub_271

private noncomputable def p14_sub_273 : DagTree := DagTree.split p14_sub_263 141770387694 p14_sub_272

noncomputable def p14_chunk_274 : DagTree := p14_sub_273

private noncomputable def p14_ent_275 : DagTree :=
  DagTree.entry 831708 71960641539 141771735328 []

private noncomputable def p14_ent_276 : DagTree :=
  DagTree.entry 3432477 71958040578 141771735136 [(2, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (3, .toExpr 6 (C4Expr.staticThreat (.steady 16))), (4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p14_sub_277 : DagTree := DagTree.split p14_ent_275 141772567036 p14_ent_276

private noncomputable def p14_ent_278 : DagTree :=
  DagTree.entry 17608732 71943864323 141771735136 [(1, .toTable 1)]

private noncomputable def p14_ent_279 : DagTree :=
  DagTree.entry 17608860 71943864387 141771735328 []

private noncomputable def p14_sub_280 : DagTree := DagTree.split p14_ent_278 141789343868 p14_ent_279

private noncomputable def p14_sub_281 : DagTree := DagTree.split p14_sub_277 141775167613 p14_sub_280

private noncomputable def p14_ent_282 : DagTree :=
  DagTree.entry 18129344 71943344128 141771735553 [(1, .toMirror 6)]

private noncomputable def p14_ent_283 : DagTree :=
  DagTree.entry 18129346 71943344129 141771735556 []

private noncomputable def p14_sub_284 : DagTree := DagTree.split p14_ent_282 141789864897 p14_ent_283

private noncomputable def p14_ent_285 : DagTree :=
  DagTree.entry 17674268 71948058627 141775994976 [(1, .toTable 1)]

private noncomputable def p14_ent_286 : DagTree :=
  DagTree.entry 17674396 71948058691 141775995168 []

private noncomputable def p14_ent_287 : DagTree :=
  DagTree.entry 21803036 71943929859 141775994976 [(1, .toTable 1)]

private noncomputable def p14_sub_288 : DagTree := DagTree.split p14_ent_286 141793669564 p14_ent_287

private noncomputable def p14_sub_289 : DagTree := DagTree.split p14_ent_285 141793669244 p14_sub_288

private noncomputable def p14_sub_290 : DagTree := DagTree.split p14_sub_284 141789864902 p14_sub_289

private noncomputable def p14_sub_291 : DagTree := DagTree.split p14_sub_281 141789344188 p14_sub_290

noncomputable def p14_chunk_292 : DagTree := p14_sub_291

noncomputable def p14_node_293 : DagTree := DagTree.split p14_chunk_274 141772485116 p14_chunk_292

noncomputable def p14_node_294 : DagTree := DagTree.split p14_node_256 141765121850 p14_node_293

noncomputable def p14_node_295 : DagTree := DagTree.split p14_node_219 141760118460 p14_node_294

noncomputable def p14_node_296 : DagTree := DagTree.split p14_node_146 141755707644 p14_node_295

private noncomputable def p14_ent_297 : DagTree :=
  DagTree.entry 21803164 71943929923 141775995168 []

private noncomputable def p14_ent_298 : DagTree :=
  DagTree.entry 21868556 71943864339 141775994976 [(1, .toTable 1)]

private noncomputable def p14_sub_299 : DagTree := DagTree.split p14_ent_297 141797798332 p14_ent_298

private noncomputable def p14_ent_300 : DagTree :=
  DagTree.entry 21868684 71943864403 141775995168 []

private noncomputable def p14_ent_301 : DagTree :=
  DagTree.entry 34369564 71958560771 141803192416 [(2, .toExpr 4 (C4Expr.staticThreat (.tooLate))), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toExpr 4 (C4Expr.staticThreat (.steady 42)))]

private noncomputable def p14_sub_302 : DagTree := DagTree.split p14_ent_300 141797863852 p14_ent_301

private noncomputable def p14_sub_303 : DagTree := DagTree.split p14_sub_299 141797863532 p14_sub_302

private noncomputable def p14_ent_304 : DagTree :=
  DagTree.entry 34877516 71958003715 141803143312 [(0, .toTable 1), (2, .toTable 3), (3, .toTable 4), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_305 : DagTree :=
  DagTree.entry 34877644 71958003731 141803143456 [(1, .toTable 1)]

private noncomputable def p14_sub_306 : DagTree := DagTree.split p14_ent_304 141838020828 p14_ent_305

private noncomputable def p14_ent_307 : DagTree :=
  DagTree.entry 34878156 71958003987 141803144224 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 20))), (2, .toTable 2), (3, .toTable 4), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p14_ent_308 : DagTree :=
  DagTree.entry 34893908 71958003723 141803159712 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p14_sub_309 : DagTree := DagTree.split p14_ent_307 141838022380 p14_ent_308

private noncomputable def p14_sub_310 : DagTree := DagTree.split p14_sub_306 141838021100 p14_sub_309

private noncomputable def p14_sub_311 : DagTree := DagTree.split p14_sub_303 141837561980 p14_sub_310

noncomputable def p14_chunk_312 : DagTree := p14_sub_311

private noncomputable def p14_ent_313 : DagTree :=
  DagTree.entry 34893890 71958003841 141803159812 [(2, .toExpr 4 (C4Expr.staticThreat (.steady 8)))]

private noncomputable def p14_ent_314 : DagTree :=
  DagTree.entry 34910924 71958020371 141803193376 []

private noncomputable def p14_sub_315 : DagTree := DagTree.split p14_ent_313 141838053702 p14_ent_314

private noncomputable def p14_ent_316 : DagTree :=
  DagTree.entry 36974668 71958020099 141805256848 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168972, opp0 := 71958020115, next0 := 141809451168, footprint := 48, threats := ⟨3271557120, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 41168972, opp0 := 71958020115, next0 := 141809451168, footprint := 79, threats := ⟨206159229123, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331941964, opp0 := 71962214403, next0 := 146104418448, footprint := 17, threats := ⟨50331651, 524288, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 4331941964, opp0 := 71962214403, next0 := 146104418448, footprint := 110, threats := ⟨209380454592, 7731167, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_ent_317 : DagTree :=
  DagTree.entry 53764096 71941230593 141805256770 [(0, .toMirror 4), (1, .toMirror 4), (2, .toMirror 4), (3, .toMirror 4), (4, .toTable 0), (5, .toMirror 5), (6, .toMirror 4)]

private noncomputable def p14_sub_318 : DagTree := DagTree.split p14_ent_316 141842231516 p14_ent_317

private noncomputable def p14_sub_319 : DagTree := DagTree.split p14_sub_315 141838104300 p14_sub_318

private noncomputable def p14_ent_320 : DagTree :=
  DagTree.entry 36466716 72025669635 141872398432 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 40661020, opp0 := 72025735171, next0 := 141876658272, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 40661020, opp0 := 72025735171, next0 := 141876658272, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331434012, opp0 := 72029863939, next0 := 146171560032, footprint := 6, threats := ⟨12480, 256, 66, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4331434012, opp0 := 72029863939, next0 := 146171560032, footprint := 121, threats := ⟨209430773763, 8255199, 798849, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.steady 82)))]

private noncomputable def p14_ent_321 : DagTree :=
  DagTree.entry 36974620 72025112579 141872349280 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41168924, opp0 := 72025112643, next0 := 141876543648, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 41168924, opp0 := 72025112643, next0 := 141876543648, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72025128963, next0 := 146167332960, footprint := 10, threats := ⟨786624, 2392832, 3, 2097664⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72025128963, next0 := 146167332960, footprint := 117, threats := ⟨209429999619, 5862623, 798912, 4293656⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72029306883, next0 := 146171510880, footprint := 6, threats := ⟨12480, 2, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4331941916, opp0 := 72029306883, next0 := 146171510880, footprint := 121, threats := ⟨209430773763, 8255453, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_322 : DagTree := DagTree.split p14_ent_320 141908865148 p14_ent_321

private noncomputable def p14_ent_323 : DagTree :=
  DagTree.entry 36983490 72025121025 141872366596 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41177794, opp0 := 72025121029, next0 := 141876560904, footprint := 34, threats := ⟨3221225664, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41177794, opp0 := 72025121029, next0 := 141876560904, footprint := 93, threats := ⟨206209560579, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41177794, opp0 := 72025122049, next0 := 141876561924, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 41177794, opp0 := 72025122049, next0 := 141876561924, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_324 : DagTree :=
  DagTree.entry 36986894 72025116673 141872365648 [(0, .toTable 1)]

private noncomputable def p14_ent_325 : DagTree :=
  DagTree.entry 36986958 72025116689 141872365728 [(4, .toTable 1)]

private noncomputable def p14_sub_326 : DagTree := DagTree.split p14_ent_324 141909352542 p14_ent_325

private noncomputable def p14_sub_327 : DagTree := DagTree.split p14_ent_323 141909350086 p14_sub_326

private noncomputable def p14_sub_328 : DagTree := DagTree.split p14_sub_322 141909323900 p14_sub_327

private noncomputable def p14_sub_329 : DagTree := DagTree.split p14_sub_319 141859020866 p14_sub_328

noncomputable def p14_chunk_330 : DagTree := p14_sub_329

noncomputable def p14_node_331 : DagTree := DagTree.split p14_chunk_312 141838053620 p14_chunk_330

private noncomputable def p14_ent_332 : DagTree :=
  DagTree.entry 36986966 72025116681 141872365728 [(4, .toTable 1)]

private noncomputable def p14_ent_333 : DagTree :=
  DagTree.entry 36986970 72025116677 141872365728 [(4, .toTable 1)]

private noncomputable def p14_sub_334 : DagTree := DagTree.split p14_ent_332 141909352694 p14_ent_333

private noncomputable def p14_ent_335 : DagTree :=
  DagTree.entry 37020310 72025117001 141872399392 []

private noncomputable def p14_ent_336 : DagTree :=
  DagTree.entry 36970583 72029310984 141876543648 [(4, .toTable 2)]

private noncomputable def p14_sub_337 : DagTree := DagTree.split p14_ent_335 141909419702 p14_ent_336

private noncomputable def p14_sub_338 : DagTree := DagTree.split p14_sub_334 141909352698 p14_sub_337

private noncomputable def p14_ent_339 : DagTree :=
  DagTree.entry 36970587 72029310980 141876543648 [(4, .toTable 2)]

private noncomputable def p14_ent_340 : DagTree :=
  DagTree.entry 36970589 72029310978 141876543648 [(4, .toTable 2)]

private noncomputable def p14_sub_341 : DagTree := DagTree.split p14_ent_339 141913514235 p14_ent_340

private noncomputable def p14_ent_342 : DagTree :=
  DagTree.entry 36972189 72029311298 141876545568 []

private noncomputable def p14_ent_343 : DagTree :=
  DagTree.entry 41213966 72025182273 141876658320 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 41214094, opp0 := 72025182289, next0 := 141876658464, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 41214094, opp0 := 72025182289, next0 := 141876658464, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_344 : DagTree :=
  DagTree.entry 41214102 72025182281 141876658464 [(1, .toTable 1)]

private noncomputable def p14_sub_345 : DagTree := DagTree.split p14_ent_343 141917872286 p14_ent_344

private noncomputable def p14_sub_346 : DagTree := DagTree.split p14_ent_342 141913517757 p14_sub_345

private noncomputable def p14_sub_347 : DagTree := DagTree.split p14_sub_341 141913514237 p14_sub_346

private noncomputable def p14_sub_348 : DagTree := DagTree.split p14_sub_338 141913514231 p14_sub_347

noncomputable def p14_chunk_349 : DagTree := p14_sub_348

private noncomputable def p14_ent_350 : DagTree :=
  DagTree.entry 41214614 72025182537 141876659232 []

private noncomputable def p14_ent_351 : DagTree :=
  DagTree.entry 41247382 72025149769 141876659232 [(1, .toTable 4)]

private noncomputable def p14_sub_352 : DagTree := DagTree.split p14_ent_350 141917873846 p14_ent_351

private noncomputable def p14_ent_353 : DagTree :=
  DagTree.entry 53739724 72008339459 141872341264 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_354 : DagTree :=
  DagTree.entry 53739740 72008339715 141872341536 [(1, .toTable 1), (2, .toTable 4), (3, .toTable 2), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_355 : DagTree := DagTree.split p14_ent_353 141926080988 p14_ent_354

private noncomputable def p14_sub_356 : DagTree := DagTree.split p14_sub_352 141917906614 p14_sub_355

private noncomputable def p14_ent_357 : DagTree :=
  DagTree.entry 53739980 72008339475 141872341536 []

private noncomputable def p14_ent_358 : DagTree :=
  DagTree.entry 53739970 72008339969 141872342020 [(0, .toTable 2), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 3), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_359 : DagTree := DagTree.split p14_ent_357 141926081516 p14_ent_358

private noncomputable def p14_ent_360 : DagTree :=
  DagTree.entry 53739974 72008340993 141872343048 [(0, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_361 : DagTree :=
  DagTree.entry 53740764 72008340227 141872343072 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57935068, opp0 := 72008348419, next0 := 141876545568, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57935068, opp0 := 72008348419, next0 := 141876545568, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 2), (4, .toTable 4), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_362 : DagTree :=
  DagTree.entry 53739980 72008347651 141872349712 []

private noncomputable def p14_sub_363 : DagTree := DagTree.split p14_ent_361 141926083836 p14_ent_362

private noncomputable def p14_sub_364 : DagTree := DagTree.split p14_ent_360 141926083022 p14_sub_363

private noncomputable def p14_sub_365 : DagTree := DagTree.split p14_sub_359 141926081990 p14_sub_364

private noncomputable def p14_sub_366 : DagTree := DagTree.split p14_sub_356 141926081276 p14_sub_365

noncomputable def p14_chunk_367 : DagTree := p14_sub_366

noncomputable def p14_node_368 : DagTree := DagTree.split p14_chunk_349 141917872566 p14_chunk_367

noncomputable def p14_node_369 : DagTree := DagTree.split p14_node_331 141909352686 p14_node_368

private noncomputable def p14_ent_370 : DagTree :=
  DagTree.entry 53739974 72008348161 141872350216 [(2, .toTable 2)]

private noncomputable def p14_ent_371 : DagTree :=
  DagTree.entry 53748162 72008339973 141872350216 []

private noncomputable def p14_sub_372 : DagTree := DagTree.split p14_ent_370 141926090190 p14_ent_371

private noncomputable def p14_ent_373 : DagTree :=
  DagTree.entry 53748164 72008339971 141872350216 []

private noncomputable def p14_ent_374 : DagTree :=
  DagTree.entry 53748166 72008341001 141872351248 []

private noncomputable def p14_sub_375 : DagTree := DagTree.split p14_ent_373 141926098380 p14_ent_374

private noncomputable def p14_sub_376 : DagTree := DagTree.split p14_sub_372 141926098378 p14_sub_375

private noncomputable def p14_ent_377 : DagTree :=
  DagTree.entry 53756354 72008348161 141872366596 [(0, .toTable 2)]

private noncomputable def p14_ent_378 : DagTree :=
  DagTree.entry 53764098 72008339457 141872365636 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_379 : DagTree := DagTree.split p14_ent_377 141926122950 p14_ent_378

private noncomputable def p14_ent_380 : DagTree :=
  DagTree.entry 53764106 72008339461 141872365648 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_381 : DagTree :=
  DagTree.entry 53764122 72008339525 141872365728 [(2, .toTable 6), (3, .toTable 1), (4, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_382 : DagTree :=
  DagTree.entry 53764170 72008339477 141872365728 [(4, .toTable 1)]

private noncomputable def p14_sub_383 : DagTree := DagTree.split p14_ent_381 141926129850 p14_ent_382

private noncomputable def p14_sub_384 : DagTree := DagTree.split p14_ent_380 141926129754 p14_sub_383

private noncomputable def p14_sub_385 : DagTree := DagTree.split p14_sub_379 141926129734 p14_sub_384

private noncomputable def p14_sub_386 : DagTree := DagTree.split p14_sub_376 141926099414 p14_sub_385

noncomputable def p14_chunk_387 : DagTree := p14_sub_386

private noncomputable def p14_ent_388 : DagTree :=
  DagTree.entry 53764097 72008372224 141872398402 [(0, .toTable 1), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57958401, opp0 := 72008437760, next0 := 141876658242, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 57958401, opp0 := 72008437760, next0 := 141876658242, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_389 : DagTree :=
  DagTree.entry 53764102 72008372225 141872398408 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_390 : DagTree := DagTree.split p14_ent_388 141926162499 p14_ent_389

private noncomputable def p14_ent_391 : DagTree :=
  DagTree.entry 53764118 72008372233 141872398432 [(1, .toTable 3), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_392 : DagTree :=
  DagTree.entry 53764122 72008372229 141872398432 [(1, .toTable 6), (2, .toTable 1), (3, .toTable 1), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_393 : DagTree := DagTree.split p14_ent_391 141926162550 p14_ent_392

private noncomputable def p14_sub_394 : DagTree := DagTree.split p14_sub_390 141926162510 p14_sub_393

private noncomputable def p14_ent_395 : DagTree :=
  DagTree.entry 53764110 72008372289 141872398480 [(0, .toTable 3)]

private noncomputable def p14_ent_396 : DagTree :=
  DagTree.entry 53764161 72008372226 141872398468 []

private noncomputable def p14_sub_397 : DagTree := DagTree.split p14_ent_395 141926162590 p14_ent_396

private noncomputable def p14_ent_398 : DagTree :=
  DagTree.entry 53772742 72008364545 141872399368 []

private noncomputable def p14_ent_399 : DagTree :=
  DagTree.entry 53789122 72008348165 141872399368 []

private noncomputable def p14_ent_400 : DagTree :=
  DagTree.entry 53796866 72008339521 141872398468 [(2, .toTable 4)]

private noncomputable def p14_sub_401 : DagTree := DagTree.split p14_ent_399 141926188490 p14_ent_400

private noncomputable def p14_sub_402 : DagTree := DagTree.split p14_ent_398 141926172110 p14_sub_401

private noncomputable def p14_sub_403 : DagTree := DagTree.split p14_sub_397 141926162629 p14_sub_402

private noncomputable def p14_sub_404 : DagTree := DagTree.split p14_sub_394 141926162554 p14_sub_403

noncomputable def p14_chunk_405 : DagTree := p14_sub_404

noncomputable def p14_node_406 : DagTree := DagTree.split p14_chunk_387 141926129898 p14_chunk_405

private noncomputable def p14_ent_407 : DagTree :=
  DagTree.entry 53764110 72008437761 141872463952 [(0, .toTable 1)]

private noncomputable def p14_ent_408 : DagTree :=
  DagTree.entry 53764174 72008437777 141872464032 [(4, .toTable 1)]

private noncomputable def p14_sub_409 : DagTree := DagTree.split p14_ent_407 141926228062 p14_ent_408

private noncomputable def p14_ent_410 : DagTree :=
  DagTree.entry 53764182 72008437769 141872464032 [(4, .toTable 1)]

private noncomputable def p14_ent_411 : DagTree :=
  DagTree.entry 53764186 72008437765 141872464032 [(4, .toTable 1)]

private noncomputable def p14_sub_412 : DagTree := DagTree.split p14_ent_410 141926228214 p14_ent_411

private noncomputable def p14_sub_413 : DagTree := DagTree.split p14_sub_409 141926228206 p14_sub_412

private noncomputable def p14_ent_414 : DagTree :=
  DagTree.entry 53739980 72012533763 141876535824 []

private noncomputable def p14_ent_415 : DagTree :=
  DagTree.entry 53739974 72012534273 141876536328 [(0, .toTable 2), (1, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_416 : DagTree := DagTree.split p14_ent_414 141930275804 p14_ent_415

private noncomputable def p14_ent_417 : DagTree :=
  DagTree.entry 53739982 72012535297 141876537360 []

private noncomputable def p14_ent_418 : DagTree :=
  DagTree.entry 53747932 72012534019 141876544032 [(4, .toTable 4)]

private noncomputable def p14_ent_419 : DagTree :=
  DagTree.entry 53748166 72012534281 141876544528 []

private noncomputable def p14_sub_420 : DagTree := DagTree.split p14_ent_418 141930291964 p14_ent_419

private noncomputable def p14_sub_421 : DagTree := DagTree.split p14_ent_417 141930277342 p14_sub_420

private noncomputable def p14_sub_422 : DagTree := DagTree.split p14_sub_416 141930276302 p14_sub_421

private noncomputable def p14_sub_423 : DagTree := DagTree.split p14_sub_413 141926228218 p14_sub_422

noncomputable def p14_chunk_424 : DagTree := p14_sub_423

private noncomputable def p14_ent_425 : DagTree :=
  DagTree.entry 53748956 72012534531 141876545568 [(4, .toTable 4)]

private noncomputable def p14_ent_426 : DagTree :=
  DagTree.entry 53764102 72012533761 141876559944 [(0, .toTable 0), (1, .toTable 0), (2, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_427 : DagTree := DagTree.split p14_ent_425 141930294524 p14_ent_426

private noncomputable def p14_ent_428 : DagTree :=
  DagTree.entry 53764118 72012533769 141876559968 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 6), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_429 : DagTree :=
  DagTree.entry 53764122 72012533765 141876559968 [(1, .toTable 1), (2, .toTable 1), (4, .toTable 6), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_sub_430 : DagTree := DagTree.split p14_ent_428 141930324086 p14_ent_429

private noncomputable def p14_sub_431 : DagTree := DagTree.split p14_sub_427 141930324046 p14_sub_430

private noncomputable def p14_ent_432 : DagTree :=
  DagTree.entry 53764110 72012533825 141876560016 [(0, .toTable 1)]

private noncomputable def p14_ent_433 : DagTree :=
  DagTree.entry 53764238 72012533841 141876560160 [(1, .toTable 2)]

private noncomputable def p14_sub_434 : DagTree := DagTree.split p14_ent_432 141930324126 p14_ent_433

private noncomputable def p14_ent_435 : DagTree :=
  DagTree.entry 53764246 72012533833 141876560160 [(1, .toTable 1)]

private noncomputable def p14_ent_436 : DagTree :=
  DagTree.entry 53764250 72012533829 141876560160 [(1, .toTable 2)]

private noncomputable def p14_ent_437 : DagTree :=
  DagTree.entry 53764758 72012534089 141876560928 [(1, .toTable 2), (2, .toTable 1), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_sub_438 : DagTree := DagTree.split p14_ent_436 141930324410 p14_ent_437

private noncomputable def p14_sub_439 : DagTree := DagTree.split p14_ent_435 141930324406 p14_sub_438

private noncomputable def p14_sub_440 : DagTree := DagTree.split p14_sub_434 141930324398 p14_sub_439

private noncomputable def p14_sub_441 : DagTree := DagTree.split p14_sub_431 141930324090 p14_sub_440

noncomputable def p14_chunk_442 : DagTree := p14_sub_441

noncomputable def p14_node_443 : DagTree := DagTree.split p14_chunk_424 141930292694 p14_chunk_442

noncomputable def p14_node_444 : DagTree := DagTree.split p14_node_406 141926195334 p14_node_443

noncomputable def p14_node_445 : DagTree := DagTree.split p14_node_369 141926089692 p14_node_444

private noncomputable def p14_ent_446 : DagTree :=
  DagTree.entry 53764110 72012566529 141876592720 [(0, .toTable 1)]

private noncomputable def p14_ent_447 : DagTree :=
  DagTree.entry 53764161 72012566528 141876592770 []

private noncomputable def p14_sub_448 : DagTree := DagTree.split p14_ent_446 141930356830 p14_ent_447

private noncomputable def p14_ent_449 : DagTree :=
  DagTree.entry 53764174 72012566545 141876592800 [(4, .toTable 1)]

private noncomputable def p14_ent_450 : DagTree :=
  DagTree.entry 53764182 72012566537 141876592800 [(4, .toTable 1)]

private noncomputable def p14_sub_451 : DagTree := DagTree.split p14_ent_449 141930356974 p14_ent_450

private noncomputable def p14_sub_452 : DagTree := DagTree.split p14_sub_448 141930356931 p14_sub_451

private noncomputable def p14_ent_453 : DagTree :=
  DagTree.entry 53764186 72012566533 141876592800 [(4, .toTable 1)]

private noncomputable def p14_ent_454 : DagTree :=
  DagTree.entry 53765782 72012566857 141876594720 [(2, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p14_sub_455 : DagTree := DagTree.split p14_ent_453 141930356986 p14_ent_454

private noncomputable def p14_ent_456 : DagTree :=
  DagTree.entry 53797006 72012534097 141876593184 []

private noncomputable def p14_ent_457 : DagTree :=
  DagTree.entry 53797018 72012534085 141876593184 []

private noncomputable def p14_sub_458 : DagTree := DagTree.split p14_ent_456 141930390190 p14_ent_457

private noncomputable def p14_sub_459 : DagTree := DagTree.split p14_sub_455 141930360502 p14_sub_458

private noncomputable def p14_sub_460 : DagTree := DagTree.split p14_sub_452 141930356982 p14_sub_459

noncomputable def p14_chunk_461 : DagTree := p14_sub_460

private noncomputable def p14_ent_462 : DagTree :=
  DagTree.entry 53797526 72012535113 141876594720 []

private noncomputable def p14_ent_463 : DagTree :=
  DagTree.entry 57951680 72008380929 141876594690 [(2, .toTable 4), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 76303348225, next0 := 154761496578, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647886272, opp0 := 76303348225, next0 := 154761496578, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p14_sub_464 : DagTree := DagTree.split p14_ent_462 141930392246 p14_ent_463

private noncomputable def p14_ent_465 : DagTree :=
  DagTree.entry 57958414 72008372305 141876592800 [(2, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893006, opp0 := 76303339601, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893006, opp0 := 76303339601, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p14_ent_466 : DagTree :=
  DagTree.entry 57958422 72008372297 141876592800 [(2, .toTable 1), (4, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303339593, next0 := 154761494688, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893014, opp0 := 76303339593, next0 := 154761494688, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_467 : DagTree := DagTree.split p14_ent_465 141934551214 p14_ent_466

private noncomputable def p14_sub_468 : DagTree := DagTree.split p14_sub_464 141934546370 p14_sub_467

private noncomputable def p14_ent_469 : DagTree :=
  DagTree.entry 57958542 72008437841 141876658464 [(1, .toTable 4)]

private noncomputable def p14_ent_470 : DagTree :=
  DagTree.entry 57958550 72008437833 141876658464 [(1, .toTable 4)]

private noncomputable def p14_sub_471 : DagTree := DagTree.split p14_ent_469 141934617006 p14_ent_470

private noncomputable def p14_ent_472 : DagTree :=
  DagTree.entry 57958554 72008437829 141876658464 [(1, .toTable 4)]

private noncomputable def p14_ent_473 : DagTree :=
  DagTree.entry 67940444 71992098819 141870301344 [(2, .toTable 1), (3, .toTable 1), (4, .toTable 1), (6, .toTable 1)]

private noncomputable def p14_ent_474 : DagTree :=
  DagTree.entry 67940572 71992164355 141870367008 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 202158300, opp0 := 71992164611, next0 := 142004584992, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 202158300, opp0 := 71992164611, next0 := 142004584992, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_475 : DagTree := DagTree.split p14_ent_473 141938241788 p14_ent_474

private noncomputable def p14_sub_476 : DagTree := DagTree.split p14_ent_472 141934617018 p14_sub_475

private noncomputable def p14_sub_477 : DagTree := DagTree.split p14_sub_471 141934617014 p14_sub_476

private noncomputable def p14_sub_478 : DagTree := DagTree.split p14_sub_468 141934551222 p14_sub_477

noncomputable def p14_chunk_479 : DagTree := p14_sub_478

noncomputable def p14_node_480 : DagTree := DagTree.split p14_chunk_461 141930390202 p14_chunk_479

private noncomputable def p14_ent_481 : DagTree :=
  DagTree.entry 67940572 71994195971 141872398624 [(1, .toTable 5)]

private noncomputable def p14_ent_482 : DagTree :=
  DagTree.entry 70037532 71992098819 141872398432 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 74231836, opp0 := 71992098883, next0 := 141876592800, footprint := 36, threats := ⟨3221237760, 0, 8256, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 74231836, opp0 := 71992098883, next0 := 141876592800, footprint := 91, threats := ⟨206209548483, 8255455, 790659, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 0))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_483 : DagTree := DagTree.split p14_ent_481 141940339196 p14_ent_482

private noncomputable def p14_ent_484 : DagTree :=
  DagTree.entry 101478428 71960657923 141872398432 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_ent_485 : DagTree :=
  DagTree.entry 101494812 71960641539 141872398432 [(2, .toExpr 3 (C4Expr.staticThreat (.tooLate))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_sub_486 : DagTree := DagTree.split p14_ent_484 141973876860 p14_ent_485

private noncomputable def p14_sub_487 : DagTree := DagTree.split p14_sub_483 141942435964 p14_sub_486

private noncomputable def p14_ent_488 : DagTree :=
  DagTree.entry 101986380 71960100867 141872349328 [(4, .toTable 2)]

private noncomputable def p14_ent_489 : DagTree :=
  DagTree.entry 101987020 71960101139 141872350240 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_490 : DagTree := DagTree.split p14_ent_488 141974335708 p14_ent_489

private noncomputable def p14_ent_491 : DagTree :=
  DagTree.entry 104083540 71958020107 141872365728 [(4, .toTable 5)]

private noncomputable def p14_ent_492 : DagTree :=
  DagTree.entry 104083522 71958020225 141872365828 [(4, .toTable 5)]

private noncomputable def p14_ent_493 : DagTree :=
  DagTree.entry 104112131 71958024256 141872398468 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958024260, next0 := 141876592776, footprint := 36, threats := ⟨3221237760, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958024260, next0 := 141876592776, footprint := 91, threats := ⟨206209548483, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 4 (C4Expr.staticThreat (.steady 34))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958089792, next0 := 141876658308, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 108306435, opp0 := 71958089792, next0 := 141876658308, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_sub_494 : DagTree := DagTree.split p14_ent_492 141976449350 p14_ent_493

private noncomputable def p14_sub_495 : DagTree := DagTree.split p14_ent_491 141976449268 p14_sub_494

private noncomputable def p14_sub_496 : DagTree := DagTree.split p14_sub_490 141974337260 p14_sub_495

private noncomputable def p14_sub_497 : DagTree := DagTree.split p14_sub_487 141973893244 p14_sub_496

noncomputable def p14_chunk_498 : DagTree := p14_sub_497

private noncomputable def p14_ent_499 : DagTree :=
  DagTree.entry 104112141 71958024258 141872398480 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958024274, next0 := 141876592800, footprint := 36, threats := ⟨3221237760, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958024274, next0 := 141876592800, footprint := 91, threats := ⟨206209548483, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958089794, next0 := 141876658320, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 108306445, opp0 := 71958089794, next0 := 141876658320, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 4 (C4Expr.staticThreat (.steady 2))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 2))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_ent_500 : DagTree :=
  DagTree.entry 101560348 71964835843 141876658272 [(4, .toExpr 6 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_sub_501 : DagTree := DagTree.split p14_ent_499 141976510621 p14_ent_500

private noncomputable def p14_ent_502 : DagTree :=
  DagTree.entry 104091804 71962206275 141876560160 []

private noncomputable def p14_ent_503 : DagTree :=
  DagTree.entry 104112135 71962218560 141876592776 [(0, .toTable 4)]

private noncomputable def p14_sub_504 : DagTree := DagTree.split p14_ent_502 141980651964 p14_ent_503

private noncomputable def p14_sub_505 : DagTree := DagTree.split p14_sub_501 141978218620 p14_sub_504

private noncomputable def p14_ent_506 : DagTree :=
  DagTree.entry 104116308 71962214411 141876592800 [(4, .toTable 5)]

private noncomputable def p14_ent_507 : DagTree :=
  DagTree.entry 106702099 71959581388 141876545568 []

private noncomputable def p14_sub_508 : DagTree := DagTree.split p14_ent_506 141980709108 p14_ent_507

private noncomputable def p14_ent_509 : DagTree :=
  DagTree.entry 118759488 71943327744 141872349313 [(4, .toTable 1)]

private noncomputable def p14_ent_510 : DagTree :=
  DagTree.entry 118759616 71943344128 141872365825 [(4, .toTable 1)]

private noncomputable def p14_ent_511 : DagTree :=
  DagTree.entry 118775872 71943327745 141872365698 []

private noncomputable def p14_sub_512 : DagTree := DagTree.split p14_ent_510 141991125441 p14_ent_511

private noncomputable def p14_sub_513 : DagTree := DagTree.split p14_ent_509 141991108801 p14_sub_512

private noncomputable def p14_sub_514 : DagTree := DagTree.split p14_sub_508 141983247667 p14_sub_513

private noncomputable def p14_sub_515 : DagTree := DagTree.split p14_sub_505 141980704911 p14_sub_514

noncomputable def p14_chunk_516 : DagTree := p14_sub_515

noncomputable def p14_node_517 : DagTree := DagTree.split p14_chunk_498 141976510599 p14_chunk_516

noncomputable def p14_node_518 : DagTree := DagTree.split p14_node_480 141938307580 p14_node_517

private noncomputable def p14_ent_519 : DagTree :=
  DagTree.entry 118775872 71943327872 141872365825 []

private noncomputable def p14_ent_520 : DagTree :=
  DagTree.entry 118792256 71943344128 141872398465 [(4, .toTable 1)]

private noncomputable def p14_sub_521 : DagTree := DagTree.split p14_ent_519 141991141697 p14_ent_520

private noncomputable def p14_ent_522 : DagTree :=
  DagTree.entry 118792257 71943344256 141872398594 [(4, .toTable 4)]

private noncomputable def p14_ent_523 : DagTree :=
  DagTree.entry 118792384 71943344129 141872398594 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_524 : DagTree := DagTree.split p14_ent_522 141991190851 p14_ent_523

private noncomputable def p14_sub_525 : DagTree := DagTree.split p14_sub_521 141991190721 p14_sub_524

private noncomputable def p14_ent_526 : DagTree :=
  DagTree.entry 118792388 71943344131 141872398600 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_527 : DagTree :=
  DagTree.entry 118792404 71943344139 141872398624 [(4, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_528 : DagTree := DagTree.split p14_ent_526 141991190988 p14_ent_527

private noncomputable def p14_ent_529 : DagTree :=
  DagTree.entry 118792384 71943344384 141872398849 [(4, .toTable 1)]

private noncomputable def p14_ent_530 : DagTree :=
  DagTree.entry 118792386 71943344385 141872398852 [(4, .toTable 1)]

private noncomputable def p14_ent_531 : DagTree :=
  DagTree.entry 118792513 71943344258 141872398852 [(4, .toTable 4)]

private noncomputable def p14_sub_532 : DagTree := DagTree.split p14_ent_530 141991191238 p14_ent_531

private noncomputable def p14_sub_533 : DagTree := DagTree.split p14_ent_529 141991191233 p14_sub_532

private noncomputable def p14_sub_534 : DagTree := DagTree.split p14_sub_528 141991191028 p14_sub_533

private noncomputable def p14_sub_535 : DagTree := DagTree.split p14_sub_525 141991190978 p14_sub_534

noncomputable def p14_chunk_536 : DagTree := p14_sub_535

private noncomputable def p14_ent_537 : DagTree :=
  DagTree.entry 120905728 71941296131 141872463940 []

private noncomputable def p14_ent_538 : DagTree :=
  DagTree.entry 120905736 71941296135 141872463952 []

private noncomputable def p14_sub_539 : DagTree := DagTree.split p14_ent_537 141993369668 p14_ent_538

private noncomputable def p14_ent_540 : DagTree :=
  DagTree.entry 120905728 71941296193 141872464002 []

private noncomputable def p14_ent_541 : DagTree :=
  DagTree.entry 118775872 71947522048 141876560001 []

private noncomputable def p14_sub_542 : DagTree := DagTree.split p14_ent_540 141993369730 p14_ent_541

private noncomputable def p14_sub_543 : DagTree := DagTree.split p14_sub_539 141993369688 p14_sub_542

private noncomputable def p14_ent_544 : DagTree :=
  DagTree.entry 119280915 71947002572 141876545568 []

private noncomputable def p14_ent_545 : DagTree :=
  DagTree.entry 119285011 71946998476 141876545568 []

private noncomputable def p14_sub_546 : DagTree := DagTree.split p14_ent_544 141995826483 p14_ent_545

private noncomputable def p14_ent_547 : DagTree :=
  DagTree.entry 120905728 71945490433 141876658242 []

private noncomputable def p14_ent_548 : DagTree :=
  DagTree.entry 122953920 71943376896 141876592897 [(4, .toTable 2)]

private noncomputable def p14_ent_549 : DagTree :=
  DagTree.entry 122954432 71943377152 141876593665 [(4, .toTable 2)]

private noncomputable def p14_sub_550 : DagTree := DagTree.split p14_ent_548 141999546817 p14_ent_549

private noncomputable def p14_sub_551 : DagTree := DagTree.split p14_ent_547 141997563970 p14_sub_550

private noncomputable def p14_sub_552 : DagTree := DagTree.split p14_sub_546 141995830579 p14_sub_551

private noncomputable def p14_sub_553 : DagTree := DagTree.split p14_sub_543 141995335873 p14_sub_552

noncomputable def p14_chunk_554 : DagTree := p14_sub_553

noncomputable def p14_node_555 : DagTree := DagTree.split p14_chunk_536 141991191365 p14_chunk_554

private noncomputable def p14_ent_556 : DagTree :=
  DagTree.entry 123019456 71943376897 141876658434 [(4, .toTable 4)]

private noncomputable def p14_ent_557 : DagTree :=
  DagTree.entry 123019968 71943377153 141876659202 [(4, .toTable 4)]

private noncomputable def p14_sub_558 : DagTree := DagTree.split p14_ent_556 141999677890 p14_ent_557

private noncomputable def p14_ent_559 : DagTree :=
  DagTree.entry 123019968 71943378176 141876660225 [(4, .toMirror 6)]

private noncomputable def p14_ent_560 : DagTree :=
  DagTree.entry 123478291 71942805196 141876545568 []

private noncomputable def p14_sub_561 : DagTree := DagTree.split p14_ent_559 141999680193 p14_ent_560

private noncomputable def p14_sub_562 : DagTree := DagTree.split p14_sub_558 141999679170 p14_sub_561

private noncomputable def p14_ent_563 : DagTree :=
  DagTree.entry 36987078 72159334401 142006583560 []

private noncomputable def p14_ent_564 : DagTree :=
  DagTree.entry 36987086 72159334417 142006583584 []

private noncomputable def p14_sub_565 : DagTree := DagTree.split p14_ent_563 142043570638 p14_ent_564

private noncomputable def p14_ent_566 : DagTree :=
  DagTree.entry 36987094 72159334409 142006583584 []

private noncomputable def p14_ent_567 : DagTree :=
  DagTree.entry 36987098 72159334405 142006583584 []

private noncomputable def p14_ent_568 : DagTree :=
  DagTree.entry 36991004 72159330307 142006583392 [(2, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_569 : DagTree := DagTree.split p14_ent_567 142043570682 p14_ent_568

private noncomputable def p14_sub_570 : DagTree := DagTree.split p14_ent_566 142043570678 p14_sub_569

private noncomputable def p14_sub_571 : DagTree := DagTree.split p14_sub_565 142043570670 p14_sub_570

private noncomputable def p14_sub_572 : DagTree := DagTree.split p14_sub_562 142000023859 p14_sub_571

noncomputable def p14_chunk_573 : DagTree := p14_sub_572

private noncomputable def p14_ent_574 : DagTree :=
  DagTree.entry 36986973 72159367170 142006616224 []

private noncomputable def p14_ent_575 : DagTree :=
  DagTree.entry 37019971 72159400064 142006682116 []

private noncomputable def p14_sub_576 : DagTree := DagTree.split p14_ent_574 142043603197 p14_ent_575

private noncomputable def p14_ent_577 : DagTree :=
  DagTree.entry 36986967 72163528712 142010777760 []

private noncomputable def p14_ent_578 : DagTree :=
  DagTree.entry 36986971 72163528708 142010777760 []

private noncomputable def p14_sub_579 : DagTree := DagTree.split p14_ent_577 142047764727 p14_ent_578

private noncomputable def p14_sub_580 : DagTree := DagTree.split p14_sub_576 142043702087 p14_sub_579

private noncomputable def p14_ent_581 : DagTree :=
  DagTree.entry 36986973 72163528706 142010777760 []

private noncomputable def p14_ent_582 : DagTree :=
  DagTree.entry 37003483 72163545092 142010810656 []

private noncomputable def p14_sub_583 : DagTree := DagTree.split p14_ent_581 142047764733 p14_ent_582

private noncomputable def p14_ent_584 : DagTree :=
  DagTree.entry 37003485 72163545090 142010810656 []

private noncomputable def p14_ent_585 : DagTree :=
  DagTree.entry 53739980 72142557187 142006559248 []

private noncomputable def p14_ent_586 : DagTree :=
  DagTree.entry 53739982 72142558721 142006560784 []

private noncomputable def p14_sub_587 : DagTree := DagTree.split p14_ent_585 142060299228 p14_ent_586

private noncomputable def p14_sub_588 : DagTree := DagTree.split p14_ent_584 142047814141 p14_sub_587

private noncomputable def p14_sub_589 : DagTree := DagTree.split p14_sub_583 142047814139 p14_sub_588

private noncomputable def p14_sub_590 : DagTree := DagTree.split p14_sub_580 142047764731 p14_sub_589

noncomputable def p14_chunk_591 : DagTree := p14_sub_590

noncomputable def p14_node_592 : DagTree := DagTree.split p14_chunk_573 142043574396 p14_chunk_591

noncomputable def p14_node_593 : DagTree := DagTree.split p14_node_555 141999548097 p14_node_592

noncomputable def p14_node_594 : DagTree := DagTree.split p14_node_518 141991141570 p14_node_593

noncomputable def p14_node_595 : DagTree := DagTree.split p14_node_445 141930325686 p14_node_594

noncomputable def p14_node_596 : DagTree := DagTree.split p14_node_296 141797798012 p14_node_595

private noncomputable def p14_ent_597 : DagTree :=
  DagTree.entry 53764250 72142557253 142006583584 []

private noncomputable def p14_ent_598 : DagTree :=
  DagTree.entry 53764298 72142557205 142006583584 []

private noncomputable def p14_sub_599 : DagTree := DagTree.split p14_ent_597 142060347834 p14_ent_598

private noncomputable def p14_ent_600 : DagTree :=
  DagTree.entry 53764110 72142589953 142006616144 [(0, .toTable 3)]

private noncomputable def p14_ent_601 : DagTree :=
  DagTree.entry 53796866 72142557185 142006616132 [(2, .toTable 6)]

private noncomputable def p14_sub_602 : DagTree := DagTree.split p14_ent_600 142060380254 p14_ent_601

private noncomputable def p14_sub_603 : DagTree := DagTree.split p14_sub_599 142060347882 p14_sub_602

private noncomputable def p14_ent_604 : DagTree :=
  DagTree.entry 53796874 72142557189 142006616144 [(2, .toTable 3)]

private noncomputable def p14_ent_605 : DagTree :=
  DagTree.entry 53764302 72142655505 142006681888 []

private noncomputable def p14_sub_606 : DagTree := DagTree.split p14_ent_604 142060413018 p14_ent_605

private noncomputable def p14_ent_607 : DagTree :=
  DagTree.entry 53764310 72142655497 142006681888 []

private noncomputable def p14_ent_608 : DagTree :=
  DagTree.entry 53764314 72142655493 142006681888 []

private noncomputable def p14_sub_609 : DagTree := DagTree.split p14_ent_607 142060446198 p14_ent_608

private noncomputable def p14_sub_610 : DagTree := DagTree.split p14_sub_606 142060446190 p14_sub_609

private noncomputable def p14_sub_611 : DagTree := DagTree.split p14_sub_603 142060412998 p14_sub_610

noncomputable def p14_chunk_612 : DagTree := p14_sub_611

private noncomputable def p14_ent_613 : DagTree :=
  DagTree.entry 53739982 72146752001 142010754064 []

private noncomputable def p14_ent_614 : DagTree :=
  DagTree.entry 53748166 72146752001 142010762248 []

private noncomputable def p14_sub_615 : DagTree := DagTree.split p14_ent_613 142064494046 p14_ent_614

private noncomputable def p14_ent_616 : DagTree :=
  DagTree.entry 53764110 72146751489 142010777680 [(0, .toTable 6)]

private noncomputable def p14_ent_617 : DagTree :=
  DagTree.entry 53764302 72146784273 142010810656 []

private noncomputable def p14_sub_618 : DagTree := DagTree.split p14_ent_616 142064541790 p14_ent_617

private noncomputable def p14_sub_619 : DagTree := DagTree.split p14_sub_615 142064510414 p14_sub_618

private noncomputable def p14_ent_620 : DagTree :=
  DagTree.entry 53764310 72146784265 142010810656 []

private noncomputable def p14_ent_621 : DagTree :=
  DagTree.entry 53764314 72146784261 142010810656 []

private noncomputable def p14_sub_622 : DagTree := DagTree.split p14_ent_620 142064574966 p14_ent_621

private noncomputable def p14_ent_623 : DagTree :=
  DagTree.entry 53764419 72146784384 142010810884 []

private noncomputable def p14_ent_624 : DagTree :=
  DagTree.entry 57934044 72142557443 142010753568 [(1, .toTable 4), (2, .toTable 1), (4, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76437524739, next0 := 154895655456, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647868636, opp0 := 76437524739, next0 := 154895655456, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_625 : DagTree :=
  DagTree.entry 57934274 72142557697 142010754052 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_sub_626 : DagTree := DagTree.split p14_ent_624 142068687612 p14_ent_625

private noncomputable def p14_sub_627 : DagTree := DagTree.split p14_ent_623 142064575303 p14_sub_626

private noncomputable def p14_sub_628 : DagTree := DagTree.split p14_sub_622 142064574970 p14_sub_627

private noncomputable def p14_sub_629 : DagTree := DagTree.split p14_sub_619 142064574958 p14_sub_628

noncomputable def p14_chunk_630 : DagTree := p14_sub_629

noncomputable def p14_node_631 : DagTree := DagTree.split p14_chunk_612 142060446202 p14_chunk_630

private noncomputable def p14_ent_632 : DagTree :=
  DagTree.entry 57934282 72142557701 142010754064 [(2, .toTable 2)]

private noncomputable def p14_ent_633 : DagTree :=
  DagTree.entry 57935296 72142557697 142010755074 [(0, .toTable 2), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326370752, opp0 := 72142565889, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 326370752, opp0 := 72142565889, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57943488, opp0 := 72410993153, next0 := 142279198722, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57943488, opp0 := 72410993153, next0 := 142279198722, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647869888, opp0 := 76437524993, next0 := 154895656962, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 8647869888, opp0 := 76437524993, next0 := 154895656962, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 4)]

private noncomputable def p14_sub_634 : DagTree := DagTree.split p14_ent_632 142068688346 p14_ent_633

private noncomputable def p14_ent_635 : DagTree :=
  DagTree.entry 57934556 72142565635 142010762272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326370012, opp0 := 72142566659, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 326370012, opp0 := 72142566659, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57935580, opp0 := 72411001091, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57935580, opp0 := 72411001091, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_ent_636 : DagTree :=
  DagTree.entry 57942466 72142558721 142010763268 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57942470, opp0 := 72410994177, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57942470, opp0 := 72410994177, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p14_sub_637 : DagTree := DagTree.split p14_ent_635 142068696828 p14_ent_636

private noncomputable def p14_sub_638 : DagTree := DagTree.split p14_sub_634 142068690370 p14_sub_637

private noncomputable def p14_ent_639 : DagTree :=
  DagTree.entry 57943488 72142557699 142010763268 [(4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57943492, opp0 := 72410993155, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57943492, opp0 := 72410993155, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p14_ent_640 : DagTree :=
  DagTree.entry 57950658 72142565889 142010778628 []

private noncomputable def p14_sub_641 : DagTree := DagTree.split p14_ent_639 142068706756 p14_ent_640

private noncomputable def p14_ent_642 : DagTree :=
  DagTree.entry 57950666 72142565893 142010778640 []

private noncomputable def p14_ent_643 : DagTree :=
  DagTree.entry 57958401 72142589952 142010810434 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393857, opp0 := 72142655488, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393857, opp0 := 72142655488, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023937, opp0 := 72411025408, next0 := 142279311426, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023937, opp0 := 72411025408, next0 := 142279311426, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p14_ent_644 : DagTree :=
  DagTree.entry 57958405 72142589954 142010810440 [(0, .toTable 0), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393861, opp0 := 72142655490, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393861, opp0 := 72142655490, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023941, opp0 := 72411025410, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023941, opp0 := 72411025410, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p14_sub_645 : DagTree := DagTree.split p14_ent_643 142068768835 p14_ent_644

private noncomputable def p14_sub_646 : DagTree := DagTree.split p14_ent_642 142068729306 p14_sub_645

private noncomputable def p14_sub_647 : DagTree := DagTree.split p14_sub_641 142068729286 p14_sub_646

private noncomputable def p14_sub_648 : DagTree := DagTree.split p14_sub_638 142068705734 p14_sub_647

noncomputable def p14_chunk_649 : DagTree := p14_sub_648

private noncomputable def p14_ent_650 : DagTree :=
  DagTree.entry 57958414 72142589969 142010810464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393870, opp0 := 72142655505, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393870, opp0 := 72142655505, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_ent_651 : DagTree :=
  DagTree.entry 57958421 72142589962 142010810464 [(2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393877, opp0 := 72142655498, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393877, opp0 := 72142655498, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 58023957, opp0 := 72411025418, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 58023957, opp0 := 72411025418, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p14_sub_652 : DagTree := DagTree.split p14_ent_650 142068768878 p14_ent_651

private noncomputable def p14_ent_653 : DagTree :=
  DagTree.entry 57958422 72142589961 142010810464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_ent_654 : DagTree :=
  DagTree.entry 57958426 72142589957 142010810464 [(1, .toTable 1), (2, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_sub_655 : DagTree := DagTree.split p14_ent_653 142068768886 p14_ent_654

private noncomputable def p14_sub_656 : DagTree := DagTree.split p14_sub_652 142068768885 p14_sub_655

private noncomputable def p14_ent_657 : DagTree :=
  DagTree.entry 57958542 72142590033 142010810656 []

private noncomputable def p14_ent_658 : DagTree :=
  DagTree.entry 57958550 72142590025 142010810656 []

private noncomputable def p14_sub_659 : DagTree := DagTree.split p14_ent_657 142068769198 p14_ent_658

private noncomputable def p14_ent_660 : DagTree :=
  DagTree.entry 57958554 72142590021 142010810656 []

private noncomputable def p14_ent_661 : DagTree :=
  DagTree.entry 57991178 72142622725 142010875984 [(0, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326426634, opp0 := 72142622741, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326426634, opp0 := 72142622741, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 1), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57991194, opp0 := 72411058181, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 57991194, opp0 := 72411058181, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p14_ent_662 : DagTree :=
  DagTree.entry 57991306 72142622789 142010876176 []

private noncomputable def p14_sub_663 : DagTree := DagTree.split p14_ent_661 142068867162 p14_ent_662

private noncomputable def p14_sub_664 : DagTree := DagTree.split p14_ent_660 142068769210 p14_sub_663

private noncomputable def p14_sub_665 : DagTree := DagTree.split p14_sub_659 142068769206 p14_sub_664

private noncomputable def p14_sub_666 : DagTree := DagTree.split p14_sub_656 142068768890 p14_sub_665

noncomputable def p14_chunk_667 : DagTree := p14_sub_666

noncomputable def p14_node_668 : DagTree := DagTree.split p14_chunk_649 142068768845 p14_chunk_667

noncomputable def p14_node_669 : DagTree := DagTree.split p14_node_631 142068688326 p14_node_668

private noncomputable def p14_ent_670 : DagTree :=
  DagTree.entry 67940572 72126316547 142004519200 [(1, .toTable 3)]

private noncomputable def p14_ent_671 : DagTree :=
  DagTree.entry 70037724 72126316803 142006616608 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_672 : DagTree := DagTree.split p14_ent_670 142072459772 p14_ent_671

private noncomputable def p14_ent_673 : DagTree :=
  DagTree.entry 102002764 72094318595 142006583440 []

private noncomputable def p14_ent_674 : DagTree :=
  DagTree.entry 104079389 72092241922 142006583392 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 108273693, opp0 := 72092241986, next0 := 142010777760, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 108273693, opp0 := 72092241986, next0 := 142010777760, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399046685, opp0 := 72096436226, next0 := 146305744992, footprint := 18, threats := ⟨50331840, 524288, 4098, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 4399046685, opp0 := 72096436226, next0 := 146305744992, footprint := 109, threats := ⟨209380454403, 7731167, 794817, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4399046685, opp0 := 72360677378, next0 := 146569986144, footprint := 10, threats := ⟨786624, 299584, 130, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 4399046685, opp0 := 72360677378, next0 := 146569986144, footprint := 117, threats := ⟨209429999619, 7955871, 798785, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p14_sub_675 : DagTree := DagTree.split p14_ent_673 142108586204 p14_ent_674

private noncomputable def p14_sub_676 : DagTree := DagTree.split p14_sub_672 142076654332 p14_sub_675

private noncomputable def p14_ent_677 : DagTree :=
  DagTree.entry 118759616 72077545472 142006567169 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_678 : DagTree :=
  DagTree.entry 118760128 72077545728 142006567937 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (2, .toTable 2), (3, .toTable 5), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_679 : DagTree := DagTree.split p14_ent_677 142125326785 p14_ent_678

private noncomputable def p14_ent_680 : DagTree :=
  DagTree.entry 118759872 72077561856 142006583809 [(1, .toTable 2)]

private noncomputable def p14_ent_681 : DagTree :=
  DagTree.entry 118792384 72077561856 142006616321 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toTable 1), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toTable 1), (4, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (5, .toMirror 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_682 : DagTree :=
  DagTree.entry 118792640 72077562368 142006617089 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_683 : DagTree := DagTree.split p14_ent_681 142125408705 p14_ent_682

private noncomputable def p14_sub_684 : DagTree := DagTree.split p14_ent_680 142125343681 p14_sub_683

private noncomputable def p14_sub_685 : DagTree := DagTree.split p14_sub_679 142125328065 p14_sub_684

private noncomputable def p14_sub_686 : DagTree := DagTree.split p14_sub_676 142110662781 p14_sub_685

noncomputable def p14_chunk_687 : DagTree := p14_sub_686

private noncomputable def p14_ent_688 : DagTree :=
  DagTree.entry 118792896 72077562112 142006617089 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_689 : DagTree :=
  DagTree.entry 118792898 72077562113 142006617092 [(1, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_690 : DagTree := DagTree.split p14_ent_688 142125409985 p14_ent_689

private noncomputable def p14_ent_691 : DagTree :=
  DagTree.entry 118759872 72081739776 142010761729 []

private noncomputable def p14_ent_692 : DagTree :=
  DagTree.entry 118792640 72081756160 142010810881 []

private noncomputable def p14_sub_693 : DagTree := DagTree.split p14_ent_691 142129521601 p14_ent_692

private noncomputable def p14_sub_694 : DagTree := DagTree.split p14_sub_690 142125409990 p14_sub_693

private noncomputable def p14_ent_695 : DagTree :=
  DagTree.entry 123019456 72077594624 142010876161 [(0, .toTable 4), (1, .toTable 1), (4, .toMirror 6), (5, .toMirror 5), (6, .toTable 4)]

private noncomputable def p14_ent_696 : DagTree :=
  DagTree.entry 123019968 72077594880 142010876929 [(0, .toTable 4), (1, .toMirror 6), (4, .toMirror 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 4)]

private noncomputable def p14_sub_697 : DagTree := DagTree.split p14_ent_695 142133895617 p14_ent_696

private noncomputable def p14_ent_698 : DagTree :=
  DagTree.entry 171188366 72025116737 142006567184 []

private noncomputable def p14_ent_699 : DagTree :=
  DagTree.entry 171205262 72025117009 142006584352 []

private noncomputable def p14_ent_700 : DagTree :=
  DagTree.entry 171205270 72025117001 142006584352 []

private noncomputable def p14_sub_701 : DagTree := DagTree.split p14_ent_699 142177789614 p14_ent_700

private noncomputable def p14_sub_702 : DagTree := DagTree.split p14_ent_698 142177755550 p14_sub_701

private noncomputable def p14_sub_703 : DagTree := DagTree.split p14_sub_697 142133896897 p14_sub_702

private noncomputable def p14_sub_704 : DagTree := DagTree.split p14_sub_694 142129603521 p14_sub_703

noncomputable def p14_chunk_705 : DagTree := p14_sub_704

noncomputable def p14_node_706 : DagTree := DagTree.split p14_chunk_687 142125409729 p14_chunk_705

private noncomputable def p14_ent_707 : DagTree :=
  DagTree.entry 171205274 72025116997 142006584352 []

private noncomputable def p14_ent_708 : DagTree :=
  DagTree.entry 175465110 72025150793 142010877984 [(4, .toTable 6)]

private noncomputable def p14_sub_709 : DagTree := DagTree.split p14_ent_707 142177789626 p14_ent_708

private noncomputable def p14_ent_710 : DagTree :=
  DagTree.entry 187957442 72008347649 142006567172 [(0, .toTable 0), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 0), (4, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_711 : DagTree :=
  DagTree.entry 187957450 72008347653 142006567184 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 2), (4, .toTable 1), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_712 : DagTree := DagTree.split p14_ent_710 142194524614 p14_ent_711

private noncomputable def p14_sub_713 : DagTree := DagTree.split p14_sub_709 142186343094 p14_sub_712

private noncomputable def p14_ent_714 : DagTree :=
  DagTree.entry 187957446 72008347905 142006567432 [(0, .toTable 0), (1, .toTable 2), (2, .toTable 2), (3, .toTable 0), (4, .toTable 0), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toTable 0)]

private noncomputable def p14_ent_715 : DagTree :=
  DagTree.entry 187957462 72008347913 142006567456 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_sub_716 : DagTree := DagTree.split p14_ent_714 142194524878 p14_ent_715

private noncomputable def p14_ent_717 : DagTree :=
  DagTree.entry 187957466 72008347909 142006567456 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 1), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_ent_718 : DagTree :=
  DagTree.entry 187957468 72008347907 142006567456 [(1, .toTable 2), (2, .toTable 2), (3, .toTable 4), (4, .toTable 3), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_719 : DagTree :=
  DagTree.entry 187957700 72008347651 142006567432 []

private noncomputable def p14_sub_720 : DagTree := DagTree.split p14_ent_718 142194524924 p14_ent_719

private noncomputable def p14_sub_721 : DagTree := DagTree.split p14_ent_717 142194524922 p14_sub_720

private noncomputable def p14_sub_722 : DagTree := DagTree.split p14_sub_716 142194524918 p14_sub_721

private noncomputable def p14_sub_723 : DagTree := DagTree.split p14_sub_713 142194524634 p14_sub_722

noncomputable def p14_chunk_724 : DagTree := p14_sub_723

private noncomputable def p14_ent_725 : DagTree :=
  DagTree.entry 187957706 72008347669 142006567456 [(1, .toTable 2)]

private noncomputable def p14_ent_726 : DagTree :=
  DagTree.entry 187973830 72008348417 142006584328 [(4, .toTable 2)]

private noncomputable def p14_sub_727 : DagTree := DagTree.split p14_ent_725 142194525162 p14_ent_726

private noncomputable def p14_ent_728 : DagTree :=
  DagTree.entry 187973846 72008348425 142006584352 [(4, .toTable 1)]

private noncomputable def p14_ent_729 : DagTree :=
  DagTree.entry 187973850 72008348421 142006584352 [(4, .toTable 1)]

private noncomputable def p14_sub_730 : DagTree := DagTree.split p14_ent_728 142194558198 p14_ent_729

private noncomputable def p14_sub_731 : DagTree := DagTree.split p14_sub_727 142194558158 p14_sub_730

private noncomputable def p14_ent_732 : DagTree :=
  DagTree.entry 187973852 72008348419 142006584352 [(4, .toTable 2)]

private noncomputable def p14_ent_733 : DagTree :=
  DagTree.entry 187974090 72008348181 142006584352 [(4, .toTable 2)]

private noncomputable def p14_sub_734 : DagTree := DagTree.split p14_ent_732 142194558204 p14_ent_733

private noncomputable def p14_ent_735 : DagTree :=
  DagTree.entry 187974346 72008347925 142006584352 []

private noncomputable def p14_ent_736 : DagTree :=
  DagTree.entry 187974348 72008347923 142006584352 []

private noncomputable def p14_ent_737 : DagTree :=
  DagTree.entry 187974356 72008347915 142006584352 []

private noncomputable def p14_sub_738 : DagTree := DagTree.split p14_ent_736 142194558700 p14_ent_737

private noncomputable def p14_sub_739 : DagTree := DagTree.split p14_ent_735 142194558698 p14_sub_738

private noncomputable def p14_sub_740 : DagTree := DagTree.split p14_sub_734 142194558442 p14_sub_739

private noncomputable def p14_sub_741 : DagTree := DagTree.split p14_sub_731 142194558202 p14_sub_740

noncomputable def p14_chunk_742 : DagTree := p14_sub_741

noncomputable def p14_node_743 : DagTree := DagTree.split p14_chunk_724 142194525132 p14_chunk_742

noncomputable def p14_node_744 : DagTree := DagTree.split p14_node_706 142177789622 p14_node_743

noncomputable def p14_node_745 : DagTree := DagTree.split p14_node_669 142068867482 p14_node_744

private noncomputable def p14_ent_746 : DagTree :=
  DagTree.entry 187981830 72008372289 142006616200 [(0, .toTable 1), (2, .toTable 1), (3, .toTable 1), (4, .toTable 0), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_747 : DagTree :=
  DagTree.entry 187981958 72008372297 142006616336 []

private noncomputable def p14_sub_748 : DagTree := DagTree.split p14_ent_746 142194598030 p14_ent_747

private noncomputable def p14_ent_749 : DagTree :=
  DagTree.entry 187982350 72008372673 142006617104 [(0, .toTable 3)]

private noncomputable def p14_ent_750 : DagTree :=
  DagTree.entry 187990214 72008364289 142006616584 []

private noncomputable def p14_sub_751 : DagTree := DagTree.split p14_ent_749 142194599454 p14_ent_750

private noncomputable def p14_sub_752 : DagTree := DagTree.split p14_sub_748 142194598294 p14_sub_751

private noncomputable def p14_ent_753 : DagTree :=
  DagTree.entry 187990230 72008364297 142006616608 []

private noncomputable def p14_ent_754 : DagTree :=
  DagTree.entry 187990234 72008364293 142006616608 []

private noncomputable def p14_sub_755 : DagTree := DagTree.split p14_ent_753 142194606838 p14_ent_754

private noncomputable def p14_ent_756 : DagTree :=
  DagTree.entry 187990236 72008364291 142006616608 []

private noncomputable def p14_ent_757 : DagTree :=
  DagTree.entry 187981958 72008437825 142006681864 []

private noncomputable def p14_sub_758 : DagTree := DagTree.split p14_ent_756 142194606844 p14_ent_757

private noncomputable def p14_sub_759 : DagTree := DagTree.split p14_sub_755 142194606842 p14_sub_758

private noncomputable def p14_sub_760 : DagTree := DagTree.split p14_sub_752 142194606798 p14_sub_759

noncomputable def p14_chunk_761 : DagTree := p14_sub_760

private noncomputable def p14_ent_762 : DagTree :=
  DagTree.entry 188014594 72008405057 142006681732 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 34))), (3, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (4, .toExpr 1 (C4Expr.staticThreat (.steady 34))), (6, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_ent_763 : DagTree :=
  DagTree.entry 187957446 72012541953 142010761480 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (4, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toTable 1)]

private noncomputable def p14_sub_764 : DagTree := DagTree.split p14_ent_762 142194696326 p14_ent_763

private noncomputable def p14_ent_765 : DagTree :=
  DagTree.entry 187957454 72012542209 142010761744 [(0, .toTable 1)]

private noncomputable def p14_ent_766 : DagTree :=
  DagTree.entry 187957702 72012541961 142010761744 []

private noncomputable def p14_sub_767 : DagTree := DagTree.split p14_ent_765 142198719198 p14_ent_766

private noncomputable def p14_sub_768 : DagTree := DagTree.split p14_sub_764 142198718926 p14_sub_767

private noncomputable def p14_ent_769 : DagTree :=
  DagTree.entry 187957966 72012542225 142010762272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 456393422, opp0 := 72012543249, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 16, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 456393422, opp0 := 72012543249, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255439, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_ent_770 : DagTree :=
  DagTree.entry 187957974 72012542217 142010762272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 456393430, opp0 := 72012543241, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 456393430, opp0 := 72012543241, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958998, opp0 := 72280977673, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_sub_771 : DagTree := DagTree.split p14_ent_769 142198720238 p14_ent_770

private noncomputable def p14_ent_772 : DagTree :=
  DagTree.entry 187957978 72012542213 142010762272 [(1, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 456393434, opp0 := 72012543237, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 456393434, opp0 := 72012543237, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187959002, opp0 := 72280977669, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_ent_773 : DagTree :=
  DagTree.entry 187973834 72012541957 142010777872 [(4, .toExpr 2 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_ent_774 : DagTree :=
  DagTree.entry 187981958 72012566593 142010810632 []

private noncomputable def p14_sub_775 : DagTree := DagTree.split p14_ent_773 142198751706 p14_ent_774

private noncomputable def p14_sub_776 : DagTree := DagTree.split p14_ent_772 142198720250 p14_sub_775

private noncomputable def p14_sub_777 : DagTree := DagTree.split p14_sub_771 142198720246 p14_sub_776

private noncomputable def p14_sub_778 : DagTree := DagTree.split p14_sub_768 142198719446 p14_sub_777

noncomputable def p14_chunk_779 : DagTree := p14_sub_778

noncomputable def p14_node_780 : DagTree := DagTree.split p14_chunk_761 142194663822 p14_chunk_779

private noncomputable def p14_ent_781 : DagTree :=
  DagTree.entry 187981966 72012566609 142010810656 []

private noncomputable def p14_ent_782 : DagTree :=
  DagTree.entry 188040640 72012575233 142010877954 [(4, .toMirror 6)]

private noncomputable def p14_sub_783 : DagTree := DagTree.split p14_ent_781 142198792622 p14_ent_782

private noncomputable def p14_ent_784 : DagTree :=
  DagTree.entry 188072386 72012543493 142010877960 [(4, .toTable 0)]

private noncomputable def p14_ent_785 : DagTree :=
  DagTree.entry 192176654 72008372689 142010811424 [(1, .toTable 6), (2, .toTable 6), (4, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_sub_786 : DagTree := DagTree.split p14_ent_784 142198950346 p14_ent_785

private noncomputable def p14_sub_787 : DagTree := DagTree.split p14_sub_783 142198918594 p14_sub_786

private noncomputable def p14_ent_788 : DagTree :=
  DagTree.entry 192177670 72008372681 142010812432 [(0, .toTable 2), (2, .toTable 6), (4, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_ent_789 : DagTree :=
  DagTree.entry 192169408 72008446465 142010877954 [(4, .toMirror 6)]

private noncomputable def p14_sub_790 : DagTree := DagTree.split p14_ent_788 142202990102 p14_ent_789

private noncomputable def p14_ent_791 : DagTree :=
  DagTree.entry 192176270 72008438097 142010876448 [(4, .toTable 6)]

private noncomputable def p14_ent_792 : DagTree :=
  DagTree.entry 192176278 72008438089 142010876448 [(4, .toTable 6)]

private noncomputable def p14_ent_793 : DagTree :=
  DagTree.entry 192176282 72008438085 142010876448 [(4, .toTable 6)]

private noncomputable def p14_sub_794 : DagTree := DagTree.split p14_ent_792 142203052726 p14_ent_793

private noncomputable def p14_sub_795 : DagTree := DagTree.split p14_ent_791 142203052718 p14_sub_794

private noncomputable def p14_sub_796 : DagTree := DagTree.split p14_sub_790 142203047362 p14_sub_795

private noncomputable def p14_sub_797 : DagTree := DagTree.split p14_sub_787 142202988078 p14_sub_796

noncomputable def p14_chunk_798 : DagTree := p14_sub_797

private noncomputable def p14_ent_799 : DagTree :=
  DagTree.entry 192243206 72008372697 142010877984 [(4, .toTable 6)]

private noncomputable def p14_ent_800 : DagTree :=
  DagTree.entry 238329877 71958024266 142006616224 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_sub_801 : DagTree := DagTree.split p14_ent_799 142203121190 p14_ent_800

private noncomputable def p14_ent_802 : DagTree :=
  DagTree.entry 238329863 71962218568 142010810512 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 34)))]

private noncomputable def p14_ent_803 : DagTree :=
  DagTree.entry 53749190 72415187457 142279198728 []

private noncomputable def p14_sub_804 : DagTree := DagTree.split p14_ent_802 142249140375 p14_ent_803

private noncomputable def p14_sub_805 : DagTree := DagTree.split p14_sub_801 142244946101 p14_sub_804

private noncomputable def p14_ent_806 : DagTree :=
  DagTree.entry 57942236 72410992899 142279197216 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57943260, opp0 := 72410993411, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57943260, opp0 := 72410993411, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647876828, opp0 := 76705960195, next0 := 155164099104, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647876828, opp0 := 76705960195, next0 := 155164099104, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 6)]

private noncomputable def p14_ent_807 : DagTree :=
  DagTree.entry 57942466 72410993153 142279197700 [(1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 57942470, opp0 := 72410994177, next0 := 142279198728, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 57942470, opp0 := 72410994177, next0 := 142279198728, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p14_sub_808 : DagTree := DagTree.split p14_ent_806 142337139452 p14_ent_807

private noncomputable def p14_ent_809 : DagTree :=
  DagTree.entry 57942748 72411009283 142279214112 [(2, .toTable 2)]

private noncomputable def p14_ent_810 : DagTree :=
  DagTree.entry 57958478 72411025425 142279245984 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893070, opp0 := 76705992721, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893070, opp0 := 76705992721, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_ent_811 : DagTree :=
  DagTree.entry 57958486 72411025417 142279245984 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893078, opp0 := 76705992713, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893078, opp0 := 76705992713, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_sub_812 : DagTree := DagTree.split p14_ent_810 142337204462 p14_ent_811

private noncomputable def p14_sub_813 : DagTree := DagTree.split p14_ent_809 142337156860 p14_sub_812

private noncomputable def p14_sub_814 : DagTree := DagTree.split p14_sub_808 142337140166 p14_sub_813

private noncomputable def p14_sub_815 : DagTree := DagTree.split p14_sub_805 142332947918 p14_sub_814

noncomputable def p14_chunk_816 : DagTree := p14_sub_815

noncomputable def p14_node_817 : DagTree := DagTree.split p14_chunk_798 142203052730 p14_chunk_816

noncomputable def p14_node_818 : DagTree := DagTree.split p14_node_780 142198792590 p14_node_817

private noncomputable def p14_ent_819 : DagTree :=
  DagTree.entry 57958490 72411025413 142279245984 [(2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8647893082, opp0 := 76705992709, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8647893082, opp0 := 76705992709, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_ent_820 : DagTree :=
  DagTree.entry 58008284 72411042051 142279312416 [(1, .toTable 6)]

private noncomputable def p14_sub_821 : DagTree := DagTree.split p14_ent_819 142337204474 p14_ent_820

private noncomputable def p14_ent_822 : DagTree :=
  DagTree.entry 175464590 72293584977 142279311648 [(1, .toTable 6)]

private noncomputable def p14_ent_823 : DagTree :=
  DagTree.entry 175465114 72293585221 142279312416 [(1, .toTable 6)]

private noncomputable def p14_sub_824 : DagTree := DagTree.split p14_ent_822 142454776238 p14_ent_823

private noncomputable def p14_sub_825 : DagTree := DagTree.split p14_sub_821 142337320700 p14_sub_824

private noncomputable def p14_ent_826 : DagTree :=
  DagTree.entry 175465102 72293586241 142279313424 [(0, .toTable 6)]

private noncomputable def p14_ent_827 : DagTree :=
  DagTree.entry 187957446 72276783105 142275002632 [(0, .toTable 1), (1, .toTable 0), (2, .toExpr 2 (C4Expr.staticThreat (.steady 34))), (3, .toTable 1), (5, .toExpr 5 (C4Expr.staticThreat (.steady 1))), (6, .toTable 1)]

private noncomputable def p14_sub_828 : DagTree := DagTree.split p14_ent_826 142454778526 p14_ent_827

private noncomputable def p14_ent_829 : DagTree :=
  DagTree.entry 187957454 72276783361 142275002896 [(0, .toTable 1)]

private noncomputable def p14_ent_830 : DagTree :=
  DagTree.entry 187957702 72276783113 142275002896 []

private noncomputable def p14_ent_831 : DagTree :=
  DagTree.entry 187957706 72276783109 142275002896 [(1, .toTable 2)]

private noncomputable def p14_sub_832 : DagTree := DagTree.split p14_ent_830 142462960598 p14_ent_831

private noncomputable def p14_sub_833 : DagTree := DagTree.split p14_ent_829 142462960350 p14_sub_832

private noncomputable def p14_sub_834 : DagTree := DagTree.split p14_sub_828 142462960078 p14_sub_833

private noncomputable def p14_sub_835 : DagTree := DagTree.split p14_sub_825 142454777530 p14_sub_834

noncomputable def p14_chunk_836 : DagTree := p14_sub_835

private noncomputable def p14_ent_837 : DagTree :=
  DagTree.entry 187957966 72276783377 142275003424 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152270, opp0 := 72276784401, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152270, opp0 := 72276784401, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 65536, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 187958990, opp0 := 72280977681, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_ent_838 : DagTree :=
  DagTree.entry 187973852 72276783363 142275019296 [(1, .toTable 2), (2, .toTable 3), (3, .toTable 2), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_839 : DagTree := DagTree.split p14_ent_837 142462961390 p14_ent_838

private noncomputable def p14_ent_840 : DagTree :=
  DagTree.entry 187974090 72276783621 142275019792 [(0, .toTable 2), (1, .toTable 3), (2, .toTable 3), (3, .toTable 2), (5, .toExpr 5 (C4Expr.staticThreat (.steady 4))), (6, .toTable 2)]

private noncomputable def p14_ent_841 : DagTree :=
  DagTree.entry 187974870 72276783881 142275020832 [(2, .toTable 3)]

private noncomputable def p14_sub_842 : DagTree := DagTree.split p14_ent_840 142462993882 p14_ent_841

private noncomputable def p14_sub_843 : DagTree := DagTree.split p14_sub_839 142462993148 p14_sub_842

private noncomputable def p14_ent_844 : DagTree :=
  DagTree.entry 187974874 72276783877 142275020832 [(2, .toTable 3)]

private noncomputable def p14_ent_845 : DagTree :=
  DagTree.entry 187981838 72276807745 142275051664 [(0, .toTable 3)]

private noncomputable def p14_sub_846 : DagTree := DagTree.split p14_ent_844 142462995706 p14_ent_845

private noncomputable def p14_ent_847 : DagTree :=
  DagTree.entry 187982210 72276807745 142275052036 []

private noncomputable def p14_ent_848 : DagTree :=
  DagTree.entry 188006598 72276783873 142275052552 [(1, .toTable 0)]

private noncomputable def p14_ent_849 : DagTree :=
  DagTree.entry 188006620 72276783875 142275052576 [(1, .toTable 3)]

private noncomputable def p14_sub_850 : DagTree := DagTree.split p14_ent_848 142463059150 p14_ent_849

private noncomputable def p14_sub_851 : DagTree := DagTree.split p14_ent_847 142463034246 p14_sub_850

private noncomputable def p14_sub_852 : DagTree := DagTree.split p14_sub_846 142463033502 p14_sub_851

private noncomputable def p14_sub_853 : DagTree := DagTree.split p14_sub_843 142462995702 p14_sub_852

noncomputable def p14_chunk_854 : DagTree := p14_sub_853

noncomputable def p14_node_855 : DagTree := DagTree.split p14_chunk_836 142462960602 p14_chunk_854

private noncomputable def p14_ent_856 : DagTree :=
  DagTree.entry 188006858 72276783637 142275052576 []

private noncomputable def p14_ent_857 : DagTree :=
  DagTree.entry 188006606 72276784897 142275053584 [(0, .toTable 3)]

private noncomputable def p14_sub_858 : DagTree := DagTree.split p14_ent_856 142463059434 p14_ent_857

private noncomputable def p14_ent_859 : DagTree :=
  DagTree.entry 187957702 72280977409 142279197192 []

private noncomputable def p14_ent_860 : DagTree :=
  DagTree.entry 188006620 72280977667 142279246368 []

private noncomputable def p14_sub_861 : DagTree := DagTree.split p14_ent_859 142467154894 p14_ent_860

private noncomputable def p14_sub_862 : DagTree := DagTree.split p14_sub_858 142463060190 p14_sub_861

private noncomputable def p14_ent_863 : DagTree :=
  DagTree.entry 188006858 72280977925 142279246864 [(1, .toTable 2)]

private noncomputable def p14_ent_864 : DagTree :=
  DagTree.entry 188048026 72281002309 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8777982618, opp0 := 76575969605, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8777982618, opp0 := 76575969605, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_865 : DagTree := DagTree.split p14_ent_863 142467253722 p14_ent_864

private noncomputable def p14_ent_866 : DagTree :=
  DagTree.entry 188072394 72280978949 142279313424 [(0, .toTable 6), (6, .toTable 0)]

private noncomputable def p14_ent_867 : DagTree :=
  DagTree.entry 192151772 72276783363 142279197216 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152796, opp0 := 72276783875, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152796, opp0 := 72276783875, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 76571750659, next0 := 155164099104, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 8782086364, opp0 := 76571750659, next0 := 155164099104, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_868 : DagTree :=
  DagTree.entry 192152266 72276783365 142279197712 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192153290, opp0 := 72276783381, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 192152282, opp0 := 72276784389, next0 := 142279198752, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 192152282, opp0 := 72276784389, next0 := 142279198752, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 0)]

private noncomputable def p14_sub_869 : DagTree := DagTree.split p14_ent_867 142471348988 p14_ent_868

private noncomputable def p14_sub_870 : DagTree := DagTree.split p14_ent_866 142467385818 p14_sub_869

private noncomputable def p14_sub_871 : DagTree := DagTree.split p14_sub_865 142467360442 p14_sub_870

private noncomputable def p14_sub_872 : DagTree := DagTree.split p14_sub_862 142467252988 p14_sub_871

noncomputable def p14_chunk_873 : DagTree := p14_sub_872

private noncomputable def p14_ent_874 : DagTree :=
  DagTree.entry 192168138 72276783365 142279213584 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102730, opp0 := 76571750661, next0 := 155164115472, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8782102730, opp0 := 76571750661, next0 := 155164115472, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p14_ent_875 : DagTree :=
  DagTree.entry 192168140 72276783363 142279213584 [(0, .toTable 1), (1, .toTable 0), (2, .toTable 0), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102732, opp0 := 76571750659, next0 := 155164115472, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 8782102732, opp0 := 76571750659, next0 := 155164115472, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p14_sub_876 : DagTree := DagTree.split p14_ent_874 142471381722 p14_ent_875

private noncomputable def p14_ent_877 : DagTree :=
  DagTree.entry 192168154 72276783877 142279214112 [(1, .toTable 6), (2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102746, opp0 := 76571751173, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8782102746, opp0 := 76571751173, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_878 : DagTree :=
  DagTree.entry 192168156 72276783875 142279214112 [(1, .toTable 2), (2, .toTable 2), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571751171, next0 := 155164116000, footprint := 34, threats := ⟨3221225664, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571751171, next0 := 155164116000, footprint := 93, threats := ⟨206209560579, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_879 : DagTree := DagTree.split p14_ent_877 142471382266 p14_ent_878

private noncomputable def p14_sub_880 : DagTree := DagTree.split p14_sub_876 142471381724 p14_sub_879

private noncomputable def p14_ent_881 : DagTree :=
  DagTree.entry 192168650 72276783381 142279214112 [(2, .toTable 6)]

private noncomputable def p14_ent_882 : DagTree :=
  DagTree.entry 192168652 72276783379 142279214112 [(2, .toTable 6)]

private noncomputable def p14_sub_883 : DagTree := DagTree.split p14_ent_881 142471382762 p14_ent_882

private noncomputable def p14_ent_884 : DagTree :=
  DagTree.entry 192168658 72276783373 142279214112 [(2, .toTable 2)]

private noncomputable def p14_ent_885 : DagTree :=
  DagTree.entry 192168660 72276783371 142279214112 [(2, .toTable 2)]

private noncomputable def p14_ent_886 : DagTree :=
  DagTree.entry 192168394 72276784645 142279215120 [(2, .toTable 6)]

private noncomputable def p14_sub_887 : DagTree := DagTree.split p14_ent_885 142471382772 p14_ent_886

private noncomputable def p14_sub_888 : DagTree := DagTree.split p14_ent_884 142471382770 p14_sub_887

private noncomputable def p14_sub_889 : DagTree := DagTree.split p14_sub_883 142471382764 p14_sub_888

private noncomputable def p14_sub_890 : DagTree := DagTree.split p14_sub_880 142471382268 p14_sub_889

noncomputable def p14_chunk_891 : DagTree := p14_sub_890

noncomputable def p14_node_892 : DagTree := DagTree.split p14_chunk_873 142471349978 p14_chunk_891

noncomputable def p14_node_893 : DagTree := DagTree.split p14_node_855 142463059196 p14_node_892

noncomputable def p14_node_894 : DagTree := DagTree.split p14_node_818 142337204470 p14_node_893

noncomputable def p14_node_895 : DagTree := DagTree.split p14_node_745 142194558708 p14_node_894

private noncomputable def p14_ent_896 : DagTree :=
  DagTree.entry 192168156 72276816131 142279246368 [(1, .toTable 2), (2, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571783427, next0 := 155164148256, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8782102748, opp0 := 76571783427, next0 := 155164148256, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_897 : DagTree :=
  DagTree.entry 192168394 72276816389 142279246864 [(0, .toTable 6), (1, .toTable 6), (2, .toTable 6), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 1)]

private noncomputable def p14_sub_898 : DagTree := DagTree.split p14_ent_896 142471414524 p14_ent_897

private noncomputable def p14_ent_899 : DagTree :=
  DagTree.entry 192169174 72276816649 142279247904 [(2, .toTable 6)]

private noncomputable def p14_ent_900 : DagTree :=
  DagTree.entry 192169178 72276816645 142279247904 [(2, .toTable 6)]

private noncomputable def p14_sub_901 : DagTree := DagTree.split p14_ent_899 142471417078 p14_ent_900

private noncomputable def p14_sub_902 : DagTree := DagTree.split p14_sub_898 142471415258 p14_sub_901

private noncomputable def p14_ent_903 : DagTree :=
  DagTree.entry 192176142 72276807761 142279245984 [(2, .toTable 1), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782110734, opp0 := 76571775057, next0 := 155164147872, footprint := 36, threats := ⟨3221237760, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 8782110734, opp0 := 76571775057, next0 := 155164147872, footprint := 91, threats := ⟨206209548483, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_ent_904 : DagTree :=
  DagTree.entry 192176262 72276807753 142279246096 [(1, .toTable 6)]

private noncomputable def p14_sub_905 : DagTree := DagTree.split p14_ent_903 142471422126 p14_ent_904

private noncomputable def p14_ent_906 : DagTree :=
  DagTree.entry 192184540 72276799747 142279246368 []

private noncomputable def p14_ent_907 : DagTree :=
  DagTree.entry 192200910 72276784913 142279247904 [(2, .toTable 6), (6, .toTable 2)]

private noncomputable def p14_sub_908 : DagTree := DagTree.split p14_ent_906 142471430908 p14_ent_907

private noncomputable def p14_sub_909 : DagTree := DagTree.split p14_sub_905 142471422358 p14_sub_908

private noncomputable def p14_sub_910 : DagTree := DagTree.split p14_sub_902 142471417082 p14_sub_909

noncomputable def p14_chunk_911 : DagTree := p14_sub_910

private noncomputable def p14_ent_912 : DagTree :=
  DagTree.entry 192200924 72276784899 142279247904 [(2, .toTable 6), (6, .toTable 2)]

private noncomputable def p14_ent_913 : DagTree :=
  DagTree.entry 192176270 72276873297 142279311648 [(1, .toTable 6)]

private noncomputable def p14_sub_914 : DagTree := DagTree.split p14_ent_912 142471448828 p14_ent_913

private noncomputable def p14_ent_915 : DagTree :=
  DagTree.entry 192176278 72276873289 142279311648 [(1, .toTable 6)]

private noncomputable def p14_ent_916 : DagTree :=
  DagTree.entry 192233692 72276816643 142279312416 [(1, .toTable 6)]

private noncomputable def p14_sub_917 : DagTree := DagTree.split p14_ent_915 142471487926 p14_ent_916

private noncomputable def p14_sub_918 : DagTree := DagTree.split p14_sub_914 142471487918 p14_sub_917

private noncomputable def p14_ent_919 : DagTree :=
  DagTree.entry 192234178 72276816133 142279312392 [(0, .toTable 0), (1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8782168770, opp0 := 76571783429, next0 := 155164214280, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8782168770, opp0 := 76571783429, next0 := 155164214280, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_920 : DagTree :=
  DagTree.entry 192234194 72276816141 142279312416 [(1, .toTable 6)]

private noncomputable def p14_sub_921 : DagTree := DagTree.split p14_ent_919 142471546570 p14_ent_920

private noncomputable def p14_ent_922 : DagTree :=
  DagTree.entry 192234196 72276816139 142279312416 [(1, .toTable 6)]

private noncomputable def p14_ent_923 : DagTree :=
  DagTree.entry 192234700 72276816643 142279313424 [(0, .toTable 6)]

private noncomputable def p14_ent_924 : DagTree :=
  DagTree.entry 192241798 72276807769 142279311648 [(1, .toTable 6)]

private noncomputable def p14_sub_925 : DagTree := DagTree.split p14_ent_923 142471548124 p14_ent_924

private noncomputable def p14_sub_926 : DagTree := DagTree.split p14_ent_922 142471546612 p14_sub_925

private noncomputable def p14_sub_927 : DagTree := DagTree.split p14_sub_921 142471546610 p14_sub_926

private noncomputable def p14_sub_928 : DagTree := DagTree.split p14_sub_918 142471546108 p14_sub_927

noncomputable def p14_chunk_929 : DagTree := p14_sub_928

noncomputable def p14_node_930 : DagTree := DagTree.split p14_chunk_911 142471448814 p14_chunk_929

private noncomputable def p14_ent_931 : DagTree :=
  DagTree.entry 192243206 72276808137 142279313424 [(0, .toTable 6)]

private noncomputable def p14_ent_932 : DagTree :=
  DagTree.entry 238294684 72230641987 142279198752 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p14_sub_933 : DagTree := DagTree.split p14_ent_931 142471556630 p14_ent_932

private noncomputable def p14_ent_934 : DagTree :=
  DagTree.entry 322176220 72142557955 142274996256 [(3, .toTable 2), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p14_ent_935 : DagTree :=
  DagTree.entry 322176452 72142557699 142274996232 [(0, .toTable 0), (3, .toTable 2), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p14_sub_936 : DagTree := DagTree.split p14_ent_934 142597172476 p14_ent_935

private noncomputable def p14_sub_937 : DagTree := DagTree.split p14_sub_933 142517493436 p14_sub_936

private noncomputable def p14_ent_938 : DagTree :=
  DagTree.entry 322176468 72142557707 142274996256 [(3, .toTable 2), (5, .toTable 5), (6, .toTable 3)]

private noncomputable def p14_ent_939 : DagTree :=
  DagTree.entry 322183618 72142558721 142275004420 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326377922, opp0 := 72142575105, next0 := 142279215108, footprint := 33, threats := ⟨3221225475, 0, 4096, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 326377922, opp0 := 72142575105, next0 := 142279215108, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_940 : DagTree := DagTree.split p14_ent_938 142597172724 p14_ent_939

private noncomputable def p14_ent_941 : DagTree :=
  DagTree.entry 322199558 72142589953 142275051592 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393862, opp0 := 72142655489, next0 := 142279311432, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393862, opp0 := 72142655489, next0 := 142279311432, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 0), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_ent_942 : DagTree :=
  DagTree.entry 322199574 72142589961 142275051616 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393878, opp0 := 72142655497, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_ent_943 : DagTree :=
  DagTree.entry 322199578 72142589957 142275051616 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 5) ({ w := 7, h := 5, mine0 := 326393882, opp0 := 72142655493, next0 := 142279311456, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 1), (5, .toTable 5), (6, .toTable 1)]

private noncomputable def p14_sub_944 : DagTree := DagTree.split p14_ent_942 142597251190 p14_ent_943

private noncomputable def p14_sub_945 : DagTree := DagTree.split p14_ent_941 142597251150 p14_sub_944

private noncomputable def p14_sub_946 : DagTree := DagTree.split p14_sub_940 142597188038 p14_sub_945

private noncomputable def p14_sub_947 : DagTree := DagTree.split p14_sub_937 142597172684 p14_sub_946

noncomputable def p14_chunk_948 : DagTree := p14_sub_947

private noncomputable def p14_ent_949 : DagTree :=
  DagTree.entry 322175438 72146753025 142279190544 []

private noncomputable def p14_ent_950 : DagTree :=
  DagTree.entry 322183388 72146751747 142279197216 [(2, .toTable 2)]

private noncomputable def p14_sub_951 : DagTree := DagTree.split p14_ent_949 142601365982 p14_ent_950

private noncomputable def p14_ent_952 : DagTree :=
  DagTree.entry 322184412 72146752259 142279198752 []

private noncomputable def p14_ent_953 : DagTree :=
  DagTree.entry 322184640 72146752001 142279198722 []

private noncomputable def p14_sub_954 : DagTree := DagTree.split p14_ent_952 142601383164 p14_ent_953

private noncomputable def p14_sub_955 : DagTree := DagTree.split p14_sub_951 142601380604 p14_sub_954

private noncomputable def p14_ent_956 : DagTree :=
  DagTree.entry 322184644 72146752003 142279198728 []

private noncomputable def p14_ent_957 : DagTree :=
  DagTree.entry 322184660 72146752011 142279198752 []

private noncomputable def p14_sub_958 : DagTree := DagTree.split p14_ent_956 142601383372 p14_ent_957

private noncomputable def p14_ent_959 : DagTree :=
  DagTree.entry 322199566 72146784257 142279245904 [(0, .toTable 6)]

private noncomputable def p14_ent_960 : DagTree :=
  DagTree.entry 322199642 72146784261 142279245984 []

private noncomputable def p14_ent_961 : DagTree :=
  DagTree.entry 322216156 72146768131 142279246368 []

private noncomputable def p14_sub_962 : DagTree := DagTree.split p14_ent_960 142601445626 p14_ent_961

private noncomputable def p14_sub_963 : DagTree := DagTree.split p14_ent_959 142601445470 p14_sub_962

private noncomputable def p14_sub_964 : DagTree := DagTree.split p14_sub_958 142601383412 p14_sub_963

private noncomputable def p14_sub_965 : DagTree := DagTree.split p14_sub_955 142601383362 p14_sub_964

noncomputable def p14_chunk_966 : DagTree := p14_sub_965

noncomputable def p14_node_967 : DagTree := DagTree.split p14_chunk_948 142597251194 p14_chunk_966

noncomputable def p14_node_968 : DagTree := DagTree.split p14_node_930 142471553446 p14_node_967

private noncomputable def p14_ent_969 : DagTree :=
  DagTree.entry 326369500 72142557955 142279189536 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 8916304092, opp0 := 76437525251, next0 := 155164091424, footprint := 34, threats := ⟨3221225664, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 8916304092, opp0 := 76437525251, next0 := 155164091424, footprint := 93, threats := ⟨206209560579, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_970 : DagTree :=
  DagTree.entry 370439808 72098513216 142279215105 []

private noncomputable def p14_sub_971 : DagTree := DagTree.split p14_ent_969 142605559036 p14_ent_970

private noncomputable def p14_ent_972 : DagTree :=
  DagTree.entry 387227713 72077561984 142275051778 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (1, .toExpr 3 (C4Expr.staticThreat (.steady 1))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 0))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195009, opp0 := 72081756288, next0 := 146574213378, footprint := 6, threats := ⟨12480, 33290, 2, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 4682195009, opp0 := 72081756288, next0 := 146574213378, footprint := 121, threats := ⟨209430773763, 8222165, 798913, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_973 : DagTree :=
  DagTree.entry 387227969 72077561986 142275052036 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 391422273, opp0 := 72077627522, next0 := 142279311876, footprint := 33, threats := ⟨3221225475, 2097152, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 391422273, opp0 := 72077627522, next0 := 142279311876, footprint := 94, threats := ⟨206209560768, 6158303, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 4682195265, opp0 := 72081756290, next0 := 146574213636, footprint := 5, threats := ⟨12291, 33290, 1, 16⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 2) ({ w := 7, h := 5, mine0 := 4682195265, opp0 := 72081756290, next0 := 146574213636, footprint := 122, threats := ⟨209430773952, 8222165, 798914, 6391304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_974 : DagTree := DagTree.split p14_ent_972 142662279491 p14_ent_973

private noncomputable def p14_sub_975 : DagTree := DagTree.split p14_sub_971 142649654913 p14_sub_974

private noncomputable def p14_ent_976 : DagTree :=
  DagTree.entry 391454912 72077594625 142279311618 [(0, .toMirror 6), (1, .toTable 1), (5, .toMirror 5), (6, .toMirror 6)]

private noncomputable def p14_ent_977 : DagTree :=
  DagTree.entry 391455424 72077594881 142279312386 [(1, .toMirror 6)]

private noncomputable def p14_sub_978 : DagTree := DagTree.split p14_ent_976 142670766530 p14_ent_977

private noncomputable def p14_ent_979 : DagTree :=
  DagTree.entry 439689883 72029360452 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9029624475, opp0 := 76324327748, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 9029624475, opp0 := 76324327748, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_980 : DagTree :=
  DagTree.entry 443884174 72025166161 142279312416 [(1, .toTable 6)]

private noncomputable def p14_ent_981 : DagTree :=
  DagTree.entry 456392924 72012542211 142279197216 [(2, .toTable 2)]

private noncomputable def p14_sub_982 : DagTree := DagTree.split p14_ent_980 142723196590 p14_ent_981

private noncomputable def p14_sub_983 : DagTree := DagTree.split p14_ent_979 142719002299 p14_sub_982

private noncomputable def p14_sub_984 : DagTree := DagTree.split p14_sub_978 142670767810 p14_sub_983

private noncomputable def p14_sub_985 : DagTree := DagTree.split p14_sub_975 142662280005 p14_sub_984

noncomputable def p14_chunk_986 : DagTree := p14_sub_985

private noncomputable def p14_ent_987 : DagTree :=
  DagTree.entry 456425692 72012558595 142279246368 []

private noncomputable def p14_ent_988 : DagTree :=
  DagTree.entry 456483342 72012566993 142279312416 [(1, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046417934, opp0 := 76307534289, next0 := 155164214304, footprint := 34, threats := ⟨3221225664, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 9046417934, opp0 := 76307534289, next0 := 155164214304, footprint := 93, threats := ⟨206209560579, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_989 : DagTree := DagTree.split p14_ent_987 142735672060 p14_ent_988

private noncomputable def p14_ent_990 : DagTree :=
  DagTree.entry 456484358 72012566985 142279313424 [(0, .toTable 6), (5, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 9046418950, opp0 := 76307534281, next0 := 155164215312, footprint := 33, threats := ⟨3221225475, 0, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 9046418950, opp0 := 76307534281, next0 := 155164215312, footprint := 94, threats := ⟨206209560768, 8255455, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p14_ent_991 : DagTree :=
  DagTree.entry 460619974 72008365825 142279247880 [(0, .toTable 0), (2, .toTable 6), (6, .toTable 2)]

private noncomputable def p14_sub_992 : DagTree := DagTree.split p14_ent_990 142735797782 p14_ent_991

private noncomputable def p14_sub_993 : DagTree := DagTree.split p14_sub_989 142735795758 p14_sub_992

private noncomputable def p14_ent_994 : DagTree :=
  DagTree.entry 460619990 72008365833 142279247904 [(2, .toTable 6), (6, .toTable 2)]

private noncomputable def p14_ent_995 : DagTree :=
  DagTree.entry 1075110403 70869586368 141754958852 [(2, .toTable 0)]

private noncomputable def p14_sub_996 : DagTree := DagTree.split p14_ent_994 142739867894 p14_ent_995

private noncomputable def p14_ent_997 : DagTree :=
  DagTree.entry 1075110411 70869586372 141754958864 [(2, .toTable 6)]

private noncomputable def p14_ent_998 : DagTree :=
  DagTree.entry 1075110423 70869587400 141754959904 [(2, .toTable 6)]

private noncomputable def p14_ent_999 : DagTree :=
  DagTree.entry 1075110427 70869587396 141754959904 [(2, .toTable 6)]

private noncomputable def p14_sub_1000 : DagTree := DagTree.split p14_ent_998 142830070327 p14_ent_999

private noncomputable def p14_sub_1001 : DagTree := DagTree.split p14_ent_997 142830069275 p14_sub_1000

private noncomputable def p14_sub_1002 : DagTree := DagTree.split p14_sub_996 142830069255 p14_sub_1001

private noncomputable def p14_sub_1003 : DagTree := DagTree.split p14_sub_993 142739867854 p14_sub_1002

noncomputable def p14_chunk_1004 : DagTree := p14_sub_1003

noncomputable def p14_node_1005 : DagTree := DagTree.split p14_chunk_986 142735590140 p14_chunk_1004

private noncomputable def p14_ent_1006 : DagTree :=
  DagTree.entry 1075111435 70869586388 141754959904 [(2, .toTable 6)]

private noncomputable def p14_ent_1007 : DagTree :=
  DagTree.entry 1075111445 70869586378 141754959904 [(2, .toTable 6)]

private noncomputable def p14_sub_1008 : DagTree := DagTree.split p14_ent_1006 142830071339 p14_ent_1007

private noncomputable def p14_ent_1009 : DagTree :=
  DagTree.entry 1075110407 70869651904 141755024392 [(0, .toTable 6)]

private noncomputable def p14_ent_1010 : DagTree :=
  DagTree.entry 1075110423 70873780680 141759153184 [(2, .toTable 6)]

private noncomputable def p14_sub_1011 : DagTree := DagTree.split p14_ent_1009 142830134799 p14_ent_1010

private noncomputable def p14_sub_1012 : DagTree := DagTree.split p14_sub_1008 142830071349 p14_sub_1011

private noncomputable def p14_ent_1013 : DagTree :=
  DagTree.entry 1075110427 70873780676 141759153184 [(2, .toTable 6)]

private noncomputable def p14_ent_1014 : DagTree :=
  DagTree.entry 1077207168 70871748672 141759217921 [(0, .toTable 1)]

private noncomputable def p14_sub_1015 : DagTree := DagTree.split p14_ent_1013 142834263611 p14_ent_1014

private noncomputable def p14_ent_1016 : DagTree :=
  DagTree.entry 1077207424 70871748673 141759218178 [(1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p14_ent_1017 : DagTree :=
  DagTree.entry 1079795853 70869063506 141759121440 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5374763149, opp0 := 70869096274, next0 := 146054121504, footprint := 20, threats := ⟨50343936, 2130432, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5374763149, opp0 := 70869096274, next0 := 146054121504, footprint := 107, threats := ⟨209380442307, 6125023, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_ent_1018 : DagTree :=
  DagTree.entry 1093410820 70868013059 141771685960 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 16))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427204, opp0 := 70868013123, next0 := 141771702408, footprint := 40, threats := ⟨3222011904, 2654729, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427204, opp0 := 70868013123, next0 := 141771702408, footprint := 87, threats := ⟨206208774339, 5600726, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410884, opp0 := 70868029443, next0 := 141771702408, footprint := 40, threats := ⟨3222011904, 2654728, 262145, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093410884, opp0 := 70868029443, next0 := 141771702408, footprint := 87, threats := ⟨206208774339, 5600727, 536770, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378116, opp0 := 70872207363, next0 := 146070847560, footprint := 6, threats := ⟨12480, 0, 66, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5388378116, opp0 := 70872207363, next0 := 146070847560, footprint := 121, threats := ⟨209430773763, 8255455, 798849, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 0), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605124, opp0 := 75162980355, next0 := 146070847560, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1097605124, opp0 := 75162980355, next0 := 146070847560, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p14_sub_1019 : DagTree := DagTree.split p14_ent_1017 142838917293 p14_ent_1018

private noncomputable def p14_sub_1020 : DagTree := DagTree.split p14_ent_1016 142836425602 p14_sub_1019

private noncomputable def p14_sub_1021 : DagTree := DagTree.split p14_sub_1015 142836425089 p14_sub_1020

private noncomputable def p14_sub_1022 : DagTree := DagTree.split p14_sub_1012 142834263607 p14_sub_1021

noncomputable def p14_chunk_1023 : DagTree := p14_sub_1022

private noncomputable def p14_ent_1024 : DagTree :=
  DagTree.entry 1093410840 70868013063 141771685984 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427224, opp0 := 70868013127, next0 := 141771702432, footprint := 40, threats := ⟨3222011904, 2654209, 262144, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427224, opp0 := 70868013127, next0 := 141771702432, footprint := 87, threats := ⟨206208774339, 5601246, 536771, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093410904, opp0 := 70868029447, next0 := 141771702432, footprint := 40, threats := ⟨3222011904, 2654208, 262145, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093410904, opp0 := 70868029447, next0 := 141771702432, footprint := 87, threats := ⟨206208774339, 5601247, 536770, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378136, opp0 := 70872207367, next0 := 146070847584, footprint := 6, threats := ⟨12480, 4, 66, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5388378136, opp0 := 70872207367, next0 := 146070847584, footprint := 121, threats := ⟨209430773763, 8255451, 798849, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 1), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605144, opp0 := 75162980359, next0 := 146070847584, footprint := 6, threats := ⟨12480, 4, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1097605144, opp0 := 75162980359, next0 := 146070847584, footprint := 121, threats := ⟨209430773763, 8255451, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_1025 : DagTree :=
  DagTree.entry 1093410828 70901567491 141805240400 [(0, .toTable 1), (1, .toExpr 5 (C4Expr.staticThreat (.steady 2))), (2, .toTable 0), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p14_sub_1026 : DagTree := DagTree.split p14_ent_1024 142865096824 p14_ent_1025

private noncomputable def p14_ent_1027 : DagTree :=
  DagTree.entry 1093410892 70901567507 141805240480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605196, opp0 := 70901583891, next0 := 141809451168, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1097605196, opp0 := 70901583891, next0 := 141809451168, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378188, opp0 := 70905761811, next0 := 146104402080, footprint := 20, threats := ⟨50343936, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5388378188, opp0 := 70905761811, next0 := 146104402080, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427276, opp0 := 70968676371, next0 := 141872365728, footprint := 40, threats := ⟨3222011904, 2654208, 266240, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427276, opp0 := 70968676371, next0 := 141872365728, footprint := 87, threats := ⟨206208774339, 5601247, 532675, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605196, opp0 := 75196534803, next0 := 146104402080, footprint := 20, threats := ⟨50343936, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1097605196, opp0 := 75196534803, next0 := 146104402080, footprint := 107, threats := ⟨209380442307, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_ent_1028 : DagTree :=
  DagTree.entry 1093410904 70901567495 141805240480 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 70901583879, next0 := 141809451168, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 70901583879, next0 := 141809451168, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378200, opp0 := 70905761799, next0 := 146104402080, footprint := 20, threats := ⟨50343936, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5388378200, opp0 := 70905761799, next0 := 146104402080, footprint := 107, threats := ⟨209380442307, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427288, opp0 := 70968676359, next0 := 141872365728, footprint := 40, threats := ⟨3222011904, 2654208, 266240, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427288, opp0 := 70968676359, next0 := 141872365728, footprint := 87, threats := ⟨206208774339, 5601247, 532675, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 75196534791, next0 := 146104402080, footprint := 20, threats := ⟨50343936, 16384, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 1097605208, opp0 := 75196534791, next0 := 146104402080, footprint := 107, threats := ⟨209380442307, 8239071, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 5 (C4Expr.staticThreat (.steady 2)))]

private noncomputable def p14_sub_1029 : DagTree := DagTree.split p14_ent_1027 142898651372 p14_ent_1028

private noncomputable def p14_sub_1030 : DagTree := DagTree.split p14_sub_1026 142898651228 p14_sub_1029

private noncomputable def p14_ent_1031 : DagTree :=
  DagTree.entry 1093410844 70901583875 141805256800 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605148, opp0 := 70901583939, next0 := 141809451168, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1097605148, opp0 := 70901583939, next0 := 141809451168, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 3), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905778179, next0 := 146104418400, footprint := 18, threats := ⟨50331840, 256, 2, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905778179, next0 := 146104418400, footprint := 109, threats := ⟨209380454403, 8255199, 798913, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70968692739, next0 := 146167332960, footprint := 10, threats := ⟨786624, 2654977, 4099, 2098176⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 3) ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70968692739, next0 := 146167332960, footprint := 117, threats := ⟨209429999619, 5600478, 794816, 4293144⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p14_ent_1032 : DagTree :=
  DagTree.entry 1093410844 70905761795 141809434720 [(1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905761859, next0 := 146104402080, footprint := 20, threats := ⟨50343936, 0, 64, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 4) ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905761859, next0 := 146104402080, footprint := 107, threats := ⟨209380442307, 8255455, 798851, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905778179, next0 := 146104418400, footprint := 18, threats := ⟨50331840, 256, 2, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70905778179, next0 := 146104418400, footprint := 109, threats := ⟨209380454403, 8255199, 798913, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70972870659, next0 := 146171510880, footprint := 6, threats := ⟨12480, 256, 66, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5388378140, opp0 := 70972870659, next0 := 146171510880, footprint := 121, threats := ⟨209430773763, 8255199, 798849, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 4), (6, .toTable 5)]

private noncomputable def p14_sub_1033 : DagTree := DagTree.split p14_ent_1031 142898667644 p14_ent_1032

private noncomputable def p14_ent_1034 : DagTree :=
  DagTree.entry 1097605148 70901616643 141809483872 [(1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097670684, opp0 := 70901616707, next0 := 141809549472, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1097670684, opp0 := 70901616707, next0 := 141809549472, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097605212, opp0 := 70901682179, next0 := 141809549472, footprint := 48, threats := ⟨3271557120, 16384, 0, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 1097605212, opp0 := 70901682179, next0 := 141809549472, footprint := 79, threats := ⟨206159229123, 8239071, 798915, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5392572444, opp0 := 70968725507, next0 := 146171560032, footprint := 6, threats := ⟨12480, 256, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 5392572444, opp0 := 70968725507, next0 := 146171560032, footprint := 121, threats := ⟨209430773763, 8255199, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 4 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75196583939, next0 := 146171560032, footprint := 6, threats := ⟨12480, 0, 64, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 2) ({ w := 7, h := 5, mine0 := 1164714012, opp0 := 75196583939, next0 := 146171560032, footprint := 121, threats := ⟨209430773763, 8255455, 798851, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_ent_1035 : DagTree :=
  DagTree.entry 1093427212 70968676355 141872365648 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427276, opp0 := 70968676371, next0 := 141872365728, footprint := 40, threats := ⟨3222011904, 2654208, 266240, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427276, opp0 := 70968676371, next0 := 141872365728, footprint := 87, threats := ⟨206208774339, 5601247, 532675, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1093427228, opp0 := 70968676419, next0 := 141872365728, footprint := 40, threats := ⟨3222011904, 2654209, 266240, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1093427228, opp0 := 70968676419, next0 := 141872365728, footprint := 87, threats := ⟨206208774339, 5601246, 532675, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5388394508, opp0 := 70972870659, next0 := 146171527248, footprint := 3, threats := ⟨195, 0, 2, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5388394508, opp0 := 70972870659, next0 := 146171527248, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toTable 4), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75263643651, next0 := 146171527248, footprint := 3, threats := ⟨195, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1097621516, opp0 := 75263643651, next0 := 146171527248, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_ent_1036 : DagTree :=
  DagTree.entry 1110728832 70951374912 141872365825 []

private noncomputable def p14_sub_1037 : DagTree := DagTree.split p14_ent_1035 142965792860 p14_ent_1036

private noncomputable def p14_sub_1038 : DagTree := DagTree.split p14_ent_1034 142907089020 p14_sub_1037

private noncomputable def p14_sub_1039 : DagTree := DagTree.split p14_sub_1033 142902845564 p14_sub_1038

private noncomputable def p14_sub_1040 : DagTree := DagTree.split p14_sub_1030 142898651384 p14_sub_1039

noncomputable def p14_chunk_1041 : DagTree := p14_sub_1040

noncomputable def p14_node_1042 : DagTree := DagTree.split p14_chunk_1023 142865096780 p14_chunk_1041

noncomputable def p14_node_1043 : DagTree := DagTree.split p14_node_1005 142830070331 p14_node_1042

noncomputable def p14_node_1044 : DagTree := DagTree.split p14_node_968 142601462524 p14_node_1043

private noncomputable def p14_ent_1045 : DagTree :=
  DagTree.entry 1110713879 70955569608 141876545568 [(4, .toTable 6), (5, .toTable 5), (6, .toTable 4)]

private noncomputable def p14_ent_1046 : DagTree :=
  DagTree.entry 1110716804 70955565123 141876544008 []

private noncomputable def p14_sub_1047 : DagTree := DagTree.split p14_ent_1045 142987259447 p14_ent_1046

private noncomputable def p14_ent_1048 : DagTree :=
  DagTree.entry 1110728727 70955569352 141876560160 []

private noncomputable def p14_ent_1049 : DagTree :=
  DagTree.entry 1110732928 70955565121 141876560130 [(2, .toTable 4)]

private noncomputable def p14_sub_1050 : DagTree := DagTree.split p14_ent_1048 142987288887 p14_ent_1049

private noncomputable def p14_sub_1051 : DagTree := DagTree.split p14_sub_1047 142987260812 p14_sub_1050

private noncomputable def p14_ent_1052 : DagTree :=
  DagTree.entry 1114898560 70951370816 141876531457 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 70951370817, next0 := 141876535554, footprint := 34, threats := ⟨3221225664, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 70951370817, next0 := 141876535554, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 70951371072, next0 := 141876535809, footprint := 33, threats := ⟨3221225475, 0, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 5) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 70951371072, next0 := 141876535809, footprint := 94, threats := ⟨206209560768, 8255455, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toMirror 6), (4, .toExpr 2 (C4Expr.staticThreat (.steady 4))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 75246338112, next0 := 146171502849, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1114902656, opp0 := 75246338112, next0 := 146171502849, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 2 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p14_ent_1053 : DagTree :=
  DagTree.entry 1175715968 70884261952 141870240001 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (1, .toExpr 1 (C4Expr.staticThreat (.steady 8))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 12))), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 12))), (5, .toTable 4), (6, .toExpr 2 (C4Expr.staticThreat (.steady 12)))]

private noncomputable def p14_sub_1054 : DagTree := DagTree.split p14_ent_1052 142991430017 p14_ent_1053

private noncomputable def p14_ent_1055 : DagTree :=
  DagTree.entry 1175720064 70886359104 141872341249 [(0, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (1, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70886359360, next0 := 146167308801, footprint := 9, threats := ⟨786435, 0, 64, 8⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70886359360, next0 := 146167308801, footprint := 118, threats := ⟨209429999808, 8255455, 798851, 6391312⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 2), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70890553408, next0 := 146171502849, footprint := 3, threats := ⟨195, 2, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5470687360, opp0 := 70890553408, next0 := 146171502849, footprint := 124, threats := ⟨209430786048, 8255453, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 3 (C4Expr.staticThreat (.steady 4))), (5, .toTable 4), (6, .toExpr 3 (C4Expr.staticThreat (.steady 4)))]

private noncomputable def p14_ent_1056 : DagTree :=
  DagTree.entry 1175736448 70886367296 141872365825 []

private noncomputable def p14_sub_1057 : DagTree := DagTree.split p14_ent_1055 143048061313 p14_ent_1056

private noncomputable def p14_sub_1058 : DagTree := DagTree.split p14_sub_1054 143045955969 p14_sub_1057

private noncomputable def p14_sub_1059 : DagTree := DagTree.split p14_sub_1051 142987293058 p14_sub_1058

noncomputable def p14_chunk_1060 : DagTree := p14_sub_1059

private noncomputable def p14_ent_1061 : DagTree :=
  DagTree.entry 1175745024 70886359488 141872366593 []

private noncomputable def p14_ent_1062 : DagTree :=
  DagTree.entry 1177833984 70884270528 141872366593 []

private noncomputable def p14_sub_1063 : DagTree := DagTree.split p14_ent_1061 143048111617 p14_ent_1062

private noncomputable def p14_ent_1064 : DagTree :=
  DagTree.entry 1175746048 70890553792 141876561921 []

private noncomputable def p14_ent_1065 : DagTree :=
  DagTree.entry 1180516434 70885879949 141876658464 []

private noncomputable def p14_sub_1066 : DagTree := DagTree.split p14_ent_1064 143052307969 p14_ent_1065

private noncomputable def p14_sub_1067 : DagTree := DagTree.split p14_sub_1063 143050200577 p14_sub_1066

private noncomputable def p14_ent_1068 : DagTree :=
  DagTree.entry 1192501320 70869585927 141872349328 [(4, .toTable 2)]

private noncomputable def p14_ent_1069 : DagTree :=
  DagTree.entry 1196695624 70869585943 141876543648 [(4, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_1070 : DagTree := DagTree.split p14_ent_1068 143064850648 p14_ent_1069

private noncomputable def p14_ent_1071 : DagTree :=
  DagTree.entry 1110728789 71089786890 142010777760 []

private noncomputable def p14_ent_1072 : DagTree :=
  DagTree.entry 1177835008 71018488256 142006585345 []

private noncomputable def p14_ent_1073 : DagTree :=
  DagTree.entry 1182085184 71018528899 142010876164 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.staticThreat (.steady 0))), (4, .toMirror 5), (5, .toMirror 4), (6, .toTable 0)]

private noncomputable def p14_sub_1074 : DagTree := DagTree.split p14_ent_1072 143184420353 p14_ent_1073

private noncomputable def p14_sub_1075 : DagTree := DagTree.split p14_ent_1071 143121506549 p14_sub_1074

private noncomputable def p14_sub_1076 : DagTree := DagTree.split p14_sub_1070 143073239272 p14_sub_1075

private noncomputable def p14_sub_1077 : DagTree := DagTree.split p14_sub_1067 143057174898 p14_sub_1076

noncomputable def p14_chunk_1078 : DagTree := p14_sub_1077

noncomputable def p14_node_1079 : DagTree := DagTree.split p14_chunk_1060 143048102273 p14_chunk_1078

private noncomputable def p14_ent_1080 : DagTree :=
  DagTree.entry 1182085192 71018528903 142010876176 [(1, .toExpr 1 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_ent_1081 : DagTree :=
  DagTree.entry 1192517704 71003803655 142006583440 []

private noncomputable def p14_sub_1082 : DagTree := DagTree.split p14_ent_1080 143192961368 p14_ent_1081

private noncomputable def p14_ent_1083 : DagTree :=
  DagTree.entry 1244946560 70951374913 142006583554 []

private noncomputable def p14_ent_1084 : DagTree :=
  DagTree.entry 1244934788 70955565379 142010762248 [(0, .toTable 0), (1, .toTable 0), (4, .toTable 5), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p14_sub_1085 : DagTree := DagTree.split p14_ent_1083 143251530114 p14_ent_1084

private noncomputable def p14_sub_1086 : DagTree := DagTree.split p14_sub_1082 143199101144 p14_sub_1085

private noncomputable def p14_ent_1087 : DagTree :=
  DagTree.entry 1244934804 70955565387 142010762272 [(1, .toTable 4), (4, .toTable 5), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p14_ent_1088 : DagTree :=
  DagTree.entry 1244934808 70955565383 142010762272 [(1, .toTable 4), (4, .toTable 5), (5, .toTable 1), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p14_sub_1089 : DagTree := DagTree.split p14_ent_1087 143255697076 p14_ent_1088

private noncomputable def p14_ent_1090 : DagTree :=
  DagTree.entry 1244934796 70955566403 142010763280 [(0, .toTable 4), (4, .toTable 5), (5, .toTable 0), (6, .toExpr 5 (C4Expr.staticThreat (.steady 68)))]

private noncomputable def p14_ent_1091 : DagTree :=
  DagTree.entry 1244950656 70955565377 142010778114 []

private noncomputable def p14_ent_1092 : DagTree :=
  DagTree.entry 1244950656 70955597889 142010810626 [(4, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244950912, opp0 := 71224033345, next0 := 142279246338, footprint := 36, threats := ⟨3221237760, 65536, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1244950912, opp0 := 71224033345, next0 := 142279246338, footprint := 91, threats := ⟨206209548483, 8189919, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_1093 : DagTree := DagTree.split p14_ent_1091 143255728770 p14_ent_1092

private noncomputable def p14_sub_1094 : DagTree := DagTree.split p14_ent_1090 143255698076 p14_sub_1093

private noncomputable def p14_sub_1095 : DagTree := DagTree.split p14_sub_1089 143255697080 p14_sub_1094

private noncomputable def p14_sub_1096 : DagTree := DagTree.split p14_sub_1086 143255697036 p14_sub_1095

noncomputable def p14_chunk_1097 : DagTree := p14_sub_1096

private noncomputable def p14_ent_1098 : DagTree :=
  DagTree.entry 1175746176 71293206848 142279215105 []

private noncomputable def p14_ent_1099 : DagTree :=
  DagTree.entry 1244930434 71219810369 142275002884 [(1, .toTable 2), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1244946818, opp0 := 71224004673, next0 := 142279213572, footprint := 33, threats := ⟨3221225475, 0, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 0 5) ({ w := 7, h := 5, mine0 := 1244946818, opp0 := 71224004673, next0 := 142279213572, footprint := 94, threats := ⟨206209560768, 8255455, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toTable 0)]

private noncomputable def p14_sub_1100 : DagTree := DagTree.split p14_ent_1098 143454961281 p14_ent_1099

private noncomputable def p14_ent_1101 : DagTree :=
  DagTree.entry 1244946818 71219810881 142275019780 []

private noncomputable def p14_ent_1102 : DagTree :=
  DagTree.entry 1309462785 71155327680 142275052546 [(0, .toExpr 2 (C4Expr.staticThreat (.steady 64))), (1, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309528321, opp0 := 71155328704, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 262146, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1309528321, opp0 := 71155328704, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7993309, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309463809, opp0 := 71155393216, next0 := 142275119106, footprint := 40, threats := ⟨3222011904, 327682, 0, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1309463809, opp0 := 71155393216, next0 := 142275119106, footprint := 87, threats := ⟨206208774339, 7927773, 798915, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1309463809, opp0 := 71159521984, next0 := 142279247874, footprint := 36, threats := ⟨3221237760, 65544, 128, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 2 5) ({ w := 7, h := 5, mine0 := 1309463809, opp0 := 71159521984, next0 := 142279247874, footprint := 91, threats := ⟨206209548483, 8189911, 798787, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 3 (C4Expr.staticThreat (.steady 0)))]

private noncomputable def p14_sub_1103 : DagTree := DagTree.split p14_ent_1101 143519966598 p14_ent_1102

private noncomputable def p14_sub_1104 : DagTree := DagTree.split p14_sub_1100 143519933318 p14_sub_1103

private noncomputable def p14_ent_1105 : DagTree :=
  DagTree.entry 1312051352 71152705863 142275019296 []

private noncomputable def p14_ent_1106 : DagTree :=
  DagTree.entry 1312036484 71156900163 142279198728 [(0, .toTable 0), (5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p14_sub_1107 : DagTree := DagTree.split p14_ent_1105 143587070648 p14_ent_1106

private noncomputable def p14_ent_1108 : DagTree :=
  DagTree.entry 1312036500 71156900171 142279198752 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p14_ent_1109 : DagTree :=
  DagTree.entry 1312036504 71156900167 142279198752 [(5, .toTable 5), (6, .toExpr 5 (C4Expr.staticThreat (.tooLate)))]

private noncomputable def p14_ent_1110 : DagTree :=
  DagTree.entry 1312051224 71156899847 142279213152 []

private noncomputable def p14_sub_1111 : DagTree := DagTree.split p14_ent_1109 143591235256 p14_ent_1110

private noncomputable def p14_sub_1112 : DagTree := DagTree.split p14_ent_1108 143591235252 p14_sub_1111

private noncomputable def p14_sub_1113 : DagTree := DagTree.split p14_sub_1107 143591235212 p14_sub_1112

private noncomputable def p14_sub_1114 : DagTree := DagTree.split p14_sub_1104 143584515331 p14_sub_1113

noncomputable def p14_chunk_1115 : DagTree := p14_sub_1114

noncomputable def p14_node_1116 : DagTree := DagTree.split p14_chunk_1097 143255761282 p14_chunk_1115

noncomputable def p14_node_1117 : DagTree := DagTree.split p14_node_1079 143192961348 p14_node_1116

private noncomputable def p14_ent_1118 : DagTree :=
  DagTree.entry 1312051352 71156899911 142279213344 []

private noncomputable def p14_ent_1119 : DagTree :=
  DagTree.entry 1316294680 71152754695 142279311456 [(1, .toTable 1), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611261976, opp0 := 208591708167, next0 := 284013232224, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611261976, opp0 := 208591708167, next0 := 284013232224, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_1120 : DagTree := DagTree.split p14_ent_1118 143591264696 p14_ent_1119

private noncomputable def p14_ent_1121 : DagTree :=
  DagTree.entry 1316294788 71152754755 142279311624 [(0, .toTable 0), (1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316295300, opp0 := 71152755011, next0 := 142279312392, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1316295300, opp0 := 71152755011, next0 := 142279312392, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611262084, opp0 := 208591708227, next0 := 284013232392, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611262084, opp0 := 208591708227, next0 := 284013232392, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_1122 : DagTree :=
  DagTree.entry 1316294804 71152754763 142279311648 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316295316, opp0 := 71152755019, next0 := 142279312416, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1316295316, opp0 := 71152755019, next0 := 142279312416, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611262100, opp0 := 208591708235, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611262100, opp0 := 208591708235, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_1123 : DagTree := DagTree.split p14_ent_1121 143595606412 p14_ent_1122

private noncomputable def p14_sub_1124 : DagTree := DagTree.split p14_sub_1120 143595606136 p14_sub_1123

private noncomputable def p14_ent_1125 : DagTree :=
  DagTree.entry 1316294808 71152754759 142279311648 [(1, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1316295320, opp0 := 71152755015, next0 := 142279312416, footprint := 34, threats := ⟨3221225664, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 1316295320, opp0 := 71152755015, next0 := 142279312416, footprint := 93, threats := ⟨206209560579, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 5), (6, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5611262104, opp0 := 208591708231, next0 := 284013232416, footprint := 66, threats := ⟨206158430400, 2, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 1 6) ({ w := 7, h := 5, mine0 := 5611262104, opp0 := 208591708231, next0 := 284013232416, footprint := 61, threats := ⟨3272355843, 8255453, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_1126 : DagTree :=
  DagTree.entry 1361862668 71102894083 142275018832 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1361862732, opp0 := 71102894099, next0 := 142275018912, footprint := 40, threats := ⟨3222011904, 2654208, 266240, 6324224⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 1361862732, opp0 := 71102894099, next0 := 142275018912, footprint := 87, threats := ⟨206208774339, 5601247, 532675, 67096⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 3 (C4Expr.staticThreat (.steady 64))), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 5656829964, opp0 := 71107088387, next0 := 146574180432, footprint := 3, threats := ⟨195, 0, 2, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 5656829964, opp0 := 71107088387, next0 := 146574180432, footprint := 124, threats := ⟨209430786048, 8255455, 798913, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1366056972, opp0 := 75397861379, next0 := 146574180432, footprint := 3, threats := ⟨195, 0, 0, 1024⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 1) ({ w := 7, h := 5, mine0 := 1366056972, opp0 := 75397861379, next0 := 146574180432, footprint := 124, threats := ⟨209430786048, 8255455, 798915, 6390296⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 1)]

private noncomputable def p14_sub_1127 : DagTree := DagTree.split p14_ent_1125 143595606456 p14_ent_1126

private noncomputable def p14_ent_1128 : DagTree :=
  DagTree.entry 1395925016 71068815367 142275002464 [(1, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 1400119320, opp0 := 71068815431, next0 := 142279196832, footprint := 36, threats := ⟨3221237760, 2, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 2 5) ({ w := 7, h := 5, mine0 := 1400119320, opp0 := 71068815431, next0 := 142279196832, footprint := 91, threats := ⟨206209548483, 8255453, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toTable 6), (5, .toTable 5), (6, .toTable 2)]

private noncomputable def p14_ent_1129 : DagTree :=
  DagTree.entry 1444173440 71024779584 142279215105 []

private noncomputable def p14_ent_1130 : DagTree :=
  DagTree.entry 1444177472 71024775552 142279215105 []

private noncomputable def p14_sub_1131 : DagTree := DagTree.split p14_ent_1129 143723388545 p14_ent_1130

private noncomputable def p14_sub_1132 : DagTree := DagTree.split p14_ent_1128 143670927480 p14_sub_1131

private noncomputable def p14_sub_1133 : DagTree := DagTree.split p14_sub_1127 143636881500 p14_sub_1132

private noncomputable def p14_sub_1134 : DagTree := DagTree.split p14_sub_1124 143595606452 p14_sub_1133

noncomputable def p14_chunk_1135 : DagTree := p14_sub_1134

private noncomputable def p14_ent_1136 : DagTree :=
  DagTree.entry 1444181504 71024771520 142279215105 []

private noncomputable def p14_ent_1137 : DagTree :=
  DagTree.entry 1513370252 70955566419 142279198752 []

private noncomputable def p14_sub_1138 : DagTree := DagTree.split p14_ent_1136 143723396609 p14_ent_1137

private noncomputable def p14_ent_1139 : DagTree :=
  DagTree.entry 1513370260 70955566411 142279198752 []

private noncomputable def p14_ent_1140 : DagTree :=
  DagTree.entry 1513370264 70955566407 142279198752 []

private noncomputable def p14_sub_1141 : DagTree := DagTree.split p14_ent_1139 143792569012 p14_ent_1140

private noncomputable def p14_sub_1142 : DagTree := DagTree.split p14_sub_1138 143792569004 p14_sub_1141

private noncomputable def p14_ent_1143 : DagTree :=
  DagTree.entry 2148794560 69793746944 141752803585 [(0, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (1, .toMirror 5), (2, .toTable 2), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 28))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 12))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 24)))]

private noncomputable def p14_ent_1144 : DagTree :=
  DagTree.entry 2148810944 69793755136 141752828161 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148811200, opp0 := 69793755137, next0 := 141752828418, footprint := 48, threats := ⟨3271557120, 2662912, 4096, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2148811200, opp0 := 69793755137, next0 := 141752828418, footprint := 79, threats := ⟨206159229123, 5592543, 794819, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 3), (2, .toExpr 4 (C4Expr.staticThreat (.steady 24))), (3, .toTable 1), (4, .toExpr 0 (C4Expr.staticThreat (.steady 24))), (5, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148811200, opp0 := 74088722432, next0 := 146047795713, footprint := 17, threats := ⟨50331651, 2130440, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 2148811200, opp0 := 74088722432, next0 := 146047795713, footprint := 110, threats := ⟨209380454592, 6125015, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 24)))]

private noncomputable def p14_sub_1145 : DagTree := DagTree.split p14_ent_1143 143901598145 p14_ent_1144

private noncomputable def p14_ent_1146 : DagTree :=
  DagTree.entry 2148820033 69793747840 141752829954 [(0, .toTable 2), (2, .toTable 5), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 24))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p14_ent_1147 : DagTree :=
  DagTree.entry 2148820038 69793747841 141752829960 [(0, .toTable 0), (2, .toTable 3), (3, .toTable 0), (4, .toExpr 2 (C4Expr.staticThreat (.steady 24))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p14_ent_1148 : DagTree :=
  DagTree.entry 2148820054 69793747849 141752829984 [(2, .toTable 3), (3, .toTable 2), (4, .toExpr 2 (C4Expr.staticThreat (.steady 24))), (5, .toTable 2), (6, .toTable 2)]

private noncomputable def p14_sub_1149 : DagTree := DagTree.split p14_ent_1147 143901649998 p14_ent_1148

private noncomputable def p14_sub_1150 : DagTree := DagTree.split p14_ent_1146 143901649987 p14_sub_1149

private noncomputable def p14_sub_1151 : DagTree := DagTree.split p14_sub_1145 143901639105 p14_sub_1150

private noncomputable def p14_sub_1152 : DagTree := DagTree.split p14_sub_1142 143792569016 p14_sub_1151

noncomputable def p14_chunk_1153 : DagTree := p14_sub_1152

noncomputable def p14_node_1154 : DagTree := DagTree.split p14_chunk_1135 143723392577 p14_chunk_1153

private noncomputable def p14_ent_1155 : DagTree :=
  DagTree.entry 2148852801 69793747842 141752862724 [(2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2148852805, opp0 := 69793813378, next0 := 141752928264, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2148852805, opp0 := 69793813378, next0 := 141752928264, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_1156 : DagTree :=
  DagTree.entry 2148794816 69795844096 141754900993 [(1, .toTable 4)]

private noncomputable def p14_sub_1157 : DagTree := DagTree.split p14_ent_1155 143901715525 p14_ent_1156

private noncomputable def p14_ent_1158 : DagTree :=
  DagTree.entry 2148811200 69795852288 141754925569 [(1, .toExpr 4 (C4Expr.staticThreat (.steady 20)))]

private noncomputable def p14_ent_1159 : DagTree :=
  DagTree.entry 2148820035 69795844992 141754927108 [(0, .toTable 0), (2, .toTable 5), (3, .toTable 0), (4, .toTable 2), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p14_sub_1160 : DagTree := DagTree.split p14_ent_1158 143903736769 p14_ent_1159

private noncomputable def p14_sub_1161 : DagTree := DagTree.split p14_sub_1157 143903695809 p14_sub_1160

private noncomputable def p14_ent_1162 : DagTree :=
  DagTree.entry 2148820043 69795844996 141754927120 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69795845012, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69795845012, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toTable 5), (3, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69800039300, next0 := 146054088720, footprint := 17, threats := ⟨50331651, 2130440, 4098, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69800039300, next0 := 146054088720, footprint := 110, threats := ⟨209380454592, 6125015, 794817, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69812622212, next0 := 146066671632, footprint := 9, threats := ⟨786435, 266248, 2, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 3) ({ w := 7, h := 5, mine0 := 6443787339, opp0 := 69812622212, next0 := 146066671632, footprint := 118, threats := ⟨209429999808, 7989207, 798913, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toTable 2), (6, .toTable 0)]

private noncomputable def p14_ent_1163 : DagTree :=
  DagTree.entry 2148820046 69795844993 141754927120 [(0, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443787342, opp0 := 69795845009, next0 := 146049894432, footprint := 24, threats := ⟨51118080, 2396672, 4096, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 6443787342, opp0 := 69795845009, next0 := 146049894432, footprint := 103, threats := ⟨209379668163, 5858783, 794819, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_1164 : DagTree := DagTree.split p14_ent_1162 143903747163 p14_ent_1163

private noncomputable def p14_ent_1165 : DagTree :=
  DagTree.entry 2148852822 69795845001 141754959904 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 69795910537, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 2621440, 4096, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2153047126, opp0 := 69795910537, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 5634015, 794819, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_1166 : DagTree :=
  DagTree.entry 2150908096 69793755392 141754925569 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 69793755393, next0 := 141759119874, footprint := 48, threats := ⟨3271557120, 532480, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155102400, opp0 := 69793755393, next0 := 141759119874, footprint := 79, threats := ⟨206159229123, 7722975, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_ent_1167 : DagTree :=
  DagTree.entry 2150917190 69793780609 141754959880 [(0, .toTable 0), (2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155111494, opp0 := 69793846145, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155111494, opp0 := 69793846145, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69810557825, next0 := 141771802632, footprint := 40, threats := ⟨3222011904, 790536, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69810557825, next0 := 141771802632, footprint := 87, threats := ⟨206208774339, 7464919, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 24, threats := ⟨51118080, 2396680, 266240, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 103, threats := ⟨209379668163, 5858775, 532675, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 0)]

private noncomputable def p14_sub_1168 : DagTree := DagTree.split p14_ent_1166 143905833665 p14_ent_1167

private noncomputable def p14_sub_1169 : DagTree := DagTree.split p14_ent_1165 143903812726 p14_sub_1168

private noncomputable def p14_sub_1170 : DagTree := DagTree.split p14_sub_1164 143903747166 p14_sub_1169

private noncomputable def p14_sub_1171 : DagTree := DagTree.split p14_sub_1161 143903747143 p14_sub_1170

noncomputable def p14_chunk_1172 : DagTree := p14_sub_1171

private noncomputable def p14_ent_1173 : DagTree :=
  DagTree.entry 2150917206 69793780617 141754959904 [(2, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155111510, opp0 := 69793846153, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155111510, opp0 := 69793846153, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 69797974921, next0 := 141759219744, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 69797974921, next0 := 141759219744, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 69810557833, next0 := 141771802656, footprint := 40, threats := ⟨3222011904, 790536, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 69810557833, next0 := 141771802656, footprint := 87, threats := ⟨206208774339, 7464919, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 74088747913, next0 := 146049992736, footprint := 24, threats := ⟨51118080, 2396680, 266240, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2150982742, opp0 := 74088747913, next0 := 146049992736, footprint := 103, threats := ⟨209379668163, 5858775, 532675, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toTable 2)]

private noncomputable def p14_ent_1174 : DagTree :=
  DagTree.entry 2150982722 69793780609 141755025412 [(0, .toExpr 3 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 69793780613, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155177026, opp0 := 69793780613, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (3, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 48, threats := ⟨3271557120, 524288, 4096, 4194304⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69797974913, next0 := 141759219720, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 2197016⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69810557825, next0 := 141771802632, footprint := 40, threats := ⟨3222011904, 790536, 262144, 32768⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 5) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 69810557825, next0 := 141771802632, footprint := 87, threats := ⟨206208774339, 7464919, 536771, 6358552⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 24, threats := ⟨51118080, 2396680, 266240, 4227072⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 3 4) ({ w := 7, h := 5, mine0 := 2150982726, opp0 := 74088747905, next0 := 146049992712, footprint := 103, threats := ⟨209379668163, 5858775, 532675, 2164248⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p14_sub_1175 : DagTree := DagTree.split p14_ent_1173 143905877110 p14_ent_1174

private noncomputable def p14_ent_1176 : DagTree :=
  DagTree.entry 2148820039 69800039296 141759121416 [(0, .toTable 2)]

private noncomputable def p14_ent_1177 : DagTree :=
  DagTree.entry 2148852807 69800039304 141759154192 [(2, .toExpr 5 (C4Expr.frame ({ w := 7, h := 5, mine0 := 6443820103, opp0 := 69800104840, next0 := 146054187024, footprint := 17, threats := ⟨50331651, 2097152, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 0 4) ({ w := 7, h := 5, mine0 := 6443820103, opp0 := 69800104840, next0 := 146054187024, footprint := 110, threats := ⟨209380454592, 6158303, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate))))]

private noncomputable def p14_sub_1178 : DagTree := DagTree.split p14_ent_1176 143907941455 p14_ent_1177

private noncomputable def p14_sub_1179 : DagTree := DagTree.split p14_sub_1175 143906008134 p14_sub_1178

private noncomputable def p14_ent_1180 : DagTree :=
  DagTree.entry 2152489281 69796401792 141759153154 [(0, .toExpr 1 (C4Expr.staticThreat (.steady 17))), (1, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (2, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (5, .toExpr 0 (C4Expr.staticThreat (.steady 17))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p14_ent_1181 : DagTree :=
  DagTree.entry 2152509580 69796380995 141759152656 [(0, .toExpr 2 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152575116, opp0 := 69796381011, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2097152⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152575116, opp0 := 69796381011, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4294168⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toTable 6), (2, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2152509596, opp0 := 69796446531, next0 := 141759218208, footprint := 48, threats := ⟨3271557120, 2113792, 0, 2162688⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.switch 4 5) ({ w := 7, h := 5, mine0 := 2152509596, opp0 := 69796446531, next0 := 141759218208, footprint := 79, threats := ⟨206159229123, 6141663, 798915, 4228632⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 5 (C4Expr.staticThreat (.steady 0))), (6, .toTable 2)]

private noncomputable def p14_sub_1182 : DagTree := DagTree.split p14_ent_1180 143911642435 p14_ent_1181

private noncomputable def p14_ent_1183 : DagTree :=
  DagTree.entry 2152554817 69796402816 141759219714 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p14_ent_1184 : DagTree :=
  DagTree.entry 2152555840 69796401793 141759219714 [(0, .toExpr 5 (C4Expr.staticThreat (.tooLate))), (5, .toExpr 0 (C4Expr.staticThreat (.tooLate))), (6, .toExpr 0 (C4Expr.staticThreat (.steady 17)))]

private noncomputable def p14_ent_1185 : DagTree :=
  DagTree.entry 2155094592 69793763712 141759120385 [(0, .toExpr 1 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 69793763713, next0 := 141759121410, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155095616, opp0 := 69793763713, next0 := 141759121410, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (1, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69793764736, next0 := 141759121410, footprint := 48, threats := ⟨3271557120, 524288, 4096, 0⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 4 5) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69793764736, next0 := 141759121410, footprint := 79, threats := ⟨206159229123, 7731167, 794819, 6391320⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (2, .toExpr 4 (C4Expr.staticThreat (.steady 16))), (4, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69810540928, next0 := 141775897602, footprint := 34, threats := ⟨3221225664, 524288, 0, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 5) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 69810540928, next0 := 141775897602, footprint := 93, threats := ⟨206209560579, 7731167, 798915, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (5, .toExpr 0 (C4Expr.frame ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 74088731008, next0 := 146054087682, footprint := 18, threats := ⟨50331840, 0, 4096, 512⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.pair 1 4) ({ w := 7, h := 5, mine0 := 2155094593, opp0 := 74088731008, next0 := 146054087682, footprint := 109, threats := ⟨209380454403, 8255455, 794819, 6390808⟩, tempo := .linear false false, kappa := .nu }) (C4Expr.staticThreat (.tooLate)))), (6, .toExpr 4 (C4Expr.staticThreat (.steady 16)))]

private noncomputable def p14_sub_1186 : DagTree := DagTree.split p14_ent_1184 143911775554 p14_ent_1185

private noncomputable def p14_sub_1187 : DagTree := DagTree.split p14_ent_1183 143911774531 p14_sub_1186

private noncomputable def p14_sub_1188 : DagTree := DagTree.split p14_sub_1182 143911662236 p14_sub_1187

private noncomputable def p14_sub_1189 : DagTree := DagTree.split p14_sub_1179 143908006999 p14_sub_1188

noncomputable def p14_chunk_1190 : DagTree := p14_sub_1189

noncomputable def p14_node_1191 : DagTree := DagTree.split p14_chunk_1172 143905877070 p14_chunk_1190

noncomputable def p14_node_1192 : DagTree := DagTree.split p14_node_1154 143901650038 p14_node_1191

noncomputable def p14_node_1193 : DagTree := DagTree.split p14_node_1117 143591264376 p14_node_1192

noncomputable def p14_node_1194 : DagTree := DagTree.split p14_node_1044 142983094657 p14_node_1193

noncomputable def p14_node_1195 : DagTree := DagTree.split p14_node_895 142471383514 p14_node_1194

noncomputable def p14_node_1196 : DagTree := DagTree.split p14_node_596 142060300766 p14_node_1195

noncomputable def part_14 : DagTree := p14_node_1196

end LeanC4PL.Exports.B7x5Draw1
